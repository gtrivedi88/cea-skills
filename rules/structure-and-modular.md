# Structure and modular documentation reference

Rules for module types, document structure, file naming, anchors, headings, short descriptions, lead-in sentences, and admonitions. Files with `con-`, `proc-`, `ref-`, or `assembly-` prefixes are standalone modules and must not be penalized for missing assembly context.

## Module type detection

**`RH-Modular-01` -- Identify module type from filename prefix and title form**
Severity: **error** | Source: Modular Docs Guide

Detect the type using the filename prefix (`con-`, `proc-`, `ref-`, `assembly-`) or `:_mod-docs-content-type:` attribute. When neither is present, infer from the title: a gerund phrase signals a procedure; a noun phrase signals a concept or reference.

- Incorrect: `proc-cluster-nodes.adoc` with a noun-phrase title and no procedure steps.
- Correct: `proc-deploying-the-application.adoc` with gerund title and numbered imperative steps.

## Concept module checklist

**`RH-Modular-02` -- Concept title must be a noun phrase**
Severity: **error** | Source: Modular Docs Guide

- Incorrect: `= Configuring identity providers`
- Correct: `= Identity providers`

**`RH-Modular-03` -- Concept must begin with a short introduction paragraph**
Severity: **error** | Source: Modular Docs Guide

The first block after the title must be a single paragraph answering "What is this?" and "Why care?" Do not start with an admonition, list, or code block.

- Incorrect: Opening with `NOTE: This feature is available only in version 4.12.`
- Correct: `Identity providers validate user credentials and issue authentication tokens.`

**`RH-Modular-04` -- Concept modules must not contain numbered procedure steps**
Severity: **warning** | Source: Modular Docs Guide

Action items belong in procedure modules. Brief context-dependent actions are acceptable if the heading stays a noun phrase, but formal numbered procedures are not.

- Incorrect: A concept "Cluster logging" containing numbered installation steps.
- Correct: A concept "Cluster logging" explaining the feature, linking to "Installing cluster logging."

**`RH-Modular-05` -- Subheadings are allowed in concept modules (do not flag)**
Source: Modular Docs Guide

NOTE: This is not a violation rule. Subheadings in concept modules are acceptable. Do not flag them. Consider suggesting a split into multiple modules only if a concept body is very large.

**`RH-Modular-32` -- Concept modules: use visuals and examples**
Severity: **suggestion** | Source: Modular Docs Guide

Consider including graphics, diagrams, lists, tables, or examples in concept modules to speed up understanding. Explain only things visible to users -- even if a concept is interesting, it does not require explanation if not user-visible.

## Procedure module checklist

**`RH-Modular-06` -- Procedure title must be a gerund phrase**
Severity: **error** | Source: Modular Docs Guide

- Incorrect: `= Deploy OpenShift Container Platform`
- Correct: `= Deploying OpenShift Container Platform`

**`RH-Modular-07` -- Procedure must include an introduction paragraph**
Severity: **error** | Source: Modular Docs Guide

A short paragraph must appear between the title and the first section (Prerequisites or Procedure), providing context for why and what.

- Incorrect: Starting immediately with `.Prerequisites` after the title.
- Correct: An introductory sentence followed by the Prerequisites section.

**`RH-Modular-08` -- Prerequisites heading must be plural**
Severity: **error** | Source: Modular Docs Guide

Use a bulleted list under the heading "Prerequisites" (never "Prerequisite").

- Incorrect: `.Prerequisite`
- Correct: `.Prerequisites`

**`RH-Modular-09` -- Steps must be numbered, imperative, one action per step**
Severity: **error** | Source: Modular Docs Guide, IBM

Each step describes one user action in imperative mood. Do not present a step's result as a separate numbered step.

- Incorrect: `1. Click **File**. 2. Click **Print**.`
- Correct: `1. Click **File > Print**.`

**`RH-Modular-10` -- Single-step procedures use a bullet, not a numbered list**
Severity: **error** | Source: Modular Docs Guide, RH SSG

- Incorrect: `1. Install the `dnf-automatic` package.`
- Correct: `* Install the `dnf-automatic` package.`

**`RH-Modular-11` -- No custom subheadings in procedure modules**
Severity: **error** | Source: Modular Docs Guide

Only predefined sections are allowed: Prerequisites, Verification/Results/Result, Troubleshooting, Next steps/Next step, Additional resources.

- Incorrect: Adding `== Advanced configuration` inside a procedure module.
- Correct: Using only the predefined section headings.

**`RH-Modular-12` -- Do not use "please" in instructions**
Severity: **warning** | Source: IBM

- Incorrect: `1. Please enter your credentials.`
- Correct: `1. Enter your credentials.`

**`RH-Modular-33` -- Procedure SEO keywords**
Severity: **suggestion** | Source: Modular Docs Guide

The procedure introduction should include key words that relate to the module to maximize search engine optimization.

**`RH-Modular-34` -- Prerequisites: avoid obvious items**
Severity: **suggestion** | Source: Modular Docs Guide

Focus on relevant prerequisites that users might not otherwise be aware of. Do not list obvious prerequisites. If a prerequisite applies to all procedures in a user story, consider listing it in the assembly file instead.

**`RH-Modular-35` -- Troubleshooting section guidance**
Severity: **suggestion** | Source: Modular Docs Guide

The optional Troubleshooting section in procedure modules should be short. If extensive troubleshooting is needed, create a separate troubleshooting module.

**`RH-Modular-36` -- Next steps must not be a second procedure**
Severity: **error** | Source: Modular Docs Guide

Do not use the "Next steps" section to provide a second list of instructions. It should contain links or brief guidance, not procedural steps.

**`RH-Modular-37` -- Additional resources: relevance and ordering**
Severity: **suggestion** | Source: Modular Docs Guide

Focus on relevant resources; do not list resources for completeness. If both "Next steps" and "Additional resources" are present, list "Next steps" first. Check for duplicate ID conflicts when both assembly and module have Additional Resources sections.

## Reference module checklist

**`RH-Modular-13` -- Reference title must be a noun phrase**
Severity: **error** | Source: Modular Docs Guide, IBM

