# Technical elements

## UI elements

`RH-Tech-01` | **error** | Source: IBM
Bold UI element labels and match the exact capitalization and spelling shown in the interface. Do not include punctuation such as ellipsis that indicates required input. Follow the label with the element type (button, field, list, tab, checkbox, etc.) when needed for clarity.

- Incorrect: `Click **Save As...** and then type a file name.`
- Correct: `Click **Save As** and then type a file name.`

`RH-Tech-02` | **error** | Source: IBM
Use the correct verb for each UI element type: _click_ for buttons, links, menu items, and tabs; _select_ or _clear_ for checkboxes; _select_ for radio buttons and list items; _type_ or _enter_ for fields; _expand_ or _collapse_ for expandable sections; _set_ for switches. Do not use "click on".

- Incorrect: `Click on **Save As**.`
- Correct: `Click **Save As**.`

`RH-Tech-03` | **warning** | Source: IBM
Do not use a UI label as a generic noun or verb. Always pair the label with an appropriate action verb and, when necessary, the element type.

- Incorrect: `**Configure** the device.`
- Correct: `Click **Configure** to set up the device.`

`RH-Tech-24` | **warning** | Source: IBM
Use specific prepositions with UI elements: "in" for fields, dialogs, windows, and panes; "on" for dashboards, menus, pages, tabs, and toolbars; "from" for lists, drop-down lists, and combo boxes.

- Incorrect: `Select an option on the drop-down list.`
- Correct: `Select an option from the drop-down list.`

`RH-Tech-25` | **error** | Source: IBM
Do not use colloquial food-based names for UI elements: "hamburger menu," "kebab icon," "toast notification." Refer to elements by their tooltip name or a generic description.

- Incorrect: `Click the hamburger menu.`
- Correct: `Click the main menu icon.`

`RH-Tech-26` | **warning** | Source: IBM
For describing what happens after a user action, use "is displayed" for group elements and "opens" for windows and wizards. Do not use "appears" or the active form "displays."

- Incorrect: `The Settings dialog appears.`
- Correct: `The Settings dialog opens.` or `The Settings dialog is displayed.`

`RH-Tech-27` | **suggestion** | Source: IBM
When the current state of a checkbox or radio button is unknown, use "Ensure that" and state the required end-state.

- Correct: `Ensure that the **Full report** checkbox is selected.`

`RH-Tech-28` | **suggestion** | Source: IBM
For sliders, use "move" as the verb. Avoid "left" and "right" -- use the target value instead.

- Incorrect: `Move the **Delay** slider to the right.`
- Correct: `Move the **Delay** slider toward **Slow**.`

`RH-Tech-29` | **suggestion** | Source: IBM
For switches (toggles), use "set" followed by the element name and state: `Set **Parental Controls** to **On**.`

`RH-Tech-30` | **warning** | Source: IBM
If an icon labels a button, treat it as a button (omit "icon"). If an icon opens a menu, refer by label + "icon." If an icon has no label or tooltip, use a generic description.

`RH-Tech-31` | **suggestion** | Source: IBM
For mobile-only content, use "tap" instead of "click." For mixed mobile and desktop content, use "select" as a generic alternative. Use "swipe" and "pinch" for touch gestures.

`RH-Tech-32` | **suggestion** | Source: IBM
Place locational or contextual orientation at the start of the sentence, not the end.

- Incorrect: `Select **Times New Roman** from the **Fonts** list.`
- Correct: `From the **Fonts** list, select **Times New Roman**.`

