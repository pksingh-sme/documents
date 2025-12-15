# Module Connections Diagram

This document provides detailed diagrams showing how different modules and services connect within the fintech system, organized by functional areas.

## Frontend Module Connections

```mermaid
graph LR
    A[React SPA] --> B{Authentication}
    B --> C[Cognito/Okta]
    C --> D[User Session]
    D --> E[API Gateway]
    E --> F[ALB]
    F --> G[FastAPI Backend]
    
    A --> H{Asset Delivery}
    H --> I[CloudFront CDN]
    I --> J[WAF]
    J --> K[S3 Static Assets]
    
    G --> L{Data Operations}
    L --> M[Upload Request]
    M --> N[Pre-signed S3 URL]
    A --> O[Direct S3 Upload]
    
    style A fill:#e3f2fd
    style B fill:#bbdefb
    style C fill:#90caf9
    style D fill:#64b5f6
    style E fill:#42a5f5
    style F fill:#1e88e5
    style G fill:#1976d2
    style H fill:#e1f5fe
    style I fill:#b3e5fc
    style J fill:#81d4fa
    style K fill:#4fc3f7
    style L fill:#e8f5e9
    style M fill:#c8e6c9
    style N fill:#a5d6a7
    style O fill:#81c784
```

## Backend Module Connections

```mermaid
graph TB
    A[FastAPI Backend] --> B{Request Processing}
    B --> C[Input Validation]
    C --> D[Business Logic]
    D --> E[Response Generation]
    
    A --> F{Data Access}
    F --> G[(PostgreSQL RDS)]
    F --> H[(Redis Cache)]
    F --> I[S3 Storage]
    F --> J[SageMaker Feature Store]
    
    A --> K{External Services}
    K --> L[Integration Gateway]
    L --> M[Third-Party APIs]
    
    A --> N{ML Services}
    N --> O[Prompt Management]
    O --> P[LangSmith]
    N --> Q[Model Inference]
    Q --> R[SageMaker Endpoints]
    
    A --> S{Security}
    S --> T[Cognito/Okta]
    S --> U[KMS Encryption]
    S --> V[Secrets Manager]
    
    style A fill:#1976d2
    style B fill:#1565c0
    style C fill:#0d47a1
    style D fill:#0d47a1
    style E fill:#0d47a1
    style F fill:#e3f2fd
    style G fill:#bbdefb
    style H fill:#90caf9
    style I fill:#64b5f6
    style J fill:#42a5f5
    style K fill:#fce4ec
    style L fill:#f8bbd0
    style M fill:#f48fb1
    style N fill:#f1f8e9
    style O fill:#dcedc8
    style P fill:#c5e1a5
    style Q fill:#aed581
    style R fill:#9ccc65
    style S fill:#e0f2f1
    style T fill:#b2dfdb
    style U fill:#80cbc4
    style V fill:#4db6ac
```

## Storage Module Connections

```mermaid
graph TB
    A[S3 Raw Data] --> B{Data Processing}
    B --> C[Lambda Parser]
    C --> D[S3 Processed Data]
    D --> E[Glue Data Catalog]
    
    D --> F{Feature Engineering}
    F --> G[SageMaker Feature Store]
    G --> H[Online Store]
    G --> I[Offline Store]
    
    D --> J{Model Training}
    J --> K[SageMaker Pipelines]
    K --> L[S3 Model Artifacts]
    L --> M[SageMaker Model Registry]
    
    A --> N{Enrichment}
    N --> O[Integration Gateway]
    O --> P[Third-Party Data]
    P --> Q[S3 Enriched Data]
    Q --> R[PostgreSQL RDS]
    Q --> S[Graph DB]
    
    D --> T{Vectorization}
    T --> U[Embedding Models]
    U --> V[Vector DB]
    
    style A fill:#a5d6a7
    style B fill:#81c784
    style C fill:#66bb6a
    style D fill:#4caf50
    style E fill:#388e3c
    style F fill:#f1f8e9
    style G fill:#dcedc8
    style H fill:#c5e1a5
    style I fill:#aed581
    style J fill:#e8f5e9
    style K fill:#c8e6c9
    style L fill:#a5d6a7
    style M fill:#81c784
    style N fill:#fff3e0
    style O fill:#ffe0b2
    style P fill:#ffcc80
    style Q fill:#ffb74d
    style R fill:#ffa726
    style S fill:#ff9800
    style T fill:#f3e5f5
    style U fill:#e1bee7
    style V fill:#ce93d8
```

## ML & AI Module Connections

