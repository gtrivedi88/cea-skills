# Expected Findings

Each finding includes a Rule column citing the reference file and rule number (e.g., RH-Grammar-08).

## sample-procedure-bad.adoc

### Grammar and Language
- Line 3 | warning | RH-Grammar-08 | Passive voice "is configured by the administrator"
- Line 4 | warning | RH-Grammar-10 | Future tense "We will walk you through"
- Line 4 | warning | RH-Grammar-13 | First person "We will walk"
- Line 5 | error | RH-Word-097 | "Please follow" -- do not use "please" in procedural docs
- Line 3-4 | suggestion | RH-Grammar-25 | Sentence over 25 words (translatability)

### Structure and Modular Documentation
- Line 2 | error | RH-Modular-06 | Title "Configure the Application" is not a gerund phrase
- Line 1 | error | RH-Modular-21 | Missing anchor ID [id="filename_{context}"]
- Line 10 | error | RH-Modular-11 | "Prerequisite" should be plural "Prerequisites"
- Line 13 | error | RH-Modular-09 | Steps use "should" instead of imperative form
- Line 28 | warning | RH-Modular-11 | "Additional Resource" should be plural "Additional resources" (sentence case)

### Formatting
- Line 19-20 | error | RH-Format-01 | Multiple commands in single code block (vi and systemctl)
- Line 18 | warning | RH-Format-02 | No language attribute on code block [source]

### Accessibility
- Line 25 | error | RH-Access-01 | Image has no alt text: image::whitelist-config.png[]
- Line 29 | error | RH-Access-07 | Non-descriptive link text "here"
- Line 7 | warning | RH-Access-16 | Spatial reference "on the left side of the screen"

### Word Usage
- Line 16 | error | RH-Word-139 | "utilize" -- use "use"
- Line 23 | error | RH-Word-149 | "whitelist" -- use "allowlist" (conscious language)
- Line 27 | caution | RH-Word-124 | "Terminate" -- use "stop" or "end"
- Line 27 | caution | RH-Word-051 | "execute" -- use "run"
- Line 7 | error | RH-Word-026 | "click on" -- use "click"
- Line 3 | warning | RH-Word-014 | "backend" -- write as "back end" (noun) or "back-end" (adjective)

### Technical Elements
- Line 7 | warning | RH-Tech-01 | "click on" for UI interaction -- use "click"

### Links and References
- Line 29 | error | RH-Link-04 | Link text "here" is not descriptive

## sample-concept-bad.adoc

### Grammar and Language
- Line 3 | warning | RH-Grammar-16 | Anthropomorphism "wants to provide"
- Line 17 | warning | RH-Grammar-16 | Anthropomorphism "smart enough", "knows"
- Line 17 | warning | RH-Grammar-10 | Future tense "will automatically restart"

### Structure and Modular Documentation
- Line 9 | warning | RH-Modular-04 | Procedure steps in a concept module ("run the following command")

### Word Usage
- Line 5 | error | RH-Word-068 | "i.e." -- use "that is"
- Line 18 | error | RH-Word-044 | "e.g." -- use "for example"
- Line 14 | warning | RH-Word-057 | "frontend" -- write as "front end" or "front-end"
- Line 14 | warning | RH-Word-014 | "backend" -- write as "back end" or "back-end"

### Formatting
- Line 11 | warning | RH-Format-02 | No language attribute on code block

### Links and References
- Line 22 | error | RH-Link-02 | URL shortener (bit.ly) used
- Line 22 | error | RH-Link-04 | Non-descriptive link text "more info"

## sample-false-positives.adoc

Expected: Zero or near-zero findings. Specifically:
- `master-0`, `blacklist`, `slave_replica` inside code blocks/YAML: NOT flagged
- `firewall-controller` as component name: NOT flagged
- Standalone module without assembly context: NOT penalized
- Legitimate reference to YAML field name `blacklist` in prose: NOT flagged (or at most a suggestion)

## sample-clean.adoc

Expected: Zero findings (no violations)
