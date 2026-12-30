# Solution Design Document (SDD)

## 1. Architectural Decisions & Fit-Gap Analysis

| Decision Area | Selected Option | Alternative Considered | Functional Consultant Justification |
| :--- | :--- | :--- | :--- |
| **Experience Cloud Framework** | **Build Your Own (LWR)** | Aura *Customer Service* Template | LWR delivers superior page load performance, modern Lightning Web Component (LWC) support, and clean branding control. Gaps in out-of-the-box Aura widgets were bridged using custom Screen Flows. |
| **Telephony / IVR Simulation** | **Interactive Screen Flow Triage Simulator + Genesys Architecture Blueprint** | Time-limited Genesys Cloud trial org | Genesys trials expire after 30–60 days. Embedding an interactive triage simulator directly on the LWR portal guarantees 24/7 permanent availability for stakeholder demos while accurately modelling Genesys Architect call data attributes. |
| **SLA Governance** | **Standard Entitlements & Milestones** | Custom Flow timers | Standard Salesforce Milestones provide native countdown warnings, breach actions, and Service Console visibility with zero technical debt. |
| **Portal Data Security** | **Sharing Sets & Guest Access Controls** | Apex Managed Sharing | Declarative Sharing Sets (`User:Account = Case:Account`) isolate customer records securely while keeping maintenance simple for internal admins. |

---

## 2. Production Enterprise Integration: CX Cloud from Genesys and Salesforce
In a live UK banking deployment, the interactive IVR triage module maps directly to **CX Cloud from Genesys and Salesforce**:
1. **Genesys Architect Call Flow:** Captures caller intent via Natural Language Understanding (NLU) and validates caller identity via UK banking PIN/biometrics.
2. **Participant Data Sync:** Passes `IVR_Intent`, `Customer_Tier`, and `Verification_Status` as custom attributes into Salesforce via the **Genesys Cloud Open CTI / Service Cloud Voice** connector.
3. **Omni-Channel Unified Routing:** Synchronises agent presence statuses (`Available - Voice & Cases`, `On Call`, `Wrap-Up`) between Genesys Cloud and Salesforce Omni-Channel to prevent double-routing.
4. **Agentforce & Digital Deflection:** For low-complexity intents (*Update UK Postal Address*), Genesys triggers an outbound SMS/WhatsApp link directly to the authenticated LWR Experience Cloud portal where **Agentforce** completes the address update and postcode verification.

---

## 3. Data Model Overview
* **Account & Contact:** Stores UK customer demographic details, `Customer_Tier__c` (*Standard Retail*, *Premier*), and `UK_Postcode__c`.
* **Case:** Captures `Origin` (*Phone - Genesys IVR*, *Web - Experience Cloud*), `IVR_Intent__c`, `Verification_Status__c`, and `Priority`.
* **Entitlement & CaseMilestone:** Enforces the **15-Minute First Response SLA** on verified *Card Lost or Stolen* Cases.
