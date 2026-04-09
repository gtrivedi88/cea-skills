# Links and references rules

## Cross-references

`RH-Link-01` | **warning** | Source: RH
Include cross-references only when necessary. If the information is critical, consider reproducing it instead of cross-referencing.

- Incorrect: `See Section 3.2, "Installing the Package" for details.`
- Correct: `For more information about <topic>, see xref:<link>[<link_text>].`

`IBM-Link-01` | **warning** | Source: IBM
Use lowercase for _appendix_, _chapter_, _figure_, _table_, and _volume_ in cross-references when referred to generically. Do not abbreviate _chapter_, _part_, or _volume_. Give readers a reason for the cross-reference.

- Incorrect: `See Chapter 5.`
- Correct: `For detailed information about error codes, see chapter 5.`

`IBM-Link-10` | **warning** | Source: IBM
When cross-referencing within the same document, always tell the reader WHY you are referring them elsewhere. Use a brief cross-reference only when the reason is obvious from context.

- Incorrect: `See Chapter 5.`
- Correct: `For detailed information about configuring TLS, see Chapter 5.`

`IBM-Link-11` | **suggestion** | Source: IBM
When referring to figures or tables, do not include captions in the reference.

- Incorrect: `See Figure 6, 'Data structures', on page 26.`
- Correct: `See Figure 6.`

`IBM-Link-12` | **warning** | Source: IBM
Use lowercase for: _appendix_, _bibliography_, _chapter_, _contents_, _figure_, _glossary_, _note_, _part_, _preface_, _table_, _volume_ when used in cross-references. Do not abbreviate _chapter_, _part_, or _volume_.

- Incorrect: `See Chapter 5` / `See Ch. 5`
- Correct: `See chapter 5`

`IBM-Link-13` | **suggestion** | Source: IBM
Do not send the reader back and forth needlessly. If cross-referenced information is essential, consider reproducing it inline while ensuring the reproduced content stays current.

## External links

`RH-Link-02` | **error** | Source: RH
Do not use bare URLs as link text. Always wrap URLs in meaningful link text. Do not use URL shorteners to replace full URLs.

- Incorrect: `See https://access.redhat.com/articles/12345 for details.`
- Correct: `For more information, see link:https://example.com[Configuring storage on RHEL].`

`RH-Link-03` | **warning** | Source: RH
Avoid links to external sites not owned by Red Hat or IBM; they can change and may imply endorsement. Prefer top-level pages over deep links. Do not use the `nofollow` link option unless absolutely necessary.

- Incorrect: `See link:https://randomblog.example.com/post/123[Random blog, nofollow].`
- Correct: Link only to authoritative upstream or vendor sites; omit `nofollow`.

`IBM-Link-14` | **warning** | Source: IBM
Link only to reliable, authoritative sites. Do not link to sites editable by unreliable contributors. Before linking to Wikipedia or wikis, evaluate whether the article is factual, current, and stable.

`IBM-Link-15` | **suggestion** | Source: IBM
Prefer explaining how to find information over providing a deep link. Deep links break over time. Three-tier strategy: (1) no link, explain how to find it; (2) link with explanation of how to find it; (3) direct deep link only when stable.

`IBM-Link-16` | **warning** | Source: IBM
Open links in a new browser window/tab when readers are mid-procedure and would lose their place. Open in the current window when the link is a "Next" step. Always include a visual or written indicator when a link opens in a new location.

`IBM-Link-17` | **warning** | Source: IBM
No highlighting on web addresses (the linked label gets highlighting, not the URL). No trailing forward slash on URLs. Never hyphenate or line-break a URL to improve readability -- break only after `/` or `//`. If a URL ends a sentence, follow with a period, but if the link text ends in `?` or `!`, do not add a period.

`IBM-Link-18` | **suggestion** | Source: IBM
Use "see" or "go to" to direct readers. Use "on" for location ("on the website"). Use "from" for downloads. Do not place a colon between the verb/preposition and the link text.

- Incorrect: `More information is available at: IBM Software.`
- Correct: `More information is available on the IBM Software website.`

`IBM-Link-20` | **error** | Source: IBM
Use only IANA-reserved example domains in documentation: `example.com`, `example.net`, `example.org`, `example.edu`. Do not use made-up domains that could resolve to real sites. For email examples, use `username@example.com`.

