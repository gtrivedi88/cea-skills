# Accessibility

Rules for accessible documentation from the Red Hat accessibility guide, RH supplementary style guide, and IBM Style.

## Images and alternative text

- **RH-Access-01** | error | Source: RH -- All images must have meaningful alt text serving the equivalent purpose of the image.
  - Incorrect: `image::deploy-workflow.png[]`
  - Correct: `image::deploy-workflow.png[Deployment workflow showing build, test, and release stages]`
- **RH-Access-02** | error | Source: RH -- Icon alt text must describe function, not appearance.
  - Incorrect: `alt="Plus Sign"`
  - Correct: `alt="Add"`
- **RH-Access-03** | warning | Source: RH -- Complex images (charts, workflows, graphs) must have descriptive text nearby.
  - Incorrect: `image::performance-chart.png[Chart]` with no surrounding description
  - Correct: `image::performance-chart.png[Chart]` followed by a paragraph summarizing the data
- **RH-Access-04** | error | Source: RH+IBM -- Do not use images of text (e.g., a screenshot of a table). Use actual text.
  - Incorrect: A screenshot image of an informational table
  - Correct: A real markup table with the same data
- **RH-Access-05** | warning | Source: RH -- Do not prefix alt text with "image of", "graphic of", or "screenshot of".
  - Incorrect: `alt="Image of the login page"`
  - Correct: `alt="Login page with username and password fields"`
- **RH-Access-06** | suggestion | Source: RH -- Alt text should be succinct and not redundant with surrounding text.
  - Incorrect: `alt="This image shows the architecture diagram that depicts all the components"`
  - Correct: `alt="Component architecture diagram"`
- **RH-Access-21** | suggestion | Source: IBM Style -- If a graphic is purely decorative and conveys no information, the alt value must be null/empty (alt=""). Do not write alt text for decorative images.
  - Incorrect: `image::decorative-border.png[A blue decorative border]`
  - Correct: `image::decorative-border.png[""]`
- **RH-Access-22** | warning | Source: IBM Style -- Syntax diagrams (railroad diagrams) are inaccessible to screen readers. Always provide a text-based alternative (BNF notation or dotted-decimal format) alongside any visual syntax diagram.
- **RH-Access-23** | suggestion | Source: IBM Style -- Images with directional references (left/right arrows) mirror in right-to-left languages. Use "start/end/next/previous" labels instead of "right/left" in image callouts. Avoid national flags and be careful with culturally sensitive colors/symbols/hand gestures.

## Links and hypertext

- **RH-Access-07** | error | Source: RH -- Link text must be descriptive. Do not use "click here", "here", "more", or "read more".
  - Incorrect: `For details, click link:https://example.com[here].`
  - Correct: `For details, see the link:https://example.com[product installation guide].`
- **RH-Access-08** | error | Source: RH -- Links must contain text. Empty links force screen readers to read raw URLs.
  - Incorrect: `link:https://example.com[]`
  - Correct: `link:https://example.com[Example product documentation]`
- **RH-Access-09** | warning | Source: RH+IBM -- Link text must make sense out of context (screen readers navigate link-to-link).
  - Incorrect: `See link:https://example.com[this page].`
  - Correct: `See the link:https://example.com[OpenShift Container Platform installation instructions].`
- **RH-Access-10** | error | Source: RH -- Links must point to correct and valid destinations.
  - Incorrect: `link:https://docs.example.com/old-removed-page[Guide]`
  - Correct: `link:https://docs.example.com/current/install[Guide]`

## Tables

- **RH-Access-11** | error | Source: RH -- Tables must have a simple structure. No merged cells, spanned rows/columns, or multi-level headers.
  - Incorrect: A table with cells spanning multiple columns and nested sub-headers
  - Correct: Two separate simple tables, each with a single header row
- **RH-Access-12** | error | Source: RH -- Do not nest data tables inside other data tables.
  - Incorrect: A data table embedded within a cell of another data table
  - Correct: Two independent tables presented sequentially
- **RH-Access-13** | warning | Source: RH -- Tables must have a header row (`th` tags) and use `td` for data cells. Reading order: left to right, top to bottom.
  - Incorrect: A table with no header row, starting directly with data
  - Correct: `[cols="1,1", options="header"]` with column headings in the first row