- Incorrect: `= Listing supported configuration options`
- Correct: `= Supported configuration options`

**`RH-Modular-14` -- Reference must begin with a short introduction**
Severity: **error** | Source: Modular Docs Guide

- Incorrect: Starting a module with a table and no introductory text.
- Correct: `The following table lists the configuration parameters and their default values.`

**`RH-Modular-15` -- Reference body must use structured formats**
Severity: **warning** | Source: Modular Docs Guide

Organize reference data in lists, tables, or other scannable formats in logical order. Subheadings are permitted.

- Incorrect: Long unstructured paragraphs of reference data.
- Correct: A table with columns for name, type, default, and description.

**`RH-Modular-38` -- Reference modules: split large modules**
Severity: **suggestion** | Source: Modular Docs Guide

If a reference module is large and complex, consider splitting it into multiple standalone reference modules. Subheadings are allowed in reference modules.

## Assembly checklist

**`RH-Modular-16` -- Assembly title must match its content type**
Severity: **error** | Source: Modular Docs Guide

Use a gerund title if the assembly includes procedure modules (e.g., "Encrypting block devices using LUKS"). Use a noun phrase if it contains no procedures (e.g., "API reference").

- Incorrect: An assembly with procedure modules titled "Block device encryption."
- Correct: "Encrypting block devices using LUKS."

**`RH-Modular-17` -- Assembly must include an introduction paragraph**
Severity: **error** | Source: Modular Docs Guide

The introduction explains what the user accomplishes by working through the assembled modules.

- Incorrect: Beginning directly with `include::` directives.
- Correct: An introductory paragraph followed by module includes.

**`RH-Modular-18` -- Included modules must use leveloffset**
Severity: **warning** | Source: Modular Docs Guide

All module titles use H1 (`=`); `leveloffset` adjusts the rendered hierarchy at build time.

- Incorrect: `include::modules/proc-deploying-app.adoc[]`
- Correct: `include::modules/proc-deploying-app.adoc[leveloffset=+1]`

**`RH-Modular-19` -- Reused modules must use context variables in anchors**
Severity: **warning** | Source: Modular Docs Guide

Embed `{context}` in the anchor and define `:context: assembly-name` before each include to prevent duplicate-ID errors.

- Incorrect: `[id="deploying-the-app"]` in a module reused across assemblies.
- Correct: `[id="deploying-the-app_{context}"]` with `:context: my-assembly` before the include.

**`RH-Modular-39` -- Assembly-level prerequisites**
Severity: **warning** | Source: Modular Docs Guide

Assembly-level prerequisites are applicable to all modules in the assembly and should use second-level heading syntax (appearing in the table of contents).

**`RH-Modular-40` -- Nesting assemblies: context variable restoration**
Severity: **warning** | Source: Modular Docs Guide

When nesting assemblies, the `:context:` variable persists and can cause conflicts. Use the pattern: `ifdef::context[:parent-context: {context}]` at top and `ifdef::parent-context[:context: {parent-context}]` at bottom to restore context. Avoid nesting assemblies too deep -- consider linking instead.

**`RH-Modular-41` -- Cross-references to reused modules must specify context**
Severity: **warning** | Source: Modular Docs Guide

For all cross-references to reused modules, specify which context (assembly) you want to link to using the format `xref:anchor-name_context-variable-name[]`.

## File naming

**`RH-Modular-20` -- Module files must use the correct type prefix**
Severity: **warning** | Source: Modular Docs Guide

Use `prefix-filename.adoc` or `prefix_filename.adoc` with prefixes: `con` (concept), `proc` (procedure), `ref` (reference), `assembly` (assembly). If omitting prefixes, include `:_mod-docs-content-type:`.

- Incorrect: `deploying-the-application.adoc` (no prefix, no content-type attribute)
- Correct: `proc-deploying-the-application.adoc`

**`RH-Modular-42` -- No special characters in file names**
Severity: **error** | Source: Modular Docs Guide

Do not include special characters in file names. Ensure all team members use the same file naming conventions.

## Anchor format

**`RH-Modular-21` -- Anchors must use `[id="filename_{context}"]` format**
Severity: **warning** | Source: Modular Docs Guide

Use `[id="filename_{context}"]` where `filename` is the file name without extension or prefix. Do not use `[[anchor-name]]` or `[#anchor-name]` -- they do not support variables.

- Incorrect: `[[deploying-the-app]]`
- Correct: `[id="deploying-the-app_{context}"]`

**`RH-Modular-43` -- Anchor filename must match actual filename**
Severity: **error** | Source: Modular Docs Guide

The anchor filename value must be the exact name of the file, without the file extension (.adoc) and without a module prefix.

## Heading hierarchy

**`RH-Modular-22` -- Headings must use sentence-style capitalization**
Severity: **error** | Source: RH SSG, IBM

- Incorrect: `= Configuring The Node Port Service Range`
- Correct: `= Configuring the node port service range`

**`RH-Modular-23` -- Do not skip heading levels**
Severity: **error** | Source: IBM

An H3 must follow an H2, not an H1. In modular docs, `leveloffset` handles the rendered hierarchy.

- Incorrect: `= Module title` followed by `=== Subsection` (skipping `==`).
- Correct: `= Module title` then `== Subsection` then `=== Sub-subsection`.

**`RH-Modular-24` -- Module titles must use the H1 heading level**
Severity: **error** | Source: Modular Docs Guide

- Incorrect: `== My procedure module` as the top-level heading in a standalone module.
- Correct: `= My procedure module`

**`RH-Modular-25` -- Do not end headings with punctuation**
Severity: **error** | Source: IBM

- Incorrect: `= Configuring the service:`
- Correct: `= Configuring the service`

## Short descriptions

**`RH-Modular-26` -- Every module must begin with a short description paragraph**
Severity: **error** | Source: Modular Docs Guide, RH SSG

The introduction to every module must be a single, concise paragraph providing a short overview so users can quickly determine relevance.

- Incorrect: Starting a module body with a bulleted list, admonition, or code block.
- Correct: A one- to three-sentence paragraph summarizing the module content.

**`RH-Modular-44` -- Short description content guidelines**
Severity: **warning** | Source: Red Hat SSG

