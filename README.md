
<div align="center">
  <img src="https://github.com/user-attachments/assets/a1c502b1-98d3-441f-a08c-307dd97889f3" width="250" alt="Releasaurus logo"/>
</div>

---


# Releasaurus
Releasaurus é um CLI rápido (escrito em Go) feito para analisar múltiplos repositórios e ajudar times a entender o que mudou entre versões (tags) e branches, facilitando a preparação de deploys.

## Instalação

Você pode instalar o Releasaurus via linha de comando em segundos (Linux, macOS, Windows/WSL). O script já detecta a arquitetura e baixa o binário pré-compilado correto.

```bash
curl -fsSL https://raw.githubusercontent.com/sk9g3/releasaurus/main/install.sh | sh
```
*O instalador cria o comando `releasaurus` e o atalho `rex` para você digitar menos no dia a dia.*

## Configuração Inicial

O Releasaurus precisa de um Token de Acesso Pessoal (PAT) do GitHub para acessar os repositórios da sua organização. 

1. Gere um [Personal Access Token no GitHub](https://github.com/settings/tokens?type=beta) (Permissões de leitura de código).
2. Configure seu perfil padrão rodando:

```bash
releasaurus config --token ghp_SEUTOKEN --owner sua-organizacao --profile trabalho
releasaurus config --default-profile trabalho
```

3. Adicione os repositórios que deseja rastrear (suporta coringa/wildcards!):

```bash
# Um por um
releasaurus config --add-repo api-pedidos
releasaurus config --add-repo api-pagamentos

# Ou usando coringas (*) para pegar vários de uma vez!
releasaurus config --add-repo "api-*"
```

## Como Usar (Comandos)

O CLI tem 3 ferramentas principais de farejamento:

### 1. `scan` (Mudanças entre Tags)
Escaneia as últimas versões/tags de cada repositório e mostra se há mudanças pendentes. Ele é muito útil para descobrir quais projetos têm commits não lançados e se há novidades críticas.

```bash
releasaurus scan
```
**O que ele fareja?**
- Mudanças de código entre a tag atual e a próxima (alpha)
- Novas **Migrations de Banco de Dados**
- Modificações no arquivo **`.sample_env`** (novas variáveis necessárias)

### 2. `drift` (Desalinhamento de Branches)
Verifica se a sua branch de staging (ou develop) está à frente da sua branch de produção (main). Ótimo para saber o que falta fazer merge.

```bash
releasaurus drift
releasaurus drift --ahead-branch release/1.5 --behind-branch main
```

### 3. `prs` (Pull Requests Pendentes)
Lista todos os PRs abertos entre determinadas branches.

```bash
releasaurus prs
releasaurus prs --ahead-branch staging --behind-branch main
```

## Opções Avançadas

- **Profiles**: Trabalhe para vários projetos. Use `releasaurus scan --profile cliente-a`.
- **Filtros Ad hoc**: Você pode sobrescrever os repositórios temporariamente sem salvar na config:
  ```bash
  releasaurus drift --repo api-pedidos --repo frontend-web
  ``` 
