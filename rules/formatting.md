# Formatting rules

## Commands in code blocks

`RH-Format-01` | **error** | Source: RH
Use a single command per code block. Bold the command name. Separate command input from output into individual code blocks.

- Incorrect:
  ````
  ----
  # virsh net-list --all
  Name      State    Autostart  Persistent
  default   active   yes        yes
  ----
  ````
- Correct (two separate blocks -- one for command, one for output):
  ````
  [subs="+quotes"]
  ----
  # *virsh net-list --all*
  ----

  [subs="+quotes"]
  ----
  Name      State    Autostart  Persistent
  default   active   yes        yes
  ----
  ````

## Command and variable explanations

`RH-Format-02` | **warning** | Source: RH
Explain commands, variables, and user-replaced values after the code block using a sentence or definition list. Do not use callout numbers inside code blocks. Introduce definition lists with "where:" and begin each description with "Specifies".

- Incorrect (callout numbers inside code block):
  ````
  $ oc describe node <node_name>  <1>
  ````
- Correct:
  ````
  $ *oc describe node __<node_name>__*

  where:

  <node_name>:: Specifies the name of the node to describe.
  ````

## Date formats

`RH-Format-03` | **warning** | Source: RH
Use the format _day Month year_ (for example, 3 October 2019). If that format causes a clarity issue, use _Month day, year_ (for example, October 3, 2019) instead.

- Incorrect: `2019-10-03` or `10/03/2019`
- Correct: `3 October 2019`

## Man page references

`RH-Format-04` | **error** | Source: RH
Format man page references as `<name>(<section>)` in monospace. Do not link to external man page websites. Include the phrase "man page on your system".

- Incorrect: `See the [sudoers man page](https://man7.org/sudoers).`
- Correct: `See the `sudoers(5)` man page on your system.`

## Non-breaking spaces

`RH-Format-05` | **suggestion** | Source: RH
Use a non-breaking space (`{nbsp}`) between "Red" and "Hat" in product names to prevent line-break splitting.

- Incorrect: `Red Hat Enterprise Linux`
- Correct: `Red{nbsp}Hat Enterprise Linux`

## Product names and versions

`RH-Format-06` | **warning** | Source: RH
Use AsciiDoc attributes for product names and versions instead of hard-coded strings. Define attributes in a shared attributes file. Use the full product name on first mention; an abbreviated form may follow.

- Incorrect: `Red Hat JBoss Enterprise Application Platform 7.4 supports...`
- Correct:
  ````
  :name-product: Red{nbsp}Hat JBoss Enterprise Application Platform
  :name-product-abbreviated: JBoss EAP
  :version-product-minor: 7.4

  {name-product} {version-product-minor} supports...
  ````

## Single-step procedures

`RH-Format-07` | **error** | Source: RH
When a procedure has only one step, use an unnumbered bullet point instead of a numbered list.

- Incorrect:
  ```
  1. Install the `dnf-automatic` package.
  ```
- Correct:
  ```
  * Install the `dnf-automatic` package.
  ```

## Titles and headings

`RH-Format-08` | **error** | Source: RH
Write all titles and headings in sentence-style capitalization. Do not use headline-style (title case) capitalization. Do not end headings with a period or colon.

- Incorrect: `= Configuring the Node Port Service Range:`
- Correct: `= Configuring the node port service range`

`IBM-Format-01` | **warning** | Source: IBM
Make headings brief, descriptive, and task-oriented. Use a gerund or imperative verb for task headings. Use noun phrases for conceptual or reference headings. Put important keywords first.

- Incorrect: `= The business process management system`
- Correct: `= Business process management`

## User-replaced values

`RH-Format-09` | **error** | Source: RH
In inline text, format user-replaced values as italic monospace inside angle brackets, with underscores separating multi-word names. In XML/YAML code blocks, use the format `${value_name}` with curly braces and a dollar sign because angle brackets conflict with XML syntax.

- Incorrect (plain text in a paragraph): `` Use the `HOSTNAME` value. ``
- Correct (paragraph): `` Use the `_<host_name>_` value. ``
- Correct (XML code block):
  ````
  [source,xml,subs="+quotes"]
  ----
  <ipAddress>__${ip_address}__</ipAddress>
  ----
  ````

## Syntax highlighting

`RH-Format-10` | **warning** | Source: RH
Set the language attribute on every source code block so that syntax highlighting is applied.

- Incorrect:
  ````
  ----
  apiVersion: v1
  kind: Secret
  ----
  ````
- Correct:
  ````
  [source,yaml]
  ----
  apiVersion: v1
  kind: Secret
  ----
  ````

## Highlighting

`IBM-Format-02` | **error** | Source: IBM
Use **bold monospace** for command names, utility names, and macro names in running text. Use plain monospace for code examples, file names, directory names, path names, and API elements (classes, methods, packages). Use **bold** for UI controls (buttons, fields, menus, labels), parameter names, keywords, and glossary terms. Use _italic_ for variables, words being defined or emphasized, and citation titles.

- Incorrect: `Run the virsh command.`
- Correct: `Run the **virsh** command.`
- Incorrect: `Click Submit to continue.`
- Correct: `Click **Submit** to continue.`

`IBM-Format-03` | **warning** | Source: IBM
Format message text and prompts in monospace. Preserve the capitalization as it appears in the interface.

- Incorrect: `The system shows "Server busy".`
- Correct: `` The system issues the following message: `Server busy`. ``

## Lists

`IBM-Format-04` | **error** | Source: IBM
Use grammatically parallel construction in list items. Do not mix passive voice, active voice, and imperative sentences in the same list.

- Incorrect:
  ```
  1. Measure the amount of oil in the casing.
  2. The new filter should be inserted.
  3. You must inspect the bearings.
  ```
- Correct:
  ```
  1. Measure the amount of oil in the casing.
  2. Insert the new filter.
  3. Inspect the bearings.
  ```

`IBM-Format-05` | **warning** | Source: IBM
Capitalize the first word of each item in a vertical list. Use ordered (numbered) lists only when sequence matters (procedures, ranked items). Use unordered (bulleted) lists when order is not significant.

- Incorrect (numbered list for unordered features):
  ```
  1. A graphical user interface.
  2. Compatibility with ABC Manager.
  3. Support for many systems.
  ```
- Correct:
  ```
  * It has a graphical user interface.
  * It is compatible with ABC Manager.
  * It can be used on many types of systems.
  ```

`IBM-Format-06` | **suggestion** | Source: IBM
Keep lists to a maximum of nine items. If a list exceeds this limit, consider splitting it into multiple lists. Avoid nesting bulleted lists beyond two levels or numbered lists beyond three levels.

- Incorrect: A single bulleted list with 15 items and three nesting levels.
- Correct: Two separate bulleted lists of 7-8 items each, with at most two nesting levels.

`IBM-Format-27` | **warning** | Source: IBM
All items must either be complete sentences (each with period) or all fragments (no end punctuation). If mixed, use periods after every item. Never use commas or semicolons at end of list items.

- Incorrect:
  ```
  * Configuring your network,
  * Installing the software;
  * Run the setup wizard.
  ```
- Correct (all fragments, no end punctuation):
  ```
  * Configuring your network
  * Installing the software
  * Running the setup wizard
  ```
- Correct (all complete sentences, each with period):
  ```
  * Configure your network.
  * Install the software.
  * Run the setup wizard.
  ```

`IBM-Format-28` | **warning** | Source: IBM
Use a complete sentence to introduce a list. Use "the following" instead of "these." Use a colon at end of lead-in. Do not continue the lead-in after the list.

- Incorrect: `You can configure these settings:`
- Correct: `You can configure the following settings:`

`IBM-Format-29` | **suggestion** | Source: IBM
Use letter-by-letter sort order (not word-by-word) when manually sorting lists. Numbers before letters. Uppercase before lowercase.

## Paragraphs

`IBM-Format-07` | **warning** | Source: IBM
Separate paragraphs with an empty line. Keep paragraphs short and focused on a single topic. Use short sentences and bulleted lists to make content scannable.

- Incorrect:
  ```
  This is the first paragraph about topic A.
  This is the second paragraph about topic B.
  ```
- Correct:
  ```
  This is the first paragraph about topic A.

  This is the second paragraph about topic B.
  ```

## Messages

`IBM-Format-08` | **warning** | Source: IBM
Format error, warning, and informational messages in monospace. Preserve the exact capitalization shown in the interface. Introduce the message with a lead-in sentence rather than embedding it inline.

- Incorrect: `If you see the error IEF423A SPECIFY JOB QUEUE PARAMETERS, check the queue settings.`
- Correct:
  ```
  The system issues the following message:

  `IEF423A SPECIFY JOB QUEUE PARAMETERS`

  Check the queue settings to resolve this error.
  ```

`IBM-Format-30` | **warning** | Source: IBM
Focus on the problem, not the error. Avoid "An error occurred." Describe what failed and how to fix it. Do not blame the customer. Do not expose security-sensitive info. Avoid exaggerated adjectives ("catastrophic," "fatal," "illegal"). Avoid casual expressions ("Oops," "Sorry!").

- Incorrect: `An error occurred. Oops! Something went wrong.`
- Correct: `The connection to the database timed out. Verify that the database server is running and try again.`

`IBM-Format-31` | **suggestion** | Source: IBM
Do not use exclamation points or enthusiasm ("Congratulations!"). Use neutral confirmation ("The server was installed successfully.").

- Incorrect: `Congratulations! Your server is ready!`
- Correct: `The server was installed successfully.`

## Dates and times

`IBM-Format-09` | **warning** | Source: IBM
Format dates as "day Month year" (for example, "2 December 2021"). No leading zero on single-digit days. No ordinal numerals ("2nd December"). If day-of-week is included, use a comma: "Thursday, 2 December." For month-year, do not use a comma ("June 2021"). Abbreviated months: three letters, capitalize first only, no period ("Sep" not "Sept.").

- Incorrect: `02 December 2021` or `2nd December 2021` or `Sept. 2021`
- Correct: `2 December 2021` or `Thursday, 2 December` or `Sep 2021`

`IBM-Format-10` | **warning** | Source: IBM
Use colons between hours and minutes. AM/PM uppercase, no periods, preceded by a space ("2:30 PM"). No leading zero on hours. Do not use "o'clock." Use "midnight" and "noon" instead of "12 AM" / "12 PM."

- Incorrect: `02:30 p.m.` or `12 AM` or `three o'clock`
- Correct: `2:30 PM` or `midnight` or `noon`

`IBM-Format-11` | **suggestion** | Source: IBM
For 24-hour time formatting, use a leading zero for single-digit hours ("02:00"). Use "00:00" for midnight at the start of a day and "24:00" for the end of a day.

- Incorrect: `2:00` (ambiguous without AM/PM context)
- Correct: `02:00` or `00:00` (start of day) or `24:00` (end of day)

`IBM-Format-12` | **suggestion** | Source: IBM
On first occurrence, spell out the time zone name plus abbreviation: "Eastern Time (ET)." Do not distinguish Standard vs. Daylight ("ET" not "EST"/"EDT") unless the distinction is necessary.

- Incorrect: `The meeting starts at 2:00 PM EST.`
- Correct: `The meeting starts at 2:00 PM Eastern Time (ET).`

`IBM-Format-13` | **warning** | Source: IBM
Use "from...through" (not "from...to" or "between...and") for date ranges. For abbreviated ranges, use an en dash with no spaces. In time ranges, include AM/PM on both parts ("1:00 PM--2:15 PM").

