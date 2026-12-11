---
title: Widgets
description: "Referentie widgets in oefeningbeschrijvingen Dodona"
order: 1
---

# Widgets

::: warning Preview
Widgets zijn een preview: ze zijn nog in ontwikkeling en nog niet
beschikbaar om in cursussen te gebruiken. Wat deze pagina beschrijft, kan nog veranderen.
:::

Een widget is een element dat je met een directive in de Markdown-beschrijving van een oefening of een leesactiviteit plaatst. Die definieer je in een apart YAML-bestand, het **widgetbestand**. Vandaag is er één widget die in elke beschrijving werkt: de [flashcard](#flashcard). Vragen, zoals een open vraag of een meerkeuzevraag, werken enkel in het activiteitstype dat op de pagina [Oefeningen](/nl/references/exercises/) beschreven staat.

## De directive

Widgets werken enkel in een Markdown-beschrijving (`description.<taal>.md`). In een HTML-beschrijving wordt de regel als tekst getoond. Plaats een widget met een directive op een eigen regel, vooraan de regel en na een lege regel:

```markdown
::widget{src="widgets/capital.yaml"}
```

- `src` is het pad van het widgetbestand, relatief ten opzichte van de `description`-map. Het moet binnen die map blijven.
- Een widgetbestand met meerdere widgets spreek je aan met de id van de widget: `src="widgets/cards.yaml#capital"`.
- Directives in fenced codeblokken en in voetnoten worden genegeerd.
- In een HTML-blok, zoals `<div>` of `<details>`, werkt een directive enkel als het blok het attribuut `markdown="1"` heeft, bijvoorbeeld `<details markdown="1">`. Zonder dat attribuut wordt de regel als tekst getoond.
- Schrijf de directive precies zo. Een regel die met `::widget` begint maar afwijkt (bijvoorbeeld spaties ervoor, gekrulde aanhalingstekens, spaties rond `=` of enkele aanhalingstekens) wordt als tekst getoond, en [Dodona meldt het](#validatie) wanneer je pusht.

Een widget-id is uniek binnen een beschrijving. De beschrijvingen in alle talen moeten naar dezelfde widget-id's verwijzen.

## Widgetbestanden

Een widgetbestand is een YAML-bestand met de onderstaande velden. Onbekende velden worden geweigerd. YAML-commentaar mag.

- **`version`** (`1`, verplicht): de versie van het formaat.
- **`type`** (verplicht): het type van de widget, hier `flashcard`.
- **`id`** (verplicht): de id van de widget. Die begint met een letter, gevolgd door letters, cijfers, `_` of `-`.
- de velden van het type, zie [Flashcard](#flashcard).

Een widgetbestand bevat ofwel één widget (een mapping), ofwel een lijst van widgets. In een lijst is elk element een volledige widget met een eigen `version`, `type` en `id`. Een directive moet een element kiezen met `#id`; zonder `#id` verwijst de directive naar niets.

### Teksten per taal

Een tekstveld (zoals `front`) is ofwel een gewone string, die in alle talen gebruikt wordt, ofwel een map met de sleutels `en` en/of `nl`. De getoonde tekst volgt de taal van de beschrijving. Een map moet een tekst hebben voor elke taal van de beschrijving, anders [meldt Dodona het](#validatie) en toont de flashcard de tekst van een andere taal.

### Waar je widgetbestanden plaatst

Plaats widgetbestanden in de `description`-map, bijvoorbeeld in `description/widgets/`.

- Niet in `description/media/`: die map wordt openbaar aangeboden, dus Dodona weigert widgetbestanden daar.
- Niet in een map met de naam `preparation` en niet in een pad dat uitgesloten wordt door `.dodonaignore`: die bestanden worden niet gekopieerd naar wat Dodona aanbiedt, waardoor de widget niet zou laden, ook al kan de validatie ze lezen.

Een widgetbestand maakt deel uit van je repository, dus in een openbare repository kan iedereen het lezen. Een flashcard bevat niets geheims.

## Flashcard

`type: flashcard`. Een kaart met een voorkant en een achterkant, ook wel flitskaart of geheugenkaart genoemd. De student draait de kaart om met de knop `Toon de achterkant`.

- **`front`** (tekst, verplicht): de tekst op de voorkant.
- **`back`** (tekst, verplicht): de tekst op de achterkant.

![Een flashcard met de vraag op de voorkant en een knop Toon de achterkant](./flashcard-front-nl.png =544x)

![Dezelfde flashcard omgedraaid, met het antwoord op de achterkant en een knop Toon de voorkant](./flashcard-back-nl.png =544x)

Beide teksten kunnen een [tekst per taal](#teksten-per-taal) zijn. Het is gewone tekst: Markdown en HTML worden getoond zoals je ze typt. Wiskundige formules worden aan beide kanten opgemaakt met dezelfde scheidingstekens als de rest van de beschrijving: `$$...$$` inline, `\(...\)` inline en `\[...\]` op een eigen regel. Een enkele `$` is geen scheidingsteken. Zie [Wiskundige formules](/nl/references/exercise-description/#wiskundige-formules).

```yaml
version: 1
type: flashcard
id: derivative
front: "Wat is de afgeleide van $$x^2$$?"
back: "$$2x$$"
```

## Validatie

Na elke push controleert Dodona de widgets van elke leeractiviteit in de repository. Problemen worden gemeld in de validatiemail ("Verwerken van oefeningen mislukt") aan de gebruiker die gepusht heeft, of anders aan de eerste beheerder van de repository. De controle meldt, per taal van de beschrijving:

- een widgetbestand dat niet bestaat, in `description/media` staat, of geen geldige YAML is;
- een bestand dat geen widget bevat, een lijstbestand zonder `#id` in de directive, een `#id` die niet gevonden wordt, of een lijstbestand met twee keer dezelfde id;
- een onbekend `type` of een onbekende `version`;
- een widget die het schema van haar type niet volgt, bijvoorbeeld een onbekend veld of een ontbrekende `back`;
- een tekstmap waarin een taal van de beschrijving ontbreekt;
- een widget-id die meer dan één keer in een beschrijving voorkomt, of beschrijvingen waarvan de widget-id's tussen talen verschillen;
- een regel die op een directive lijkt maar er geen is.

In een oefening of een leesactiviteit blijft de activiteit beschikbaar voor studenten:

- Een flashcard waarvan het bestand niet geladen kan worden of het schema niet volgt, toont haar regel als tekst. Dat geldt ook voor elke flashcard in een lijstbestand dat twee keer dezelfde id bevat.
- Een ontbrekende taal, een widget-id die twee keer in een beschrijving voorkomt of id's die per taal verschillen worden enkel gemeld. De kaart wordt nog steeds getoond.
- Een vraag werkt niet: de regel wordt als tekst getoond en Dodona meldt het. De mail zegt bijvoorbeeld:

> "widgets/q1.yaml" is een widget van het type "open-question", die enkel werkt in een samengestelde oefening, waardoor de regel als tekst getoond wordt.

## Voorbeeld

```
+-- hoofdsteden
|   +-- config.json
|   +-- description
|       +-- description.en.md
|       +-- description.nl.md
|       +-- widgets
|           +-- cards.yaml      # een lijst met twee flashcards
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

`description/description.nl.md` (de Engelse beschrijving heeft dezelfde twee directives):

```markdown
Draai de kaarten om en controleer of je het antwoord wist.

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
  front: "Wat is de afgeleide van $$x^2$$?"
  back: "$$2x$$"
```
