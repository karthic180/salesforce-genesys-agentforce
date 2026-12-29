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
![Experience Cloud Live Demo](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/demo%20page%20sf.png)

#### Service Console & Omni-Channel Routing
![Service Console](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/sf%20imon.png)

---

### 3. Security & UK GDPR Guardrails
* **Zero Raw PII Persisted:** Raw voice PINs and full card numbers remain inside Genesys; Salesforce stores only a boolean verification flag (`Genesys_IVR_Verified__c`) and tokenized conversation ID.
* **Least-Privilege Access:** Experience Cloud Guest User (`SF Portfolio Profile`) is restricted strictly to `Run Flows` and Case creation without read access to internal CRM records.