- Incorrect: `from January to March` or `between 1:00 and 2:15 PM`
- Correct: `from January through March` or `1:00 PM--2:15 PM`

`IBM-Format-14` | **suggestion** | Source: IBM
Follow ISO 8601 for timestamps: "YYYY-MM-DD HH:mm:ss" with a space (not "T") between date and time. Do not use "/" as a date separator.

- Incorrect: `2021/12/02T14:30:00`
- Correct: `2021-12-02 14:30:00`

## Figures and captions

`IBM-Format-15` | **warning** | Source: IBM
Place figure captions below the figure, not above. Use sentence-style capitalization. Do not include the word "figure" in the caption text (redundant with numbering).

- Incorrect: `Figure 3: Figure showing the system architecture`
- Correct: `Figure 3: System architecture overview`

`IBM-Format-16` | **suggestion** | Source: IBM
Figure numbers must be consecutive throughout the document. For multi-part figures, label as "Figure 7 (Part 1 of 3)."

- Incorrect: `Figure 1`, `Figure 3`, `Figure 5` (non-consecutive)
- Correct: `Figure 1`, `Figure 2`, `Figure 3` or `Figure 7 (Part 1 of 3)`

`IBM-Format-17` | **warning** | Source: IBM
Always introduce a figure with a preceding sentence. Do not insert a figure without textual context.

- Incorrect: A figure placed directly after a heading with no introductory text.
- Correct: `The following figure shows the deployment topology.` followed by the figure.

`IBM-Format-18` | **suggestion** | Source: IBM
Use sentence-style capitalization for callout labels. Number clockwise from upper-left. Use letters (a, b, c) for procedural figures to avoid confusion with step numbers.

`IBM-Format-19` | **suggestion** | Source: IBM
Capture only the relevant portion of a screen. Include the cursor only when it is significant. Keep proportions consistent. Do not capture third-party UI without permission.

## Tables

`IBM-Format-20` | **warning** | Source: IBM
Use grammatically parallel text in all cells of a column. If a word repeats in every cell, move it to the column heading. Do not put more than one type of information in a single column.

- Incorrect:
  ```
  | Setting   | Value           |
  |-----------|-----------------|
  | Timeout   | timeout is 30s  |
  | Retries   | 3 retries       |
  ```
- Correct:
  ```
  | Setting   | Value |
  |-----------|-------|
  | Timeout   | 30s   |
  | Retries   | 3     |
  ```

`IBM-Format-21` | **warning** | Source: IBM
Place table captions above the table. Use sentence-case. Do not include the word "table" in caption text. Use a colon to separate caption from subcaption.

- Incorrect: `Table 1: Table of configuration parameters`
- Correct: `Table 1: Configuration parameters`

`IBM-Format-22` | **suggestion** | Source: IBM
Use "0" only for true numeric zero. Use a blank or en dash for missing or not-applicable data. Prefer en dashes over "N/A." Use checkmarks (not "X") to indicate inclusion or support.

- Incorrect: `0` (when the value is not applicable) or `N/A`
- Correct: `--` (en dash) for not-applicable data

`IBM-Format-23` | **suggestion** | Source: IBM
Top-align and left-align body text. Bottom-align and left-align column headings. Avoid horizontal scrolling. Avoid text smaller than 8pt.

`IBM-Format-24` | **suggestion** | Source: IBM
Use superscript numbers (not letters) for table footnotes. Place footnote definitions close to the table.

- Incorrect: `Value^a^` with footnote `a. Explanation`
- Correct: `Value^1^` with footnote `1. Explanation`

`IBM-Format-25` | **warning** | Source: IBM
Always introduce a table with a sentence immediately before it.

- Incorrect: A table placed directly after a heading with no introductory text.
- Correct: `The following table describes the configuration parameters.` followed by the table.

## Notes and admonitions

`IBM-Format-26` | **warning** | Source: IBM
Use meaningful labels: Exception, Fast path, Important, Note, Remember, Requirement, Restriction, Tip. Avoid "Recommendation." Bold the label and colon.

- Incorrect: `Recommendation: Use version 2.0 or later.`
- Correct: `**Tip:** Use version 2.0 or later.`

`IBM-Format-32` | **suggestion** | Source: IBM
Notes must stand alone as their own paragraph with space above and below. Do not indent note text. If a note exceeds one paragraph, convert to a subsection. For multiple related notes, use a plural label and present as a list.

- Incorrect: A note embedded inline within a paragraph.
- Correct:
  ```
  Complete the installation.

  **Note:** You must restart the service after installation.

  Continue with the configuration steps.
  ```

`IBM-Format-33` | **warning** | Source: IBM
Use the correct safety notice hierarchy. Attention: possible damage to program, device, or data (bold label, same line as text). CAUTION: potentially hazardous to people (all-caps bold label, own line, bold text). DANGER: potentially lethal (all-caps bold, own line, boxed text). Place CAUTION and DANGER notices BEFORE the step they apply to.

- Incorrect: DANGER notice placed after the hazardous step.
- Correct:
  ```
  **DANGER**

  **Risk of electric shock. Disconnect the power supply before proceeding.**

  1. Open the chassis cover.
  ```

## Procedures

`IBM-Format-34` | **warning** | Source: IBM
One significant user action per step. Use arrows (>) for menu sequences rather than separate steps. Include "press Enter" as part of the same step. Use imperative mood in the first sentence.

- Incorrect:
  ```
  1. Open the File menu.
  2. Click Save As.
  3. Press Enter.
  ```
- Correct:
  ```
  1. Click **File > Save As** and press Enter.
  ```

`IBM-Format-35` | **suggestion** | Source: IBM
Do not describe the result of a step. If context is unclear, orient the user at the start of the NEXT step. State location before action.

- Incorrect: `Click **Fonts**. The **Fonts** list is displayed. Select a font.`
- Correct: `Click **Fonts**. From the **Fonts** list, select a font.`

`IBM-Format-36` | **suggestion** | Source: IBM
Begin optional steps with "Optional:" and conditional steps with an "if" clause.

- Incorrect: `You might want to enable logging.`
- Correct: `Optional: Enable logging.`
- Correct: `If you need audit records, enable logging.`

`IBM-Format-37` | **warning** | Source: IBM
Do not use numbered steps for mutually exclusive alternatives. Present branching conditions in a single step with a sublist for each alternative. Do not use "go to step N."

- Incorrect:
  ```
  1. If you are using Linux, run `setup.sh`.
  2. If you are using Windows, run `setup.bat`.
  ```
- Correct:
  ```
  1. Run the setup script for your operating system:
     * Linux: `setup.sh`
     * Windows: `setup.bat`
  ```

`IBM-Format-38` | **suggestion** | Source: IBM
Do not include actions outside the procedure's scope in the final step. Direct users to subsequent procedures in text after the numbered list, not as a final step.

- Incorrect:
  ```
  1. Install the package.
  2. Start the service.
  3. For configuration steps, see "Configuring the service."
  ```
- Correct:
  ```
  1. Install the package.
  2. Start the service.

  For configuration steps, see "Configuring the service."
  ```

`IBM-Format-39` | **suggestion** | Source: IBM
Break long procedures into smaller sets (supertasks linking to subtasks). Include a summary at the start. Limit procedural nesting to two levels max.

## Headings

`IBM-Format-40` | **error** | Source: IBM
Never place one heading directly after another without intervening body text.

- Incorrect:
  ```
  ## Configuration

  ### Network settings
  ```
- Correct:
  ```
  ## Configuration

  This section describes configuration options for the service.

  ### Network settings
  ```

`IBM-Format-41` | **warning** | Source: IBM
Do not create a single subsection under a heading. If A.1 exists, A.2 must also exist.

- Incorrect: A section with only one subsection (for example, "3.1" with no "3.2").
- Correct: Either add a second subsection or merge the content into the parent section.

`IBM-Format-42` | **suggestion** | Source: IBM
After a colon: lowercase if inline; uppercase if introducing a vertical list, note label, quotation, or subheading.

- Incorrect: `**Note:** you must restart the service.`
- Correct (inline): `Set the value to the following value: the default.`
- Correct (note label): `**Note:** You must restart the service.`

`IBM-Format-43` | **warning** | Source: IBM
Do not start a sentence with a lowercase term or code identifier. Rewrite to avoid beginning a sentence with a lowercase word.

- Incorrect: `` `onmouseover` events can add visual interest. ``
- Correct: `` You can add visual interest by using `onmouseover` events. ``

## Measurements

`IBM-Format-44` | **suggestion** | Source: IBM
Show measurements in SI units first, then US customary units in parentheses: "48.2 kg (106.3 lb)."

- Incorrect: `106.3 lb (48.2 kg)`
- Correct: `48.2 kg (106.3 lb)`

`IBM-Format-45` | **suggestion** | Source: IBM
Do not hyphenate number + abbreviated unit: "a 32 KB cluster" not "a 32-KB cluster."

- Incorrect: `a 32-KB cluster`
- Correct: `a 32 KB cluster`

`IBM-Format-46` | **suggestion** | Source: IBM
Use ISO 4217 codes (USD, EUR, GBP) for global audiences. Place the currency unit before the amount with a space: "USD 100."

- Incorrect: `$100` or `100 USD`
- Correct: `USD 100`

## LLM consumability

`IBM-Format-47` | **suggestion** | Source: IBM
Cover each subject in one place and link to it from other locations. Fragmented information produces incomplete LLM and RAG answers.

- Incorrect: The same concept explained partially in three different topics.
- Correct: One authoritative topic with cross-references from related pages.

`IBM-Format-48` | **suggestion** | Source: IBM
Topics with fewer than approximately five sentences are not indexable for search or RAG. Merge short topics into related topics.

- Incorrect: A standalone topic with only two sentences.
- Correct: Content merged into a related, more substantial topic.

`IBM-Format-49` | **suggestion** | Source: IBM
Use column headers, values in the first column, no spanned cells, no empty cells, and no footnotes in tables for optimal LLM consumption.

- Incorrect: A table with merged cells, empty rows, and footnotes embedded in cells.
- Correct: A flat table with a header row, values in every cell, and no spanned or merged cells.

## Capitalization

`IBM-Format-50` | **warning** | Source: IBM Style p92-96
Use sentence-style capitalization for headings, titles, labels, banners, and similar elements. Capitalize only the first word and proper nouns. Use headline-style capitalization only for book titles, CD titles, stand-alone information units, event titles, and video titles.

- Incorrect: `= Installing And Configuring The Server`
- Correct: `= Installing and configuring the server`

`IBM-Format-51` | **warning** | Source: IBM Style p97-98
Capitalize the first word of each item in a vertical list. In definition lists, capitalize the first word of each term and the first word of each definition.

- Incorrect:
  ```
  * an EBCDIC value to a real number
  * a real number to an EBCDIC value
  ```
- Correct:
  ```
  * An EBCDIC value to a real number
  * A real number to an EBCDIC value
  ```

`IBM-Format-52` | **suggestion** | Source: IBM Style p94
Use sentence-style capitalization for figure captions and callout labels in figures and illustrations. Do not use headline-style capitalization for captions.

- Incorrect: `Figure 3: System Architecture And Network Topology`
- Correct: `Figure 3: System architecture and network topology`

`IBM-Format-53` | **suggestion** | Source: IBM Style p95
Use lowercase for glossary terms unless a term is a proper noun or requires capitalization for other reasons. Use sentence-style capitalization for glossary definitions.

- Incorrect: `**Data Warehouse** -- A Repository for storing data.`
- Correct: `**data warehouse** -- A repository for storing data.`

