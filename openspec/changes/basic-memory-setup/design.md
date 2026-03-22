## Context

Basic Memory é um servidor MCP (Model Context Protocol) que permite que agentes de código como Claude Code e Codex CLI persistam conhecimento em formato Markdown. O projeto consiste em dois ambientes distintos:

1. **Personal**: Setup local para desenvolvimento pessoal, usando SQLite como banco de dados local e integração com Obsidian para visualização de notas
2. **Production**: Deploy na AWS LightSail para uso em produção, usando PostgreSQL com pgvector, backup em S3, DNS Route 53, e SSL automático

O repositório está vazio e precisamos configurar do zero, seguindo a documentação oficial do Basic Memory e boas práticas de infraestrutura.

### Stakeholders

- **Desenvolvedor**: Usa o ambiente personal para desenvolvimento diário
- **Agentes de Código (Claude Code, Codex CLI)**: Consomem o Basic Memory via MCP para persistir conhecimento
- **Obsidian**: Visualiza e edita as notas sincronizadas

### Implementation Constraint

**CRITICAL**: O ambiente `personal/` deve estar **100% completo, testado e validado** antes de iniciar qualquer trabalho em `production/`. Nenhum arquivo de production deve ser criado até que personal esteja funcionando.

## Goals / Non-Goals

**Goals:**
- Setup local simples e funcional com Basic Memory, OpenAI embeddings, e integração Obsidian
- Deploy automatizado na AWS LightSail com todos os recursos (PostgreSQL, S3, Route 53, SSL)
- Documentação Diátaxis completa separada por ambiente
- Taskfiles para automação de setup, configuração e manutenção
- Integração MCP funcional com Claude Code e Codex CLI

**Non-Goals:**
- Modificação do código-fonte do Basic Memory (apenas configuração)
- Multi-tenant ou múltiplas instâncias
- Alta disponibilidade (setup single-instance)
- CI/CD pipelines (manual via Taskfile)
- Migração de dados existentes
- Trabalho em `production/` antes de `personal/` estar 100% completo

## Decisions

### Decision 1: OpenAI para Semantic Embeddings

**Escolha**: Usar OpenAI `text-embedding-3-small` para semantic search

**Rationale**:
- Melhor qualidade de embeddings comparado ao FastEmbed local
- 1536 dimensões oferece boa precisão
- Custo previsível e baixo ($0.02/1M tokens)
- Integração nativa com Basic Memory

**Alternatives Considered**:
- **FastEmbed (local)**: Grátis, mas menor qualidade (384 dimensões, bge-small-en-v1.5). Fallback configurado se OPENAI_API_KEY não disponível
- **Cohere**: Alternativa viável, mas menos integração nativa

### Decision 2: SQLite Local vs PostgreSQL em Produção

**Escolha**: SQLite para personal, PostgreSQL para production

**Rationale**:
- **Personal**: SQLite é embedded, sem servidor adicional, ideal para desenvolvimento local
- **Production**: PostgreSQL com pgvector oferece escalabilidade, backup, e alta performance para queries vectoriais

**Alternatives Considered**:
- **PostgreSQL para ambos**: Overkill para desenvolvimento local
- **SQLite para produção**: Não adequado para deploy em servidor com múltiplas conexões

### Decision 3: Docker Compose para Deploy

**Escolha**: Usar Docker Compose para orquestrar containers em production

**Rationale**:
- Basic Memory já fornece docker-compose.yml oficial
- Simplifica deploy e dependências
- Facilita atualizações e rollback
- Isolamento de ambiente

**Alternatives Considered**:
- **Kubernetes**: Overkill para single-instance
- **Systemd services**: Mais complexo de gerenciar
- **Manual installation**: Sem isolamento, difícil de manter

### Decision 4: Caddy como Reverse Proxy

**Escolha**: Caddy para reverse proxy com SSL automático

**Rationale**:
- SSL automático via Let's Encrypt
- Configuração simples (Caddyfile)
- Renovação automática de certificados
- Suporte a HTTP/2 e HTTP/3

**Alternatives Considered**:
- **Nginx + Certbot**: Mais complexo, requer configuração manual de renovação
- **Traefik**: Boa opção, mas Caddy é mais simples para este caso

### Decision 5: Taskfile para Automação

**Escolha**: Taskfile para automação de setup, deploy e manutenção

