# Legal and support reference

Rules for Technology Preview, Developer Preview, future-release language, cost references, release notes, and legal claims.
Sources: Red Hat supplementary style guide (RH), IBM Style (IBM).

---

## 1. Technology Preview

`RH-Legal-01` | **Include the IMPORTANT admonition with the standard Technology Preview boilerplate at the start of all Technology Preview content.** | Severity: **error** | Source: RH

The first sentence must name the feature. Write "Technology Preview" with initial caps -- never "Tech Preview" or "Technical Preview". Never say "supported as a Technology Preview"; use neutral words like "available", "provide", "capability". Remove the admonition when the feature reaches GA.

- Incorrect: `This feature is supported as a Tech Preview.`
- Correct: `[IMPORTANT]` block beginning with `<feature_name> is a Technology Preview feature only. Technology Preview features are not supported with Red{nbsp}Hat production service level agreements (SLAs)...`

`RH-Legal-02` | **End Technology Preview release note headings with "(Technology Preview)".** | Severity: **warning** | Source: RH

- Incorrect: `Azure File CSI supports snapshots`
- Correct: `Azure File CSI supports snapshots (Technology Preview)`

---

## 2. Developer Preview

`RH-Legal-03` | **Include the IMPORTANT admonition with the standard Developer Preview boilerplate; never say "supported as a Developer Preview".** | Severity: **error** | Source: RH

Developer Preview software is not supported and is not production-ready. Use initial caps: "Developer Preview". When the software reaches GA, remove the admonition (it may need replacing with a Technology Preview admonition).

- Incorrect: `NUMA-aware scheduling is fully supported as a Developer Preview.`
- Correct: `[IMPORTANT]` block beginning with `<software_name> is Developer Preview software only. Developer Preview software is not supported by Red{nbsp}Hat in any way...`

---

## 3. Future releases or plans

`RH-Legal-04` | **Do not promise features or fixes in specific future releases or timelines.** | Severity: **error** | Source: RH, IBM

Use hedging words: "anticipate", "expect", "plan". Do not cite specific release numbers or dates. Exception: deprecation/removal notices may specify the future release where a feature will be removed.

- Incorrect: We will fix this issue in the 18.3.4 release next February.
- Correct: It is anticipated that an upcoming release will include a fix for this issue.

---

## 4. Cost references

`RH-Legal-05` | **Do not include references to cost, pricing, or "free" in product documentation.** | Severity: **error** | Source: RH, IBM

Cost information belongs in marketing materials. The term "free" implies no cost and creates legal risk. If "free" is part of an official product edition name, use the full name.

- Incorrect: This service is available at no initial cost.
- Correct: _(Remove the cost reference or move it to marketing materials.)_

`RH-Legal-13` | **"Free" usage restrictions.** | Severity: **warning** | Source: IBM

Use "free" only if the item truly has no extra cost or conditions. Use "at no additional charge" or "complimentary" otherwise. If limits exist, state them conspicuously. Name official free editions by their full name.

- Incorrect: `Get IBM Db2 free.`
- Correct: `Download IBM Db2 Community Edition at no charge.`

---

## 5. Release notes

`RH-Legal-06` | **Use present tense for the post-update state; use past tense for the pre-update state. Do not use future tense or "now".** | Severity: **warning** | Source: RH

- Incorrect: After this update, the CLI tool *will support* the new flag.
- Correct: The CLI tool *supports* the new flag. Previously, this flag *was not available*.

`RH-Legal-07` | **Use sentence-style capitalization for release note headings, no trailing period, no leading gerund, under 120 characters.** | Severity: **warning** | Source: RH

- Incorrect: `Configuring The New Storage Backend.`
- Correct: `The storage backend supports NVMe devices`

`RH-Legal-08` | **Place Jira references on a separate line after the release note text, not inside parentheses or brackets.** | Severity: **warning** | Source: RH

Use the AsciiDoc `link:` macro. Attach with a `+` continuation on a separate line.

- Incorrect: `The server no longer crashes on startup (RHEL-12345).`
- Correct: `Release note text.` then `+` then `link:https://issues.redhat.com/browse/RHEL-12345[RHEL-12345]`

`RH-Legal-09` | **Use only the approved release note section names.** | Severity: **error** | Source: RH

| Release note type | Approved section name |
|---|---|
| Feature, Enhancement, Rebase | New features and enhancements |
| Technology Preview | Technology Preview features |
| Deprecated functionality | Deprecated features |
| Removed functionality | Removed features |
| Known issue | Known issues |
| Bug fix | Fixed issues |

- Incorrect: Section heading `Bug fixes` or `New functionality`
- Correct: Section heading `Fixed issues` or `New features and enhancements`

---

## 6. Claims and recommendations

`RH-Legal-10` | **Do not make unsubstantiated claims about performance, ease of use, or product characteristics.** | Severity: **error** | Source: IBM

Avoid "simple to use", "effortless", "user-friendly", "future-proof". Say "can improve" or "is designed to improve" instead of asserting that something "improves" performance. Do not use "recommend" loosely; describe why the action is beneficial.

- Incorrect: With this product you can future-proof your IT.
- Correct: No technology is future-proof, but this product is designed for longevity.

`RH-Legal-11` | **Do not make absolute security claims; use qualified language.** | Severity: **error** | Source: IBM

Use "security enhanced" or "in a security-rich environment" instead of "secure" or "provides secure functionality".

