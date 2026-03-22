# Proposal: Basic Memory Setup

## Why

O usuário precisa de uma solução de memória persistente para agentes de código (Claude Code e Codex CLI) que funcione tanto localmente para desenvolvimento pessoal quanto em produção na AWS LightSail. Atualmente o repositório está vazio e precisamos configurar e implementar o Basic Memory em dois ambientes distintos com documentação completa.

## Constraints

**CRITICAL: Sequencialidade de Implementação**

O ambiente `personal/` deve estar **100% completo, testado e validado** antes de qualquer trabalho em `production/`. Isso significa:

1. **Fase 1 - Personal**: Setup completo, documentação, taskfiles, testes e validação
2. **Gate**: Aprovação explícita de que personal está funcionando
3. **Fase 2 - Production**: Só então iniciar trabalho em production

Nenhum arquivo ou configuração de `production/` deve ser criado até que `personal/` esteja completamente funcional.

## What Changes

- **New**: Setup completo para ambiente personal local com Basic Memory
- **New**: Setup completo para ambiente production na AWS LightSail
- **New**: Documentação Diátaxis para ambos os ambientes
- **New**: Taskfiles para automação de setup, configuração e deploy
- **New**: Integração com Claude Code e Codex CLI via MCP
- **New**: Integração com Obsidian para visualização de notas
- **New**: Configuração de semantic search com OpenAI embeddings
- **New**: Deploy em AWS LightSail com PostgreSQL, S3 backup, Route 53 e SSL

## Capabilities

### New Capabilities

- `personal-setup`: Setup local do Basic Memory para desenvolvimento pessoal, incluindo instalação via uv, configuração MCP, integração Obsidian, e semantic search com OpenAI
- `production-setup`: Deploy do Basic Memory em AWS LightSail com Docker Compose, PostgreSQL, S3 backup, Route 53 DNS, SSL auto-renovável, e chave SSH dedicada
- `documentation`: Documentação Diátaxis completa separada por ambiente (personal e production), incluindo tutorials, how-to, reference e explanation
- `taskfile-automation`: Taskfiles para automação de setup, configuração, deploy e manutenção dos ambientes personal e production

### Modified Capabilities

<!-- Nenhum capability existente está sendo modificado -->

## Impact

- **Novos diretórios**: `personal/`, `production/` com estrutura completa de setup
- **Novos arquivos**: Taskfiles em `personal/Taskfile.yml`, `production/Taskfile.yml`, `Taskfile.yml` (raiz)
- **Documentação**: `personal/docs/` e `production/docs/` com documentação Diátaxis
- **Configuração**: Templates de configuração para Basic Memory, Claude Code, Codex CLI, Obsidian
- **Scripts**: Scripts de setup, validação e deploy em `personal/scripts/` e `production/scripts/`
- **AWS Resources**: S3 bucket `kipon-basic-memory`, instância LightSail, Route 53 para `memory.kipon.dev`, certificado SSL

## Implementation Order

A implementação segue rigorosamente esta ordem:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              FASE 1: PERSONAL                               │
├─────────────────────────────────────────────────────────────────────────────┤
│  1. Estrutura de diretórios                                                 │
│  2. Scripts de instalação e configuração                                    │
│  3. Integração MCP (Claude Code, Codex CLI)                                  │
│  4. Integração Obsidian                                                     │
│  5. Documentação Personal (Diátaxis completa)                                │
│  6. Taskfile Personal                                                       │
│  7. Validação e testes completos                                            │
│  8. ✓ GATE: Personal funcionando e testado                                  │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                             FASE 2: PRODUCTION                              │
├─────────────────────────────────────────────────────────────────────────────┤
│  9. Estrutura de diretórios                                                 │
│  10. Infraestrutura AWS (LightSail, S3, Route 53)                           │
│  11. Scripts de deploy                                                      │
│  12. Backup e restore                                                       │
│  13. Documentação Production (Diátaxis completa)                             │
│  14. Taskfile Production                                                    │
│  15. Taskfile Raiz (orquestra ambos)                                        │
│  16. Validação e testes completos                                           │
│  17. ✓ PRODUCTION COMPLETE                                                  │
└─────────────────────────────────────────────────────────────────────────────┘
```