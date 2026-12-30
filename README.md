# Salesforce Service Cloud & Experience Cloud Portfolio

An end-to-end, live Salesforce **Service Cloud** and **Experience Cloud** implementation demonstrating **omnichannel IVR triage**, **public service disruption & PIN-gated status tracking**, **UK FCA regulatory complaint handling with SLA milestones**, and **customer self-service & warranty management**.

---

## 🌐 Live Environments & Demo Credentials

| Experience Site | Live URL | Framework | Access Type | Demo Username | Password |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Portfolio Hub, Genesys IVR & Status Tracker** | [Launch SF Portfolio](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/) | LWR | Public (Guest) | *No login required* | *N/A* |
| **Customer Support, Warranty & FCA Complaint Portal** | [Launch Support Hub](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/support/s/) | Aura (*Customer Service*) | Authenticated | `jordan.customer@ukdemo.portfolio` | `Portfolio2026!` |

---

## 🏗️ Service Cloud Architecture

```text
[Public LWR Hub (/sf/)] (Guest User Access)
   ├── Bank Demo: Genesys IVR Service Triage Flow
   └── Status Tracker: Outage Reporting & 6-Digit PIN Lookup Flows
          │
          ▼  Creates Cases & Triggers Entitlements
[Service Cloud Console]
   ├── Omni-Channel Priority & Queue Routing
   ├── Entitlements & SLA Milestones (15-Min Triage, 24-Hr FCA Ack, 8-Week FCA Final)
   └── Case Linked to Demo Account (Thames Retail Bank Ltd)
          │
          ▼  Surfaced via Read-Only Account Sharing Sets
[Customer Support Portal (/support/s/)] (Jordan Taylor)
   ├── Lightning Knowledge Search & Deflection
   ├── Registered Hardware Assets & Warranty Tracking (BCR-9001)
   ├── Read-Only Live Case Visibility (IVR & Web Tickets)
   └── Guarded Screen Flow: Log a Formal UK FCA Complaint
```

---

## 📸 Screenshots

| Public LWR Hub & Genesys IVR Simulator | Customer Support & Warranty Portal (`/support/s/`) |
| :---: | :---: |
| ![LWR Portfolio Hub]([https://github.com](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/home%20page%202.png)) 

---

## 🧪 Guided Test Scenarios (Try It Live)

### 1. Public Outage & PIN-Gated Status Tracker (`/sf/` — Guest Access)
1. Open the **[Portfolio Hub](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/)** and navigate to the **Status Tracker** page.
2. **Report a Service Disruption:** Select an impacted banking service (e.g., *Faster Payments* or *Card Readers*), enter your postcode and email, and submit to generate a live `CaseNumber` and **6-digit Tracking PIN**.
3. **Check Live Status:** Enter your `CaseNumber` and `Tracking PIN` into the lookup Flow on the right to view sanitized real-time status updates without exposing internal `Account` or `Contact` records.

### 2. IVR Triage → Read-Only Customer Portal (`/support/s/`)
1. Navigate to **Bank Demo** on the **[Portfolio Hub](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/)** and run the **Interactive Genesys IVR + Service Cloud Triage Simulator** as a guest.
2. Open the **[Customer Support Portal](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/support/s/)** and sign in as **`jordan.customer@ukdemo.portfolio`** (`Portfolio2026!`).
3. Verify that the newly created **Genesys IVR Case** and registered hardware warranty (**Business Banking Card Reader — `BCR-9001`**) appear immediately via **Read-Only Account Sharing Sets**, alongside searchable **Lightning Knowledge** articles.

### 3. UK FCA Regulatory Complaint & SLA Workflow (`/support/s/`)
1. While logged into **[Customer Support Portal](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/support/s/)**, submit a formal complaint via the **Log a Formal FCA Complaint** Screen Flow (selecting a `Complaint_Category__c` and optional `Vulnerable_Customer__c` priority flag).
2. The Flow resolves the customer's `AccountId` from `$User.ContactId`, creates a high-priority `Formal Complaint` Case, calculates the **8-week (56-day) FCA statutory deadline**, and starts the **24-Hour Acknowledgement** and **8-Week Final Response** SLA milestones.

---

## 🔐 Security, Governance & Org Guardrails

* **Zero-Trust External Sharing Model:** Org-Wide Defaults (OWD) for `Account`, `Contact`, `Case`, and `Asset` are locked to **Private** for external users.
* **Read-Only Customer Profile & Sharing Sets:** Custom cloned profile (`Demo Customer User`) strips **Create**, **Edit**, and **Delete** object permissions and pairs with **Read-Only Sharing Sets** (`User:Account = Case:Account` and `User:Account = Asset:Account`) so visitors cannot modify or delete existing showcase records.
* **Guarded Intake Flows (`System Context With Sharing`):** Controlled Screen Flows enable structured complaint and outage submissions while enforcing regex email validation, duplicate checks, and daily submission rate limits.
* **Programmatic User Provisioning (Apex):** Provisioned external Portal `User` records and standardized demo credentials (`System.setPassword`) via Execute Anonymous Apex for repeatable environment setup.
* **Storage & Abuse Protection:**
  * **Before-Save File Upload Blocker (`ContentVersion`):** Blocks file attachments from Guest and Demo profiles to protect Developer Edition file storage limits.
  * **Scheduled Data Hygiene Flow:** Weekly automated cleanup purges visitor-submitted test `Cases` older than 14 days while preserving flagged showcase records (`Protected_Demo_Record__c = True`).

---

## 📂 Repository Contents

* **`force-app/main/default/classes/`** — Apex classes and unit tests (`GenesysIVRTriageTest`) validating IVR triage logic.
* **`tests/` & `.github/workflows/`** — Automated Playwright UI smoke tests running via GitHub Actions CI.
* **`docs/ba-governance-pack.md`** — Business analysis documentation, requirements traceability, and governance controls.

---

## 🛠️ Key Salesforce Features Demonstrated

* **Experience Cloud:** Hybrid **LWR** (fast unauthenticated guest landing hub, IVR simulator, and PIN status tracker) + **Aura** (*Customer Service* template) with cross-site navigation.
* **Service Cloud Operations:** Interactive IVR Call Triage, Omni-Channel Queue Routing, UK FCA Entitlements & SLA Milestones, Lightning Knowledge Deflection, and Asset/Warranty modeling.
* **Automation & Apex:** Screen Flows (`System Context With Sharing` & `Without Sharing`), Record-Triggered Flows (Before-Save), Schedule-Triggered Flows, and Apex unit testing.