- Incorrect: If you have a large data set, you are recommended to disable the automatic search.
- Correct: If you have a large data set, disable the automatic search to improve performance.

`RH-Legal-14` | **Do not make unsupported claims or promises about product performance or functionality.** | Severity: **error** | Source: IBM

Do not make unsupported claims about product performance, guarantees, or future functionality. Avoid words like "guarantee," "proven," or "secure" without substantiation. Do not say a product is "secure" -- use "security enhanced" or "in a security-rich environment."

- Incorrect: `This product guarantees 99.9% uptime.`
- Correct: `This product is designed for high availability.`

`RH-Legal-15` | **Environmental claims require legal approval before use in documentation.** | Severity: **warning** | Source: IBM

Terms like "green," "eco-friendly," "biodegradable," and "recycled" require legal review before use in documentation. Do not make environmental claims without substantiation.

`RH-Legal-16` | **Use "best practice" only for processes demonstrated to be most effective based on concrete evidence.** | Severity: **warning** | Source: IBM

Do not use "best practice" as a generic recommendation. Prefer descriptive alternatives explaining why an approach is recommended.

- Incorrect: `As a best practice, back up your data.`
- Correct: `Back up your data regularly to prevent data loss.`

---

## 7. Copyright notices

`RH-Legal-12` | **Copyright statements must show both first and last publication years separated by a comma; use the full company name.** | Severity: **warning** | Source: IBM

The first date is the original copyright year; the second is the current edition year. If all material is new, use one date. Use the organization's full official name.

- Incorrect: `Copyright 2005-2014 IBM`
- Correct: `(C) Copyright IBM Corporation 2005, 2014`

---

## 8. Examples and placeholder content

`RH-Legal-17` | **Do not include real personal information in examples.** | Severity: **error** | Source: IBM

Do not include real personal information (names, addresses, emails, phone numbers, photos) in documentation. Use fictional information. Use "given name" / "surname" instead of "first name" / "last name."

`RH-Legal-18` | **Use generic descriptors or obviously fictitious names for placeholder companies.** | Severity: **warning** | Source: IBM

When you need a placeholder company, use generic descriptors ("a large insurance company") or generic names ("Bank A"). Do not invent realistic-sounding names that could be real companies.

---

## 9. AI-generated content

`RH-Legal-19` | **Never cite a generative AI model as a source for facts or content.** | Severity: **error** | Source: IBM

Never cite a generative AI model as a source for facts or content. If you use AI to research a subject, verify the output and cite the original source.

---

## 10. Release note types and templates

`RH-Legal-20` | **Use the correct template structure for new feature and enhancement release notes.** | Severity: **warning** | Source: RH

New feature and enhancement release notes must follow the Cause-Reason-Result template. The heading summarizes the feature. The body describes the feature from the user's point of view, explains why it was implemented, and states the current user experience. Include a link to product documentation and a ticket reference.

- Incorrect: `New feature: We added a new storage driver. RHEL-12345`
- Correct: `The storage backend supports NVMe devices` (heading) followed by `<Feature description>. <Reason>. As a result, <result>. For more information, see <link_to_product_docs>. TICKET-REFERENCE`

`RH-Legal-21` | **Use the correct template structure for bug fix (Fixed issues) release notes.** | Severity: **warning** | Source: RH

Bug fix release notes must follow the CCFR (Cause-Consequence-Fix-Result) template. State the cause in past tense, the consequence in past tense, the fix in present perfect or present simple tense, and the result in present tense.

- Incorrect: `We fixed a bug where the server crashes.`
- Correct: `Before this update, <cause>. As a consequence, <consequence>. With this release, <fix>. As a result, <result>.`

`RH-Legal-22` | **Use the correct template structure for known issue release notes.** | Severity: **warning** | Source: RH

Known issue release notes must state the cause, consequence, workaround (if available), and result (if workaround does not fully resolve the issue). Always provide workaround information in a separate paragraph. If no workaround exists, explicitly state: "No known workaround exists."

- Incorrect: `There is a bug in the storage driver. Try rebooting.`
- Correct: `<Cause>. As a consequence, <consequence>.` then a separate paragraph: `To work around this problem, <workaround in imperative>. As a result, <result>.`

`RH-Legal-23` | **Use the correct template structure for Technology Preview release notes.** | Severity: **warning** | Source: RH

Technology Preview release notes must end the heading with "(Technology Preview)". The body briefly describes the feature and mentions again that it is a Technology Preview. Do not use the Technology Preview admonition in the release note itself (that would be repetitive). Include a ticket reference.

- Incorrect: `Azure File CSI supports snapshots` with an `[IMPORTANT]` Technology Preview admonition inside
- Correct: `Azure File CSI supports snapshots (Technology Preview)` (heading) followed by description text stating "This capability is a Technology Preview feature." and `TICKET-REFERENCE`

`RH-Legal-24` | **Use the correct template structure for deprecated feature release notes.** | Severity: **warning** | Source: RH

Deprecated feature release notes must use the heading format `<feature> is deprecated`. The body must describe the deprecated feature, state it might be removed in a future major release, and provide the proposed alternative. Do not use the term "Recommended"; instead write the alternative action directly.

- Incorrect: `We recommend you stop using katello-agent. It is recommended to use Remote Execution.`
- Correct: `katello-agent is deprecated` (heading) followed by `The <feature>, which <purpose>, is deprecated and might be removed in a future major release. You can <purpose> by using <alternative> instead.`