Short descriptions must be 2-3 sentences scannable in a few seconds. Include user intent (what and why). Include the product name in the title or short description. Use active voice, present tense, plain English. Avoid self-referential language ("This topic covers...") and feature-focused language. Use customer-centric phrasing ("You can... by..." or "To..., configure...").

## Lead-in sentences

**`RH-Modular-27` -- Lists and tables must be introduced by a lead-in sentence**
Severity: **warning** | Source: IBM, RH SSG

Use a complete sentence to introduce a list, table, or procedure. Use a colon at the end unless another sentence intervenes before the first item.

- Incorrect: `Examples of this type of interaction include:`
- Correct: `The following statements are examples of this type of interaction:`

**`RH-Modular-28` -- Do not continue the lead-in sentence into list items**
Severity: **warning** | Source: IBM

Do not use conjunctions at the end of list items. Use "the following" instead of "these" when introducing a list.

- Incorrect: `You can use the program to:` followed by items ending with `and`.
- Correct: `You can use the program to do the following tasks:` followed by independent items.

**`RH-Modular-45` -- Lead-in sentences: omit under Prerequisites/Procedure**
Severity: **suggestion** | Source: Red Hat SSG

Do not use a lead-in sentence in the Prerequisites or Procedure sections of a module unless it is necessary to aid navigation or add clarity.

**`RH-Modular-46` -- Prerequisites: write as conditions, not commands**
Severity: **warning** | Source: Red Hat SSG

Write prerequisites as checks or conditions that must be true before starting. Passive voice is acceptable when the agent is unknown. Avoid imperative formations -- do not phrase prerequisites as commands.

## Admonitions

**`RH-Modular-29` -- Use the correct admonition type for the content**
Severity: **warning** | Source: Modular Docs Guide, IBM

- **NOTE**: Additional guidance that improves configuration, performance, or supportability.
- **IMPORTANT**: Essential advisory information. Users must not disregard it.
- **WARNING**: Potential system damage, data loss, or support issues. Explain the problem and offer a solution.
- **TIP**: Optional shortcut or alternative. Use sparingly.
- **CAUTION**: Potentially hazardous to people.

- Incorrect: Using `WARNING` for an optional performance tip.
- Correct: Using `TIP` for a performance suggestion; `WARNING` only for potential damage or data loss.

**`RH-Modular-30` -- Do not start a module with an admonition**
Severity: **error** | Source: Modular Docs Guide

Place the short description paragraph first. Admonitions come after the introduction.

- Incorrect: Opening a procedure module with `[IMPORTANT]` before any introduction text.
- Correct: Writing the short description paragraph first, then the admonition.

**`RH-Modular-31` -- Keep admonitions concise; do not overuse them**
Severity: **warning** | Source: IBM

Notes lose significance when overused. A note must stand alone (never inline within a paragraph). If a note exceeds one paragraph, promote the content to a subsection.

- Incorrect: Three consecutive `NOTE` blocks in one section.
- Correct: A single consolidated `NOTE`, or a new subsection with a heading.

## Content type attributes

**`RH-Modular-47` -- Complete content type attribute values**
Severity: **warning** | Source: Modular Docs Guide

The `:_mod-docs-content-type:` attribute has exactly five valid values: ASSEMBLY, PROCEDURE, CONCEPT, REFERENCE, SNIPPET. The deprecated `:_content-type:` attribute should be updated to `:_mod-docs-content-type:`.

## Text snippets

**`RH-Modular-48` -- Text snippet definition**
Severity: **warning** | Source: Modular Docs Guide

A text snippet is a reusable section of text stored in an AsciiDoc file. It is NOT a module -- it cannot include structural elements like an anchor ID or H1 heading. Indicate a snippet by using the `snip-` or `snip_` file prefix, or by adding `:_mod-docs-content-type: SNIPPET`.

**`RH-Modular-49` -- Snippet file naming**
Severity: **warning** | Source: Modular Docs Guide

Name snippet files with the `snip-` or `snip_` prefix (e.g., `snip-beta-note.adoc`). Consider storing snippets in a dedicated `snippets/` folder. Use `include::` statements to pull snippets into modules or assemblies.

## Module rules

**`RH-Modular-50` -- Module must not contain another module**
Severity: **error** | Source: Modular Docs Guide

A module must not contain another module. Only assemblies can include modules.

## Foundational principles

**`RH-Modular-51` -- Modular documentation must be user-story driven**
Severity: **warning** | Source: Modular Docs Guide, Section 3.1

Modular documentation is documentation based on modules, which the writer combines into assemblies. Each assembly documents a user story. Modules must make sense and provide value on their own, even when read separately from other modules. Do not split legacy documentation into small, meaningless pieces.

- Incorrect: Splitting a chapter into fragments that have no standalone value (e.g., a module titled "Step 3 continued").
- Correct: Each module is an independent, self-contained chunk of information with a clear purpose (e.g., `con-identity-providers.adoc`).

**`RH-Modular-52` -- Modules must be independently understandable**
Severity: **warning** | Source: Modular Docs Guide, Section 3.2

A module must make sense and provide value on its own, even when read separately from other modules. Do not create collections of modules that have no relationship to one another. Combine modules into assemblies based on user stories, or into deliverables (books, help systems) that present a structured body of knowledge.

- Incorrect: A module `ref-additional-settings.adoc` that begins "As mentioned above..." and cannot be understood without a preceding module.
- Correct: A module `ref-network-configuration-attributes.adoc` that opens with a self-contained introduction and can be read independently.

**`RH-Modular-53` -- Explain only user-visible concepts**
Severity: **suggestion** | Source: Modular Docs Guide, Section 4.1.1

When planning concept modules, look at nouns in related procedure modules and assemblies to find concepts to explain to users. Explain only things that are visible to users. Even if a concept is interesting, it probably does not require explanation if it is not visible to users.

- Incorrect: A concept module explaining internal memory allocation algorithms that users never interact with.
- Correct: A concept module explaining "Identity providers" which users configure and interact with directly.

## User story guidance

**`RH-Modular-54` -- User stories must follow the standard template format**
Severity: **warning** | Source: Modular Docs Guide, Appendix A

