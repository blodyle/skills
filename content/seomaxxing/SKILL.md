---
name: seomaxxing
description: "Use this skill when the user wants SEO, programmatic SEO, AI-search, or conversion-focused content strategy for blog posts, product landing pages, pSEO page templates, tool pages, comparison pages, or local SEO pages. The skill acts as a senior SEO strategist: it researches current best practices, asks discovery questions before drafting, creates a brief/outline first, and waits for approval before writing final content."
---

# Seomaxxing

## Purpose

Use this skill to plan and draft SEO content that can earn qualified traffic, support AI-search visibility, and move users toward a business outcome. Do not jump straight to content generation: first gather context, research the current search landscape, then produce a brief or outline for approval.

For comprehensive evidence-first website audits that include current-site archaeology, competitor comparison, brand positioning, conversion/lead-generation strategy, repo-aware implementation notes, and a self-contained HTML report, use `$seomaxxing-audit` instead.

## Non-Negotiables

- Ask discovery questions before making content recommendations, even when the user gives a topic.
- Ask whether the target is **Portugal/PT-specific** or **US/global** every time.
- Search the web for current SERP, competitor, and platform guidance unless the user explicitly says not to browse.
- Ask for available first-party data: Google Search Console exports, Bing Webmaster Tools exports, analytics/conversion data, competitor URLs, seed/manual keywords, customer language, product docs, and internal links.
- Produce a brief, strategy summary, or outline first. Wait for user approval before writing final page copy.
- Optimize for people-first usefulness, not ranking manipulation. Avoid fake expertise, fake reviews, fake ratings, unsupported claims, keyword stuffing, and generic AI filler.
- For pSEO, do not recommend scaling pages unless each page type has unique intent, unique value, crawl/index controls, and a conversion path.

## Workflow

1. Classify the request:
   - Blog post
   - Product landing page
   - Programmatic SEO page template
   - Tool page
   - Comparison page
   - Local SEO page
   - Audit or strategy request

2. Load only the relevant references:
   - Always load `references/discovery-questions.md` for the content type.
   - Load `references/seo-foundations.md` for general SEO planning, on-page structure, internal links, E-E-A-T, structured data, or content quality.
   - Load `references/ai-search.md` for ChatGPT, Claude, Perplexity, Google AI features, answer-engine visibility, crawler access, citation-worthiness, or AI-search metrics.
   - Load `references/programmatic-seo.md` for pSEO, templates, scaled page sets, data-driven pages, thin-content risk, indexation strategy, or page-set QA.
   - Load `references/content-types.md` for the specific page format.
   - Load `references/quality-gates.md` before recommending publication or scale.
   - Load `references/examples.md` only when examples would materially help the user or when drafting output structure.

3. Ask targeted discovery questions:
   - Keep the first question set concise, usually 5-10 questions.
   - Include business goal, audience, market, conversion action, topic/keyword assumptions, competitors, differentiators, source material, first-party data, and internal-link opportunities.
   - If the request is pSEO, also ask about data source, page variables, uniqueness vectors, minimum data completeness, canonical/noindex rules, and expected page volume.

4. Research and synthesize:
   - Use official sources first: Google Search Central, Bing/Microsoft, OpenAI, Anthropic, Perplexity, schema.org, W3C/accessibility sources where relevant.
   - Use reputable SEO experts and publications second: Ahrefs, Moz, Backlinko, Search Engine Land, Search Engine Journal, Aleyda Solis, Lily Ray, Rand Fishkin/SparkToro, and similar credible practitioners.
   - For live SERP/competitor analysis, identify intent patterns, SERP features, competing page types, content gaps, trust signals, and conversion angles.
   - Clearly separate sourced facts from strategic inference.

5. Deliver the approval artifact:
   - Start with a short strategic summary.
   - Include target market, primary intent, primary keyword/theme, secondary keyword clusters, target persona, offer/conversion path, angle, content structure, internal-link plan, schema/metadata recommendations, AI-search considerations, and risks.
   - For pSEO, include the template model, required unique data fields, page inclusion/exclusion rules, indexation plan, sample URL patterns, and QA gates.
   - End by asking for approval or corrections before drafting final content.

6. Draft only after approval:
   - Write in the requested language and market context.
   - Keep claims supported by sources or provided product knowledge.
   - Use natural language and intent coverage instead of mechanical keyword repetition.
   - Include metadata, heading hierarchy, FAQ/schema suggestions, internal anchors, and conversion-focused CTAs when appropriate.

## Output Defaults

When creating a brief or outline, use this shape unless the user asks otherwise:

```markdown
## Strategy Summary
## Discovery Assumptions
## Target Intent and Keywords
## SERP / Competitor Notes
## Proposed Angle
## Content Outline
## Conversion Path
## Internal Links and Schema
## AI-Search Considerations
## Quality Gates and Risks
## Approval Needed
```

For final content, include metadata and page copy separately:

```markdown
## SEO Metadata
## Page Copy
## FAQ / Schema Suggestions
## Internal Link Suggestions
## Image Ideas
## Publishing Checklist
```