`RH-Legal-25` | **Use the correct template structure for removed feature release notes.** | Severity: **warning** | Source: RH

Removed feature release notes must use the heading format `<feature> is removed`. The body must describe what was removed, explain why, and state the alternative. A removed feature must have been documented as deprecated in a preceding release. If only a small part of a feature is removed, treat it as a feature change, not a removal.

- Incorrect: `Removed the old CLI tool.`
- Correct: `<feature> is removed` (heading) followed by `The <feature>, which <purpose>, is removed and is no longer supported. You can <purpose> by using <alternative> instead.`

`RH-Legal-26` | **Use the correct template structure for rebase release notes.** | Severity: **warning** | Source: RH

Rebase release notes must use the heading format `<package> rebased to <X.Y.Z>`. Write the version in X.Y.Z format only (no build or elN suffix). Include a grammatically parallel bulleted list of highlights. Do not leave a blank rebase description; if the component is important, include it even without details.

- Incorrect: `OpenSSL update` or `OpenSSL rebased to 3.2.2-1.el9`
- Correct: `OpenSSL rebased to 3.2.2` (heading) followed by description and a bulleted list of notable changes

---

## 11. Release note style and formatting

`RH-Legal-27` | **Follow CCFR (Cause-Consequence-Fix-Result) tense logic in bug fix release notes.** | Severity: **warning** | Source: RH

In bug fix release notes: use simple past tense for the cause and consequence (the state before the update), present perfect or present simple for the fix, and simple present for the result (the state after the update). Do not use future tense. Do not use "now" to refer to the post-update state.

- Incorrect: `The server will no longer crash. The fix will be applied now.`
- Correct: `Before this update, the server crashed on startup. As a consequence, users could not access the application. With this release, the startup sequence validates configuration before loading. As a result, the server starts reliably.`

`RH-Legal-28` | **Focus release notes on user impact; omit overly technical internal details.** | Severity: **suggestion** | Source: RH

Release notes must be clear and concise, focusing on the impact on the user. Avoid complicated syntax such as passive voice, modal verbs, and ambiguous language. Avoid infinitive statements common in merge requests and changelogs (e.g., "Remove deprecated support macros"). Rewrite into complete sentences.

- Incorrect: `Remove deprecated support macros.`
- Correct: `Deprecated support macros are removed.`

`RH-Legal-29` | **Define unfamiliar terms on first mention in release note text, but not in the heading.** | Severity: **suggestion** | Source: RH

When you first mention a utility, package, command, or similar item outside of a heading, define it. Do not assume the customer is familiar with it. Do not expand abbreviations in headings; expand them on first mention in the body text.

- Incorrect: Heading: `New packages: Keylime (a tool for attestation of remote systems)` with no definition in the body
- Correct: Heading: `New packages: keylime` followed by body text: `RHEL 9.1 introduces Keylime, a tool for attestation of remote systems, which uses the trusted platform module (TPM) technology.`

`RH-Legal-30` | **Do not start a release note heading with a gerund; use gerunds only for procedural content.** | Severity: **warning** | Source: RH

Release note headings must not begin with a gerund (an -ing verb form). Gerunds are reserved for procedural headings. Use a declarative statement instead.

- Incorrect: `Configuring the new storage backend`
- Correct: `The storage backend supports NVMe devices`

`RH-Legal-31` | **Mention the component name in the release note heading when it might not be obvious.** | Severity: **suggestion** | Source: RH

Release note headings should mention the component, package, or subsystem whenever it might not be obvious from the section context. Be specific; do not over-generalize. For example, "Program no longer crashes" is too generic.

- Incorrect: `Program no longer crashes`
- Correct: `The journald system role can tune the performance of the journald service`

`RH-Legal-32` | **Use the AsciiDoc description list format for release notes, not nested headings.** | Severity: **warning** | Source: RH

To avoid nesting headings excessively, treat each release note as a description list item (heading followed by `::`). Additional paragraphs and elements must be attached with a `+` continuation on a separate line. This format is compatible with AEM DITA migration.

- Incorrect: `=== The storage backend supports NVMe devices` (as a nested section heading)
- Correct: `The storage backend supports NVMe devices::` followed by body text, `+` continuation, and ticket reference

---

## 12. Technology Preview statements

`RH-Legal-33` | **Never shorten "Technology Preview" to "Tech Preview" or "Technical Preview" in customer-facing documents.** | Severity: **error** | Source: RH

Always capitalize both words: "Technology Preview". Never use abbreviations such as "Tech Preview" or the incorrect variant "Technical Preview" in any customer-facing document.

- Incorrect: `This is a Tech Preview feature.` or `This is a Technical Preview feature.`
- Correct: `This is a Technology Preview feature.`

`RH-Legal-34` | **Avoid the word "support" in Technology Preview descriptions; use neutral terms.** | Severity: **error** | Source: RH

Never write "supported as a Technology Preview". Avoid the word "support" entirely in Technology Preview descriptions. Instead, use neutral words such as "available", "provide", "capability", "functionality", "implement", or "enable". For hardware devices, "recognize" is usually the correct term.

- Incorrect: `Red Hat supports this feature as a Technology Preview.`
- Correct: `This capability is available as a Technology Preview feature.`

`RH-Legal-35` | **Include the Technology Preview support scope link in the standard admonition.** | Severity: **error** | Source: RH