User stories must follow the format: "As a <type_of_user>, I want <some_goal> so that <some_reason>." User stories must be defined based on customer needs and produced by customer-facing associates (such as product management or field teams), not by writers. Writers can only help polish user stories.

- Incorrect: `"The product supports LDAP authentication."` (feature-focused, not user-story format)
- Correct: `"As a system administrator, I want to use my existing LDAP configuration so that clients can be authenticated."`

**`RH-Modular-55` -- User stories drive assembly creation**
Severity: **warning** | Source: Modular Docs Guide, Appendix C

Each assembly represents a user story. Use the customer product lifecycle phases (planning, installing, configuring, managing, monitoring, upgrading, troubleshooting) to identify top-level user stories. Break top-level user stories into supporting user stories, then determine the concepts, procedures, and reference data needed for each story.

- Incorrect: Creating assemblies organized by product features (e.g., `assembly-feature-x.adoc`) without considering user goals.
- Correct: Creating assemblies organized by user goals (e.g., `assembly-configuring-product-for-production.adoc`) with supporting concept, procedure, and reference modules.

## Modular documentation terms and definitions

**`RH-Modular-56` -- Use correct modular documentation terminology**
Severity: **warning** | Source: Modular Docs Guide, Appendix A

Use the following formal definitions consistently. An **assembly** is a collection of several modules combined into a larger piece of text, preceded by an introduction; it is the docs realization of a user story. A **module** is an independent, self-contained chunk of information with a well-organized structure; modules do not depend on other modules, making them reusable across multiple assemblies. A **concept module** explains a concept (not action-based). A **procedure module** describes steps to perform an action. A **reference module** presents detailed reference material (e.g., command syntax). A **user story** is a short description of something a user does to achieve a goal. Do not use the terms "topic" or "topic-based documentation" as they are ambiguous.

- Incorrect: `"Add this topic to the topic-based docs."`
- Correct: `"Add this concept module to the assembly."`

## Context variable best practices

**`RH-Modular-57` -- Context variable naming must use hyphens and match assembly name**
Severity: **error** | Source: Modular Docs Guide, Section 4.2.4

The `:context:` variable definition must use hyphens to separate its terms. When a module is included once across multiple assemblies, use an assembly-level variable such as `:context: assembly-name`. When a module is included multiple times in a single assembly, define a variable specific to a section or chapter, such as `:context: section-name`.

- Incorrect: `:context: businessRules` or `:context: business_rules`
- Correct: `:context: business-rules`

**`RH-Modular-58` -- Define context variable immediately before the reused module include**
Severity: **warning** | Source: Modular Docs Guide, Section 4.2.4

Define the `:context:` variable immediately above any included modules that are being reused. Non-reused modules do not require a `:context:` definition before them.

- Incorrect:
  ```
  :context: my-assembly
  include::some-module-not-being-reused.adoc[]
  include::module-A-being-reused.adoc[]
  ```
- Correct:
  ```
  include::some-module-not-being-reused.adoc[]

  :context: my-assembly
  include::module-A-being-reused.adoc[]
  ```

## Anchor ID patterns

**`RH-Modular-59` -- Anchor ID must not include module prefix**
Severity: **error** | Source: Modular Docs Guide, Section 4.1.5

The anchor `filename` value must be the exact name of the file without the file extension (`.adoc`) and without the module prefix (`con-`, `proc-`, `ref-`, `assembly-`). Module prefixes were removed from anchors as of May 2023.

- Incorrect: `[id="con-guided-decision-tables_{context}"]`
- Correct: `[id="guided-decision-tables_{context}"]`

**`RH-Modular-60` -- Use only the `[id=""]` anchor format for variable support**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.5

The `[id="filename_{context}"]` format is the most stable and versatile anchor format and supports variables that enable topics to be reused and cross-referenced correctly. Other anchor formats (`[[anchor-name]]` and `[#anchor-name]`) either do not support variables for content reuse or do not support certain character types such as periods, causing errors at build time.

- Incorrect: `[[deploying-the-app]]` or `[#deploying-the-app]`
- Correct: `[id="deploying-the-app_{context}"]`

## Additional resources section

**`RH-Modular-61` -- Additional resources must link to closely related material**
Severity: **warning** | Source: Modular Docs Guide, Sections 4.1.1, 4.1.2, 4.2.2

The optional Additional resources section lists links to other material closely related to the contents of the module, such as other documentation resources, instructional videos, or labs. Focus on relevant resources that might interest the user. Do not list resources for completeness. If a resource applies to all modules in a user story, consider listing it in the Additional resources section of the assembly file instead of in each individual module.

- Incorrect:
  ```
  [role="_additional-resources"]
  == Additional resources
  * xref:unrelated-feature-overview_{context}[]
  * xref:another-unrelated-topic_{context}[]
  ```
- Correct:
  ```
  [role="_additional-resources"]
  == Additional resources
  * xref:configuring-identity-providers_{context}[]
  * link:https://access.redhat.com/articles/12345[Knowledgebase: Identity provider troubleshooting]
  ```

**`RH-Modular-62` -- Assembly and module additional resources must not create duplicate IDs**
Severity: **warning** | Source: Modular Docs Guide, Section 4.2.2

If you use Next steps or Additional resources in an assembly file, check whether the last module in the assembly also has a Next steps or Additional resources section. Both sections generate the same HTML anchor ID, which can cause duplicate-ID build errors. Use the `[role="_additional-resources"]` attribute to differentiate them.

- Incorrect: An assembly with Additional resources at the end, where the last included module also has an Additional resources section, both without `[role="_additional-resources"]`.
- Correct: Both the assembly and module Additional resources sections include `[role="_additional-resources"]` above the heading.

## Prerequisites formatting

**`RH-Modular-63` -- Prerequisites must be a bulleted list of conditions**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.2

Prerequisites are an optional bulleted list of conditions that must be satisfied before the user starts the procedure. Use the plural heading "Prerequisites" even for a single prerequisite. If a prerequisite applies to all procedures in a user story, list it in the assembly-level prerequisites instead.

- Incorrect:
  ```
  .Prerequisites
  1. Install the OpenShift CLI.
  2. Log in to the cluster.
  ```
