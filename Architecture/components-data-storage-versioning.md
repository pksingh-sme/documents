# Components, Data Storage & Versioning

## 1. Frontend

### React SPA
- Single Page Application built with React
- Responsive design for cross-device compatibility
- Modern UI/UX following industry best practices

### Secure Uploads
- Implementation using pre-signed S3 URLs
- No binary data proxied through backend systems
- Direct client-to-S3 transfer for improved performance and reduced server load

### PII Consent Management
- Client-side capture of PII consent
- Audit snapshot creation for compliance tracking
- Immutable consent records stored in dedicated storage

### Role-Based UI
Three distinct user roles with tailored interfaces:
- **User**: Standard access to personal data and features
- **Admin**: Extended permissions for system management
- **Auditor**: Read-only access with enhanced audit capabilities

### Static Asset Delivery
- CloudFront CDN for optimal content delivery
- AWS WAF (Web Application Firewall) for security protection
- SSL/TLS encryption for all asset transfers

## 2. API & Orchestration

### FastAPI Microservice
- Primary orchestrator for all system workflows
- Stateless design for horizontal scalability
- Python-based for seamless integration with ML components

### Network Architecture
- Deployment behind Application Load Balancer (ALB)
- API Gateway integration for additional security layers
- TLS termination at ALB for performance optimization

### FastAPI Responsibilities

#### Upload Processing
- Validation of upload requests
- Generation of secure pre-signed S3 URLs
- Metadata capture and validation

#### Workflow Management
- Initiation of parsing workflows (both synchronous and asynchronous)
- Coordination of verification processes
- Progress tracking and status updates

#### Data Serving
- Delivery of scoring results to clients
- Provision of audit logs for compliance
- Generation of explanation reports

#### Third-Party Integration
- Rate limiting for external API calls
- Retry policies with exponential backoff
- Error handling and fallback mechanisms

## 3. Storage Architecture

### Training Data & Production Data (Critical)

#### Raw Data Storage
- Immutable storage in S3 bucket
- Path structure: `s3://<bucket>/raw/YYYY/MM/DD/<uuid>.pdf|json`
- S3 Object Versioning enabled for history tracking
- S3 Object Lock for Write-Once-Read-Many (WORM) compliance
- SSE-KMS encryption for data-at-rest protection

#### Processed Data Storage
- Parquet format for analytics efficiency
- Feature-ready data organization
- Path structure: `s3://<bucket>/processed/<dataset>/<version>/part-*.parquet`
- Partitioning by date, dataset, and version for query optimization
- AWS Glue Data Catalog for schema management

#### Feature Store
- AWS SageMaker Feature Store implementation
- Dual online/offline storage for real-time and batch access
- Consistent feature definitions across training and inference

#### Metadata & Data Catalog
Options for metadata management:
1. **AWS Glue + Crawlers**: Native AWS solution with automated schema discovery
2. **Open Metadata Stores**: Alternatives like Amundsen or Metacat for enhanced lineage
   - Data lineage tracking
   - PII tagging capabilities
   - Consent flag management

#### Training Dataset Versioning
- DVC (Data Version Control) or SageMaker Experiments for dataset snapshots
- S3 versioning tags for additional traceability
- Git-based storage of dataset commit hashes and manifest JSON
- Immutable manifests for reproducible experiments

#### Model Artifacts & Registry
Two registry options:
1. **AWS SageMaker Model Registry**: Integrated AWS solution
2. **MLflow Registry**: Open-source alternative with multi-cloud support
- S3 storage with tagging (model-name, version, training-data-hash, metrics)
- Model lineage tracking
- Approval workflows for production deployment

#### Vector Database
Options for embedding storage:
1. **Pinecone**: Managed vector database service
2. **Weaviate**: Open-source vector search engine
- Resume embeddings indexing
- Prompt embeddings storage
- Mapping to raw S3 objects or PostgreSQL IDs

#### Graph Database
Options for entity relationship storage:
1. **Amazon Neptune**: Fully managed graph database service
2. **Neo4j**: Popular open-source graph database
- Entity relationship modeling
- Fraud detection graph construction
- Identity/entity node enrichment (company, person, email, phone, SSN-hash)

#### Transactional Database
- PostgreSQL implementation using RDS or Aurora
- User account management
- Consent log storage
- Application data persistence

#### Cache Layer
- Redis implementation using ElastiCache
- Best-effort scoring result caching
- Rate limiting token storage
- Session token management