---
name: legal-page-review
description: Review SaaS and web-app legal pages without editing them. Use when Codex is asked to review, audit, analyze, or assess legal pages/files such as Terms and Conditions, Privacy Policy, Cookie Policy, Data Processing Agreement, refund/cancellation terms, sub-processor pages, acceptable use policies, or legal footer routes for a SaaS/web product. The skill performs repo/product discovery, asks or confirms the target market and data-processing facts, researches current legal requirements and best practices online, evaluates each page one by one, checks professional legal tone, and produces an HTML report instead of implementing changes.
---

# Legal Page Review

## Scope

Review SaaS/web legal pages only. Do not implement edits, rewrite files in place, or change application code. Produce findings, evidence, recommendations, and an HTML report.

This is not legal advice. Treat the report as an engineering/product legal-readiness review that should be checked by qualified counsel before publication or launch.

## Core Workflow

1. Inspect the current product before asking broad questions.
   - Find legal pages, footer links, sitemap entries, marketing claims, pricing/billing pages, signup/login flows, app settings, API routes, schema/model files, analytics/cookie usage, email providers, payments, hosting/storage references, integrations, and data export/deletion flows.
   - Build a product/data map: what the tool does, who uses it, account model, paid/free/trial model, fields collected or stored, user-generated content, customer-uploaded data, cookies/local storage, processors/sub-processors, support/contact channels, retention/deletion behavior, and security claims.

2. Ask targeted questions before the legal analysis when facts are missing or uncertain.
   - Always ask or confirm the target market/jurisdiction before finalizing findings.
   - Ask about customer type when it affects the rules: B2B, B2C, mixed, minors, regulated sectors, sensitive data, public-sector customers, or international availability.
   - Ask about data categories and processors only after inspecting the repo; phrase questions as confirmations of what was found.
   - If uncertainty remains material, mark it as an assumption and make the affected finding conditional.

3. Research current law and best practices online.
   - Browse the web during every review because legal requirements, regulator guidance, consumer-law rules, and platform practices can change.
   - Prefer primary and regulator sources: official legislation, data protection authorities, consumer protection authorities, EDPB, European Commission, FTC/ICO/CNIL/CNPD/EDPB equivalents, and official government pages for the market.
   - Use secondary sources only for orientation or implementation examples. Do not base a requirement solely on a vendor blog.
   - Record source title, URL, publish/update date when available, access date, and the specific rule or practice supported.
   - Load [research-playbook.md](references/research-playbook.md) for search queries and source hierarchy.

4. Build a review ruleset before scoring pages.
   - Create a concise ruleset from the product facts, user answers, and current research.
   - Include applicable jurisdiction, product assumptions, required legal documents, page-specific requirements, tone rules, and open uncertainties.
   - For EU/Portugal reviews, load [eu-portugal-baseline.md](references/eu-portugal-baseline.md) after verifying sources are still current.

5. Review each legal page separately.
   - Maintain one scratchpad per page while working: purpose, source files/routes, required disclosures, current coverage, issues, tone notes, evidence, and recommended action.
   - Check legal adequacy, factual accuracy against the product, internal consistency across pages, missing or overclaimed disclosures, user rights, processor/controller framing, cookie/consent posture, billing/refund clarity, contact details, update/version dates, and professional tone.
   - Do not let boilerplate override product facts. If the repo and legal page disagree, flag the mismatch clearly.
   - Load [page-review-checklists.md](references/page-review-checklists.md) for page-specific checks.

6. Produce a single HTML report.
   - Create an HTML file in the repo unless the user asks for chat-only output.
   - Default path: `legal-review/YYYY-MM-DD-legal-review.html`.
   - Make the report self-contained: inline CSS, no external scripts, no remote assets, readable offline.
   - Do not include hidden chain-of-thought. Scratchpads should be summarized as structured visible sections.
   - Include a small disclaimer near the top.

## HTML Report Structure

Use a professional, dense, scannable report layout:

1. Header
   - Product name, review date, target market, reviewed pages, reviewer note, small disclaimer.

2. Executive Summary
   - Overall readiness: `Not Ready`, `Needs Legal Review`, `Mostly Ready`, or `Ready for Counsel Review`.
   - Top 5 risks, highest-impact fixes, and unresolved questions.

3. Product And Data Map
   - What the app does, users/customers, collected fields/data categories, cookies/storage, processors/sub-processors, payments, emails, analytics, integrations, retention/deletion facts, and assumptions.

4. Applicable Ruleset
   - Jurisdictions, laws/guidance researched, required documents, page-level obligations, consent/cookie requirements, consumer/B2B terms considerations, DPA requirements, and sources.

5. Page Findings
   - One section per legal page.
   - Include: status, severity summary, factual mismatches, missing requirements, unclear/overbroad clauses, tone/copy issues, recommended changes, and cited evidence.

6. Cross-Document Consistency
   - Contradictions between pages, stale product names, mismatched contact emails, conflicting retention terms, inconsistent processor lists, billing/refund conflicts, and broken/missing links.

7. Tone And Copy Review
   - Check for neutral, professional, precise legal wording.
   - Flag casual phrasing, marketing claims, over-explaining, AI-sounding copy, ambiguity, unnecessary promises, and unsupported absolutes.

8. Action Plan
   - Prioritized table with severity, affected page, issue, recommendation, owner type (`Legal`, `Product`, `Engineering`, `Founder`), and whether counsel review is required.

9. Sources And Assumptions
   - Sources with URLs and access date.
   - Explicit assumptions and user-confirmed facts.

Use severity labels consistently:

- `Critical`: likely illegal, materially misleading, or blocks publication.
- `High`: significant compliance or customer-contract risk.
- `Medium`: missing/unclear disclosure or important inconsistency.
- `Low`: tone, formatting, precision, link hygiene, or minor completeness issue.

## User Interaction Rules

Ask concise questions only when needed. Prefer grouped, specific questions after repo inspection, for example:

- "I found a Portugal-facing SaaS with Stripe billing and email-login accounts. Please confirm: is Portugal the only target market, and is the product B2B only?"
- "I found name, email, company, tax ID, billing address, invoice/client records, and support emails. Are there other personal-data categories or integrations not visible in the repo?"
- "I found no analytics package, but there is local/session storage. Do you use any production analytics, ad pixels, or cookie banner outside this repo?"

If the user already provides the market, data categories, and customer type, confirm only uncertain points and continue.

## Output Discipline

Lead with findings, not generic legal education. Tie every issue to a page, product fact, or researched rule. Distinguish confirmed facts, source-backed rules, assumptions, and legal-counsel questions.

Never present the review as a substitute for a lawyer. Never invent legal requirements or processors. Never claim compliance certification. Never edit the legal pages unless the user separately asks for implementation in a later turn.
