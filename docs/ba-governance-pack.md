# BA & Governance Artefact Pack: Service Cloud, Genesys IVR & Agentforce

**Author:** Karthic Sinnadurai | Salesforce Certified Business Analyst, Platform Administrator & Agentforce Specialist

**Repository:** [karthic180/salesforce-genesys-agentforce](https://github.com/karthic180/salesforce-genesys-agentforce)

**Live Simulator:** [Experience Cloud Demo (`/sf/`)](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/)

> **Scope & Benchmark Caveat:** This artefact pack documents the functional requirements, governance guardrails, and UAT verification model for the UK retail financial support reference architecture. Sandbox figures (60–90s ID&V saving, 15-minute urgent milestone) represent target design benchmarks; live production outcomes referenced in portfolio summaries reflect measured Service Cloud operational improvements.

---

## 1. As-Is vs. To-Be Process Map

```mermaid
flowchart LR
    subgraph ASIS["AS-IS: Fragmented Intake & Manual Re-Verification"]
        A1[Customer Calls IVR] --> A2[Generic Queue Routing]
        A2 --> A3[Agent Re-Verifies Caller: 60-90s]
        A3 --> A4[Manual Triage & Re-Transfer]
        A4 --> A5[Delayed SLA Start & Repeat Contact]
    end

    subgraph TOBE["TO-BE: Guardrailed Flow + Agentforce Triage"]
        B1[IVR Captures Verified Flag, Intent & Tier] --> B2{Verified & Urgent Fraud?}
        B2 -- Yes --> B3[Flow Routes P1 to Urgent Queue + Stamps 15m Milestone]
        B2 -- No / Routine --> B4[Agentforce KCS Grounded Self-Service]
        B4 -- Low Confidence / Exception --> B5[Omni-Channel Queue + Pre-Call Brief]
        B4 -- Resolved --> B6[Auto-Log Deflected Case]
    end

```

---

## 2. User Stories & Gherkin Acceptance Criteria

### US-01: Verified Urgent Fraud Priority Routing

* **Story:** *As a* Fraud Operations Lead, *I want* IVR-verified lost or stolen card cases routed immediately to `UK_Fraud_Urgent_Queue` with a 15-minute First Response Milestone, *so that* urgent UK regulatory SLAs are never breached.
* **Acceptance Criteria:**
* **Given** an incoming telephony payload contains `Genesys_IVR_Verified__c = true` and `IVR_Intent__c = "Lost_Stolen_Card"`
* **When** `UK_Genesys_IVR_Service_Triage` executes on `Case` creation
* **Then** the `Case` is assigned to `UK_Fraud_Urgent_Queue`, Priority is set to `P1`, and the 15-minute First Response Milestone timer starts immediately.
* **Non-Functional / Security Rule:** Raw voice PINs and full card PANs must remain inside Genesys and never persist in Salesforce fields or debug logs.



### US-02: Unverified Caller & Webhook Timeout Fallback

* **Story:** *As a* Service Team Leader, *I want* unverified callers or incomplete IVR payloads to bypass fast-track routing and enforce manual agent ID&V, *so that* account security holds during telephony degradation or partial handoffs.
* **Acceptance Criteria:**
* **Given** `Genesys_IVR_Verified__c = false` OR `conversation_token` is null or timed out
* **When** the `Case` enters triage
* **Then** `P1` fast-track bypass is blocked, the `Case` routes to the standard verification queue, and an on-screen alert prompts the agent to complete manual ID&V.
* **Fault-Handling Rule:** Any callout or mapping exception triggers a Flow fault connector that logs the correlation token and avoids silent caller drops.



### US-03: Agentforce Knowledge-Grounded Deflection & Context Handoff

* **Story:** *As a* Contact Centre Manager, *I want* Agentforce to answer routine balance and policy queries strictly from published UK Knowledge articles and transfer ambiguous queries with full context, *so that* avoidable queue demand drops without hallucinated advice.
* **Acceptance Criteria:**
* **Given** a customer submits a routine inquiry with a valid `conversation_token`
* **When** Agentforce retrieves a published, UK-scoped `Knowledge__kav` article above the confidence threshold
* **Then** it delivers a grounded response without mutating `Account`, `Case` priority, or `Entitlement` records; if confidence drops below threshold or a billing/account exception is detected, it transfers to Omni-Channel with a structured pre-call brief.



---

## 3. Requirements Traceability Matrix (RTM)

| Business KPI | Story ID | Salesforce Configuration / Flow Component | UAT Test ID | Status |
| --- | --- | --- | --- | --- |
| Cut repeat ID&V & accelerate urgent SLA response | `US-01` | Flow `UK_Genesys_IVR_Service_Triage`, `UK_Fraud_Urgent_Queue`, Entitlement Milestone | `UAT-01`, `UAT-02` | Passed |
| Enforce UK GDPR minimisation & fail-safe fallback | `US-01`, `US-02` | Field-Level Security, `SF Portfolio Profile` Guest permissions, Flow Fault Connector | `UAT-03`, `UAT-04` | Passed |
| Reduce avoidable routine queue volume | `US-03` | Agentforce Service Agent, `Knowledge__kav` metadata filters, Pre-Call Brief prompt | `UAT-05`, `UAT-06` | Passed |

---

## 4. Pre-Release Data Reconciliation Specification (Cutover Check)

| Object / Feed | Validation Check | Rule / Threshold | Action on Anomaly |
| --- | --- | --- | --- |
| `Case` | Mandatory triage fields populated | `0` nulls on `Origin`, `Status`, `Priority`, `IVR_Intent__c` | Block cutover; map unmapped legacy codes to default picklist values |
| `VoiceCall` / Token | Duplicate or orphan `conversation_token` | `1:1` match between telephony interaction log and Salesforce `Case` | Deduplicate staging extract; route orphan tokens to reconciliation log |
| `Knowledge__kav` | Article status & regional validity | `PublishStatus = 'Online'` and `ValidationStatus = 'Validated'` | Archive stale or overlapping articles before Agentforce indexing |
| Experience Cloud Guest | Least-privilege object & FLS audit | Guest profile holds `Create` on `Case` + `Run Flows` only; `0` internal `Read` permissions | Revoke excess permissions prior to Experience Cloud site publish |

---