- Correct:
  ```
  .Prerequisites
  * You have installed the OpenShift CLI (`oc`).
  * You are logged in to the cluster as a user with `cluster-admin` privileges.
  ```

**`RH-Modular-64` -- Assembly prerequisites must use second-level heading syntax**
Severity: **warning** | Source: Modular Docs Guide, Section 4.2.2

Assembly-level prerequisites apply to all modules in the assembly and must use second-level heading syntax (`== Prerequisites`) so they appear in the table of contents, consistent with other assembly-level sections such as Additional resources and Next steps. Module-level prerequisites use the dot-title format (`.Prerequisites`).

- Incorrect: `.Prerequisites` inside an assembly file (dot-title does not appear in TOC).
- Correct: `== Prerequisites` inside an assembly file.

## Verification steps

**`RH-Modular-65` -- Verification section is optional and shows how to confirm success**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.2

The optional Verification (or Results, or Result) section provides the user with one or more steps to verify that the procedure produced the intended outcome. This can include an example of expected command output, a pop-up window the user receives, or actions for the user to complete (such as entering a command) to determine success or failure of the procedure.

- Incorrect:
  ```
  .Verification
  The installation is complete.
  ```
- Correct:
  ```
  .Verification
  * Run the following command to verify the installation:
  +
  ----
  $ oc get pods -n openshift-operators
  ----
  +
  The output shows the operator pod in `Running` state.
  ```

## Related information linking

**`RH-Modular-66` -- Cross-references to reused modules must specify the target context**
Severity: **warning** | Source: Modular Docs Guide, Section 4.2.4

For all cross-references to reused modules, specify which context (assembly or section) you want to link to. Use the format `xref:anchor-name_context-variable-name[]`. This ensures the cross-reference resolves to the correct instance of the module.

- Incorrect: `For details, see xref:creating-assets[].` (ambiguous -- module is reused in multiple assemblies)
- Correct: `For details, see xref:creating-assets_asset-definitions[].`

**`RH-Modular-67` -- Modules must not tightly depend on other modules**
Severity: **warning** | Source: Modular Docs Guide, Section 3.2

Modules must not depend on other modules for context. Because modules are independent and reusable, they can appear in any assembly. Avoid "As mentioned in the previous section..." or similar phrases that assume a specific reading order.

- Incorrect: `"As described in the previous module, the configuration file is located at..."`
- Correct: `"The configuration file is located at /etc/product/config.yaml."` (self-contained statement)

## Content reuse patterns

**`RH-Modular-68` -- Use include directives with leveloffset for module inclusion**
Severity: **warning** | Source: Modular Docs Guide, Section 4.2.2

To include modules in an assembly, use the AsciiDoc `include::` directive. Use any combination of concept, procedure, and reference modules. Use the `leveloffset` attribute to set the hierarchy of the module relative to the assembly. All module titles must use the H1 heading designation (`= My heading`); the `leveloffset` attribute adjusts the rendered heading level.

- Incorrect:
  ```
  include::modules/proc-deploying-app.adoc[]
  include::modules/ref-config-options.adoc[]
  ```
- Correct:
  ```
  include::modules/proc-deploying-app.adoc[leveloffset=+1]
  include::modules/ref-config-options.adoc[leveloffset=+1]
  ```

**`RH-Modular-69` -- Modules can include text snippets but not other modules**
Severity: **error** | Source: Modular Docs Guide, Section 4.1

A module should not contain another module. However, a module can contain a text snippet. Snippets are reusable sections of text that do not include structural elements like anchor IDs or H1 headings. Use `include::` statements to pull snippets into modules or assemblies.

- Incorrect:
  ```
  // Inside a concept module
  include::modules/proc-configuring-auth.adoc[leveloffset=+1]
  ```
- Correct:
  ```
  // Inside a concept module
  include::snippets/snip-beta-note.adoc[]
  ```

## Assembly composition rules

**`RH-Modular-70` -- Assembly must contain an introduction and module includes**
Severity: **warning** | Source: Modular Docs Guide, Section 4.2.2

The required parts of an assembly are the introduction and modules. Optionally, an assembly can also include prerequisites and additional resources. The assembly introduction explains what the user accomplishes by working through the assembled modules. Consider rewording the user story to write the assembly introduction.

- Incorrect:
  ```
  [id="encrypting-block-devices_{context}"]
  = Encrypting block devices using LUKS

  include::modules/con-luks-overview.adoc[leveloffset=+1]
  ```
- Correct:
  ```
  [id="encrypting-block-devices_{context}"]
  = Encrypting block devices using LUKS

  You can encrypt block devices using the Linux Unified Key Setup (LUKS) format.
  This enables you to protect data on removable media and laptop hard drives.

  include::modules/con-luks-overview.adoc[leveloffset=+1]
  ```

**`RH-Modular-71` -- Assembly represents one user story**
Severity: **warning** | Source: Modular Docs Guide, Appendix C

Each assembly represents a user story. Create an assembly file for each user story identified. An assembly could represent an article, a chapter in a book, or an entire book. Do not worry about how the assembly will ultimately be used -- focus on representing a single user goal.

- Incorrect: An assembly `assembly-all-admin-tasks.adoc` that combines unrelated user stories (installation, configuration, monitoring) into a single file.
- Correct: Separate assemblies: `assembly-installing-product.adoc`, `assembly-configuring-product.adoc`, `assembly-monitoring-product.adoc`.

## Snippet modules

**`RH-Modular-72` -- Snippets must not include structural module elements**
Severity: **error** | Source: Modular Docs Guide, Section 4.1.4

A text snippet is NOT a module. It cannot include structural elements of a module such as an anchor ID or an H1 heading. Snippets are reusable sections of text (paragraphs, steps, tables, lists, notes) stored in AsciiDoc files. Examples include a technology preview disclaimer or a common set of prerequisite steps.

- Incorrect: A snippet file containing `[id="beta-note_{context}"]` and `= Beta note`.
- Correct: A snippet file containing only the reusable text content, such as a NOTE admonition block, with no anchor or H1 heading.

**`RH-Modular-73` -- Snippet file identification methods**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.4