## Link text

`RH-Link-04` | **error** | Source: RH
Use descriptive, meaningful link text that conveys the destination and makes sense out of context for screen readers. Avoid generic text such as "click here", "this link", or "read more".

- Incorrect: `To install the product, click link:https://example.com[here].`
- Correct: `See link:https://example.com[Installing ProductName on RHEL].`

`IBM-Link-02` | **error** | Source: IBM
When cross-referencing figures or tables, refer by number only. Do not include the caption in the reference text.

- Incorrect: `See figure 6, "Data structures", on page 26.`
- Correct: `See figure 6 on page 26.`

## Links to Red Hat Knowledgebase articles

`RH-Link-05` | **warning** | Source: RH
Use the Knowledgebase article title as link text, or use descriptive running text. When not in running text, call out that it is a Knowledgebase article. In **Additional resources**, append `(Red Hat Knowledgebase)` after the title.

- Incorrect: `See link:https://access.redhat.com/solutions/12345[this article].`
- Correct: `* link:https://access.redhat.com/solutions/12345[Does RHEL 7 support online resize of disk partitions?] (Red Hat Knowledgebase)`

## Footnotes

`IBM-Link-03` | **suggestion** | Source: IBM
Avoid footnotes. Use them only when inline inclusion would disrupt the text. Use superscript numerals (not asterisks) numbered consecutively per chapter starting at 1. Cite sources in footnotes as: ^n^ "_Title_," Author, date, (URL).

- Incorrect: `This operation is idempotent.*`
- Correct: `This operation is idempotent.^1^` with `^1^ "_Data Age 2025_," IDC, 12 November 2019.`

## Citations

`IBM-Link-04` | **error** | Source: IBM
Never cite a generative AI model as a source for facts or content. Always verify AI output and cite the original source.

- Incorrect: `According to ChatGPT, the default port for HTTPS is 443.`
- Correct: `The default port for HTTPS is 443 (IETF RFC 2818).`

`IBM-Link-05` | **warning** | Source: IBM
Link to and cite only reliable, authoritative sites. Confirm references are current and available. Ensure readers know what they will find at the destination.

- Incorrect: `For more information, see link:https://random-wiki.example.com[this wiki page].`
- Correct: `For more information, see link:https://www.w3.org/TR/xmlenc-core[_XML Encryption Syntax and Processing_] on the W3C site.`

`IBM-Link-19` | **suggestion** | Source: IBM
When citing a publication in a preface/bibliography, use a short title in italic. When there is no preface/bibliography, use the full title in italic and include the document number in regular font separated by a comma.

## Names and titles

`IBM-Link-06` | **warning** | Source: IBM
When referring to a person with their job title, use headline-style capitalization for the title. When using a title generically without a name, use sentence-style case.

- Incorrect: `Arvind Krishna, president and chief executive officer, IBM`
- Correct: `Arvind Krishna, President and Chief Executive Officer, IBM`
- Correct (generic): `The chief financial officer is expected to announce earnings.`

`IBM-Link-07` | **suggestion** | Source: IBM
On first mention use the full name; on subsequent mentions use the title and last name consistently.

- Incorrect: `Dr. Marie Curie shared the 1903 Nobel Prize. Marie won the 1911 prize.`
- Correct: `Dr. Marie Curie shared the 1903 Nobel Prize. Dr. Curie won the 1911 prize.`

## Product and service names

`IBM-Link-08` | **error** | Source: IBM
The first reference to a product in each topic must include the full official name preceded by the company name with the designated trademark symbol. Use the product name as an adjective with a generic noun, never as a standalone noun. Do not alter its capitalization.

- Incorrect: `With IMS, you can ...`
- Correct: `With an IBM IMS(TM) subsystem, you can ...`

`IBM-Link-09` | **warning** | Source: IBM
Do not abbreviate product or service names unless approved by branding and legal. Write out names in full on first mention; use an approved short name thereafter. Do not use internal code names in external content. Do not use the possessive form of product names.

- Incorrect: `Use Rational Software Architect's views to model systems.`
- Correct: `Use the views in Rational Software Architect to model systems.`

## Upstream project links