- **RH-Access-14** | warning | Source: RH -- Avoid empty or blank table cells.
  - Incorrect: `| Feature A | | Supported`
  - Correct: `| Feature A | Not applicable | Supported`
- **RH-Access-15** | suggestion | Source: RH -- Label tables with a caption or title.
  - Incorrect: A table with no title
  - Correct: `.Supported platforms and architectures` on the line before the table
- **RH-Access-24** | warning | Source: IBM Style -- If a table contains spanned (merged) cells, include a table summary attribute for screen reader accessibility. If the format cannot define column/row headers, do not use a data table.
- **RH-Access-25** | error | Source: IBM Style -- Do not use tables for layout purposes (arranging text with tabs/slashes/spaces). Use tables only for actual tabular data with meaningful column and row headers.

## Colors and visual information

- **RH-Access-16** | warning | Source: RH+IBM -- No spatial references ("to the right", "above", "the larger area", "the square blue button"). Screen readers follow linear order.
  - Incorrect: `Click the button on the left side of the screen.`
  - Correct: `Click *Save*.`
- **RH-Access-17** | error | Source: RH+IBM -- Do not rely solely on color to convey information. Always provide a text alternative.
  - Incorrect: `Required fields are marked in red.`
  - Correct: `Required fields are marked with an asterisk (*).`
- **RH-Access-18** | warning | Source: RH -- Ensure sufficient contrast between foreground and background in images and diagrams.
  - Incorrect: Light gray text on a white background in a diagram
  - Correct: Dark text on a light background meeting WCAG contrast requirements

## Well-formed HTML and document structure

- **RH-Access-19** | error | Source: RH+IBM -- Headings must be correctly nested (H1 > H2 > H3) without skipping levels.
  - Incorrect: `= Title` followed by `=== Third-level heading` (skipping H2)
  - Correct: `= Title` followed by `== Second-level heading` then `=== Third-level heading`
- **RH-Access-20** | warning | Source: RH -- Use correct markup tags for intended HTML. Do not use bold as a substitute for headings.
  - Incorrect: `**This looks like a heading**` used in place of a real heading
  - Correct: `== This is a real heading`

## Heading accuracy

- **RH-Access-26** | warning | Source: RH Accessibility Guide -- Headings must accurately describe the content that follows. Headings convey the structural outline of sections and are used by screen reader users to navigate and find information quickly. A misleading heading causes users to skip relevant content or waste time on irrelevant sections.
  - Incorrect: `== Configuring the database` followed by content that only describes database concepts and never explains configuration steps
  - Correct: `== Database concepts` followed by conceptual content, or `== Configuring the database` followed by actual configuration steps

## Clear and simple language

- **RH-Access-27** | warning | Source: RH Accessibility Guide -- Use clear and simple language to make content accessible to more users. Write short sentences, use common words, and structure information with clear, concise paragraphs, headings, and bullet lists. This benefits users with cognitive disabilities, non-native speakers, and screen reader users.
  - Incorrect: `Utilize the aforementioned methodology to facilitate the instantiation of the provisioning process by leveraging the orchestration engine's reconciliation capabilities.`
  - Correct: `Use the following steps to start the provisioning process with the orchestration engine.`

## AsciiDoc accessibility attributes

- **RH-Access-28** | error | Source: RH Accessibility Guide -- Use correct AsciiDoc accessibility attributes for structural elements. For tables, include `options="header"` to generate proper `<th>` tags so screen readers can associate data cells with column headers. Do not rely on visual bold styling to simulate headers.
  - Incorrect: `[cols="1,1"]\n|===\n|*Name* |*Version*\n|Product A |4.12\n|===`
  - Correct: `[cols="1,1", options="header"]\n|===\n|Name |Version\n|Product A |4.12\n|===`

## Alt text as functional equivalent

- **RH-Access-29** | error | Source: RH Accessibility Guide -- Alt text must describe what the image communicates (its purpose and function), not merely what it looks like visually. The alt text should give blind users a functional equivalent or substitute for the image. Include any text that appears in the image.
  - Incorrect: `image::workflow.png[A box with arrows pointing to other boxes]`
  - Correct: `image::workflow.png[CI/CD workflow: code commit triggers build, then automated tests, then deployment to staging]`

## Complex tables

