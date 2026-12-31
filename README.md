# UK Retail Banking: Genesys IVR, Agentforce & Service Cloud Portal

* **[Launch Live Interactive Demo (Zero Login Required)](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/demo)**

---

## Executive Summary & Business Context

**Problem Statement:** The UK contact centre experienced high call abandonment and SLA breaches during peak hours. Routine servicing requests (such as updating a UK postal address) clogged phone queues, delaying urgent lost/stolen card fraud cases—while creating regulatory risks around vulnerable customer handling under **UK FCA Consumer Duty**.  

**Solution:** Architected and configured an end-to-end, zero-login omnichannel service prototype combining **Salesforce Service Cloud**, **Hybrid Experience Cloud (LWR + Aura)**, **Agentforce**, and an interactive **Genesys Cloud IVR Triage Simulator**.

### Target Business Outcomes & KPIs
* **35% Call Deflection:** Verified routine servicing intents (*Update UK Postal Address*) deflect to digital self-service and **Agentforce** with zero agent handle time.
* **15-Minute First Response SLA:** Verified urgent callers (*Card Lost or Stolen*) automatically trigger a Priority 1 Case, attach a 15-minute Entitlement Milestone, and route via **Omni-Channel**.
* **100% UK FCA Consumer Duty Override:** Callers flagged as **Vulnerable Customers** bypass automated AI/self-service deflection regardless of intent and escalate directly to a Priority 1 Specialist Queue.

---

##  Live Interactive Environments & Test Scenarios

### Genesys IVR Triage Simulator
1. **FCA Vulnerable Customer Override (Priority 1 — Human Specialist):** Toggle *Vulnerable Customer Flag (FCA Consumer Duty)* to **Yes** (even with a routine intent) → Bypasses AI deflection, creates a high-priority Case, displays the **Case ID, Priority variable, Date, and human-agent escalation message**, and routes to *UK Vulnerable Customer Specialists Queue* with a 15-minute SLA.
2. **Urgent Verified Card Fraud (Priority 1 — Human Fraud Queue):** Select `Card Lost or Stolen` + check `Verified` → Creates a Priority 1 Case, outputs the **Case ID, Priority variable, Date, and human-agent escalation message**, routes to *UK Fraud & Urgent Queue* with a 15-minute SLA, and instructs Agentforce to skip manual ID checks.
3. **Routine Self-Service Deflection (Agentforce AI):** Select `Update UK Postal Address` + check `Verified` → Deflects to digital self-service via SMS portal link with Agentforce guiding UK postcode verification. Displays the **AI resolution message** and uses **Conditional Component Visibility** to render the *"Case Not Created"* notice (`Case ID` is null AND `Priority` is populated).
4. **Unverified Caller Security Hold (Priority 2 — Human ID&V Queue):** Leave `Verified` unchecked → Blocks automated account changes, routes to *UK General Servicing / ID&V Hold Queue* for step-up KBA checks, and displays the human-agent verification message.
---

## Screenshots

### 1. Menu (After IVR Demo Selected)
![Menu](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/options%202.png)
*Customer intake portal menu featuring intent selection, verification checkboxes, and the FCA Consumer Duty Vulnerable Customer toggle.*

### 2. Flow Architecture (`UK Genesys IVR Service Triage`)
![Flow](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/flow2.png)
*4-branch Salesforce Flow decision logic evaluating customer vulnerability, verification status, and intent priority before converging into a single dynamic result screen.*

### 3. Dynamic Results Screen
![Results](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/result.png)
*Triage execution output displaying the assigned queue, SLA target, Priority variable, Case ID/Date (or conditional "Case Not Created" deflection notice), and dynamic human vs. AI resolution messaging.*

---

##  Technical & Architectural Highlights

