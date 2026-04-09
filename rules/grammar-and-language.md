# Grammar and language reference

Rules for grammar, language, tone, and translatability. Sources: Red Hat SSG (RH), IBM Style (IBM).

## 1. Conscious language

`RH-Grammar-01` | **Replace biased terminology with inclusive alternatives.** | **error** | RH

| Do not use | Use instead |
|---|---|
| blacklist / whitelist | blocklist / allowlist (also: denylist / passlist) |
| master / slave | primary / secondary, source / replica, controller / worker, initiator / responder, director / performer |

- Incorrect: Heat *blacklists* any servers in the list from receiving updated deployments.
- Correct: Heat *excludes* any servers in the list from receiving updated deployments.

`RH-Grammar-02` | **Do not pair "white/black" where white = good and black = bad.** | **error** | IBM

- Incorrect: Add the IP to the *whitelist*.
- Correct: Add the IP to the *allowlist*.

## 2. Contractions

`RH-Grammar-03` | **Avoid contractions in product docs.** | **warning** | RH
Contractions hinder translation. Simple contractions are OK in quick-start or conversational content per IBM Style.
- Incorrect: You *can't* modify the resource after deployment.
- Correct: You *cannot* modify the resource after deployment.

`RH-Grammar-04` | **Never form contractions with product names or trademarks.** | **error** | IBM
- Incorrect: *IBM's* been synonymous with mainframe computing.
- Correct: *IBM has* been synonymous with mainframe computing.

## 3. Conversational style

`RH-Grammar-05` | **Default to less-conversational tone; adjust for content type.** | **suggestion** | RH
Use *fairly conversational* for onboarding/quick starts. Use *least conversational* for API docs. Contractions are OK in fairly conversational tone.
- Incorrect (product docs): So, let's dive right into configuring your cluster!
- Correct (product docs): To configure your cluster, complete the following steps.

## 4. Homographs

`RH-Grammar-06` | **Avoid placing homographs near each other; rewrite for clarity.** | **suggestion** | RH
Homographs (same spelling, different meaning) confuse translators. Common examples: application, attribute, block, coordinates, number, object, project, once, since.
- Incorrect: You can *project* how the *project* will scale.
- Correct: You can *estimate* how the *project* will scale.

## 5. Minimalism

`RH-Grammar-07` | **Write task-focused documentation; eliminate fluff.** | **suggestion** | RH
Five principles: (1) customer focus and action orientation, (2) findability via short paragraphs and bulleted lists, (3) clear titles with familiar keywords (3-11 words), (4) elimination of unnecessary context, (5) error recovery and troubleshooting.
- Incorrect: It is important to note that, in order to complete this task, you must first ensure that the prerequisites have been met before proceeding.
- Correct: Before you install the product, complete the prerequisites.

## 6. Voice

`RH-Grammar-08` | **Use active voice. Flag passive constructions.** | **warning** | IBM
- Incorrect: The default application layout *can be replaced*.
- Correct: You *can replace* the default application layout.

`RH-Grammar-09` | **Use imperative or second person instead of passive when the actor is the user.** | **warning** | IBM
- Incorrect: When the folder is opened, the plugin.jar file can be identified and deleted.
- Correct: Open the folder, and then delete the plugin.jar file.

## 7. Tense

`RH-Grammar-10` | **Use simple present tense. Avoid "will" except for genuinely future events.** | **warning** | IBM
- Incorrect: When you open the latch, the panel *will slide* forward.
- Correct: When you open the latch, the panel *slides* forward.

`RH-Grammar-11` | **Do not use future tense in cause-and-effect sentences.** | **warning** | IBM
- Incorrect: If you selected **New**, the current window *will display* the default values.
- Correct: If you selected **New**, the current window *displays* the default values.

## 8. Person

`RH-Grammar-12` | **Use second person ("you") to address the reader.** | **warning** | IBM
- Incorrect: *We can* add a model to the project that *we* created in the previous step.
- Correct: *You can* add a model to the project that *you* created in the previous step.

`RH-Grammar-13` | **Avoid first person (I, we, us, our) in product docs.** | **warning** | IBM
First person is OK in FAQs, blog posts, white papers, and conversational UI copy.
- Incorrect: *I find* some servers more difficult to configure.
- Correct: Some servers can be more difficult to configure.

## 9. Gender-neutral language

`RH-Grammar-14` | **Do not use gender-specific pronouns (he, she, him, her, his, hers) for generic persons.** | **error** | IBM
Use imperative mood, second person, or plural nouns with "they/them".
- Incorrect: The user can now move *his* cursor in four directions.
- Correct: You can now move *your* cursor in four directions.

`RH-Grammar-15` | **Do not use combined pronoun forms (he/she, s/he, him or her, his/her).** | **error** | IBM
- Incorrect: Each engineer must submit *his or her* timesheet.
- Correct: Engineers must submit *their* timesheets.

## 10. Anthropomorphism

`RH-Grammar-16` | **Do not assign human attributes to software or hardware.** | **warning** | IBM
Do not use *want, think, know, decide, ask, tell, see, expect, allow, permit, let, enable* with inanimate subjects.

| Do not write | Write instead |
|---|---|
| The application *asks* you | The application *prompts* you |
| The system *sees* a device | The system *detects* a device |
| The window *tells* you | The window *displays* |
| The controller *wants* to create | Before the controller *creates* |
| The system *thinks* it is disabled | The system *operates* as if disabled |

- Incorrect: The configuration *expects* the disk to have parity protection.
- Correct: Before you configure the disk, ensure that it has parity protection.

## 11. Articles

`RH-Grammar-17` | **Do not omit articles (a, an, the); omission hinders translation.** | **warning** | IBM
- Incorrect: Create project.
- Correct: Create a project.

`RH-Grammar-18` | **Choose "a" or "an" based on pronunciation, not spelling.** | **warning** | IBM
Use *a* before consonant sounds, *an* before vowel sounds (an HTTP request, an SQL query, a UNIX system).
- Incorrect: Create *a* HTTP connection.
- Correct: Create *an* HTTP connection.

## 12. Capitalization

`RH-Grammar-19` | **Use sentence-style capitalization for headings, titles, and labels.** | **warning** | RH, IBM
Capitalize only the first word and proper nouns.
- Incorrect: Configuring the Node Port Service Range
- Correct: Configuring the node port service range

`RH-Grammar-20` | **Do not use all-uppercase for emphasis. Reserve CAUTION/DANGER for safety notices.** | **error** | IBM
- Incorrect: Do *NOT* disconnect from the server.
- Correct: Do *not* disconnect from the server.

`RH-Grammar-21` | **Use lowercase for feature names and generic terms unless trademarked.** | **warning** | IBM
- Incorrect: Use the *Command-Line Interface* to ...
- Correct: Use the *command-line interface* to ...

## 13. Abbreviations

`RH-Grammar-22` | **Spell out an abbreviation at first use, then parenthesize the short form.** | **warning** | IBM
Exception: widely known abbreviations (HTML, HTTP, PDF, URL).
- Incorrect: Configure the MRT for the environment.
- Correct: Configure the minimum recovery time (MRT) for the environment.

`RH-Grammar-23` | **Do not abbreviate product names unless officially approved.** | **error** | IBM
- Incorrect: Install *WAS* on the server.
- Correct: Install *WebSphere Application Server* on the server.

`RH-Grammar-24` | **Do not use Latin abbreviations; use English equivalents.** | **warning** | IBM
Use "for example" (not e.g.), "that is" (not i.e.), "and so on" (not etc.).
- Incorrect: Specify the language (e.g., Java, Python, etc.).
- Correct: Specify the language, for example, Java or Python.

## 14. Translatability / Global English

`RH-Grammar-25` | **Flag sentences over 25 words.** | **suggestion** | IBM
- Incorrect (32 words): If you want to configure the system to use a remote database instead of the local one that is installed by default you need to change the configuration file before you start the application.
- Correct: To use a remote database instead of the default local database, edit the configuration file. Then start the application.

`RH-Grammar-26` | **Avoid phrasal verbs; prefer single-word alternatives.** | **suggestion** | IBM

| Do not use | Use instead |
|---|---|
| carry out | run, perform |
| set up | configure, create |
| figure out | determine |
| find out | discover, determine |
| start up / call up / print out / click on | start / call / print / click |

- Incorrect: *Set up* the cluster before you *carry out* the deployment.
- Correct: *Configure* the cluster before you *run* the deployment.

`RH-Grammar-27` | **Avoid idioms and culturally specific expressions.** | **warning** | IBM
Avoid sports metaphors, military language, religious references, humor, and pop-culture references. Examples: "low-hanging fruit", "hit the ground running", "elephant in the room", "slam dunk", "drop a bombshell".
- Incorrect: This feature is the *low-hanging fruit* of performance optimization.
- Correct: This feature is the *easiest* performance optimization to implement.

`RH-Grammar-28` | **One idea per sentence; avoid chaining clauses with semicolons.** | **suggestion** | IBM
- Incorrect: Use Data Protection to back up databases; when archival logging is used, the server archives files, retrieves them for recovery, and stores backups on the storage server.
- Correct: Use Data Protection to back up databases. When archival logging is used, the server archives files and retrieves them for recovery.

