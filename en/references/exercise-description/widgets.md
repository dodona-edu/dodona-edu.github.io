---
title: Widgets
description: "Widgets in exercise descriptions reference Dodona"
order: 1
---

# Widgets

::: warning Preview
Widgets are a preview: they are still in development and not yet available
for use in courses. What this page describes can still change.
:::

A widget is an element you place in the Markdown description of an exercise or a reading activity with a directive. You define it in a separate YAML file, the **widget file**. Today there is one widget that works in every description: the [flashcard](#flashcard). Questions, such as an open question or a multiple-choice question, only work in the activity type described on the [Exercises](/en/references/exercises/) page.

## The directive

Widgets only work in a Markdown description (`description.<lang>.md`). In an HTML description the line is shown as text. Place a widget with a directive on its own line, at the start of the line and after a blank line:

```markdown
::widget{src="widgets/capital.yaml"}
```

- `src` is the path of the widget file, relative to the `description` directory. It must stay inside that directory.
- A widget file that holds several widgets is addressed with the id of the widget: `src="widgets/cards.yaml#capital"`.
- Directives inside fenced code blocks and footnotes are ignored.
- Inside an HTML block, such as `<div>` or `<details>`, a directive only works when the block has the attribute `markdown="1"`, for example `<details markdown="1">`. Without it, the line is shown as text.
- Write the directive exactly like this. A line that starts with `::widget` but differs (for example spaces before it, curly quotes, spaces around `=` or single quotes) is shown as text, and [Dodona reports it](#validation) when you push.

A widget id is unique within a description. The descriptions in all languages must refer to the same widget ids.

## Widget files

A widget file is a YAML file with the fields below. Unknown fields are refused. YAML comments are fine.

- **`version`** (`1`, required): the version of the format.
- **`type`** (required): the type of the widget, here `flashcard`.
- **`id`** (required): the id of the widget. It starts with a letter, followed by letters, digits, `_` or `-`.
- the fields of the type, see [Flashcard](#flashcard).

A widget file is either one widget (a mapping) or a list of widgets. In a list, every entry is a full widget with its own `version`, `type` and `id`. A directive must pick an entry with `#id`: without it, the directive resolves to nothing.

### Texts per language

A text field (such as `front`) is either a plain string, used in all languages, or a map with the keys `en` and/or `nl`. The text shown follows the language of the description. A map must have an entry for every language of the description, otherwise [Dodona reports it](#validation) and the flashcard shows the text of another language.

### Where to put widget files

Put widget files in the `description` directory, for example in `description/widgets/`.

- Not in `description/media/`: that directory is served publicly, so Dodona refuses widget files there.
- Not in a directory named `preparation` and not in a path excluded by `.dodonaignore`: those files are not copied to what Dodona serves, so the widget would not load, even though validation can read them.

A widget file is part of your repository, so in a public repository anyone can read it. A flashcard holds nothing secret.

## Flashcard

`type: flashcard`. A card with a front and a back, also known as a flip card. The student turns the card with the `Show the back` button.

- **`front`** (text, required): the text on the front.
- **`back`** (text, required): the text on the back.

![A flashcard showing the question on its front and a Show the back button](./flashcard-front-en.png =544x)

![The same flashcard turned around, showing the answer on its back and a Show the front button](./flashcard-back-en.png =544x)

Both texts can be a [text per language](#texts-per-language). They are plain text: Markdown and HTML are shown as typed. Math is formatted on both sides with the same delimiters as the rest of the description: `$$...$$` inline, `\(...\)` inline and `\[...\]` on its own line. A single `$` is not a delimiter. See [Math snippets](/en/references/exercise-description/#math-snippets).

```yaml
version: 1
type: flashcard
id: derivative
front: "What is the derivative of $$x^2$$?"
back: "$$2x$$"
```

## Validation

After each push, Dodona checks the widgets of every learning activity in the repository. Problems are reported in the validation mail ("Exercise processing failed") to the user who pushed, or otherwise to the first admin of the repository. The check reports, per description language:

- a widget file that does not exist, is in `description/media`, or is not valid YAML;
- a file that does not hold a widget, a list file without `#id` in the directive, an `#id` that is not found, or a list file with the same id twice;
- an unknown `type` or `version`;
- a widget that does not follow the schema of its type, for example an unknown field or a missing `back`;
- a text map that lacks a language of the description;
- a widget id that is used more than once in a description, or descriptions whose widget ids differ between languages;
- a line that looks like a directive but is not one.

In an exercise or a reading activity, the activity stays available to students:

- A flashcard whose file cannot be loaded or does not follow its schema shows its line as text. So does every flashcard in a list file that holds the same id twice.
- A missing language, a widget id used twice in a description, or ids that differ per language are only reported. The card still shows.
- A question does not work: its line shows as text and Dodona reports it. The mail says, for example:

> "widgets/q1.yaml" is a widget of type "open-question", which only works in a composite exercise, so its line shows as text.

## Example

```
+-- capitals
|   +-- config.json
|   +-- description
|       +-- description.en.md
|       +-- description.nl.md
|       +-- widgets
|           +-- cards.yaml      # a list with two flashcards
```

`config.json`:

```json
{
  "type": "content",
  "access": "private",
  "description": {
    "names": {
      "en": "Capitals and derivatives",
      "nl": "Hoofdsteden en afgeleiden"
    }
  },
  "labels": ["flashcards"]
}
```

`description/description.en.md` (the Dutch description has the same two directives):

```markdown
Turn the cards and check whether you knew the answer.

::widget{src="widgets/cards.yaml#capital"}

::widget{src="widgets/cards.yaml#derivative"}
```

`description/widgets/cards.yaml`:

```yaml
- version: 1
  type: flashcard
  id: capital
  front:
    en: What is the capital of Belgium?
    nl: Wat is de hoofdstad van België?
  back:
    en: Brussels
    nl: Brussel

- version: 1
  type: flashcard
  id: derivative
  front: "What is the derivative of $$x^2$$?"
  back: "$$2x$$"
```
