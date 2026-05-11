# EU And Portugal Baseline

Use this only as a starting point for EU/Portugal SaaS/web reviews. Always verify current sources online during the review before relying on these points.

## Core Sources To Verify

- GDPR consolidated text on EUR-Lex, especially Articles 5, 6, 12, 13, 14, 15-22, 28, 32, 33, 34, 44-49.
- EDPB transparency guidance for concise, intelligible, easily accessible privacy information.
- EDPB consent guidance for valid consent: freely given, specific, informed, unambiguous, withdrawable, and demonstrable.
- Portugal CNPD guidance on consent, data-subject rights, breach notification, DPO requirements, and any cookie guidance or enforcement updates.
- Portugal Law 41/2004 Article 5, as amended, for storage or access to information on user terminal equipment.
- Portugal Law 58/2019 for national GDPR implementation details.
- European Commission / Your Europe guidance on consumer contract fairness, transparency, digital services, cancellation, and unfair standard terms when B2C is in scope.

## Baseline Review Implications

Privacy policy:

- Provide concise, transparent, intelligible, easily accessible information.
- Identify controller/contact, purposes, data categories, lawful bases, recipients/categories, transfers, retention, rights, complaint route, and source of data where not collected directly.
- Avoid relying on consent when contract, legal obligation, or legitimate interests is the actual basis. Consent should be specific and withdrawable when used.

Cookie policy:

- Non-essential cookies, local storage, pixels, and similar terminal-equipment access usually require prior informed consent.
- Strictly necessary storage/access can be exempt when it is only for transmission or strictly necessary for a user-requested information-society service.
- The policy must match the actual scripts and consent UI. A disclosure-only cookie page is weak if analytics/marketing trackers load before consent.

DPA:

- If the SaaS processes customer-controlled personal data on behalf of business customers, review whether an Article 28-style DPA is needed.
- A DPA should specify subject matter/duration, nature/purpose, data types, data-subject categories, controller obligations, processor obligations, sub-processor authorization, confidentiality, security, assistance, deletion/return, audit information, and transfer mechanisms.

Terms:

- Consumer-facing standard terms must be fair and transparent; ambiguous terms can be interpreted against the trader.
- Avoid clauses that remove mandatory consumer rights, create major imbalance, hide economic consequences, or reserve broad unilateral powers without clear limits.
- B2B-only products still need clear contract terms, but consumer-specific withdrawal/fairness rules may not apply in the same way.

Portugal-specific checks:

- Confirm the Portuguese market authority context: CNPD for data protection, Law 41/2004 for ePrivacy/cookies, Law 58/2019 for GDPR implementation.
- Check whether the product needs Portuguese-language legal pages based on target audience, customer acquisition, and commercial claims.
- Check whether invoices, tax IDs, VAT, billing address, accounting records, or legal-retention duties affect privacy/retention language.

## Report Caveat

State that the baseline is source-backed engineering review guidance, not legal advice, and that a Portuguese/EU-qualified lawyer should validate final legal text before launch.