* **Clear 4-Branch Routing:** All four paths (*Vulnerable Customer*, *Urgent Fraud*, *Self-Service AI*, and *Default Outcome*) follow a consistent pattern (`Queue/Outcome` → `Case Creation / Null Assignment` → `Priority & Message Assignment`) before converging into **`Dynamic Triage Result Screen`**.
* **Dynamic Single-Screen Flow Architecture:** Consolidated 4 distinct triage branches into one variable-driven outcome screen using dedicated `Assignment` elements for the **`Priority` variable**, **Case ID/Date**, and **dynamic resolution message** (adapting messaging depending on whether a **human specialist queue** or **Agentforce AI** handled the request), paired with **Conditional Component Visibility** (`Case ID` is null AND `Priority` is populated) to eliminate screen duplication.
* **Hybrid Experience Cloud Runtime:** Selected **Build Your Own (LWR)** for the high-speed public IVR & Status Tracker hub paired with **Aura (*Customer Service*)** for Knowledge deflection and zero-login self-service widgets.
* **Enterprise Genesys Cloud Blueprint:** Modeled on **CX Cloud from Genesys and Salesforce**, passing participant attributes (`IVR_Intent`, `Customer_Tier`, `Verified`, `Vulnerable_Flag`) into Salesforce to drive Omni-Channel routing and Entitlement Milestones.

---

##  Security, Governance & Org Guardrails

* **Zero-Trust External Sharing Model:** Org-Wide Defaults (OWD) for `Account`, `Contact`, `Case`, and `Asset` are locked to **Private** for external users; Guest User Profiles have zero direct object Read/Edit/Delete permissions.
* **Scoped System-Context Screen Flows:** Public read/write actions run exclusively through tightly scoped Screen Flows (`System Context Without Sharing`) that expose only sanitized fields or require a matching **Case Number + 6-digit PIN**.
* **Bot, Email & Storage Protection:**
  * **Rate-Limited & Validated Screen Flows:** Enforces daily submission quotas, duplicate checks, email regex validation, and minimum submission timers to prevent spam.
  * **Before-Save File Upload Blocker (`ContentVersion`):** Blocks file attachments from Guest profiles to protect Developer Edition storage limits.
  * **Outbound Email Controls:** Experience Cloud welcome emails disabled and org-wide Email Deliverability restricted to prevent automated notifications to test addresses.
  * **Scheduled Data Hygiene Flow:** Weekly automated cleanup purges visitor-submitted test `Cases` older than 14 days while preserving flagged showcase records (`Protected_Demo_Record__c = True`).

---

##  Functional Consultant & Engineering Artifacts

| Deliverable | Summary | Path |
| :--- | :--- | :--- |
| **BA Governance Pack & UAT Log** | MoSCoW-prioritised user stories, Solution Design Document (LWR vs. Aura rationale), Requirement Traceability Matrix, and UAT defect resolutions (`DEF-001`, `DEF-002`). | [`docs/ba-governance-pack.md`](./docs/ba-governance-pack.md) |
| **Apex Classes & Unit Tests** | Apex logic and test coverage (`GenesysIVRTriageTest`) validating IVR triage routing and assertions. | [`force-app/main/default/classes/`](./force-app/main/default/classes/) |
| **Automated UI Smoke Tests** | End-to-end Playwright test suite and GitHub Actions CI workflow verifying Experience Cloud portal availability. | [`tests/`](./tests/) & [`.github/workflows/`](./.github/workflows/) |

### Summary of Resolved UAT Defects
* **`DEF-001` (Merge Field Rendering):** Resolved un-parsed Flow variable string on LWR screen by binding `{!...}` resource syntax.
* **`DEF-002` (Boolean Condition Logic):** Identified during UAT that `Urgent_Fraud` used `OR` condition logic instead of `AND`, causing verified address updates to misroute. Corrected to `All Conditions Are Met (AND)` and re-verified all 4 paths.

## 🛠️ Setup & Build Guide (Step-by-Step)

### Prerequisites
- A Salesforce **Developer Edition** org or **Trailhead Playground** (System Administrator profile).
- **Service Cloud** and **Digital Experiences** enabled.

---

### Part 1: Configure Queues & Entitlements (SLA Setup)

1. **Create the 3 Routing Queues**
   - Go to **Setup** > **Queues** > **New** and create the following queues for the **Case** object:
     - `UK Vulnerable Customer Specialists Queue`
     - `UK Fraud & Urgent Queue`
     - `UK General Servicing / ID&V Hold Queue`
   - Add yourself (or your demo rep) as a Queue Member for each queue.

2. **Create a 15-Minute First Response SLA (Optional for Omni-Channel)**
   - Go to **Setup** > **Entitlement Processes** > **New Entitlement Process** (Case)
