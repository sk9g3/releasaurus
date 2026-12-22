<div align="center">
  <img src="https://github.com/user-attachments/assets/a1c502b1-98d3-441f-a08c-307dd97889f3" width="250" alt="Releasaurus logo"/>
</div>

<div align="center">

[![Release](https://img.shields.io/github/v/release/sk9g3/releasaurus)](https://github.com/sk9g3/releasaurus/releases)
[![Plataformas](https://img.shields.io/badge/plataformas-Linux%20%7C%20macOS%20%7C%20Windows-informational)](#instalação)


</div>

---

# Releasaurus 🦖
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
---

## Comandos

### `scan` — Mudanças entre Tags

Escaneia os repositórios buscando commits não lançados entre a tag de produção e a próxima versão (alpha), além de migrations de banco e alterações em variáveis de ambiente.

```bash
releasaurus scan
```
```bash
rex scan
```

| Flag | Abrev | Descrição |
|---|---|---|
| `--profile <nome>` | `-p` | Usa um profile específico |
| `--all-profiles` | | Escaneia todos os profiles |
| `--config <arquivo>` | `-c` | Usa um `appsettings.json` local |
| `--repo <nome>` | `-r` | Repo ou wildcard pontual, repetível |
| `--repo-version <repo=versão>` | | Consulta uma versão estável histórica por repo (repetível) |
| `--output <arquivo>` | `-o` | Exporta resumo em Markdown (sem commits) |
| `--output-full <arquivo>` | `-O` | Exporta relatório completo com commits |
| `--export-only <repo>` | | Exporta só estes repos|
| `--export-exclude <repo>` | | Exclui estes repos do export|

```bash
# Exemplos
releasaurus scan --profile trabalho
releasaurus scan --all-profiles
releasaurus scan --repo "api-*" --repo frontend
releasaurus scan --repo-version api=v1.0.0 -O release-v1.md
releasaurus scan -o release.md
releasaurus scan -O release-full.md
```
---

### `migrations script` — Gerar SQL incremental

Gera um arquivo SQL para cada migration selecionada, sem conectar ao banco. Requer o
**.NET SDK** compatível com o projeto e o comando `dotnet ef` disponível. Os SQLs ficam na pasta informada por `--output-dir`.

```bash
releasaurus migrations script \
  --repo minha-org/meu-repo --ref v1.2.0 \
  --context AppDbContext --output-dir ./sql \
  --migration AddCustomer
```

---

### `tags promote-alpha` — Promover alpha para estável

Lista tags alpha elegíveis e permite criar tags estáveis nos mesmos commits. Tags
estáveis já existentes são ignoradas; antes de criar, o comando mostra a seleção e pede
confirmação. A seleção aceita IDs das linhas, `todos`, `hotfix`, `repo=versão` e `repo=*`.

```bash
releasaurus tags promote-alpha
```

O PAT precisa de permissão **Contents: write** nos repositórios para criar tags.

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
| `--add-repo <nome>` | Adiciona repo ao profile (suporta wildcards) |
| `--remove-repo <nome>` | Remove repo do profile |
| `--ignore <nome>` | Ignora um repo no scan |
| `--ignore-tag <repo=tag>` | Ignora tag por repo (ex: `api-agendador=v999.*`) |
---
