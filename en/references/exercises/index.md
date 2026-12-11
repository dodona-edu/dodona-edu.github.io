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

- **`points`** (number, optional): the points the question is worth, at least `0`, in steps of `0.01`. The default is `1`. Only a question that is graded automatically, such as a multiple-choice question, uses it. The graded questions of one description are worth at most `999.99` points together.
- **`grading`** (object, required for multiple choice): the data used to grade the question, for example the correct options. It is not sent with the page. After a hand-in, the student receives only the verdict of each question and the feedback of the options they selected.
- the fields of the type, see [Open question](#open-question) and [Multiple choice](#multiple-choice).

Texts can be given per language, as described under [texts per language](/en/references/exercise-description/widgets#texts-per-language). In an exercise a missing language makes the exercise not valid; on other activities it is only reported.

### Ids must stay stable

Do not rename a widget id or an option id after students have handed in. The answers stay stored as they were handed in, but at the next retest a question whose id changed, or an answer that selected a renamed option, counts as unanswered, so the hand-in becomes `Incomplete` (see [Changing questions after hand-ins](#changing-questions-after-hand-ins)).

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

The score is the sum of the scores awarded by each automatically graded question. The maximum score counts only automatically graded questions. When no question is graded automatically, the score and maximum score are empty.

### Changing questions after hand-ins

::: warning A retest grades every answer again
When a hand-in is retested, every stored answer is graded again against the current widget files. The answers themselves are never rewritten.

- A question that was added since the hand-in counts as unanswered, so the hand-in becomes `Incomplete`. The same goes for an answer that no longer fits its question, for example one that selects an option you removed.
- A question that was removed drops out of the result.

A wrong edit followed by a retest therefore changes grades. Reverting the commit and retesting again restores them.
:::

## Validation

Dodona checks the widgets of an exercise like those of any activity (see [Validation](/en/references/exercise-description/widgets#validation)). In an exercise every problem makes the exercise not valid, and the mail says: "Students cannot use this composite exercise until these problems are fixed."

An exercise also gets these checks, per description language:

- an HTML description;
- a language map in an option's `text` or in `grading.feedback` that lacks a language of the description;
- an id in `grading.correct` or a key of `grading.feedback` that names no option, or two options with the same id;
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
