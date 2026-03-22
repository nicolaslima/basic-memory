## ADDED Requirements

### Requirement: Taskfile Implementation Order

The system SHALL implement Taskfiles in sequential order: personal Taskfile MUST be complete and validated before production Taskfile begins.

#### Scenario: Personal Taskfile first
- **WHEN** Taskfile work begins
- **THEN** `personal/Taskfile.yml` is created first
- **AND** all personal tasks are tested and validated
- **AND** gate approval is given before production Taskfile starts

#### Scenario: Production Taskfile after gate
- **WHEN** personal Taskfile gate is passed
- **THEN** `production/Taskfile.yml` can be created
- **AND** root `Taskfile.yml` is created last to orchestrate both

### Requirement: Root Taskfile

The system SHALL provide a root `Taskfile.yml` that orchestrates personal and production tasks.

#### Scenario: List available tasks
- **WHEN** user runs `task` or `task --list`
- **THEN** all available tasks are displayed
- **AND** tasks are organized by category (personal, production)
- **AND** implementation order constraint is documented

#### Scenario: Run personal setup
- **WHEN** user runs `task setup:personal`
- **THEN** personal setup tasks are executed in order
- **AND** all setup steps complete successfully

#### Scenario: Run production setup
- **WHEN** user runs `task setup:production`
- **THEN** production setup tasks are executed in order
- **AND** all AWS resources are configured
- **AND** task warns if personal setup is not complete

### Requirement: Personal Taskfile

The system SHALL provide `personal/Taskfile.yml` with tasks for personal setup.

#### Scenario: Setup personal environment
- **WHEN** user runs `task personal:setup`
- **THEN** Basic Memory is installed
- **AND** configuration files are created
- **AND** MCP is configured for Claude Code
- **AND** initial sync is performed

#### Scenario: Validate personal setup
- **WHEN** user runs `task personal:validate`
- **THEN** installation is verified
- **AND** configuration is validated
- **AND** MCP connection is tested
- **AND** semantic search is verified

#### Scenario: Backup personal knowledge
- **WHEN** user runs `task personal:backup`
- **THEN** knowledge base is archived
- **AND** database is backed up
- **AND** backup file is stored locally

#### Scenario: Restore personal knowledge
- **WHEN** user runs `task personal:restore BACKUP_FILE=<path>`
- **THEN** knowledge base is restored from backup
- **AND** database is restored
- **AND** sync is re-run

#### Scenario: Gate validation
- **WHEN** user runs `task personal:gate`
- **THEN** all personal validations are executed
- **AND** gate passes only if all checks succeed
- **AND** user can proceed to production setup

### Requirement: Production Taskfile

The system SHALL provide `production/Taskfile.yml` with tasks for production deployment.

#### Scenario: Deploy to production
- **WHEN** user runs `task production:deploy SERVER_IP=<ip>`
- **THEN** Docker files are synced to server
- **AND** containers are started
- **AND** health check passes

#### Scenario: Backup to S3
- **WHEN** user runs `task production:backup`
- **THEN** PostgreSQL is dumped
- **AND** knowledge files are archived
- **AND** archives are uploaded to S3

#### Scenario: Restore from S3
- **WHEN** user runs `task production:restore BACKUP_DATE=<date>`
- **THEN** backup is downloaded from S3
- **AND** database is restored
- **AND** knowledge files are restored

#### Scenario: SSH into production
- **WHEN** user runs `task production:ssh`
- **THEN** SSH connection is established to production server
- **AND** correct key file is used

#### Scenario: View production logs
- **WHEN** user runs `task production:logs`
- **THEN** Docker Compose logs are displayed
- **AND** logs can be filtered by service

### Requirement: Environment Configuration

The system SHALL provide environment variable configuration.

#### Scenario: Show environment variables
- **WHEN** user runs `task personal:env:show`
- **THEN** all Basic Memory environment variables are displayed
- **AND** values are masked for sensitive variables

#### Scenario: Export environment variables
- **WHEN** user runs `task personal:env:export`
- **THEN** variables are added to shell profile
- **AND** user is instructed to source the profile

### Requirement: Validation Tasks

The system SHALL provide validation tasks for both environments.

#### Scenario: Validate personal first
- **WHEN** user runs `task validate:personal`
- **THEN** personal setup is validated
- **AND** summary of personal validations is displayed
- **AND** gate status is shown

#### Scenario: Validate production after personal gate
- **WHEN** user runs `task validate:production`
- **THEN** production setup is validated
- **AND** personal gate must have passed
- **AND** summary of production validations is displayed

#### Scenario: Validate all with dependency check
- **WHEN** user runs `task validate:all`
- **THEN** personal setup is validated first
- **AND** if personal fails, production validation is skipped
- **AND** summary of all validations is displayed

#### Scenario: Health check production
- **WHEN** user runs `task production:validate-health`
- **THEN** DNS resolution is verified
- **AND** HTTPS response is checked
- **AND** SSL certificate is validated
- **AND** MCP endpoint is tested
- **AND** database connection is verified

### Requirement: Cleanup Tasks

The system SHALL provide cleanup tasks for maintenance.

#### Scenario: Clean personal cache
- **WHEN** user runs `task personal:clean`
- **THEN** cache directory is removed
- **AND** temporary files are deleted

#### Scenario: Clean production deployment
- **WHEN** user runs `task production:clean`
- **THEN** local backup files are removed
- **AND** cache directory is cleaned