Identify a file as a snippet in one of two ways: prefix the file name with `snip-` or `snip_`, or add the `:_mod-docs-content-type: SNIPPET` variable to the file. Consider storing snippet files in a separate `snippets/` folder. Use `include::` statements to pull snippets into modules or assemblies.

- Incorrect: A reusable text block stored as `con-beta-note.adoc` with no content type attribute (misidentified as a concept module).
- Correct: A reusable text block stored as `snip-beta-note.adoc` or with `:_mod-docs-content-type: SNIPPET` in the file.

## Troubleshooting modules

**`RH-Modular-74` -- Procedure troubleshooting section must be kept short**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.2

The optional Troubleshooting section (also "Troubleshooting steps" or "Troubleshooting step") in a procedure module is not used often and must be kept short. List any actions that can help with troubleshooting the procedure. If extensive troubleshooting is needed, consider placing the information in a separate troubleshooting procedure or as part of a reference module that contains other troubleshooting sections.

- Incorrect: A 20-step troubleshooting section embedded inside a procedure module.
- Correct: A brief troubleshooting note in the procedure module with a link to a dedicated `proc-troubleshooting-authentication.adoc` module for detailed steps.

## Reference module tables

**`RH-Modular-75` -- Reference modules should use structured scannable formats**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.3

A reference module has a very strict structure, often in the form of a list or a table. To make reference data easier to scan, organize it in a logical order (such as alphabetically) or as a table. If you have a large volume of the same type of information, use a consistent structure into which the information details can fit, then document each logical unit as one reference module (similar to man pages).

- Incorrect:
  ```
  The `--output` flag specifies the format. You can use JSON or YAML.
  The `--namespace` flag limits the scope. The `--all-namespaces` flag
  shows resources from all namespaces.
  ```
- Correct:
  ```
  .Command-line flags
  [cols="1,1,2",options="header"]
  |===
  | Flag | Type | Description
  | `--output` | string | Specifies the output format (`json` or `yaml`).
  | `--namespace` | string | Limits the scope to the specified namespace.
  | `--all-namespaces` | boolean | Shows resources from all namespaces.
  |===
  ```

## File organization

**`RH-Modular-76` -- Repository must follow a modular directory structure**
Severity: **warning** | Source: Modular Docs Guide, Section 3.3

Use a directory structure that supports modular documentation. Store modules in a `modules/` directory, assemblies in an `assemblies/` directory (or at the top level), images in an `images/` directory, and snippets in a `snippets/` directory. Maintain a `master.adoc` file for each publication. See the `mod-doc-repo-example` branch for the recommended repository layout.

- Incorrect: All `.adoc` files (modules, assemblies, snippets) stored in a single flat directory with no organizational structure.
- Correct:
  ```
  my-product-docs/
    master.adoc
    assemblies/
      assembly-configuring-auth.adoc
    modules/
      con-identity-providers.adoc
      proc-configuring-ldap.adoc
      ref-ldap-attributes.adoc
    snippets/
      snip-tech-preview-note.adoc
    images/
      auth-flow-diagram.png
  ```

**`RH-Modular-77` -- File names must accurately reflect the module title**
Severity: **error** | Source: Modular Docs Guide, Section 4.1.5

Create assembly and module file names that accurately and closely reflect the title of the assembly or module. Use the format `prefix-filename.adoc` or `prefix_filename.adoc`. Use either hyphens or underscores consistently throughout the project; do not mix separators.

- Incorrect: `proc-auth.adoc` for a module titled "Configuring LDAP authentication for the identity provider".
- Correct: `proc-configuring-ldap-authentication.adoc` for the same module.

## Conversion workflow

**`RH-Modular-78` -- Converting existing content: use the customer product lifecycle**
Severity: **suggestion** | Source: Modular Docs Guide, Appendix C

To convert a monolithic, feature-based manual to modular documentation, use the customer product lifecycle to define user stories for your product, then create assemblies and modules necessary to fit each user story. The lifecycle phases include: planning, installing, configuring and verifying, developing and testing, managing, monitoring and tuning, upgrading and migrating, and troubleshooting.

- Incorrect: Converting a feature-based manual chapter-by-chapter, preserving the original structure as-is.
- Correct: Identifying user stories from the customer product lifecycle, creating an assembly for each user story, then rewriting existing content into concept, procedure, and reference modules that fit the modular templates.

**`RH-Modular-79` -- Audit remaining content after conversion**
Severity: **suggestion** | Source: Modular Docs Guide, Appendix C, Section C.5

After converting existing content to modular documentation, audit the remaining content in the feature-based manual. For each piece of content not added to an assembly or module, determine whether it is necessary. If it does not fit into a user story, it may not be needed and can be discarded. If it is related to a user story not yet considered, create new assemblies and modules to accommodate it.

- Incorrect: Leaving unconverted content in the repository without evaluating whether it is still needed.
- Correct: Reviewing each remaining piece of content, discarding what is no longer relevant, and creating new assemblies for content that supports unidentified user stories.

## Concept module anti-patterns (enrichment)

**`RH-Modular-80` -- Concept modules must not be action-based**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.1

Avoid including instructions to perform an action in concept modules. Action items belong in procedure modules. However, a concept module can include suggested actions when those actions are simple, are highly dependent on the context of the module, and have no place in any procedure module. In such cases, the heading of the concept must remain a noun phrase and not a gerund.

- Incorrect: A concept module titled "Cluster logging" that contains `1. Run the following command to install the logging operator...`.
- Correct: A concept module titled "Cluster logging" that explains the logging architecture and links to `proc-installing-cluster-logging.adoc` for the installation steps.

## Procedure step formatting (enrichment)

**`RH-Modular-81` -- Numbered lists in procedures are for sequential user actions only**
Severity: **warning** | Source: Modular Docs Guide, Section 4.1.2

Not all numbered lists in documentation are procedures. You can also use numbered lists in any module type for non-procedural sequences, such as a process flow of system actions. In procedure modules, each numbered step must describe one user action written in the imperative form (e.g., "Do this action"). Do not present a step result as a separate numbered step.

- Incorrect:
  ```
  .Procedure
  . Click **File**.
  . The File menu opens.
  . Click **Print**.
  ```
