# UK Retail Banking: Genesys IVR, Agentforce & Service Cloud Portal
* **[Launch Live Demo](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/portals)**


## Executive Summary & Business Context
**Client:** Apex UK Retail Bank (Simulated Financial Services Enterprise)  
**Problem Statement:** The UK contact centre experienced high call abandonment and SLA breaches during peak hours. Routine servicing requests (such as updating a UK postal address) clogged phone queues, delaying urgent lost/stolen card fraud cases—while creating regulatory risks around vulnerable customer handling under **UK FCA Consumer Duty**.  
**Solution:** Architected and configured an end-to-end omnichannel service prototype combining **Salesforce Service Cloud**, **LWR Experience Cloud**, **Agentforce**, and an interactive **Genesys Cloud IVR Triage Simulator**.

### Target Business Outcomes & KPIs
* **35% Call Deflection:** Verified routine servicing intents (*Update UK Postal Address*) deflect to digital self-service and **Agentforce** with zero agent handle time.
* **15-Minute First Response SLA:** Verified urgent callers (*Card Lost or Stolen*) automatically trigger a Priority 1 Case, attach a 15-minute Entitlement Milestone, and route via **Omni-Channel**.
* **100% UK FCA Consumer Duty Override:** Callers flagged as **Vulnerable Customers** bypass automated AI/self-service deflection regardless of intent and escalate directly to a Priority 1 Specialist Queue.

---

##  Live Interactive Demo
* **[Launch Live Demo](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/portals)**
* **How to Test the 4 Triage Paths Live:**
  1. **FCA Vulnerable Customer Override (Priority 1):** Toggle *Vulnerable Customer Flag (FCA Consumer Duty)* to **Yes** (even with a routine intent) → Bypasses AI deflection, creates a high-priority Case, and routes to *UK Vulnerable Customer Specialists Queue* with a 15-minute SLA.
  2. **Urgent Verified Card Fraud (Priority 1):** Select `Card Lost or Stolen` + check `Verified` → Creates a Priority 1 Case, routes to *UK Fraud & Urgent Queue* with a 15-minute SLA, and instructs Agentforce to skip manual ID checks.
  3. **Routine Self-Service Deflection (Agentforce):** Select `Update UK Postal Address` + check `Verified` → Deflects to digital self-service via SMS portal link with Agentforce guiding UK postcode verification.
  4. **Unverified Caller Security Hold (Priority 2):** Leave `Verified` unchecked → Blocks automated account changes and routes to *UK General Servicing / ID&V Hold Queue* for step-up KBA checks.

---
## Screenshots

### 1. Menu ( After IVR Demo Selected)
![Menu](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/options%202.png)
*Customer intake portal menu featuring intent selection, verification checkboxes, and the FCA Consumer Duty Vulnerable Customer toggle.*

### 2. Flow
![Flow](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/flow2.png)
*Salesforce Flow decision logic evaluating customer vulnerability, verification status, and intent priority to determine routing.*

### 3. Results
![Results](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/result.png)
*Triage execution output displaying the assigned queue, SLA target, Case priority, and Agentforce next-step instructions.*

---

##  Technical & Architectural Highlights
* **Dynamic Single-Screen Flow Architecture:** Consolidated 4 distinct triage branches into a single variable-driven outcome screen (`Dynamic Triage Result Screen`) populated via branch `Assignment` elements (`varRoutingOutcome`, `varSLATarget`, `varAgentforceBrief`), eliminating UI duplication and simplifying maintenance.
* **LWR Experience Cloud Runtime:** Selected **Build Your Own (LWR)** over legacy Aura templates for superior load performance and modern Lightning Web Component (LWC) responsiveness.
* **Enterprise Genesys Cloud Blueprint:** Designed around **CX Cloud from Genesys and Salesforce**, passing participant data (`IVR_Intent`, `Customer_Tier`, `Verified`, `Vulnerable_Flag`) into Salesforce to drive Omni-Channel routing and Entitlement Milestones.
* **Permanent Zero-Cost Hosting:** Deployed on a persistent Salesforce Developer Edition org paired with GitHub Pages documentation.

---

## Functional Consultant Documentation & UAT Log

| Deliverable | Summary | Path |
| :--- | :--- | :--- |
| **User Stories & Backlog** | MoSCoW-prioritised Agile user stories covering UK GDPR address updates, ID&V security, and FCA Consumer Duty overrides. | [`01-Business-Requirements/User-Stories-Backlog.md`](./01-Business-Requirements/User-Stories-Backlog.md) |
| **Solution Design Document (SDD)** | Fit-Gap analysis, LWR vs. Aura justification, dynamic Flow refactor rationale, and Genesys CX Cloud integration architecture. | [`02-Solution-Architecture/Solution-Design-Doc.md`](./02-Solution-Architecture/Solution-Design-Doc.md) |
| **Requirement Traceability Matrix** | End-to-end mapping from business requirements to Salesforce components and UAT scripts. | [`03-Testing-and-Deployment/Requirement-Traceability.md`](./03-Testing-and-Deployment/Requirement-Traceability.md) |
| **UAT Test Scripts & Defect Log** | Executed test cases across all 4 triage paths plus root-cause resolution logs (`DEF-001`, `DEF-002`). | [`03-Testing-and-Deployment/UAT-Test-Scripts.md`](./03-Testing-and-Deployment/UAT-Test-Scripts.md) |

### Summary of Resolved UAT Defects
* **`DEF-001` (Merge Field Rendering):** Resolved un-parsed Flow variable string on LWR screen by binding `{!...}` resource syntax.
* **`DEF-002` (Boolean Condition Logic):** Identified during UAT that `Urgent_Fraud` used `OR` condition logic instead of `AND`, causing verified address updates to misroute. Corrected to `All Conditions Are Met (AND)` and re-verified all 4 paths.