The Technology Preview admonition template must end with a link to the Technology Preview Features Support Scope page: `link:https://access.redhat.com/support/offerings/techpreview/[Technology Preview Features Support Scope]`. This link is mandatory.

- Incorrect: Admonition text that omits the support scope link
- Correct: Admonition ending with `For more information about the support scope of Red{nbsp}Hat Technology Preview features, see link:https://access.redhat.com/support/offerings/techpreview/[Technology Preview Features Support Scope].`

`RH-Legal-36` | **Repeat Technology Preview release notes in subsequent releases until GA or removal.** | Severity: **warning** | Source: RH

A Technology Preview release note must be repeated in all subsequent releases until the feature moves to full support or is removed. Adjust the release note text for minor releases if necessary. Mention deprecated Technology Previews in both the Technology Preview features and Deprecated features sections.

- Incorrect: Documenting a Technology Preview only in the release where it first appeared
- Correct: Including the Technology Preview release note in every subsequent release, updating the text as needed

---

## 13. Deprecated functionality statements

`RH-Legal-37` | **Do not repeat the definition of "deprecated" from the section introduction in individual release notes.** | Severity: **suggestion** | Source: RH

The Deprecated features section introduction already defines what deprecation means. Do not restate this definition in individual deprecation release notes.

- Incorrect: `The katello-agent feature is deprecated. Deprecated means it is supported but will be removed in a future version.`
- Correct: `katello-agent is deprecated and might be removed in a future version. Migrate now to Remote Execution.`

`RH-Legal-38` | **Do not predict future deprecation statuses in release notes.** | Severity: **error** | Source: RH

Do not write statements like "will be deprecated next release" in release notes. Only document a deprecation when it has actually occurred.

- Incorrect: `This feature will be deprecated in the next release.`
- Correct: `This feature is deprecated and might be removed in a future major release.`

---

## 14. Known issue format

`RH-Legal-39` | **Use the standard workaround format: "To work around this problem, ..." in a separate paragraph.** | Severity: **warning** | Source: RH

Always provide workaround information in a separate paragraph from the problem description. Use the fixed phrase "To work around this problem," followed by imperative instructions. If the workaround does not fully solve the problem, add an "As a result," sentence explaining any remaining limitations.

- Incorrect: `The server crashes on startup. You can try restarting it.`
- Correct: (Problem paragraph) `<Cause>. As a consequence, <consequence>.` (Workaround paragraph) `To work around this problem, <workaround in imperative>. As a result, <result>.`

`RH-Legal-40` | **Never promise future fixes in known issue release notes.** | Severity: **error** | Source: RH

Known issue release notes must never promise future fixes or make claims related to a future release. Do not announce that a new component will replace a deprecated one until the replacement is actually released.

- Incorrect: `This issue will be fixed in the next update. A new driver will replace the current one in version 5.2.`
- Correct: `No known workaround exists.` or `To work around this problem, use the alternative driver.`

---

## 15. Fixed issues (bug fix) format

`RH-Legal-41` | **Use the CCFR template structure for fixed issue release notes: cause, consequence, fix, result.** | Severity: **warning** | Source: RH

Fixed issue release notes follow this structure: "Before this update, <cause>. As a consequence, <consequence>. With this release, <fix>. As a result, <result>." The cause and consequence use past tense. The fix uses present perfect or present simple. The result uses present tense. Do not include overly technical details in the fix section.

- Incorrect: `Fixed a null pointer exception in function X at line 234 of module Y.`
- Correct: `Before this update, the CLI tool failed to parse configuration files with special characters. As a consequence, the tool exited unexpectedly. With this release, the parser validates special characters correctly. As a result, configuration files with special characters are processed without errors.`

---

## 16. Support scope statements

`RH-Legal-42` | **Include the correct support scope link for Developer Preview software.** | Severity: **error** | Source: RH

The Developer Preview admonition must include a link to the Developer Preview Support Scope page: `link:https://access.redhat.com/support/offerings/devpreview/[Developer Preview Support Scope]`. This link is mandatory in the standard boilerplate text.

- Incorrect: Developer Preview admonition without a support scope link
- Correct: Admonition ending with `For more information about the support scope of Red{nbsp}Hat Developer Preview software, see link:https://access.redhat.com/support/offerings/devpreview/[Developer Preview Support Scope].`

`RH-Legal-43` | **Do not use the Technology Preview admonition in release notes; state Technology Preview status in the text instead.** | Severity: **warning** | Source: RH

In release notes, do not use the `[IMPORTANT]` Technology Preview admonition block because it would be repetitive within the Technology Preview features section. Instead, mention that the feature is a Technology Preview in the body text of the release note. The admonition is reserved for product documentation pages.

- Incorrect: Release note with a full `[IMPORTANT]` Technology Preview admonition block inside the Technology Preview features section
- Correct: `This capability is a Technology Preview feature.` stated in the body text of the release note

---

## 17. Product names and trademarks

`IBM-Legal-01` | **Use the full, official company name when referring to a company, government body, or organization.** | Severity: **error** | Source: IBM

When referring to a company, use the full official name that the organization uses for itself. Acceptable forms for IBM include "International Business Machines Corporation", "IBM Corporation", "IBM Corp.", and "IBM". Do not invent abbreviations.

- Incorrect: `Int'l Business Machines` or `Intl. BM`
- Correct: `IBM Corporation` or `IBM Corp.` or `IBM`

`IBM-Legal-02` | **Do not invent fictitious company names that could be mistaken for real companies.** | Severity: **warning** | Source: IBM

