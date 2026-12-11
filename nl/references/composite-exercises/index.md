---
title: Samengestelde oefeningen
description: "Referentie samengestelde oefeningen Dodona"
order: 8
---

# Samengestelde oefeningen

::: warning Preview
Samengestelde oefeningen zijn een preview: ze zijn nog in ontwikkeling en nog niet
beschikbaar om in cursussen te gebruiken. Wat deze pagina beschrijft, kan nog veranderen.
:::

Een samengestelde oefening is een leeractiviteit waarvan de beschrijving vragen bevat die studenten beantwoorden en samen indienen. Elke vraag is een [widget](/nl/references/exercise-description/widgets): die pagina beschrijft de directive, widgetbestanden, teksten per taal en waar je widgetbestanden plaatst. Deze pagina behandelt wat specifiek is voor samengestelde oefeningen.

## Configuratie

Een samengestelde oefening configureer je in een `config.json`, zoals elke andere [leeractiviteit](/nl/references/exercise-config/), met `type` ingesteld op `composite_exercise`.

- Een samengestelde oefening heeft geen judge, dus de velden onder `evaluation` en `programming_language` hebben geen effect.
- `access`, `description.names` en `labels` werken zoals bij andere leeractiviteiten.
- Een samengestelde oefening kan niet toegevoegd worden aan een toetsreeks.

## Beschrijving

