<div align="center">
  <img src="https://github.com/user-attachments/assets/a1c502b1-98d3-441f-a08c-307dd97889f3" width="250" alt="Releasaurus logo"/>
</div>

<div align="center">

[![Release](https://img.shields.io/github/v/release/sk9g3/releasaurus)](https://github.com/sk9g3/releasaurus/releases)
[![Plataformas](https://img.shields.io/badge/plataformas-Linux%20%7C%20macOS%20%7C%20Windows-informational)](#instalação)
[![Idiomas](https://img.shields.io/badge/idiomas-PT%20%7C%20EN-green)](#opções-globais)

</div>

---

# Releasaurus 🦖

> Fareja mudanças nos seus repositórios GitHub antes de ir pra produção.

CLI rápido em Go para times que precisam saber **o que mudou** entre versões e branches antes de fazer deploy. Em segundos você vê quais repos têm commits não lançados, migrations novas, variáveis de ambiente alteradas e PRs pendentes.

---

## Instalação

```bash
curl -fsSL https://raw.githubusercontent.com/sk9g3/releasaurus/main/install.sh | sh
```

O script detecta sua plataforma e arquitetura automaticamente (Linux, macOS, Windows/WSL — amd64 e arm64) e cria dois aliases: `releasaurus` e `rex`.

---

## Configuração Inicial

Você precisa de um [Personal Access Token (PAT)](https://github.com/settings/tokens?type=beta) do GitHub com permissão de **leitura de código**.

```bash
# 1. Cria um profile e configura token + organização
releasaurus config --profile trabalho --token ghp_SEUTOKEN --owner sua-organizacao

# 2. Define como profile padrão
releasaurus config --default-profile trabalho

# 3. Adiciona os repositórios que quer rastrear (suporta wildcards!)
releasaurus config --add-repo "api-*"
releasaurus config --add-repo frontend-web
```

> Tudo fica salvo em `~/.config/releasaurus/config.json`. Rode `releasaurus config --list` para ver a configuração atual.

---

## Comandos

### `scan` — Mudanças entre Tags

Escaneia os repositórios buscando commits não lançados entre a tag de produção e a próxima versão (alpha), além de migrations de banco e alterações em variáveis de ambiente.

```bash
releasaurus scan
```

| Flag | Abrev | Descrição |
|---|---|---|
| `--profile <nome>` | `-p` | Usa um profile específico |
| `--all-profiles` | | Escaneia todos os profiles |
| `--config <arquivo>` | `-c` | Usa um `appsettings.json` local |
| `--repo <nome>` | `-r` | Repo ou wildcard pontual, repetível |
| `--output <arquivo>` | `-o` | Exporta resumo em Markdown (sem commits) |
| `--output-full <arquivo>` | `-O` | Exporta relatório completo com commits |
| `--full` | | Inclui commits no export do `-o` |
| `--include-branches` | | Inclui branches de PRs no export |
| `--export-only <repo>` | | Exporta só estes repos (repetível) |
| `--export-exclude <repo>` | | Exclui estes repos do export (repetível) |

```bash
# Exemplos
releasaurus scan --profile trabalho
releasaurus scan --all-profiles
releasaurus scan --repo "api-*" --repo frontend
releasaurus scan -o release.md
releasaurus scan -O release-full.md
```

---

### `drift` — Desalinhamento de Branches

Verifica se a branch de staging está à frente de main nos repos configurados. Ideal para saber o que falta fazer merge antes do deploy.

```bash
releasaurus drift
```

| Flag | Abrev | Descrição |
|---|---|---|
| `--profile <nome>` | `-p` | Usa um profile específico |
| `--repo <nome>` | `-r` | Repo pontual, repetível |
| `--ahead-branch <branch>` | | Branch à frente (padrão: `staging`) |
| `--behind-branch <branch>` | | Branch atrás (padrão: `main`) |

```bash
# Exemplos
releasaurus drift
releasaurus drift --ahead-branch release/1.5 --behind-branch main
releasaurus drift --repo api-pedidos --repo api-pagamentos
```

---

### `prs` — Pull Requests Pendentes

Lista todos os PRs abertos entre as branches configuradas.

```bash
releasaurus prs
```

| Flag | Abrev | Descrição |
|---|---|---|
| `--profile <nome>` | `-p` | Usa um profile específico |
| `--repo <nome>` | `-r` | Repo pontual, repetível |
| `--ahead-branch <branch>` | | Branch de origem (padrão: `staging`) |
| `--behind-branch <branch>` | | Branch de destino (padrão: `main`) |

```bash
# Exemplos
releasaurus prs
releasaurus prs --ahead-branch staging --behind-branch main --repo api-pedidos
```

---

### `config` — Configuração

Gerencia a configuração global com suporte a múltiplos profiles.

```bash
releasaurus config [flags]
```

| Flag | Descrição |
|---|---|
| `--profile <nome>` | Profile a criar/editar |
| `--default-profile <nome>` | Define o profile padrão |
| `--token <ghp_xxx>` | GitHub Personal Access Token |
| `--owner <org>` | Organização ou usuário GitHub |
| `--env-file <arquivo>` | Arquivo de env a comparar (padrão: `.sample_env`) |
| `--lang <pt\|en\|es>` | Idioma padrão |
| `--add-repo <nome>` | Adiciona repo ao profile (suporta wildcards) |
| `--remove-repo <nome>` | Remove repo do profile |
| `--ignore <nome>` | Ignora um repo no scan |
| `--ignore-tag <repo=tag>` | Ignora tag por repo (ex: `api-agendador=v999.*`) |
| `--ahead-branch <branch>` | Branch à frente padrão para drift |
| `--behind-branch <branch>` | Branch atrás padrão para drift |
| `--list` | Exibe a configuração atual |

---

## Opções Globais

Disponíveis em qualquer comando:

| Flag | Descrição |
|---|---|
| `--lang <pt\|en>` | Sobrescreve o idioma para esta execução |
| `--help` | Exibe ajuda do comando |
| `--version` | Exibe a versão instalada |

```bash
# Trocar idioma globalmente
releasaurus config --lang en

# Usar idioma em inglês só nesta execução
releasaurus scan --lang en
```

---

*Escrito em Go · [Cobra](https://github.com/spf13/cobra) · [Lipgloss](https://github.com/charmbracelet/lipgloss)*