`RH-Grammar-29` | **Avoid humor, wordplay, and metaphors that do not translate.** | **warning** | IBM
- Incorrect: If your data streams are rising faster than Seattle's minimum wage, your IT managers will want to do the happy dance.
- Correct: Use big data solutions to manage high-volume data streams efficiently.

`RH-Grammar-30` | **Do not use "(s)" to indicate optional plural.** | **warning** | IBM
The "(s)" construction does not translate. Use the plural form or write "one or more".
- Incorrect: Select the item(s) from the list.
- Correct: Select the items from the list.

## 15. Punctuation

`RH-Grammar-31` | **Use a serial comma before "and" or "or" in a list of three or more items.** | **error** | IBM
- Incorrect: Configure the server, database and application.
- Correct: Configure the server, database, and application.

`RH-Grammar-32` | **Avoid exclamation points in technical documentation.** | **warning** | IBM
Use admonition labels (Important, Note, Tip) for emphasis.

`RH-Grammar-33` | **Do not use em dashes in technical content.** | **warning** | IBM
Rewrite using commas, parentheses, colons, or separate sentences.

`RH-Grammar-34` | **Use en dashes (not hyphens) for ranges of numbers, dates, or pages with no spaces.** | **warning** | IBM
Include the unit only after the second number.
- Incorrect: pages 16-20 MB / pages 16 - 20
- Correct: 16--20 MB

`RH-Grammar-35` | **Avoid ellipses in running text.** | **suggestion** | IBM
Do not include UI ellipses (for example, "Save As...") in documentation.

`RH-Grammar-36` | **Use a colon only after an independent clause.** | **warning** | IBM
Do not end a heading with a colon. Lowercase after a colon mid-sentence; uppercase when introducing a vertical list, admonition label, quotation, or subheading.

`RH-Grammar-37` | **Use semicolons correctly between clauses and in complex lists.** | **suggestion** | IBM
Use semicolons between independent clauses not connected by a coordinating conjunction, before conjunctive adverbs (however, therefore), and between items in a series with internal punctuation.

`RH-Grammar-38` | **Do not use quotation marks for emphasis; use italic.** | **suggestion** | IBM
Place punctuation inside closing quotation marks only if it is part of the quoted material. Use double quotes for quotations; single quotes only inside double quotes.

`RH-Grammar-39` | **Do not use symbols for words in prose.** | **error** | IBM
Write "and" not "&", write "number" not "#", write "plus" not "+" in running text. Exception: ampersand in proper nouns and common abbreviations (R&D).

`RH-Grammar-40` | **Do not use slashes in text to mean "and" or "or."** | **warning** | IBM
Do not use "and/or." Rewrite explicitly. Slashes acceptable only in established terms (I/O, client/server, read/write).
- Incorrect: Insert the CD/DVD.
- Correct: Insert the CD or DVD.

## 16. Grammar additions

`RH-Grammar-41` | **Use "that" for restrictive clauses and "which" for nonrestrictive clauses.** | **warning** | IBM
Use "that" (no comma) for restrictive/essential clauses. Use "which" (with comma) for nonrestrictive/nonessential clauses.
- Incorrect: The log which contains errors is in the current folder.
- Correct: The log that contains errors is in the current folder.

`RH-Grammar-42` | **Do not begin a sentence with a participial phrase that does not match the subject.** | **warning** | IBM
- Incorrect: Having configured your environment, the program is ready.
- Correct: After you configure your environment, you can use the program.

`RH-Grammar-43` | **Ensure every pronoun clearly refers to a specific noun.** | **warning** | IBM
Avoid "this," "these," "it" without a clear antecedent.
- Incorrect: Back up the files weekly. This is important.
- Correct: Back up the files weekly. This practice is important.

`RH-Grammar-44` | **Place "only" immediately before the word or phrase it modifies.** | **warning** | IBM
Misplacement changes meaning.
- Incorrect: Deleting a host group only removes it from the server.
- Correct: Deleting a host group removes it only from the server.

`RH-Grammar-45` | **Use subordinating conjunctions precisely.** | **warning** | IBM
Use "since" only for time (not as synonym for "because"). Use "while" only for time (not "although"). Use "once" only for "one time" (not "after/when"). Do not use "as" to mean "because."

`RH-Grammar-46` | **Do not use possessive 's with inanimate objects or abbreviations.** | **warning** | IBM
Use a prepositional phrase instead.
- Incorrect: the server's labels / the GUI's layout
- Correct: the labels of the server / the layout of the GUI

`RH-Grammar-47` | **Follow prefix hyphenation rules.** | **warning** | IBM
Most prefixes are closed (no hyphen): auto-, bi-, co-, inter-, multi-, non-, pre-, re-, sub-. Hyphenate when: root is capitalized (pre-2000), root is multi-word (non-English-speaking), identical letters collide (anti-intellectual, co-opt). Always hyphenate self-, all-, ex- (formerly).

`RH-Grammar-48` | **Hyphenate compound adjectives before a noun.** | **warning** | IBM
Do not hyphenate after an adverb ending in "-ly." Hyphenate all words in multi-word compounds before a noun.
- Incorrect: fully-qualified path / data driven businesses
- Correct: fully qualified path / data-driven businesses

`RH-Grammar-49` | **Do not use verbs as nouns.** | **suggestion** | IBM
Use the correct noun form.
- Incorrect: after the compile / the debug function
- Correct: after the compilation / the debugging function

`RH-Grammar-50` | **Do not use abbreviations as verbs.** | **error** | IBM
- Incorrect: You can FTP the files to the server.
- Correct: You can use FTP to send the files to the server.

## 17. Inclusive language additions

`RH-Grammar-51` | **Do not use "sanity check" or "sanity test."** | **error** | IBM
Replace with "test," "evaluate," "validate," or "verify." Derogatory to neurodiverse people.

`RH-Grammar-52` | **Do not use "war room."** | **error** | IBM
Use "center of operations," "command center," or "control room."

`RH-Grammar-53` | **Do not use "tribe" except for Indigenous peoples.** | **warning** | IBM
Use "squad" or "team."

`RH-Grammar-54` | **Do not use "evangelist" or "evangelize."** | **warning** | IBM
Religious connotations. Use "influencer," "advocate," or "ambassador."

`RH-Grammar-55` | **Do not use "segregate" or "segregation."** | **error** | IBM
Use "separate" / "separation" or "segmentation."

`RH-Grammar-56` | **Do not use "Chinese wall."** | **error** | IBM
Use "ethical wall" or "firewall."

`RH-Grammar-57` | **Do not use "man day" or "man hour."** | **error** | IBM
Use "person day" / "person hour" or "labor hour."

`RH-Grammar-58` | **Do not use "disabled" to refer to a person.** | **error** | IBM
Use "person with disabilities." Use "disabled" only for interface elements.

## 18. Global audience / translatability

`RH-Grammar-59` | **Do not use "please" or "thank you" in technical content.** | **warning** | IBM
They convey the wrong tone, are not universal, and hinder translation.

`RH-Grammar-60` | **Avoid expletive constructions ("there is," "there are," "it is") as sentence openers.** | **suggestion** | IBM
Rewrite directly.
- Incorrect: There are two databases in the table space.
- Correct: The table space contains two databases.

`RH-Grammar-61` | **Include the word "that" in clauses after verbs.** | **suggestion** | IBM
Do not omit "that" after verbs; it causes translation difficulty.
- Incorrect: Verify your service is working.
- Correct: Verify that your service is working.

`RH-Grammar-62` | **Limit noun phrases to 3 words.** | **suggestion** | IBM
Long noun phrases hinder translation. Restructure with prepositions.
- Incorrect: Reorganization utility client-side fix pack
- Correct: Client-side fix pack for the reorganization utility

`RH-Grammar-63` | **Avoid self-referential text.** | **warning** | IBM
Do not write "This topic is about..." or "This section describes..." Focus on content purpose and searchable keywords.

`RH-Grammar-64` | **Use US English spelling.** | **warning** | IBM
Use US spellings: "analyze" not "analyse," "color" not "colour," "center" not "centre," "canceled" not "cancelled," "gray" not "grey," "license" not "licence," "program" not "programme."

## 19. Numbers and percentages

`RH-Grammar-65` | **Use numerals to represent all numbers.** | **warning** | IBM
Words are alternatively acceptable for numbers below 10, but be consistent. Always use numerals for measurements and in ranges.

`RH-Grammar-66` | **Use commas to separate groups of three numerals.** | **suggestion** | IBM
For example, 10,999. Omit commas in part numbers, addresses, or user-entered values.

`RH-Grammar-67` | **Always use a numeral with the percent sign (%).** | **warning** | IBM
No space between numeral and %. Do not write out "percent."
- Incorrect: fifty percent / 50 percent
- Correct: 50%

