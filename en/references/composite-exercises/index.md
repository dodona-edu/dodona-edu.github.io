---
title: Composite exercises
description: "Composite exercises reference Dodona"
order: 8
---

# Composite exercises

::: warning Preview
Composite exercises are a preview: they are still in development and not yet available
for use in courses. What this page describes can still change.
:::

A composite exercise is a learning activity whose description contains questions that students answer on the description page and hand in together. This page describes how to write one in an exercise repository. A question is a **widget**: you place it in the description with a directive and define it in a separate YAML file, the **widget file**.

## Configuration

A composite exercise is configured in a `config.json` like any other [learning activity](/en/references/exercise-config/), with `type` set to `composite_exercise`.

- A composite exercise has no judge, so the fields under `evaluation` and `programming_language` have no effect.
- `access`, `description.names` and `labels` work as for other learning activities.
- A composite exercise cannot be added to an assessment series.

## Description

The description must be written in Markdown (`description.<lang>.md`): an HTML description cannot hold widgets. As soon as the `description` directory holds a `description.<lang>.html` file, Dodona uses the HTML descriptions and ignores the Markdown ones, so the composite exercise is not valid and the [validation mail](#validation) lists each HTML file. Place a widget with a directive on its own line, at the start of the line and after a blank line:

```markdown
::widget{src="questions/q1.yaml"}
```

- `src` is the path of the widget file, relative to the `description` directory. It must stay inside that directory.
- A widget file that holds several widgets is addressed with the id of the widget: `src="questions.yaml#q1"`.
- Directives inside fenced code blocks and footnotes are ignored.
- Inside an HTML block, such as `<div>` or `<details>`, a directive only works when the block has the attribute `markdown="1"`, for example `<details markdown="1">`. Without it, the line is shown as text.
- Write the directive exactly like this. A line that starts with `::widget` but differs (for example spaces before it, curly quotes, spaces around `=` or single quotes) is shown as text, and [Dodona reports it](#validation) when you push.

A widget id is unique within a description, and the descriptions in all languages must refer to the same set of widget ids.

## Widget files

A widget file is a YAML file with the fields below. Unknown fields are refused. YAML comments are fine.

- **`version`** (`1`, required): the version of the format. A file with another version makes the composite exercise invalid.
- **`type`** (required): the type of the widget, `open-question` or `multiple-choice`.
- **`id`** (required): the id of the widget. It starts with a letter, followed by letters, digits, `_` or `-`.
- **`points`** (number, optional): the points the question is worth, at least `0`, in steps of `0.01`. The default is `1`. Only a question that is graded automatically (multiple choice) uses it. The graded questions of one description are worth at most `999.99` points together.
- **`grading`** (object, required for multiple choice): the data used to grade the question, for example the correct options. It is not sent with the page. After a hand-in, the student receives only the verdict of each question and the feedback of the options they selected.
- the fields of the type, see [Open question](#open-question) and [Multiple choice](#multiple-choice).

A widget file is either one widget (a mapping) or a list of widgets. In a list, every entry is a full widget with its own `version`, `type` and `id`. A directive must pick an entry with `#id`: without it, the directive resolves to nothing.

### Texts per language

A text field (such as `prompt`) is either a plain string, used in all languages, or a map with the keys `en` and/or `nl`. The text shown follows the language of the description. A map must have an entry for every language of the description, otherwise it is a validation error.

### Ids must stay stable

Do not rename a widget id or an option id after students have handed in. The answers stay stored as they were handed in, but at the next retest a question whose id changed, or an answer that selected a renamed option, counts as unanswered, so the hand-in becomes `Incomplete` (see [Changing questions after hand-ins](#changing-questions-after-hand-ins)).

### Where to put widget files

Put widget files in the `description` directory, for example in `description/questions/`.

- Not in `description/media/`: that directory is served publicly, so Dodona refuses widget files there.
- Not in a directory named `preparation` and not in a path excluded by `.dodonaignore`: those files are not copied to what Dodona serves, so the question would not load, even though validation can read them.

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

## Grading a hand-in

Every hand-in contains the answers to all questions of the page. Its status is the first rule that matches:

1. A question has no answer: `Incomplete`.
2. An automatically graded answer is wrong: `Wrong`.
3. At least one answer is graded and none is wrong: `Correct`.
4. Otherwise (all questions are answered, but none is graded, for example a page with only open questions): `Submitted`.

The score is the sum of the points of the questions that were answered correctly. The maximum score counts only automatically graded questions. When no question is graded automatically, the score and maximum score are empty.

### Changing questions after hand-ins

::: warning A retest grades every answer again
When a hand-in is retested, every stored answer is graded again against the current widget files. The answers themselves are never rewritten.

- A question that was added since the hand-in counts as unanswered, so the hand-in becomes `Incomplete`. The same goes for an answer that no longer fits its question, for example one that selects an option you removed.
- A question that was removed drops out of the result.

A wrong edit followed by a retest therefore changes grades. Reverting the commit and retesting again restores them.
:::

## Validation

After each push, Dodona checks the widgets of every learning activity in the repository. Problems are reported in the validation mail ("Exercise processing failed") to the user who pushed, or otherwise to the first admin of the repository. The check reports, per description language:

- a composite exercise with an HTML description;
- a widget file that does not exist, is in `description/media`, or is not valid YAML;
- a file that does not hold a widget, a list file without `#id` in the directive, an `#id` that is not found, or a list file with the same id twice;
- an unknown `type` or `version`;
- a widget that does not follow the schema of its type, for example an unknown field or a `single` question with more than one correct id;
- a text map, also in an option's `text` or in `grading.feedback`, that lacks a language of the description;
- in a multiple-choice question: an id in `grading.correct` or a key of `grading.feedback` that names no option, or two options with the same id;
- graded questions on one description that are worth more than `999.99` points together;
- a widget id that is used more than once in a description, or descriptions whose widget ids differ between languages;
- a line that looks like a directive but is not one.

A composite exercise with a problem is saved as not valid. The mail says: "Students cannot use this composite exercise until these problems are fixed."

A widget directive in another activity, such as an exercise or a reading activity, is reported too, but does not make that activity invalid: directives only work in composite exercises, so the line shows as text. The mail says, for example:

> the line "`::widget{src="questions/q1.yaml"}`" is a widget directive, which only works in a composite exercise, so it shows as text.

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
