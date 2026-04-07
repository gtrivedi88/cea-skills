# doc-peer-review

A Claude Code skill that peer-reviews technical documentation against the Red Hat supplementary style guide (primary) and IBM Style guide.

## Install

**Personal install** (available in all projects):

```bash
git clone <repo-url> ~/.claude/skills/doc-peer-review
```

**Project install** (available only in the current project):

```bash
git clone <repo-url> .claude/skills/doc-peer-review
```

## Optional setup

Run the setup script to check for optional dependencies:

```bash
./setup.sh
```

This verifies whether `pandoc` is installed, which is required for reviewing binary file formats such as `.docx` and `.pdf`. The skill works without pandoc but is limited to text-based formats.

## Usage

### IDE text selection

Select text in your editor, then invoke the skill:

```
/doc-peer-review
```

The skill reviews the selected text and returns findings inline.

### File path

Pass a file path directly:

```
/doc-peer-review path/to/file.adoc
```

### Diff mode

Review only the changed lines in a git diff:

```
/doc-peer-review --diff
```

This is useful for pre-merge reviews where you want findings scoped to your changes rather than the entire file.

## Example output

```
## Documentation Peer Review

### Summary
The document has several style and structure issues that should be addressed before publication.
Errors: 5 | Warnings: 3 | Suggestions: 2

### Grammar and Language
| Line | Severity | Rule | Issue | Suggestion |
|------|----------|------|-------|------------|
| 12 | warning | RH-Grammar-08 | Passive voice: "was configured by the admin" | Rewrite: "The admin configured" |
| 25 | suggestion | RH-Grammar-25 | Sentence exceeds 25 words | Split into shorter sentences |

### Word Usage
| Line | Severity | Rule | Issue | Suggestion |
|------|----------|------|-------|------------|
| 8 | error | RH-Word-139 | "utilize" is prohibited | Use "use" instead |

...
```

## Review categories

The skill organizes findings into eight categories:

- **Grammar and Language** -- tense, voice, agreement, clarity, and sentence structure
- **Structure and Modular Documentation** -- module types, required sections, and document organization
- **Formatting** -- headings, lists, code blocks, and AsciiDoc/Markdown conventions
- **Accessibility** -- alt text, heading hierarchy, link text, and inclusive language
- **Word Usage** -- preferred terminology, banned words, and product names
- **Technical Elements** -- commands, variables, placeholders, and code annotations
- **Links and References** -- cross-references, bare URLs, and link formatting
- **Legal and Support** -- trademarks, copyright, and support-scope language

## Source guides

Rules are drawn from the following guides, listed in order of precedence:

1. **Red Hat supplementary style guide** (primary -- takes precedence when guides conflict)
2. **IBM Style guide**
3. **Red Hat Modular Documentation Reference Guide**
4. **Red Hat Accessibility Guide for Writers**

When a rule from the Red Hat supplementary style guide conflicts with the IBM Style guide, the Red Hat guidance applies.

## Supported formats

| Category | Formats |
|----------|---------|
| Native (no extra dependencies) | `.adoc`, `.md`, `.dita`, `.xml` |
| With pandoc installed | `.docx`, `.pdf` |

## Severity levels

| Severity | Definition |
|------------|---------------------------------------------------------------------------|
| **error** | Violates a mandatory style rule. Must be fixed before publication. |
| **warning** | Deviates from recommended practice. Should be fixed unless justified. |
| **suggestion** | Optional improvement for clarity, consistency, or readability. |

## Contributing

Contributions are welcome. To get involved:

- **Report issues** -- Open an issue describing the incorrect or missing behavior, including a sample input and the expected finding.
- **Suggest rule changes** -- Open an issue with the rule ID (if existing) or proposed rule, the source guide and section that supports the change, and a before/after example.
- **Submit fixes** -- Fork the repository, make your changes on a feature branch, and open a merge request. Include tests for any new or modified rules.