- Correct:
  ```
  .Procedure
  . Click **File > Print**.
  +
  The Print dialog opens.
  ```

## Assembly include syntax (enrichment)

**`RH-Modular-82` -- Use appropriate leveloffset values for nesting depth**
Severity: **warning** | Source: Modular Docs Guide, Section 4.2.2

Use `leveloffset=+1` for modules directly included in an assembly. Use `leveloffset=+2` or `leveloffset=+3` for deeper nesting when modules are included within already-offset sections. All module and assembly titles must use the H1 heading designation (`= My heading`); the `leveloffset` attribute adjusts the rendered heading level at build time.

- Incorrect:
  ```
  // Module file uses == heading because it will be nested
  == My nested module heading
  ```
- Correct:
  ```
  // Module file always uses = heading
  = My nested module heading

  // Assembly uses leveloffset to control rendered depth
  include::modules/my-nested-module.adoc[leveloffset=+2]
  ```

## File naming length and separators (enrichment)

**`RH-Modular-83` -- File names must use consistent separators and avoid special characters**
Severity: **error** | Source: Modular Docs Guide, Section 4.1.5

File names must use either hyphens (`-`) or underscores (`_`) consistently as word separators within a project. Do not include special characters in file names. Ensure all team members use the same file naming conventions. Both `prefix-filename.adoc` and `prefix_filename.adoc` formats are acceptable, but must not be mixed within a project.

- Incorrect: `proc-configuring_ldap-auth.adoc` (mixes hyphens and underscores within the filename portion)
- Correct: `proc-configuring-ldap-auth.adoc` or `proc_configuring_ldap_auth.adoc`

## Quick start assemblies

**`RH-Modular-84` -- Quick start assemblies focus on a single user goal**
Severity: **suggestion** | Source: Modular Docs Guide, Section 4.2.1, Appendix C

A quick start assembly should focus on a single user goal and include the minimum set of modules needed to accomplish that goal. The assembly represents one user story at the most actionable level -- combine only the concept, procedure, and reference modules directly needed for the user to complete the task. Avoid including supplementary or tangential modules.

- Incorrect: A quick start assembly that includes 15 modules covering installation, configuration, administration, monitoring, and troubleshooting.
- Correct: A quick start assembly `assembly-getting-started-with-product.adoc` that includes a brief concept module, the core installation procedure, and a verification procedure.

## Abstract and description metadata

**`RH-Modular-85` -- Module introduction serves as the abstract or description**
Severity: **warning** | Source: Modular Docs Guide, Sections 4.1.1, 4.1.2, 4.1.3

The introduction to every module (concept, procedure, or reference) is a single, concise paragraph that serves as the module's abstract or description. This short description makes the module more usable because users can quickly determine whether the module is useful without reading the entire content. For concept modules, it answers "What is the concept?" and "Why should the user care?" For procedure modules, it explains what the module will help the user do and why it will be beneficial. For reference modules, it provides a short overview of the reference data.

- Incorrect: A module with no introduction paragraph, starting directly with a table, list, or `.Prerequisites` heading.
- Correct: A module that begins with a one- to three-sentence paragraph summarizing its content, purpose, and relevance to the user.


---