Unless your team has legal permission, avoid making up company names. Instead, use descriptive words based on a characteristic of the company or organization (e.g., "a large insurance company" or "a regional bank"). When a proper name is required, use generic names such as "Bank A" or "Insurance Company 1".

- Incorrect: `Acme Financial Services processed the transaction.`
- Correct: `A large financial services company processed the transaction.` or `Bank A processed the transaction.`

---

## 18. "As a service" terms

`IBM-Legal-03` | **Write "as a service" in lowercase after a product or technology name.** | Severity: **warning** | Source: IBM

Terms like "Infrastructure as a Service", "Platform as a Service", and "Software as a Service" are written with initial caps only when used as standalone concepts. When appended to a specific product name, use lowercase: "<Product Name> as a service". Common abbreviations (IaaS, PaaS, SaaS) are acceptable after first use.

- Incorrect: `IBM Cloud Infrastructure As A Service`
- Correct: `IBM Cloud infrastructure as a service (IaaS)`

---

## 19. Third-party product naming

`IBM-Legal-04` | **Acknowledge third-party trademarks and use the correct product name as specified by the owner.** | Severity: **error** | Source: IBM

When referencing third-party products, use the exact product name as specified by the owning company. Do not alter, abbreviate, or paraphrase third-party product names. Include a trademark attribution notice (e.g., in a Notices section) when required.

- Incorrect: `This feature integrates with Kubernetes (a Google tool).`
- Correct: `This feature integrates with Kubernetes. Kubernetes is a registered trademark of The Linux Foundation.`

---

## 20. Product version references

`IBM-Legal-05` | **Format version numbers consistently as X.Y.Z without markup or monospace.** | Severity: **warning** | Source: RH

Write product or component version numbers in the X.Y.Z format. Do not include build numbers or distribution suffixes (e.g., the +1-A.elN part). Do not use monospace or other markup for version numbers in release notes.

- Incorrect: `The package is rebased to version `3.2.2-1.el9`.`
- Correct: `The package is rebased to version 3.2.2.`

---

## 21. Copyright notices

`IBM-Legal-06` | **Place the copyright notice on the cover, title page, or edition notice page, and in a margin on the first page of each chapter.** | Severity: **warning** | Source: IBM

Each printed external support document must have the main copyright notice on the cover, on the front or back of the title page, or on the page that contains the edition notice. Copyright notices must also appear in a margin on the first page of each chapter or major section. In online documentation, the copyright statement must appear on the welcome page.

- Incorrect: Copyright notice appearing only at the end of the document
- Correct: Copyright notice on the title page and on the first page of each major section

`IBM-Legal-07` | **Use the copyright symbol or "(C)", never "(c)" or "All rights reserved" in the notice.** | Severity: **error** | Source: IBM

Use the copyright symbol (©) or a capital C in parentheses "(C)" in copyright notices. Do not use a lowercase c in parentheses "(c)". Do not include the words "All rights reserved" in the copyright notice. Acceptable copyright owner names are "IBM Corp.", "IBM CORP.", or "IBM Corporation".

- Incorrect: `(c) Copyright IBM Corp. 1999, 2015` or `All rights reserved. © Copyright IBM Corp. 1999, 2015.`
- Correct: `© Copyright IBM Corp. 1999, 2015` or `(C) Copyright IBM Corp. 1999, 2015`

`IBM-Legal-08` | **When multiple vendors co-produce documentation, use "and others" in the copyright statement.** | Severity: **warning** | Source: IBM

When IBM and one or more vendors jointly produce documentation, the attribution statement must cover all contributing companies. Use the wording "and others" in the attribution statement.

- Incorrect: `© Copyright IBM Corporation and Acme Inc. 2008, 2014`
- Correct: `© Copyright IBM Corporation and others 2008, 2014`

---

## 22. Personal information handling

`IBM-Legal-09` | **Use "given name" and "surname" instead of "first name" and "last name" for inclusivity.** | Severity: **warning** | Source: IBM

To avoid culturally specific assumptions about name ordering, use the terms "given name" and "surname" instead of "first name" and "last name". In some cultures, the surname comes before the given name.

- Incorrect: `Enter your first name and last name.`
- Correct: `Enter your given name and surname.`

`IBM-Legal-10` | **Add the standard fictitious data disclaimer when examples use names, addresses, or other personal-seeming data.** | Severity: **warning** | Source: IBM

When documentation contains examples with names of individuals, companies, brands, or products, add the following disclaimer in the legal notices: "This information contains examples of data and reports used in daily business operations. To illustrate them as completely as possible, the examples include the names of individuals, companies, brands, and products. All of these names are fictitious, and any similarity to the names and addresses used by a real business enterprise is entirely coincidental."

- Incorrect: Examples using personal-seeming data without any disclaimer
- Correct: Examples accompanied by the standard fictitious data disclaimer in the Notices section

---

## 23. Republishing content

`IBM-Legal-11` | **Get legal review before republishing content from external sources.** | Severity: **error** | Source: IBM

Before copying any existing content into a new publication or format, consider the copyright and permission implications. Get advice and consent from an Intellectual Property legal representative before requesting permission to republish content from sources outside your organization. You cannot republish material from a copyrighted publication without the written consent and permission of the copyright owner.

- Incorrect: Copying text from an external blog post into product documentation without attribution or permission
- Correct: Linking to the external source, or obtaining written permission and adding proper attribution before republishing

