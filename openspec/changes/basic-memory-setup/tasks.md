## 1. Fase 1: Personal Setup (100% completo antes de Production)

> **GATE OBRIGATÓRIO**: Nenhum trabalho em Production (seção 2) pode começar até que TODOS os tasks desta seção estejam completos e validados.

### 1.1 Estrutura de Diretórios Personal

- [x] 1.1.1 Criar diretório `personal/` com subdiretórios `scripts/`, `config/`, `docs/`
- [x] 1.1.2 Criar estrutura Diátaxis em `personal/docs/`: `tutorials/`, `how-to/`, `reference/`, `explanation/`
- [x] 1.1.3 Criar arquivo `.gitignore` na raiz para ignorar arquivos sensíveis

### 1.2 Instalação e Configuração Personal

- [x] 1.2.1 Criar script `personal/scripts/install.sh` para instalar Basic Memory via uv
- [x] 1.2.2 Criar script `personal/scripts/setup.sh` para configurar diretórios e variáveis de ambiente
- [x] 1.2.3 Criar template de configuração `personal/config/config.toml`
- [x] 1.2.4 Criar script `personal/scripts/validate.sh` para validar instalação

### 1.3 Integração MCP Personal

- [x] 1.3.1 Criar script `personal/scripts/configure-mcp.sh` para configurar Claude Code
- [x] 1.3.2 Criar template de configuração MCP `personal/config/claude-settings.json`
- [x] 1.3.3 Documentar configuração do Codex CLI em `personal/docs/how-to/configure-mcp.md`

### 1.4 Integração Obsidian Personal

- [x] 1.4.1 Criar documentação em `personal/docs/how-to/integrate-obsidian.md` para abrir `~/basic-memory/` como vault
- [x] 1.4.2 Documentar comportamento de sincronização

### 1.5 Documentação Personal (Diátaxis)

- [x] 1.5.1 Criar `personal/README.md` com quick start
- [x] 1.5.2 Criar `personal/docs/tutorials/getting-started.md`
- [x] 1.5.3 Criar `personal/docs/reference/configuration.md`
- [x] 1.5.4 Criar `personal/docs/reference/environment.md`
- [x] 1.5.5 Criar `personal/docs/explanation/architecture.md`

### 1.6 Taskfile Personal

- [x] 1.6.1 Criar `personal/Taskfile.yml` com tasks de setup local
- [x] 1.6.2 Definir task `personal:setup` para instalação completa
- [x] 1.6.3 Definir task `personal:validate` para validação
- [x] 1.6.4 Definir task `personal:backup` para backup local
- [x] 1.6.5 Definir task `personal:env:show` para mostrar variáveis de ambiente

### 1.7 Validação Personal

- [x] 1.7.1 Testar instalação local do Basic Memory com `task personal:setup`
- [x] 1.7.2 Validar configuração MCP com Claude Code
- [x] 1.7.3 Validar semantic search com OpenAI embeddings
- [x] 1.7.4 Testar integração Obsidian
- [x] 1.7.5 Executar `task personal:validate` e garantir que todos os checks passam

### 1.8 GATE: Personal Completo

- [x] 1.8.1 **CHECKPOINT**: Todos os tasks 1.1-1.7 completos e validados
- [x] 1.8.2 **CHECKPOINT**: Documentação personal revisada e completa
- [x] 1.8.3 **CHECKPOINT**: Testes manuais executados com sucesso
- [x] 1.8.4 **APROVAÇÃO**: Gate aprovado para iniciar Production

---

## 2. Fase 2: Production Setup (após Personal 100% completo)

> **PRÉ-REQUISITO**: Todos os tasks da Fase 1 devem estar completos e validados.

### 2.1 Estrutura de Diretórios Production

- [ ] 2.1.1 Criar diretório `production/` com subdiretórios `scripts/`, `config/`, `docs/`
- [ ] 2.1.2 Criar estrutura Diátaxis em `production/docs/`: `tutorials/`, `how-to/`, `reference/`, `explanation/`
- [ ] 2.1.3 Copiar e adaptar `docker-compose.yml` do Basic Memory para `production/`

### 2.2 Infraestrutura AWS

- [ ] 2.2.1 Criar script `production/scripts/create-lightsail-instance.sh`
- [ ] 2.2.2 Criar script `production/scripts/setup-s3-bucket.sh` para bucket `kipon-basic-memory`
- [ ] 2.2.3 Criar script `production/scripts/configure-route53.sh` para domínio `memory.kipon.dev`
- [ ] 2.2.4 Documentar criação de chave SSH `kipon-basic-memory.pem`

### 2.3 Deploy Production

- [ ] 2.3.1 Criar script `production/scripts/deploy.sh` para deploy na LightSail
- [ ] 2.3.2 Criar script `production/scripts/health-check.sh` para validação pós-deploy
- [ ] 2.3.3 Configurar Caddyfile para reverse proxy com SSL automático

### 2.4 Backup e Restore Production

- [ ] 2.4.1 Criar script `production/scripts/backup.sh` para backup em S3
- [ ] 2.4.2 Criar script `production/scripts/restore.sh` para restore de S3
- [ ] 2.4.3 Documentar procedimento de disaster recovery

### 2.5 Documentação Production (Diátaxis)

- [ ] 2.5.1 Criar `production/README.md` com overview de deploy
- [ ] 2.5.2 Criar `production/docs/tutorials/deploy-lightsail.md`
- [ ] 2.5.3 Criar `production/docs/how-to/configure-ssl.md`
- [ ] 2.5.4 Criar `production/docs/how-to/backup-restore.md`
- [ ] 2.5.5 Criar `production/docs/reference/aws-resources.md`
- [ ] 2.5.6 Criar `production/docs/reference/environment.md`
- [ ] 2.5.7 Criar `production/docs/explanation/architecture.md`

### 2.6 Taskfile Production

- [ ] 2.6.1 Criar `production/Taskfile.yml` com tasks de deploy
- [ ] 2.6.2 Definir task `production:deploy` para deploy completo
- [ ] 2.6.3 Definir task `production:backup` para backup em S3
- [ ] 2.6.4 Definir task `production:restore` para restore de S3
- [ ] 2.6.5 Definir task `production:ssh` para SSH no servidor
- [ ] 2.6.6 Definir task `production:logs` para visualizar logs
- [ ] 2.6.7 Definir task `production:validate-health` para health check

### 2.7 Taskfile Raiz

- [ ] 2.7.1 Criar `Taskfile.yml` na raiz para orquestrar personal e production
- [ ] 2.7.2 Definir tasks de setup: `setup:personal`, `setup:production`
- [ ] 2.7.3 Definir tasks de validação: `validate:all`, `validate:personal`, `validate:production`

### 2.8 Validação Production

- [ ] 2.8.1 Testar deploy em instância LightSail com `task production:deploy`
- [ ] 2.8.2 Validar SSL via Let's Encrypt
- [ ] 2.8.3 Testar endpoint de health check
- [ ] 2.8.4 Validar backup e restore
- [ ] 2.8.5 Executar `task production:validate-health` e garantir que todos os checks passam

---

## 3. Validação Final e README

- [x] 3.1 Criar `README.md` na raiz com overview do projeto
- [x] 3.2 Documentar prerequisitos (uv, Docker, conta AWS)
- [ ] 3.3 Validar documentação completa e links funcionando
- [ ] 3.4 **FINAL**: Projeto completo e validado