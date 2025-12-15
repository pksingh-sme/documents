# Technical Architecture Diagram

This document provides a comprehensive technical architecture diagram showing how all components, services, and modules are interconnected in the fintech system.

```mermaid
graph TD
    subgraph "Frontend Layer"
        A[React SPA] --> B{CloudFront CDN}
        B --> C[WAF]
        C --> D[API Gateway]
    end

    subgraph "API & Orchestration Layer"
        D --> E[ALB]
        E --> F[FastAPI Orchestrator]
        F --> G[(Redis Cache)]
        F --> H[(PostgreSQL RDS)]
    end

    subgraph "Storage Layer"
        I[S3 Raw Bucket] --> J[S3 Processed Bucket]
        J --> K[S3 Models Bucket]
        K --> L[S3 Enriched Bucket]
        I --> M[Glue Data Catalog]
        J --> M
        K --> M
        L --> M
    end

    subgraph "ML & AI Services"
        N[SageMaker Feature Store] --> O[SageMaker Model Registry]
        O --> P[SageMaker Endpoints]
        P --> Q[Containerized Models]
        Q --> R[ECS/EKS Cluster]
        N --> S[Pinecone/Weaviate Vector DB]
        S --> T[Neo4j/Neptune Graph DB]
    end

    subgraph "Data Processing"
        U[Lambda Functions] --> I
        V[Batch Workers] --> J
        V --> W[SQS Queue]
        W --> V
    end

    subgraph "Prompt Management"
        X[Prompt Repository<br/>Git Monorepo] --> Y[LangSmith/PromptFlow]
        Y --> Z[Prompt Validation CLI]
        X --> S
    end

    subgraph "Third-Party Integrations"
        AA[Integration Gateway] --> AB[Equifax API]
        AA --> AC[LinkedIn API]
        AA --> AD[Registry APIs]
        AA --> AE[Banking APIs]
    end

    subgraph "Security & Compliance"
        AF[Cognito/Okta IdP] --> F
        AG[KMS Encryption] --> I
        AG --> H
        AH[Secrets Manager] --> F
        AI[CloudTrail] --> AJ[Audit Logs S3]
    end

    subgraph "Monitoring & Observability"
        AK[CloudWatch] --> AL[Prometheus/Grafana]
        AM[LangSmith] --> AN[OpenSearch]
        AO[SNS Alerts] --> AP[PagerDuty]
    end

    subgraph "CI/CD & Infrastructure"
        AQ[GitHub Actions] --> AR[Terraform/CDK]
        AS[Docker Images ECR] --> R
        AT[Model Pipeline] --> O
    end

    %% Connections between layers
    F --> I
    F --> N
    F --> AA
    F --> Y
    U --> F
    V --> F
    AA --> I
    H --> T
    N --> H
    Y --> Q
    AR --> E
    AR --> I
    AR --> H
    AR --> N
    AR --> S
    AR --> T
    AM --> F
    AK --> F
    AL --> F
    AN --> H
    
    style A fill:#e3f2fd
    style B fill:#bbdefb
    style C fill:#90caf9
    style D fill:#64b5f6
    style E fill:#42a5f5
    style F fill:#1e88e5
    style G fill:#e8f5e9
    style H fill:#c8e6c9
    style I fill:#a5d6a7
    style J fill:#81c784
    style K fill:#66bb6a
    style L fill:#4caf50
    style M fill:#388e3c
    style N fill:#f1f8e9
    style O fill:#dcedc8
    style P fill:#c5e1a5
    style Q fill:#aed581
    style R fill:#9ccc65
    style S fill:#f3e5f5
    style T fill:#e1bee7
    style U fill:#d1c4e9
    style V fill:#b39ddb
    style W fill:#9575cd
    style X fill:#fce4ec
    style Y fill:#f8bbd0
    style Z fill:#f48fb1
    style AA fill:#fff3e0
    style AB fill:#ffe0b2
    style AC fill:#ffcc80
    style AD fill:#ffb74d
    style AE fill:#ffa726
    style AF fill:#e0f2f1
    style AG fill:#b2dfdb
    style AH fill:#80cbc4
    style AI fill:#4db6ac
    style AJ fill:#26a69a
    style AK fill:#e8eaf6
    style AL fill:#c5cae9
    style AM fill:#9fa8da
    style AN fill:#7986cb
    style AO fill:#5c6bc0
    style AP fill:#3949ab
    style AQ fill:#efebe9
    style AR fill:#d7ccc8
    style AS fill:#bcaaa4
    style AT fill:#a1887f
```

## Component Descriptions

### Frontend Layer
- **React SPA**: Single Page Application providing the user interface
- **CloudFront CDN**: Content delivery network for static assets
- **WAF**: Web Application Firewall for security protection
- **API Gateway**: Entry point for all API requests

### API & Orchestration Layer
- **ALB**: Application Load Balancer distributing traffic
- **FastAPI Orchestrator**: Main backend service handling business logic
- **Redis Cache**: In-memory cache for performance optimization
- **PostgreSQL RDS**: Relational database for transactional data

### Storage Layer
- **S3 Raw Bucket**: Storage for uploaded raw documents
- **S3 Processed Bucket**: Storage for parsed and processed data
- **S3 Models Bucket**: Storage for machine learning models
- **S3 Enriched Bucket**: Storage for enriched data from third parties
- **Glue Data Catalog**: Metadata repository for all data assets

### ML & AI Services
- **SageMaker Feature Store**: Centralized feature storage for ML
- **SageMaker Model Registry**: Model versioning and deployment management
- **SageMaker Endpoints**: Hosted model inference services
- **Containerized Models**: Docker containers running ML models
- **ECS/EKS Cluster**: Container orchestration platform
- **Pinecone/Weaviate Vector DB**: Vector database for embeddings
- **Neo4j/Neptune Graph DB**: Graph database for entity relationships

### Data Processing
- **Lambda Functions**: Serverless functions for real-time processing
- **Batch Workers**: Services for batch processing jobs
- **SQS Queue**: Message queue for job distribution

### Prompt Management
- **Prompt Repository**: Git-based storage for prompt templates
- **LangSmith/PromptFlow**: Prompt management and monitoring
- **Prompt Validation CLI**: Command-line tool for prompt validation

### Third-Party Integrations
- **Integration Gateway**: Centralized service for external API calls
- **Equifax API**: Credit verification services
- **LinkedIn API**: Employment verification services
- **Registry APIs**: Government and professional registry access
- **Banking APIs**: Financial institution data access

### Security & Compliance
- **Cognito/Okta IdP**: Identity provider for authentication
- **KMS Encryption**: Key management service for data encryption
- **Secrets Manager**: Secure storage for application secrets
- **CloudTrail**: Audit logging service
- **Audit Logs S3**: Immutable storage for audit records

### Monitoring & Observability
- **CloudWatch**: AWS monitoring service
- **Prometheus/Grafana**: Open-source monitoring and visualization
- **LangSmith**: LLM application monitoring
- **OpenSearch**: Log aggregation and search
- **SNS Alerts**: Notification service
- **PagerDuty**: Incident management platform

### CI/CD & Infrastructure
- **GitHub Actions**: Continuous integration and deployment
- **Terraform/CDK**: Infrastructure as code tools
- **Docker Images ECR**: Container image registry
- **Model Pipeline**: ML pipeline automation

This diagram shows the complete technical architecture with all major components and their interconnections. Each color represents a different functional area of the system, making it easy to understand the relationships between different services and modules.