`IBM-Legal-12` | **Verify permission scope when republishing content across formats.** | Severity: **error** | Source: IBM

Some permissions do not include the right to transmit or distribute information electronically. When republishing previously permitted content, verify that the permission covers the intended format (print, online, PDF). If the source publication contains an acknowledgment or credit line, you might need to obtain new permission.

- Incorrect: Taking content permitted for a printed manual and publishing it online without verifying the permission scope
- Correct: Confirming that the original permission covers electronic distribution before republishing online

---

## 24. Legal claims and superlatives

`IBM-Legal-13` | **Do not use superlatives like "best", "fastest", "most powerful" without substantiation.** | Severity: **error** | Source: IBM

Avoid unsubstantiated superlative claims in documentation. Words like "best", "fastest", "most powerful", "leading", "superior", and "unmatched" create legal risk if they cannot be proven. Use qualified or factual language instead.

- Incorrect: `This is the fastest database engine on the market.`
- Correct: `This database engine is designed for high-throughput workloads.`

`IBM-Legal-14` | **Do not describe products as "simple to use", "effortless", "user-friendly", or "easy to understand".** | Severity: **warning** | Source: IBM

Avoid perceived-benefit claims such as "simple to use", "effortless", "user-friendly", "future-proof", and "easy to understand". Users might not find these statements true, and inflated language reduces the credibility of the documentation.

- Incorrect: `This product provides an effortless, user-friendly experience.`
- Correct: `This product provides a streamlined workflow for managing deployments.`

`IBM-Legal-15` | **Use "can improve" or "is designed to improve" instead of asserting that something "improves" performance.** | Severity: **warning** | Source: IBM

Instead of writing that a product or utility "improves" performance, state that it "can improve" or "is designed to improve" performance. Performance testing does not reflect every customer environment, so absolute claims are not appropriate.

- Incorrect: `This utility improves database query performance.`
- Correct: `This utility is designed to improve database query performance.`

`IBM-Legal-16` | **Avoid recommending actions vaguely; describe why the action is beneficial instead.** | Severity: **warning** | Source: IBM

Avoid using "recommend" or "it is recommended" without explaining why. Instead, describe the specific benefit the action provides. This gives users the information they need to make their own decisions.

- Incorrect: `It is recommended that you encrypt the server databases to increase security of local replicas.`
- Correct: `To increase the security of local replicas, encrypt the server databases.`

---

## 25. Company name usage

`IBM-Legal-17` | **Use the full official company name on first mention; abbreviations are acceptable afterward.** | Severity: **warning** | Source: IBM

On first mention, use the full official name of a company or organization. After the first mention, you may use a commonly accepted abbreviation. For example, use "Red Hat, Inc." or "Red Hat" on first mention; "International Business Machines Corporation" or "IBM Corporation" on first mention. Do not invent abbreviations that the company does not use.

- Incorrect: First mention as `RH` without establishing the full name
- Correct: `Red Hat, Inc. (Red Hat)` on first mention, then `Red Hat` subsequently

---

## 26. Version wildcard prohibition

`IBM-Legal-18` | **Do not use version wildcards like "5.x" or "5.n"; write out each version explicitly.** | Severity: **warning** | Source: IBM

When referring to more than one release, do not use a convention such as "5.x" or "5.n." Instead, write out the information completely. If the product name changes but the numbering scheme continues, use both product names.

- Incorrect: `This update applies to all releases of version 5.x.`
- Correct: `This update applies to all releases of version 5.`
- Incorrect: `This change affects versions 7.x.`
- Correct: `This change affects 7.1, 7.1.1, and 7.2.`





---

`IBM-Legal-19` | **For an acquired product, the acquisition date is irrelevant; year 1 of the copyright statement is the date when the content was first published.** | Severity: **warning** | Source: IBM

When determining the first year in a copyright statement for an acquired product, use the date when the content was originally published, not the date the product was acquired. The acquisition date has no bearing on copyright dating.

- Incorrect: `(C) Copyright Example Corp. 2020, 2024` (where 2020 is the acquisition date, but the content was first published in 2015)
- Correct: `(C) Copyright Example Corp. 2015, 2024` (where 2015 is the original publication date)

---

`IBM-Legal-20` | **If the content is updated only to fix bugs, the second year in the copyright statement does not change.** | Severity: **warning** | Source: IBM

The second year in a copyright date range reflects the year that substantive new content was published. Bug fix updates do not constitute new content, so the second copyright year must not be updated for bug-fix-only releases.

- Incorrect: Updating the copyright to `2015, 2024` when the 2024 update only fixed typos and bugs
- Correct: Keeping the copyright as `2015, 2023` (the year of the last substantive content update)

---

`IBM-Legal-21` | **The abbreviation "Copr." may be used for "Copyright" only where space constraints exist. Either "Copyright" or its abbreviation must follow the copyright symbol, but it is also acceptable to omit the word and use only the symbol. Do not use the copyright symbol alone where character set support might render it invisible or unreadable.** | Severity: **warning** | Source: IBM

When writing copyright notices under space constraints, you may abbreviate "Copyright" as "Copr." (e.g., "Copr. Example Corp. 2024"). In standard contexts, write "Copyright" in full after the copyright symbol. It is acceptable to use the copyright symbol alone (e.g., "(C) Example Corp. 2024") without the word "Copyright", but do not rely on the symbol alone in environments where character encoding might render it invisible.

