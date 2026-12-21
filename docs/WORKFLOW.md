# Verification workflow
```mermaid
flowchart LR
  A[Shut down VM] --> B[Copy to external disk]
  B --> C{Valid packages?}
  C -->|No| D[Stop and investigate]
  C -->|Yes| E{Contents match?}
  E -->|No| D
  E -->|Yes| F[Test restore on a copy]
```
