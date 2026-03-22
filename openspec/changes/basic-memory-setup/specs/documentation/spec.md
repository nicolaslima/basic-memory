## ADDED Requirements

### Requirement: Documentation Implementation Order

The system SHALL implement documentation in sequential order: personal documentation MUST be complete before production documentation begins.

#### Scenario: Personal documentation first
- **WHEN** documentation work begins
- **THEN** all `personal/docs/` files are created first
- **AND** personal documentation is reviewed and validated
- **AND** gate approval is given before production documentation starts

#### Scenario: Production documentation after gate
- **WHEN** personal documentation gate is passed
- **THEN** `production/docs/` files can be created
- **AND** production documentation references personal patterns where applicable

### Requirement: Diátaxis Structure

The system SHALL organize documentation according to the Diátaxis framework with four categories: tutorials, how-to, reference, and explanation.

#### Scenario: Create documentation structure
- **WHEN** documentation is created
- **THEN** directories are created for each category: `tutorials/`, `how-to/`, `reference/`, `explanation/`
- **AND** each category contains relevant documentation files

### Requirement: Tutorial Documentation

The system SHALL provide step-by-step tutorials for common tasks.

#### Scenario: Personal setup tutorial
- **WHEN** user reads `personal/docs/tutorials/getting-started.md`
- **THEN** user can complete Basic Memory personal setup
- **AND** each step is clearly numbered and explained

#### Scenario: Production deployment tutorial
- **WHEN** user reads `production/docs/tutorials/deploy-lightsail.md`
- **THEN** user can deploy Basic Memory to AWS LightSail
- **AND** all AWS services are documented
- **AND** tutorial assumes personal setup is already complete

### Requirement: How-To Documentation

The system SHALL provide practical guides for specific tasks.

#### Scenario: Configure MCP guide (Personal)
- **WHEN** user reads `personal/docs/how-to/configure-mcp.md`
- **THEN** user can configure Claude Code and Codex CLI to use Basic Memory
- **AND** configuration examples are provided

#### Scenario: Integrate Obsidian guide (Personal)
- **WHEN** user reads `personal/docs/how-to/integrate-obsidian.md`
- **THEN** user can open Basic Memory knowledge base in Obsidian
- **AND** sync behavior is explained

#### Scenario: Configure SSL guide (Production)
- **WHEN** user reads `production/docs/how-to/configure-ssl.md`
- **THEN** user can set up SSL certificate for production domain
- **AND** auto-renewal is configured
- **AND** guide assumes production deployment is complete

### Requirement: Reference Documentation

The system SHALL provide comprehensive technical reference.

#### Scenario: Configuration reference (Personal)
- **WHEN** user reads `personal/docs/reference/configuration.md`
- **THEN** all configuration options are documented
- **AND** default values are specified
- **AND** environment variables are listed

#### Scenario: Environment variables reference (Personal)
- **WHEN** user reads `personal/docs/reference/environment.md`
- **THEN** all environment variables are listed
- **AND** purpose and default values are documented

#### Scenario: AWS resources reference (Production)
- **WHEN** user reads `production/docs/reference/aws-resources.md`
- **THEN** all AWS resources are documented
- **AND** costs are estimated
- **AND** security considerations are listed

### Requirement: Explanation Documentation

The system SHALL provide conceptual explanations for understanding.

#### Scenario: Architecture explanation (Personal)
- **WHEN** user reads `personal/docs/explanation/architecture.md`
- **THEN** local system architecture is explained
- **AND** component relationships are visualized
- **AND** design decisions are documented

#### Scenario: Architecture explanation (Production)
- **WHEN** user reads `production/docs/explanation/architecture.md`
- **THEN** production architecture is explained
- **AND** differences from personal setup are highlighted
- **AND** AWS services integration is visualized

### Requirement: README Files

The system SHALL provide README files at multiple levels.

#### Scenario: Personal README
- **WHEN** user reads `personal/README.md`
- **THEN** personal setup quick start is provided
- **AND** setup steps are summarized
- **AND** troubleshooting tips are included

#### Scenario: Production README
- **WHEN** user reads `production/README.md`
- **THEN** production deployment overview is provided
- **AND** AWS resources are listed
- **AND** cost estimates are included
- **AND** prerequisites link to personal setup

#### Scenario: Root README
- **WHEN** user reads root `README.md`
- **THEN** project overview is provided
- **AND** links to personal and production setups are included
- **AND** prerequisites are listed
- **AND** implementation order is clearly stated