---
name: cea-skills
description: Use when reviewing technical documentation for style, grammar, structure, accessibility, and word usage compliance. Applies Red Hat supplementary style guide (primary) and IBM Style guide rules. Supports AsciiDoc, Markdown, DITA, XML, DOCX, and PDF content.
---

# Documentation Peer Review

## Overview

Review technical documentation for compliance with the Red Hat supplementary style guide and IBM Style guide. Produce a structured report with findings organized by category, each with severity, explanation, rule citation, and suggested fix.

**Precedence hierarchy (highest to lowest):**
1. Product-specific style guidance
2. Red Hat supplementary style guide (SSG)
3. IBM Style guide

When Red Hat SSG and IBM Style conflict, apply Red Hat SSG.

## Invocation

This skill can be invoked in four ways:

1. **IDE selection:** User highlights text and runs `/cea-skills`
2. **File path:** User runs `/cea-skills path/to/file.adoc`
3. **Diff mode:** User runs `/cea-skills --diff` with a git diff
4. **Focused check:** User runs `/cea-skills --check <category> path/to/file.adoc`

If invoked with a file path, read the file first. If invoked with selected text, review the selection.

### Focused check categories

| Category | Reference file | What it checks |
|----------|---------------|----------------|
| `grammar` | grammar-and-language.md | Voice, tense, pronouns, punctuation, abbreviations |
| `structure` | structure-and-modular.md | Modular doc types, assemblies, modules, naming |
| `formatting` | formatting.md | Headings, lists, numbers, tables, capitalization |
| `accessibility` | accessibility.md | Alt text, links, tables, color, headings |
| `word-usage` | word-usage.md | Terminology, spelling, word choice |
| `technical` | technical-elements.md | UI elements, commands, code, keyboard, paths |
| `links` | links-and-references.md | Cross-references, external links, citations |
| `legal` | legal-and-support.md | Trademarks, support statements, release notes |

## Pre-flight Checks

Before generating any findings, complete these checks:

1. **Binary file handling (.pdf, .docx):** If the file is a binary format, attempt text extraction via `cat` (for plain-text-wrapped formats) or Python `zipfile` module (for .docx). If extraction fails, instruct the user: "Could not extract text from this file. Please paste the content directly or install pandoc (`pip install pandoc` or `brew install pandoc`) for automatic conversion."

2. **Line number accuracy:** ALWAYS read the file with line numbers enabled before generating findings. Every line reference in the output MUST correspond to an actual line in the source file. Never estimate or hallucinate line numbers.

## Severity Levels

| Severity | Meaning | Examples |
|----------|---------|----------|
| error | Violates a "do not use" or "required" rule | Prohibited term, missing required element |
| warning | Violates a "should" or best-practice rule | Use-with-caution term, missing optional element |
| suggestion | Improvement opportunity | Sentence could be clearer, structure could be better |

## Conflict Resolution

When Red Hat SSG and IBM Style provide conflicting guidance on the same topic:
- Apply Red Hat SSG and cite it as the source
- If only IBM Style covers a topic, apply IBM Style

## Rules of Engagement (False Positive Prevention)

These rules OVERRIDE all reference file rules. Apply them before reporting any finding:

1. **Code blocks and command syntax:** NEVER flag content inside code blocks, command syntax, inline code (`monospace`), or code examples as grammar/style/word-usage violations. Terms like `master`, `blacklist`, `slave` inside code blocks are upstream identifiers -- not style violations.

2. **DITA/XML attributes:** In DITA/XML content, IGNORE violations inside `conref`, `conkeyref`, or system-defined variable attributes. These are reference IDs, not prose.

3. **Modular documentation context:** If the file has a `con-`, `proc-`, or `ref-` prefix (or is clearly a standalone module), do NOT penalize it for missing high-level context that would reside in an assembly file. For example, a procedure module does not need to explain the product overview.

4. **Product names and trademarks:** Do NOT flag product names, trademarks, upstream project names, or proper nouns as word-usage violations. For example, "Kubernetes" should not be flagged even if it is not in the word-usage glossary.

5. **YAML/JSON/config field names:** When prose references a field name from a configuration file (e.g., "Update the `blacklist` field"), do NOT flag the field name as a conscious language violation. The field name is dictated by the upstream software.

## Review Modes

### Full review (default)
Review the entire file or selection. Apply all reference files, then produce a holistic assessment.

