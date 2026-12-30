# Business Requirements & Agile User Stories

## 1. Stakeholder Personas
* **UK Retail Customer:** Wants to update their UK postal address quickly or report a lost/stolen debit/credit card immediately without long hold times.
* **Contact Centre Agent:** Needs caller intent, verification status, and SLA countdowns surfaced immediately upon screen pop in the Service Console.
* **Service Operations Manager:** Needs automated 15-minute SLA enforcement for card security incidents and deflection reporting for routine address updates.

---

## 2. Prioritised Product Backlog (MoSCoW)

### US-001: Self-Service Support Case Deflection (Must Have)
* **User Story:** *As a UK Retail Customer visiting the portal, I want to select my support topic (e.g., Update UK Postal Address) and complete a guided self-service flow so that I do not need to wait in a phone queue or log a manual support case.*
* **Acceptance Criteria:**
  * **Given** a customer navigates to the Experience Cloud Home page,
  * **When** they select *Update UK Postal Address* in the Support Case Deflection component,
  * **Then** the system guides them through UK postcode/address validation and resolves the request without creating a human-agent Case.

### US-002: Genesys IVR High-Urgency Triage & 15-Minute SLA (Must Have)
* **User Story:** *As a Service Operations Manager, I want verified callers reporting a "Card Lost or Stolen" intent in the Genesys IVR to automatically generate a High-Priority Case with a 15-minute First Response SLA so that fraud risk is mitigated immediately.*
* **Acceptance Criteria:**
  * **Given** the IVR captures `Intent = Card Lost or Stolen` and `Verified = True`,
  * **When** the triage payload hits Salesforce,
  * **Then** a Priority 1 Case is created, routed to the *Card Security & Fraud* Omni-Channel queue, and attached to the *15-Minute Urgent Response Milestone*.

### US-003: Unverified Caller Step-Up Authentication (Should Have)
* **User Story:** *As a Risk & Compliance Officer, I want unverified callers attempting sensitive actions in the IVR to be routed for additional ID&V checks before account changes occur so that the bank complies with UK FCA security standards.*
* **Acceptance Criteria:**
  * **Given** `Verified = False` in the IVR triage simulator,
  * **When** the triage logic executes,
  * **Then** the system blocks automated account modification and routes the interaction to an ID&V specialist queue.

### US-004: Tier-Based Omni-Channel Prioritisation (Should Have)
* **User Story:** *As a Contact Centre Team Lead, I want Premier Banking customers to receive higher Omni-Channel routing priority than Standard Retail customers for equivalent intents so that contractual tier commitments are met.*
* **Acceptance Criteria:**
  * **Given** two callers submit the same non-urgent intent,
  * **When** one caller has `Customer Tier = Premier` and the other has `Customer Tier = Standard Retail`,
  * **Then** the Premier customer’s Case receives a higher Omni-Channel work item priority score.
