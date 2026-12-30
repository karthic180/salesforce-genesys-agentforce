# Salesforce Sales & Service Cloud Multi-Portal Portfolio

An end-to-end, live Salesforce Experience Cloud implementation demonstrating **Service Cloud omnichannel triage**, **customer self-service & warranty management**, and **Sales Cloud B2B partner deal registration** within a single unified architecture.

---

## 🌐 Live Environments & Demo Credentials

> **Note:** When switching between `/support/s/` and `/partner/s/` in the same browser session, please click **Logout** in the top-right user menu first (or use a separate Incognito window) so Salesforce clears the active portal session.

| Experience Site | Live URL | Framework | Access Type | Demo Username | Password |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Portfolio Hub & Genesys IVR Simulator** | [Launch SF Portfolio](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/sf/) | LWR | Public (Guest) | *No login required* | *N/A* |
| **Customer Support & Warranty Portal** | [Launch Support Hub](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/support/s/) | Aura (*Customer Service*) | Authenticated | `jordan.customer@ukdemo.portfolio` | `Portfolio2026!` |
| **B2B Partner Deal Portal** | [Launch Partner Portal](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/partner/s/) | Aura (*Partner Central*) | Authenticated | `alex.partner@ukdemo.portfolio` | `Portfolio2026!` |

---

## 🏗️ Solution Architecture

```text
[Public LWR Hub: Genesys IVR Simulator] (Guest User)
       │
       ▼  Creates Case (Linked to Thames Retail Bank Ltd)
[Service Cloud Console: Omni-Channel & SLA Milestones]
       │
       ▼  Surfaced via Account Sharing Sets
[Customer Support Portal (/support/s/)] (Jordan Taylor)
   ├── Lightning Knowledge Search & Deflection
   ├── Registered Hardware Assets & Warranty Tracking
   └── Real-Time Case Tracking & Updates

[B2B Partner Portal (/partner/s/)] (Alex Partner)
       │
       ▼  Screen Flow: Partner Register Deal
[Record-Triggered Flow: Channel Conflict Detection]
   ├── Match Found (Open Opportunity) ──► Flag "Conflict" + Route to Channel Conflict Queue
   └── No Match Found                 ──► Auto-Approve + Retain Partner Ownership
```

---
## 📸 Screenshots

| Public LWR Hub & Genesys IVR Simulator | Customer Support & Warranty Portal (`/support/s/`) |
| :---: | :---: |
| ![LWR Portfolio Hub](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/home%20page%202.png)    ] | ![Customer Support Portal](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/customer2.png) |
| **B2B Partner Deal Portal (`/partner/s/`)** | **Channel Conflict Flow Architecture** |
| ![Partner Deal Portal](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/b2b2.png) | ![Conflict Check Flow](https://github.com/karthic180/salesforce-genesys-agentforce/blob/main/sf%20flow.png) |

---
## 🧪 Guided Test Scenarios

### 1. Service Cloud Loop: IVR Triage → Customer Portal (`/support/s/`)
1. Open the **[Portfolio Hub](https://site.com)** and navigate to **Bank Demo**.
2. Run the **Interactive Genesys IVR + Service Cloud Triage Simulator** as an unauthenticated guest to generate a live support ticket.
3. Open the **[Customer Support Portal](https://site.com)** and sign in as **`jordan.customer@ukdemo.portfolio`** (`Portfolio2026!`).
4. Verify that the newly created **Genesys IVR Case** and the account's registered hardware warranty (**Business Banking Card Reader — `BCR-9001`**) appear immediately via **Account Sharing Sets**, alongside searchable **Lightning Knowledge** articles.

### 2. Sales Cloud Loop: Deal Registration & Channel Conflict (`/partner/s/`)
1. Open the **[B2B Partner Portal](https://orgfarm-b4ad0e1abb-dev-ed.develop.my.site.com/partner/s/)** and sign in as **`alex.partner@ukdemo.portfolio`** (`Portfolio2026!`).
2. **Test Auto-Approval:** Submit a new deal in the **Register a Deal** Screen Flow for **`Croydon Logistics Ltd`** (or any new company). The Record-Triggered Flow verifies no active Opportunity exists, marks `Deal_Status__c = Approved`, and keeps the Lead in Alex's **Lead Inbox**.
3. **Test Channel Conflict Routing:** Submit a deal for **`Acme UK Financial`**. Because an open Opportunity already exists internally, the Flow flags `Deal_Status__c = Conflict - Under Review` and automatically reassigns ownership to the internal **Channel Conflict Queue**.

---

## 🔐 Security, Governance & Org Guardrails

* **Zero-Trust External Sharing Model:** Org-Wide Defaults (OWD) for `Account`, `Contact`, `Case`, `Asset`, `Lead`, and `Opportunity` are locked to **Private** for external users.
* **Programmatic User Provisioning (Apex):** Provisioned external Partner Accounts (`Account.IsPartner = true`), Contacts, Portal `User` records, and standardized demo credentials (`System.setPassword`) via Execute Anonymous Apex for repeatable environment setup.
* **Least-Privilege Demo Profiles:** Custom cloned profiles (`Demo Customer User` and `Demo Partner User`) strip **Delete** permissions across all objects to protect core showcase records while keeping **Password Never Expires** enabled for seamless recruiter testing.
* **Storage & Abuse Protection:**
  * **Before-Save File Upload Blocker (`ContentVersion`):** Blocks file attachments from Guest and Demo profiles to protect Developer Edition file storage limits.
  * **Scheduled Data Hygiene Flow:** Weekly automated cleanup purges visitor-submitted test records older than 14 days while preserving flagged showcase records (`Protected_Demo_Record__c = True`).

---

## 🛠️ Key Salesforce Features Demonstrated

* **Experience Cloud:** Hybrid **LWR** (unauthenticated high-speed landing page) + **Aura** (*Customer Service* & *Partner Central* templates) with cross-site navigation.
* **Automation & Apex:** Screen Flows, Record-Triggered Flows (Before-Save & After-Save), Schedule-Triggered Flows, and Apex scripts for external Partner Account/User provisioning and credential management.
* **Service Cloud:** Case Triage, Entitlements & SLA Milestones, Lightning Knowledge Deflection, and Asset/Warranty modeling.
* **Sales Cloud:** Partner Account/User provisioning, Lead Routing, Queue Assignment, and automated Duplicate/Conflict Detection.
