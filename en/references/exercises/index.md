---
title: Exercises
description: "Exercises reference Dodona"
order: 8
---

# Exercises

::: warning Preview
Exercises are a preview: they are still in development and not yet available
for use in courses. What this page describes can still change.
This page uses `"type": "composite_exercise"`, the value that works today. Once the activity types are renamed, it becomes `"type": "exercise"`; until then `"type": "exercise"` gives a programming exercise.
:::

An exercise is a learning activity whose description holds questions that students answer and hand in together. Each question is a [widget](/en/references/exercise-description/widgets): that page describes the directive, widget files, texts per language and where to put widget files. This page covers what is specific to exercises.

## Configuration

An exercise is configured in a `config.json` like any other [learning activity](/en/references/exercise-config/), with `type` set to `composite_exercise`.

- An exercise has no judge, so the fields under `evaluation` and `programming_language` have no effect.
- `access`, `description.names` and `labels` work as for other learning activities.

## Description

The description must be written in Markdown (`description.<lang>.md`): an HTML description cannot hold widgets. As soon as the `description` directory holds a `description.<lang>.html` file, Dodona uses the HTML descriptions and ignores the Markdown ones, so the exercise is not valid and the [validation mail](#validation) lists each HTML file. Place a question with [the directive](/en/references/exercise-description/widgets#the-directive).

## Fields of a question

The fields every widget file has are described under [widget files](/en/references/exercise-description/widgets#widget-files). A question adds the fields below.

- **`points`** (number, optional): the points the question is worth, at least `0`, in steps of `0.01`. The default is `1`. Only a question that is graded automatically (multiple choice, ordering, fill-in text, fill-in table, Parsons problem and logic circuit) uses it. The graded questions of one description are worth at most `999.99` points together.
- **`grading`** (object, required for automatically graded questions): the data used to grade the question, for example the correct options. It is not sent with the page, except for the code of the blocks of a [Parsons problem](#parsons-problem). After a hand-in, the student receives only the verdict and the points of each question, with two additions. For multiple choice, they also receive the feedback of the options they selected. For a logic circuit that works but has more gates than `max_gates`, they also receive a message that it can be built with fewer gates.
- the fields of the type, see [Open question](#open-question), [Multiple choice](#multiple-choice), [Ordering](#ordering), [Fill-in text](#fill-in-text), [Fill-in table](#fill-in-table), [Parsons problem](#parsons-problem) and [Logic circuit](#logic-circuit).

Texts can be given per language, as described under [texts per language](/en/references/exercise-description/widgets#texts-per-language). In an exercise a missing language makes the exercise not valid; on other activities it is only reported.

### Ids must stay stable

Do not rename a widget id, an option id, an item id or a blank id after students have handed in. The answers stay stored as they were handed in. At the next retest, a question whose id changed counts as unanswered. So does an answer that selected a renamed option or holds a renamed item or blank. The hand-in then becomes `Incomplete` (see [Changing questions after hand-ins](#changing-questions-after-hand-ins)).

The blocks of a [Parsons problem](#parsons-problem) have no ids, but if you edit the code of a block or remove a block, earlier answers that used that block count as unanswered at the next retest. If you reorder or re-indent the solution, or add a block, they stay answered and are graded again.

In a [logic circuit](#logic-circuit), if you rename or remove an input, or remove a gate from `gates`, earlier answers that use it count as unanswered at the next retest. If you rename or remove an output, every earlier answer counts as unanswered, because every answer contains all outputs. A student with such an answer starts again from an empty circuit. If you add a name to `inputs` or a gate to `gates`, earlier answers stay answered.

::: warning The answer key of a public repository is public
The `grading` section is hidden from students in Dodona, but it is part of your repository. If the repository is public, everyone can read the correct answers on GitHub.
:::

## Open question

`type: open-question`. A student writes a free-text answer. An open question is never graded automatically.

- **`prompt`** (text, required): the question.

## Multiple choice

`type: multiple-choice`. A student selects one or more options.

- **`prompt`** (text, required): the question.
- **`selection`** (required): `single` to select exactly one option, `multiple` to select any number.
- **`options`** (list, required): the options. Each option has an `id` (following the same pattern as widget ids) and a `text`, which can be a text per language.
- **`shuffle`** (boolean, optional): by default (`true`) the options are shuffled, in the same order for every student and language. Set it to `false` to keep the order of the file, for example for an option such as "all of the above".
- **`grading.correct`** (list, required): the ids of the correct options. For `selection: single` this is exactly one id.
- **`grading.feedback`** (map, optional): a text per option id, which can be a text per language. A hand-in gets the feedback of every option the student selected, and none for the options they did not select, so Dodona never points out a correct option the student missed.

Grading is all or nothing: the selected options must equal the correct options to earn the `points` of the question, otherwise the score is 0.

## Ordering

`type: ordering`. A student puts a list of items in the correct order.

- **`prompt`** (text, required): the question.
- **`items`** (list, required, at least 2): the items to order. Each item has an `id` (following the same pattern as widget ids) and a `text`, which can be a text per language. Markdown and HTML in it are shown as typed; math is formatted.
- **`grading.order`** (list, required): the item ids in the correct order, each item exactly once.

Grading is all or nothing: the order of the student must equal `grading.order` to earn the `points` of the question, otherwise the score is 0. The student never sees the correct order.

There is no `shuffle` field. Dodona computes the shown order from the activity, the widget id and the item ids, not from `grading.order`. It is the same for every student and language. Sometimes it is the correct order: for about 1 in 6 questions with 3 items, and about 1 in 24 with 4 items. So check the question in the preview. To get another order, rename an item id, but only before students have handed in (see [ids must stay stable](#ids-must-stay-stable)).

::: warning Item ids are visible to students
The item ids are part of the page source. Do not choose ids that give the order away, such as `step1` to `step4`, or ids that sort alphabetically into the correct order. Dodona does not check this.
:::

Students see a numbered list of the items, with buttons to move each item up or down. With the keyboard, they go to an item with `Tab`, pick it up with `Enter` or `Space`, move it with the up and down arrows and put it down with `Enter`, `Space` or `Escape`. Screen readers announce each move. The question counts as unanswered until the student moves an item at least once, even when the shown order is already correct. In that case the student has to move an item away and back.

```yaml
version: 1
type: ordering
id: planets
prompt:
  en: Order these planets from closest to the sun to farthest from it.
  nl: Zet deze planeten in volgorde, van dicht bij de zon tot ver ervan.
items:
  - id: mars
    text: { en: Mars, nl: Mars }
  - id: venus
    text: { en: Venus, nl: Venus }
  - id: jupiter
    text: { en: Jupiter, nl: Jupiter }
  - id: earth
    text: { en: Earth, nl: Aarde }
grading:
  order: [venus, earth, mars, jupiter]
```

## Fill-in text

`type: fill-in-text`. A student completes the blanks in a text, also known as a cloze.

- **`prompt`** (text, optional): an instruction above the text. Without a prompt, the text itself names the question.
- **`text`** (text, required): the text with blanks, which can be a text per language. Each blank is written as <code v-pre>{{id}}</code>, where the id follows the same pattern as widget ids. It is plain text: Markdown and HTML are not rendered, and line breaks are kept (a YAML block scalar `|` is handy for several lines). Math is formatted, with the same delimiters as in the [description](/en/references/exercise-description/#math-snippets). A blank may occur only once in a text, and the text of every language must hold the same blanks.
- **`bank`** (optional): a word bank, either a list of words (at least one, never a single value) or a map from `en` and `nl` to such lists. With a bank, every blank is a dropdown with the words of the bank, sorted alphabetically, plus an empty choice. Without a bank, every blank is a text field. The bank must hold an accepted answer of every blank, in every language.
- **`grading.blanks`** (map, required): the accepted answers per blank id, in one of these forms:
  - one value: `pi: "3,14"`;
  - a list: `capital: [Brussels, Bruxelles]`;
  - a map per language, each a value or a list: `river: { en: Scheldt, nl: Schelde }`;
  - an object with `accept` (any of the forms above) and `case_sensitive` (`true` or `false`) for that blank.
- **`grading.case_sensitive`** (boolean, optional): whether case matters in all blanks. The default is `false`. The `case_sensitive` of a single blank takes precedence.

Grading gives partial points: the question earns `points × right blanks / blanks`, rounded to `0.01`. It is `Correct` only when every blank is right. Otherwise it is `Wrong`, but keeps that score. Once at least one blank is filled, an empty blank counts as wrong. With every blank empty, the question is unanswered, so the submission becomes `Incomplete`. With 3 blanks of which 2 are right, `points: 3` gives 2 of 3 points, and the default of 1 point gives 0.67. Set `points` to the number of blanks to make each right blank worth one point. The student never sees which blanks are right.

Leading and trailing spaces are ignored, and several spaces in a row count as one. Dodona compares characters after Unicode normalisation, so superscripts and subscripts count as plain characters: `m²` matches `m2`, `H₂O` matches `H2O` and `2³` matches `23`. So do not use an exponent as an accepted answer if the plain digits must be wrong.

::: warning Quote answers that look like numbers
Put quotes around accepted answers and bank words that look like numbers. YAML reads `3,14` as 314, `012` as 10, `12:30` as 45000, `3.10` as 3.1 and `[3,14]` as two answers (3 and 14), and Dodona does not warn you. A number is compared as its text, so `1989` without quotes works. When in doubt, use quotes. Words such as `yes`, `no`, `true` and `false`, and dates, need them too: without quotes the exercise is not valid.
:::

::: warning Blank ids are visible to students
The blank ids are part of the page source, so a blank id must not be or contain the answer. <code v-pre>{{brussels}}</code> gives it away; use <code v-pre>{{capital}}</code>.
:::

Screen readers name each blank, for example "Blank 1 of 3". The question counts as answered once one blank is filled, but the count of answered questions in the hand-in panel only includes it when every blank is filled.

```yaml
version: 1
type: fill-in-text
id: geography
points: 3
prompt:
  en: Complete the sentences.
  nl: Vul de zinnen aan.
text:
  en: |
    The capital of Belgium is {{capital}}.
    Antwerp lies on the river {{river}}.
    Rounded to two decimals, pi is {{pi}}.
  nl: |
    De hoofdstad van België is {{capital}}.
    Antwerpen ligt aan de {{river}}.
    Afgerond op twee decimalen is pi {{pi}}.
grading:
  blanks:
    capital:
      accept: { en: Brussels, nl: Brussel }
      case_sensitive: true
    river: { en: Scheldt, nl: Schelde }
    pi: ["3,14", "3.14"]
```

## Fill-in table

`type: fill-in-table`. A student completes the blank cells of a table, for example a trace table or a truth table.

- **`prompt`** (text, optional): the instruction above the table. Without a prompt, the header row names the question.
- **`columns`** (list, required, at least 1): the column headers, each a number or a text, which can be a text per language.
- **`rows`** (list, required, at least 1): each row is a list with one cell per column. A cell is a given text or number, or a blank written as `{ blank: id }`. A given text can be a text per language, and an empty given cell is written as `''`. A blank id follows the same pattern as widget ids and occurs in only one cell.
- **`grading.blanks`** (map, required) and **`grading.case_sensitive`** (boolean, optional): exactly as for the [fill-in text](#fill-in-text).

Texts in the table are plain text: Markdown and HTML are shown as typed, math is formatted. There is no word bank: every blank is a text field.

Answers are matched and partial points are given as for the [fill-in text](#fill-in-text). Set `points` to the number of blanks to make each right blank worth one point.

::: warning Quote True, False and values that look like numbers
The quoting rules for accepted answers of the [fill-in text](#fill-in-text) also apply here, and to given cells and column headers as well:

- `True`, `False`, `yes`, `no`, `~` and dates without quotes make the exercise not valid. So does an empty cell between commas (write `''`), and a text that starts with `!`, such as `!A`.
- `012` is shown as 10, `12:30` as 45000 and `3.10` as 3.1, without a warning.
- `3,14` in a row between brackets is two cells, 3 and 14.
- A text with square brackets or braces, such as `a[i]` or `$$x^{2}$$`, needs quotes as well. Use single quotes around a formula with a backslash, such as `'$$\neg A$$'`: between double quotes, YAML changes the backslash, often without a warning.
:::

Blank ids are part of the page source, as in the [fill-in text](#fill-in-text): an id such as `i-is-2` gives the answer away.

Students see a table with a text field in each blank cell. On a narrow screen, a wide table scrolls sideways. Screen readers name each field by its column header and row number, for example "total, row 2", so give every column a header. The question counts as answered in the same way as a [fill-in text](#fill-in-text).

```yaml
version: 1
type: fill-in-table
id: running-total
points: 5
prompt:
  en: The total starts at 0. In each step, i is added to the total and then goes up by 1. Complete the table.
  nl: Het totaal begint op 0. In elke stap wordt i bij het totaal opgeteld en daarna met 1 verhoogd. Vul de tabel aan.
columns:
  - { en: step, nl: stap }
  - i
  - { en: total, nl: totaal }
rows:
  - [1, 1, { blank: total-first }]
  - [2, { blank: i-second }, { blank: total-second }]
  - [3, { blank: i-third }, { blank: total-third }]
grading:
  blanks:
    total-first: 1
    i-second: 2
    total-second: 3
    i-third: 3
    total-third: 6
```

In a truth table, quote the given cells and the accepted answers:

```yaml
version: 1
type: fill-in-table
id: truth-table
points: 4
columns: [A, B, A and B]
rows:
  - ["True", "True", { blank: both }]
  - ["True", "False", { blank: only-a }]
  - ["False", "True", { blank: only-b }]
  - ["False", "False", { blank: neither }]
grading:
  blanks:
    both: "True"
    only-a: "False"
    only-b: "False"
    neither: "False"
```

## Parsons problem

`type: parsons`. A student builds a program from blocks of code by putting them in the right order and indenting them. This is also known as a Parsons puzzle.

- **`prompt`** (text, required): the question.
- **`language`** (required): the programming language of the code, for example `python`, used to colour the code. It is a plain string, the same for all page languages. If Dodona does not know the language, the code is shown without colours, and the validation does not report it.
- **`grading.solution`** (required): the complete program, in the right order and with its indentation, as a YAML block scalar (`|`).
- **`grading.distractors`** (optional): extra blocks that do not belong in the program, written the same way. Their indentation is ignored, but do not indent the first line deeper than a later one: then the file is not valid YAML.

There is no `shuffle` field, and you do not give the blocks ids.

Dodona splits each of the two `grading` fields into blocks separately:

- Without a line `---`, every non-empty line is a block, a comment line too.
- With one or more `---` lines, these lines separate the blocks, so a block can hold several lines. Such a block moves as a whole and keeps its inner indentation. You then need a `---` between every two blocks of that field.

Indentation is four spaces per level, also for a language that usually uses two; a tab counts as four spaces. There are at most 20 levels.

::: warning Indent the separator lines
Indent a `---` line like the code around it. At the start of the line, `---` ends the YAML document, and Dodona ignores the rest of the file, often without a warning.
:::

Grading is all or nothing: the program of the student earns the `points` of the question only with the same blocks in the same order with the same indentation as `grading.solution`, otherwise the score is 0. The student never sees which line is wrong.

- Only one order is right. If two lines can swap places without changing the program, put them together in one block: a student who swaps them gets no points.
- Two blocks with the same code are interchangeable.
- Grading compares whole blocks: two one-line distractors that together equal a block of two lines do not count as that block. So do not use the lines of a block of several lines as separate distractors.

Unlike with the other types, the code of all blocks, distractors included, is sent with the page. The order, the indentation and which blocks are distractors are not.

Students see two lists, `Blocks` and `Your program`. Dodona shows the blocks without indentation, in an order it computes as for an [ordering question](#ordering), the same for every student and language. A button adds a block to the end of the program. There, each block has buttons to move it up or down, indent it less or more, and remove it. With the keyboard:

- `Tab` goes to a block.
- `Enter` or `Space` on a block in `Blocks` adds it to the program and picks it up. On a block that is already in the program, it only picks the block up.
- The up and down arrows then move the block, and left and right change its indentation. `Delete` or `Backspace` returns it to the blocks, and `Enter`, `Space` or `Escape` puts it down.

Screen readers announce each change. The question counts as unanswered while the program is empty.

```yaml
version: 1
type: parsons
id: countdown
prompt:
  en: Build a program that prints 3, 2, 1 and then Liftoff!
  nl: Bouw een programma dat 3, 2, 1 en daarna Liftoff! uitschrijft.
language: python
grading:
  solution: |
    n = 3
    while n > 0:
        print(n)
        n = n - 1
    print("Liftoff!")
  distractors: |
    n = n + 1
    while n < 0:
```

A block of several lines, here the body of a function:

```yaml
version: 1
type: parsons
id: average
prompt:
  en: Build a program that prints the average of 3, 4 and 5.
  nl: Bouw een programma dat het gemiddelde van 3, 4 en 5 uitschrijft.
language: python
grading:
  solution: |
    def average(numbers):
    ---
        total = sum(numbers)
        return total / len(numbers)
    ---
    print(average([3, 4, 5]))
```

## Logic circuit

`type: logic-circuit`. A student builds a circuit from logic gates. Dodona simulates the circuit to grade the answer.

- **`prompt`** (text, required): the question.
- **`inputs`** and **`outputs`** (lists, required, 1 to 6 names each): the names of the inputs and outputs of the circuit. They follow the same pattern as widget ids, and upper and lower case differ (`A` is not `a`). A name occurs only once over both lists and cannot be the name of an operator (`and`, `Or`, ...).
- **`gates`** (list, required, at least 1): the gates on offer, each listed once and in lower case: `and`, `or`, `not`, `nand`, `nor`, `xor`, `xnor`. The buttons follow the order of this list. NOT has one input, every other gate has exactly two. The constants 0 and 1 are not available.
- **`gate_names`** (boolean, optional, default `true`): with `false`, the buttons show only the shape of a gate, and the gates in the circuit are called "Gate 1", "Gate 2" and so on instead of "AND 1". In that case, offer more kinds of gates than needed, otherwise the buttons give away which gates to use. The shapes are always visible, so the question cannot test whether students can draw them.
- **`grading.outputs`** (map, required): a formula for every output, for example `Q: A and not (B or C)`.
- **`grading.max_gates`** (whole number from 1 to 50, optional): the largest number of gates a correct circuit may have.

In a formula, the names of these seven gates are the operators, in upper or lower case. Dodona has its own rules for their order:

- NOT always goes first, and AND goes before OR: `not A and B or C` means `((not A) and B) or C`.
- Every other mix of operators needs parentheses: `A xor B and C` is reported.
- AND, OR and XOR can be repeated: `A xor B xor C`.
- A repeated NAND, NOR or XNOR needs parentheses: `(A nand B) nand C`. Without them, `A nand B nand C` could also be read as one NAND gate with three inputs, which gives a different result.

Other notations can differ: VHDL, for example, also requires parentheses in `A and B or C`.

::: warning Write operators as words
Symbols such as `!`, `&` and `+` are reported, with one exception: YAML drops a `!` followed by a space at the start of a formula. Dodona then reads `Q: ! A and B` as `A and B`, without a warning.
:::

Grading is all or nothing. Dodona compares the truth table of the circuit with that of the formulas. If they are equal, the circuit earns the `points` of the question, however it is built. An output that is not fully connected is wrong.

Use `max_gates` when the size of the circuit counts. Students do not see this limit, so say in the prompt that size counts. Gates that no output depends on, directly or through other gates, are not counted. A circuit that works but has too many gates is `Wrong` with 0 points, and the student sees the message "Your circuit works, but it can be built with fewer gates." Without `max_gates`, the size does not matter, but a circuit holds at most 50 gates.

Students never see which output or gate is wrong.

::: warning Solve the question yourself
Dodona does not check whether a correct circuit is possible with the gates on offer and `max_gates`. So solve the question once yourself in the preview.
:::

Students see a button for each gate on offer, a drawing of the circuit and, under it, the list `Connections`. This list has a dropdown for every input of a gate and every output of the circuit, to choose where it gets its value. With the mouse, students can also connect two points in the drawing by clicking them. With the keyboard, they can do everything through the buttons and the dropdowns.

Dodona places the gates, so students do not drag them. A circuit cannot contain a loop: choices in a dropdown that would make one are disabled. The gates have the curved (American, ANSI) symbols, not the rectangular ones. Screen readers announce each added or removed gate. With `gate_names: false`, they read out the shape of each gate in words, on the buttons and in the list.

The question counts as answered once the circuit has a gate or a connected output, but the count of answered questions in the hand-in panel only includes it when every output gets a value.

```yaml
version: 1
type: logic-circuit
id: alarm
points: 2
prompt:
  en: Draw a circuit for Q = A AND NOT (B OR C). Use as few gates as possible.
  nl: Teken een schakeling voor Q = A AND NOT (B OR C). Gebruik zo weinig mogelijk poorten.
inputs: [A, B, C]
outputs: [Q]
gates: [and, or, not]
grading:
  outputs:
    Q: A and not (B or C)
  max_gates: 3
```

Two outputs, with all gates on offer as shapes only:

```yaml
version: 1
type: logic-circuit
id: half-adder
points: 2
prompt:
  en: Build a half adder. It adds A and B, with the sum on S and the carry on C.
  nl: Bouw een halve opteller. Die telt A en B op, met de som op S en de overdracht op C.
inputs: [A, B]
outputs: [S, C]
gates: [and, or, not, nand, nor, xor, xnor]
gate_names: false
grading:
  outputs:
    S: A xor B
    C: A and B
```

## Checking answers

Every automatically graded question has a `Check` button; open questions have none. Visitors and others who cannot submit do not see it.

`Check` hands in all answers, just like `Submit` in the hand-in panel. The only difference is which verdicts the student sees:

- `Check` shows the verdict (`Correct` or `Wrong`), points and any feedback of the checked question, or `Not answered` if it has no answer. Questions checked earlier keep their verdict as long as their answer is unchanged. All other questions show none.
- `Submit` shows the verdict of every automatically graded question.

A verdict shows under the question and in the list of answers in the hand-in panel. `On this page` shows a check mark for `Correct` and a cross for `Wrong`. Changing an answer removes its verdict until the next `Check` of that question or the next `Submit`.

After a reload or a later visit, unchanged answers get the verdicts of the last submission back. A verdict does not return if you changed the question's widget file since that submission, or if the page is in another language than the submission.

In the submission history and on a submission's page, students see all answers, but a verdict only for the questions that showed one right after that submission. After a retest, that is the new verdict. A course administrator who opens a student's submission sees every verdict.

There must be at least 5 seconds between two submissions of a student, also when one comes from `Check`. If a student clicks `Check` sooner, nothing is handed in, and they are asked to wait a moment.

## Grading a hand-in

Every hand-in contains the answers to all questions of the page. Its status is the first rule that matches:

1. A question has no answer: `Incomplete`.
2. An automatically graded answer is wrong: `Wrong`.
3. At least one answer is graded and none is wrong: `Correct`.
4. Otherwise (all questions are answered, but none is graded, for example a page with only open questions): `Submitted`.

A submission made with `Check` also gets this status for the whole page. So it can be `Incomplete` or `Wrong` even though the checked question is right.

The score is the sum of the scores awarded by each automatically graded question. The maximum score counts only automatically graded questions. When no question is graded automatically, the score and maximum score are empty.

### Changing questions after hand-ins

::: warning A retest grades every answer again
When a hand-in is retested, every stored answer is graded again against the current widget files. The answers themselves are never rewritten.

- A question that was added since the hand-in counts as unanswered, so the hand-in becomes `Incomplete`. The same goes for an answer that no longer fits its question, for example one that selects an option you removed, an order from before you added an item, or a Parsons program with a block that you edited or removed. A blank you add to a fill-in text or a fill-in table counts as empty, so an answer that was `Correct` becomes `Wrong` with partial points. An output you add to a logic circuit counts as not connected, so an answer that was `Correct` becomes `Wrong` with 0 points.
- A question that was removed drops out of the result.

A wrong edit followed by a retest therefore changes grades. Reverting the commit and retesting again restores them.
:::

## Validation

Dodona checks the widgets of an exercise like those of any activity (see [Validation](/en/references/exercise-description/widgets#validation)). In an exercise every problem makes the exercise not valid, and the mail says: "Students cannot use this composite exercise until these problems are fixed."

An exercise also gets these checks, per description language:

- an HTML description;
- a language map in an option's `text` or in `grading.feedback` that lacks a language of the description;
- an id in `grading.correct` or a key of `grading.feedback` that names no option, or two options with the same id;
- in an ordering question: `grading.order` names an item that does not exist, does not list every item or lists an item more than once; two items have the same id; an item `text` lacks a language of the description;
- in a fill-in text: the text has no blanks, or a blank occurs more than once in it; the texts of the languages do not hold the same blanks; a blank has no accepted answers in `grading.blanks`, or `grading.blanks` has answers for a blank that does not exist; the word bank of a language holds none of the accepted answers of a blank; a text, word bank or answer map lacks a language of the description;
- in a fill-in table: the table has no blank cells; the same blank is in more than one cell; a row has a different number of cells than there are columns; a blank has no accepted answers in `grading.blanks`, or `grading.blanks` has answers for a blank that does not exist; a column header, cell or answer map lacks a language of the description;
- in a Parsons problem: `grading.solution` has fewer than two blocks; the indentation of a block is not a multiple of four spaces; a block is indented more than 20 levels;
- in a logic circuit: a name occurs more than once in `inputs` and `outputs`, or is the name of an operator; an output has no formula in `grading.outputs`, or `grading.outputs` has a formula for an output that does not exist; a formula cannot be read, stops too early or needs parentheses; the `prompt` lacks a language of the description;
- graded questions on one description that are worth more than `999.99` points together.

## Example

```
+-- belgium-quiz
|   +-- config.json
|   +-- description
|       +-- description.en.md
|       +-- description.nl.md
|       +-- questions
|           +-- why.yaml        # an open question
|           +-- choices.yaml    # a list with two multiple choice questions
```

`config.json`:

```json
{
  "type": "composite_exercise",
  "access": "private",
  "description": {
    "names": {
      "en": "Belgium quiz",
      "nl": "Quiz over België"
    }
  },
  "labels": ["quiz"]
}
```

`description/description.en.md` (the Dutch description has the same three directives):

```markdown
Answer the questions below.

::widget{src="questions/why.yaml"}

::widget{src="questions/choices.yaml#capital"}

::widget{src="questions/choices.yaml#languages"}
```

`description/questions/why.yaml`:

```yaml
version: 1
type: open-question
id: why
prompt:
  en: Why does a country have a capital?
  nl: Waarom heeft een land een hoofdstad?
```

`description/questions/choices.yaml`:

```yaml
- version: 1
  type: multiple-choice
  id: capital
  selection: single
  prompt:
    en: What is the capital of Belgium?
    nl: Wat is de hoofdstad van België?
  options:
    - id: brussels
      text:
        en: Brussels
        nl: Brussel
    - id: antwerp
      text:
        en: Antwerp
        nl: Antwerpen
    - id: ghent
      text:
        en: Ghent
        nl: Gent
  grading:
    correct: [brussels]
    feedback:
      antwerp:
        en: Antwerp is a large port city, but not the capital.
        nl: Antwerpen is een grote havenstad, maar niet de hoofdstad.

- version: 1
  type: multiple-choice
  id: languages
  selection: multiple
  points: 2
  shuffle: false
  prompt:
    en: Which of these are official languages of Belgium?
    nl: Welke van deze talen zijn officiële talen van België?
  options:
    - id: dutch
      text: { en: Dutch, nl: Nederlands }
    - id: french
      text: { en: French, nl: Frans }
    - id: german
      text: { en: German, nl: Duits }
    - id: english
      text: { en: English, nl: Engels }
  grading:
    correct: [dutch, french, german]
```
