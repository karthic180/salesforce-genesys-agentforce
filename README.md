# Service Cloud + Genesys IVR + Agentforce Integration

End-to-end Salesforce Service Cloud and Experience Cloud solution demonstrating real-time Genesys Cloud IVR context handoff, automated triage, Omni-Channel priority routing, SLA Entitlement Milestones, and Agentforce pre-call briefs for a UK retail financial support center.

⚡ **[Try the Live Interactive Demo on Experience Cloud](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/)**

---

### 1. Business Problem & Solution
* **The Challenge:** Contact center agents spent 60–90 seconds re-verifying callers already authenticated in the IVR, while urgent lost/stolen card calls risked missing strict UK regulatory response SLAs.
* **The Solution:**
  1. **Genesys IVR Context Capture:** Ingests `Verified` status, `IVR Intent`, and `Customer Tier` onto the Salesforce Case.
  2. **Automated Triage Logic (`UK_Genesys_IVR_Service_Triage`):** Routes verified urgent fraud cases (`P1`) to `UK_Fraud_Urgent_Queue`, resolves routine balance queries via Agentforce self-service, and queues standard inquiries via Omni-Channel.
  3. **Agent Productivity & SLAs:** Stamps a 15-minute First Response Milestone, generates an Agentforce Pre-Call Brief, and surfaces UK Knowledge articles in a 3-column Service Console.

---

### 2. Visual Walkthrough & Architecture

#### Automated Triage Flow (`UK_Genesys_IVR_Service_Triage`)
![Flow Builder](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/sf%20flow.png)

#### Public Experience Cloud Simulator (LWR)
![Experience Cloud Live Demo](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/main.png)

#### Service Console & Omni-Channel Routing
![Service Console](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/sf%20imon.png)

---

### 3. How I Built Access Control, Security & UK GDPR Guardrails

To make the Experience Cloud LWR portal publicly testable without exposing internal CRM data, I implemented a least-privilege security model across the Guest User Profile, Flow execution context, and custom fields:

* **Experience Cloud Guest User Configuration (`SF Portfolio Profile`):**
  * Activated public site access (`Public can access the site`) on the LWR community so recruiters and hiring managers can test all three journeys without a login screen.
  * Restricted flow execution at the flow level by enabling **Override default behavior and restrict access to enabled profiles or permission sets**, granting **Enabled Flow Access** strictly to the three portfolio Screen Flows (`UK_Genesys_IVR_Service_Triage`, `Support_Case_Deflection`, and Consumer Duty Triage).
* **Object & Field-Level Security (FLS) Scoping:**
  * Configured `SF Portfolio Profile` with **Create** access on `Case` and explicit Read/Edit Field-Level Security solely on the custom intake fields (`Genesys_IVR_Verified__c`, `Genesys_IVR_Intent__c`, `Agentforce_Pre_Call_Summary__c`, and `Deflected_Self_Service__c`).
  * Left `View All`, `Modify All`, and internal record-browsing permissions disabled so unauthenticated visitors cannot query or view existing Cases, Contacts, or internal Queues.
* **Safe Guest Context & Queue Decoupling:**
  * Decoupled direct `OwnerId` Queue assignment from the unauthenticated Guest User `Create Records` path to prevent cross-reference sharing faults (`INVALID_CROSS_REFERENCE_KEY`) during public portal submissions, while routing internal Service Console cases into `UK_Fraud_Urgent_Queue` via Omni-Channel (`P1` Routing Configuration, `Most Available` model).
* **UK GDPR & Zero Raw PII Persistence:**
  * Designed the Genesys IVR data model so raw voice PINs and full card numbers never enter Salesforce—persisting only a boolean authentication flag (`Genesys_IVR_Verified__c`) and tokenized call intent.