`RH-Link-06` | **warning** | Source: RH SSG p34

Links to upstream project sites (such as GitHub, kernel.org, or community wikis) are considered external links. Do not link to upstream documentation when equivalent downstream (Red Hat) documentation exists. Link upstream only when there is no downstream alternative or when explicitly required for Technology Preview features.

- Incorrect: `For more information about configuring SELinux, see the link:https://github.com/SELinuxProject/selinux-notebook[SELinux Notebook on GitHub].` (when a RHEL guide covers the same topic)
- Correct: `For more information about configuring SELinux, see link:https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/9/html/using_selinux/[Using SELinux] in the RHEL documentation.`

`RH-Link-07` | **warning** | Source: RH SSG p45

When linking to upstream documentation for a Technology Preview feature, explicitly note that the link points to upstream docs. Include such links only when requested by stakeholders and pair them with a link to a verified Knowledgebase article when available.

- Incorrect: `For more information, see link:https://upstream-project.example.org/docs[the project documentation].`
- Correct: `For more information, see the upstream link:https://upstream-project.example.org/docs[project documentation]. You can also refer to link:https://access.redhat.com/articles/12345[Technology Preview known issues] (Red Hat Knowledgebase).`

## Deep link legal notices

`RH-Link-08` | **error** | Source: RH SSG p34-35

When possible, link to a top-level page rather than a deep link. Deep links can break more frequently and can inadvertently bypass a site's legal notices, terms of service, or cookie consent pages. If you must use a deep link to a third-party site, verify that the target page is stable and that readers will still encounter any required legal notices.