`RH-Grammar-68` | **Spell out numbers at the beginning of a sentence.** | **warning** | IBM
Always use words for a number at the beginning of a sentence, or rewrite to avoid starting with a number.

## 20. Conversational style levels

`IBM-Grammar-069` | **suggestion** | Source: IBM Style (Conversational style)

Match the conversational level to the content type. IBM Style defines four levels: casual (social media, some emails), standard (product docs, support content), more formal (white papers, executive communications), and most formal (legal, regulatory). Default to standard for technical documentation.

- Incorrect: `So, let's dive right in and get this cluster spun up!` (casual tone in product docs)
- Correct: `To create the cluster, complete the following steps.` (standard tone in product docs)

`IBM-Grammar-070` | **suggestion** | Source: IBM Style (Conversational style)

Avoid overly formal or stilted constructions that sound unnatural. Do not change word order to avoid ending a sentence with a preposition, and do not overuse semicolons or complex punctuation.

- Incorrect: `Specify the name of the database to which the source file should be written.`
- Correct: `Specify the name of the database to write the source file to.`

## 21. Negative constructions

`IBM-Grammar-071` | **warning** | Source: IBM Style (Tone - Guidance for all tones)

Rephrase negative constructions as positive statements when possible. Positive phrasing is clearer and easier to translate. Avoid double negatives entirely.

- Incorrect: `You cannot start the server without first configuring the database.`
- Correct: `Before you start the server, configure the database.`

`IBM-Grammar-072` | **warning** | Source: IBM Style (Tone - Guidance for all tones)

Do not use words or syntax that convey a stilted, academic, or overly formal tone. Avoid unnecessarily complex constructions.

- Incorrect: `It is important that the file be saved before you proceed.`
- Correct: `Important: Save the file before you proceed.`

## 22. Terminology for global audiences

`IBM-Grammar-073` | **warning** | Source: IBM Style (Tone - Terminology)

Use appropriate and consistent terminology throughout your content. Do not use different terms for the same concept within the same document. Verify terms against official terminology resources.

- Incorrect: `Choose your favorite repos to use as the metadata repository, and then import the data.`
- Correct: `Choose the repository to use as the metadata repository, and then import the data.`

`IBM-Grammar-074` | **suggestion** | Source: IBM Style (Tone - Guidance for all tones)

Use the simplest term that is appropriate for your audience. Prefer common words over obscure or literary ones.

- Incorrect: `Use large instead of voluminous, and use small instead of diminutive.`
- Correct: `The file is too large to upload.`

## 23. Graphics and images for global audiences

`IBM-Grammar-075` | **suggestion** | Source: IBM Style (Tone - Global audiences)

Avoid content that requires knowledge specific to a culture, language, or age group. Use fictional scenarios, real-world examples, quotations, and illustrations that are accessible across cultures and demographic groups.

- Incorrect: `If your data streams are rising faster than Seattle's minimum wage, your IT managers will want to do the happy dance.`
- Correct: `Use big data solutions to manage high-volume data streams efficiently.`

## 24. LLM consumability

`IBM-Grammar-076` | **suggestion** | Source: IBM Style (LLM helper annotations)

Write content that is clear and unambiguous for both human readers and machine processing. Use explicit noun references, avoid ambiguous pronouns, and ensure each sentence can stand alone in meaning. Content that is well structured for translation is also well structured for LLM consumption.

- Incorrect: `It does not change.` (ambiguous referent)
- Correct: `The default text does not change.` (clear referent)

## 25. List introduction and parallel structure

`IBM-Grammar-077` | **warning** | Source: IBM Style (Colons - Introductory text)

Introduce a list with a complete sentence that ends with a colon. Do not use a sentence fragment as a list introduction. The introduction must be a grammatically complete sentence.

- Incorrect: `The product improved in: accessibility, ease of use, and functions.`
- Correct: `The product improved in three categories: accessibility, ease of use, and functions.`

`IBM-Grammar-078` | **warning** | Source: IBM Style (Periods - Lists)

Write list items with consistent grammatical structure (parallel construction). All items should start with the same part of speech. If list items are complete sentences, end each with a period. If list items are fragments, do not include end punctuation.

- Incorrect: `1. Configure the server. 2. The database needs updating. 3. Restart.`
- Correct: `1. Configure the server. 2. Update the database. 3. Restart the application.`

`IBM-Grammar-079` | **warning** | Source: IBM Style (Capitalization - Lists)

Capitalize the first word of each item in a vertical list. In definition lists, capitalize the first word of each term and the first word of each definition.

- Incorrect: `- configure the server\n- update the database`
- Correct: `- Configure the server\n- Update the database`

## 26. Date formatting for global audiences

`IBM-Grammar-080` | **warning** | Source: IBM Style (Abbreviations - Dates and times)

Use an unambiguous date format for global audiences. Spell out the month name or use the ISO 8601 format (YYYY-MM-DD) for all-numeric dates. Never use an ambiguous all-numeric format such as MM/DD/YYYY or DD/MM/YYYY in prose.

- Incorrect: `The release date is 03/04/2025.` (ambiguous: March 4 or April 3?)
- Correct: `The release date is 4 March 2025.`

## 27. Tone and active engagement

`IBM-Grammar-081` | **suggestion** | Source: IBM Style (Tone - Importance of tone)

Write content that is direct, clear, and thoughtful. Focus on the information you want to convey rather than on the author, narrator, or style. Do not write content that calls attention to the writing itself or uses overly elaborate language.

- Incorrect: `Okay, so suppose that you have a data store that is growing at an incredible rate. You might be worried about security, or backup and recovery.`
- Correct: `Use data storage solutions to manage data growth. IBM Smarter Storage addresses these business needs: analytics, backup and recovery, and data deduplication.`

`IBM-Grammar-082` | **suggestion** | Source: IBM Style (Tone - Guidance for all tones)

Be succinct. Keep sentences as short and simple as possible. Omit wordy or redundant phrases.

| Do not use | Use instead |
|---|---|
| at the end of the day | (omit) |
| at this point in time | now |
| each and every one of you | all, everyone |
| going forward | (omit) |
| in any shape, manner, or form | (omit) |
| to all intents and purposes | (omit) |

- Incorrect: `At this point in time, each and every one of you should be aware of the new process going forward.`
- Correct: `Everyone should be aware of the new process.`

`IBM-Grammar-083` | **suggestion** | Source: IBM Style (Tone - Guidance for all tones)

Organize information cohesively. Group related information together and present steps in the correct order. Do not force the reader to assemble scattered information.

- Incorrect: `If you get an error when you compile a job, ensure that the output columns for each operator match the input columns for the next operator. Make sure that you have added all of the operators. Compile and run jobs in a development environment before you try to run them in production.`
- Correct: `Add all of the operators to transform the data before any operator that writes the data to a target database. Compile and run jobs in a development environment before you try to run them in production.`

## 28. Abbreviation rules - when NOT to abbreviate

`IBM-Grammar-084` | **warning** | Source: IBM Style (Abbreviations - General guidelines)

Do not use an abbreviation in the following situations: the spelled-out form is short and clear; the abbreviation is invented or not widely used; it occurs infrequently (only two or three times in a large document); it has multiple possible meanings; or it is derived from Latin.

- Incorrect: `Configure the MRT for the environment.` (first use, undefined)
- Correct: `Configure the minimum recovery time (MRT) for the environment.`

`IBM-Grammar-085` | **warning** | Source: IBM Style (Abbreviations - General guidelines)

Do not abbreviate or abridge text if doing so sacrifices clarity. Writing both parameter options in full is clearer than combining them with parentheses.

- Incorrect: `Set the (UN)ABRIDGED option of the INFO parameter.`
- Correct: `Set the ABRIDGED or UNABRIDGED option of the INFO parameter.`

## 29. Abbreviation plurals

`IBM-Grammar-086` | **warning** | Source: IBM Style (Plurals - Abbreviations)

To form the plural of an acronym or initialism, add a lowercase *s*. Do not add an apostrophe. The abbreviation for a unit of measurement is both singular and plural.

- Incorrect: `user ID's / RFP's / 10 mms`
- Correct: `user IDs / RFPs / 1 mm / 10 mm`

## 30. Abbreviation possessives

`IBM-Grammar-087` | **warning** | Source: IBM Style (Abbreviations - General guidelines / Possessives)