- **RH-Access-30** | warning | Source: RH Accessibility Guide -- Break complex tables with merged cells or multiple header levels into a series of simpler tables. Complex table structures are inaccessible because screen readers cannot correctly associate data cells with their headers when cells are merged or nested. Simpler tables are also more usable for the general audience.
  - Incorrect: A single table with merged row spans grouping "Linux" and "Windows" rows, each with sub-rows for different versions
  - Correct: Two separate tables, one titled `.Supported Linux versions` and another titled `.Supported Windows versions`, each with a simple single header row

## Document structure

- **RH-Access-31** | error | Source: RH Accessibility Guide -- Use proper document structure elements (headings, lists, semantic markup) to convey the organization of content. Do not rely on visual formatting such as bold text, font size changes, or indentation to simulate structure. Screen readers depend on semantic markup to navigate documents.
  - Incorrect: Using `**Step 1 - Install the package**` as a bold paragraph to visually separate sections, with no heading markup
  - Correct: Using `=== Install the package` as a proper AsciiDoc heading, followed by the step content

## Color contrast

- **RH-Access-32** | error | Source: RH Accessibility Guide + WCAG -- Ensure sufficient color contrast in images, diagrams, and any custom-styled content. Text and graphical elements must meet a minimum contrast ratio of 4.5:1 for normal text and 3:1 for large text (18pt or 14pt bold) against their background, as required by WCAG 2.1 Level AA.
  - Incorrect: Light gray text (#999999) on a white background (#FFFFFF) in a diagram -- contrast ratio 2.85:1
  - Correct: Dark gray text (#595959) or darker on a white background (#FFFFFF) -- contrast ratio 7:1 or higher

## Directional language

- **RH-Access-16** already covers spatial references. The following rule extends that guidance.

- **RH-Access-33** | warning | Source: RH Accessibility Guide -- Avoid directional and spatial language such as "above", "below", "left", "right", "the larger area", or "the smaller area" when directing users to content or UI elements. Screen readers follow linear content order, so spatial references are meaningless. Instead, use specific element names, labels, or section references.
  - Incorrect: `See the table above for a list of supported platforms.`
  - Correct: `See Table 1 for a list of supported platforms.` or `See the "Supported platforms" table for details.`

## Accessibility testing

- **RH-Access-34** | suggestion | Source: RH Accessibility Guide -- Test content with screen readers and automated accessibility tools before publishing. Use the IBM Equal Access Accessibility Checker browser extension for automated testing, then perform manual keyboard navigation tests and screen reader tests (VoiceOver on macOS, NVDA on Windows, or Orca on Linux) to verify the reading experience matches the intended design.
  - Incorrect: Publishing documentation without any accessibility testing
  - Correct: Running the IBM Equal Access Accessibility Checker on a local build, resolving all violations and "Needs Review" items, then verifying heading navigation and table reading order with a screen reader

## Figures, images, and maps

- **IBM-Access-001** | warning | Source: IBM Style p180 -- Maps in documentation that include geographic boundaries must include the disclaimer: "This map might not reflect actual political or geographic boundaries." Because national boundaries are contested in some areas, omitting the disclaimer can create legal or political issues.
  - Incorrect: `image::region-map.png[Map of deployment regions]` with no disclaimer
  - Correct: `image::region-map.png[Map of deployment regions]` followed by `NOTE: This map might not reflect actual political or geographic boundaries.`

- **IBM-Access-002** | warning | Source: IBM Style p177-178, p214-215 -- Figures and tables must have captions when they are referenced from text, are complex and require explanation, or are not self-explanatory. Use sentence-style capitalization. Do not start a fragment caption with an article ("the", "a"). Do not include the word "figure", "table", or "chart" in the caption text as it is redundant with the auto-generated label.
  - Incorrect: `.The figure of the system architecture diagram`
  - Correct: `.System architecture for a multi-cluster deployment`
  - Incorrect: `.Table 2. System requirements table`
  - Correct: `.System requirements`

- **IBM-Access-003** | warning | Source: IBM Style p179-180 -- Use screen captures sparingly and only when they achieve a clear objective: illustrating a complex UI, helping users find a small element, providing accessibility alternatives, showing results of steps, or orienting readers. When including screen captures, capture only the relevant portion, keep proportions consistent, annotate where it helps identification, and show UI elements as they are displayed for quick recognition.
  - Incorrect: A full-screen capture of the entire desktop to show a single dialog box setting
  - Correct: A cropped capture of only the relevant dialog box, with an annotation pointing to the specific setting

- **IBM-Access-004** | error | Source: IBM Style p180 -- A graphic image must never be the only way of presenting important information. Always describe in text the information that is expressed in the graphic. Unless the graphic is purely decorative, it requires a description in the alt attribute. For complex graphics described in surrounding text, include a short summary in the alt value.
  - Incorrect: An architecture diagram with no alt text and no surrounding text explanation, where the diagram is the sole source of the deployment topology information
  - Correct: An architecture diagram with `alt="Three-tier deployment topology"` and a following paragraph that describes all components and their relationships in text

## Highlighting and text formatting

- **IBM-Access-005** | warning | Source: IBM Style p184-193 -- Apply the correct highlighting style based on the type of element being referenced. Use bold for UI controls (buttons, menus, fields, labels, checkboxes), command names, parameter names, keywords, glossary terms, and process names. Use italic for citations (book titles, blog names), variables, words being defined or emphasized, and letters identified as letters. Use monospace for code examples, API items (classes, methods, packages), directory names, file names, path names, message text, key-value pairs, property values, search terms, and text that users type. Use bold monospace for command names, environment variable names, keyword names, and parameter names when they appear in running text.
  - Incorrect: `Click the Save button` (no highlighting on UI element)
  - Correct: `Click *Save*.` (bold for UI control)
  - Incorrect: `Run the *install.sh* command` (italic instead of bold monospace for command name)
  - Correct: `Run the **install.sh** command.` (bold monospace for command name in AsciiDoc: rendered as bold)
  - Incorrect: `Set the value to true` (no highlighting on the value)
  - Correct: `Set the value to `+true+`.` (monospace for a value that users enter)

- **IBM-Access-006** | suggestion | Source: IBM Style p184-193 -- Follow the comprehensive highlighting-by-element guide for consistent formatting across documentation. Key rules: most elements (column names in text, database names, table names, keyboard keys, storage areas, tasks, trademarks, web addresses that are not links) receive no highlighting -- use double quotation marks only if an unhighlighted element is difficult to distinguish from surrounding text. Citations that are not links (book titles, blog names, CD/DVD titles, release notes, IBM Redbooks) use italic. Chapter titles and section titles use double quotation marks. Interface controls (checkboxes, containers, fields, folders, icons, list boxes, menu choices, menu names, push buttons, radio buttons, tabs) use bold.
  - Incorrect: `See the "Installing the product" topic in IBM Documentation.` (double quotation marks on a topic title that is also a link)
  - Correct: `See link:https://example.com[Installing the product] in IBM Documentation.` (link highlighting replaces all other highlighting)
  - Incorrect: `Open the *Preferences* notebook.` (italic for a window title with headline-style capitalization)
  - Correct: `Open the Preferences notebook.` (no highlighting for window titles with headline-style capitalization)

- **IBM-Access-007** | warning | Source: IBM Style p213 -- Avoid scaling text in tables to smaller than 80% of the base font size, or below 8-point type. Specifying absolute font sizes in content reduces accessibility for users who rely on browser zoom or custom font settings. Let the documentation framework and style sheets control font sizing.
  - Incorrect: `<span style="font-size: 7pt">Detailed specifications listed here</span>` or shrinking table text to 70% to fit more columns
  - Correct: Splitting a wide table into two simpler tables at the default font size, or restructuring the content so it fits without reducing text size


---

### IBM-Access-008
- **Source:** IBM Style p214 (Gap 27 -- accessibility tagging portion)
- **Topic:** Table column headings must be semantically tagged for accessibility
- **Rule:** Ensure column headings are tagged as header cells (not just visually styled) in accordance with accessibility requirements, regardless of the authoring format. Proper header tagging enables screen readers to announce column headings when navigating data cells, which is essential for users who cannot see the table layout. This applies beyond AsciiDoc -- any format used for documentation must use the format's native mechanism for defining table headers.
- **Note:** Extends RH-Access-28 (which is AsciiDoc-specific) to a format-agnostic requirement.
- **Belongs in:** `accessibility.md`

### IBM-Access-009
- **Source:** IBM Style p214 (Gap 33 -- format limitation portion)
- **Topic:** Do not use data tables in formats that cannot define column and row headers
- **Rule:** When a document format does not support the ability to define column and row headers (e.g., some plain-text, email, or chat-based formats), do not use data tables. Instead, restructure the information as a definition list, labeled paragraphs, or other accessible format. Data tables without programmatic header associations are inaccessible to screen reader users.
- **Note:** Extends RH-Access-25 (which prohibits layout tables) to also prohibit data tables in formats lacking header support.
- **Belongs in:** `accessibility.md`

### IBM-Access-010
- **Source:** IBM Style p61 (Accessibility documentation)
- **Topic:** Include accessibility information as a dedicated section in product documentation
- **Rule:** Include information about the product's accessibility features (keyboard alternatives, screen reader support, high-contrast mode) in an appendix, a dedicated section in a user guide or administration guide, or as a reference topic. Provide index entries for "accessibility," "disability," and "keyboard" so they generate appropriate search results.
- **Belongs in:** `accessibility.md`

### IBM-Access-011
- **Source:** IBM Style p70 (LLM consumability -- accordions)
- **Topic:** Check consumability of accordions and definition lists by LLMs
- **Rule:** LLMs cannot always process text within collapsed accordions (expandable sections). Test whether the target LLM can understand accordion content; if not, reorganize into separate sections or child topics. Do not put complex tables, instructions, or formatting within accordions. Similarly, some LLMs do not interpret definition lists as lists -- if the LLM cannot process them, reorganize into bulleted lists or subsections.
- **Belongs in:** `accessibility.md`

### IBM-Access-012
- **Source:** IBM Style p70 (LLM consumability -- tables)
- **Topic:** Keep tables simple for LLM consumption
- **Rule:** LLMs are better at reading tables that have column headers, values in the first column, and a simple structure without spanned cells. If possible, do not include empty cells, symbols, or footnotes in tables. Keep tables simple to ensure they can be accurately processed by LLMs and RAG systems.
- **Incorrect:** A table with spanned cells, empty cells, footnote markers, and symbols instead of text values
- **Correct:** A table with clear column headers, descriptive text in the first column, no spanned or empty cells, and no footnotes
- **Belongs in:** `accessibility.md`

### IBM-Access-013
- **Source:** IBM Style p217 (type size)
- **Topic:** Minimum 8-point type size for all documentation
- **Rule:** All documentation text must use a type size that corresponds to a minimum of 8 points, per ISO/IEC 26514:2008. This applies to all content, not just tables and legal notices. Some legal jurisdictions do not accept notices with text smaller than 8 points.
- **Incorrect:** Using 6-point type for footnotes or sidebar content
- **Correct:** Using at least 8-point type for all text including footnotes, sidebars, and captions

### IBM-Access-014
- **Source:** IBM Style p69 (icons and translation)
- **Topic:** Avoid English-word-based icons for global audiences
- **Rule:** Icons based on English words are problematic for translation because the word may not start with the same letter in other languages. For example, using the character "B" to indicate bold text is difficult to translate because "bold" may not start with "B" in other languages.
- **Incorrect:** Using letter-based icons (B, I, U) without alternative representations for translated content
- **Correct:** Using universally recognizable symbols or providing localized icon alternatives

### IBM-Access-015
- **Source:** IBM Style p69 (national flags)
- **Topic:** Do not use national flags in documentation
- **Rule:** Do not use national flags in documentation. The Paris Convention prohibits use of national flags for certain purposes. Flags may be interpreted as endorsement or sponsorship. Some countries are sensitive about the context in which their flag is displayed.
- **Incorrect:** Using country flags as icons for language selection or regional content
- **Correct:** Using language names or ISO country codes instead of flags

### IBM-Access-016
- **Source:** IBM Style p69 (geographic maps)
- **Topic:** Keep geographic maps current and consider translation
- **Rule:** Geographic information (boundaries, country names) changes continually, so maps must be updated regularly. When translating content, consider substituting a foreign-language map. Include source attribution or the standard map disclaimer.
- **Incorrect:** Using a map from 2005 that shows outdated country boundaries without any disclaimer
- **Correct:** Using a current map with source attribution, and providing localized map versions for translated content

---
