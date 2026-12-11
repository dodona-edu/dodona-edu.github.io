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

Een samengestelde oefening is een leeractiviteit waarvan de beschrijving vragen bevat die studenten op de beschrijvingspagina beantwoorden en samen indienen. Deze pagina beschrijft hoe je er een schrijft in een oefeningenrepository. Een vraag is een **widget**: je plaatst ze in de beschrijving met een directive en definieert ze in een apart YAML-bestand, het **widgetbestand**.

## Configuratie

Een samengestelde oefening configureer je in een `config.json`, zoals elke andere [leeractiviteit](/nl/references/exercise-config/), met `type` ingesteld op `composite_exercise`.

- Een samengestelde oefening heeft geen judge, dus de velden onder `evaluation` en `programming_language` hebben geen effect.
- `access`, `description.names` en `labels` werken zoals bij andere leeractiviteiten.
- Een samengestelde oefening kan niet toegevoegd worden aan een toetsreeks.

## Beschrijving

De beschrijving moet in Markdown geschreven zijn (`description.<taal>.md`): een HTML-beschrijving kan geen widgets bevatten. Zodra de map `description` een bestand `description.<taal>.html` bevat, gebruikt Dodona de HTML-beschrijvingen en negeert het de Markdown-beschrijvingen, waardoor de samengestelde oefening ongeldig is en de [validatiemail](#validatie) elk HTML-bestand vermeldt. Plaats een widget met een directive op een eigen regel, vooraan de regel en na een lege regel:

```markdown
::widget{src="questions/q1.yaml"}
```

- `src` is het pad van het widgetbestand, relatief ten opzichte van de `description`-map. Het moet binnen die map blijven.
- Een widgetbestand met meerdere widgets spreek je aan met de id van de widget: `src="questions.yaml#q1"`.
- Directives in fenced codeblokken en in voetnoten worden genegeerd.
- In een HTML-blok, zoals `<div>` of `<details>`, werkt een directive enkel als het blok het attribuut `markdown="1"` heeft, bijvoorbeeld `<details markdown="1">`. Zonder dat attribuut wordt de regel als tekst getoond.
- Schrijf de directive precies zo. Een regel die met `::widget` begint maar afwijkt (bijvoorbeeld spaties ervoor, gekrulde aanhalingstekens, spaties rond `=` of enkele aanhalingstekens) wordt als tekst getoond, en [Dodona meldt het](#validatie) wanneer je pusht.

Een widget-id is uniek binnen een beschrijving, en de beschrijvingen in alle talen moeten naar dezelfde widget-id's verwijzen.

## Widgetbestanden

Een widgetbestand is een YAML-bestand met de onderstaande velden. Onbekende velden worden geweigerd. YAML-commentaar mag.

- **`version`** (`1`, verplicht): de versie van het formaat. Een bestand met een andere versie maakt de samengestelde oefening ongeldig.
- **`type`** (verplicht): het type van de widget, `open-question` of `multiple-choice`.
- **`id`** (verplicht): de id van de widget. Die begint met een letter, gevolgd door letters, cijfers, `_` of `-`.
- **`points`** (getal, optioneel): het aantal punten dat de vraag waard is, minstens `0`, in stappen van `0.01`. Standaard is dit `1`. Enkel een automatisch beoordeelde vraag (meerkeuze) gebruikt het. De automatisch beoordeelde vragen van één beschrijving zijn samen hoogstens `999.99` punten waard.
- **`grading`** (object, verplicht bij meerkeuze): de gegevens waarmee de vraag beoordeeld wordt, bijvoorbeeld de juiste opties. Die worden niet met de pagina meegestuurd. Na het indienen krijgt de student enkel het oordeel per vraag en de feedback bij de geselecteerde opties.
- de velden van het type, zie [Open vraag](#open-vraag) en [Meerkeuzevraag](#meerkeuzevraag).

Een widgetbestand bevat ofwel één widget (een mapping), ofwel een lijst van widgets. In een lijst is elk element een volledige widget met een eigen `version`, `type` en `id`. Een directive moet een element kiezen met `#id`; zonder `#id` verwijst de directive naar niets.

### Teksten per taal

Een tekstveld (zoals `prompt`) is ofwel een gewone string, die in alle talen gebruikt wordt, ofwel een map met de sleutels `en` en/of `nl`. De getoonde tekst volgt de taal van de beschrijving. Een map moet een tekst hebben voor elke taal van de beschrijving, anders is het een validatiefout.

### Id's moeten stabiel blijven

Hernoem geen widget-id of optie-id nadat studenten hebben ingediend. De antwoorden blijven bewaard zoals ze ingediend zijn, maar bij de volgende hertest telt een vraag met een gewijzigde id, of een antwoord dat een hernoemde optie selecteerde, als onbeantwoord, waardoor de oplossing `Onvolledig` wordt (zie [Vragen aanpassen nadat studenten hebben ingediend](#vragen-aanpassen-nadat-studenten-hebben-ingediend)).

### Waar je widgetbestanden plaatst

Plaats widgetbestanden in de `description`-map, bijvoorbeeld in `description/questions/`.

- Niet in `description/media/`: die map wordt openbaar aangeboden, dus Dodona weigert widgetbestanden daar.
- Niet in een map met de naam `preparation` en niet in een pad dat uitgesloten wordt door `.dodonaignore`: die bestanden worden niet gekopieerd naar wat Dodona aanbiedt, waardoor de vraag niet zou laden, ook al kan de validatie ze lezen.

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

Na elke push controleert Dodona de widgets van elke leeractiviteit in de repository. Problemen worden gemeld in de validatiemail ("Verwerken van oefeningen mislukt") aan de gebruiker die gepusht heeft, of anders aan de eerste beheerder van de repository. De controle meldt, per taal van de beschrijving:

- een samengestelde oefening met een HTML-beschrijving;
- een widgetbestand dat niet bestaat, in `description/media` staat, of geen geldige YAML is;
- een bestand dat geen widget bevat, een lijstbestand zonder `#id` in de directive, een `#id` die niet gevonden wordt, of een lijstbestand met twee keer dezelfde id;
- een onbekend `type` of een onbekende `version`;
- een widget die het schema van haar type niet volgt, bijvoorbeeld een onbekend veld of een `single`-vraag met meer dan één juiste id;
- een tekstmap, ook in de `text` van een optie of in `grading.feedback`, waarin een taal van de beschrijving ontbreekt;
- in een meerkeuzevraag: een id in `grading.correct` of een sleutel van `grading.feedback` die geen optie is, of twee opties met dezelfde id;
- automatisch beoordeelde vragen op één beschrijving die samen meer dan `999.99` punten waard zijn;
- een widget-id die meer dan één keer in een beschrijving voorkomt, of beschrijvingen waarvan de widget-id's tussen talen verschillen;
- een regel die op een directive lijkt maar er geen is.

Een samengestelde oefening met een probleem wordt opgeslagen als niet geldig. De mail zegt: "Studenten kunnen deze samengestelde oefening niet gebruiken tot deze problemen opgelost zijn."

Een widget-directive in een andere activiteit, zoals een oefening of een leesactiviteit, wordt ook gemeld, maar maakt die activiteit niet ongeldig: directives werken enkel in samengestelde oefeningen, dus de regel wordt als tekst getoond. De mail zegt bijvoorbeeld:

> de regel "`::widget{src="questions/q1.yaml"}`" is een widget-directive, die enkel werkt in een samengestelde oefening, waardoor ze als tekst getoond wordt.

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
