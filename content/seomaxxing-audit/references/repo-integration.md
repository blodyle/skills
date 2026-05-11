# Repo And Back-Office Integration

## Purpose

When the user gives repository access, recommendations should fit the current product instead of inventing a disconnected marketing stack.

## Inspect

Look for:

- form routes and API endpoints
- user/client/customer schemas
- lead, contact, invite, onboarding, CRM, or support models
- email, WhatsApp, SMS, notification, or calendar integrations
- admin dashboards and workflow states
- attribution fields such as referral source, UTM, landing page, campaign, or source detail
- consent, privacy, and data-retention handling
- analytics or event tracking

## Recommendation Pattern

Prefer an operationally safe lead flow:

1. Public website captures a lightweight lead/intake request.
2. Back office stores it separately from real clients/customers until qualified.
3. Staff triage, assign owner, add notes, and choose follow-up.
4. Qualified lead is converted into the existing client/customer/onboarding flow.
5. Attribution fields survive conversion.

Avoid recommending that public website forms directly create full client records unless the existing product clearly supports that safely.

## Scratch Notes

For repo findings, record:

- file paths inspected
- current behavior
- implementation opportunity
- risk or compliance concern
- recommended minimal model/API/UI changes

Keep suggestions aligned with existing architecture, naming, validation, and auth patterns.