Do not use an apostrophe and *s* ('s) to show the possessive form of an abbreviation. Use the abbreviation as an adjective, or use a prepositional phrase instead.

- Incorrect: `HTML's properties are editable.`
- Correct: `HTML properties are editable.` or `The properties of HTML are editable.`

## 31. Abbreviations in titles and headings

`IBM-Grammar-088` | **warning** | Source: IBM Style (Abbreviations - Headings and titles)

Avoid using abbreviations in headings and titles unless the abbreviation is well known or the spelled-out form is too long. If you use an abbreviation for the first time in a heading, ensure the spelled-out form appears either in the heading or in the text that immediately follows.

- Incorrect: `Creating UML diagrams` (if UML is not yet defined)
- Correct: `Creating Unified Modeling Language (UML) diagrams` or `Creating UML diagrams` (with definition in following text)

## 32. Latin abbreviations

`IBM-Grammar-089` | **warning** | Source: IBM Style (Abbreviations - Latin abbreviations)

Do not use Latin abbreviations. Use their English equivalents instead. Latin abbreviations are often misunderstood.

| Latin | English equivalent |
|---|---|
| e.g. | for example |
| etc. | and so on (or rewrite more descriptively) |
| i.e. | that is |

- Incorrect: `Specify the language, e.g., Java, Python, etc.`
- Correct: `Specify the language, for example, Java or Python.`

## 33. Periods with abbreviations

`IBM-Grammar-090` | **warning** | Source: IBM Style (Periods - Abbreviations)

Omit periods in uppercase abbreviations unless the abbreviation is for a name that requires periods (for example, U.S.). Omit periods in abbreviations for units of measurement and academic degrees. Include periods in abbreviations for social titles (Dr., Ms., Jr.).

- Incorrect: `E.S.T. / I.D. / Ph.D.`
- Correct: `EST / ID / PhD / Dr. / Ms.`

`IBM-Grammar-091` | **warning** | Source: IBM Style (Periods - Abbreviations)

If an abbreviation that requires a period occurs at the end of a sentence, do not include another period. One period serves both purposes.

- Incorrect: `In American system units, the dimensions are 4 in. x 6 in. x 12 in..`
- Correct: `In American system units, the dimensions are 4 in. x 6 in. x 12 in.`

## 34. Articles with abbreviations

`IBM-Grammar-092` | **warning** | Source: IBM Style (Articles - When to use a or an)

Choose the indefinite article *a* or *an* based on how the abbreviation is pronounced, not how it is spelled. If pronounced as letters, use the sound of the first letter. If pronounced as a word, use the sound of the word.

| Takes *a* (consonant sound) | Takes *an* (vowel sound) |
|---|---|
| a LAN (L = "el") | an HTTP request (H = "aitch") |
| a UNIX system (U = "you") | an SQL query (S = "es") |
| a ROM chip (R = "ar") | an IoT device (I = "eye") |

- Incorrect: `Create a HTTP connection.`
- Correct: `Create an HTTP connection.`

`IBM-Grammar-093` | **warning** | Source: IBM Style (Articles)

Do not omit articles (a, an, the) to save space. Omitting articles creates a stilted, unnatural style and hinders translation. Include articles when they are grammatically required by the sentence.

- Incorrect: `Create project. File cannot be found.`
- Correct: `Create a project. The file cannot be found.`

`IBM-Grammar-094` | **suggestion** | Source: IBM Style (Articles)

Articles can be omitted from sentences that express a general sentiment (no specific or particular item is referenced), particularly in contexts with general nouns used as collective concepts.

- Incorrect: `The servers talk to the clients.` (when meaning servers and clients in general)
- Correct: `Servers talk to clients.`

## 35. Anthropomorphism details

`IBM-Grammar-095` | **warning** | Source: IBM Style (Anthropomorphism)

Do not assign human characteristics to inanimate objects. Focus technical information on users and their actions, not on a product and its actions. Rewrite sentences to focus on the user's perspective.

| Do not use (product focus) | Use instead (user focus) |
|---|---|
| The Delivery Information window *allows* you to specify the name. | In the Delivery Information window, specify the name. |
| This menu *enables* you to create diagrams. | Use this menu to create diagrams. |
| The Replicator page *lets* you synchronize your database. | On the Replicator page, you can synchronize your database. |
| The website *permits* you to save credit card information. | You can save credit card information on the website. |

- Incorrect: `The configuration expects the disk to have parity protection.`
- Correct: `Before you configure the disk, ensure that it has parity protection.`

## 36. Conjunctions - starting sentences

`IBM-Grammar-096` | **suggestion** | Source: IBM Style (Conjunctions - Coordinating conjunctions)

Beginning sentences with *and*, *but*, *or*, or *so* is permitted when it allows for shorter, scannable, conversational sentences. Do not overuse these devices, especially in instructional content. Do not add a comma after the conjunction unless a nonessential clause follows.

- Incorrect: `But, you can view other log files.`
- Correct: `But you can view other log files.`

`IBM-Grammar-097` | **warning** | Source: IBM Style (Conjunctions - Subordinating conjunctions)

Use *if* to express a condition and *whether* to express an alternative. Use *if...then* only to express that a conditional relationship exists between two actions or events. Avoid using *then* to introduce an independent clause that follows an *if* clause.

- Incorrect: `If you set a password, then access is restricted.`
- Correct: `If you set a password, access is restricted.`

## 37. Contractions in technical docs

`IBM-Grammar-098` | **warning** | Source: IBM Style (Contractions)

Contractions are permitted in all types of content if they fit the context. Use simple, commonly understood contractions (can't, don't, isn't, what's). Do not use uncommon contractions (ain't, shan't, 'twas) or complex contractions that combine more than two words (it'll've, 'tisn't, wouldn't've).

- Incorrect: `You wouldn't've noticed the error without testing.`
- Correct: `You would not have noticed the error without testing.`

`IBM-Grammar-099` | **warning** | Source: IBM Style (Contractions)

Do not use contractions when it is not clear from the context which letters are omitted. For example, *they'd* might mean either *they had* or *they would*. Do not confuse contractions and possessives: *it's* means "it is" or "it has"; *its* means "belonging to it."

- Incorrect: `They'd completed the migration.` (ambiguous: they had or they would?)
- Correct: `They had completed the migration.`

## 38. Noun strings (compound noun phrases)

`IBM-Grammar-100` | **warning** | Source: IBM Style (Hyphens - Compound words)

Avoid long compound noun phrases (noun strings) of more than 3 words. Restructure using prepositions or hyphens to clarify which noun is being modified.

- Incorrect: `Reorganization utility client-side fix pack`
- Correct: `Client-side fix pack for the reorganization utility`

## 39. Plurals - abbreviations and numbers

`IBM-Grammar-101` | **warning** | Source: IBM Style (Plurals)

Form the plural of most words, abbreviations, and numbers by adding the letter *s* alone. Do not add an apostrophe to form plurals. Use an apostrophe and *s* ('s) to form the plural of single letters only.

- Incorrect: `Beginner typists often mistype 9's, Ps, and Zs.`
- Correct: `Beginner typists often mistype 9s, P's, and Z's.`

`IBM-Grammar-102` | **warning** | Source: IBM Style (Plurals - Plural versus singular)

To reduce ambiguity, do not refer to more than one object when what is being described applies to each individual object. Use singular nouns when describing a one-to-one relationship.

- Incorrect: `Servers must contain sending units.`
- Correct: `Each server must contain exactly one sending unit.`

## 40. Possessives - proper nouns and inanimate objects

`IBM-Grammar-103` | **warning** | Source: IBM Style (Possessives)

Do not use possessive 's with inanimate objects. Use a prepositional phrase instead. Do not use 's to show the possessive form of abbreviations or product names.

- Incorrect: `The GUI's layout is intuitive.` / `AI's impact on business will be enormous.`
- Correct: `The layout of the GUI is intuitive.` / `The impact of AI on business will be enormous.`

`IBM-Grammar-104` | **warning** | Source: IBM Style (Possessives)

For most singular nouns and plural nouns that do not end in *s*, form the possessive by adding an apostrophe and *s* ('s). For plural nouns that end in *s*, add an apostrophe alone.

- Incorrect: `The users short names` / `The employees's rights`
- Correct: `The users' short names` / `The employees' rights`

## 41. Prepositions

`IBM-Grammar-105` | **suggestion** | Source: IBM Style (Prepositions)

Use a preposition at the end of a sentence to avoid an awkward or stilted construction. Do not rearrange the sentence unnaturally to avoid a final preposition.

- Incorrect: `Click the item for which you want to search.`
- Correct: `Click the item that you want to search for.`

`IBM-Grammar-106` | **warning** | Source: IBM Style (Prepositions)

Omit unnecessary prepositions, especially in phrasal verbs where the verb alone provides the same meaning. Avoid using too many prepositions in a sentence.

- Incorrect: `The report is a list of the status of all of the event monitors for this process.`
- Correct: `The report lists the status of all event monitors for this process.`

`IBM-Grammar-107` | **warning** | Source: IBM Style (Prepositions / Possessives)

Use a prepositional phrase instead of an apostrophe and *s* ('s) to show the possessive form of abbreviations, brand names, or product names.

- Incorrect: `IBM Cloud's catalog includes services that developers can use to build applications.`
- Correct: `The catalog in IBM Cloud includes services that developers can use to build applications.`

## 42. Pronouns - relative pronouns and gender-neutral usage

`IBM-Grammar-108` | **warning** | Source: IBM Style (Pronouns - Relative pronouns)

Do not use *that*, *which*, and *who* interchangeably. Use *that* (without a comma) for restrictive clauses. Use *which* (preceded by a comma) for nonrestrictive clauses. Use *who* (not *that* or *which*) to refer to a person.

- Incorrect: `Database administrators that require more information can consult the guide.`
- Correct: `Database administrators who require more information can consult the guide.`

`IBM-Grammar-109` | **warning** | Source: IBM Style (Pronouns - Gender-neutral pronouns)

Do not use the pronoun *it* to refer to a person. Do not use constructions that combine pronouns (he or she, he/she, s/he, him/her). Use the imperative mood, second person (you), or plural nouns with *they/them* to avoid gender-specific pronouns.

- Incorrect: `Everyone must bring its own computer to the training class.`
- Correct: `All attendees must bring their own computers to the training class.`

`IBM-Grammar-110` | **warning** | Source: IBM Style (Pronouns - Ambiguous pronoun references)

Ensure that the noun to which a pronoun refers is clear. Avoid sentences in which a pronoun can refer to more than one noun or refers to an unstated noun.

- Incorrect: `Ensure that you apply the fix packs to the servers. These provide critical security.`
- Correct: `Ensure that you apply the fix packs to the servers. These fix packs provide critical security.`

## 43. Spelling - US English preferred variants

`IBM-Grammar-111` | **warning** | Source: IBM Style (Spelling)

Use US English spelling in all publications. When Merriam-Webster lists multiple spellings for a word, the first spelling is usually preferred. Verify technical terms against IBM Terminology resources.

| Not US spelling | US spelling |
|---|---|
| adaptor | adapter |
| analogue | analog |
| analyse | analyze |
| cancelled | canceled |
| catalogue | catalog |
| centre | center |
| colour | color |
| grey | gray |
| labelled | labeled |
| licence | license |
| metre | meter |
| organise | organize |
| programme | program |
| recognise | recognize |

- Incorrect: `Analyse the catalogue to recognise patterns.`
- Correct: `Analyze the catalog to recognize patterns.`

## 44. Verbs - mood

`IBM-Grammar-112` | **warning** | Source: IBM Style (Verbs - Mood)

Use the imperative mood for requests or instructions (procedures, steps). Use the indicative mood for facts and explanations. Do not use the subjunctive mood in technical documentation.

- Incorrect: `If you were to save the file, the changes would take effect.`
- Correct: `If you save the file, the changes take effect.`

`IBM-Grammar-113` | **suggestion** | Source: IBM Style (Verbs - General guidelines)

Do not split infinitives unnecessarily. While split infinitives are not grammatically incorrect, they can reduce clarity. Keep the infinitive intact when possible.

- Incorrect: `You need to carefully and thoroughly review the logs.`
- Correct: `You need to review the logs carefully and thoroughly.`

`IBM-Grammar-114` | **warning** | Source: IBM Style (Verbs - General guidelines)

Avoid using a phrasal verb (a verb and a preposition) if the verb alone provides the same meaning. Remove unnecessary prepositions from verbs.

| Do not use | Use instead |
|---|---|
| call up | call |
| click on | click |
| print out | print |
| start up | start |

- Incorrect: `Start up the server and print out the log.`
- Correct: `Start the server and print the log.`

`IBM-Grammar-115` | **warning** | Source: IBM Style (Verbs - General guidelines)

When you use a verb phrase at the beginning of a sentence with a present participle (such as *creating*) or past participle (such as *created*), ensure that the verb phrase modifies the correct word. A mismatch produces a dangling modifier.

- Incorrect: `Having configured your environment, the program is ready to be used.`
- Correct: `After you configure your environment, you can use the program.`

## 45. Subject-verb agreement

`IBM-Grammar-116` | **warning** | Source: IBM Style (Verbs - Subject-verb agreement)

Ensure the subject and its verb agree in number and person. When subjects are joined by *and*, use a plural verb. When subjects are joined by *or* or *nor*, the verb agrees with the subject that is closer.

- Incorrect: `The user name, password, or both is not valid.`
- Correct: `The user name, password, or both are not valid.`

`IBM-Grammar-117` | **warning** | Source: IBM Style (Verbs - Subject-verb agreement)

When the adjective *each* or *every* precedes a compound subject, the verb is usually singular.

- Incorrect: `Each manager and employee receive an annual performance review.`
- Correct: `Each manager and employee receives an annual performance review.`

## 46. Abbreviations - do not use as verbs

`IBM-Grammar-118` | **error** | Source: IBM Style (Abbreviations - General guidelines)

Do not use abbreviations as nouns unless the sentence makes sense when you substitute the spelled-out form of the term. If it does not read naturally with the expansion, rewrite the sentence.

- Incorrect: `The tutorials are available as PDFs.` (expands to "portable document formats")
- Correct: `The tutorials are available as PDF files.`

## 47. Do not abbreviate units without a numeric value

`IBM-Grammar-119` | **warning** | Source: IBM Style (Abbreviations - General guidelines)

Do not abbreviate a unit of measurement in general text if no numeric value is associated with it. Spell out the full unit name when no number is present.

- Incorrect: `Record the size of the package in mm.`
- Correct: `Record the size of the package in millimeters.`

## 48. Do not abbreviate multipliers

`IBM-Grammar-120` | **warning** | Source: IBM Style (Abbreviations - General guidelines)

Do not abbreviate a multiplier to a letter, such as "thousand" to K or "million" to M in running text. Use letters only as prefixes to units of measurement (such as "km" for "kilometers" or "MB" for "megabytes").

- Incorrect: `The company has 10K employees.`
- Correct: `The company has 10 thousand employees.` or `The company has 10,000 employees.`


#
#
#
#

---

## From audience-medium.txt (Audience & Medium section)

`IBM-Grammar-121` | **warning** | Source: IBM Style (AI assistants)

First-person pronouns (I, me, my) are permitted in AI assistant dialog content, provided the AI assistant is clearly identified as AI and not human. This is an exception to the general rule against first person (RH-Grammar-13). The AI assistant must include its capabilities in the greeting and comply with applicable disclosure laws.

- Incorrect: (AI assistant using "I" without identifying itself as AI)
- Correct: `I'm a virtual assistant. I can help you find information about your account.`

`IBM-Grammar-122` | **suggestion** | Source: IBM Style (Global audiences -- Style)

Use a complete sentence to introduce a list when writing for global audiences. Machine translators translate at the sentence level and return best results when they have a complete sentence to parse. Do not use sentence fragments as list introductions. Procedures can be introduced with a sentence, an infinitive phrase, or a heading.

- Incorrect: `Items to configure:` (fragment)
- Correct: `You must configure the following items:` (complete sentence)

`IBM-Grammar-123` | **suggestion** | Source: IBM Style (Global audiences -- Grammar)

Self-referential text is acceptable in learning modules and tutorials, including speaker notes. Constructions such as "This course offers..." and "This slide shows..." are permitted in learning content. This is an exception to the general rule against self-referential text (RH-Grammar-63).

- Incorrect (product docs): `This topic describes the configuration process.`
- Correct (learning content): `This course teaches you how to configure the application.`

`IBM-Grammar-124` | **warning** | Source: IBM Style (Global audiences -- Grammar)

Do not use the same word as more than one part of speech in close proximity. Using words such as "process," "function," and "structure" as both nouns and verbs in the same passage confuses translators and readers.

- Incorrect: `You can process the data after the process completes.`
- Correct: `You can handle the data after the process completes.`

`IBM-Grammar-125` | **warning** | Source: IBM Style (Global audiences -- Grammar)

Use simple and clear coordination so that the reader can tell what the relationships are between the elements of a sentence. Ambiguous coordination with compound noun phrases must be rewritten for clarity.

- Incorrect: `the file or result field definition` (can be parsed multiple ways)
- Correct: `the file definition, or the result field definition`

`IBM-Grammar-126` | **warning** | Source: IBM Style (Global audiences -- Grammar)

Avoid ambiguity when you have more than one infinitive within a sentence. When a sentence contains two infinitives, the reader cannot tell whether both are governed by the same verb. Include the preposition "to" before each infinitive to clarify.

- Incorrect: `Use the utility to run maintenance activities and save your maintenance settings.`
- Correct: `Use the utility to run maintenance activities and to save your maintenance settings.`

`IBM-Grammar-127` | **warning** | Source: IBM Style (Global audiences -- Grammar)

When you write a sentence that includes two coordinate clauses, do not omit the verb from the second clause (verb ellipsis). Omitting the verb hinders translation and can reduce clarity.

- Incorrect: `The file names are displayed in uppercase characters and the other file attributes in lowercase characters.`
- Correct: `The file names are displayed in uppercase characters, and the other file attributes are displayed in lowercase characters.`

`IBM-Grammar-128` | **suggestion** | Source: IBM Style (Global audiences -- Grammar)

Although the "to" in an infinitive is not required after several verbs (such as feel, hear, help, let, make, need, and see), include the "to" to improve clarity, especially for translated content.

- Incorrect: `Help the user complete the task.`
- Correct: `Help the user to complete the task.`

`IBM-Grammar-129` | **suggestion** | Source: IBM Style (Global audiences -- Terminology)

Minimize the creation of new terms. Avoid coining terminology unnecessarily. Use existing, widely understood terms rather than inventing new ones.

- Incorrect: Creating a new acronym "DRP" for a concept already described as "disaster recovery plan."
- Correct: Use the established term "disaster recovery plan."

`IBM-Grammar-130` | **warning** | Source: IBM Style (Global audiences -- Terminology)

Avoid culture-specific references that might not be widely understood, such as holidays and celebrations, monetary units, and phone number and address formats. This extends beyond idiomatic language (RH-Grammar-27) to cover culture-specific factual references.

- Incorrect: `Schedule the maintenance window for Thanksgiving weekend.`
- Correct: `Schedule the maintenance window for 28 November 2025.`

`IBM-Grammar-131` | **suggestion** | Source: IBM Style (Global audiences -- Terminology)

If your product uses the # symbol, in most cases refer to it as the "number sign (#)," and explain clearly how it is used. Naming conventions for symbols vary across cultures.

- Incorrect: `Enter the hash before the value.`
- Correct: `Enter the number sign (#) before the value.`

`IBM-Grammar-132` | **suggestion** | Source: IBM Style (Global audiences -- Terminology)

Be selective when you use terms that have different meanings in different environments. For example, use "conversion" for systems or programs, but use "translation" for national languages. Choose terms that minimize ambiguity for global audiences.

- Incorrect: `The conversion of the document into French is complete.`
- Correct: `The translation of the document into French is complete.`

`IBM-Grammar-133` | **warning** | Source: IBM Style (Global audiences -- Terminology)

Avoid using the terms "domestic" and "foreign." These terms are relative and can be confusing or offensive to global audiences.

- Incorrect: `Foreign users must configure regional settings.`
- Correct: `Users outside the United States must configure regional settings.`

`IBM-Grammar-134` | **warning** | Source: IBM Style (Global audiences -- Terminology)

Vary the use of proper names in documentation. Use names that represent a variety of ethnic backgrounds, genders, and locations. Use "given name" and "surname" instead of "first name," "Christian name," or "last name."

- Incorrect: `Enter your first name and last name.`
- Correct: `Enter your given name and surname.`

`IBM-Grammar-135` | **warning** | Source: IBM Style (Global audiences -- Terminology)

Do not use made-up terms in examples, for example, "didget" and "gidget." Use terms that can be translated and understood by global audiences.

- Incorrect: `Enter the didget value in the gidget field.`
- Correct: `Enter the department name in the Organization field.`

`IBM-Grammar-136` | **warning** | Source: IBM Style (Global audiences -- Terminology)

Do not use programming terms, names of product entities, or user interface labels as generic terms. Do not use a command name as a verb.

- Incorrect: `DROP the object from the database.`
- Correct: `To delete an object, issue the DROP statement.`

`IBM-Grammar-137` | **warning** | Source: IBM Style (Global audiences -- Graphics and images)

Be careful not to use colors, symbols, and text in a way that some cultures might find confusing or offensive. Colors have different connotations in different cultures (red = good luck in some Eastern cultures, danger in Western cultures). Symbols such as body parts and animals have culturally specific connotations. Icons based on English words (such as "B" for bold) present translation challenges.

- Incorrect: Using a thumbs-up icon universally to indicate approval.
- Correct: Use universally understood symbols, or provide text labels alongside icons.

`IBM-Grammar-138` | **warning** | Source: IBM Style (Global audiences -- Graphics and images)

Consider the implications for images in information that will be translated into a bidirectional language such as Arabic or Hebrew. Directional references (left/right arrows) in text associated with images may be mirrored. Use words like "start," "end," "next," and "previous" instead of "right" or "left."

- Incorrect: `Click the right arrow to proceed.`
- Correct: `Click the next arrow to proceed.`

`IBM-Grammar-139` | **warning** | Source: IBM Style (Global audiences -- Graphics and images)

Do not use national flags in documentation. Flags may be misinterpreted as endorsement, some countries are sensitive about flag display context, and the Paris Convention prohibits flags in trademarks.

- Incorrect: Using a flag icon to represent a country or language selection.
- Correct: Use the country or language name as a text label.

`IBM-Grammar-140` | **warning** | Source: IBM Style (Global audiences -- Graphics and images)

Be careful about using geographical maps. Border misrepresentations can have major implications, geographical information (boundaries, country names) changes continually and must be updated, and translation of map content presents challenges.

- Incorrect: Including an outdated or unchecked map without disclaimers.
- Correct: If maps are required, verify current boundaries and consult geographic specialists.

`IBM-Grammar-141` | **suggestion** | Source: IBM Style (LLM consumability)

In complex conceptual topics, include explicit statements and comparisons that address common or likely questions about the concept. LLMs cannot always infer accurate and complete ideas from information expressed over many paragraphs. This extends IBM-Grammar-076.

- Incorrect: Spreading a concept explanation across many paragraphs without summary statements.
- Correct: `Unlike batch processing, stream processing handles data in real time as it arrives.`

`IBM-Grammar-142` | **suggestion** | Source: IBM Style (Mobile)

Use mobile-specific terminology for touch actions. For mobile content, use verbs such as "double-tap," "drag," "hold," "pinch," "slide," "swipe," and "tap" instead of desktop mouse verbs ("click," "double-click," "right-click"). If content will be viewed on both mobile and desktop, use generic verbs like "select."

- Incorrect: `Click the menu icon.` (in mobile-only content)
- Correct: `Tap the menu icon.`

`IBM-Grammar-143` | **warning** | Source: IBM Style (Tone -- Guidance for conveying appropriate tone)

Avoid unnecessary or inappropriate jargon. Terms such as "ACID compliant" and "CRUD" may not be understood by all audiences. Additionally, avoid phrasing that could be interpreted as offensive or inappropriate.

- Incorrect: `Take a dump of the database.`
- Correct: `Generate a memory dump of the database.`

`IBM-Grammar-144` | **warning** | Source: IBM Style (Tone -- Guidance for conveying appropriate tone)

Avoid figurative use of military terms. Do not use phrases such as "blow away the competition," "kill the critics," "collateral damage," "drop a bombshell," "surgical strike," "weaponize your marketing approach," or "convene a digital war room." This extends RH-Grammar-27.

- Incorrect: `This feature will blow away the competition.`
- Correct: `This feature provides a significant competitive advantage.`

`IBM-Grammar-145` | **warning** | Source: IBM Style (Tone -- Guidance for conveying appropriate tone)

Avoid religious references in technical content. Do not use phrases such as "Let there be data," "And we saw the data, and it was good," "Like the good Samaritan," or "Cloud computing casts out the inefficiencies." This extends RH-Grammar-27.

- Incorrect: `Let there be data, and there was data.`
- Correct: `The system generated the initial data set.`

`IBM-Grammar-146` | **warning** | Source: IBM Style (Tone -- Guidance for conveying appropriate tone)

Avoid pop culture references in technical content. References to movies, TV shows, sports, or current events may not be understood by global audiences and can become dated quickly. This extends RH-Grammar-27.

- Incorrect: `May the data be with you.`
- Correct: `Use the data to guide your decisions.`

`IBM-Grammar-147` | **suggestion** | Source: IBM Style (Tone -- Guidance for conveying appropriate tone)

Use casual expressions in error messages with care. Error messages should be clear and helpful. Overly informal tone in error messages can frustrate users who are already encountering problems.

- Incorrect: `Oops! Something went wrong. Our bad!`
- Correct: `An error occurred. Check the log file for details.`

---

## From language-grammar.txt (Language & Grammar section)

`IBM-Grammar-148` | **suggestion** | Source: IBM Style (Articles - Indefinite article with file extensions)

When determining "a" or "an" for a file name extension, assume the period is pronounced as "dot" and use the article accordingly. For example, ".exe" starts with a "dot" sound (consonant), so it takes "a."

- Incorrect: `Save the document as an .exe file.`
- Correct: `Save the document as a .exe file.`

`IBM-Grammar-149` | **warning** | Source: IBM Style (Capitalization - Headline-style capitalization)

For headline-style capitalization, capitalize the initial letter of all nouns, pronouns, adjectives, verbs, adverbs, and subordinating conjunctions (after, although, because, before, how, if, than, that, though, until, when, where, whether, while). Do not capitalize articles (a, an, the), coordinating conjunctions (and, but, for, nor, or, so, yet), prepositions, or "to" in infinitives, unless they are the first or last word.

- Incorrect: `Configuring The Node Port Service range`
- Correct: `Configuring the Node Port Service Range`

`IBM-Grammar-150` | **warning** | Source: IBM Style (Capitalization - Abbreviation spelled-out forms)

Confirm the capitalization for the spelled-out form of an abbreviation. Many spelled-out abbreviations do not require initial uppercase letters. Do not capitalize letters in the middle of a word to show the origin of an initialism.

- Incorrect: `Graphical User Interface (GUI)` / `eXtensible Markup Language (XML)`
- Correct: `graphical user interface (GUI)` / `Extensible Markup Language (XML)`

`IBM-Grammar-151` | **warning** | Source: IBM Style (Capitalization - Figures, glossaries, general text)

Use sentence-style capitalization for figure captions and callouts in figures and illustrations. Use lowercase for glossary terms unless the term is a proper noun; use sentence-style capitalization for glossary definitions. Do not create terms with internal uppercase letters (for example, "CopyPool" should be "copy pool"). Do not start a sentence with a lowercase term; rewrite the sentence instead.

- Incorrect: `CopyPool is configured automatically.`
- Correct: `The copy pool is configured automatically.`

`IBM-Grammar-152` | **suggestion** | Source: IBM Style (Capitalization - Content type mapping)

Use sentence-style capitalization for titles and headings in online information, websites, presentations, tutorials, samples, white papers, and marketing content. Use headline-style capitalization for titles of books, CDs, stand-alone information units (such as quick start guides), events, training courses, and videos.

- Incorrect: `Getting Started With Your New Application` (headline-style for a web page heading)
- Correct: `Getting started with your new application` (sentence-style for a web page heading)

`IBM-Grammar-153` | **warning** | Source: IBM Style (Capitalization - Hyphens in headings)

For sentence-style headings, capitalize only the first element of a hyphenated word unless a subsequent element is a proper noun or proper adjective. For headline-style headings, capitalize the first element, the last element, and any element that is not an article, preposition, or coordinating conjunction.

- Incorrect (sentence-style): `Case-Sensitive languages`
- Correct (sentence-style): `Case-sensitive languages`
- Correct (headline-style): `Self-Contained Sensors`

`IBM-Grammar-154` | **warning** | Source: IBM Style (Capitalization - Nouns: common nouns and titles)

Do not capitalize common nouns even when they describe roles or concepts. Civil titles, professional titles, and military ranks are usually lowercase, except when the title immediately precedes a personal name or for reasons of courtesy or diplomacy.

- Incorrect: `The Software Engineer configures the Administrator account.`
- Correct: `The software engineer configures the administrator account.`
- Correct: `President Lincoln signed the document.`

`IBM-Grammar-155` | **warning** | Source: IBM Style (Capitalization - Tables)

Use sentence-style capitalization for table cell contents, column headings, row labels, and table captions.

- Incorrect: `| Server Name | IP Address | Status Code |`
- Correct: `| Server name | IP address | Status code |`

`IBM-Grammar-156` | **warning** | Source: IBM Style (Capitalization - User interfaces)

When writing about an item displayed in a product interface, match the capitalization and spelling of the item as it appears in the interface, even if it does not follow standard style rules. If a product does not have interface design guidelines, use sentence-style capitalization for all interface elements.

- Incorrect: Changing the capitalization of a UI element to match your style guide when it differs in the product.
- Correct: `Click **SAVE CHANGES** to apply your settings.` (matching the UI exactly)

`IBM-Grammar-157` | **warning** | Source: IBM Style (Abbreviations - Redundant expansions)

When spelling out an abbreviation, do not include wording that repeats part of the spelled-out version. This is known as "RAS syndrome" (redundant acronym syndrome). For example, do not write "PIN number" because "N" already stands for "number."

- Incorrect: `Enter your PIN number.` / `Use the ATM machine.`
- Correct: `Enter your PIN.` / `Use the ATM.`

`IBM-Grammar-158` | **warning** | Source: IBM Style (Abbreviations - When to use and when NOT to use)

Do not use an abbreviation if it creates an inappropriate or undesirable letter combination, or if it might be a registered trademark for a different product. When in doubt, verify that the abbreviation does not conflict with existing trademarks.

- Incorrect: Creating an abbreviation without checking if it is already trademarked.
- Correct: Verify that a new abbreviation does not conflict with existing trademarks before using it.

`IBM-Grammar-159` | **suggestion** | Source: IBM Style (Abbreviations - Glossary formatting)

In a glossary, format abbreviation entries as follows: for the abbreviation entry, provide a "See" reference pointing to the spelled-out term (do not provide a definition). For the spelled-out term entry, provide the definition and include the abbreviated term in parentheses after the spelled-out term.

- Incorrect: `GUI: A visual interface for interacting with software.`
- Correct: `GUI: See graphical user interface.` and `graphical user interface (GUI): A visual interface for interacting with software.`

`IBM-Grammar-160` | **suggestion** | Source: IBM Style (Abbreviations - Periods consistency)

Content might contain a mix of abbreviations with and without periods. Be consistent within the content asset. Abbreviations that represent names requiring periods should retain them.

- Incorrect: `The US Customs and Border Protection (CBP) is a U.S. entity.` (inconsistent "US" vs "U.S.")
- Correct: `The U.S. Customs and Border Protection (CBP) is a U.S. entity.`

`IBM-Grammar-161` | **suggestion** | Source: IBM Style (Inclusive language - Accessibility)

All products and solutions, and the information that supports them, must meet accessibility standards for use by people of all abilities. Documentation must comply with applicable accessibility requirements.

- Incorrect: Omitting alt text for images, neglecting keyboard navigation descriptions.
- Correct: Provide alt text for all images, describe keyboard navigation alternatives for mouse-based actions.

`IBM-Grammar-162` | **warning** | Source: IBM Style (Plurals - Numbers)

For both numerals and numbers expressed as words, form the plural by adding "s" alone. When referencing zero objects, use the plural form.

- Incorrect: `the 1980's and 1990's` / `Your account has zero active service.`
- Correct: `the 1980s and 1990s` / `Your account has zero active services.`

`IBM-Grammar-163` | **suggestion** | Source: IBM Style (Possessives - "your" usage)

You can use "your" in reference to an asset after the asset has been customized by the user. Before the user has interacted with an asset, use "the" instead.

- Incorrect: `Download your dataset.` (before the user has any dataset)
- Correct: `Download the dataset. After you curate the data to fit your use case, save your dataset.`

`IBM-Grammar-164` | **warning** | Source: IBM Style (Pronouns - Singular "they" exception)

If you refer to a person of unspecified gender and none of the other techniques (imperative, second person, plural nouns) apply, you can use singular "they," "their," or "themselves" with a plural verb. However, generally do not pair a singular noun with a plural pronoun; rewrite using plural nouns instead.

- Incorrect: `An employee is expected to clean their work area.` (singular noun + plural pronoun)
- Correct: `All employees are expected to clean their work areas.`
- Acceptable: `The award supported a marketing student in the completion of their degree studies.` (singular "they" as last resort)

`IBM-Grammar-165` | **warning** | Source: IBM Style (Pronouns - Chatbot and virtual assistant pronouns)

To refer to a chatbot or virtual assistant, use the pronoun "it." If possible, rewrite the text to avoid using a pronoun entirely. Do not use gendered pronouns for chatbots or virtual assistants.

- Incorrect: `Alexa can respond to user questions. She can manage shopping lists.`
- Correct: `The virtual assistant can respond to user questions. It can manage shopping lists.`

`IBM-Grammar-166` | **suggestion** | Source: IBM Style (Pronouns - Acceptable first-person contexts)

First-person pronouns are acceptable in the following contexts: articles, white papers, and blogs with named authors; pre-sales content fostering a conversational tone; FAQ question portions; videos where presenters are visible; user interfaces with informal and supportive tone; requests for personal information where the user benefits from knowing the reason; calls to action, emails, and event invitations; and content addressing named persons. This extends RH-Grammar-13.

- Incorrect: `We recommend upgrading your cluster.` (in a product doc without named author)
- Correct: `We recommend upgrading your cluster.` (in a blog post with named author)

`IBM-Grammar-167` | **suggestion** | Source: IBM Style (Pronouns - Third person)

Use the third person to describe concepts, facts, and results. The third person focuses on the information being presented. Most technical information is about things, not people, so the third person is indicated by nouns and third-person pronouns such as "it" and "they."

- Incorrect: `You will see that the system processes the request.`
- Correct: `The system processes the request.`

`IBM-Grammar-168` | **warning** | Source: IBM Style (Subject-verb agreement - Collective nouns)

Collective nouns usually are treated as singular entities and take a matching singular verb. When group members act separately, use a modifier such as "members" or "players" with a plural verb rather than treating the collective noun as plural.

- Incorrect: `The team discuss their preferences each morning.`
- Correct: `The team presents its findings this afternoon.` (team as unit)
- Correct: `The team members discuss their preferences each morning.` (individual action)

`IBM-Grammar-169` | **warning** | Source: IBM Style (Spelling - Extended US English table)

Use US English spelling in all publications. The following additional US vs. non-US spelling pairs supplement IBM-Grammar-111.

| Not US spelling | US spelling |
|---|---|
| artefact | artifact |
| authorise | authorize |
| axe | ax |
| behaviour | behavior |
| cypher | cipher |
| fulfil | fulfill |
| learnt | learned |
| mould | mold |
| orientated | oriented |
| paycheque | paycheck |
| practise (verb) | practice |
| rateable | ratable |
| sizeable | sizable |
| supercede | supersede |

- Incorrect: `The artefact was sizeable and the behaviour was learnt.`
- Correct: `The artifact was sizable and the behavior was learned.`

`IBM-Grammar-170` | **suggestion** | Source: IBM Style p63

Avoid common conversational-style mistakes: (1) making everything a question or exclamation, (2) overusing sentence fragments, (3) overusing punctuation for effect, (4) attempting humor that is not universal or timeless, (5) forgetting global audience and translation needs.

`IBM-Grammar-171` | **suggestion** | Source: IBM Style p63

Target an average sentence length of 32 words or fewer and vary sentence lengths for readability.

`IBM-Grammar-172` | **warning** | Source: IBM Style p64

Avoid emoticons (also called smileys) in documentation written for global audiences.

`IBM-Grammar-173` | **warning** | Source: IBM Style p66

Do not use nouns as verbs (e.g., "actioned," "solutioning"). Use the correct verb form.

- Incorrect: `He actioned the request.`
- Correct: `He fulfilled the request.`

`IBM-Grammar-174` | **suggestion** | Source: IBM Style p68

Define product-specific terms or terms used in a special way in a product glossary, or explain them in the text.

`IBM-Grammar-175` | **suggestion** | Source: IBM Style p71 (marketing)

In marketing content, the term "enable" is permitted in anthropomorphic usage when content focuses on a solution/product and emphasizes what the product does.

`IBM-Grammar-176` | **suggestion** | Source: IBM Style p71 (marketing)

In marketing content, the serial comma is optional. Do not include it before a conjunction preceding the final item unless needed for clarity.

`IBM-Grammar-177` | **suggestion** | Source: IBM Style p72 (marketing)

In marketing content, some idiom use is acceptable if translations exist in official resources. Jargon can be used with caution when appropriate for the audience and readily understood. Avoid terms that could be misinterpreted as offensive.

`IBM-Grammar-178` | **suggestion** | Source: IBM Style p72 (marketing)

In marketing content, terms of politeness ("please," "thank you") are allowed in responses to web form submissions, emails, invitations, and proposal support documents.

`IBM-Grammar-179` | **suggestion** | Source: IBM Style p72 (marketing)

In marketing content, always omit "that" when a dependent clause immediately follows a form of the verb "to say."

`IBM-Grammar-180` | **suggestion** | Source: IBM Style p78

Write content that is as universal and timeless as possible. Content targeted to a specific reader or anchored in a specific place and time might become less effective or offend readers.

`IBM-Grammar-181` | **suggestion** | Source: IBM Style p62 (AI assistants)

When providing an example of a prompt for a reader to copy and paste into an AI chat, use a code block. When providing multiple examples of single-sentence prompts, use an unordered list. When providing the results of a prompt, use a blockquote.

- Incorrect: Presenting a copy-paste prompt as regular paragraph text
- Correct: Presenting a copy-paste prompt in a code block, multiple single-sentence prompt examples in a bulleted list, and prompt results in a blockquote

`IBM-Grammar-182` | **warning** | Source: IBM Style p62 (AI assistants)

Use a consistent AI label to indicate whenever artificial intelligence is being used to generate responses. The AI assistant must display a label identifying its output as AI-generated content. This ensures transparency and compliance with applicable disclosure laws.

- Incorrect: Presenting AI-generated responses without any label or indicator
- Correct: Including a consistent label such as "AI-generated" on all responses produced by an AI assistant

`IBM-Grammar-183` | **suggestion** | Source: IBM Style p109 (pronouns)

When referring to a named non-IBM organization, use the personal pronouns "they," "them," and "their." Use "we," "us," and "our" when referring to your own organization. Use "it" for an unnamed company, or "they" for more than one unnamed company.

- Incorrect: Acme Corporation announced that it will release a new product (using "it" for a named organization)
- Correct: Acme Corporation announced that they will release a new product

`IBM-Grammar-184` | **warning** | Source: IBM Style p109 (pronouns)

Ensure the noun to which a pronoun refers is clear. Avoid sentences in which a pronoun can refer to more than one noun or refers to an unstated noun.

- Incorrect: Maria told Susan that her report was late (ambiguous "her")
- Correct: Maria told Susan that Susan's report was late

`IBM-Grammar-185` | **warning** | Source: IBM Style p111-112 (relative pronouns)

Use "that" (without a comma) for restrictive clauses. Use "which" (preceded by a comma) for nonrestrictive clauses. Use "who" (not "that" or "which") to refer to a person. Use "whose" for both animate and inanimate objects.

- Incorrect: The server which handles authentication is down; The user that logged in first
- Correct: The server that handles authentication is down; The user who logged in first

`IBM-Grammar-186` | **warning** | Source: IBM Style p111 (pronouns)

Do not use the pronoun "it" to refer to a person. If possible, rewrite to avoid the pronoun. To refer to a chatbot or AI assistant, use "it."

- Incorrect: When the user logs in, it sees a dashboard
- Correct: When the user logs in, the user sees a dashboard; The chatbot processes the request and it returns a response

`IBM-Grammar-187` | **warning** | Source: IBM Style p113 (verbs)

Do not use verb forms as nouns or adjectives. Use the corresponding noun form instead.

- Incorrect: After the compile; the debug function; during the install
- Correct: After the compilation; the debugging function; during the installation

`IBM-Grammar-188` | **suggestion** | Source: IBM Style p114 (verbs)

Do not omit the verb from the second coordinate clause in a sentence with two coordinate clauses.

- Incorrect: The file names are displayed in uppercase characters and the other file attributes in lowercase characters
- Correct: The file names are displayed in uppercase characters, and the other file attributes are displayed in lowercase characters

`IBM-Grammar-189` | **warning** | Source: IBM Style p114 (dangling modifiers)

When using a verb phrase with a participle at the beginning of a sentence, ensure it modifies the correct subject. Avoid dangling modifiers.

- Incorrect: Having configured your environment, the program is ready to be used
- Correct: After you configure your environment, you can use the program

`IBM-Grammar-190` | **suggestion** | Source: IBM Style p114 (mood)

Use the imperative mood for instructions and procedures. Use the indicative mood for facts and explanations. Do not use the subjunctive mood in technical documentation.

- Incorrect: It is important that the file be saved before proceeding; If you were to save the file
- Correct: Save the file before proceeding; If you save the file

`IBM-Grammar-191` | **warning** | Source: IBM Style p116 (subject-verb agreement)

When subjects are joined by "or" or "nor," the verb agrees with the subject that is closer to the verb.

- Incorrect: Neither service nor support are included; Either the editor or the writers runs the tool
- Correct: Neither service nor support is included; Either the editor or the writers run the tool

`IBM-Grammar-192` | **suggestion** | Source: IBM Style p65 (self-referential text exception)

Self-referential text is acceptable in speaker notes for learning modules and tutorials, even though it should be avoided in standard technical documentation.

- Incorrect: In this topic, we describe how to configure the server (in standard documentation)
- Correct: In this module, we walk through configuring the server (in learning module speaker notes)

`IBM-Grammar-193` | **warning** | Source: IBM Style p67 (global audiences)

Use "given name" and "surname" instead of "first name" and "last name" for global-audience content, because naming conventions vary by culture.

- Incorrect: Enter your first name and last name
- Correct: Enter your given name and surname

`IBM-Grammar-194` | **suggestion** | Source: IBM Style p67 (global audiences)

Do not use fictitious or made-up terms in examples. Use terms that can be translated and understood by a global audience.

- Incorrect: Enter a value such as "didget" or "gidget" in the field
- Correct: Enter a value such as "widget" or "component" in the field

`IBM-Grammar-195` | **warning** | Source: IBM Style p68 (global audiences)

Do not use programming commands, product entity names, or UI labels as generic verbs or nouns in running text. This misuse confuses readers and causes translation problems.

- Incorrect: DROP the object from the database; The module is LOADed into memory
- Correct: To delete an object, issue the DROP statement; The module is loaded into memory

`IBM-Grammar-196` | **warning** | Source: IBM Style p225-226 (geographic terminology)

Use current, correct geographic terminology. Do not use outdated terms. Do not use "state" for a province, "country" for a region, or other imprecise geographic terms.

- Incorrect: Bombay; Ceylon; The country of Hong Kong
- Correct: Mumbai; Sri Lanka; Hong Kong SAR of the PRC

`IBM-Grammar-197` | **suggestion** | Source: IBM Style p226 (geographic abbreviations)

Do not abbreviate geographic regions in general text. Spell out state and province names unless the abbreviation is internationally recognized or defined on first use.

- Incorrect: The data center is located in OR
- Correct: The data center is located in Oregon

`IBM-Grammar-198` | **suggestion** | Source: IBM Style p226 (geographic capitalization)

Capitalize places on maps and derived proper nouns. Use lowercase for compass directions and directional adjectives. Capitalize regional terms accepted as place names but use lowercase for derived adjectives.

- Incorrect: The server is in the west coast data center; a Western climate
- Correct: The server is in the West Coast data center; a western climate

`IBM-Grammar-199` | **suggestion** | Source: IBM Style p226-227 (geographic context)

Provide sufficient context for geographic references. Consider audience familiarity and potential confusion between locations with the same name in different regions.

- Incorrect: The office is in Cambridge
- Correct: The office is in Cambridge, Massachusetts