`IBM-Format-54` | **suggestion** | Source: IBM Style p97
Use lowercase for index terms unless the term is a proper noun or requires capitalization for other reasons.

- Incorrect: `Index entry: Configuration Settings`
- Correct: `Index entry: configuration settings`

`IBM-Format-55` | **warning** | Source: IBM Style p94
Use a lowercase letter after a colon when the colon occurs within a sentence and introduces an inline list or independent clause. Use an uppercase letter after a colon when it introduces a vertical list, note label text, quotation, or subheading.

- Incorrect: `The product improved in three categories: Accessibility, ease of use, and functions.`
- Correct: `The product improved in three categories: accessibility, ease of use, and functions.`
- Correct (vertical list): `You can use the following background colors:` followed by a capitalized list.
- Correct (note label): `**Important:** Back up all data before you begin the migration.`

`IBM-Format-56` | **warning** | Source: IBM Style p96-97
When a hyphenated word occurs at the beginning of a sentence, capitalize only the first element unless a subsequent element is a proper noun or proper adjective. In sentence-style headings, apply the same rule. In headline-style headings, capitalize the first element, the last element, and any element that is not an article, preposition, or coordinating conjunction.

- Incorrect (sentence start): `Power-Saving techniques are important for notebook users.`
- Correct (sentence start): `Power-saving techniques are important for notebook users.`
- Incorrect (sentence-style heading): `= Case-Sensitive Languages`
- Correct (sentence-style heading): `= Case-sensitive languages`
- Correct (headline-style heading): `Self-Contained Sensors`

`IBM-Format-57` | **suggestion** | Source: IBM Style p97
When referring to a letter as a letter, use the capitalization that is appropriate for the context. If the capitalization is irrelevant, use an uppercase letter. Form the plural of a single letter with an apostrophe and lowercase s.

- Incorrect: `Beginner typists often mistype 9's, Ps, and Zs.`
- Correct: `Beginner typists often mistype 9s, _P_'s, and _Z_'s.`

`IBM-Format-58` | **warning** | Source: IBM Style p99
When writing about items displayed in a user interface, match the capitalization and spelling of the item as it appears in the product. If a product lacks interface design guidelines, use sentence-style capitalization for all interface elements.

- Incorrect: `Click the save as button.` (when UI shows "Save As")
- Correct: `Click **Save As**.`

## Punctuation - Colons

`IBM-Format-59` | **warning** | Source: IBM Style p121
Use a colon after an independent clause to introduce an inline list. Do not use a colon directly after a verb or preposition that introduces list items.

- Incorrect: `The product improved in: accessibility, ease of use, and functions.`
- Correct: `The product improved in three categories: accessibility, ease of use, and functions.`

`IBM-Format-60` | **warning** | Source: IBM Style p121
Do not use a colon at the end of a heading or title. Use a colon between a heading and subheading or between a title and subtitle, with no space before the colon.

- Incorrect: `Creating test cases:`
- Correct: `Creating test cases`
- Correct (subtitle): `Getting started: Model-driven development in the Java domain`

`IBM-Format-61` | **warning** | Source: IBM Style p122-123
Use colons to separate units of time and to express ratios. Do not insert a space before or after the colon in these contexts.

- Incorrect: `The meeting starts at 9 : 30 AM.` or `a ratio of 5 : 1`
- Correct: `The meeting starts at 9:30 AM.` or `a ratio of 5:1`

## Punctuation - Commas

`IBM-Format-62` | **warning** | Source: IBM Style p124
Use a serial comma (Oxford comma) before the conjunction in a series of three or more items.

- Incorrect: `A message window describes an error, explains how to correct it and provides the controls to correct it.`
- Correct: `A message window describes an error, explains how to correct it, and provides the controls to correct it.`

`IBM-Format-63` | **warning** | Source: IBM Style p123-124
Use a comma between independent clauses separated by a coordinating conjunction (and, but, or, nor, for, so, yet) unless the clauses are short or closely related. Do not use a comma between an independent clause and a dependent clause unless the sentence might be misread.

- Incorrect: `Click **Start** then select a program.`
- Correct: `Click **Start**, and then select a program.`

`IBM-Format-64` | **warning** | Source: IBM Style p124
Use a comma after introductory words, clauses, and phrases. Do not add a comma after a coordinating conjunction at the start of a sentence unless a nonessential clause follows.

- Incorrect: `However most hardware components conform to this standard.`
- Correct: `However, most hardware components conform to this standard.`
- Incorrect: `But, you can view other log files.`
- Correct: `But you can view other log files.`

`IBM-Format-65` | **warning** | Source: IBM Style p125
Use commas to set off nonrestrictive clauses (introduced by "which" with a comma). Do not use commas to set off restrictive clauses (introduced by "that" without a comma).

- Incorrect: `The Recovery log, that contains the most recent information, is in the current_logs folder.`
- Correct (nonrestrictive): `The Recovery log, which is generated automatically, shows the cause of the problem.`
- Correct (restrictive): `The Recovery log that contains the most recent information is in the current_logs folder.`

## Punctuation - Dashes

`IBM-Format-66` | **warning** | Source: IBM Style p125-126
Use an en dash (--) without spaces to show ranges of numbers, letters, pages, dates, or codes. Do not use a hyphen or the words "from/between" with an en dash range.

- Incorrect: `numbers between 1 - 5` or `pages 100 - 107`
- Correct: `numbers 1--5` or `pages 100--107`

`IBM-Format-67` | **warning** | Source: IBM Style p126
Do not use em dashes in technical information. Use commas, parentheses, or a colon instead. Em dashes are acceptable in marketing content.

- Incorrect: `Security, reliability, and availability---these are priorities for an enterprise system.`
- Correct: `Security, reliability, scalability, and availability are priorities for an enterprise system.`
- Incorrect: `If you make a mistake---for example, a typographical error---you can correct it easily.`
- Correct: `If you make a mistake (for example, a typographical error), you can correct it easily.`

## Punctuation - Ellipses

`IBM-Format-68` | **warning** | Source: IBM Style p127
Avoid using ellipses in text in most cases. An ellipsis indicates a pause or omission and can make reading and translation difficult. Write in complete phrases instead.

- Incorrect: `The server will start the process... and then you can continue.`
- Correct: `The server starts the process, and then you can continue.`

`IBM-Format-69` | **suggestion** | Source: IBM Style p128
When you must use an ellipsis, insert one space before and one space after the ellipsis. If a punctuation mark follows the ellipsis, do not insert a space between them. Do not insert a period after an ellipsis at the end of a sentence.

- Incorrect: `Plan for startup costs ...and expect the unexpected.`
- Correct: `Plan for startup costs ... and expect the unexpected.`

## Punctuation - Exclamation points

`IBM-Format-70` | **warning** | Source: IBM Style p128
Use exclamation points sparingly and only positively. Do not use them to convey urgency or emphasis in technical documentation. Avoid expressions of enthusiasm such as "Congratulations!" in product interfaces. Use a meaningful note label instead.

- Incorrect: `Complete this step first!` or `You must change the default settings!`
- Correct: `You must complete this step first.` or `**Important:** You must change the default settings.`

## Punctuation - Hyphens

`IBM-Format-71` | **warning** | Source: IBM Style p129-130
Hyphenate compound adjectives and adverbs before a noun if readers might misinterpret the term. Do not hyphenate after an adverb ending in -ly. When a compound adjective follows a noun, the hyphen can generally be omitted.

- Incorrect: `data driven businesses` or `fully-qualified path`
- Correct: `data-driven businesses` or `fully qualified path`
- Correct (after noun): `Today's businesses are increasingly data driven.`

`IBM-Format-72` | **warning** | Source: IBM Style p130-131
When hyphenated compounds in a series share the same first or last word, repeat the common word in each compound. Do not use suspended hyphens (omitting the shared word).

- Incorrect: `F-, U-, and V-mode files`
- Correct: `F-mode, U-mode, and V-mode files`

`IBM-Format-73` | **suggestion** | Source: IBM Style p107
In most cases, do not use a hyphen to connect a prefix to a root word. Hyphenate when distinguishing from a homonym (re-cover vs recover), when the root word is capitalized or a numeral (pre-2000), or when identical letters would be adjacent (anti-intellectual, co-opt).

- Incorrect: `pre-defined` or `non-compliant`
- Correct: `predefined` or `noncompliant`
- Correct (exception): `re-create` (to distinguish from "recreate")

## Punctuation - Parentheses

`IBM-Format-74` | **warning** | Source: IBM Style p132
Avoid using parentheses in general text because parenthetical text is decreased in importance. Rewrite the text or use other punctuation instead. If parenthetical text is not a complete sentence, do not capitalize the first word or insert a period inside the parentheses.

- Incorrect: `The fan (and the enclosure) are optional.`
- Correct: `The fan and the enclosure are optional.`
- Incorrect: `Install the bracket (Included in the kit).`
- Correct: `Install the bracket (included in the kit).`

`IBM-Format-75` | **warning** | Source: IBM Style p133
Do not use parentheses with the letter "s" to indicate that a noun can be singular or plural. Use the plural form or the phrase "one or more" instead.

- Incorrect: `Select the item(s) from the list.`
- Correct: `Select the items from the list.` or `Select one or more items from the list.`

## Punctuation - Periods

`IBM-Format-76` | **warning** | Source: IBM Style p133-134
Use a period at the end of a sentence. Insert only one space after a period. Do not end a heading or title with a period. Omit periods in uppercase abbreviations (EST, ID, US) and for units of measurement (bps, rpm, in.) unless they can be confused with words.

- Incorrect: `Creating test cases.` (as a heading)
- Correct: `Creating test cases` (as a heading)
- Incorrect: `E.S.T., I.D.`
- Correct: `EST, ID`

`IBM-Format-77` | **warning** | Source: IBM Style p135
In periods for lists: if list items are complete sentences, end each with a period. If list items are sentence fragments, do not include any end punctuation. If a list mixes fragments followed by complete sentences, include periods after all items.

- Incorrect:
  ```
  * Remove the cover
  * Remove the adapter.
  * Replace the adapter
  ```
- Correct (all complete sentences):
  ```
  * Remove the cover.
  * Remove the adapter.
  * Replace the adapter.
  ```
- Correct (all fragments):
  ```
  * Background patterns and images
  * Font styles and colors
  * Layout options
  ```

## Punctuation - Quotation marks

`IBM-Format-78` | **warning** | Source: IBM Style p136-138
Use double quotation marks for quotations, words used in a special sense, citations with sentence-style capitalization, and hardware label names. Use single quotation marks for quotations inside double quotation marks, code syntax requiring them, and hexadecimal numbers. Do not use quotation marks for emphasis; use italic font instead.

- Incorrect: `The service processor is also referred to as the 'baseboard management controller.'`
- Correct: `The service processor is also referred to as the _baseboard management controller_.`

`IBM-Format-79` | **warning** | Source: IBM Style p138
Place a punctuation mark inside the closing quotation mark if it is part of the quotation; otherwise place it outside. Use only one period, question mark, or exclamation point to end a sentence that includes a quotation.

- Incorrect: `She said, "You meet all the requirements for promotion.".`
- Correct: `She said, "You meet all the requirements for promotion."`
- Correct (question not part of quote): `Did Paul use the word "medium" or "media"?`

## Punctuation - Semicolons

`IBM-Format-80` | **warning** | Source: IBM Style p139
Use a semicolon between independent clauses that are not connected by a coordinating conjunction or that are connected by a conjunctive adverb (however, therefore, instead). Do not join independent clauses with "then" unless you add a semicolon or coordinating conjunction.