### IBM-Structure-01
- **Source:** IBM Style p170 (GAP 6)
- **Topic:** Document title terminology -- "guide" vs "reference" vs "best practice"
- **Rule:** Use "guide" in document titles when the content describes tasks. Use "reference" when information is organized for easy retrieval rather than sequential reading. Use "best practice" with caution because it implies other content types are less valuable and obligates the team to keep the information correct and supported.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-02
- **Source:** IBM Style p170 (GAP 8)
- **Topic:** Table of contents depth and formatting
- **Rule:** Use the title "Contents" for the table of contents. Select a number of heading levels so that you do not have more than one contents page per 50 pages of text. Use leader dots in the table of contents. In large documents, partial tables of contents per part or chapter can improve navigation.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-03
- **Source:** IBM Style p172 (GAP 12)
- **Topic:** Summary of changes placement and ordering
- **Rule:** Place the summary of changes after the preface or introduction. Present summaries in reverse chronological order (most recent first). Do not include revision bars. Do not place a description of product changes in the preface or introduction.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-04
- **Source:** IBM Style p172 (GAP 13)
- **Topic:** Definition of symbols
- **Rule:** List symbols used in diagrams in the front matter or introductory section. If symbols appear in only one chapter or section, define them in the introductory text of that chapter or section. Otherwise, include definitions in a "Conventions and terminology" section in the introduction.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-05
- **Source:** IBM Style p172 (GAP 14)
- **Topic:** Divisions -- naming and volume structure
- **Rule:** Do not use the word "section" in the titles of parts or chapters. If a publication is divided into separate volumes, treat each volume as a separate document with all required structural elements (title, introduction, table of contents).
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-06
- **Source:** IBM Style p172 (GAP 15)
- **Topic:** Part titles -- format and usage criteria
- **Rule:** A part title consists of the word "Part," an Arabic numeral, a period, and descriptive wording with sentence-style capitalization. Do not divide a document into parts if the main text is one part and appendixes or back matter are the only other parts.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-07
- **Source:** IBM Style p172-173 (GAP 16)
- **Topic:** Chapter titles -- format and numbering
- **Rule:** A chapter title consists of the word "Chapter," an Arabic numeral, a period, and descriptive wording with sentence-style capitalization. Chapter numbers simplify cross-references. Use consecutive numbering across parts. In education material, the first word of a chapter title can be "Unit," "Module," or "Exercise."
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-08
- **Source:** IBM Style p173-174 (GAP 18)
- **Topic:** Appendix placement, titles, and content
- **Rule:** Appendixes contain material that supports but is not required for the main content. Place appendixes after the last chapter. Title format: "Appendix" (if single) or "Appendix A," "Appendix B" (if multiple), followed by a period and descriptive wording with sentence-style capitalization. In education material, appendixes include content not directly covered in class but available for reference.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-09
- **Source:** IBM Style p174 (GAP 21)
- **Topic:** Glossary requirement
- **Rule:** Producing a glossary is recommended for all products. Including the glossary within the main document is optional, but the glossary itself should be maintained and available. When included, use the title "Glossary" or "Glossary of terms and abbreviations."
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-10
- **Source:** IBM Style p174 (GAP 22)
- **Topic:** Bibliography guidelines
- **Rule:** A bibliography is recommended but not required. Include related publications and publications cited in the text. List prerequisite publications in the preface or introductory chapter. Do not use a short bibliography at the end of each chapter unless the information is modular. Provide annotations that explain the relationship of the cited publication without value judgments ("useful," "good," "indispensable"). Use a consistent annotation format.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-11
- **Source:** IBM Style p174-175 (GAP 23)
- **Topic:** Index as a structural element
- **Rule:** An index is an alphabetical list that helps readers locate information. Include an index when the document is long enough that readers would benefit from a lookup mechanism. Indexes complement the table of contents by organizing content by topic rather than by document order.
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-12
- **Source:** IBM Style p183-184 (GAP 40)
- **Topic:** Functional overview headings -- use "Introduction" or "Overview"
- **Rule:** If the subject is a functional overview or conceptual explanation, end the heading with "Introduction" or "Overview" rather than contriving a pseudo-task-oriented heading. Do not use gerund phrases that imply a procedure when the content is actually conceptual.
- **Incorrect:** "Learning about the installation process" or "Understanding text analytics"
- **Correct:** "Installation overview" or "Text analytics introduction"
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-13
- **Source:** IBM Style p171 (Preface structure guidance)
- **Topic:** Preface content structure
- **Rule:** Start the preface with a brief description of the book or documentation set (not the product). Orient the reader to the purpose and contents. Include subtopics for: (1) **Intended audience** -- describe the audience in terms of roles, not experience levels; (2) **Conventions and terminology** -- explain any special style conventions, notation, or terminology used; (3) **Prerequisite and related information** -- list prerequisite knowledge and related documents. Also explain what the documentation does not contain if readers might expect it, and direct them to where that information can be found.
- **Incorrect:** A preface that only describes the product features without orienting the reader to the documentation structure
- **Correct:** A preface that describes the documentation purpose, intended audience roles, notation conventions, and links to prerequisite and related information
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-14
- **Source:** IBM Style p70 (LLM consumability)
- **Topic:** Avoid duplicating information across topics for LLM consumability
- **Rule:** Avoid duplicating information in more than one topic in your documentation set. Cover each subject comprehensively in a dedicated topic and link to the information where necessary. When you include fragments of information in multiple places, search might find and feed the incomplete information to the LLM, which can result in incomplete and misleading answers.
- **Incorrect:** Repeating the same configuration steps in three different topics, each with slightly different wording
- **Correct:** Documenting configuration steps once in a dedicated topic and linking to it from other topics that reference the procedure
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-15
- **Source:** IBM Style p70 (LLM consumability)
- **Topic:** Avoid tiny topics for search indexing and RAG/LLM consumability
- **Rule:** Avoid tiny topics (approximately 5 or fewer sentences). Tiny topics are not indexed and cannot be returned as search results. RAG implementations can only find information that is returned in search results. For tiny topics with important information, add more content or combine the information with another topic.
- **Incorrect:** A standalone topic containing only two sentences that describe a single configuration parameter
- **Correct:** Combining that parameter description with related parameters in a comprehensive reference topic
- **Belongs in:** `structure-and-modular.md`

### IBM-Structure-16
- **Source:** IBM Style p168 (book elements)
- **Topic:** Standard sequence of book elements
- **Rule:** Follow the standard sequence: front cover, title page, back of title page, table of contents, list of figures, list of tables, preface, summary of changes, body content, appendixes, notices, glossary, bibliography, index, back cover.
- **Incorrect:** Placing the glossary before the appendixes, or the summary of changes before the table of contents
- **Correct:** Following the standard element order with TOC before preface, preface before body, and appendixes before notices

### IBM-Structure-17
- **Source:** IBM Style p170 (table of contents)
- **Topic:** Table of contents formatting
- **Rule:** Use the title "Contents" for the table of contents. Select heading levels so that there is not more than one contents page per 50 pages of text. Use leader dots between the heading text and the page number.
- **Incorrect:** Titling the TOC "Table of Contents" with four levels of headings for a 30-page document, producing two TOC pages
- **Correct:** Titling the TOC "Contents" with two heading levels, keeping the TOC to one page for a 50-page document

### IBM-Structure-18
- **Source:** IBM Style p171 (preface)
- **Topic:** Preface content requirements
- **Rule:** Title the preface "About this publication" or "About this information." Include required subtopics: Intended audience, Conventions and terminology, and Prerequisite and related information.
- **Incorrect:** A preface titled "Introduction" with no audience, conventions, or prerequisite information
- **Correct:** A preface titled "About this publication" containing sections for intended audience, conventions, and prerequisites

### IBM-Structure-19
- **Source:** IBM Style p172 (summary of changes)
- **Topic:** Summary of changes format
- **Rule:** Place summaries of changes in reverse chronological order, starting with the most recent. Do not include revision bars. Place the summary after the preface.
- **Incorrect:** Listing changes in chronological order with revision bars, placed before the preface
- **Correct:** Listing changes in reverse chronological order without revision bars, placed after the preface

### IBM-Structure-20
- **Source:** IBM Style p172-173 (chapter numbering)
- **Topic:** Consecutive chapter numbering
- **Rule:** Number chapters consecutively throughout the book. Do not restart numbering at Chapter 1 in each part.
- **Incorrect:** Part I: Chapter 1, Chapter 2; Part II: Chapter 1, Chapter 2
- **Correct:** Part I: Chapter 1, Chapter 2; Part II: Chapter 3, Chapter 4

### IBM-Structure-21
- **Source:** IBM Style p173-174 (appendixes)
- **Topic:** Appendix naming convention
- **Rule:** A single appendix uses "Appendix." followed by a descriptive title. Multiple appendixes use "Appendix" followed by a capital letter, a period, and a descriptive title.
- **Incorrect:** Appendix 1. Performance considerations; Appendix: Performance
- **Correct:** Appendix. Performance considerations (single); Appendix A. Performance considerations (multiple)

---