- Incorrect: Using `(C)` alone in a plain-text file where the symbol may not render, with no "Copyright" or "Copr." fallback
- Correct: `(C) Copyright Example Corp. 2015, 2024` or `Copr. Example Corp. 2015, 2024` (where space is limited)

---

`IBM-Legal-22` | **In legal notices, use a type size that corresponds to a minimum of 8 points.** | Severity: **warning** | Source: IBM

Some legal jurisdictions do not accept into evidence notices with text that is smaller than 8 points. Ensure that all legal notice text, including copyright statements and disclaimers, meets this minimum size requirement in rendered output.

- Incorrect: Legal notice text rendered at 6-point type in a PDF footer
- Correct: Legal notice text rendered at 8-point type or larger

---

`IBM-Legal-23` | **Do not refer to publications that are not yet available without consulting legal.** | Severity: **warning** | Source: IBM Style p280

If you must refer to a publication that is not yet available, consult your local legal department for guidelines before including the reference.

- Incorrect: `See the upcoming Product X Administration Guide for details.` (referencing an unpublished document without legal review)
- Correct: Consulting legal before referencing any publication that has not yet been released

---

`IBM-Legal-24` | **The first copyright date is the earliest year in which at least 5% of the material was originally copyrighted.** | Severity: **warning** | Source: IBM Style p281

When determining the first year in a copyright statement, use the earliest year in which at least 5% of the material was originally copyrighted. Do not use a year in which only a trivial amount of the material existed.

- Incorrect: `(C) Copyright Example Corp. 2024` (when 5% or more of the content was first published in 2019)
- Correct: `(C) Copyright Example Corp. 2019, 2024`

---

`IBM-Legal-25` | **Include copyright years in metadata for each topic; components in the same documentation set can have different copyright dates; navigation files do not require copyright information.** | Severity: **suggestion** | Source: IBM Style p282

When publishing in formats that support metadata (XHTML, DITA), include the copyright years in the metadata for each topic. Different components in the same product documentation set can have different copyright dates. Navigation files (TOC, sitemap) do not require copyright information because they are not considered content.

- Incorrect: Applying a single copyright date across all topics in a multi-component documentation set
- Correct: Setting per-topic copyright metadata reflecting each topic's actual publication history

---

`IBM-Legal-26` | **Do not use "Christian name" as an alternative to "first name." Use "given name" instead.** | Severity: **error** | Source: IBM Style p283

To avoid usage that is culture-specific and possibly confusing, use "given name" instead of "first name" or "Christian name," and use "surname" instead of "last name." The term "Christian name" is inappropriate because it assumes a specific religious context.

- Incorrect: `Enter your Christian name in the First Name field.`
- Correct: `Enter your given name in the Given Name field.`

---

`IBM-Legal-27` | **Naming conventions vary by culture: in some cultures surnames precede given names. Use "given name" and "surname" to avoid ambiguity.** | Severity: **suggestion** | Source: IBM Style p283

In the West, a surname is sometimes called a "last name" because people write their surnames after their given names. In parts of Asia, the practice is reversed: surnames precede given names. Using "given name" and "surname" avoids the ambiguity of "first name" and "last name."

- Incorrect: `Enter your first name and last name.`
- Correct: `Enter your given name and surname.`

---

`IBM-Legal-28` | **Even with written consent, prefer fictional information over real personal information in documentation.** | Severity: **warning** | Source: IBM Style p283

Instead of using real personal information, even with written consent, use fictional information. This avoids potential privacy issues and reduces risk if documentation is republished or distributed beyond its original scope.

- Incorrect: Using a real employee's name and phone number in an example, even with their written permission
- Correct: Using a clearly fictional name and number, such as "Jordan Smith, 555-0100"

---

`IBM-Legal-29` | **Clear any fictitious names with your legal department before use.** | Severity: **warning** | Source: IBM Style p283

Before using fictitious personal names, company names, or other identifying information in examples or sample data, verify with your legal department that they do not inadvertently match real entities. Add the standard fictitious data disclaimer to the legal notices.

- Incorrect: Using invented company names in examples without legal review
- Correct: Submitting proposed fictitious names to legal for clearance before publication

---

`IBM-Legal-30` | **Reproducing copyrighted material into a noncopyrighted publication may cause loss of copyright on the copied material.** | Severity: **warning** | Source: IBM Style p283

When reproducing material from a copyrighted publication in a noncopyrighted publication, the organization could lose copyright on the copied material. Consult the owner of the copyrighted material and obtain permission before republishing.

- Incorrect: Copying sections from a copyrighted manual into an uncopyrighted wiki without permission
- Correct: Obtaining written permission from the copyright holder before reproducing copyrighted content in a noncopyrighted format

---

`IBM-Legal-31` | **Verify that confidential material is not restricted before republishing in an unclassified publication.** | Severity: **warning** | Source: IBM Style p283

Before reproducing material from a confidential or restricted publication in an unclassified or public publication, verify that the information is not restricted and that you have permission to distribute it.

- Incorrect: Copying internal-only technical details into a public knowledge base without verification
- Correct: Confirming with the content owner that the material is cleared for public distribution before republishing

---

`IBM-Legal-32` | **Do not modify edition notice template text without legal review.** | Severity: **warning** | Source: IBM Style p170

Do not modify the text of an edition notice template without consulting a legal representative. Do not include edition numbers or dates unless no other method distinguishes between iterations of a publication.