`RH-Tech-33` | **warning** | Source: IBM
Do not reproduce format-mask text (###-###-####) or (required)/(optional) annotations from the UI in documentation.

- Incorrect: `In the **Telephone (###-###-####)** field, enter your phone number.`
- Correct: `In the **Telephone** field, enter your phone number.`

## Commands

`RH-Tech-04` | **error** | Source: IBM
Format command names in bold monospace in running text. Follow the command name with the word _command_ to clarify that it is a command, unless the context already makes this obvious.

- Incorrect: `You can use db2trc to record information about operations.`
- Correct: `You can use the **db2trc** command to record information about operations.`

`RH-Tech-05` | **error** | Source: IBM
Do not use a command name as a verb. Rephrase the sentence so the command is a noun used with an action verb.

- Incorrect: `**REORG** the database.`
- Correct: `To reorganize the database, use the **REORG** command.`

`RH-Tech-34` | **suggestion** | Source: IBM
Use standard syntax notation: vertical bars (|) for alternatives, square brackets ([]) for optional items, braces ({}) for required choices, underline for default values, italic monospace for variables, regular monospace for literals.

## Code and command examples

`RH-Tech-06` | **warning** | Source: IBM
Introduce a multiline code example with a complete sentence ending in a colon, or with a short fragment such as "For example:". Do not split a sentence around a code block.

- Incorrect:
  ```
  The following example:
  SELECT FLOOR(3.5)
  results in these values: 03.
  ```
- Correct:
  ```
  The following example uses the FLOOR function, which returns
  the largest integer value that is less than or equal to the argument:

  SELECT FLOOR(3.5)

  The result of the query is 03.
  ```

`RH-Tech-07` | **warning** | Source: RH
Set the language attribute on every source code block so that syntax highlighting is applied. Use `#` (comment) for ellipses in YAML code blocks because YAML reserves `...` as a document-end marker.

- Incorrect (YAML with bare ellipsis):
  ````
  ----
  apiVersion: v1
  kind: Secret
  ...
  ----
  ````
- Correct:
  ````
  [source,yaml]
  ----
  apiVersion: v1
  kind: Secret
  # ...
  ----
  ````

`RH-Tech-08` | **warning** | Source: RH
For commands requiring root privileges, prefer `sudo` over `su -`. When `sudo` is used, show the `$` prompt (regular user), not `#`. State the privilege requirement in the step text or prerequisites; do not rely solely on the shell prompt.

- Incorrect: `# systemctl start firewalld`
- Correct:
  ```
  $ sudo systemctl start firewalld
  ```

`RH-Tech-35` | **warning** | Source: IBM
When a command must be entered on one line but wraps in the display, explicitly state that in the introductory text: "Enter the following command on one line:"

`RH-Tech-36` | **suggestion** | Source: IBM
To omit lines from a code snippet, place `...` on its own line. In YAML code blocks, use `# ...` (commented) because YAML reserves `...` to indicate end-of-document.

`RH-Tech-37` | **warning** | Source: IBM
If a code example ends a sentence, end with a period. If the period could be mistaken as part of the code, put the example on a separate line.

`RH-Tech-38` | **warning** | Source: RH
Use `$` for the regular user prompt and `#` for the root prompt. When a command includes `sudo`, use `$` not `#`. State root-privilege requirements in step text, not just the prompt symbol. Use `sudo` syntax rather than `su -` for temporary privilege escalation.

## File paths and directories

`RH-Tech-09` | **error** | Source: IBM
Format file names, file extensions, directory names, and paths in monospace. Follow the name with the identifying noun (_file_, _directory_, _extension_). Do not place the noun _file_ or _directory_ before the name.

- Incorrect: `View the file **readme.txt** to determine the version level.`
- Correct: `View the `readme.txt` file to determine the version level.`

`RH-Tech-10` | **suggestion** | Source: IBM
On Unix-like systems (Linux, macOS), you can use a tilde (`~`) to represent the user's home directory in a file path.

- Incorrect: `Edit the `/Users/jdoe/Documents/myfile.json` file.`
- Correct: `Edit the `~/Documents/myfile.json` file.`

`RH-Tech-39` | **suggestion** | Source: IBM
The period in a file extension is pronounced "dot," so use the article "a" (not "an"): "a `.exe` file" not "an `.exe` file."

`RH-Tech-40` | **suggestion** | Source: IBM
Refer to drives as "drive C" (capital letter, no colon, no backslash). Not "drive c", "the C: drive", or "the C:\ drive."

`RH-Tech-41` | **suggestion** | Source: IBM
If a file path does not fit on one line, break after a slash or backslash. Do not add a hyphen at the break.

## Keyboard keys

`RH-Tech-11` | **error** | Source: IBM
Use initial capitals for key names. Do not highlight (bold or monospace) key names. Use _press_ for action keys (Enter, Esc, Shift, Tab) and _type_ or _enter_ for keys that produce character output.

- Incorrect: `Press return.`
- Correct: `Press Return.`

`RH-Tech-12` | **error** | Source: IBM
For key combinations, use a plus sign (+) with no spaces between key names. Write both key names with initial capitals.

- Incorrect: `Press ctrl + c.`
- Correct: `Press Ctrl+C.`

## Menus and navigation

`RH-Tech-13` | **error** | Source: IBM
Use bold for menu names, menu items, and the greater-than separator symbol (>). Insert a space on each side of the separator.

- Incorrect: `Click File->Tools->User preferences.`
- Correct: `Click **File > Tools > User preferences**.`

`RH-Tech-14` | **suggestion** | Source: IBM
If the navigation tree contains variable elements, use lowercase bold italic for the variable items.

- Incorrect: `Expand **Performance > Advisor types > USERTYPE > Diagnostics**.`
- Correct: `Expand **Performance > Advisor types >** ***usertype*** **> Diagnostics**.`

## Mouse actions

`RH-Tech-15` | **error** | Source: IBM
Do not use the preposition _on_ with mouse actions. Use _click_, _double-click_, and _right-click_ directly before the UI element. Do not use _select_ where _click_ is appropriate for a tab or button.

- Incorrect: `Click on **Save As**.`
- Correct: `Click **Save As**.`

`RH-Tech-16` | **warning** | Source: IBM
Use _click_ (not _select_) for tabs, buttons, and links. Use _double-click_ for icons that require it. Prefer _right-click_ over "Using the right mouse button, click".

- Incorrect: `Select the **Shortcut** tab.`
- Correct: `Click the **Shortcut** tab.`

## Programming elements

`RH-Tech-17` | **error** | Source: IBM
Format keywords, API names, class names, method names, and constants in monospace. Follow the element with its type noun (_method_, _class_, _API_, _parameter_, _statement_) so that readers understand what it represents.

- Incorrect: `You can use sqledrpd to drop a database.`
- Correct: `You can use the `sqledrpd` API to drop a database.`

`RH-Tech-18` | **warning** | Source: IBM
Do not use a keyword or API name as a verb. Rephrase so the element remains a noun with an identifying type noun.

- Incorrect: `**DROP** the object.`
- Correct: `To delete an object, issue the **DROP** statement.`

## IP addresses and MAC addresses

`RH-Tech-19` | **error** | Source: RH
Use reserved documentation-only IP address ranges in all examples to avoid conflicts with real networks. For IPv4 use 192.0.2.0/24, 198.51.100.0/24, or 203.0.113.0/24 (RFC 5737). For IPv6 use the 2001:DB8::/32 prefix (RFC 3849).

- Incorrect: `Set the gateway to `10.0.0.1`.`
- Correct: `Set the gateway to `192.0.2.1`.`

`RH-Tech-20` | **error** | Source: RH
Use reserved MAC address ranges for documentation examples. Use the prefix `52:54:00` for KVM/QEMU examples or `06:00:00` for other cases. Never use a MAC address that could match a real device.

- Incorrect: `Set the MAC address to `AA:BB:CC:DD:EE:FF`.`
- Correct: `Set the MAC address to `52:54:00:a1:b2:c3`.`

`RH-Tech-42` | **error** | Source: RH
Use RFC 5737 ranges for IPv4 examples: 192.0.2.0/24, 198.51.100.0/24, 203.0.113.0/24. Use RFC 3849 range for IPv6: 2001:DB8::/32. Use the Xensource OUI for MAC addresses in examples: 00:16:3E:xx:xx:xx.

## Command line data entry

`RH-Tech-21` | **warning** | Source: IBM
When instructing users to provide data at a command line, use the verbs _type_, _enter_, or _specify_ consistently. Format the data that users must provide in monospace. Spell and capitalize the data exactly as the user must provide it.

- Incorrect: `On the command line, put in your password.`
- Correct: `On the command line, type your password.`

`RH-Tech-22` | **warning** | Source: IBM
If user-entered data includes a variable, show the variable in italic monospace and explain what it represents immediately afterward, optionally using _where_ to introduce the explanation.

- Incorrect:
  ```
  Type the following text:
  filename REPLACE
  ```
- Correct:
  ```
  Type the following text:
  _filename_ REPLACE

  where _filename_ specifies the name of the replacement file.
  ```

## Screenshots

`RH-Tech-23` | **suggestion** | Source: RH
Minimize the use of screenshots. They are difficult to translate, cannot be read by screen readers, and become outdated quickly. Prefer textual descriptions of UI procedures. When a screenshot is essential, provide descriptive alt text.

- Incorrect: `image::settings-panel.png[]`
- Correct: `image::settings-panel.png[The Settings panel showing the General tab with the language selector set to English]`


Filtered gap entries from IBM Style Technical Elements (pp. 235-278).
Entries removed: IBM-specific products/services, IBM internal jargon, duplicates of existing RH-Tech/IBM-Tech rules.
Sequential numbering starts at IBM-Tech-43 (next available after highest existing rule RH-Tech-42).

---

## Code and command examples (IBM pp. 235-237)

**IBM-Tech-43** | **suggestion** | Source: IBM
IBM Style page: 235
Use examples to support text, not replace it. Do not expect users to extrapolate instructions from examples.

**IBM-Tech-44** | **warning** | Source: IBM
IBM Style page: 235
Use a monospaced font to show examples. To emphasize a new or changed line, use a bold monospaced font. Consider using indentation to make it easier for users to follow the flow of an example.

**IBM-Tech-45** | **warning** | Source: IBM
IBM Style page: 236
If you use an inline code example, ensure that it is part of a complete sentence, not just a sentence fragment.

- Incorrect: `For example, ` `` `systemctl restart httpd` `` `.`
- Correct: `For example, enter ` `` `systemctl restart httpd` `` `.`

**IBM-Tech-46** | **suggestion** | Source: IBM
IBM Style page: 236
Use a consistent approach for captioning examples. Large examples can be shown as figures with captions; small examples can be embedded in text without captions. If you use captions, use informative ones that help the reader identify the examples in the table of contents.

**IBM-Tech-47** | **suggestion** | Source: IBM
IBM Style page: 236
If you indent examples, use a consistent approach throughout the documentation.

**IBM-Tech-48** | **suggestion** | Source: IBM
IBM Style page: 237
Avoid overly long examples. It is harder to maintain understanding of an example that must be broken up, such as across several screens in a video or slides in a presentation.

**IBM-Tech-49** | **warning** | Source: IBM
IBM Style page: 237
If the example is from software that uses continuation characters (e.g., backslash `\`), show the example exactly as it is displayed in the program, including the continuation characters.

## Command line data entry (IBM pp. 237-239)

**IBM-Tech-50** | **suggestion** | Source: IBM
IBM Style page: 237
In documentation for Windows-only, use "command prompt." In documentation for other operating systems or for both Windows and others, use "command line."

**IBM-Tech-51** | **warning** | Source: IBM
IBM Style page: 238-239
When explaining multiple variables from a command, create a vertical list for better readability. Use a definition list or simple list. If you introduce the list with the word "where," use a colon after "where." Use a consistent style for descriptions in lists (either full sentences or sentence fragments starting with third-person verb or noun phrase, with consistent capitalization).

**IBM-Tech-52** | **warning** | Source: IBM
IBM Style page: 239
If users might mistake punctuation for part of the data to enter, rewrite the sentence. Put the data on a separate line to avoid ambiguity.

- Incorrect: `Type the following characters: /\*%$.`
- Correct:
  ```
  Type the following characters:
  /\*%$
  ```

## Command syntax (IBM pp. 239-246)

**IBM-Tech-53** | **suggestion** | Source: IBM
IBM Style page: 239
To specify simple command syntax (as in task topics), use text. To specify complex syntax (as in reference topics), use syntax diagrams (railroad diagrams) if your authoring tool supports them; otherwise, use text.

**IBM-Tech-54** | **warning** | Source: IBM
IBM Style page: 239-240
Use a monospaced font for command names and for parameters/options that are not variable values. Use an italic monospaced font for variable values. For non-numeric variables, use short descriptive terms (e.g., `filename`). For numeric variables, use a short word (`max`), a single letter (`n`), or multiple letters (`nnnn`) to indicate the number of digits.

**IBM-Tech-55** | **suggestion** | Source: IBM
IBM Style page: 240
If you can specify the same variable multiple times, use consecutive letter or number suffixes (e.g., `max1`, `max2`, or `n1`, `n2`) and use an ellipsis to indicate more variables can follow.

**IBM-Tech-56** | **suggestion** | Source: IBM
IBM Style page: 240
For multiple-word variable names, remove spaces or connect words with underscores (e.g., `database_name`). Base the decision on clarity and the technology convention being documented.

**IBM-Tech-57** | **warning** | Source: IBM
IBM Style page: 240
Explain the meanings of items in the syntax immediately after showing the syntax. Be consistent in explaining both parameters and options, or just the options. Optionally use the word "where" (lowercase `w`) to introduce the explanations.

**IBM-Tech-58** | **warning** | Source: IBM
IBM Style page: 241-242
Use a bold monospaced font for parameters and a monospaced font for options, except for variable values which use italic monospace. If you use angle brackets in syntax, include the angle brackets in the variable description. Use underlining and text to indicate default parameter values. Optionally use text to indicate whether an item is required, optional, or can be specified multiple times.

**IBM-Tech-59** | **suggestion** | Source: IBM
IBM Style page: 242-244
When using syntax diagrams: use double right-facing arrowheads (>>-) for the beginning and a dash-right-arrowhead-left-arrowhead (-><) for the end. Put required items on the main path, optional items below, choices in a stack (first required choice on main path), and defaults above the main path. Use an arrow above the main path returning to the left to indicate items that can be specified multiple times.

**IBM-Tech-60** | **warning** | Source: IBM
IBM Style page: 242
Syntax diagrams are inaccessible to screen readers. Both dotted decimal format and Backus-Naur Form (BNF) are alternative accessible formats. Always provide an alternative accessible format when using syntax diagrams.

**IBM-Tech-61** | **warning** | Source: IBM
IBM Style page: 244
Explain parameters and options after the syntax diagram in the same order they appear in the diagram. If order is not significant and parameters are numerous, alphabetize them. Use a definition list for parameter/option descriptions; use nested lists for multiple options of a single parameter.

## Commands (IBM pp. 246-248)

**IBM-Tech-62** | **warning** | Source: IBM
IBM Style page: 246
For case-sensitive command languages, show commands, parameters, and options exactly as they must be entered. For case-insensitive languages, show them in lowercase. For multi-OS documentation where case sensitivity varies, show commands in the case-sensitive form.

**IBM-Tech-63** | **suggestion** | Source: IBM
IBM Style page: 246
When specifying a sequence of commands, parameters, or options, the identifying noun (command, parameter, option) can be placed only after the last item in the sequence. The identifying noun can be omitted in columns if the heading provides it, or in lists if the introduction provides it.

**IBM-Tech-64** | **suggestion** | Source: IBM
IBM Style page: 246
As an alternative to using a technical name followed by its type noun, you can refer to a command, parameter, or option by using a lowercase descriptive phrase that includes an adjective and a noun (e.g., "the trace facility" instead of "the `db2trc` command").

**IBM-Tech-65** | **warning** | Source: IBM
IBM Style page: 247
To instruct users to enter commands, use a verb such as "run," "type," "enter," or "issue." Use one term consistently throughout your information.

**IBM-Tech-66** | **warning** | Source: IBM
IBM Style page: 247
Even if the command is at the end of a sentence, end the sentence with a period. Consider putting the command on a separate line if: the period might be mistaken as part of the command, the command contains a period, or the command is likely to be copied and pasted.

**IBM-Tech-67** | **suggestion** | Source: IBM
IBM Style page: 247
When the surrounding text makes it clear you are describing a command to enter on the command line, you can omit the word "command" after the command name (e.g., "On the command line, type `restart`.").

## Files and directories (IBM pp. 248-249)

**IBM-Tech-68** | **suggestion** | Source: IBM
IBM Style page: 248
Use lowercase for file names and directory names for operating systems and applications that are not case-sensitive. For case-sensitive systems, use the capitalization used in the OS or application program.

**IBM-Tech-69** | **warning** | Source: IBM
IBM Style page: 248
When referring to a subdirectory by using a full path name, use a forward slash (/) for Unix-like systems or backslash (\) for Windows, according to the OS convention. Be consistent and describe the convention if necessary for multi-OS documentation.

**IBM-Tech-70** | **suggestion** | Source: IBM
IBM Style page: 248
To express part of a path name as a variable, use a short, descriptive word in italic monospace font (e.g., `c:\data\`*`filename`*`.bat`).

**IBM-Tech-71** | **suggestion** | Source: IBM
IBM Style page: 249
It is acceptable to use a file name, extension, file type, or directory name as a standalone noun (without the type noun) in lists where the introduction specifies the identifying noun, or in columns where the heading specifies it.

**IBM-Tech-72** | **suggestion** | Source: IBM
IBM Style page: 249
Define the abbreviation for a file type on first use if the abbreviation is not commonly known to the target audience (e.g., "Delete the database manager (DBM) file.").

**IBM-Tech-73** | **suggestion** | Source: IBM
IBM Style page: 249
To refer to the location of subdirectories, use the preposition "in" (e.g., "All the associated subdirectories are in the `tools` directory.").

## Keyboard keys (IBM pp. 249-252)

**IBM-Tech-74** | **suggestion** | Source: IBM
IBM Style page: 250
Use uppercase letters to describe letter keys (e.g., "Type N." "Enter J.").

**IBM-Tech-75** | **suggestion** | Source: IBM
IBM Style page: 250
If a key has a symbol printed on it, at first reference use the descriptive name of the key followed by the symbol in parentheses (e.g., "press the Backslash key (\). Press \ again."). For later references, use only the symbol if no ambiguity would result.

**IBM-Tech-76** | **suggestion** | Source: IBM
IBM Style page: 250
For function keys (F1, F2, etc.) or program access keys, use the descriptive name at first reference only if needed for clarity. If you use the descriptive name, follow it with the text printed on the key in parentheses. For later references, use only the printed text if unambiguous.

**IBM-Tech-77** | **suggestion** | Source: IBM
IBM Style page: 250
If a key has an abbreviated name printed on it, use the abbreviated name instead of the spelled-out name when the meaning is clear (e.g., "Press Caps Lock." "Press Ctrl+Alt+Del.").

**IBM-Tech-78** | **suggestion** | Source: IBM
IBM Style page: 250
Use an article with a descriptive key name but not with an abbreviated name, symbol, number, or letter that is printed on a key (e.g., "Press the Escape key." vs. "Press Esc.").

**IBM-Tech-79** | **suggestion** | Source: IBM
IBM Style page: 250-251
When referring to a group of keyboard keys logically connected by function, refer to them as a group (e.g., "Use the arrow keys to..." or "Each of the function keys...").

**IBM-Tech-80** | **suggestion** | Source: IBM
IBM Style page: 251
If your primary audience is Mac users, use Mac-specific key names and symbols. Avoid providing instructions for multiple types of keyboards, as doing so can clutter instructions and confuse readers.

**IBM-Tech-81** | **suggestion** | Source: IBM
IBM Style page: 252
If the key that you press is a symbol key, avoid ambiguity by spelling out the name of the key and following the key name with the keyboard symbol in parentheses (e.g., "Press Alt+minus sign key (-).").

**IBM-Tech-82** | **suggestion** | Source: IBM
IBM Style page: 252
If you press the same key twice, write the second action in a separate sentence (e.g., "Press Alt+Shift+Q. Press Q again.").

**IBM-Tech-83** | **suggestion** | Source: IBM
IBM Style page: 252
In instructions to press a key while clicking the mouse, write "press *keyname* and click ..." (e.g., "Press Shift and click the last item in the list.").

## Menus and navigation (IBM pp. 252-253)

**IBM-Tech-84** | **suggestion** | Source: IBM
IBM Style page: 252
Refer to the choices on a menu as "menu items" (not "options" or "choices").

**IBM-Tech-85** | **suggestion** | Source: IBM
IBM Style page: 252-253
Differentiate instructions for experienced vs. novice users when navigating menus. Experienced users: "Click **File > Tools > User preferences**." Novice users: "From the **File** menu, click **Tools**, and then click **User preferences**."

**IBM-Tech-86** | **suggestion** | Source: IBM
IBM Style page: 253
Consider whether you must explain that a pop-up menu is displayed when users right-click an object or a window. This behavior is widely understood.

**IBM-Tech-87** | **suggestion** | Source: IBM
IBM Style page: 253
Assume that users know where the Windows **Start** button is located; do not specify the location of the button. (e.g., "Click **Start > ...**")

**IBM-Tech-88** | **suggestion** | Source: IBM
IBM Style page: 253
Use the standard menu format (bold items with > separator) for navigating directory structures and files, not just menus. (e.g., "From the root directory, click **pub > docs > formal > 99-07.59.pdf**.")

## Mouse buttons (IBM p. 253)

**IBM-Tech-89** | **suggestion** | Source: IBM
IBM Style page: 253
Unless stated otherwise, instructions for a mouse apply to right-handed users and the left mouse button. If you must distinguish between buttons, use "left mouse button," "middle mouse button," and "right mouse button."

**IBM-Tech-90** | **suggestion** | Source: IBM
IBM Style page: 253
Use the term "double right-click" to refer to a double-click action with the right mouse button (e.g., "Double right-click the histogram bar.").

## Programming elements -- Keywords (IBM pp. 254-255)

**IBM-Tech-91** | **warning** | Source: IBM
IBM Style page: 254
For case-sensitive programming languages, spell keywords as required by the language syntax. For case-insensitive languages, use uppercase for keywords.

**IBM-Tech-92** | **suggestion** | Source: IBM
IBM Style page: 254
Some keywords incorporate a keyword type as part of the name. Even so, specify the keyword type after the keyword, or refer to the keyword by using a lowercase descriptive phrase (e.g., "use the `locktimeout` configuration parameter" not just "use `locktimeout`").

## Programming elements -- Variables (IBM p. 255)

**IBM-Tech-93** | **warning** | Source: IBM
IBM Style page: 255
For non-numeric variables, use a short, descriptive term in italic monospace (e.g., *`filename`*). For numeric variables, use a descriptive word (*`max`*), a single letter (*`n`*), or multiple letters (*`nnnn`*) to indicate the number of digits. Use complete words or phrases to communicate the meaning of the variable to the audience.

**IBM-Tech-94** | **warning** | Source: IBM
IBM Style page: 255
If a user is likely to paste a variable value from documentation into a location that does not support italic font (e.g., a command line or script), enclose the variable in angle brackets and apply italic font to both the brackets and the variable (e.g., *`<filename>`*).

## UI elements -- Location of interface elements (IBM p. 256)

**IBM-Tech-95** | **warning** | Source: IBM
IBM Style page: 256
When referring to the location of a UI element, do not use only sensory words such as "top," "bottom," "right," or "left." In addition to sensory words, refer to the element by its label or tooltip. Use accessible alternatives: "top" -> "beginning/start"; "bottom" -> "end"; "below/following" -> often removable; "right/left" -> can be removed or supplemented with the UI label.

## UI elements -- References to interface elements (IBM pp. 256-258)

**IBM-Tech-96** | **suggestion** | Source: IBM
IBM Style page: 257
Use one of the following approaches when referring to a UI element: (1) Use the label + element type for elements like fields and lists, (2) Use only the label for buttons and similar elements where the type is obvious, (3) Use only the element type if users clearly know which element, or (4) Tell the user to perform the action without referencing any element at all.

## UI elements -- Usage and highlighting table (IBM pp. 258-274)

**IBM-Tech-97** | **suggestion** | Source: IBM
IBM Style page: 259
**Breadcrumb** element: Use *click* as the verb. Refer to it by its link text. If you must distinguish from other link-style elements, use "link text followed by *breadcrumb*." All breadcrumb steps are links. Highlighting: Bold.

**IBM-Tech-98** | **suggestion** | Source: IBM
IBM Style page: 260
**Combo box** element: Use the preposition "from" for the list portion and "in" for the field portion. Use *select* for choosing from the list; use *type a value* or *enter a value* for the field. Label: refer to it by label + "list." Highlighting: Bold.

**IBM-Tech-99** | **suggestion** | Source: IBM
IBM Style page: 260
**Content switcher** element: Use *click* as the verb. Refer to it by its label. Highlighting: Bold.

**IBM-Tech-100** | **suggestion** | Source: IBM
IBM Style page: 260
**Dashboard** element: Use preposition "on." Use *open* and *close* as verbs. Label: refer by label + "dashboard." If no label, use "on the dashboard." Highlighting varies by capitalization style (headline-style = no highlighting; sentence-style = double quotation marks).

**IBM-Tech-101** | **suggestion** | Source: IBM
IBM Style page: 261
**Date picker** element: Use preposition "in." Verb: *type* or *enter* (or *specify* for voice-activated input). Use *click* for selecting dates in a calendar widget. Label: by its label + "field." Highlighting: Bold.

**IBM-Tech-102** | **suggestion** | Source: IBM
IBM Style page: 261
**Dialog** element: Use preposition "in." Verb: Use *open* and *close* for immediate action results; use *is displayed* for describing presence. Do not use "appear" or "display." Label: by title + "dialog." Highlighting varies by capitalization style.

**IBM-Tech-103** | **suggestion** | Source: IBM
IBM Style page: 261
**Drop-down list** element: Use preposition "from" for instructions, "in" for descriptive text. Verb: *select* for items in the list, *click* for the arrow that opens the list. Label: by label + "list." Highlighting: Bold.

**IBM-Tech-104** | **suggestion** | Source: IBM
IBM Style page: 262
**Dual list box** element: Use preposition "from" for instructions, "in" for descriptive text. Verb: *select* for items, *click* for arrow buttons. Label: by label + "list." Highlighting: Bold.

**IBM-Tech-105** | **suggestion** | Source: IBM
IBM Style page: 262
**Expandable section** (accordion): Use *expand* to display content and *collapse* to hide it. In general, refer by label only; use "expandable section" only when referring to the interface element itself. Highlighting: Bold.

**IBM-Tech-106** | **suggestion** | Source: IBM
IBM Style page: 263
**Field** element: Use preposition "in." Verb: *type* or *enter*; use *specify* if voice-activated input is possible. Label: by label + "field." Highlighting: Bold.

**IBM-Tech-107** | **suggestion** | Source: IBM
IBM Style page: 263
**Link** element: Verb: *click*. Refer by its link text. If you must distinguish from other UI elements also labeled the same, use link text + "link." Highlighting: Bold.

**IBM-Tech-108** | **suggestion** | Source: IBM
IBM Style page: 264
**List** element: Use preposition "from" for instructions, "in" for descriptive text. Verb: *select*. Label: by label + "list." Highlighting: Bold.

**IBM-Tech-109** | **suggestion** | Source: IBM
IBM Style page: 264
**List box** element: Use preposition "from" for instructions, "in" for descriptive text. Verb: *select*. Label: by label + "list." Highlighting: Bold.

**IBM-Tech-110** | **suggestion** | Source: IBM
IBM Style page: 264
**Login page** element: Use preposition "on." Verb: *is displayed* for the page. Label: by title + "page." Highlighting varies by capitalization style.

**IBM-Tech-111** | **suggestion** | Source: IBM
IBM Style page: 265
**Menu** element: Use preposition "from" for instructions, "on" for descriptive text. Verb: *click* for menu name and menu item. Label: by label only, unless "menu" or "menu item" is required for clarity. Use "pop-up menu" only when necessary to refer to the type. For icon-based menus with no label: use "Main menu" for the hamburger icon; "Overflow menu" for the three-dot icon. Do not use "Hamburger menu" or "kebab icon."

**IBM-Tech-112** | **suggestion** | Source: IBM
IBM Style page: 266
**Navigation tree** element: Use preposition "in." Verb: *click* for selecting; *expand* for opening a chevron/plus sign; *collapse* for closing. When displayed within another element, refer to the containing element (e.g., "navigation panel"). Highlighting: Bold on item name.

**IBM-Tech-113** | **suggestion** | Source: IBM
IBM Style page: 266
**Notification** element: Use preposition "on." Verb: *is displayed* for describing its presence. Label: by title + "notification." If no title, use descriptive text. Highlighting varies by capitalization style.

**IBM-Tech-114** | **suggestion** | Source: IBM
IBM Style page: 267
**Page** element: Use preposition "on." Verb: *is displayed*. Label: by title + "page." Highlighting varies by capitalization style.

**IBM-Tech-115** | **suggestion** | Source: IBM
IBM Style page: 267
**Pane** element: Use preposition "in." Verb: *is displayed*. Label: by title + "pane." If no title, use descriptive name and/or relative location in the window + "pane." Highlighting varies by capitalization style.

**IBM-Tech-116** | **suggestion** | Source: IBM
IBM Style page: 268
**Panel** element: Use preposition "in." Verb: *is displayed*. Label: by title + "panel." If no title, use descriptive name and/or relative location + "panel." Highlighting varies by capitalization style.

**IBM-Tech-117** | **suggestion** | Source: IBM
IBM Style page: 268
**Portal** element: Use preposition "in." Verb: *is displayed*. Label: by title + "portal" (if "portal" is not in the title). Highlighting varies by capitalization style.

**IBM-Tech-118** | **suggestion** | Source: IBM
IBM Style page: 269
**Radio button** element: Verb: *click* for selecting/deselecting. Use "selected" for a selected state. To distinguish from a push button, use "radio button" explicitly. Label: refer by label only in most cases. Highlighting: Bold.

**IBM-Tech-119** | **suggestion** | Source: IBM
IBM Style page: 270
**Tab** element: Use preposition "on." Verb: *click*. Label: by label + "tab." The area containing tab content can be a page, pane, view, or tab depending on the interface. Highlighting: Bold.

**IBM-Tech-120** | **suggestion** | Source: IBM
IBM Style page: 271
**Table** element: Use preposition "in." Verb: *select* for items. Label: by label + "table." Highlighting: Bold.

**IBM-Tech-121** | **suggestion** | Source: IBM
IBM Style page: 271
**Tag** element: Verb: *click*. Label: by label + "tag." Highlighting: Bold.

**IBM-Tech-122** | **suggestion** | Source: IBM
IBM Style page: 271
**Taskbar** element: Use preposition "on." Verb: *click*. Label: refer to the applicable interface element. Highlighting per the specific interface element guidance.

**IBM-Tech-123** | **suggestion** | Source: IBM
IBM Style page: 271
**Tile** element: Use preposition "on." Verb: *is displayed* for read-only tiles; *click* for clickable tiles. Label: by title + "tile." Highlighting varies by tile type (read-only vs. clickable bold).

**IBM-Tech-124** | **suggestion** | Source: IBM
IBM Style page: 272
**Time picker** element: Use preposition "in." Verb: *type* or *enter*; *specify* for voice input; *click* for selecting AM/PM. Label: by label + "field." Highlighting: Bold.

**IBM-Tech-125** | **suggestion** | Source: IBM
IBM Style page: 272
**Toolbar** element: Use preposition "on." Verb: *click*. Label: refer to the applicable interface element. Highlighting per the specific element guidance.

**IBM-Tech-126** | **suggestion** | Source: IBM
IBM Style page: 272
**Tooltip** element: Use preposition "in." Verb: *hover over* or *click*. Label: refer to it as "the tooltip." Highlighting: Bold.

**IBM-Tech-127** | **suggestion** | Source: IBM
IBM Style page: 273
**Type-ahead list** element: Use preposition "from" for instructions, "in" for descriptive text. Verb: *select*. Label: most type-ahead lists have no label; refer by descriptive name. Highlighting: N/A.

**IBM-Tech-128** | **suggestion** | Source: IBM
IBM Style page: 273
**Window** element: Use preposition "in." Verb: *open* and *close* for immediate results; *is displayed* for describing presence. Do not use "appear" or "display." Label: by title + "window." Highlighting varies by capitalization style.

**IBM-Tech-129** | **suggestion** | Source: IBM
IBM Style page: 273
**Wizard** element: Use preposition "in." Verb: *open* and *close* for immediate results; *is displayed* for presence. Do not use "appear" or "display." Label: by title + "wizard" (if "wizard" not in title). If no title, use descriptive name + "wizard." Highlighting varies by capitalization style.

**IBM-Tech-130** | **suggestion** | Source: IBM
IBM Style page: 274
**Plus sign (+) and minus sign (-)** in navigation trees: Verb: *expand* for clicking +, *collapse* for clicking -. Highlighting: Bold on item name that users expand or collapse.

## Web, IP, and email addresses (IBM pp. 274-278)

**IBM-Tech-131** | **warning** | Source: IBM
IBM Style page: 275
When referring to a web address, use the same capitalization as the web address you are linking to. Use a meaningful descriptive label (not "Click here"). Meaningful link text is important for screen readers and improves search results. Include keywords in the link label.

**IBM-Tech-132** | **warning** | Source: IBM
IBM Style page: 275
In online information, apply the link to the descriptive label. Do not include the web address in parentheses after the linked text. In PDF files, include the complete web address in parentheses after the descriptive label. In printed books, include the full URL. Apply the link to the descriptive label and do not include the word "website" in the link.

**IBM-Tech-133** | **suggestion** | Source: IBM
IBM Style page: 275
Use specific verbs and prepositions with web addresses: *see* or *go to* for directing readers to a website; *on* for describing where information is located; *from* for describing where to download a file. Do not use a colon between the verb/preposition and the link text when the web address is part of a sentence.

**IBM-Tech-134** | **warning** | Source: IBM
IBM Style page: 276
When using web addresses in examples, use IANA-reserved example domain names: example.com, example.net, example.org, example.edu. Do not use real domains like test.com, mycompany.com, etc.

**IBM-Tech-135** | **suggestion** | Source: IBM
IBM Style page: 276-277
For web addresses in examples that need host names, replace the domain name or a portion of it with example.com. For host names, replace the full domain to avoid pointing to real servers.

**IBM-Tech-136** | **suggestion** | Source: IBM
IBM Style page: 277
For email addresses in examples, use a user name followed by the @ sign and a domain name reserved by IANA (e.g., username@example.com).

**IBM-Tech-137** | **warning** | Source: IBM
IBM Style page: 277
**Formatting and punctuating web addresses**: No highlighting (when displayed as a link, the link format provides highlighting). End with a period if at the end of a sentence. If the link text ends in a question mark or exclamation point, do not follow it with a period. No trailing forward slashes at the end of a web address.

**IBM-Tech-138** | **suggestion** | Source: IBM
IBM Style page: 277-278
**Long addresses in PDF files and printed books**: Do not edit, hyphenate, or indent any part of a web address to make it fit on one line. If you must break a URL, break after a forward slash (/), double forward slash (//), or period. Do not add a hyphen at the break.

**IBM-Tech-139** | **suggestion** | Source: IBM
IBM Style page: 278
**Linking strategies**: Link only to reliable, authoritative websites. Do not link to blogs or wikis that can be edited by unreliable contributors. Choose among three strategies in order of link-breaking risk: (1) no link -- explain how to find the information (lowest risk), (2) link + explanation of how to find the information (medium risk), (3) direct deep link to specific content (highest risk). Be aware that deep links carry the highest risk of breaking.

**IBM-Tech-140** | **suggestion** | Source: IBM
IBM Style page: 239
**Explain syntax conventions**: If necessary, explain the syntax conventions in your documentation (e.g., in a preface or introductory chapter) so readers understand notation for required vs. optional elements, variables, and repetition.

**IBM-Tech-141** | **suggestion** | Source: IBM
IBM Style page: 251
**Keyboard key name reference**: Use the canonical descriptive names of keys: Alternate key (Alt), Backslash key (\), Control key (Ctrl or ^), Delete key (Delete or Del), Escape key (Esc), Enter key, Shift key, Tab key. Your keyboard might have different labels.

**IBM-Tech-142** | **warning** | Source: IBM
IBM Style page: 255
**Do not add verb endings to keywords**: Do not add verb suffixes ("-ed", "-ing") to keywords, and do not use a keyword as a verb. Exception: Boolean operators AND/OR (e.g., "ANDing" and "ORed" are acceptable).
   - Incorrect: `This module is LOADed.`
   - Correct: `This module is loaded.`

**IBM-Tech-143** | **warning** | Source: IBM
IBM Style page: 256
**UI spelling mistakes**: Match the capitalization of UI labels in documentation, but if the UI text contains a spelling mistake, use the correct spelling in the documentation and request a fix in the UI.
   - Incorrect: Reproducing a UI misspelling like "Enviroment" in documentation
   - Correct: Writing "Environment" and filing a bug for the UI label

**IBM-Tech-144** | **suggestion** | Source: IBM
IBM Style page: 258
**Semantic tagging for UI elements**: Use semantic tagging from your authoring tool (e.g., `<uicontrol>` in DITA, not `<b>`) to produce correct highlighting. Semantic tags ensure consistent formatting and improve translation.

**IBM-Tech-145** | **suggestion** | Source: IBM
IBM Style page: 270
**Switch toggle highlighting exception**: When switch states are indicated by image or color rather than text labels, do not use bold highlighting on the state value.
   - Incorrect: `Set Live Edit to **on**.` (bold when state is shown by color)
   - Correct: `Set Live Edit to on.`

**IBM-Tech-146** | **suggestion** | Source: IBM
IBM Style page: 259
**Chart UI element**: For charts, use the preposition "on," use the verb appropriate to the interactive element within the chart (e.g., "select" for a drop-down), and refer to the chart by its label followed by "chart."

**IBM-Tech-147** | **suggestion** | Source: IBM
IBM Style page: 274
**Web/IP terminology definitions**: A protocol is a set of rules for data communication. An IP address is a unique network device address. A URL is a unique address for a network resource. A web address is a specific type of URL for web pages. An email address consists of a user name, the at sign (@), and a domain name. Do not use "URL" and "web address" interchangeably.

**IBM-Tech-148** | **warning** | Source: IBM
IBM Style page: 275
**No colon between verb/preposition and inline link text**: When web address link text is part of a sentence, do not use a colon between the verb or preposition and the link text. Use a colon only when listing the address on a separate line after a complete sentence.
   - Incorrect: `More information is available at: Example Software and Example Systems.`
   - Correct: `More information is available on the Example Software and Example Systems websites.`

**IBM-Tech-149** | **suggestion** | Source: IBM
IBM Style page: 277
**IPv4 loopback and wildcards**: The loopback address 127.0.0.0/8 (typically 127.0.0.1) can be used in examples. Wildcard characters (*) can illustrate IPv4 address ranges (e.g., 127.*.*.12). If using wildcards, do not use addresses belonging to identifiable companies.

**IBM-Tech-150** | **suggestion** | Source: IBM
IBM Style page: 252
**Menu separator authoring tool**: Use the separator symbol provided by your authoring tool for menu navigation paths. If none is provided, default to the greater-than symbol (>) with a space on each side.

**IBM-Tech-151** | **suggestion** | Source: IBM
IBM Style page: 257
**Required/optional field symbol legends**: When symbols indicate whether fields are required or optional, include the symbol in the field label and provide a legend explaining the symbols.

**IBM-Tech-152** | **suggestion** | Source: IBM
IBM Style page: 61-62
**AI assistant identification**: An AI assistant must identify itself as AI (not human) in the introductory dialog when identification is not already clear from visual styling or page context. The greeting should include its capabilities.

**IBM-Tech-153** | **suggestion** | Source: IBM
IBM Style page: 62
**AI prompt formatting**: When providing an example prompt for copy-paste into an AI chat, use a code block. For multiple single-sentence prompt examples, use an unordered list. For AI prompt results/output, use a blockquote.

**IBM-Tech-154** | **suggestion** | Source: IBM
IBM Style page: 70
**LLM consumability of definition lists**: Some LLMs do not interpret definition lists correctly. If the target LLM cannot process them, reorganize into bulleted lists or subsections. Keep definition lists short if they must be used.

**IBM-Tech-155** | **suggestion** | Source: IBM
IBM Style page: 82
**Video transcripts and captions**: Videos require an external-use transcript (text of audio plus descriptions of visual actions). Videos must include closed captions synchronized with audio. Only minor discrepancies between audio and transcript are allowed.

**IBM-Tech-156** | **suggestion** | Source: IBM
IBM Style page: 83
**Video accessibility alternatives**: For videos containing information not fully described in the audio, provide a text file describing all video content (including onscreen text) or a descriptive audio track.

**IBM-Tech-157** | **suggestion** | Source: IBM
IBM Style page: 82
**Video abbreviations**: In video audio, say the full term at first occurrence followed by the abbreviation if it is not commonly known. In transcripts/captions, follow the standard spelled-out form with abbreviation in parentheses.

**IBM-Tech-158** | **suggestion** | Source: IBM
IBM Style page: 82
**Video citations**: In audio, do not provide web addresses unless short. Provide document numbers in transcripts only, not in audio or captions. Limit to two or three short citations at end of video.

**IBM-Tech-159** | **suggestion** | Source: IBM
IBM Style page: 82-83
**Video code examples**: Avoid overly long code examples in videos. Limit code to a single screen. Show only basic command syntax using text (not syntax diagrams) when space is limited.

**IBM-Tech-160** | **suggestion** | Source: IBM
IBM Style page: 83
**Video keyboard keys**: In audio, use spelled-out key names (say "function" not "fn"), except for Alt, Caps Lock, and Num Lock.

**IBM-Tech-161** | **suggestion** | Source: IBM
IBM Style page: 83
**Video special characters**: In audio, when referring to a special character that is uncommon or might be confused, show the special character in the captions.

**IBM-Tech-162** | **suggestion** | Source: IBM
IBM Style page: 83
**Video tables**: Keep tables simple enough to fit on one screen, legible without adjusting screen resolution, and simple enough for the narrator to describe and viewer to understand without pausing.

**IBM-Tech-163** | **suggestion** | Source: IBM
IBM Style page: 83
**Video web addresses**: In transcripts, provide both a descriptive label and the web address. In audio, provide only the descriptive label unless the address is short.

**IBM-Tech-164** | **suggestion** | Source: IBM
IBM Style page: 83
**Video procedures**: Limit supertask procedures to approximately one screen. Subtasks can use additional screens.

**IBM-Tech-165** | **suggestion** | Source: IBM
IBM Style page: 83
**Video file name pronunciation**: Pronounce the period in file names and extensions as "dot" (e.g., ".doc" as "dot doc").

**IBM-Tech-166** | **suggestion** | Source: IBM
IBM Style page: 83
**Video presenters and first person**: Presenters who are visible can introduce themselves using first person but should not use first person elsewhere. Content should focus on the material and viewer.

**IBM-Tech-167** | **suggestion** | Source: IBM Style p52
**UI icon references**: Reference UI icons by their tooltip name followed by the element type (e.g., "the Settings menu"). If no tooltip exists, use a generic description of the icon (e.g., "the menu icon").
- Incorrect: Click the hamburger menu; Click the three-dot icon
- Correct: Click the Navigation menu; Click the overflow menu icon

**IBM-Tech-168** | **suggestion** | Source: IBM Style p61-62
**AI assistant first-person pronouns**: First-person pronouns (I, me, my) are permitted in AI assistant utterances, provided the AI assistant is clearly identified as non-human. The assistant must not claim to be a person.
- Incorrect: An AI chatbot using "I" without any disclosure that it is AI
- Correct: "I'm Aria, an AI assistant. I can help you find the information you need."

**IBM-Tech-169** | **warning** | Source: IBM Style p61-62
**AI assistant self-identification**: AI assistant introductory dialog must identify the assistant as AI, not a human. Establish identity and purpose in the initial greeting.
- Incorrect: "I'm Sally. What can I help you with today?" (no AI identification)
- Correct: "I'm Sally, an AI assistant that can answer your questions about Example Company's insurance policies."

**IBM-Tech-170** | **warning** | Source: IBM Style p68
**Programming terms as generic terms**: Do not use programming commands, product entity names, or UI labels as generic verbs or nouns in running text. This misuse confuses readers and causes translation problems.
- Incorrect: DROP the object from the database; The module is LOADed into memory
- Correct: To delete an object, issue the DROP statement; The module is loaded into memory

---