```mermaid
graph TB
    A[Model Development] --> B{Training Pipeline}
    B --> C[SageMaker Pipelines]
    C --> D[Data Preparation]
    D --> E[Feature Store Snapshot]
    D --> F[Training Data]
    C --> G[Model Training]
    G --> H[Model Evaluation]
    H --> I[Model Registry]
    
    I --> J{Deployment}
    J --> K[Staging Endpoint]
    K --> L[Canary Testing]
    L --> M[Production Endpoint]
    
    M --> N{Inference}
    N --> O[Real-time Scoring]
    O --> P[Feature Store - Online]
    O --> Q[Vector DB]
    O --> R[Graph DB]
    
    N --> S[Batch Scoring]
    S --> T[SQS Queue]
    T --> U[Batch Workers]
    U --> V[Results Storage]
    
    N --> W[Explainability]
    W --> X[SHAP/LIME]
    W --> Y[LLM Explainers]
    X --> Z[Explanation Storage]
    Y --> Z
    
    style A fill:#e8f5e9
    style B fill:#c8e6c9
    style C fill:#a5d6a7
    style D fill:#81c784
    style E fill:#66bb6a
    style F fill:#4caf50
    style G fill:#388e3c
    style H fill:#2e7d32
    style I fill:#1b5e20
    style J fill:#f1f8e9
    style K fill:#dcedc8
    style L fill:#c5e1a5
    style M fill:#aed581
    style N fill:#f3e5f5
    style O fill:#e1bee7
    style P fill:#ce93d8
    style Q fill:#ba68c8
    style R fill:#ab47bc
    style S fill:#d1c4e9
    style T fill:#b39ddb
    style U fill:#9575cd
    style V fill:#7e57c2
    style W fill:#e0f2f1
    style X fill:#b2dfdb
    style Y fill:#80cbc4
    style Z fill:#4db6ac
```

## Prompt Management Module Connections

```mermaid
graph TB
    A[Prompt Repository] --> B{Version Control}
    B --> C[Git Monorepo]
    C --> D[Prompt Metadata]
    C --> E[Prompt Tests]
    
    A --> F{Prompt Management}
    F --> G[LangSmith/PromptFlow]
    G --> H[Prompt Logging]
    G --> I[Prompt Monitoring]
    G --> J[Prompt Testing]
    
    A --> K{Prompt Retrieval}
    K --> L[Vector DB]
    L --> M[Embedding Models]
    K --> N[RAG Selection]
    
    G --> O{LLM Integration}
    O --> P[Model Endpoints]
    O --> Q[FastAPI Backend]
    
    style A fill:#fce4ec
    style B fill:#f8bbd0
    style C fill:#f48fb1
    style D fill:#ec407a
    style E fill:#e91e63
    style F fill:#f3e5f5
    style G fill:#e1bee7
    style H fill:#ce93d8
    style I fill:#ba68c8
    style J fill:#ab47bc
    style K fill:#e0f2f1
    style L fill:#b2dfdb
    style M fill:#80cbc4
    style N fill:#4db6ac
    style O fill:#e8f5e9
    style P fill:#c8e6c9
    style Q fill:#a5d6a7
```

## Observability & Monitoring Connections

```mermaid
graph TB
    A[Application Components] --> B{Telemetry Collection}
    B --> C[CloudWatch Agents]
    B --> D[Prometheus Exporters]
    
    C --> E[CloudWatch]
    D --> F[Prometheus Server]
    F --> G[Grafana]
    
    A --> H{LLM Monitoring}
    H --> I[LangSmith]
    I --> J[Prompt Tracking]
    I --> K[Token Usage]
    I --> L[Performance Metrics]
    
    A --> M{Alerting}
    M --> N[SNS]
    N --> O[PagerDuty]
    N --> P[Slack]
    
    E --> Q{Dashboards}
    Q --> R[Operational Metrics]
    F --> Q
    G --> R
    I --> S[LLM Performance]
    S --> R
    
    style A fill:#e3f2fd
    style B fill:#bbdefb
    style C fill:#90caf9
    style D fill:#64b5f6
    style E fill:#42a5f5
    style F fill:#1e88e5
    style G fill:#1976d2
    style H fill:#f1f8e9
    style I fill:#dcedc8
    style J fill:#c5e1a5
    style K fill:#aed581
    style L fill:#9ccc65
    style M fill:#e8eaf6
    style N fill:#c5cae9
    style O fill:#9fa8da
    style P fill:#7986cb
    style Q fill:#e0f2f1
    style R fill:#b2dfdb
    style S fill:#80cbc4
```

These diagrams show the detailed connections between different modules and services in the fintech system. Each diagram focuses on a specific functional area, making it easier to understand how components interact within and across modules.