- Incorrect: `Click **Start** then select a program.`
- Correct: `Click **Start**; then select a program.`
- Correct: `This product is sold worldwide; however, the US market remains a major focus.`

`IBM-Format-81` | **suggestion** | Source: IBM Style p139
Use a semicolon between items in a series when the items contain internal punctuation (commas).

- Incorrect: `Save the executable file, run.exe, the readme file, rm.txt, and the image for the splash screen, screen.jpg.`
- Correct: `Save the executable file, run.exe; the readme file, rm.txt; and the image for the splash screen, screen.jpg.`

## Punctuation - Slashes

`IBM-Format-82` | **warning** | Source: IBM Style p140
Do not use forward slashes in general text because they are ambiguous. A slash can mean "and," "of," or "or." Rewrite the text using the appropriate word. Exceptions: industry-standard terms (I/O, client/server, read/write) and "per" constructs (visitors/yr) in space-limited contexts.

- Incorrect: `The meeting has a scheduled tea/coffee break.`
- Correct: `The meeting has a scheduled tea and coffee break.`
- Incorrect: `Connect your printer and/or scanner to the computer.`
- Correct: `Connect your printer, scanner, or both to the computer.`

`IBM-Format-83` | **warning** | Source: IBM Style p140
Do not insert a space before or after a forward slash or backslash. Do not use slashes in dates.

- Incorrect: `input / output` or `10/03/2019`
- Correct: `input/output` or `3 October 2019`

## Numbers - Numerals versus words

`IBM-Format-84` | **warning** | Source: IBM Style p157
In general, use numerals to represent all numbers, however large or small. For numbers below 10, it is alternatively acceptable to use words, but be consistent within a publication.

- Incorrect (inconsistent): `The system has five tape drives and 12 disk drives.`
- Correct (numerals): `The system has 5 tape drives and 12 disk drives.`
- Correct (words for small, numerals for large): `The system has five tape drives and 12 disk drives.` (if consistently applied)

`IBM-Format-85` | **warning** | Source: IBM Style p158
In technical documentation, spell out a number that occurs at the beginning of a sentence, or rewrite the sentence so the number does not come first.

- Incorrect: `32 files were processed.`
- Correct: `Thirty-two files were processed.` or `The system processed 32 files.`

`IBM-Format-86` | **warning** | Source: IBM Style p152
Use a comma to separate groups of three numerals in numbers of four or more digits. Omit commas in part numbers, serial numbers, addresses, and in user-entered values where commas would cause an error.

- Incorrect: `The program contains 1115 lines of code.`
- Correct: `The program contains 1,115 lines of code.`
- Incorrect: `Order replacement part number 2,924,563.`
- Correct: `Order replacement part number 2924563.`

`IBM-Format-87` | **warning** | Source: IBM Style p152
Use a period on the line (.), not a raised dot, as a decimal separator. Put a 0 in front of the decimal separator when the value is less than 1.

- Incorrect: `Be sure to maintain a 6 mm (.25 in.) distance.`
- Correct: `Be sure to maintain a 6 mm (0.25 in.) distance.`

`IBM-Format-88` | **suggestion** | Source: IBM Style p153
Whenever possible, use decimal numbers instead of fractions to represent fractional parts of units. If a fraction is necessary, use a hyphen between a whole number and a numeric fraction (5-1/6). When spelling out fractions, hyphenate them (three-fifths, one-half).

- Incorrect: `1 1/2`
- Correct: `1.5` or `5-1/6` (when fractions are required)
- Correct (spelled out): `three-fifths` or `five and one-sixth`

`IBM-Format-89` | **warning** | Source: IBM Style p153
When writing a percentage, always use a numeral with the percent sign (%). Do not write out "percent" or spell out the number. Do not insert a space between the numeral and the percent sign.

- Incorrect: `We debugged fifty percent of the modules.` or `We debugged 50 percent of the modules.`
- Correct: `We debugged 50% of the modules.`

`IBM-Format-90` | **warning** | Source: IBM Style p153
Always use numerals and a colon to express ratios. Do not insert a space before or after the colon in a ratio.

- Incorrect: `a ratio of three to two` or `a ratio of 3 : 2`
- Correct: `a ratio of 3:2`

`IBM-Format-91` | **warning** | Source: IBM Style p154
Use an en dash without spaces to indicate a range of numbers. Include the unit of measurement only after the second number in the range. For positive numbers in ranges, always use numerals even when both values are less than 10.

- Incorrect: `50 - 100` or `16 MB--20 MB`
- Correct: `50--100` or `16--20 MB`
- Incorrect: `two--four`
- Correct: `2--4`

`IBM-Format-92` | **suggestion** | Source: IBM Style p156
When rounding numbers, use an appropriate number of decimal places for the required degree of precision. Be consistent in your rounding method. When converting units, express the result with similar precision to the original.

- Incorrect: `The computer weighs approximately 15 kg (33.069 lb).`
- Correct: `The computer weighs approximately 15 kg (33 lb).`

`IBM-Format-93` | **suggestion** | Source: IBM Style p153
Form the plural of numerals and numbers expressed as words by adding s alone, without an apostrophe.

- Incorrect: `the 1980's` or `the field is filled with zero's`
- Correct: `the 1980s` or `the field is filled with zeros`

`IBM-Format-94` | **warning** | Source: IBM Style p148
Use "from...through" (not "from...to" or "between...and") for date ranges in full form. For abbreviated date ranges, use an en dash with no spaces. Do not use the word "from" with an en dash range.

- Incorrect: `from 9 October to 12 October 2021` or `from 9--12 October`
- Correct: `from 9 October through 12 October 2021` or `9--12 October 2021`

`IBM-Format-95` | **warning** | Source: IBM Style p149
For durations where the smaller unit is less than 10, include a leading zero to eliminate confusion. If the duration has only one time unit, do not include a leading zero.

- Incorrect: `1 h 2 mins` or `02 seconds`
- Correct: `1 h 02 min` or `2 seconds`

`IBM-Format-96` | **warning** | Source: IBM Style p161-162
Show measurements in SI units first, followed by US customary units in parentheses to a similar degree of precision. Do not abbreviate a unit of measurement in general text if no numeric value is associated with it. The abbreviation for a unit of measurement is both singular and plural.

- Incorrect: `Record the size of the package in mm.`
- Correct: `Record the size of the package in millimeters.`
- Correct (with value): `The unit weighs 48.2 kg (106.3 lb).`

`IBM-Format-97` | **suggestion** | Source: IBM Style p164-165
Leave a space between the number and the SI prefix, but not between the prefix and the unit of measurement. Do not use SI prefixes alone or with spelled-out units. Do not combine prefixes.

- Incorrect: `600MHz` or `2 dhours` or `7 dcm`
- Correct: `600 MHz` or `12 minutes` or `7 mm`

`IBM-Format-98` | **suggestion** | Source: IBM Style p158
Leave a space before and after operational symbols (+, -, ×, ÷, =, <, >) in mathematical equations. Do not insert a space around the forward slash used for division, or between a parenthesis and its contents. Use the multiplication sign (×) rather than the letter x.

- Incorrect: `DIDOCS = A * B` or `A+B=C`
- Correct: `DIDOCS = A × B` or `A + B = C`


---

## Punctuation and symbols

`IBM-Format-99` | **suggestion** | Source: IBM Style p117-118
When referring to an individual punctuation mark or special character, do not use its symbol alone. Use the name alone, or use the name followed by the symbol in parentheses. Include the symbol in parentheses only when the mark is not well known or when the symbol improves clarity. For standard marks like comma or period, do not include the symbol as it clutters the text.

