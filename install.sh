set -e

REPO="sk9g3/releasaurus"
INSTALL_DIR="/usr/local/bin"
BINARY_NAME="releasaurus"


detect_os() {
  case "$(uname -s)" in
    Linux*)  echo "linux"  ;;
    Darwin*) echo "macos"  ;;
    MINGW*|MSYS*|CYGWIN*) echo "windows" ;;
    *) printf "❌ Sistema operacional não suportado: %s\n" "$(uname -s)" >&2; exit 1 ;;
  esac
}

detect_arch() {
  case "$(uname -m)" in
    x86_64|amd64)  echo "amd64" ;;
    arm64|aarch64) echo "arm64" ;;
    *) printf "❌ Arquitetura não suportada: %s\n" "$(uname -m)" >&2; exit 1 ;;
  esac
}

OS="$(detect_os)"
ARCH="$(detect_arch)"


if [ -n "$1" ]; then
  VERSION="$1"
else
  printf "🔍 Buscando última versão...\n"
  VERSION="$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" | grep '"tag_name"' | sed -E 's/.*"([^"]+)".*/\1/')"
  if [ -z "$VERSION" ]; then
    printf "❌ Não foi possível obter a versão mais recente.\n" >&2
    exit 1
  fi
fi

printf "📦 Instalando %s %s (%s/%s)\n" "$BINARY_NAME" "$VERSION" "$OS" "$ARCH"


TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

if [ "$OS" = "windows" ]; then
  ARCHIVE="${BINARY_NAME}-${VERSION}-${OS}-${ARCH}.zip"
else
  ARCHIVE="${BINARY_NAME}-${VERSION}-${OS}-${ARCH}.tar.gz"
fi

URL="https://github.com/${REPO}/releases/download/${VERSION}/${ARCHIVE}"

printf "⬇️  Baixando %s\n" "$URL"
curl -fSL --progress-bar -o "${TMP_DIR}/${ARCHIVE}" "$URL"


cd "$TMP_DIR"
if [ "$OS" = "windows" ]; then
  unzip -q "$ARCHIVE"
else
  tar xzf "$ARCHIVE"
fi


if [ "$OS" = "windows" ]; then
  DEST="${USERPROFILE:-$HOME}/bin"
  mkdir -p "$DEST"
  mv "${BINARY_NAME}.exe" "$DEST/"
  cp "${DEST}/${BINARY_NAME}.exe" "${DEST}/rex.exe"
  printf "✅ Instalado em %s/%s.exe e %s/rex.exe\n" "$DEST" "$BINARY_NAME" "$DEST"
  printf "💡 Adicione %s ao seu PATH se ainda não estiver.\n" "$DEST"
else
  chmod +x "$BINARY_NAME"
  if [ -w "$INSTALL_DIR" ]; then
    mv "$BINARY_NAME" "${INSTALL_DIR}/"
    ln -sf "${INSTALL_DIR}/${BINARY_NAME}" "${INSTALL_DIR}/rex"
  else
    printf "🔐 Necessário sudo para instalar em %s\n" "$INSTALL_DIR"
    sudo mv "$BINARY_NAME" "${INSTALL_DIR}/"
    sudo ln -sf "${INSTALL_DIR}/${BINARY_NAME}" "${INSTALL_DIR}/rex"
  fi
  printf "✅ Instalado em %s/%s e %s/rex\n" "$INSTALL_DIR" "$BINARY_NAME" "$INSTALL_DIR"
fi

printf "Pronto! Execute: rex version ou releasaurus version\n"