- Incorrect: Editing the standard edition notice wording to match a preferred style without legal approval
- Correct: Using the standard edition notice template as-is, or consulting legal before any modifications

---

`IBM-Legal-33` | **Use "Copr." as the only legal abbreviation for "Copyright." Do not use "(c)" in place of ©.** | Severity: **warning** | Source: IBM Style p282

The only legal abbreviation for the word "Copyright" in a notice is "Copr." (use only where space is limited). Do not use a lowercase "c" in parentheses "(c)" in place of the copyright symbol ©. Do not include the words "All rights reserved" as part of the copyright notice.

- Incorrect: (c) 2024 IBM Corporation. All rights reserved.
- Correct: © Copyright IBM Corporation 2024

---

`IBM-Legal-34` | **Add the standard fictitious data disclaimer when using fictional information in examples.** | Severity: **warning** | Source: IBM Style p283

When using fictional information in examples, add a disclaimer to the legal notices stating that all names are fictitious and any similarity to real entities is coincidental.

- Incorrect: Using fictional company names in examples without any disclaimer in the legal notices
- Correct: Including the standard disclaimer: "This information contains examples of data and reports used in daily business operations. All of these names are fictitious, and any similarity to actual names is entirely coincidental."

---

`IBM-Legal-35` | **Some jurisdictions legally require AI assistants to disclose their non-human identity.** | Severity: **warning** | Source: IBM Style p62

Ensure AI-generated content is labeled and that AI assistants identify themselves as non-human agents. Some municipalities have laws requiring disclosure.

- Incorrect: An AI chatbot greeting that says "Hi, I'm Alex. How can I help?" without disclosing it is AI
- Correct: "Hi, I'm Alex, an AI assistant. How can I help you today?"

---

`IBM-Legal-36` | **Do not include links to uncontrolled social media content in client-facing documentation.** | Severity: **warning** | Source: IBM Style p76

Do not link to uncontrolled social media content in client-facing documentation. Consult legal counsel before linking to any social media. Consider whether the linked content could change to contradict your message.

- Incorrect: Linking to an external blog post or social media thread from product documentation without legal review
- Correct: Linking only to controlled, official content or obtaining legal approval before linking to social media

---

`IBM-Legal-37` | **Do not use output from third-party generative AI tools in published materials.** | Severity: **warning** | Source: IBM Style p77

Do not use the output from ChatGPT or other non-IBM large language model and generative AI tools in any published materials. The output might infringe intellectual property rights or contain inaccuracies.

- Incorrect: Copying text generated by a third-party AI chatbot into product documentation
- Correct: Writing original content or using approved internal AI tools for content assistance

---

`IBM-Legal-38` | **Do not use abbreviations on front covers unless they are trademarks.** | Severity: **warning** | Source: IBM Style p89

For legal reasons, do not use abbreviations on front covers of publications unless the abbreviations are registered trademarks.

- Incorrect: Using "DB2" on a publication cover when it is not a trademark
- Correct: Using the full product name on the cover, or using a trademarked abbreviation

---

`IBM-Legal-39` | **Use the full official product name on first reference. Do not use "Version" or "Release" abbreviations in official names.** | Severity: **warning** | Source: IBM Style p231-234

At first occurrence, spell out the full official product name with the version, release, and modification level. Do not use "Version," "Release," "V," or "R" in references to an official product name. Use lowercase "version" for generic references after the first mention.

- Incorrect: IBM Cognos Analytics Version 11.0; IBM Db2 V12.1
- Correct: IBM Cognos Analytics 11.0 (first reference); Cognos Analytics version 11.0 (subsequent)

---

`IBM-Legal-40` | **Do not hyphenate "as a service" terms. Do not capitalize unless part of official product name.** | Severity: **suggestion** | Source: IBM Style p232

Write "as a service" terms without hyphens and in lowercase unless part of an official product name. When abbreviating to XaaS, the S is uppercase.

- Incorrect: database-as-a-service; Identity as a Service; S-a-a-S
- Correct: database as a service; identity as a service; SaaS

---

`IBM-Legal-41` | **Order previous versions most-recent-first in migration content. Use "or earlier"/"or later" for version ranges.** | Severity: **suggestion** | Source: IBM Style p234

When writing about migrating from multiple versions, list the most recent version first. Use "or earlier" and "or later" to describe version ranges.

- Incorrect: Migrate from version 4.1, 4.2, or 5.1; Requires ProductName 5.1 and above
- Correct: Migrate from version 5.1, 4.2, or 4.1; Requires ProductName 5.1 or later

---

`IBM-Legal-42` | **Include a source reference or disclaimer for geographic maps showing country borders.** | Severity: **suggestion** | Source: IBM Style p180

If a geographic map outlines country borders, include a reference to the source of the map, or include the disclaimer "This map might not reflect actual political or geographic boundaries."

- Incorrect: Including a map showing country borders with no source attribution or disclaimer
- Correct: Adding the standard map disclaimer or citing the map source

---

`IBM-Legal-43` | **Use "full name" only for single-field entry. Use "given name" and "surname" for separate fields.** | Severity: **suggestion** | Source: IBM Style p228

Use "full name" as a field label only when the full name is to be entered in a single field. If given name and surname are in separate fields, label them "Given name" and "Surname."

- Incorrect: Separate form fields both labeled "Name" or "First name" and "Last name"
- Correct: Separate form fields labeled "Given name" and "Surname"
