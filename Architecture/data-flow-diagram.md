# Data Flow Diagram

This document provides a comprehensive view of how data flows through the entire fintech system, from ingestion to final decision and reporting.

```mermaid
graph LR
    subgraph "Data Ingestion"
        A[Customer] --> B[React SPA]
        B --> C[FastAPI Backend]
        C --> D[Pre-signed S3 URL]
        B --> E[S3 Raw Bucket]
    end
    
    subgraph "Data Processing"
        E --> F[Lambda Parser]
        F --> G[S3 Processed Bucket]
        G --> H[Glue Data Catalog]
    end
    
    subgraph "Data Enrichment"
        G --> I[Integration Gateway]
        I --> J[Third-Party APIs]
        J --> K[S3 Enriched Bucket]
        K --> L[PostgreSQL RDS]
        K --> M[Graph DB]
    end
    
    subgraph "Feature Engineering"
        G --> N[Feature Computation]
        N --> O[SageMaker Feature Store]
    end
    
    subgraph "Model Training"
        G --> P[Training Pipeline]
        O --> P
        P --> Q[Model Artifacts]
        Q --> R[SageMaker Model Registry]
    end
    
    subgraph "Model Deployment"
        R --> S[Model Endpoint]
        S --> T[ECS/EKS Cluster]
    end
    
    subgraph "Inference"
        O --> U[Real-time Scoring]
        M --> U
        U --> S
        S --> V[Scoring Results]
    end
    
    subgraph "Prompt Management"
        W[Prompt Repository] --> X[LangSmith]
        X --> Y[LLM Endpoints]
        Y --> V
    end
    
    subgraph "Decision Engine"
        V --> Z[Decision Engine]
        L --> Z
        M --> Z
    end
    
    subgraph "Output & Storage"
        Z --> AA[Final Decision]
        AA --> AB[Customer Notification]
        A --> AB
        AA --> AC[PostgreSQL RDS]
        AA --> AD[Reporting & Analytics]
    end
    
    subgraph "Monitoring & Observability"
        C --> AE[CloudWatch]
        S --> AE
        X --> AF[LangSmith Monitoring]
        AE --> AG[Grafana Dashboards]
        AF --> AG
    end
    
    style A fill:#e3f2fd
    style B fill:#bbdefb
    style C fill:#90caf9
    style D fill:#64b5f6
    style E fill:#42a5f5
    style F fill:#1e88e5
    style G fill:#1976d2
    style H fill:#1565c0
    style I fill:#f3e5f5
    style J fill:#e1bee7
    style K fill:#ce93d8
    style L fill:#ba68c8
    style M fill:#ab47bc
    style N fill:#e8f5e9
    style O fill:#c8e6c9
    style P fill:#a5d6a7
    style Q fill:#81c784
    style R fill:#66bb6a
    style S fill:#4caf50
    style T fill:#388e3c
    style U fill:#2e7d32
    style V fill:#1b5e20
    style W fill:#fce4ec
    style X fill:#f8bbd0
    style Y fill:#f48fb1
    style Z fill:#ec407a
    style AA fill:#e91e63
    style AB fill:#d81b60
    style AC fill:#c2185b
    style AD fill:#ad1457
    style AE fill:#e0f2f1
    style AF fill:#b2dfdb
    style AG fill:#80cbc4
```

## Detailed Data Flow Steps

### 1. Data Ingestion Flow
1. **Customer** uploads documents through the **React SPA**
2. **FastAPI Backend** generates a **Pre-signed S3 URL**
3. **React SPA** uploads directly to **S3 Raw Bucket**
4. **S3 Event** triggers the processing pipeline

### 2. Data Processing Flow
1. **Lambda Parser** processes raw documents
2. Structured data stored in **S3 Processed Bucket**
3. Metadata registered in **Glue Data Catalog**

### 3. Data Enrichment Flow
1. **Integration Gateway** orchestrates third-party data retrieval
2. External data from **Third-Party APIs** stored in **S3 Enriched Bucket**
3. Normalized data stored in **PostgreSQL RDS** and **Graph DB**

### 4. Feature Engineering Flow
1. **Feature Computation** processes data from **S3 Processed Bucket**
2. Features stored in **SageMaker Feature Store** (both online and offline)

### 5. Model Training Flow
1. **Training Pipeline** pulls data from **S3 Processed Bucket** and **Feature Store**
2. Model artifacts stored in **SageMaker Model Registry**

### 6. Model Deployment Flow
1. **Model Registry** deploys models to **Model Endpoints**
2. Endpoints hosted on **ECS/EKS Cluster**

### 7. Inference Flow
1. **Real-time Scoring** retrieves features from **Feature Store** and **Graph DB**
2. Scoring requests sent to **Model Endpoints**
3. Results returned to scoring service

### 8. Prompt Management Flow
1. **Prompt Repository** stores prompt templates
2. **LangSmith** manages prompt selection and tracking
3. **LLM Endpoints** process prompts for explainability

### 9. Decision Engine Flow
1. **Decision Engine** combines model scores, database data, and graph relationships
2. Final decisions stored in **PostgreSQL RDS**
3. **Customer Notifications** sent with decisions

### 10. Monitoring & Observability Flow
1. **CloudWatch** collects metrics from backend services
2. **LangSmith** tracks prompt performance and LLM usage
3. **Grafana Dashboards** display operational and business metrics

## Data Flow Characteristics

### Real-time Processing
- Customer uploads and initial processing
- Real-time scoring and decisioning
- Immediate customer notifications

### Batch Processing
- Periodic model training
- Bulk data enrichment
- Reporting and analytics generation

### Security & Compliance
- All data encrypted in transit and at rest
- Audit trails for all data access
- Compliance reporting integrated throughout

### Scalability
- Auto-scaling for processing workloads
- Distributed storage across multiple services
- Load balancing for high availability

This data flow diagram shows how information moves through the system from initial customer interaction to final decision and reporting, highlighting the key integration points between different services and modules.