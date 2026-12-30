# Requirement Traceability Matrix (RTM)

| Req ID | Business Requirement | User Story | Salesforce Solution Component | UAT Test Case | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **BR-01** | Deflect routine UK postal address updates from phone queues to self-service. | US-001 | LWR Experience Cloud + Support Case Deflection Screen Flow | `UAT-01` | Passed |
| **BR-02** | Automatically prioritise verified Lost/Stolen Card calls with a 15-min SLA. | US-002 | Genesys IVR Triage Flow + Case Assignment Rule + 15-Min Entitlement Milestone | `UAT-02` | Passed |
| **BR-03** | Enforce ID&V step-up routing for unverified callers. | US-003 | Decision Element in Triage Flow (`Verified = False`) + ID&V Queue | `UAT-03` | Passed |
| **BR-04** | Differentiate routing priority between Standard Retail and Premier tiers. | US-004 | Omni-Channel Routing Configuration + Priority Formula | `UAT-04` | Passed |
