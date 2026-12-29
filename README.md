## 1. Business Problem & Solution

* **The Challenge:** In high-volume UK retail financial services, agents spend a benchmark 60–90 seconds re-verifying callers already authenticated in the IVR, urgent lost/stolen card calls risk missing strict response SLAs, and formal customer complaints require mandatory UK FCA DISP logging, root-cause categorisation, and non-deflection to human specialists.
* **The Solution:**
  1. **Genesys IVR Context Capture:** Ingests `Genesys_IVR_Verified__c`, `conversation_token`, `IVR Intent` (including `Complaint_Escalation`), and `Customer Tier` onto the Salesforce `Case`.
  2. **Deterministic Triage & Complaints Flow (`UK_Genesys_IVR_Service_Triage`):** Routes verified urgent fraud cases (`P1`) to `UK_Fraud_Urgent_Queue`, routes formal complaints or regulatory distress signals (`FCA_Complaint`) to `UK_Complaints_Resolution_Queue` with a mandatory 3-day Summary Resolution Communication (SRC) / 8-week final response milestone, and directs routine inquiries to Agentforce.
  3. **Agentforce Guardrails & Pre-Call Briefs:** Resolves routine balance/policy queries strictly from UK `Knowledge__kav` articles, detects unflagged complaint language mid-chat to trigger immediate human handoff, and generates a structured Pre-Call Brief in the 3-column Service Console.

## 2. Payload Contract, Data Classification & Failure Fallbacks

| Payload Field / Signal | Type / Target | Classification | Purpose & Failure Fallback |
| :--- | :--- | :--- | :--- |
| `Genesys_IVR_Verified__c` | Boolean (`Case`) | Internal / Pseudonymised | Records whether IVR authentication passed. If missing or `false`, enforce manual agent re-verification and block `P1` fast-track bypass. |
| `conversation_token` | String / External ID | Pseudonymised | Tokenised Genesys interaction reference; raw voice PINs and card numbers never enter Salesforce. On webhook timeout or null token, log fault and fall back to manual `Case` correlation. |
| `IVR Intent` | Picklist / String | Internal | Drives `UK_Genesys_IVR_Service_Triage` branching (`Lost_Stolen_Card`, `Complaint_Escalation`, `Balance_Query`, `General`). On unknown or malformed intent, route to standard Omni-Channel queue for human triage. |
| `AI_Complaint_Signal__c` | Boolean / Confidence | Internal | Flags expressions of dissatisfaction or financial loss detected by Agentforce. Immediately disables autonomous deflection and routes to `UK_Complaints_Resolution_Queue`. |
| `Customer Tier` | Picklist / String | Internal | Informs entitlement and queue weighting. On missing value, default to standard tier; AI is never permitted to mutate account entitlements or issue redress. |

## 3. AI Support & Regulated Complaints Flow (UK FCA DISP Guardrails)

```mermaid
flowchart TD
    IN[Inbound Voice / Chat + IVR Payload] --> CHK1{IVR Verified & Token Valid?}
    CHK1 -- No --> Q_IDV[Route: Standard Verification Queue + Manual ID&V Alert]
    CHK1 -- Yes --> CHK2{Intent = Urgent Fraud?}
    CHK2 -- Yes --> Q_FRD[Route: UK_Fraud_Urgent_Queue - P1 + 15m Milestone]
    CHK2 -- No --> CHK3{Intent = Complaint OR Distress Detected?}
    CHK3 -- Yes --> Q_CMP[Route: UK_Complaints_Resolution_Queue + FCA DISP Milestone]
    CHK3 -- No --> AF[Agentforce KCS Grounded Triage]
    AF --> AF_CHK{Complaint Language / Low Confidence / Account Mutation?}
    AF_CHK -- Yes --> BRIEF[Generate Pre-Call Brief & Escalate to Omni-Channel]
    AF_CHK -- No --> DEF[Deliver Grounded Answer & Auto-Log Deflected Case]

```

## 4. UK Regulated Complaint Detection & Mandatory Human Escalation

* **Story:** *As a* Complaints & Compliance Manager, *I want* any call or chat tagged with `IVR_Intent__c = "Complaint_Escalation"` or exhibiting dissatisfaction/financial-loss language during Agentforce triage to bypass AI deflection and route to `UK_Complaints_Resolution_Queue`, *so that* UK FCA DISP logging, root-cause tracking, and redress rules are strictly enforced.
* **Acceptance Criteria:**
* **Given** an inbound interaction carries `IVR_Intent__c = "Complaint_Escalation"` OR Agentforce detects complaint/distress phrasing mid-conversation
* **When** `UK_Genesys_IVR_Service_Triage` or the Agentforce escalation action executes
* **Then** autonomous resolution is disabled, `Case.Type` is set to `Complaint`, the record routes to `UK_Complaints_Resolution_Queue` with a structured summary brief, and the FCA DISP SLA milestone timer starts immediately.
* **Governance Rule:** Agentforce must never offer goodwill payments, waive fees, or mark a `Complaint` case as `Closed`.



## 5. Security, UK GDPR & BA/QA Evidence

* **Zero Raw PII Persisted:** Raw voice PINs and full card numbers remain inside Genesys; Salesforce stores only a boolean verification flag (`Genesys_IVR_Verified__c`) and tokenised `conversation_token`.
* **Least-Privilege Access:** Experience Cloud Guest User (`SF Portfolio Profile`) is restricted strictly to `Run Flows` and `Case` creation without read access to internal CRM records.
* **BA & Governance Artefact Pack:** See [`docs/ba-governance-pack.md`](https://github.com/karthic180/salesforce-genesys-agentforce/blob/d44d64c06d053672330733a33354b6bafb911e4d/docs/ba-governance-pack.md) for the As-Is/To-Be Mermaid process map, Gherkin acceptance criteria (Support, Complaints & Fallback), Requirements Traceability Matrix (RTM), and pre-release data reconciliation rules.
* **FCA Complaints Non-Deflection Guardrail:** Agentforce is strictly prohibited from closing, resolving, or offering financial redress on formal complaints; any complaint intent or distress signal triggers deterministic Flow routing to `UK_Complaints_Resolution_Queue`.
* **UAT Reconciliation Summary:** Reconciled sandbox `Case`, `conversation_token`, queue-assignment, and milestone-stamp exports against expected test-matrix outcomes before sign-off—resolving picklist mapping mismatches, duplicate test submissions, and stale knowledge references prior to demo freeze.

```