- Incorrect: `See link:https://thirdparty.example.com/docs/internal/api/v2/config#section-4[this configuration reference].` (deep link that bypasses the site's legal notices)
- Correct: `See the link:https://thirdparty.example.com/docs[Configuration documentation] on the ThirdParty site.`

## Bare URL exceptions

`RH-Link-09` | **warning** | Source: RH SSG p34-35

Do not use bare URLs as link text. However, bare URLs are acceptable when the URL itself is the content the reader needs, such as in code examples, configuration files, or command-line output. In those cases, use hyperlinks only if the URL is an example URL that is otherwise inaccessible to users.

- Incorrect: `For more information, see https://access.redhat.com/articles/12345.`
- Correct (running text): `For more information, see link:https://access.redhat.com/articles/12345[Configuring the storage backend].`
- Correct (code block): In a code block, showing a bare URL is acceptable:
  ```
  [source,yaml]
  ----
  collections:
    - name: amazon.aws
      source: https://galaxy.ansible.com/api/v2/collections
  ----
  ```

## Link text best practices

`RH-Link-10` | **warning** | Source: RH SSG p35

Use a concise sentence or sentence fragment as link text. The link text must contextually describe what the reader will find at the target so they can decide whether to leave their current location. Do not use generic phrases such as "click here", "this link", "this page", "read more", or "more information".

- Incorrect: `To learn about storage, click link:https://example.com[here].`
- Incorrect: `link:https://example.com[This link] contains storage information.`
- Correct: `For more information about storage, see link:https://example.com[Configuring persistent storage on RHEL 9].`

## Cross-reference formatting in AsciiDoc

`RH-Link-11` | **warning** | Source: RH SSG p34

Use the `xref:` macro for cross-references within the same document set. Include descriptive link text in square brackets. Introduce the cross-reference with a phrase that explains why the reader should follow it, such as "For more information about <topic>".

- Incorrect: `See xref:proc_installing-the-package.adoc[].` (empty link text; reader has no context)
- Correct: `For more information about installing the package, see xref:proc_installing-the-package.adoc[Installing the package].`

`RH-Link-12` | **warning** | Source: RH SSG p34

Use the `link:` macro (not `xref:`) for external links. Always include descriptive text in the square brackets.

- Incorrect: `See xref:https://access.redhat.com/articles/12345[Article].` (xref used for an external URL)
- Correct: `For more information about <topic>, see link:https://access.redhat.com/articles/12345[Configuring storage on RHEL].`

## Linking to assemblies vs modules

`RH-Link-13` | **warning** | Source: RH SSG p34

When cross-referencing modular documentation, link to the assembly (the user-facing page) rather than to an individual module. Modules can be reused across assemblies, so linking directly to a module can produce ambiguous or broken references.

- Incorrect: `For more information, see xref:ref_storage-parameters.adoc[Storage parameters].` (links to a reference module that may appear in multiple assemblies)
- Correct: `For more information, see xref:assembly_configuring-storage.adoc[Configuring storage].` (links to the assembly that includes the module)

## Online information checklists

`IBM-Link-21` | **warning** | Source: IBM Style p220

Before linking to online information, verify the following: (1) the reference is a reliable source of information, (2) the reference does not read as an endorsement when none is intended, (3) the reference is current and available, and (4) readers will know what they can expect to find at the destination. Apply all four checks before publishing any external link.

- Incorrect: `For more details, see link:https://some-unknown-blog.example.com/post/456[this post].` (reliability and endorsement not evaluated)
- Correct: `For more information, see the link:https://www.w3.org/TR/WCAG21/[Web Content Accessibility Guidelines (WCAG) 2.1] on the W3C website.` (authoritative, current, descriptive)

## Citations for publications

`IBM-Link-22` | **warning** | Source: IBM Style p217-218

When citing a publication listed in a preface or bibliography, use a short title in italic font and do not include the document number. When no preface or bibliography exists, use the full title in italic font and provide the document number in regular font, separated by a comma.

- Incorrect: `For more information, see the Programming Reference guide.` (title not italicized, no document number)
- Correct (with bibliography): `For syntax details, see the _Programming Reference_.`
- Correct (without bibliography): `For more information, see _Introducing the IBM 9370 System_, GA24-4031.`

`IBM-Link-23` | **warning** | Source: IBM Style p222

Citations for periodicals (journal articles, magazine articles) should include: full name(s) of author(s), title and subtitle of article or column in double quotation marks, title of periodical in italic font, issue information (volume, issue number, date), page reference where appropriate, and a URL for online periodicals.

- Incorrect: `See the Boyden article in Maclean's magazine about the Gulf oil spill.`
- Correct: `Joseph Boyden. "The Lessons Not Learned from the Gulf Coast Oil Spill." _Macleans_, May 2, 2011. https://www.macleans.ca/news/world/spilling-over/`

`IBM-Link-24` | **warning** | Source: IBM Style p219

For CD and DVD titles, use an italic font. Do not italicize references to generic types of CDs and DVDs. For webcasts, web conferences, and online broadcasts, use an italic font for the title.

- Incorrect: `Insert the Installation Disc 2 in the CD-ROM drive.`
- Correct: `Insert _Installation Disc 2_ in the CD-ROM drive.`

`IBM-Link-25` | **warning** | Source: IBM Style p219

For blog citations, use an italic font for the blog title. For entries within a blog, use double quotation marks.

- Incorrect: `See the "What would it take" entry in the Thoughts on Cloud blog.`
- Correct: `See the "What would it take to measure the true performance of a cloud" entry in the _Thoughts on Cloud_ blog.`

## Footnote usage and formatting

`IBM-Link-26` | **warning** | Source: IBM Style p224

Avoid footnotes. Use a footnote only when the information must be presented but including it inline would disrupt the text. Use superscript numerals (not asterisks) to denote footnotes; number them consecutively per chapter or topic starting at 1. Use a dagger symbol instead of a numeral only when the subject matter could cause a superscript numeral to be mistaken for a mathematical symbol.

- Incorrect: `This operation is idempotent.*` (asterisk used as footnote marker)
- Correct: `This operation is idempotent.^1^` with footnote: `^1^ For details on idempotency guarantees, see the API reference.`

`IBM-Link-27` | **suggestion** | Source: IBM Style p224

When using a footnote to cite information from another source, use a superscript number in the text and the following format in the footnote list: ^n^ "_Title of the source_," Author, company/publication/website name, date, (written-out link, if applicable). Reuse the same footnote number if the same source is cited elsewhere in the document.

- Incorrect: `^1^ Data Age 2025, IDC` (incomplete citation)
- Correct: `^1^ "_Data Age 2025_," IDC, 12 November 2019. https://www.seagate.com/files/www-content/our-story/trends/files/idc-seagate-dataage-whitepaper.pdf`

## Figure and table references in text

`IBM-Link-28` | **warning** | Source: IBM Style p216, p219

When referring to figures or tables in text, use correct capitalization and appropriate placement. Use lowercase for the words _figure_ and _table_ when referred to generically in cross-references. Do not include captions in the reference. Always introduce a table or figure with a sentence that immediately precedes it.

- Incorrect: `See Figure 6, "Data structures", on page 26.`
- Correct: `See figure 6 on page 26.`

`IBM-Link-29` | **warning** | Source: IBM Style p216

When a reference is not near the table or figure, use the word _table_ or _figure_ in regular text (italic is used for emphasis only; do not italicize in cross-references). If a document uses both figures and tables with page numbers or hypertext links, include page numbers or links in cross-references to help the reader distinguish between _figure x_ and _table x_ references.

- Incorrect: `See _table 10_ in the appendix for the full list.` (unnecessary italic)
- Correct: `See table 10 in the appendix for the full list.`

`IBM-Link-30` | **suggestion** | Source: IBM Style p215

In table captions, do not include the word _table_, _chart_, or any other redundant word that is already conveyed by the numbering prefix, except when it is used to precede the number.

- Incorrect: `Table 2. System requirements table`
- Correct: `Table 2. System requirements`

## Multimedia citations

`IBM-Link-31` | **warning** | Source: IBM Style p223

Citations for videos, podcasts, and other recorded media should include some or all of the following: name of the person primarily responsible for the content (composer, writer, speaker), the title in quotation marks or italics, recording company or publisher name, identifying number if applicable, type of medium (DVD, podcast, YouTube), copyright/production/performance date, and a URL for online material.

- Incorrect: `See the CrashCourse video on the Constitution.`
- Correct: `CrashCourse. "The Constitution, the Articles, and Federalism: Crash Course in US History #8." _YouTube_ video, 13:03. March 21, 2013. https://youtu.be/bO7FQsCcbD8`

`IBM-Link-32` | **warning** | Source: IBM Style p223

For podcast citations, include the author, episode title in quotation marks, series title in italic, medium type, duration or identifier, access date, and URL.

- Incorrect: `Listen to the Notes from Spain podcast about Heading to the Costa de la Luz.`
- Correct: `Curtis, Ben. n.d. "Heading to the Costa de la Luz - Notes from Spain Podcast 71." Podcast audio. _Notes from Spain: Travel-Life-Culture_. _MP3_, _27:8_. Accessed March 30, 2009. http://www.notesfromspain.com/2008/05/22/heading-to-the-costa-de-la-luz-notes-from-spain-podcast-71/`

## Third-party content citations

`IBM-Link-33` | **error** | Source: IBM Style p222

When citing publications of other organizations or individuals, include them only when essential to the intended use of the information. Avoid value-judgment terms such as "useful", "good", or "indispensable" in annotated bibliographies, as such language may imply endorsement. Before quoting more than one sentence of text from a non-IBM publication, obtain approval from your legal department or product IP attorney.

- Incorrect: `This indispensable guide from ThirdParty Inc. explains the architecture.`
- Correct: `For information about the architecture, see _ThirdParty Architecture Reference_, ThirdParty Inc., 2024.`

`IBM-Link-34` | **warning** | Source: IBM Style p222

When citing third-party periodicals, present titles of standards (ISO, ANSI) in italic font. For periodical articles, include: author name(s), article title in double quotation marks, periodical name in italic, issue information, page reference, and URL if available online. If using footnotes, follow the standard footnote citation format.

- Incorrect: `See the ISO 27001 standard for security requirements.`
- Correct: `See _ISO/IEC 27001:2022, Information security, cybersecurity and privacy protection_ for security management requirements.`

## Quotation formatting

`IBM-Link-35` | **warning** | Source: IBM Style p223

When including a standalone quotation in web pages, presentations, or other published content: use short quotations (fewer than 165 characters), always include an attribution, and include the person's title and company or institution affiliation if the person is not globally known.

- Incorrect: `"Progress, not perfection."` (no attribution)
- Correct: `"Progress, not perfection." -- Rob Thomas, Senior Vice President, IBM Software`

`IBM-Link-36` | **suggestion** | Source: IBM Style p220

When citing a quotation, you can edit words and pronouns to be more inclusive. Use brackets to indicate that the quotation has been edited.

- Incorrect: `"Treat each case as an individual case, and give every man an opportunity to earn just as much money as he is capable of earning." -- Thomas J. Watson` (outdated language left unedited)
- Correct: `"Treat each case as an individual case, and give every [person] an opportunity to earn just as much money as [they are] capable of earning." -- Thomas J. Watson`

## Bibliography and references section formatting

`IBM-Link-37` | **warning** | Source: IBM Style p217-218

When your publication includes a preface or bibliography, list cited works using a short title in italic font that distinctively identifies the publication. Do not include the document number in the bibliography entry. When referring to the work in running text, point to the bibliography entry. When multiple publications share a common element in their titles, do not shorten references by omitting the common element.

- Incorrect: `See the _Db2 Administration Tool Installation and User's Guides_.` (combined title obscures individual publications)
- Correct: `See the _Db2 Administration Tool Installation Guide_ and the _Db2 Administration Tool User's Guide_.`

`IBM-Link-38` | **warning** | Source: IBM Style p218

When punctuating a title in a cross-reference: if a library name or full product name appears at the beginning of the title, end that portion with a colon. When a shortened product name is used, do not add punctuation between it and the rest of the title.

- Incorrect: `See Information Development Guideline Indexing, ZZ27-1987.`
- Correct: `See _Information Development Guideline: Indexing_, ZZ27-1987.`
- Correct (short name): `See the _Db2 Command Reference_.`


## Cross-reference formatting

`IBM-Link-39` | **suggestion** | Source: IBM Style p217-218
Include a definite article and an identifying noun when referring to a publication for clarity. For example, add the words "the" and "book" to a title.

- Incorrect: `For more information, see _DQTI_.`
- Correct: `For more information, see the _DQTI_ book.`

`IBM-Link-40` | **warning** | Source: IBM Style p217-218
If you refer to a smaller piece of work within a larger container (for example, a chapter within a book, or an article in a magazine), use italic font for the larger container and double quotation marks for the smaller piece.

- Incorrect: `See the "Networking" chapter in the Administration Guide.`
- Correct: `See "Networking" in the _Administration Guide_.`

`IBM-Link-41` | **suggestion** | Source: IBM Style p217-218
If you cannot find a specific type of reference in your style guide, see the _Chicago Manual of Style_ for further direction. Remain consistent within the documentation created for the brand.

`IBM-Link-42` | **warning** | Source: IBM Style p218-219
Refer to a part, chapter, or appendix by its number or letter. For a reference within the same chapter or to a subdivision of another section, provide the heading title and a page reference. If the chapter name helps the reader, add the title.

- Incorrect: `See the requirements section.`
- Correct: `For software requirements, see "Requirements" on page 5.`

`IBM-Link-43` | **warning** | Source: IBM Style p219
Use page numbers in cross-references only if your authoring tool can track them and change them as chapters expand or contract. Do not hard-code page numbers that may become stale.

- Incorrect: `See page 42 for details.` (hard-coded page number that may drift)
- Correct: Use dynamic page references generated by your authoring tool.

`IBM-Link-44` | **warning** | Source: IBM Style p219
In online publications, section headings and page numbers can change in a revision. When you must refer to specific information in another publication, link directly to the referenced location. Do not capitalize generic uses of _part_, _chapter_, _volume_, or other subdivision names. Include the title of the publication.

- Incorrect: `See Chapter 3 in the guide.`
- Correct: `For storage configuration details, see chapter 3 in the _Administration Guide_.`

`IBM-Link-45` | **suggestion** | Source: IBM Style p219
When referencing a section in another piece of content, include any existing section number with the heading if the content is in a large PDF or print format, to help readers locate the information easily. Be aware that section numbers and headings might change, and if the reference is not dynamically updated, you will need to revise it manually.

- Incorrect: `See "Installing the agent" in the administrator's guide.`
- Correct: `See section 4.2, "Installing the agent," in the _Administrator's Guide_.`

`IBM-Link-46` | **suggestion** | Source: IBM Style p219
If you intend to include section titles or page numbers in a reference, consider whether they might change. Also consider linking to the main body of work in the event that the location of the referenced section changes.

`IBM-Link-47` | **suggestion** | Source: IBM Style p219
An exception to the lowercase rule for cross-reference words (_appendix_, _chapter_, _figure_, _table_) is allowed for authoring tools that automatically insert these words in uppercase as link labels for hypertext links (for example, DITA XREF elements that auto-insert "Table" or "Figure" as the link label).

## Citations for publications

`IBM-Link-48` | **warning** | Source: IBM Style p222
Avoid referring to a licensed publication (one usable only by readers who have signed a license agreement) from a nonlicensed publication, because the licensed publication is unlikely to be available to all readers.

- Incorrect: `For details, see the _Enterprise License Agreement Technical Addendum_.` (available only to licensees)
- Correct: Summarize the essential information inline or link to publicly available documentation.

`IBM-Link-49` | **warning** | Source: IBM Style p222
When citing publications of other organizations, you must abide by the terms of use as stated on the website. This might include restrictions on reproducing content in any manner (including citation) without express permission from the website owner. Read and abide by the terms of use for any third-party site before citing it.

## Citations in video and multimedia

`IBM-Link-50` | **warning** | Source: IBM Style p223
When citing publications in a video, follow the standard citation guidelines, with one exception: provide document numbers only in the transcript, not in the audio or captions. Two or three short citations at the end of a video are acceptable. If you need more, mention in the audio that additional citations are available in the transcript.

`IBM-Link-51` | **warning** | Source: IBM Style p223
Citations for film and video recordings should include: name of the person primarily responsible, title in quotation marks or italics, production company, identifying number if applicable, type of medium (for example, "35 mm film"), source information (for example, "From Library of Congress"), format (for example, "MPEG video, 2:19"), and a URL for online material.

- Incorrect: `See the Library of Congress film about early aviation.`
- Correct: `"Wilbur Wright und seine Flugmaschine." _Library of Congress_. 35 mm film, MPEG video, 1:16. https://www.loc.gov/item/00694166/`

## Slide presentation citations

`IBM-Link-52` | **suggestion** | Source: IBM Style p224
If citing a reference in a slide presentation, add the citation to the bottom of the slide. If there are several citations, also list them again on the last slide. If the reference cited is to online material, link directly to the reference in the slide.

## Footnote placement and formatting

`IBM-Link-53` | **warning** | Source: IBM Style p224-225
Place a footnote symbol at the end of the sentence or at the end of the clause to which the footnote applies. If a footnote explains a particular word or abbreviation, place the footnote symbol immediately after the word, abbreviation, or other item to which the footnote applies.

- Incorrect: `^1^ The system requires 8 GB of RAM for production deployments.` (symbol placed at start)
- Correct: `The system requires 8 GB of RAM for production deployments.^1^`
- Correct: `The system uses TLS^1^ for all external connections.` (footnote explains TLS)

`IBM-Link-54` | **suggestion** | Source: IBM Style p224
Optionally create inline links to the citations in the body of the document and in the list of citations, enabling bidirectional linking between footnote markers and footnote text.

`IBM-Link-55` | **warning** | Source: IBM Style p224-225
In a table, use a superscript numeral or dagger symbol for footnotes. Place the footnote definition within or as close to the table as possible so footnotes are easily retrievable. In online information, link the symbol for the footnote to the footnote text, and provide a link from the footnote text back to the symbol; use the same character for both links.

## Product and service name formatting

`IBM-Link-56` | **warning** | Source: IBM Style p229
Do not change the form or representation of a product name, including its capitalization or punctuation.

- Incorrect: `Websphere` or `WEB SPHERE`
- Correct: `WebSphere` (matching the official capitalization)

`IBM-Link-57` | **warning** | Source: IBM Style p229
If a product has changed its name, refer to it by its current name. However, if you refer to a specific release, use the name that was current for that release. Depending on the context, you might add "formerly known as ..." or "now known as ..." to help readers.

- Incorrect: `Configure the OldProduct 3.0 settings.` (product was renamed but still using old name for current release)
- Correct: `Configure the NewProduct settings. (NewProduct was formerly known as OldProduct.)`

`IBM-Link-58` | **suggestion** | Source: IBM Style p230
If the first reference to a product is in a topic or chapter title, use an approved short form in the title and use the full official name in the first sentence of the topic or chapter body.

- Incorrect: `# Installing ProductShort` followed by `ProductShort requires ...` (full name never introduced)
- Correct: `# Installing ProductShort` followed by `CompanyName ProductShort(TM) software requires ...`

`IBM-Link-59` | **suggestion** | Source: IBM Style p231
Do not hyphenate "as a service" terms. Do not capitalize the words unless the term is part of an official product name. When abbreviating an "as a service" term to the XaaS form (where X is a type of service), the S is uppercase.

- Incorrect: `Infrastructure-as-a-Service` or `infrastructure as a Service`
- Correct: `infrastructure as a service` (generic) or `IaaS` (abbreviated)

`IBM-Link-60` | **warning** | Source: IBM Style p232
When referring to third-party product or offering names, refer to the company's website for the correct naming and follow their trademark guidelines.

- Incorrect: `Configure your Azure storage account.`
- Correct: `Configure your Microsoft Azure storage account.` (per Microsoft's trademark guidelines)

## Product versioning in references

`IBM-Link-61` | **warning** | Source: IBM Style p233
At the first occurrence in text, spell out the full official name of the product and the version, release, and modification level. In references to an official product name, do not use the words "Version" or "Release" or the abbreviations V or R as part of the name. In running text, it is acceptable to use the word "version" in lowercase to make a generic reference.

- Incorrect: `Use ProductName V8.1.` or `Use ProductName Version 8.1.`
- Correct: `Use ProductName 8.1.` (first reference includes full name and version number)

`IBM-Link-62` | **suggestion** | Source: IBM Style p233
In edition notices, it is acceptable to use the word "Version." Spell out "Version" by using an uppercase V (for example, "Version 8.1.1").

`IBM-Link-63` | **warning** | Source: IBM Style p233
If you have to refer to more than one release, do not use a wildcard convention such as 5.x or 5.n. Instead, write out the version numbers completely. If the product name changes but the numbering scheme continues, use both product names.

- Incorrect: `This feature is available in ProductName 5.x.`
- Correct: `This feature is available in ProductName 5.1, 5.1.1, 5.2, and 5.2.1.`

`IBM-Link-64` | **suggestion** | Source: IBM Style p234
When you write information about migrating or upgrading to the latest version from more than one previous version, order the previous versions so that the most recent version comes first.

- Incorrect: `Migrating from 7.0, 8.0, or 9.0 to 10.0`
- Correct: `Migrating from 9.0, 8.0, or 7.0 to 10.0`

`IBM-Link-65` | **warning** | Source: IBM Style p234
To state a requirement that includes earlier or later versions of a product, use the phrases "or earlier" to indicate earlier versions and "or later" to indicate subsequent versions.

- Incorrect: `Requires ProductName 5.1+` or `Requires ProductName 5.1 and above`
- Correct: `Requires ProductName 5.1 or later`

`IBM-Link-66` | **warning** | Source: IBM Style p142
Do not include a trailing forward slash at the end of a web address.

- Incorrect: `See https://www.example.com/docs/`
- Correct: `See https://www.example.com/docs`

`IBM-Link-67` | **suggestion** | Source: IBM Style p142
If a web address does not fit on one line, end the first line after an existing forward slash or double forward slash, and continue the address on the next line. Do not add a hyphen to indicate the break.

- Incorrect: Breaking a URL mid-word and adding a hyphen: `https://www.example.com/docu-` `mentation/guide`
- Correct: Breaking after a slash: `https://www.example.com/` `documentation/guide`

`IBM-Link-68` | **suggestion** | Source: IBM Style p174
In bibliography entries, avoid value judgments such as "useful" or "good" in annotations. Use a consistent citation format for all entries.

- Incorrect: "This useful guide covers installation" in a bibliography annotation
- Correct: "Covers installation procedures for version 12.0" in a bibliography annotation

`IBM-Link-69` | **suggestion** | Source: IBM Style p232
After the first reference to a product or service in a document, use a consistent generic name for all subsequent references. Explain generic names in the preface or introduction if needed.

- Incorrect: Referring to the same product as "the platform," "the tool," and "the system" interchangeably
- Correct: Using "the platform" consistently after introducing the full product name on first reference
