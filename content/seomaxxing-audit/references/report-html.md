# HTML Report

## Default Sections

Use this structure unless the user asks for something else:

```text
Executive Summary
Method and Scope
Current Website Review
Technical SEO
Information Architecture
Content and Brand Positioning
Conversion and Lead Generation
Competitor Comparison
SEO and AI-Search Strategy
Recommended Website Structure
Tools, Simulators, and Interactive Features
Content Ideas
Implementation Roadmap
Measurement Plan
Quality Gates and Risks
Sources and Evidence
```

## HTML Rules

- Generate a self-contained `report.html` with inline CSS.
- Use semantic HTML: `main`, `section`, `h1`-`h3`, tables, lists, and links.
- Keep it readable in browser and useful in git history.
- Include source links and date of evidence collection.
- Keep technical terms in English when the user asks for that.
- Match the user's requested language and market.
- Do not use decorative dashboards that obscure the strategy.

## Useful Interactive Elements

Add these only when they improve comprehension:

- scorecards for current-state ratings
- issue tables filterable by `Technical`, `Content`, `Brand`, `Conversion`, `Local SEO`, `AI-search`, or `Repo`
- competitor comparison matrix
- priority matrix with `Impact`, `Effort`, `Risk`, and `Phase`
- expandable evidence sections
- simple charts for issue counts, page types, or opportunity categories

Keep JavaScript small and inline. The report should remain useful if JavaScript is disabled.

## Visual QA

Before delivery:

- open or render the file locally when tools allow it
- check desktop readability
- check that wide tables do not break the layout
- check that text does not overlap
- check that interactive filters still show all content by default or have a reset state
- verify source links are visible and not hidden behind interactions