**Rationale**:
- Sintaxe YAML simples
- Suporte a dependências entre tasks
- Variáveis de ambiente
- Cross-platform (Linux, macOS, Windows)
- Melhor que Make para este caso de uso

**Alternatives Considered**:
- **Make**: Sintaxe menos intuitiva, sem suporte nativo a variáveis de ambiente
- **Shell scripts**: Sem gerenciamento de dependências
- **Ansible**: Overkill para este projeto

### Decision 6: Documentação Diátaxis

**Escolha**: Estrutura Diátaxis (tutorials, how-to, reference, explanation)

**Rationale**:
- Separação clara por propósito
- Facilita navegação e manutenção
- Padrão moderno de documentação técnica
- Adequado para ambos os públicos (desenvolvedores e usuários)

**Alternatives Considered**:
- **Docs as Code simples**: Menos organizado
- **Wiki**: Difícil de manter estrutura

### Decision 7: Estrutura de Diretórios

**Escolha**: Separar personal/ e production/ com documentação própria

```
basic-memory/
├── personal/
│   ├── Taskfile.yml
│   ├── scripts/
│   ├── config/
│   └── docs/
├── production/
│   ├── Taskfile.yml
│   ├── scripts/
│   ├── config/
│   └── docs/
├── Taskfile.yml
└── README.md
```

**Rationale**:
- Separação clara de ambientes
- Cada ambiente tem sua documentação
- Taskfile raiz orquestra ambos
- Facilita manutenção independente

### Decision 8: Sequencialidade de Implementação

**Escolha**: Implementar `personal/` completamente antes de começar `production/`

**Rationale**:
- Valida a abordagem localmente antes de infraestrutura cloud
- Permite testar MCP, Obsidian, semantic search em ambiente controlado
- Evita trabalho desperdiçado se houver problemas no setup local
- Documentação personal serve como base para production

**Alternatives Considered**:
- **Paralelo**: Maior risco de retrabalho, dependências difíceis de gerenciar
- **Production-first**: Não faz sentido sem validar localmente

## Risks / Trade-offs

### Risk 1: Exposição de API Keys

**Risco**: OPENAI_API_KEY pode ser exposta em logs ou commits

**Mitigation**:
- Usar variáveis de ambiente, nunca hardcoded
- Adicionar `.env` ao `.gitignore`
- Documentar rotação de keys

### Risk 2: Custos AWS Não Controlados

**Risco**: Custos de LightSail e S3 podem crescer inesperadamente

**Mitigation**:
- Usar instância smaller (e.g., $5/mês)
- Lifecycle rules no S3 (30 dias retenção)
- Monitorar via AWS Cost Explorer
- Documentar estimativa de custos

### Risk 3: Perda de Dados

**Risco**: Falha de disco ou corrupção de banco

**Mitigation**:
- Backup diário em S3
- Point-in-time recovery via scripts
- Testar restore periodicamente

### Risk 4: SSL Certificate Issues

**Risco**: Let's Encrypt pode falhar na renovação

**Mitigation**:
- Caddy gerencia renovação automaticamente
- Documentar troubleshooting SSL
- Monitorar expiração de certificados

### Risk 5: Dependência de OpenAI

**Risco**: OpenAI API pode ter downtime ou rate limits

**Mitigation**:
- Fallback configurado para FastEmbed local
- Documentar configuração de fallback
- Retry logic implementado pelo Basic Memory

### Risk 6: Início Prematuro de Production (CRITICAL)

**Risco**: Começar trabalho em `production/` antes de `personal/` estar completo pode causar retrabalho, descoberta tardia de bugs, e documentação incompleta

**Mitigation**:
- **Gate obrigatório**: Checklist de validação antes de iniciar production
- **Nenhum arquivo de production pode ser criado** até gate ser aprovado
- **Validação completa**: Todos os testes de personal devem passar
- **Documentação revisada**: Personal docs devem estar completos e revisados

## Open Questions

1. **Qual bundle da LightSail?**
   - Decidir entre $5 (small) ou $10 (medium) baseado em uso esperado
   - Recomendado: começar com $5 e escalar se necessário

2. **Frequência de backup?**
   - Diário ou semanal?
   - Recomendado: diário com retenção de 30 dias

3. **Monitoramento?**
   - CloudWatch básico ou solução mais robusta?
   - Recomendado: CloudWatch básico + health check endpoint

4. **Multi-region?**
   - Por enquanto não, mas design permite migração futura