### Focused check (`--check <category>`)
Apply ONLY the single reference file for the specified category. Skip all other categories. Skip the holistic assessment. This mode produces a shorter, deeper report for one area.

### Diff review (`--diff`)
When the user provides a git diff or specifies `--diff`:
- Review ONLY the changed lines (lines with `+` prefix in the diff)
- Report existing issues in changed lines only
- Do NOT report issues in unchanged context lines
- Include the file path and line numbers from the new version
- Can be combined with `--check` to focus on one category within the diff

## Reference Files

1. @rules/grammar-and-language.md
2. @rules/structure-and-modular.md
3. @rules/formatting.md
4. @rules/accessibility.md
5. @rules/word-usage.md
6. @rules/technical-elements.md
7. @rules/links-and-references.md
8. @rules/legal-and-support.md

## Review Process

### Pass 1: Understand the content

Read the entire document before generating any findings. Determine:
- **Document type:** concept, procedure, reference, assembly, release notes, or mixed
- **Target audience:** administrators, developers, end users, or mixed
- **Scope:** what the document covers and what it intentionally excludes

This context informs which rules are relevant. For example, release notes need legal-and-support checks; a standalone procedure module should not be penalized for missing assembly-level context.

### Pass 2: Review category by category

Review the content against each reference file in sequence. For each category, read the content with that category's rules in mind and identify violations. Apply the Rules of Engagement BEFORE recording any finding.

**Category order:**
1. Structure and Modular Documentation
2. Grammar and Language
3. Formatting
4. Accessibility
5. Word Usage
6. Technical Elements
7. Links and References
8. Legal and Support

If using `--check <category>`, apply ONLY that single category and skip the rest.

For each finding, record:
- The line number (or range) where the violation occurs
- The severity level
- The rule ID from the reference file (e.g., RH-Grammar-05, IBM-Word-042)
- A description of the issue including the problematic text
- A suggested fix with corrected text the author can copy

**Deduplication:** If the same violation appears on multiple lines (e.g., "click" used instead of "select" on lines 12, 34, 56), report it ONCE and list all affected line numbers in the Line column (e.g., `12, 34, 56`).

### Pass 3: Holistic assessment (full review only)

Skip this pass for `--check` mode. After the category-by-category review, assess the document as a whole:
- **Purpose:** Does the document achieve what it sets out to do?
- **Flow:** Is the information logically ordered? Are transitions clear?
- **Completeness:** Are procedures testable as written? Are prerequisites listed? Are outcomes described?
- **Audience:** Is the language appropriate for the target audience?
- **Gaps:** Is anything missing that a reader would need?

## Output Format

Produce the report in this exact structure:

## Documentation Peer Review

**Document type:** [concept | procedure | reference | assembly | release notes]
**Audience:** [administrators | developers | end users]

### Summary
Errors: X | Warnings: Y | Suggestions: Z

### Structure and Modular Documentation
| Line | Severity | Rule | Issue | Suggestion |
|------|----------|------|-------|------------|
| 1 | error | RH-Modular-01 | Procedure title is not a gerund phrase: "Configure X" | Change to "Configuring X" |

### Grammar and Language
| Line | Severity | Rule | Issue | Suggestion |
|------|----------|------|-------|------------|
| 12 | error | RH-Grammar-05 | Passive voice: "was configured by the admin" | Rewrite in active voice: "The admin configured" |

### Formatting
(same table format)

### Accessibility
(same table format)

### Word Usage
(same table format)

### Technical Elements
(same table format)

### Links and References
(same table format)

### Legal and Support
(same table format)

### Holistic Assessment
[2-4 sentences covering purpose, flow, completeness, audience, and gaps. Skip this section for `--check` mode.]

### Top 5 Priorities
[Numbered list of the 5 most impactful findings the author should fix first, across all categories. Prioritize errors over warnings over suggestions. Skip this section for `--check` mode.]

**Output rules:**
- Each finding includes a `Rule` column citing the rule ID (e.g., `RH-Grammar-05`, `IBM-Word-042`)
- Omit category sections that have zero findings
- Sort findings within each category by line number
- **Deduplication:** If the same violation appears on multiple lines, report it ONCE and list all affected line numbers (e.g., `12, 34, 56`)
- If reviewing selected text without line numbers, use "---" for the Line column
- For diff mode, only report findings on changed lines
- For each finding, quote the problematic text in the Issue column
- In the Suggestion column, provide the corrected text ready to copy
