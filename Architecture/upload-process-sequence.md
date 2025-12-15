# Upload → Parse → Enrich → Score Flow Sequence

```mermaid
sequenceDiagram
    participant User
    participant Frontend
    participant Backend
    participant S3
    participant Parser
    participant Enricher
    participant FeatureStore
    participant Model
    participant Database

    User->>Frontend: Upload resume
    Frontend->>Backend: Request upload URL
    Backend->>S3: Generate pre-signed URL
    Backend-->>Frontend: Return pre-signed URL
    Frontend->>S3: Upload resume directly
    S3-->>Backend: Upload notification
    Backend->>Database: Store consent snapshot
    Backend->>Parser: Trigger parsing job
    Parser->>S3: Download raw resume
    Parser->>Parser: Parse resume to JSON
    Parser->>S3: Store processed JSON
    Parser->>Database: Update processing status
    Parser->>Enricher: Trigger enrichment
    Enricher->>S3: Retrieve processed data
    Enricher->>External: Call third-party APIs
    External-->>Enricher: Return enrichment data
    Enricher->>S3: Store enriched data
    Enricher->>Database: Store enrichment results
    Enricher->>FeatureStore: Update features
    FeatureStore-->>Enricher: Confirm feature update
    Enricher->>Model: Trigger scoring
    Model->>FeatureStore: Retrieve features
    Model->>Model: Generate score
    Model->>Database: Store score and explanation
    Database-->>Backend: Notify completion
    Backend-->>Frontend: Return results
    Frontend-->>User: Display score and explanation
```