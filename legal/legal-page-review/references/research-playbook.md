# Research Playbook

Use this reference while gathering current legal and best-practice context for a SaaS/web legal-page review.

## Source Priority

1. Official legislation and consolidated law portals for the target market.
2. National regulators: data protection authority, consumer protection authority, telecommunications/ePrivacy authority, competition/advertising authority when relevant.
3. Supranational regulators and institutions: EDPB, European Commission, EUR-Lex, FTC, ICO, OECD, etc.
4. Court decisions and regulator enforcement guidance when current and directly relevant.
5. Reputable law-firm or compliance-vendor articles only for orientation, never as the sole basis for a requirement.

## Required Research Areas

Run targeted searches for:

- Privacy policy requirements for the market.
- Terms and conditions / online contract fairness / consumer or B2B SaaS contract requirements.
- Cookie, local storage, SDK, pixel, and tracking consent rules.
- Data processing agreement requirements and controller/processor guidance.
- Data subject or user rights and contact/complaint routes.
- Breach-notification and security-disclosure expectations when the page makes security claims.
- Refund, cancellation, trial, renewal, tax, and digital-service rules when the product charges users.
- Marketing-email and transactional-email rules when signup, newsletters, or waitlists exist.
- Cross-border transfer requirements when processors or hosting are outside the target jurisdiction.
- Accessibility, language, contact/legal-imprint requirements when relevant to the market.

## Query Templates

Replace placeholders with the actual market, regulator, and product type:

- `<market> privacy policy requirements SaaS official`
- `<market> data protection authority privacy notice cookies consent`
- `<market> cookie consent law website local storage`
- `<market> terms and conditions digital services consumer contracts official`
- `<market> SaaS refund cancellation trial renewal law`
- `<market> data processing agreement Article 28 controller processor`
- `<market> electronic communications marketing email consent`
- `<market> legal notice imprint website requirements`
- `<regulator> cookies guidance consent analytics`
- `<regulator> privacy notice transparency guidance`

For EU markets, search:

- `EUR-Lex GDPR Articles 12 13 14 privacy notice`
- `EDPB transparency guidelines GDPR`
- `EDPB consent guidelines cookies GDPR`
- `European Commission consumer contracts unfair terms digital services`
- `<member state data protection authority> cookies consent guidance`

## Product Research Inside The Repo

Search the codebase before asking the user:

- Legal routes/pages: `privacy`, `terms`, `cookies`, `dpa`, `subprocessors`, `refund`, `security`, `legal`.
- Product claims: landing pages, pricing pages, docs, README, metadata, JSON-LD, sitemap, footer.
- Data model/schema: `schema`, `model`, `prisma`, `drizzle`, `mongoose`, `@model`, migrations.
- Auth/session: `auth`, `session`, `user`, `account`, `oauth`, `magic link`.
- Billing: `stripe`, `paddle`, `lemonsqueezy`, `checkout`, `subscription`, `trial`, `refund`.
- Email/support: `resend`, `sendgrid`, `postmark`, `smtp`, `newsletter`, `waitlist`.
- Analytics/cookies: `analytics`, `gtag`, `pixel`, `posthog`, `plausible`, `cookies`, `localStorage`, `sessionStorage`.
- Hosting/processors: env vars, deployment docs, storage clients, database clients, cloud SDKs.

## Research Notes

Record each source as:

- title
- publisher/regulator
- URL
- published/updated date when available
- accessed date
- supported rule or review criterion

If a source is stale, unofficial, jurisdiction-mismatched, or only loosely relevant, mark that limitation.