`IBM-Format-100` | **warning** | Source: IBM Style p118
Do not use symbols instead of words in general text. Write "and" not "&", write "number" not "#", write "minus" not "-" (as a word substitute). Exceptions: ampersand in proper nouns (H&R Block), common abbreviations (R&D), number sign (#) in marketing rankings, and percent sign (%) with percentage values.

`IBM-Format-101` | **warning** | Source: IBM Style p118
When writing about a user interface, do not include a punctuation mark (such as a colon or ellipsis) that is part of an interface element label unless its omission causes confusion or you are using a tool that extracts the label verbatim. Write "Click **Save As** and type a file name" not "Click **Save As...** and type a file name."

`IBM-Format-102` | **suggestion** | Source: IBM Style p118-119
To avoid visual ambiguity when referring to braces, brackets, and parentheses in text, use commas instead of the actual brace/bracket/parenthesis characters to separate such characters from surrounding text. Write "If you do not include the required parentheses, ( ), an error occurs" not "If you do not include the required parentheses (( )), an error occurs."

`IBM-Format-103` | **suggestion** | Source: IBM Style p119
When listing a series of punctuation marks or special characters: introduce with a complete sentence ending in a colon, place on the following line, separate each item with a space, do not enclose in parentheses, do not separate with commas, do not include coordinating conjunctions between items, do not end with a period, and if the series includes a range use an en dash without spaces.

`IBM-Format-104` | **suggestion** | Source: IBM Style p119
When sorting a series of characters, list numeric characters first, then alphabetic characters (uppercase then lowercase), then other characters in ASCII sort order unless the context or tool dictates otherwise.

`IBM-Format-105` | **suggestion** | Source: IBM Style p119-120
Use standard names for punctuation marks and special characters. Specifically: use "asterisk" not "star"; use "braces" not "curly brackets"; use "brackets" not "square brackets"; use "exclamation point" not "exclamation mark" or "bang"; use "forward slash" not "slash," "virgule," or "solidus"; use "parentheses" not "brackets" (in US English); use "period" not "full stop"; use "number sign" not "hash sign" (use "hash sign" only for social media hashtags); use "underscore" (when it is a character use "underline").

## Colons (additional sub-rules)

`IBM-Format-106` | **suggestion** | Source: IBM Style p121
Use a colon after a note label (Important, Tip, Note, etc.). Use a colon between two independent clauses when the second clause amplifies, elaborates on, or shows a close relationship to the first clause. Example: "Plan the configuration carefully: the initial settings are difficult to change after you add user accounts."

`IBM-Format-107` | **warning** | Source: IBM Style p121
Do not insert a space before a colon; insert exactly one space after a colon.

`IBM-Format-108` | **warning** | Source: IBM Style p122
Use a colon or a period after the introduction to a figure or table. Use a colon if the introduction immediately leads in to the item; use a period if the introduction is more descriptive or is interrupted by an intervening sentence. Be consistent within your information set.

## Commas (additional sub-rules)

`IBM-Format-109` | **suggestion** | Source: IBM Style p124
Present items in a series in a meaningful order (alphabetically, numerically, or chronologically) rather than in random order.

`IBM-Format-110` | **warning** | Source: IBM Style p124
Do not add commas or conjunctions between items in a series of special characters. Write "# & . ^ ~" not "#, &, ., ^, and ~."

## Dashes (additional sub-rules)

`IBM-Format-111` | **suggestion** | Source: IBM Style p125-126
When a number range is part of a compound adjective, hyphenate the number and unit, and use a preposition ("through") if clearer. You can omit the unit from the first compound. Write "a 1-character through 8-character field" not "a 1-character-through-8-character field." Alternatively: "a 1- through 8-character field."

## Ellipses (additional sub-rules)

`IBM-Format-112` | **suggestion** | Source: IBM Style p127
You can use an ellipsis in an example or quotation to convey the information without presenting the entire text. However, do not use ellipses at the beginning or end of a direct quotation; start and end quotations with words, even when the text is truncated.

`IBM-Format-113` | **warning** | Source: IBM Style p127-128
When writing about a user interface, do not include ellipses that are part of an interface element label (such as "Save As...") unless omitting the ellipsis causes confusion or a tool extracts the label verbatim. Write "Click **Save As**" not "Click **Save As...**". Similarly, if a UI message contains an ellipsis (e.g., "Generating report ..."), do not include the ellipsis in documentation: write "a `Generating report` message appears."

`IBM-Format-114` | **suggestion** | Source: IBM Style p128
For ellipses in user interfaces, apply the spacing that the interface design guidelines for the product specify, or be consistent with existing instances in the interface. If you must type an ellipsis manually, do not insert spaces between the periods. Keep all periods in an ellipsis together on one line (do not allow line breaks within the ellipsis).

## Exclamation points (additional sub-rules)

`IBM-Format-115` | **suggestion** | Source: IBM Style p128-129
For emails or in-product onboarding, you can use an exclamation point where positivity sets the tone (e.g., "Welcome, Marie!"). Even so, use exclamation points sparingly and only one at a time. Never use multiple exclamation points.

## Hyphens (additional sub-rules)

`IBM-Format-116` | **warning** | Source: IBM Style p130
Hyphenate all the words that function as the compound adjective before the noun, including multi-word compounds like "state-of-the-art technology" and "multiple-phase-commit transactions."

`IBM-Format-117` | **warning** | Source: IBM Style p130
Hyphenate the prefix to a hyphenated compound, e.g., "non-case-sensitive languages."

`IBM-Format-118` | **warning** | Source: IBM Style p131
Use hyphens with numbers in specific situations: (a) when spelling out fractions (three-fourths, two-sixths); (b) when spelling out numbers 21 through 99 (twenty-four, eighty-seven); (c) when a number + spelled-out unit of measurement forms a compound modifier before a noun (an 8-foot clearance, a 32-bit operating system), but do not hyphenate when the unit is an abbreviation (a 1 GB memory module, an 8 ft clearance); (d) between a whole number and a numeric fraction (a 5-1/4 inch clearance).

## Parentheses (additional sub-rules)

`IBM-Format-119` | **suggestion** | Source: IBM Style p132
Use parentheses to identify abbreviations, symbols, and measurements. When writing out the name of an abbreviation, punctuation mark, or special character, enclose the abbreviation, mark, or character in parentheses following the text. When providing a measurement, include an equivalent value from an alternative system in parentheses. Example: "One rack unit is 44.45 mm (1.75 in.) high."

`IBM-Format-120` | **warning** | Source: IBM Style p132-133
If the parenthetical text is a complete sentence embedded within another sentence, do not capitalize the first word and do not insert a period inside the parentheses. If the parenthetical sentence is a separate standalone sentence, capitalize the first word and insert the period inside the parentheses. Example (embedded): "You cannot include punctuation marks in the name (you are prompted to remove punctuation marks if you include them)." Example (standalone): "You cannot include punctuation marks in the name. (You are prompted to remove punctuation marks if you include them.)"

`IBM-Format-121` | **suggestion** | Source: IBM Style p133
Do not use parentheses to convey two types of information in the same sentence. Separate the information. Write "The range is 12 - 750; the default is 500" not "The range (default) is 12 - 750 (500)."

`IBM-Format-122` | **warning** | Source: IBM Style p133
Do not use parentheses to abridge text by combining options into a single term with a prefix in parentheses. Write out both parameter options in full. Write "Set the ABRIDGED or UNABRIDGED option" not "Set the (UN)ABRIDGED option."

## Periods (additional sub-rules)

`IBM-Format-123` | **suggestion** | Source: IBM Style p134
Include periods in abbreviations for social titles (Dr., Ms., Jr.) but omit periods in abbreviations for academic degrees (BA, MA, PhD).

`IBM-Format-124` | **warning** | Source: IBM Style p134
If an abbreviation that requires a period occurs at the end of a sentence, do not include a second period. Example: "In American system units, the dimensions are 4 in. x 6 in. x 12 in." (single period at end, not double).

`IBM-Format-125` | **warning** | Source: IBM Style p134
Include a period before a file name extension. Assume that the period in a file name extension (such as .exe) is pronounced as "dot," and use the indefinite article "a" accordingly. Write "Save your notes in a .txt file."

`IBM-Format-126` | **suggestion** | Source: IBM Style p134
In books, use a period in titles for chapters and appendixes. Insert the period after the name of the entity and the identifying number or letter, and before the descriptive name. Example: "Chapter 1. Introduction" or "Appendix A. Performance considerations."

`IBM-Format-127` | **warning** | Source: IBM Style p136
Use a period (on the line), not a raised dot, as a decimal separator, unless the comma is a legal requirement in the country for which you are writing. Write "The clearance is 4.6 cm (1.8 in.)" not "The clearance is 4,6 cm (1,8 in.)."

## Quotation marks (additional sub-rules)

`IBM-Format-128` | **suggestion** | Source: IBM Style p136-137
When referring to quotation marks, do not use the term "quotes" or "quote marks." Use the term "quotation mark" only as a verb (to "quote" someone), and use "quotation" as the noun. Specify "double quotation marks" or "single quotation marks." To refer to the position of the characters, use "opening" and "closing" (not "left" and "right").

`IBM-Format-129` | **warning** | Source: IBM Style p137
Use double quotation marks for: (a) quotations, (b) words used in a special sense (sparingly -- only if no other word clearly expresses the meaning), (c) citations with sentence-style capitalization that have no other highlighting, (d) hardware label names, and (e) interface elements with sentence-style capitalization that need to be distinguished from surrounding text.

`IBM-Format-130` | **warning** | Source: IBM Style p137-138
Use single quotation marks for: (a) quotations inside double quotation marks, (b) code examples and programming elements that require single quotation marks in syntax, and (c) hexadecimal numbers (e.g., X'C1', X'14').

`IBM-Format-131` | **suggestion** | Source: IBM Style p138-139
Use curly quotation marks instead of straight quotation marks in general text where possible. When writing code samples, code syntax, hexadecimal numbers, or hypertext links, always use straight quotation marks. Check the published output to verify that characters render properly, as some authoring tools auto-convert straight to curly quotes ("smart quotes").

## Semicolons (additional sub-rules)

`IBM-Format-132` | **suggestion** | Source: IBM Style p139
If a sentence is complex, difficult to read, or longer than 32 words, consider rewriting it, separating it into multiple sentences, or presenting its contents in a vertical list rather than using semicolons.

## Slashes (additional sub-rules)

`IBM-Format-133` | **warning** | Source: IBM Style p140
Do not use slashes, tabs, or spaces to arrange tabular information in running text. Use a proper table element instead.

`IBM-Format-134` | **warning** | Source: IBM Style p140-141
Use a forward slash (/) as an operational symbol for division in mathematical equations. Do not insert a space before or after the forward slash when used for division. Example: "(a + b)/(c + d) = -5."

`IBM-Format-135` | **suggestion** | Source: IBM Style p141
When referring to a subdirectory using a full path name, use a forward slash (/) or backslash (\) according to the convention of the operating system. If information applies to multiple operating systems, be consistent and describe the convention. If a path does not fit on one line, end the first line after an existing slash and continue on the next line. Do not add a hyphen to indicate a break in a path.

`IBM-Format-136` | **suggestion** | Source: IBM Style p141
For web addresses: if the protocol is HTTP, you can typically omit "http://" since most browsers default to HTTP. However, some tools convert addresses into live links and require the full address including the protocol. If the protocol is not HTTP (e.g., "ftp://"), always include the protocol.

---

## Currency

`IBM-Format-137` | **warning** | Source: IBM Style p142-143
When content is domestic-only or uses local currency symbols, use the symbol or abbreviation commonly used in the target country (e.g., $ in Canada, GBP in UK). Always include a currency symbol or abbreviation when specifying a monetary value in general text. Never omit a currency identifier.

`IBM-Format-138` | **suggestion** | Source: IBM Style p143
When using a currency symbol (such as $ or GBP), a letter multiplier (K for thousand, M for million) is allowed in space-limited contexts (UIs, mobile apps). In such cases, do not insert a space between the number and the multiplier (e.g., "GBP4K" not "GBP 4 K").

## Dates

`IBM-Format-139` | **suggestion** | Source: IBM Style p144
Localize dates in product UIs using the user's locale preferences. For static text such as product documentation, use the "day Month year" format (e.g., "14 July 2020 10:30 PM").

`IBM-Format-140` | **suggestion** | Source: IBM Style p144
An all-numeric date (YYYY-MM-DD per ISO 8601) is allowed in space-constrained contexts such as tables or UIs when all dates in a column are numeric. The format must be described in the column header or a legend.

`IBM-Format-141` | **suggestion** | Source: IBM Style p145
When referring to names of centuries, use ordinal numerals (e.g., "the 21st century" not "the twenty-first century").

## Time

`IBM-Format-142` | **warning** | Source: IBM Style p145
In general text, do not abbreviate time units (seconds, minutes, hours, days, weeks, months, years) unless a numeric value is associated. You may abbreviate units of time and use a slash for "per" only in space-limited contexts (tables, diagrams), e.g., "10 h/d". Supported abbreviations: s, min, h, d, wk, mo, yr. Do not add "s" to indicate plural in abbreviations (e.g., "2 h 24 min 30 s" not "2 hrs 24 mins 30 s").

`IBM-Format-143` | **suggestion** | Source: IBM Style p146
Use specific conventions for quarters, halves, and fiscal years: abbreviate quarters as "3Q" (numeral then uppercase Q, no space), halves as "1H" (numeral then uppercase H), include the year separated by a space ("2H 2021"). For fiscal year, use "FY" then a space then the 4-digit year ("FY 2021" not "FY21").

`IBM-Format-144` | **warning** | Source: IBM Style p146
Do not mix 12-hour and 24-hour notation in the same information. When expressing times, use either 12-hour or 24-hour notation consistently. When times include seconds, use 24-hour notation.

`IBM-Format-145` | **suggestion** | Source: IBM Style p147
Do not use zeros for on-the-hour times in 12-hour format unless part of a range that includes minutes. For example, "The meeting is at 2 PM" not "The meeting is at 2:00 PM." However, "from 2:00 PM to 2:30 PM" is correct because the range includes minutes.

`IBM-Format-146` | **suggestion** | Source: IBM Style p147
In 24-hour format, do not show seconds with whole hours unless other times in the same context include seconds (e.g., "13:00" is correct, but if showing "13:00:00" alongside "13:15:22", include seconds on both). Write hours, minutes, and seconds each with two digits. Fractions of a second can be added after a decimal separator.

`IBM-Format-147` | **suggestion** | Source: IBM Style p148
When a date range includes non-contiguous spans, repeat the month/year in each part and use en dashes for each sub-range (e.g., "8-10 November 2021 and 16-17 November 2021" is correct).

`IBM-Format-148` | **warning** | Source: IBM Style p149
For time ranges, use "from" and "to" (not "between...and"). Include AM/PM on both parts of a 12-hour range. For abbreviated time ranges, use an en dash without spaces and do not use "from" with an en dash. This time-range-specific guidance complements the date-range rules in IBM-Format-13 and IBM-Format-94.

## Numbers

`IBM-Format-149` | **warning** | Source: IBM Style p150-151
Do not abbreviate a number to a letter such as "K" for thousand or "M" for million in general text. Use letters only as prefixes to units of measurement (e.g., "KB" for kilobytes). Spell out "thousand" or "million" or write the full numeral. Exception: uppercase letter multipliers (K, M) are allowed in space-limited UIs without a space ("100K visitors/yr", "$4M").

`IBM-Format-150` | **suggestion** | Source: IBM Style p151
Align a column of numbers on the decimal separator. Right-align integers. Align times on colons. These column-alignment rules help readers scan numeric tables.

`IBM-Format-151` | **warning** | Source: IBM Style p151-152
Explicitly identify the base (radix) of non-decimal numbers (binary, hexadecimal, octal). Use programming notation (X'CA', 0x10AF) or the word "hex" only when representing a specific value. Do not use commas or spaces in octal or hexadecimal numbers. For binary values, leave a space between groups of four digits. When mixing decimal and non-decimal numbers, explicitly state the base of both.

`IBM-Format-152` | **suggestion** | Source: IBM Style p152
Form the name of a complement by adding an apostrophe and "s" to the spelled-out number (e.g., "the two's complement", "the ten's complement").

`IBM-Format-153` | **suggestion** | Source: IBM Style p153
Refer to whole-number positions as "units position," "tens position," "hundreds position," etc. Refer to fractional positions as "tenths position," "hundredths position," etc.

`IBM-Format-154` | **warning** | Source: IBM Style p153
Use a hyphen when spelling out numbers 21 through 99, regardless of part of speech (e.g., "twenty-four", "three hundred eighty-seven").

## Ranges

`IBM-Format-155` | **warning** | Source: IBM Style p155
When either or both numbers in a range are negative, use the word "to" instead of an en dash to avoid confusion between the en dash and the minus sign (e.g., "-40 degrees C to -60 degrees C" not "-40 degrees C--60 degrees C").

`IBM-Format-156` | **suggestion** | Source: IBM Style p155-156
If one or both values in a range include mathematical symbols, use "from" and "to" to express the range and use parentheses to clarify which value is being modified (e.g., "from n to n + 1" not "n - n + 1"). Also: in compound-adjective ranges, hyphenate only the number-unit compounds, not the entire range (e.g., "a 1-character through 8-character field" not "a 1-character-through-8-character field"). You can omit the unit from the first compound.

`IBM-Format-157` | **suggestion** | Source: IBM Style p155-156
Use the >= symbol to express "greater than or equal to" a value and <= for "less than or equal to." In many cases, replace these symbols with phrases like "a minimum of" / "a maximum of" or use a heading such as "Minimum requirements" / "Maximum requirements" to provide context.

## Fractions and words for numbers

`IBM-Format-158` | **warning** | Source: IBM Style p157
Generally write fractions as words in main text; use numerals in measurements, tables, and equations. Write out a fraction at the start of a sentence or rewrite to avoid starting with it. Numeric fractions use a forward slash (e.g., "1/4"). Spelled-out fractions are hyphenated in noun, adjective, and adverb form except when the second element is already hyphenated (e.g., "three-fifths" but "five-sixteenths").

`IBM-Format-159` | **warning** | Source: IBM Style p157-158
Use words for the first number when two numbers are adjacent to avoid confusion (e.g., "Twenty-three 4-person teams" not "23 4-person teams"). When a number might be mistaken for a letter (0 vs O, 1 vs l), write the numeral followed by the word in parentheses: "0 (zero)", "1 (one)". For large numbers, you can use "million", "billion", "trillion" as words (e.g., "about 8 million") using US definitions (one billion = one thousand million).

## Mathematical equations

`IBM-Format-160` | **warning** | Source: IBM Style p158-159
In mathematical equations: do not use variable names as shorthand for words; do not use a raised dot for multiplication; do not use an asterisk for multiplication (except in programming examples); use superscripts for exponents (or ** if superscripts are unavailable); put equations on separate lines when referenced or hard to read inline.

## Phone numbers

`IBM-Format-161` | **suggestion** | Source: IBM Style p159-160
For US/Canada/NANP phone numbers, use hyphens (not parentheses) to separate groups: "958-555-0123" not "(958) 555-0123". For UK numbers, use parentheses around the area code and spaces between groups: "(020) 7946 0123". For alphanumeric numbers, show the numeric equivalent in parentheses: "1-800-555-1234 (1-800-555-1234)".

`IBM-Format-162` | **suggestion** | Source: IBM Style p160
For international phone numbers, use "+CC" format (country code preceded by +). Insert spaces between country code, area code, and line number. If the line number exceeds five digits, split into two groups. Do not include the leading 0 of an area code in international format. If both national and international forms are needed, show them separately. Examples: "+1 958 555 0123", "+44 114 496 0123".

`IBM-Format-163` | **warning** | Source: IBM Style p160
Always use designated fictitious phone numbers in examples. For US: use the 555 prefix or area codes 958/959. For UK: use line numbers 496 0xxx, area code 01632, London 020 7946 0xxx, mobile 07700 900xxx, freephone 0808 157 0xxx, premium 0909 879 0xxx. Never use real phone numbers in documentation examples.

## Measurements

`IBM-Format-164` | **suggestion** | Source: IBM Style p161
Show unique design measurements in SI or US customary units only (not both), as appropriate. For example, "16 mm film", "19-inch standard rack", "8-line-per-inch spacing" are industry-standard terms that do not need dual units.

`IBM-Format-165` | **warning** | Source: IBM Style p161-162
When using a number with the spelled-out form of a unit of measurement as an adjective, use a hyphen between the number and the unit name (e.g., "12-meter cable", "8-foot clearance", "5.25-inch clearance"). Exception: do not hyphenate if the number is a fraction ("a 5-1/4 inch clearance").

`IBM-Format-166` | **suggestion** | Source: IBM Style p162
Minimize decimals by using smaller units of measurement (e.g., grams instead of kilograms, millimeters instead of meters). However, use consistent units of measure within a topic or section; do not mix centimeters and millimeters or grams and kilograms.

`IBM-Format-167` | **warning** | Source: IBM Style p162
Omit periods in abbreviations for units of measurement unless the abbreviation can be confused with a word (e.g., "in." has a period to distinguish from "in" the preposition; "bps, cm, kg, rpm, yd" do not).

`IBM-Format-168` | **warning** | Source: IBM Style p163
Do not use a single quotation mark (') for feet or a double quotation mark (") for inches. Use "ft" and "in." or spell out "feet" and "inches" (e.g., "3 ft 2 in. long" or "12 inches wide", not "3' 2\"" or "12\" wide").

`IBM-Format-169` | **warning** | Source: IBM Style p163
Use the multiplication sign (x, Unicode U+00D7) with a space on each side when showing two or three dimensions. Repeat the unit of measure after each dimension (e.g., "26 mm x 45 mm" and "4 in. x 6 in. x 12 in.", not "26 x 45 mm"). Avoid the letter "x" as a substitute.

`IBM-Format-170` | **suggestion** | Source: IBM Style p163
Place the plus-or-minus sign (+-) next to the tolerance value with no spaces (e.g., "50+-5 V DC", "76.0+-0.2 mm"). Show all values to a similar degree of precision.

`IBM-Format-171` | **suggestion** | Source: IBM Style p163
For dimension lines in artwork, show the measurement in SI units above (or to the left of) the dimension line and the US customary units in parentheses immediately below (or to the right of) the line. Where space is limited, both measurements can appear together on one side.

`IBM-Format-172` | **warning** | Source: IBM Style p164
Use the degree symbol for angles and temperatures with no space between the number and the degree symbol, and no space between the degree symbol and C or F (e.g., "100 degrees C (212 degrees F)", "Open the latch 90 degrees."). If the character set does not support the degree symbol, spell out "degrees Celsius" and "degrees Fahrenheit."

`IBM-Format-173` | **suggestion** | Source: IBM Style p165
Do not use SI multiplier prefixes with temperatures in degrees C; use kelvin (K) instead. Avoid combining SI multiplier prefixes with degrees Celsius (e.g., "13 M degrees C" is wrong). For very large or very small temperatures, express them in kelvin (e.g., "13 MK").

`IBM-Format-174` | **warning** | Source: IBM Style p165
Use the same unit of measurement consistently in a list of values, unless a very small/large number would result or a user expects a specific unit. If you must change units, be consistent within the set (e.g., all in GB, not mixing GB and MB).

`IBM-Format-175` | **suggestion** | Source: IBM Style p165
For a unit expressed as an exponential (e.g., square or cube), the multiplying prefix is part of the unit. For example, 1 km^2 = one square kilometer (1,000 m x 1,000 m), not 1,000 square meters.

`IBM-Format-176` | **warning** | Source: IBM Style p165-166
SI prefixes represent powers of 10 only, but IT documentation historically uses them for both powers of 2 and 10. Uppercase K = 1,024 (power of 2), lowercase k = 1,000 (power of 10). KB = 1,024 bytes, kB = 1,000 bytes. Use B (uppercase) for bytes and b (lowercase) for bits. The prefix for kilo is always lowercase k in SI.

`IBM-Format-177` | **suggestion** | Source: IBM Style p166
Use IEC 60027-2 prefixes (kibi/Ki, mebi/Mi, gibi/Gi, tebi/Ti, pebi/Pi, exbi/Ei, zebi/Zi, yobi/Yi) when referring to "power of 2" multipliers for bits and bytes, unless the product itself uses SI prefixes for this purpose. Be consistent and explain the usage to the reader if SI prefixes serve a dual purpose.

`IBM-Format-178` | **warning** | Source: IBM Style p166
In combination with a prefix, use uppercase B for bytes and lowercase b for bits (e.g., "KB" = kilobytes, "Kb" = kilobits). Prefixes are never used alone or with spelled-out units.

---

## Page numbers

`IBM-Format-179` | **suggestion** | Source: IBM Style p168
Use consecutive pagination excluding front matter. Use lowercase Roman numerals for front matter pages. Do not include page numbers on title pages, copyright pages, or blank pages. Exception for folio-by-chapter numbering in education material.

## Publication dates

`IBM-Format-180` | **suggestion** | Source: IBM Style p168
Use the standard date format (day Month year) when specifying a date on a publication cover or in publication metadata.

## List of figures and tables

`IBM-Format-181` | **suggestion** | Source: IBM Style p170-171
Include a list of figures or a list of tables when consistency with related publications requires it, when there is a large number of figures/tables, or when figures/tables are not always placed at the point where they are referenced. Use the title "Figures" or "Tables." Do not repeat the word "Figure" or "Table" in list entries. Use shortened captions for long captions.

## Headers and footers

`IBM-Format-182` | **suggestion** | Source: IBM Style p173
For headers: do not duplicate the chapter title; use the most meaningful text when multiple headings exist on a page; do not use headers when they change on every page; use headers throughout a publication, not just specific chapters; omit headers on part title pages, chapter title pages, and first pages of TOC/preface/appendix/notices/glossary/bibliography. For footers: include a copyright notice on any page equivalent to a chapter title; place the publication title on the left page and the chapter title on the right page.

## Examples

`IBM-Format-183` | **warning** | Source: IBM Style p175
Always use "for example" or "such as" to introduce inline examples; never use "for instance" or Latin abbreviations (e.g., i.e.). Punctuation rules: use a semicolon before "for example" and a comma after it when it introduces an independent clause; start a new sentence with "For example" and use a comma after it when the example sentence is independent. If the example is not an independent clause, use commas before and after "for example." For "such as," do not include a comma after it. If the phrase is in an inline list or series, use commas before and after "for example."

`IBM-Format-184` | **warning** | Source: IBM Style p176
Use a consistent approach for stand-alone examples (consistent indentation, consistent subheadings, standard tagging). Use a complete sentence to introduce a stand-alone example; do not start a sentence before and continue after the example. End the introductory sentence with a colon unless other sentences intervene (then use a period).

## Figure captions

`IBM-Format-185` | **warning** | Source: IBM Style p176-177
Three types of figure caption text: (1) Fragment -- less than a complete sentence, sentence-style capitalization, no article at start, no period at end; (2) Complete sentence -- sentence-style capitalization with period; (3) Combined fragment and complete sentence -- fragment first, then period, then complete sentences. Do not include the word "figure," "table," or "chart" in caption text. Use a colon to separate a caption from a subcaption.

`IBM-Format-186` | **suggestion** | Source: IBM Style p177
When applying figure caption format manually, use italic font and insert a period between the figure number and the text.

## Figure references

`IBM-Format-187` | **warning** | Source: IBM Style p178
When a reference is not near a figure, include the word "figure" in italic text (emphasis, not link). If a document has both figures and tables labeled and numbered, include page numbers or hypertext links in cross-references. If page numbers or links cannot be provided, consider captioning all figures and tables together and numbering them in a single sequence. Enclose a subheading for a figure caption in parentheses and add it to the end of the caption text.

## Screen captures

`IBM-Format-188` | **suggestion** | Source: IBM Style p179
Screen captures are useful when they illustrate a complex UI, help users find small elements, provide accessibility alternatives, show results of steps, or orient readers without the UI in front of them. Screen captures are less successful when there are too many, when used inconsistently, when the UI is simple and needs no additional help, or when borders/highlighting are inappropriate. Consider translation ease, accuracy, and maintenance in future releases.

`IBM-Format-189` | **suggestion** | Source: IBM Style p179-180
Use captures of windows and other UI elements sparingly. Show UI elements exactly as they are displayed for most users. Keep captures in proportion to each other. Annotate screen captures where it helps the reader find a UI element. Note the UI actions required to duplicate the capture and share these details with translators and language testers.

## Glossaries

`IBM-Format-190` | **suggestion** | Source: IBM Style p180-181
Do not highlight a term in italic font merely because it appears in the glossary (only use italic if the term is being defined in context). Include abbreviations in the glossary. Use letter-by-letter alphabetization (not word-by-word). Do not capitalize terms unless proper nouns. Write definitions as dictionary-style fragments (not complete sentences). Do not index the glossary. Use the title "Glossary of terms and abbreviations" or "Glossary."

## Heading highlighting

`IBM-Format-191` | **warning** | Source: IBM Style p182
Ensure typographic style is consistent for each heading level. Use semantic tagging and style sheets (e.g., in structured authoring, use a title element not paragraph + bold tags). Apply consistent highlighting to all heading elements. Use bold monospace to highlight a command name in a heading.

## Heading numbering

`IBM-Format-192` | **suggestion** | Source: IBM Style p182
Generally do not number headings other than chapter titles. Where headings are numbered, do not use leading zeros. In education material, you can number headings of Unit, Module, or Exercise chapters and their next-highest level of subheadings, but do not number further subdivisions. Make the numbering style consistent.

## Heading punctuation

`IBM-Format-193` | **warning** | Source: IBM Style p182-183
Separate a heading from a subheading by using a colon (not dashes or parentheses). Begin the subheading with a capital letter, regardless of whether the heading uses sentence-style or headline-style capitalization. Consider whether a heading requires a subheading or can be written as a single heading.

## Heading wording

`IBM-Format-194` | **suggestion** | Source: IBM Style p183
If a heading is about a single item, use the singular form. If a heading is about a group of items, use the plural form. Specific examples: "Unpacking the system" (singular), "Deleting files" (plural when multiple files can be selected and deleted by a single action).

`IBM-Format-195` | **suggestion** | Source: IBM Style p183-184
If the subject is a functional overview, end the heading with "Introduction" or "Overview" rather than contriving a pseudo-task-oriented heading. Example: use "Installation overview" instead of "Learning about the installation process" or "Understanding text analytics."

`IBM-Format-196` | **suggestion** | Source: IBM Style p184
Use question-style headings sparingly and only when appropriate. Not appropriate for tasks, procedures, reference information, or concept explanations. Might be appropriate for tutorials, how-to documents, and video titles. Do not use closed-ended questions (yes/no answers) in headings.

## Semantic tagging

`IBM-Format-197` | **warning** | Source: IBM Style p184
Always use semantic tagging of your authoring tool to produce correct output. This ensures entities are highlighted consistently and improves translation. For example, use the appropriate UI control element (not bold tags) to highlight a UI control.

## Highlighting by element and style

`IBM-Format-198` | **suggestion** | Source: IBM Style p185-191
Comprehensive element-to-style mappings that extend IBM-Format-02:
- **No highlighting**: column names in text, database names, database table names, hardware button names, keyboard keys, storage areas, table names in text, tasks, trademarks, web addresses (URLs) that are not links.
- **Double quotation marks**: chapter titles and section titles, entries within a blog, references to industry standards, titles of webcasts/web conferences/online broadcasts, topic titles in documentation, hardware label names, words used in an unusual sense, quotations.
- **Angle brackets**: tags in markup languages.
- **Bold italic**: variables whose parent elements are already highlighted in bold.
- **Bold monospace**: registry variable names, script names, process names.
- **Monospace**: search or query terms, key-value pairs, values of command parameters/arguments, configuration parameters, environment variables, keywords, registry variables, user names (with default value usually underlined).
- **Italic**: words identified as words (metalinguistic references).
- **No highlighting if headline-style cap; double quotation marks if sentence-style cap**: titles of windows, dialog boxes, notebooks, panes, panels, portals, portlets, wizards.
- **Link highlighting**: default link highlighting for the authoring tool (typically blue underlined); use link highlighting instead of any other highlighting for linked citations.

---

## Highlighting (expanded)

`IBM-Format-199` | **suggestion** | Source: IBM Style p192-193
Use monospace for file extensions (.zip), key-value pairs (user_category = expert), properties (country = UK), search or query terms, and text that users type (including command parameters and arguments). These element-level details extend the general monospace guidance in IBM-Format-02.

`IBM-Format-200` | **suggestion** | Source: IBM Style p193
Use bold monospace for environment variable names, registry variables, configuration parameters, keywords, and user names when they appear as values in running text. This extends IBM-Format-02 which specifies bold monospace only for command names, utility names, and macro names.

`IBM-Format-201` | **warning** | Source: IBM Style p193
For cross-platform documentation, use the words "environment variable" rather than dollar signs ($) or percent signs (%) to reference environment variables.

## Definition lists

`IBM-Format-202` | **warning** | Source: IBM Style p194-195
Use a definition list (not a bulleted list with bold terms) to describe terms or explain concepts. Terms must be bold, capitalize the first letter unless it requires lowercase (e.g., a command/variable name). Definitions must capitalize the first letter and end with a period. Do not include the term in the definition. Be consistent: either all definitions are complete sentences or all are fragments within the same list.

## List formatting (expanded)

`IBM-Format-203` | **warning** | Source: IBM Style p196
Ordered lists require at least two items. You can have a single item in an unordered list only to match the format of other unordered lists in the same area.

`IBM-Format-204` | **suggestion** | Source: IBM Style p194
For nested numbered lists, use the following numbering scheme: first level uses Arabic numerals with period (1.), second level uses lowercase letters with period (a.), third level uses a distinct numbering scheme. Never nest numbered lists beyond three levels.

`IBM-Format-205` | **suggestion** | Source: IBM Style p193-194
When creating nested bulleted lists, ensure the bullet symbol for the first level is different from the bullet symbol for the second level.

## Alphabetization (expanded)

`IBM-Format-206` | **suggestion** | Source: IBM Style p197
Within a group of related terms: uppercase letters should be listed before lowercase. A two-word version should be listed before a hyphenated version, which in turn should be listed before a one-word version (e.g., "off line" before "off-line" before "offline"). Sort punctuation marks and special characters by Unicode sort sequence. Alphabetize names by surname. These rules extend IBM-Format-29.

## List punctuation (expanded)

`IBM-Format-207` | **warning** | Source: IBM Style p197-199
Do not use a comma or semicolon at the end of a list item. If a list item has two parts, do not use a hyphen or dash to separate them; use a definition list or a period/colon instead. Do not continue the lead-in sentence after the list. Do not use a conjunction at the beginning or end of a list item. These rules extend IBM-Format-27.

## Lead-in wording (expanded)

`IBM-Format-208` | **warning** | Source: IBM Style p199
Use a complete sentence to introduce a list (not a phrase). To avoid translation problems, use complete sentences rather than infinitive phrases. A lead-in sentence is optional when it follows a label or subheading that makes the list contents clear (e.g., "Before you begin", "Prerequisites", "Examples", "Restrictions"). You can use an imperative sentence to introduce a numbered list. These rules extend IBM-Format-28.

`IBM-Format-209` | **warning** | Source: IBM Style p199
Use a colon at the end of the lead-in sentence unless another sentence intervenes between the lead-in and the first list item, in which case use a period to end both the lead-in and the intervening sentence. Apply the same punctuation rules to nested list lead-ins.

## Messages (expanded)

`IBM-Format-210` | **warning** | Source: IBM Style p200-203
Detailed message writing rules: (a) Use full sentences with direct language; do not omit articles. (b) Use accurate and consistent spelling/capitalization for product names. (c) Use correct and legally approved product names (not abbreviations). (d) Avoid telling users to call support without first providing self-help steps. (e) Use stock phrases for commonly repeated text ("Contact the system administrator"). (f) Do not expose more security information than necessary. (g) Use "large/small" for size/dimensions and "high/low" for levels/numerical values. (h) Represent variable values using italic font (not angle brackets or underscores) in message documentation. (i) Never promise a future code fix. (j) Use passive voice when it helps avoid blaming the customer.

`IBM-Format-211` | **suggestion** | Source: IBM Style p203-204
When documenting that a message might appear, use the passive form "a message is displayed" (not "issued," "returned," or "will occur"). When the audience is developers, use programming-language-appropriate phrasing (Java: "an exception is thrown"; Python: "an exception is raised").

## Notes and notices (expanded)

`IBM-Format-212` | **warning** | Source: IBM Style p205
For Attention notices, use the **Attention** label (bold, followed by colon) on the same line as the notice text. In a procedure, place the Attention notice before the step it applies to. Do not use the word "warning" in an Attention notice label or text. This extends IBM-Format-33.

## Paragraphs (expanded)

`IBM-Format-213` | **suggestion** | Source: IBM Style p206
Omit paragraph indentation; set the first line flush left. This extends IBM-Format-07.

## Procedures (expanded)

`IBM-Format-214` | **suggestion** | Source: IBM Style p206-207
When breaking a long procedure into smaller sets, include a summary at the start that explains the overall goal or lists all required sets of steps. Each step in the supertask list is a link to the subtask procedure. This extends IBM-Format-39.

`IBM-Format-215` | **warning** | Source: IBM Style p207
Add prerequisite information in a separate section with a heading such as "Prerequisites" or "Before you begin," or group it with the procedure introduction. Do not describe a step that is part of the main procedure (e.g., logging in) in the prerequisite section. If a prerequisite step is complex and shared by multiple procedures, separate it into its own procedure and link to it.

`IBM-Format-216` | **suggestion** | Source: IBM Style p207-208
Introduce a procedure using one of: (a) a heading such as "Procedure," (b) a lead-in sentence with a colon, (c) a lead-in infinitive phrase with a colon, or (d) a combination of heading and lead-in. If an infinitive phrase is used, place a colon at the end. Translation consideration: prefer a lead-in sentence over an infinitive phrase. Be consistent in the method used throughout the documentation.

`IBM-Format-217` | **warning** | Source: IBM Style p208-209
If an ellipsis, colon, or other punctuation is part of an interface element label, do not include that punctuation in the description of the action (e.g., write "Click **Print**" not "Click **Print...**"). If the procedure includes code snippets, place the code in the step it applies to or after the last step with a labeled link. This extends IBM-Format-34.

`IBM-Format-218` | **suggestion** | Source: IBM Style p209
If it is necessary to provide an explanation in a step, do so in the same step after the imperative sentence, not in a new step. This extends IBM-Format-35.

`IBM-Format-219` | **warning** | Source: IBM Style p211
Do not include actions outside the procedure's scope in the final step. Direct users to subsequent procedures in a paragraph or link after the numbered list. Avoid using a statement at the end of a procedure that only informs the user the procedure is complete (e.g., "The adapter is now installed."). Instead, provide the next action or link. This extends IBM-Format-38.

## Tables (expanded)

`IBM-Format-220` | **suggestion** | Source: IBM Style p212
Arrange items in the first column of a table in a logical order (e.g., largest to smallest, alphabetical). If no logical order exists, use alphabetical order.

`IBM-Format-221` | **suggestion** | Source: IBM Style p213
Use column widths that are proportional to the amount of information the cells contain. Use a consistent format for all tables in the information unit (e.g., if some tables do not have horizontal rules, do not use horizontal rules in any tables).

`IBM-Format-222` | **suggestion** | Source: IBM Style p213
Avoid putting too much information into a single table; avoid horizontal scrolling. If possible, break large tables into separate tables. This extends IBM-Format-20.

`IBM-Format-223` | **suggestion** | Source: IBM Style p214
Ensure column headings are tagged in accordance with accessibility requirements. Center-align a column heading only if all body cells in that column have center-aligned content (e.g., checkmarks). Otherwise, left-align and bottom-align column headings. This extends IBM-Format-23.

`IBM-Format-224` | **warning** | Source: IBM Style p214-215
Table caption content types: (a) Fragment captions: sentence-style capitalization, do not start with a definite or indefinite article, no period at end. (b) Complete sentence captions: full punctuation. (c) Combined fragment + sentence captions: period after the fragment and after each sentence. Format recommendation: italic font for caption text, period between table number and caption text. Repeat captions on successive pages for long tables. This extends IBM-Format-21.

`IBM-Format-225` | **suggestion** | Source: IBM Style p215
Table numbers must be consecutive and consistent throughout content including appendixes. If a table splits across multiple parts, qualify as "(Part 1 of 3)." The separate parts must have the same caption text; if different caption text is needed, create separate tables. This is the table equivalent of IBM-Format-16 for figures.

`IBM-Format-226` | **suggestion** | Source: IBM Style p216
When a reference to a table is not near the table, use the word "table" in italic text. Include page numbers or hypertext links in cross-references. If using hypertext links for both figure and table references, consider captioning them all in a single sequence. Enclose a subheading for a table caption in parentheses at the end of the caption text. Use a period or colon after the introduction to a table, choosing whichever suits the context. This extends IBM-Format-25.

`IBM-Format-227` | **suggestion** | Source: IBM Style p216
Place a table as close as possible to the principal reference to it.

`IBM-Format-228` | **warning** | Source: IBM Style p178
When reference and figure are in the same topic and close together, use a text reference (e.g., "see the following figure"). When not close, create a link to the figure. When on a separate page or topic, link to the page/topic containing the figure.

`IBM-Format-229` | **suggestion** | Source: IBM Style p179-180
Do not translate or mirror screen captures; capture from national language versions of the product. Follow international design guidelines for graphics (cultural issues, file formats, text expansion). Obtain required permission before including screen captures of third-party product UIs.

`IBM-Format-230` | **suggestion** | Source: IBM Style p183
A gerund (e.g., "Deleting obsolete entries") implies the task is optional. An imperative (e.g., "Ensure prerequisite software is installed") implies the step is mandatory. Use imperative for subtask headings within a larger procedure.

`IBM-Format-231` | **warning** | Source: IBM Style p189
Do not use bold or all uppercase letters for textual emphasis. Use italic for emphasis, but do not overuse it. Bold and all-caps are reserved for specific element types, not general emphasis.

`IBM-Format-232` | **warning** | Source: IBM Style p189
Do not overuse double quotation marks for words used in an unusual sense. When possible, rewrite the sentence to use more precise language rather than relying on quotation marks.

`IBM-Format-233` | **suggestion** | Source: IBM Style p193
Arrange items in a logical order. If no better method exists, use alphabetical order. If grouping is not obvious, briefly explain how items were grouped. List your own organization's products first in hardware/software lists.

`IBM-Format-234` | **suggestion** | Source: IBM Style p196
To avoid translation problems, prefer complete sentences or noun phrases for list items rather than infinitive phrases or fragments that depend on the lead-in for grammatical completeness.

`IBM-Format-235` | **suggestion** | Source: IBM Style p209
If a procedure consists of only one step, present it as a sentence or short paragraph; do not number it. This extends RH-Format-07.

`IBM-Format-236` | **warning** | Source: IBM Style p210
State purpose or location before the action in procedure steps. Place orientation ("In the Installation window,...") or purpose ("To overwrite the previous version,...") before the imperative ("click Replace"). This extends IBM-Format-35.

`IBM-Format-237` | **suggestion** | Source: IBM Style p209-210
If the context is clear, omit locational information after a step. If context is not clear, orient the user in the same step or at the start of the next step. Avoid describing the result of each step as a separate numbered item.

`IBM-Format-238` | **suggestion** | Source: IBM Style p210
Place code snippets in the step they apply to, or link to the code from that step. If the code applies to the whole task, place it (or a labeled link) after the last step.

`IBM-Format-239` | **warning** | Source: IBM Style p208
Use a colon at the end of a sentence that introduces a subprocedure (nested ordered list). If another sentence intervenes between the lead-in and the subprocedure, use a period to end both sentences.

`IBM-Format-240` | **suggestion** | Source: IBM Style p212-213
If superscript is not available for table footnotes, include an explicit phrase in the table such as "See note 1." This extends IBM-Format-24.

`IBM-Format-241` | **suggestion** | Source: IBM Style p72 (marketing)
In marketing content, fragments can be used to introduce vertical lists instead of requiring complete sentences.

`IBM-Format-242` | **suggestion** | Source: IBM Style p72 (marketing)
In marketing content, question marks and exclamation points are allowed in headings where appropriate for the content flow.

`IBM-Format-243` | **suggestion** | Source: IBM Style p72 (marketing)
In marketing content, when referring to an increase in multiples, use an Arabic numeral with a lowercase "x" (e.g., "4x faster").

`IBM-Format-244` | **suggestion** | Source: IBM Style p72 (marketing)
In marketing content, present numerals in tables whenever possible to improve readability and prevent numbers from wrapping.

`IBM-Format-245` | **suggestion** | Source: IBM Style p74-75 (mobile)
For mobile-only content, plain font may be used instead of italic for figure and table captions if space is limited. Use notes and admonitions minimally, especially in mobile content.

`IBM-Format-246` | **suggestion** | Source: IBM Style p82 (video)
Use headline-style capitalization for video titles. Use sentence-style capitalization for titles of screens within videos.

`IBM-Format-247` | **suggestion** | Source: IBM Style p83 (video)
In video audio, state the currency name after the numeric amount (e.g., "one thousand Canadian dollars"). In captions/transcript, follow standard currency formatting.

`IBM-Format-248` | **suggestion** | Source: IBM Style p83 (video)
In video audio/transcript, use a word (not a number) for the month when referring to dates. In the transcript, include colons when expressing time regardless of pronunciation.

`IBM-Format-249` | **suggestion** | Source: IBM Style p83 (video)
In videos, use full-sentence introductions for lists in audio, transcript, and captions. Question-style headings are permitted but should not be overused.

`IBM-Format-250` | **warning** | Source: IBM Style p117 (punctuation symbol names)
Use standard names for punctuation marks and special characters. Use "asterisk" not "star"; "braces" not "curly brackets"; "forward slash" not "slash/virgule/solidus"; "exclamation point" not "exclamation mark/bang"; "parentheses" not "brackets" (US English); "period" not "full stop."
- Incorrect: Click the star icon; Enter values in curly brackets
- Correct: Click the asterisk icon; Enter values in braces

`IBM-Format-251` | **warning** | Source: IBM Style p118 (multiplication in prose)
Do not use "x" or numerals with "x" to express multiplication factors in general text. Spell out the multiplier.
- Incorrect: The server is 4x faster than the previous model
- Correct: The server is four times faster than the previous model

`IBM-Format-252` | **suggestion** | Source: IBM Style p193 (in-sentence enumerations)
Avoid in-sentence enumerations in technical information. Prefer vertical lists for series of items.
- Incorrect: The system supports three modes: batch, interactive, and real-time
- Correct: The system supports three modes: (presented as a bulleted list)

`IBM-Format-253` | **suggestion** | Source: IBM Style p193 (semantic list tagging)
Use correct semantic list element types in your authoring tool. In DITA, use `<parml>` for parameter lists, not `<dl>` or `<ol>`.
- Incorrect: Using a `<dl>` tag for a parameter list in DITA
- Correct: Using a `<parml>` tag for a parameter list in DITA

`IBM-Format-254` | **suggestion** | Source: IBM Style p197 (alphabetization punctuation)
When alphabetizing, ignore hyphens, slashes, and apostrophes and treat the item as a single word.
- Incorrect: Sorting "e-mail" before "eagle" because of the hyphen
- Correct: Sorting "e-mail" as "email" and placing it after "eagle"

`IBM-Format-255` | **suggestion** | Source: IBM Style p197 (alphabetization sort order)
Sort special characters first (by Unicode sequence), then numeric entries (ascending), then alphabetic entries.
- Incorrect: Mixing numeric and alphabetic entries without a clear order
- Correct: #define, @param, 128-bit, 256-bit, address, bitmap

`IBM-Format-256` | **warning** | Source: IBM Style p200-202 (message types)
Warning messages alert users to potentially unwanted consequences of an action. Informational messages provide status; include "No action is required" when no user action is needed. Success messages should avoid excessive enthusiasm.
- Incorrect: Warning: Error! Something went wrong; Info: Done
- Correct: Warning: Deleting this file also removes all associated backups. Do you want to continue?; The import completed successfully. No action is required.

`IBM-Format-257` | **suggestion** | Source: IBM Style p202 (audience-tiered messages)
Tier message wording by audience expertise level. Use technical terms for administrators; use simplified wording for nonadministrators.
- Incorrect: Using "target object store" in an end-user error message
- Correct: Administrator message: "The target object store is unavailable"; End-user message: "The file you requested does not exist"

`IBM-Format-258` | **suggestion** | Source: IBM Style p86 (abbreviations with numbers)
Do not abbreviate a unit of measurement when no numeric value is present. Spell out the unit.
- Incorrect: Record the size of the package in mm
- Correct: Record the size of the package in millimeters

`IBM-Format-259` | **suggestion** | Source: IBM Style p50 (version identifiers)
Use a version identifier prefix (e.g., "V11.0") in product version notices, not just the bare number.
- Incorrect: IBM Cognos Analytics 11.0
- Correct: IBM Cognos Analytics V11.0

`IBM-Format-260` | **suggestion** | Source: IBM Style p150 (globalized date/time UIs)
For globalized UIs, use the Carbon Design System date picker component or ISO 8601 format for date and time fields when globalization is not possible.
- Incorrect: A text field with placeholder "MM/DD/YYYY" for international users
- Correct: A date picker component or ISO 8601 format (YYYY-MM-DD) for international users

---
