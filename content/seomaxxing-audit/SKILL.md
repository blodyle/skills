---
name: seomaxxing-audit
description: "Use this skill when the user wants a comprehensive evidence-first website audit, SEO/AI-search audit, competitor comparison, brand/positioning review, conversion or lead-generation strategy, proposed site structure, or a self-contained HTML strategy report based on a live website, market research, and optionally a codebase/back-office repository."
---

# Seomaxxing Audit

## Purpose

Run an evidence-first website growth audit. This skill is for work that is broader than a normal SEO brief: current website archaeology, technical SEO, information architecture, brand positioning, competitor analysis, conversion paths, lead-generation workflows, repo/back-office integration opportunities, and a final self-contained HTML report.

The central behavior is: **build an audit workspace first, then write the report from the files**. Do not rely on browsing memory alone.

## Non-Negotiables

- Create or choose a local audit workspace before final synthesis. Persist fetched evidence, notes, and scratch analysis as files.
- Inspect the real website when a URL is available: `robots.txt`, sitemap files, key pages, status/redirect behavior, titles, meta descriptions, H1s, canonicals, structured data, stale/default CMS content, navigation, CTAs, trust signals, and local/business signals where relevant.
- Search the web for current competitor, SERP, and platform guidance unless the user explicitly says not to browse.
- If the user provides a repository or asks for repo-aware strategy, inspect real routes, schemas, forms, integrations, workflows, and data models before recommending implementation.
- Ask only for blockers. If enough context exists, proceed with explicit assumptions and document limitations.
- Keep sourced observations, local evidence, and strategic inference separate in the scratch files.
- Avoid fake expertise, fake ratings, fake reviews, unsupported claims, generic AI filler, and keyword-stuffing.
- For medical, legal, financial, or other high-stakes sites, treat simulators and tools as educational or triage-oriented only; never recommend diagnostic or regulated claims unless supported by the client and applicable rules.
- Default final output is `report.html`: a self-contained HTML report that can live in git history and open locally.

## Workflow

1. Classify the audit:
   - Current website audit
   - SEO and AI-search audit
   - Competitor and market comparison
   - Brand and positioning review
   - Conversion or lead-generation audit
   - Repo/back-office integration strategy
   - Full website strategy report

2. Set up the audit workspace:
   - Prefer a path inside the current project, for example `seo-audits/<project-slug>-<YYYY-MM-DD>/`.
   - If the user requested a different path, use that.
   - Use this shape unless the project needs something else:

```text
seo-audits/<project-slug>-<date>/
  README.md
  evidence/
    current-site/
    competitors/
    repo/
    sources.md
  scratch/
    01-site-inventory.md
    02-technical-seo.md
    03-content-ia-brand.md
    04-competitors.md
    05-conversion-leads.md
    06-repo-integration.md
    07-opportunities-roadmap.md
  report.html
```

3. Load only the references needed:
   - `references/evidence-workflow.md` for workspace layout, fetching evidence, scratch files, and synthesis discipline.
   - `references/report-html.md` for report structure, HTML layout, dashboards, tables, charts, and visual QA.
   - `references/competitor-analysis.md` for competitor selection and comparison patterns.
   - `references/repo-integration.md` for lead-generation, CRM, back-office, and implementation recommendations.
   - `references/quality-gates.md` before final publication or delivery.

4. Gather evidence in passes:
   - Website pass: collect page inventory, sitemap/robots/canonical data, important page HTML/text, visible copy, IA, CTAs, trust signals, and stale/default content.
   - Search/SEO pass: inspect title/meta/H1 patterns, internal links, structured data, local SEO, index hygiene, image/content issues, and AI-search visibility factors.
   - Competitor pass: identify 5-8 useful competitors or analogues, save notes for each, and compare IA, content, UI, trust signals, conversion, and SEO footprint.
   - Repo pass, when relevant: inspect current models, forms, routes, workflows, integrations, analytics hooks, and admin/back-office surfaces. Recommend implementation paths that fit the existing codebase.
   - First-party data pass, when available: incorporate Google Search Console, Bing Webmaster Tools, analytics, conversion logs, CRM exports, call/WhatsApp attribution, or keyword exports.

5. Write scratch analysis as you go:
   - Each scratch file should capture `Observed`, `Evidence`, `Inference`, `Opportunity`, and `Open Questions` where useful.
   - Keep updating the scratch files instead of jumping straight to the final report.
   - If new findings change earlier assumptions, revise the relevant scratch file.

6. Synthesize before writing the final:
   - Reread the scratch files and `evidence/sources.md`.
   - Resolve contradictions and mark uncertainty explicitly.
   - Prioritize actions by likely business impact, implementation effort, risk, and dependency order.

7. Create `report.html`:
   - Make it self-contained: inline CSS and small inline JavaScript only when useful.
   - Use clear sections, comparison tables, issue/opportunity matrices, roadmap phases, and source links.
   - Add dashboard elements, charts, filters, accordions, or scorecards only when they improve human understanding.
   - Keep the design calm, readable, and printable. Avoid decorative complexity.

8. Verify:
   - Confirm the HTML opens locally.
   - If browser tools are available, visually inspect the report at desktop width and check that tables, charts, and text do not overflow.
   - Run lightweight file checks and summarize generated paths.

## Output Defaults

For the final answer, keep it short:

```markdown
Created the audit workspace and HTML report:
- [report.html](/absolute/path/to/report.html)
- [scratch folder](/absolute/path/to/scratch)

Verified: opened/rendered locally, checked layout, and preserved evidence files.
```
