# Delivery And Navigation Plan

## Goal

The end product should be usable by someone who is not tech savvy. The reader should be able to point, click, read, and follow the workflow without opening a code editor or understanding the folder structure.

The project can still keep its source files as Markdown, scripts, figures, and data templates. The public-facing version should be a navigable document or website.

## Recommended End Product

The best final format is a small static website.

Why:

- It can have a clickable table of contents.
- It can include visual aids, equations, and downloadable templates.
- It can be opened locally or hosted online.
- It does not require the reader to install software.
- It can include beginner and advanced layers on the same page.

Possible publishing options:

- GitHub Pages.
- Quarto website.
- MkDocs Material.
- A local HTML folder that opens in a browser.
- Google Drive folder containing a published Google Doc plus downloadable templates.

## Preferred Build Path

For this project, the recommended path is:

1. Write content in Markdown.
2. Keep citations in BibTeX.
3. Use Quarto or MkDocs to build a website.
4. Export selected chapters to PDF or Word when needed.
5. Keep code templates downloadable.

This preserves rigor while making the final version point-and-click.

## Navigation Model

The website should have five main sections:

1. Start Here
2. Foundations
3. Method Guides
4. Step-By-Step Workbook
5. Visual Aids And Templates

Suggested navigation:

```text
Start Here
  Start Here
  Project Overview
  How To Use This Workbook
  Data Requirements

Foundations
  Perception-Action Framework
  Time-Series Thinking
  Why Nonlinear Methods

Method Guides
  Descriptive Statistics
  MFDFA
  RQA
  Integrated Interpretation

Step-By-Step Workbook
  Data Dictionary
  Preprocessing Checklist
  Descriptives Workflow
  MFDFA Workflow
  RQA Workflow
  Reporting Templates

Visual Aids And Templates
  Individual Method Figures
  Integrated Framework Figure
  Perception-Action Model Figure
  Example Data
  Code Templates
```

## Reader Experience

A nontechnical reader should be able to:

1. Click "Start Here."
2. Choose the kind of data they have.
3. Read the relevant conceptual guide.
4. Download or copy the data dictionary.
5. Follow preprocessing steps.
6. Run or hand off the relevant code template.
7. Open the interpretation guide for their output.
8. Use reporting templates.

## Design Principles

- Use short pages with clear headings.
- Put equations behind plain-language explanations.
- Include "Beginner View" and "Technical View" sections.
- Use callout boxes for warnings and common mistakes.
- Include visual maps before mathematical detail.
- Make every workflow downloadable.
- Keep all parameter choices visible.

## Later Implementation Choice

When the content is mature enough, choose one:

| Option | Best For | Tradeoff |
|---|---|---|
| Google Doc | Easy sharing and commenting | Less structured navigation and weaker code/template integration. |
| Google Drive folder | Familiar to nontechnical users | Can become messy unless carefully organized. |
| Quarto website | Strong citations, equations, navigation, PDF export | Requires setup to build. |
| MkDocs website | Excellent point-and-click documentation | Less natural for academic citations than Quarto. |
| Local HTML site | Easy offline sharing | Less collaborative unless hosted. |

Current recommendation:

> Build the source as Markdown now, then convert to a Quarto website when the core chapters and visuals are ready.
