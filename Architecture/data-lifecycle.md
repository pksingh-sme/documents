# Training & Production Data Lifecycle (Concrete Patterns)

## Data Ingestion

### Resume Upload Process
1. Client uploads resume through React SPA
2. Backend generates pre-signed S3 URL
3. Client uploads directly to S3 raw bucket
4. Path: `s3://raw/YYYY/MM/DD/<uuid>.pdf|json`

### Parsing Workflow
- AWS Lambda function or dedicated worker processes uploaded files
- Resume parsing and extraction to structured JSON format
- Storage in processed bucket: `s3://processed/<dataset>/vX/`
- Metadata registration in Data Catalog

## Data Enrichment

### External Data Integration
- Equifax credit history retrieval
- LinkedIn employment verification
- Professional license validation
- Government registry checks

### Enrichment Storage
- Raw responses stored in `s3://enriched/`
- Normalized data written to PostgreSQL
- Feature store updates for real-time access
- Consent and purpose tracking for each data pull

### Data Quality Assurance
- Validation of enriched data elements
- Completeness and accuracy checks
- Conflict resolution for duplicate information
- Confidence scoring for data elements

## Feature Engineering & Training

### Feature Snapshot Creation
- Processed data extraction from `s3://processed/vX`
- Feature store offline snapshot generation
- Model configuration parameterization
- Training dataset assembly

### ML Pipeline Execution
- SageMaker pipeline orchestration
- Training job execution with specified parameters
- Model artifact generation and storage
- Evaluation and validation metrics collection

### Model Registration
- Metadata association with training dataset hash
- Performance metrics recording
- Model card creation and population
- Registry entry with version tracking

## Inference Pipeline

### Real-Time Scoring
- Feature store online access for current data
- Vector database queries for semantic features
- Model endpoint invocation with prepared features
- Result generation and confidence scoring

### Batch Processing
- Scheduled or triggered batch scoring jobs
- SQS queue for job management
- ECS/EKS workers for parallel processing
- Results storage in designated locations

## Logging & Monitoring

### Request/Response Logging
- Complete input/output capture in CloudWatch
- LangSmith integration for LLM interactions
- PII redaction for compliance
- Database linking for audit trails

### Performance Monitoring
- Latency tracking for each pipeline stage
- Error rate and failure pattern analysis
- Resource utilization monitoring
- Cost attribution and optimization

### Data Quality Monitoring
- Schema validation for incoming data
- Outlier detection in feature values
- Completeness and consistency checks
- Drift detection for production data