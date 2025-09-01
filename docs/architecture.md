# Architecture & System Documentation

## System Architecture Diagram
```mermaid
graph TD
  User[User]
  Browser[Next.js App (Browser)]
  API[Next.js API Routes]
  Firestore[Firebase Firestore]
  GCP[Google Cloud VM]
  Cloudflare[Cloudflare Tunnel]

  User --> Browser
  Browser -->|HTTPS| Cloudflare
  Cloudflare -->|HTTPS| GCP
  GCP -->|API Calls| Firestore
  Browser -->|Realtime| Firestore
```

## Component Interaction Flowchart
```mermaid
flowchart TD
  A[User submits todo] --> B[Input validated & sanitized]
  B --> C[Add to Firestore]
  C --> D[onSnapshot triggers UI update]
  D --> E[UI re-renders with new data]
```

## Security Architecture & Threat Model
- CSP, security headers, input validation, DOMPurify
- Firestore rules restrict access
- HTTPS enforced end-to-end
- Rate limiting and deletion protection

## Performance & Scalability
- Autoscaling via GCP (Terraform modules)
- CDN via Cloudflare
- Efficient Firestore queries and indexes
