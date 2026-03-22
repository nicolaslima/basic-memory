## ADDED Requirements

### Requirement: AWS LightSail Instance

The system SHALL deploy Basic Memory to an AWS LightSail instance running Ubuntu 24.04 LTS.

#### Scenario: Create LightSail instance
- **WHEN** deploy script is executed
- **THEN** a LightSail instance is created with specified bundle size
- **AND** a static IP is allocated and attached
- **AND** required ports (22, 80, 443) are opened

### Requirement: Docker Deployment

The system SHALL deploy Basic Memory as a Docker container using docker-compose.

#### Scenario: Docker compose up
- **WHEN** deploy script runs on LightSail
- **THEN** Docker and Docker Compose are installed
- **AND** Basic Memory container is started
- **AND** PostgreSQL container is started with pgvector extension

### Requirement: PostgreSQL Database

The system SHALL use PostgreSQL 17 with pgvector extension for production database.

#### Scenario: PostgreSQL initialization
- **WHEN** PostgreSQL container starts
- **THEN** `pgvector` extension is enabled
- **AND** `basic_memory` database is created
- **AND** `basic_memory` user has required permissions

#### Scenario: Database connection
- **WHEN** Basic Memory starts
- **THEN** it connects to PostgreSQL via asyncpg driver
- **AND** connection pool is configured with 20 base connections

### Requirement: OpenAI Embeddings Production

The system SHALL configure OpenAI embeddings for semantic search in production.

#### Scenario: OpenAI API key configuration
- **WHEN** `OPENAI_API_KEY` environment variable is set in production
- **THEN** Basic Memory uses OpenAI embeddings API
- **AND** all notes are indexed with 1536-dimensional vectors

### Requirement: S3 Bucket Backup

The system SHALL create and configure S3 bucket `kipon-basic-memory` for backups.

#### Scenario: Create S3 bucket
- **WHEN** setup script is executed
- **THEN** S3 bucket `kipon-basic-memory` is created
- **AND** versioning is enabled
- **AND** lifecycle rules are configured for 30-day retention

#### Scenario: Backup knowledge base
- **WHEN** backup script runs
- **THEN** PostgreSQL database is dumped
- **AND** knowledge files are archived
- **AND** configuration is archived
- **AND** all files are uploaded to S3

### Requirement: Route 53 DNS

The system SHALL configure Route 53 to point `memory.kipon.dev` to the LightSail instance.

#### Scenario: Create DNS record
- **WHEN** DNS setup script is executed
- **THEN** A record for `memory.kipon.dev` is created
- **AND** record points to LightSail static IP
- **AND** DNS propagation completes within 5 minutes

### Requirement: SSL Certificate

The system SHALL configure auto-renewing SSL certificate for `memory.kipon.dev`.

#### Scenario: SSL certificate via Caddy
- **WHEN** Caddy reverse proxy starts
- **THEN** Let's Encrypt certificate is automatically obtained
- **AND** HTTPS redirect is configured for port 80
- **AND** certificate auto-renewal is enabled

### Requirement: SSH Key Pair

The system SHALL create a dedicated SSH key pair `kipon-basic-memory.pem` for server access.

#### Scenario: Generate SSH key
- **WHEN** setup script is executed
- **THEN** SSH key pair is generated or retrieved from AWS LightSail
- **AND** private key is saved as `kipon-basic-memory.pem`
- **AND** file permissions are set to 400

### Requirement: Health Check Endpoint

The system SHALL provide a health check endpoint for monitoring.

#### Scenario: Health check via HTTP
- **WHEN** GET request is made to `/health` endpoint
- **THEN** response status is 200 OK
- **AND** response body indicates service health

### Requirement: Reverse Proxy Configuration

The system SHALL use Caddy as reverse proxy with automatic HTTPS.

#### Scenario: Reverse proxy to Basic Memory
- **WHEN** HTTPS request arrives at port 443
- **THEN** Caddy terminates SSL
- **AND** proxies request to Basic Memory on port 8000
- **AND** security headers are added to response