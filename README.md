# Basic Memory Setup

Este repositório configura o Basic Memory para dois ambientes:

1. **Personal** - Setup local para desenvolvimento pessoal
2. **Production** - Deploy na AWS LightSail para produção

## O que é Basic Memory?

Basic Memory é um sistema de gestão de conhecimento local-first que permite persistir conhecimento através de conversas com assistentes de IA como Claude Code e Codex CLI. Armazena tudo em arquivos Markdown simples no seu computador.

## Instalação Rápida

### Opção 1: One-liner (Recomendado)

```bash
curl -fsSL https://raw.githubusercontent.com/nicolaslima/basic-memory/main/scripts/install.sh | bash
```

### Opção 2: Com GitHub CLI

```bash
gh api repos/nicolaslima/basic-memory/contents/scripts/install.sh --jq '.content' | base64 -d | bash
```

### Opção 3: Clone Manual

```bash
git clone https://github.com/nicolaslima/basic-memory.git
cd basic-memory
./scripts/install.sh
```

## Arquitetura

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         Basic Memory Architecture                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ┌──────────────┐                              ┌──────────────┐           │
│   │   Personal   │                              │  Production  │           │
│   │   (Local)    │                              │ (AWS LightSail)         │
│   └──────┬───────┘                              └──────┬───────┘           │
│          │                                             │                    │
│          ▼                                             ▼                    │
│   ┌──────────────┐                              ┌──────────────┐           │
│   │   SQLite     │                              │  PostgreSQL  │           │
│   │   (Local)    │                              │  + pgvector  │           │
│   └──────────────┘                              └──────────────┘           │
│          │                                             │                    │
│          ▼                                             ▼                    │
│   ┌──────────────┐                              ┌──────────────┐           │
│   │  FastEmbed   │                              │   OpenAI     │           │
│   │  (Optional)  │                              │  Embeddings  │           │
│   └──────────────┘                              └──────────────┘           │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

## Quick Start

### Personal (Local)

```bash
cd personal

# 1. Copie o .env.example para .env e configure sua OPENAI_API_KEY
cp .env.example .env
# Edite .env e adicione sua chave

# 2. Instale e configure
task setup

# 3. Valide a instalação
task validate

# 4. Configure Claude Code
task configure-mcp
```

### Production (AWS LightSail)

```bash
cd production

# Após completar Personal
task deploy
```

## Pré-requisitos

- **uv** - Gerenciador de pacotes Python ([instalar](https://docs.astral.sh/uv/))
- **OpenAI API Key** - Para semantic search (opcional, FastEmbed local disponível)
- **Claude Code** ou **Codex CLI** - Para usar via MCP
- **Conta AWS** - Para production deploy

## Estrutura do Repositório

```
basic-memory/
├── scripts/
│   ├── install.sh            # Script de instalação remota
│   └── gh-install.sh         # Instalação via gh-cli
├── personal/                 # Setup local
│   ├── scripts/              # Scripts de instalação e configuração
│   ├── config/               # Templates de configuração
│   ├── docs/                 # Documentação Diátaxis
│   │   ├── tutorials/
│   │   ├── how-to/
│   │   ├── reference/
│   │   └── explanation/
│   ├── Taskfile.yml          # Tasks de automação
│   ├── README.md             # Quick start
│   └── .env.example           # Template de variáveis de ambiente
├── production/               # Setup AWS LightSail (após personal completo)
│   ├── scripts/
│   ├── config/
│   ├── docs/
│   └── Taskfile.yml
├── Taskfile.yml             # Taskfile raiz
└── README.md                # Este arquivo
```

## Documentação

- [Personal Quick Start](personal/README.md)
- [Getting Started Tutorial](personal/docs/tutorials/getting-started.md)
- [Configuration Reference](personal/docs/reference/configuration.md)
- [Environment Variables](personal/docs/reference/environment.md)
- [Architecture Explanation](personal/docs/explanation/architecture.md)

## Comandos Disponíveis

### Personal

```bash
# Setup completo
task personal:setup

# Validação
task personal:validate

# Backup
task personal:backup

# Mostrar variáveis de ambiente
task personal:env:show

# Limpar cache
task personal:clean
```

### Production (após Personal completo)

```bash
# Deploy
task production:deploy

# Validação
task production:validate-health

# Backup para S3
task production:backup

# Restore de S3
task production:restore BACKUP_DATE=2024-01-15
```

## Licença

MIT