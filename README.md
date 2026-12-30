# UK Retail Banking: Genesys IVR, Agentforce & Service Cloud Portal

[![Live Demo](https://shields.io)](https://site.com)
[![Role](https://shields.io)]()
[![Status](https://shields.io)]()

## 1. Executive Summary & Business Context
**Client:** Apex UK Retail Bank (Simulated Financial Services Enterprise)  
**Challenge:** The UK contact centre experienced high call abandonment and SLA breaches during peak hours. Routine servicing requests (such as updating a UK postal address) clogged phone queues, delaying urgent fraud and lost/stolen card cases.  
**Solution:** Designed and configured an end-to-end omnichannel service architecture combining **Salesforce Service Cloud**, **LWR Experience Cloud**, **Agentforce**, and an interactive **Genesys Cloud IVR Triage Simulator**.

### Key Outcomes & Target KPIs
* **35% Call Deflection:** Routine intents (*Update UK Postal Address*) are deflected to digital self-service and Agentforce before reaching a live agent.
* **15-Minute First Response SLA:** Verified high-urgency callers (*Card Lost or Stolen*) automatically trigger a high-priority Case, attach a 15-minute Entitlement Milestone, and route via Omni-Channel.
* **Zero-Cost Permanent Architecture:** Built on a persistent Salesforce Developer Edition LWR site with GitHub Pages documentation.

---

## 2. Live Interactive Demo
* **Portal URL:** [Launch UK Retail Banking LWR Demo Site](https://site.com)
* **How to Test on the Live Page:**
  1. **Support Case Deflection Widget:** Select *Update UK Postal Address* under Support Topic to experience guided self-service deflection.
  2. **UK Genesys IVR Service Triage Simulator:** Select an *IVR Intent* (e.g., `Card Lost or Stolen`), *Customer Tier* (`Standard Retail` vs. `Premier`), and *Verification Status* (`Verified`) to test automated triage outcomes, SLA assignment, and Omni-Channel routing logic.

---

## 3. End-to-End Solution Architecture

```mermaid
flowchart TD
    A[UK Retail Customer] -->|Inbound Phone Call| B(Genesys Cloud IVR Triage)
    A -->|Digital Portal Visit| C(LWR Experience Cloud)
    
    B --> D{IVR Intent & ID Verification}
    D -->|Routine: Update UK Postal Address| E[Digital SMS Deflection to Agentforce]
    D -->|Urgent: Card Lost or Stolen + Verified| F[Create Priority 1 Case via API/Flow]
    
    C --> G[Support Case Deflection Flow]
    G -->|Self-Service Completed| H[Deflected - Logged for Analytics]
    G -->|Escalation Required| F
    
    F --> I[Salesforce Service Cloud]
    I --> J[Attach 15-Min First Response SLA Milestone]
    I --> K[Omni-Channel Routing: Fraud & Card Security Queue]
    K --> L[Service Console Screen Pop + Knowledge Sidebar]
```

---

## 4. Consultant Documentation Repository
* **[01-Business-Requirements/User-Stories-Backlog.md](./01-Business-Requirements/User-Stories-Backlog.md)** — Agile user stories, acceptance criteria, and UK GDPR compliance rules.
* **[02-Solution-Architecture/Solution-Design-Doc.md](./02-Solution-Architecture/Solution-Design-Doc.md)** — Fit-Gap analysis, LWR vs. Aura decision matrix, Genesys CX Cloud integration blueprint, and security model.
* **[03-Testing-and-Deployment/Requirement-Traceability.md](./03-Testing-and-Deployment/Requirement-Traceability.md)** — Requirement Traceability Matrix (RTM) linking business goals to build components and test cases.
* **[03-Testing-and-Deployment/UAT-Test-Scripts.md](./03-Testing-and-Deployment/UAT-Test-Scripts.md)** — End-to-end UAT test scripts and resolved defect log (`DEF-001`).
