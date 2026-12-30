# User Acceptance Testing (UAT) Scripts & Defect Log

## 1. UAT Test Scenarios

### UAT-01: Routine Support Case Deflection (Update UK Postal Address)
* **Pre-conditions:** User is on the LWR Experience Cloud `/sf/demo` page.
* **Test Steps:**
  1. Navigate to the **Support Case Deflection** component.
  2. Select **Update UK Postal Address** from the *Support Topic* dropdown.
  3. Complete the guided address update prompts.
* **Expected Result:** User receives confirmation of self-service resolution; no manual agent Case is routed to the emergency queue.
* **Actual Result:** Passed.

### UAT-02: Urgent Verified IVR Triage & 15-Minute SLA Milestone
* **Pre-conditions:** User is on the **UK Genesys IVR Service Triage** simulator on `/sf/demo`.
* **Test Steps:**
  1. Set **IVR Intent** = `Card Lost or Stolen`.
  2. Set **Customer Tier** = `Standard Retail`.
  3. Set **Verified** = `Verified`.
  4. Submit the triage simulation.
* **Expected Result:** System displays the verified urgent triage outcome, creates a High-Priority Case, routes to Omni-Channel, and activates a **15-minute SLA Milestone**.
* **Actual Result:** Passed (after fixing `DEF-001`).

### UAT-03: Unverified Caller Security Hold
* **Pre-conditions:** User is on the **UK Genesys IVR Service Triage** simulator.
* **Test Steps:**
  1. Set **IVR Intent** = `Card Lost or Stolen`.
  2. Set **Verified** = `Unverified`.
  3. Submit the triage simulation.
* **Expected Result:** System flags unverified status and routes to ID&V verification rather than executing automated card/account changes.
* **Actual Result:** Passed.

---

## 2. Resolved UAT Defect Log

| Defect ID | Severity | Description | Root Cause | Resolution | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **DEF-001** | Medium | On the *UK Genesys IVR Service Triage* screen, the output rendered raw text `Standard_Outcome_Text` instead of the dynamic triage message. | Missing `{!...}` merge field syntax in the Screen Flow Display Text component. | Replaced plain text with `{!Standard_Outcome_Text}` via the Flow resource picker, saved new Flow version, and activated. | **Closed / Verified** |
