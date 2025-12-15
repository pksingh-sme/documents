# Practical Choices & Recommended AWS Services (Concise)

## Storage Services

### Primary Storage
- **Amazon S3**: Raw and processed data storage
  - Versioning enabled for audit trails
  - SSE-KMS encryption for data protection
  - Lifecycle policies for cost optimization

### Archival Storage
- **Amazon Glacier**: Long-term data archival
  - Compliance retention policies
  - Cost-effective cold storage
  - Expedited retrieval options

## Database Services

### Transactional Database
- **Amazon Aurora PostgreSQL**: Primary relational database
  - Multi-AZ deployment for high availability
  - Automated backups and point-in-time recovery
  - Read replicas for scaling read operations

### Vector Database
Options:
1. **Pinecone**: Managed vector database service
   - Serverless architecture
   - Automatic scaling
   - Built-in similarity search

2. **Weaviate**: Self-hosted option on EKS
   - Custom deployment control
   - Open-source flexibility
   - Kubernetes-native orchestration

### Graph Database
Options:
1. **Amazon Neptune**: Managed graph database
   - High availability and durability
   - SPARQL and Gremlin query support
   - Integration with AWS ecosystem

2. **Neo4j**: Self-managed on EC2/EKS
   - Enterprise features and plugins
   - Community edition availability
   - Flexible deployment options

## ML Services

### Feature Store
- **Amazon SageMaker Feature Store**: Online and offline feature storage
  - Real-time feature retrieval
  - Batch feature computation
  - Built-in security and governance

### Model Training & Registry
Options:
1. **Amazon SageMaker**: End-to-end ML platform
   - Built-in algorithms and frameworks
   - Distributed training capabilities
   - Model registry and governance

2. **MLflow**: Open-source alternative
   - Multi-cloud compatibility
   - Custom model support
   - Extensible architecture

## Compute Services

### Container Orchestration
Options:
1. **Amazon EKS**: Managed Kubernetes service
   - Automated control plane management
   - Integration with AWS services
   - Extensive ecosystem support

2. **Amazon ECS with Fargate**: Serverless containers
   - Simplified cluster management
   - Pay-per-use pricing model
   - Integrated AWS service experience

### Queuing & Event Processing
- **Amazon SQS**: Message queuing service
  - Decoupled application architecture
  - Scalable message buffering
  - Dead letter queue support

- **Amazon EventBridge**: Event routing and processing
  - Event-driven architectures
  - Integration with SaaS applications
  - Custom event patterns

## Security Services

### Secret Management
Options:
1. **AWS Secrets Manager**: Managed secret storage
   - Automated rotation capabilities
   - Fine-grained access control
   - Integration with AWS services

2. **HashiCorp Vault**: Self-managed option
   - Multi-cloud secret management
   - Extensive plugin ecosystem
   - Advanced security features

## Observability Services

### Monitoring & Logging
- **Amazon CloudWatch**: Comprehensive monitoring
  - Metrics collection and visualization
  - Log aggregation and analysis
  - Automated alarm configuration

- **OpenSearch Service**: Log analytics platform
  - Full-text search capabilities
  - Custom dashboard creation
  - Integration with SIEM tools

### LLM Observability
- **LangSmith**: LLM application monitoring
  - Prompt tracking and analysis
  - Performance benchmarking
  - Cost and usage monitoring

## Infrastructure Services

### CI/CD Pipeline
- **GitHub Actions**: Workflow automation
  - Code build and test execution
  - Container image scanning
  - Automated deployment pipelines

### Infrastructure as Code
Options:
1. **Terraform**: Declarative infrastructure
   - Multi-cloud support
   - Large provider ecosystem
   - State management

2. **AWS CDK**: Infrastructure as code in familiar languages
   - TypeScript, Python, Java, C# support
   - Construct-based abstraction
   - Seamless AWS integration