De beschrijving moet in Markdown geschreven zijn (`description.<taal>.md`): een HTML-beschrijving kan geen widgets bevatten. Zodra de map `description` een bestand `description.<taal>.html` bevat, gebruikt Dodona de HTML-beschrijvingen en negeert het de Markdown-beschrijvingen, waardoor de samengestelde oefening ongeldig is en de [validatiemail](#validatie) elk HTML-bestand vermeldt. Plaats een vraag met [de directive](/nl/references/exercise-description/widgets#de-directive).

## Velden van een vraag

De velden die elk widgetbestand heeft, staan beschreven onder [widgetbestanden](/nl/references/exercise-description/widgets#widgetbestanden). Een vraag voegt de onderstaande velden toe.

- **`points`** (getal, optioneel): het aantal punten dat de vraag waard is, minstens `0`, in stappen van `0.01`. Standaard is dit `1`. Enkel een automatisch beoordeelde vraag (meerkeuze) gebruikt het. De automatisch beoordeelde vragen van één beschrijving zijn samen hoogstens `999.99` punten waard.
- **`grading`** (object, verplicht bij meerkeuze): de gegevens waarmee de vraag beoordeeld wordt, bijvoorbeeld de juiste opties. Die worden niet met de pagina meegestuurd. Na het indienen krijgt de student enkel het oordeel per vraag en de feedback bij de geselecteerde opties.
- de velden van het type, zie [Open vraag](#open-vraag) en [Meerkeuzevraag](#meerkeuzevraag).

Teksten kunnen per taal opgegeven worden, zoals beschreven onder [teksten per taal](/nl/references/exercise-description/widgets#teksten-per-taal). In een samengestelde oefening maakt een ontbrekende taal de oefening ongeldig; bij andere activiteiten wordt het enkel gemeld.

### Id's moeten stabiel blijven

Hernoem geen widget-id of optie-id nadat studenten hebben ingediend. De antwoorden blijven bewaard zoals ze ingediend zijn, maar bij de volgende hertest telt een vraag met een gewijzigde id, of een antwoord dat een hernoemde optie selecteerde, als onbeantwoord, waardoor de oplossing `Onvolledig` wordt (zie [Vragen aanpassen nadat studenten hebben ingediend](#vragen-aanpassen-nadat-studenten-hebben-ingediend)).

::: warning De antwoordsleutel van een openbare repository is openbaar
De `grading`-sectie is voor studenten verborgen in Dodona, maar ze maakt deel uit van je repository. Als de repository openbaar is, kan iedereen de juiste antwoorden op GitHub lezen.
:::

## Open vraag

`type: open-question`. Een student schrijft een antwoord in vrije tekst. Een open vraag wordt nooit automatisch beoordeeld.

- **`prompt`** (tekst, verplicht): de vraag.

## Meerkeuzevraag

`type: multiple-choice`. Een student selecteert een of meer opties.

- **`prompt`** (tekst, verplicht): de vraag.
- **`selection`** (verplicht): `single` om precies één optie te selecteren, `multiple` om een willekeurig aantal te selecteren.
- **`options`** (lijst, verplicht): de opties. Elke optie heeft een `id` (met hetzelfde patroon als widget-id's) en een `text`, die een tekst per taal kan zijn.
- **`shuffle`** (boolean, optioneel): standaard (`true`) worden de opties in willekeurige volgorde getoond, dezelfde voor elke student en elke taal. Stel in op `false` om de volgorde van het bestand te behouden, bijvoorbeeld voor een optie zoals "alle voorgaande".
- **`grading.correct`** (lijst, verplicht): de id's van de juiste opties. Bij `selection: single` is dit precies één id.
- **`grading.feedback`** (map, optioneel): een tekst per optie-id, die een tekst per taal kan zijn. Een oplossing krijgt de feedback bij elke geselecteerde optie, en geen bij de andere opties, zodat Dodona nooit een gemiste juiste optie aanwijst.

De beoordeling is alles of niets: de geselecteerde opties moeten gelijk zijn aan de juiste opties om de `points` van de vraag te verdienen, anders is de score 0.

## Een oplossing beoordelen

Elke oplossing bevat de antwoorden op alle vragen van de pagina. Haar status is de eerste regel die van toepassing is:

1. Een vraag heeft geen antwoord: `Onvolledig`.
2. Een automatisch beoordeeld antwoord is fout: `Fout`.
3. Minstens één antwoord is beoordeeld en geen enkel is fout: `Correct`.
4. Anders (alle vragen zijn beantwoord, maar geen enkele is beoordeeld, bijvoorbeeld een pagina met enkel open vragen): `Ingediend`.

De score is de som van de punten van de vragen die juist beantwoord zijn. De maximumscore telt enkel automatisch beoordeelde vragen. Als geen enkele vraag automatisch beoordeeld wordt, zijn de score en de maximumscore leeg.

### Vragen aanpassen nadat studenten hebben ingediend

::: warning Hertesten beoordeelt elk antwoord opnieuw
Wanneer je een oplossing hertest, wordt elk bewaard antwoord opnieuw beoordeeld aan de hand van de huidige widgetbestanden. De antwoorden zelf worden nooit herschreven.

- Een vraag die na het indienen toegevoegd is, telt als onbeantwoord, waardoor de oplossing `Onvolledig` wordt. Hetzelfde geldt voor een antwoord dat niet meer bij zijn vraag past, bijvoorbeeld een antwoord dat een optie selecteert die je verwijderd hebt.
- Een vraag die verwijderd is valt weg uit het resultaat.

Een foute aanpassing gevolgd door hertesten verandert dus de resultaten. Draai de commit terug en hertest opnieuw om ze te herstellen.
:::

## Validatie

Dodona controleert de widgets van een samengestelde oefening zoals die van elke activiteit (zie [Validatie](/nl/references/exercise-description/widgets#validatie)). In een samengestelde oefening maakt elk probleem de oefening ongeldig, en de mail zegt: "Studenten kunnen deze samengestelde oefening niet gebruiken tot deze problemen opgelost zijn."

Een samengestelde oefening krijgt ook deze controles, per taal van de beschrijving:

- een HTML-beschrijving;
- een tekstmap in de `text` van een optie of in `grading.feedback` waarin een taal van de beschrijving ontbreekt;
- een id in `grading.correct` of een sleutel van `grading.feedback` die geen optie is, of twee opties met dezelfde id;
- automatisch beoordeelde vragen op één beschrijving die samen meer dan `999.99` punten waard zijn.

## Voorbeeld

```
+-- belgie-quiz
|   +-- config.json
|   +-- description
|       +-- description.en.md
|       +-- description.nl.md
|       +-- questions
|           +-- why.yaml        # een open vraag
|           +-- choices.yaml    # een lijst met twee meerkeuzevragen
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

`description/description.nl.md` (de Engelse beschrijving heeft dezelfde drie directives):

```markdown
Beantwoord de onderstaande vragen.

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
