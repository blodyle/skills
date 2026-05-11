# Evidence Workflow

## Goal

The audit should leave a durable trail. The final report must be based on files created during the run, not on memory-only browsing.

## Workspace

Use a project-local folder unless the user asks otherwise:

```text
seo-audits/<project-slug>-<date>/
  README.md
  evidence/
    current-site/
    competitors/
    repo/
    sources.md
  scratch/
  report.html
```

`README.md` should capture:

- client/project name
- website URL
- market and language
- audit objective
- date
- known limitations
- generated files

## Website Evidence

Collect what is available and relevant:

- `robots.txt`
- XML sitemap index and child sitemaps
- key page HTML or extracted text
- CMS API inventories where exposed, such as WordPress REST page/post lists
- status code and redirect notes for important URLs
- title tags, meta descriptions, H1s, canonical URLs, hreflang when relevant
- structured data snippets
- obvious stale/default pages, duplicate pages, thin pages, broken or confusing pages
- navigation, footer, CTAs, forms, phone/email/WhatsApp links
- trust signals: team, credentials, testimonials, case studies, partners, guarantees, privacy, policies
- local SEO signals: location pages, NAP consistency, maps, service areas, accessibility, opening hours

Prefer structured extraction when possible. Save raw data in `evidence/current-site/` and summarized findings in `scratch/`.

## Search And Platform Evidence

When current guidance matters, use primary or highly reputable sources. Prioritize:

- Google Search Central
- Bing/Microsoft documentation
- schema.org
- OpenAI, Anthropic, Perplexity, and other AI-search/crawler documentation
- reputable SEO practitioners and publications when official docs do not cover the strategic question

Log source URLs in `evidence/sources.md` with one-line notes.

## Scratch Files

Use short, structured notes. Good scratch headings:

```markdown
## Observed
## Evidence
## Inference
## Opportunity
## Risks
## Open Questions
```

Do not wait until the end to write scratch notes. The scratch files are the audit's working memory.

## Synthesis Pass

Before creating `report.html`:

- reread all scratch files
- reread `evidence/sources.md`
- check whether recommendations are supported by observed evidence
- downgrade unsupported ideas to hypotheses
- remove generic advice that does not connect to the site, market, repo, or competitors
