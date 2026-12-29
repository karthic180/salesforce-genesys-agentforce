# Service Cloud + Genesys IVR + Agentforce Integration

End-to-end Salesforce Service Cloud and Experience Cloud solution demonstrating real-time Genesys Cloud IVR context handoff, automated triage, Omni-Channel priority routing, SLA Entitlement Milestones, and Agentforce pre-call briefs for a UK retail financial support center.

⚡ **[Try the Live Interactive Demo on Experience Cloud](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/)**

> **Scope & Benchmark Caveats (Demo vs. Production):** This repository and the public Experience Cloud simulator use synthetic customer and telephony data in a developer org to demonstrate architecture, routing logic, and UK GDPR minimisation—not a live production deployment. Treat the **60–90 second** re-verification reduction and **15-minute** First Response Milestone as **target/benchmark design metrics** configured for this scenario unless explicitly tagged as measured in a live pilot.

---

### 1. Business Problem & Solution
- **The Challenge:** In high-volume UK retail financial support scenarios, contact center agents spend a benchmark 60–90 seconds re-verifying callers already authenticated in the IVR, while urgent lost/stolen card calls risk missing strict UK regulatory response SLAs.
- **The Solution:**
  1. **Genesys IVR Context Capture:** Ingests `Genesys_IVR_Verified__c`, `conversation_token`, `IVR Intent`, and `Customer Tier` onto the Salesforce `Case`.
  2. **Automated Triage Logic (`UK_Genesys_IVR_Service_Triage`):** Routes verified urgent fraud cases (`P1`) to `UK_Fraud_Urgent_Queue`, resolves routine balance queries via Agentforce self-service, and queues standard inquiries via Omni-Channel.
  3. **Agent Productivity & SLAs:** Stamps a 15-minute target First Response Milestone, generates an Agentforce Pre-Call Brief, and surfaces UK Knowledge articles in a 3-column Service Console.

---

### 2. Payload Contract, Data Classification & Failure Fallbacks

| Payload Field / Signal | Type / Target | Classification | Purpose & Failure Fallback |
| :--- | :--- | :--- | :--- |
| `Genesys_IVR_Verified__c` | Boolean (`Case`) | Internal / Pseudonymised | Records whether IVR authentication passed. If missing or `false`, enforce manual agent re-verification and block `P1` fast-track bypass. |
| `conversation_token` | String / External ID | Pseudonymised | Tokenised Genesys interaction reference; raw voice PINs and card numbers never enter Salesforce. On webhook timeout or null token, log fault and fall back to manual `Case` correlation. |
| `IVR Intent` | Picklist / String | Internal | Drives `UK_Genesys_IVR_Service_Triage` branching (fraud, balance, general). On unknown or malformed intent, route to standard Omni-Channel queue for human triage. |
| `Customer Tier` | Picklist / String | Internal | Informs entitlement and queue weighting. On missing value, default to standard tier; AI is never permitted to mutate account entitlements. |

---

### 3. Visual Walkthrough & Architecture

#### Automated Triage Flow (`UK_Genesys_IVR_Service_Triage`)
![Flow Builder](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/sf%20flow.png?raw=true)

#### Public Experience Cloud Simulator (LWR)
![Experience Cloud Live Demo](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/demo%20page%20sf.png?raw=true)

#### Service Console & Omni-Channel Routing
![Service Console](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/sf%20imon.png?raw=true)

---

### 4. 3-Step Live Demo Test Script (`/sf/`)
1. **Verified P1 Fraud Handoff:** Submit a synthetic `Genesys_IVR_Verified__c = true`, `IVR Intent = Lost/Stolen Card`, `Customer Tier = Priority` scenario and confirm `Case` creation, `UK_Fraud_Urgent_Queue` routing, and the 15-minute milestone target without persisting raw PIN fields.
2. **Routine Balance Deflection & Guardrail Check:** Trigger a routine balance query with a valid `conversation_token` and verify Agentforce grounds the response in approved knowledge while keeping account mutations disabled.
3. **Timeout / Unverified Fallback:** Simulate `Genesys_IVR_Verified__c = false` or a missing `conversation_token` and confirm the flow routes to standard verification/fallback handling rather than failing silently.

---

### 5. Security, UK GDPR & BA/QA Evidence
- **Zero Raw PII Persisted:** Raw voice PINs and full card numbers remain inside Genesys; Salesforce stores only a boolean verification flag (`Genesys_IVR_Verified__c`) and tokenised `conversation_token`.
- **Least-Privilege Access:** Experience Cloud Guest User (`SF Portfolio Profile`) is restricted strictly to `Run Flows` and `Case` creation without read access to internal CRM records.
- **Acceptance-Criteria Checklist (Sanitised):** See `docs/acceptance-criteria.md` for `Given/When/Then` criteria covering IVR context ingestion, `UK_Genesys_IVR_Service_Triage` routing branches, Guest User FLS boundaries, and Agentforce escalation rules.
- **Flow Fault-Path Notes:** See `docs/flow-fault-handling.md` for fault connectors, webhook timeout fallbacks, error logging, and admin alert routing so failed callouts never strand a caller.
- **UAT Reconciliation Summary:** Reconciled sandbox `Case`, `conversation_token`, queue-assignment, and milestone-stamp exports against expected test-matrix outcomes before sign-off—resolving picklist mapping mismatches, duplicate test submissions, and stale knowledge references prior to demo freeze.
