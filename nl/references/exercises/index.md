---
title: Oefeningen
description: "Referentie oefeningen Dodona"
order: 8
---

# Oefeningen

::: warning Preview
Oefeningen zijn een preview: ze zijn nog in ontwikkeling en nog niet
beschikbaar om in cursussen te gebruiken. Wat deze pagina beschrijft, kan nog veranderen.
Deze pagina gebruikt `"type": "composite_exercise"`, de waarde die vandaag werkt. Zodra de activiteitstypes hernoemd zijn, wordt dat `"type": "exercise"`; tot dan geeft `"type": "exercise"` een programmeeroefening.
:::

Een oefening is een leeractiviteit waarvan de beschrijving vragen bevat die studenten beantwoorden en samen indienen. Elke vraag is een [widget](/nl/references/exercise-description/widgets): die pagina beschrijft de directive, widgetbestanden, teksten per taal en waar je widgetbestanden plaatst. Deze pagina behandelt wat specifiek is voor oefeningen.

## Configuratie

Een oefening configureer je in een `config.json`, zoals elke andere [leeractiviteit](/nl/references/exercise-config/), met `type` ingesteld op `composite_exercise`.

- Een oefening heeft geen judge, dus de velden onder `evaluation` en `programming_language` hebben geen effect.
- `access`, `description.names` en `labels` werken zoals bij andere leeractiviteiten.

## Beschrijving

De beschrijving moet in Markdown geschreven zijn (`description.<taal>.md`): een HTML-beschrijving kan geen widgets bevatten. Zodra de map `description` een bestand `description.<taal>.html` bevat, gebruikt Dodona de HTML-beschrijvingen en negeert het de Markdown-beschrijvingen, waardoor de oefening ongeldig is en de [validatiemail](#validatie) elk HTML-bestand vermeldt. Plaats een vraag met [de directive](/nl/references/exercise-description/widgets#de-directive).

## Velden van een vraag

De velden die elk widgetbestand heeft, staan beschreven onder [widgetbestanden](/nl/references/exercise-description/widgets#widgetbestanden). Een vraag voegt de onderstaande velden toe.

- **`points`** (getal, optioneel): het aantal punten dat de vraag waard is, minstens `0`, in stappen van `0.01`. Standaard is dit `1`. Enkel automatisch beoordeelde vragen gebruiken het. De automatisch beoordeelde vragen van één beschrijving zijn samen hoogstens `999.99` punten waard.
- **`grading`** (object, verplicht bij automatisch beoordeelde vragen): de gegevens waarmee de vraag beoordeeld wordt, bijvoorbeeld de juiste opties. Die worden niet met de pagina meegestuurd, en na het indienen krijgt de student enkel het oordeel en de punten per vraag, nooit het juiste antwoord of welk deel van het antwoord fout is. Wijkt een type hiervan af, dan staat dat in de sectie van dat type.
- de velden van het type, zie [Vraagtypes](#vraagtypes).

De teksten van een vraag, zoals de prompt, kun je per taal opgeven (zie [teksten per taal](/nl/references/exercise-description/widgets#teksten-per-taal)). In een oefening maakt een ontbrekende taal de oefening ongeldig; bij andere activiteiten wordt het enkel gemeld.

De id's en namen in een vraag volgen hetzelfde patroon als [widget-id's](/nl/references/exercise-description/widgets#widgetbestanden).

Elk veld van een vraag behalve `grading` staat in de broncode van de pagina, ook wat de pagina zelf niet toont. Studenten kunnen dat dus allemaal zien: kies geen id's of namen die het antwoord verraden. Dodona waarschuwt je daar niet voor.

::: warning Zet woorden die YAML niet als tekst leest tussen aanhalingstekens
Zet `on`, `off`, `yes`, `no`, `true`, `false` en `null`, in hoofdletters of kleine letters, en datums tussen aanhalingstekens als je ze als tekst bedoelt, bijvoorbeeld als id of als antwoord. Zonder aanhalingstekens is de oefening ongeldig.
:::

::: warning De antwoordsleutel van een openbare repository is openbaar
De `grading`-sectie is voor studenten verborgen in Dodona, maar ze maakt deel uit van je repository. Als de repository openbaar is, kan iedereen de juiste antwoorden op GitHub lezen.
:::

## Antwoorden controleren

Elke automatisch beoordeelde vraag heeft een knop `Controleer`, andere vragen niet. Wie niet kan indienen, zoals een bezoeker, ziet die knop niet.

`Controleer` dient alle antwoorden in, net als `Indienen` in het indienpaneel. Het enige verschil is welke oordelen de student te zien krijgt:

- `Controleer` toont van de gecontroleerde vraag het oordeel (`Correct` of `Fout`), de punten en eventuele feedback, of `Niet beantwoord` als er geen antwoord is. Vragen die eerder gecontroleerd werden, behouden hun oordeel zolang hun antwoord niet verandert. De andere vragen tonen geen oordeel.
- `Indienen` toont het oordeel van elke automatisch beoordeelde vraag.

Een oordeel staat onder de vraag en in de lijst met antwoorden in het indienpaneel. `Op deze pagina` toont een vinkje bij `Correct` en een kruisje bij `Fout`. Als de student een antwoord wijzigt, verdwijnt het oordeel tot de student die vraag opnieuw controleert of op `Indienen` klikt.

Na het herladen van de pagina of bij een later bezoek krijgen ongewijzigde antwoorden het oordeel van de laatste oplossing terug. Dat gebeurt niet als je de vraag sindsdien in haar widgetbestand aanpaste, of als de pagina nu in een andere taal staat dan bij het indienen.

In de indiengeschiedenis en op de pagina van een oplossing zien studenten alle antwoorden, maar enkel een oordeel bij de vragen die er meteen na het indienen een toonden. Na een hertest is dat het nieuwe oordeel. Een cursusbeheerder die de oplossing van een student opent, ziet elk oordeel.

Tussen twee oplossingen van een student moeten minstens 5 seconden zitten, ook als er een van `Controleer` komt. Klikt de student sneller op `Controleer`, dan wordt er niets ingediend en verschijnt een melding om even te wachten.

## Een oplossing beoordelen

Elke oplossing bevat de antwoorden op alle vragen van de pagina. De eerste regel die van toepassing is, bepaalt haar status:

1. Een vraag heeft geen antwoord: `Onvolledig`.
2. Een automatisch beoordeeld antwoord is fout: `Fout`.
3. Minstens één antwoord is beoordeeld en geen enkel is fout: `Correct`.
4. Anders (alle vragen zijn beantwoord, maar geen enkele is beoordeeld, bijvoorbeeld een pagina met enkel open vragen): `Ingediend`.

Ook een oplossing via `Controleer` krijgt deze status voor de hele pagina. Die kan dus `Onvolledig` of `Fout` zijn terwijl de gecontroleerde vraag juist is.

In de sectie van elk [type](#vraagtypes) staat hoe zo'n vraag beoordeeld wordt. *Alles of niets* betekent dat een juist antwoord de `points` van de vraag oplevert, en elk ander antwoord 0.

De score van een oplossing is de som van de scores van haar automatisch beoordeelde vragen. De maximumscore telt enkel die vragen. Als geen enkele vraag automatisch beoordeeld wordt, zijn de score en de maximumscore leeg.

## Vragen aanpassen nadat studenten hebben ingediend

Antwoorden blijven bewaard zoals ze ingediend zijn. Een hertest beoordeelt ze opnieuw aan de hand van de huidige widgetbestanden.

- Een vraag die toegevoegd is of waarvan de widget-id gewijzigd is, telt als onbeantwoord. Dat geldt ook voor een antwoord dat niet meer bij zijn vraag past. De oplossing wordt dan `Onvolledig`, dus hernoem geen id's nadat studenten hebben ingediend.
- Een vraag die verwijderd is, valt weg uit het resultaat.

Welke aanpassingen in een vraag gevolgen hebben voor eerdere antwoorden, hangt af van het type: zie de sectie van dat [type](#vraagtypes).

::: warning Een foute aanpassing gevolgd door een hertest verandert de resultaten
Draai de commit terug en hertest opnieuw om ze te herstellen.
:::

## Validatie

Dodona controleert de widgets van een oefening zoals die van elke activiteit (zie [Validatie](/nl/references/exercise-description/widgets#validatie)). In een oefening maakt elk probleem de oefening ongeldig, en de mail zegt: "Studenten kunnen deze samengestelde oefening niet gebruiken tot deze problemen opgelost zijn."

Bij een oefening meldt de mail ook, per taal van de beschrijving:

- een HTML-beschrijving;
- iets wat je per taal opgeeft, zoals een tekst of de aanvaarde antwoorden, waarin een taal van de beschrijving ontbreekt;
- automatisch beoordeelde vragen die samen meer dan `999.99` punten waard zijn.

Heeft een [type](#vraagtypes) eigen controles, dan staan die in de sectie van dat type.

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

## Vraagtypes

De secties hieronder hebben dezelfde onderdelen, voor zover die van toepassing zijn op het type. Onder **Controles** staat wat de validatiemail meldt naast de [algemene controles](#validatie).

### Open vraag

`type: open-question`. Een student schrijft een antwoord in vrije tekst. Een open vraag wordt nooit automatisch beoordeeld.

- **`prompt`** (tekst, verplicht): de vraag.

### Meerkeuzevraag

`type: multiple-choice`. Een student selecteert een of meer opties.

- **`prompt`** (tekst, verplicht): de vraag.
- **`selection`** (verplicht): `single` om precies één optie te selecteren, `multiple` om een willekeurig aantal te selecteren.
- **`options`** (lijst, verplicht): de opties, elk met een `id` en een `text`.
- **`shuffle`** (boolean, optioneel): standaard (`true`) worden de opties in willekeurige volgorde getoond, dezelfde voor elke student en elke taal. Zet dit op `false` om de volgorde van het bestand te behouden, bijvoorbeeld voor een optie zoals "alle voorgaande".
- **`grading.correct`** (lijst, verplicht): de id's van de juiste opties. Bij `selection: single` is dit precies één id.
- **`grading.feedback`** (map, optioneel): een tekst per optie-id.

**Beoordeling.** [Alles of niets](#een-oplossing-beoordelen): de geselecteerde opties moeten gelijk zijn aan de juiste opties. Na het indienen krijgt de student ook de feedback bij elke geselecteerde optie, en geen bij de andere opties, zodat Dodona nooit een gemiste juiste optie aanwijst.

**Wat studenten zien.** Een lijst opties, met keuzerondjes bij `selection: single` en selectievakjes bij `multiple`. De vraag telt als onbeantwoord zolang er geen optie geselecteerd is.

**Aanpassen nadat studenten hebben ingediend.** Als je een optie-id hernoemt of een optie verwijdert, tellen eerdere antwoorden met die optie bij een hertest als onbeantwoord. Dat geldt ook voor eerdere antwoorden met meer dan één optie als je `selection` van `multiple` naar `single` wijzigt. Als je een optie toevoegt, blijven eerdere antwoorden beantwoord.

**Controles.**

- Een id in `grading.correct` of een sleutel van `grading.feedback` hoort bij geen enkele optie.
- Twee opties hebben dezelfde id.

Het [voorbeeld](#voorbeeld) hierboven bevat twee meerkeuzevragen.

### Volgordevraag

`type: ordering`. Een student zet een lijst items in de juiste volgorde.

- **`prompt`** (tekst, verplicht): de vraag.
- **`items`** (lijst, verplicht, minstens 2): de items om te ordenen, elk met een `id` en een `text`. Markdown en HTML in de tekst worden getoond zoals je ze typt; wiskundige formules worden opgemaakt. Id's zoals `step1` tot `step4`, of id's die alfabetisch gesorteerd de juiste volgorde geven, verraden de volgorde.
- **`grading.order`** (lijst, verplicht): de id's van de items in de juiste volgorde, elk item precies één keer.

**Beoordeling.** [Alles of niets](#een-oplossing-beoordelen): de volgorde van de student moet gelijk zijn aan `grading.order`.

**Wat studenten zien.** Een genummerde lijst van de items, met knoppen om elk item omhoog of omlaag te verplaatsen.

- Met het toetsenbord gaan studenten met `Tab` naar een item, pakken ze het op met `Enter` of `Spatie`, verplaatsen ze het met de pijltjes omhoog en omlaag en zetten ze het neer met `Enter`, `Spatie` of `Escape`. Schermlezers kondigen elke verplaatsing aan.
- De vraag telt als onbeantwoord tot de student minstens één keer een item verplaatst, ook wanneer de getoonde volgorde al juist is. In dat geval moet de student een item verplaatsen en weer terugzetten.
- Er is geen veld `shuffle`. Dodona berekent de getoonde volgorde uit de activiteit, de widget-id en de item-id's, niet uit `grading.order`. Ze is dezelfde voor elke student en elke taal.
- Soms is de getoonde volgorde de juiste: bij ongeveer 1 op 6 vragen met 3 items, en ongeveer 1 op 24 met 4 items. Controleer de vraag dus in de voorvertoning. Wil je een andere volgorde, hernoem dan een item-id, maar enkel voordat studenten hebben ingediend.

**Aanpassen nadat studenten hebben ingediend.** Als je een item-id hernoemt, of een item toevoegt of verwijdert, telt elk eerder antwoord bij een hertest als onbeantwoord.

**Controles.**

- `grading.order` noemt een item dat niet bestaat, vermeldt niet elk item of vermeldt een item meer dan eens.
- Twee items hebben dezelfde id.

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

### Invultekst

`type: fill-in-text`. Een student vult de open plekken in een tekst aan, ook bekend als invuloefening, gatentekst of cloze-toets.

- **`prompt`** (tekst, optioneel): een instructie boven de tekst. Zonder prompt gebruiken schermlezers de tekst zelf als naam van de vraag.
- **`text`** (tekst, verplicht): de tekst met open plekken.
  - Elke open plek schrijf je als <code v-pre>{{id}}</code>. De id mag het antwoord niet zijn of bevatten: <code v-pre>{{brussels}}</code> verraadt het; gebruik <code v-pre>{{capital}}</code>.
  - Een open plek mag maar één keer in een tekst voorkomen, en de tekst van elke taal moet dezelfde open plekken bevatten.
  - Markdown en HTML worden niet omgezet, en regeleindes blijven behouden (een YAML-blok met `|` is handig voor meerdere regels). Wiskundige formules worden wel opgemaakt, met dezelfde scheidingstekens als in de [beschrijving](/nl/references/exercise-description/#wiskundige-formules).
- **`bank`** (optioneel): een woordenbank, ofwel een lijst woorden (minstens één, nooit een losse waarde) ofwel een map van `en` en `nl` naar zulke lijsten. Met een woordenbank is elke open plek een keuzelijst met de woorden van de bank, alfabetisch gesorteerd, plus een lege keuze. Zonder woordenbank is elke open plek een tekstveld. De woordenbank moet van elke open plek een aanvaard antwoord bevatten, in elke taal.
- **`grading.blanks`** (map, verplicht): de aanvaarde antwoorden per id van een open plek, in een van deze vormen:
  - één waarde: `pi: "3,14"`;
  - een lijst: `capital: [Brussels, Bruxelles]`;
  - een map per taal, met telkens een waarde of een lijst: `river: { en: Scheldt, nl: Schelde }`;
  - een object met `accept` (een van de vormen hierboven) en `case_sensitive` (`true` of `false`) voor die open plek.
- **`grading.case_sensitive`** (boolean, optioneel): of hoofdletters belangrijk zijn in alle open plekken. Standaard is dit `false`. De `case_sensitive` van een afzonderlijke open plek krijgt voorrang.

::: warning Zet antwoorden die op getallen lijken tussen aanhalingstekens
Zet aanvaarde antwoorden en woorden van de woordenbank die op getallen lijken tussen aanhalingstekens. YAML leest `3,14` als 314, `012` als 10, `12:30` als 45000, `3.10` als 3.1 en `[3,14]` als twee antwoorden (3 en 14), en Dodona waarschuwt je niet. Een getal wordt als tekst vergeleken, dus `1989` zonder aanhalingstekens werkt. Gebruik bij twijfel aanhalingstekens.
:::

**Beoordeling.** Gedeeltelijke punten: de vraag levert `points × juiste open plekken / open plekken` op, afgerond op `0.01`.

- De vraag is enkel `Correct` als elke open plek juist is. Anders is ze `Fout`, maar behoudt ze haar score. Zodra minstens één open plek ingevuld is, telt een lege open plek als fout.
- Bij 3 open plekken waarvan er 2 juist zijn, geeft `points: 3` 2 op 3 punten, en de standaard van 1 punt geeft 0.67. Stel `points` in op het aantal open plekken om elke juiste open plek één punt waard te maken.
- Spaties vooraan en achteraan worden genegeerd, en meerdere spaties na elkaar tellen als één.
- Dodona vergelijkt tekens na Unicode-normalisatie, dus superscript en subscript tellen als gewone tekens: `m²` komt overeen met `m2`, `H₂O` met `H2O` en `2³` met `23`. Gebruik dus geen exponent als aanvaard antwoord als de gewone cijfers fout moeten zijn.

**Wat studenten zien.** De tekst met een tekstveld of keuzelijst op elke open plek. Schermlezers benoemen elke open plek, bijvoorbeeld "Open plek 1 van 3". De vraag telt als beantwoord zodra één open plek ingevuld is, maar de teller van beantwoorde vragen in het indienpaneel telt haar pas mee als elke open plek ingevuld is.

**Aanpassen nadat studenten hebben ingediend.** Als je een open plek hernoemt of verwijdert, tellen eerdere antwoorden waarin die open plek ingevuld was, bij een hertest als onbeantwoord. Een open plek die je toevoegt, telt als leeg, waardoor een antwoord dat `Correct` was, `Fout` wordt, met gedeeltelijke punten.

**Controles.**

- De tekst heeft geen open plekken, of een open plek komt er meer dan eens in voor.
- De teksten van de talen bevatten niet dezelfde open plekken.
- Een open plek heeft geen aanvaarde antwoorden in `grading.blanks`, of `grading.blanks` heeft antwoorden voor een open plek die niet bestaat.
- De woordenbank van een taal bevat geen enkel aanvaard antwoord van een open plek.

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

### Invultabel

`type: fill-in-table`. Een student vult de open plekken in een tabel aan, bijvoorbeeld in een tracetabel of een waarheidstabel.

- **`prompt`** (tekst, optioneel): de instructie boven de tabel. Zonder prompt gebruiken schermlezers de rij met kolomkoppen als naam van de vraag.
- **`columns`** (lijst, verplicht, minstens 1): de kolomkoppen, telkens een getal of een tekst. Geef elke kolom een kop, voor schermlezers.
- **`rows`** (lijst, verplicht, minstens 1): elke rij is een lijst met één cel per kolom. Een cel is een gegeven tekst of getal, of een open plek die je schrijft als `{ blank: id }`. Een lege gegeven cel schrijf je als `''`. De id van een open plek komt maar in één cel voor en mag het antwoord niet verraden, zoals `i-is-2` wel doet.
- **`grading.blanks`** (map, verplicht) en **`grading.case_sensitive`** (boolean, optioneel): precies zoals bij de [invultekst](#invultekst).

Markdown en HTML in de tabel worden getoond zoals je ze typt; wiskundige formules worden opgemaakt. Er is geen woordenbank.

::: warning Zet True, False en waarden die op getallen lijken tussen aanhalingstekens
De regels over aanhalingstekens bij aanvaarde antwoorden van de [invultekst](#invultekst) gelden hier ook, en ook voor gegeven cellen en kolomkoppen:

- `True`, `False`, `yes`, `no`, `~` en datums zonder aanhalingstekens maken de oefening ongeldig. Dat geldt ook voor een lege cel tussen komma's (schrijf `''`) en voor een tekst die met `!` begint, zoals `!A`.
- Dodona toont `012` als 10, `12:30` als 45000 en `3.10` als 3.1, zonder waarschuwing.
- In een rij tussen vierkante haken telt `3,14` als twee cellen, 3 en 14.
- Ook een tekst met vierkante haken of accolades, zoals `a[i]` of `$$x^{2}$$`, heeft aanhalingstekens nodig. Zet een formule met een backslash tussen enkele aanhalingstekens, zoals `'$$\neg A$$'`: tussen dubbele aanhalingstekens verandert YAML de backslash, vaak zonder waarschuwing.
:::

**Beoordeling.** Gedeeltelijke punten, met dezelfde regels als bij de [invultekst](#invultekst).

**Wat studenten zien.** Een tabel met een tekstveld op elke open plek. Op een smal scherm kunnen studenten een brede tabel opzij scrollen. Schermlezers benoemen elk veld met de kolomkop en het rijnummer, bijvoorbeeld "totaal, rij 2". De vraag telt als beantwoord op dezelfde manier als een [invultekst](#invultekst).

**Aanpassen nadat studenten hebben ingediend.** Een open plek hernoemen, verwijderen of toevoegen heeft hetzelfde effect als bij een [invultekst](#invultekst).

**Controles.**

- De tabel heeft geen open plekken, of dezelfde open plek staat in meer dan één cel.
- Een rij heeft een ander aantal cellen dan er kolommen zijn.
- Een open plek heeft geen aanvaarde antwoorden in `grading.blanks`, of `grading.blanks` heeft antwoorden voor een open plek die niet bestaat.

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

Zet in een waarheidstabel de gegeven cellen en de aanvaarde antwoorden tussen aanhalingstekens:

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

### Parsons-probleem

`type: parsons`. Een student bouwt een programma uit blokken code door ze in de juiste volgorde te zetten en te laten inspringen. Dit is ook bekend als een Parsons-puzzel.

- **`prompt`** (tekst, verplicht): de vraag.
- **`language`** (verplicht): de programmeertaal van de code, bijvoorbeeld `python`, gebruikt om de code te kleuren. Het is gewone tekst, dezelfde voor alle talen van de pagina. Kent Dodona de taal niet, dan wordt de code zonder kleuren getoond. De validatie meldt dit niet.
- **`grading.solution`** (verplicht): het volledige programma, in de juiste volgorde en met de juiste inspringing, als een YAML-blok met `|`. De code is dezelfde voor alle talen van de pagina.
- **`grading.distractors`** (optioneel): extra blokken die niet in het programma thuishoren (afleiders), op dezelfde manier geschreven. Hun inspringing wordt genegeerd, maar laat de eerste regel niet verder inspringen dan een latere: dan is het bestand geen geldige YAML.

Je geeft de blokken geen id's. Dodona splitst elk van de twee velden van `grading` apart in blokken:

- Zonder regel `---` is elke niet-lege regel een blok, ook een commentaarregel.
- Met een of meer regels `---` scheiden die regels de blokken, zodat een blok meerdere regels kan bevatten. Zo'n blok verplaats je als geheel, en de regels behouden hun inspringing tegenover elkaar. Je hebt dan in dat veld tussen elke twee blokken een `---` nodig.

Eén niveau inspringen is vier spaties, ook bij een taal die er gewoonlijk twee gebruikt; een tab telt als vier spaties. Er zijn hoogstens 20 niveaus.

::: warning Laat de scheidingsregels inspringen
Laat een regel `---` even ver inspringen als de code errond. Aan het begin van de regel sluit `---` het YAML-document af, en Dodona negeert dan de rest van het bestand, vaak zonder waarschuwing.
:::

**Beoordeling.** [Alles of niets](#een-oplossing-beoordelen): het programma van de student moet dezelfde blokken hebben als `grading.solution`, in dezelfde volgorde en met dezelfde inspringing.

- Er is maar één juiste volgorde. Kunnen twee regels van plaats wisselen zonder dat het programma verandert, zet ze dan samen in één blok: een student die ze omwisselt, krijgt geen punten.
- Twee blokken met dezelfde code zijn onderling verwisselbaar.
- De beoordeling vergelijkt volledige blokken: twee afleiders van één regel die samen gelijk zijn aan een blok van twee regels, tellen niet als dat blok. Gebruik de regels van een blok met meerdere regels dus niet als aparte afleiders.

**Wat studenten zien.** Twee lijsten, `Blokken` en `Jouw programma`. Met een knop voegen studenten een blok toe aan het einde van het programma. Daar heeft elk blok knoppen om het omhoog of omlaag te verplaatsen, het minder of meer te laten inspringen en het te verwijderen.

- De blokken worden zonder inspringing getoond. Er is geen veld `shuffle`: Dodona berekent hun volgorde zoals bij een [volgordevraag](#volgordevraag), dezelfde voor elke student en elke taal.
- De code van alle blokken, ook die van de afleiders, wordt met de pagina meegestuurd, hoewel ze in `grading` staat. De volgorde en de inspringing worden niet meegestuurd, en ook niet welke blokken afleiders zijn.
- De vraag telt als onbeantwoord zolang het programma leeg is.

Met het toetsenbord werkt het zo (schermlezers kondigen elke wijziging aan):

- Met `Tab` gaan studenten naar een blok.
- `Enter` of `Spatie` op een blok bij `Blokken` voegt het toe aan het programma en pakt het op. Op een blok dat al in het programma staat, pakt de toets het enkel op.
- Daarna verplaatsen studenten het blok met de pijltjes omhoog en omlaag, en wijzigen ze de inspringing met de pijltjes links en rechts. `Delete` of `Backspace` zet het terug bij de blokken, en `Enter`, `Spatie` of `Escape` zet het neer.

**Aanpassen nadat studenten hebben ingediend.** Als je de code van een blok aanpast of een blok verwijdert, tellen eerdere antwoorden die dat blok gebruikten, bij een hertest als onbeantwoord. Als je de volgorde of de inspringing van de oplossing wijzigt, of een blok toevoegt, blijven ze beantwoord en worden ze opnieuw beoordeeld.

**Controles.**

- `grading.solution` heeft minder dan twee blokken.
- De inspringing van een blok is geen veelvoud van vier spaties, of een blok springt meer dan 20 niveaus in.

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

Een blok van meerdere regels, hier de inhoud van een functie:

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

### Logische schakeling

`type: logic-circuit`. Een student bouwt een schakeling met logische poorten. Zo'n schakeling is ook bekend als een digitale schakeling. Dodona simuleert de schakeling om het antwoord te beoordelen.

- **`prompt`** (tekst, verplicht): de vraag.
- **`inputs`** en **`outputs`** (lijsten, verplicht, telkens minstens 1 en hoogstens 6 namen): de namen van de ingangen en uitgangen van de schakeling. Dodona maakt een onderscheid tussen hoofdletters en kleine letters (`A` is niet `a`). Een naam mag maar één keer voorkomen in de twee lijsten samen, en mag niet de naam van een operator zijn (`and`, `Or`, ...). Namen zoals `ON` en `OFF` moeten tussen aanhalingstekens staan: `inputs: ['ON', 'OFF']`, en ook als sleutel of als volledige formule in `grading.outputs`.
- **`gates`** (lijst, verplicht, minstens 1): de poorten die je aanbiedt, in kleine letters en elk hoogstens één keer: `and`, `or`, `not`, `nand`, `nor`, `xor`, `xnor`. De knoppen om een poort toe te voegen, staan in de volgorde van deze lijst. NOT heeft één ingang, elke andere poort heeft er precies twee. De constanten 0 en 1 zijn niet beschikbaar.
- **`gate_names`** (boolean, optioneel, standaard `true`): met `false` tonen de knoppen enkel de vorm van een poort, en heten de poorten in de schakeling "Poort 1", "Poort 2" enzovoort in plaats van "AND 1". Bied in dat geval meer soorten poorten aan dan nodig, anders verraden de knoppen welke poorten studenten moeten gebruiken. De vormen zijn altijd zichtbaar, dus je kunt met deze vraag niet testen of studenten ze kunnen tekenen. De namen zijn enkel op de pagina verborgen: ze staan nog in de broncode, in de volgorde van de knoppen.
- **`grading.outputs`** (map, verplicht): een formule voor elke uitgang, bijvoorbeeld `Q: A and not (B or C)`.
- **`grading.max_gates`** (geheel getal, optioneel, minstens `1` en hoogstens `50`): hoeveel poorten een juiste schakeling hoogstens mag hebben. Gebruik dit veld als het aantal poorten van de schakeling meetelt. Studenten zien deze limiet niet, dus zeg in de prompt dat het aantal meetelt.

In een formule zijn de namen van de zeven poorten hierboven de operatoren, in hoofdletters of kleine letters. Dodona heeft eigen regels voor hun voorrang:

- NOT heeft altijd voorrang, en AND heeft voorrang op OR: `not A and B or C` betekent `((not A) and B) or C`.
- Elke andere combinatie van verschillende operatoren heeft haakjes nodig: de validatie meldt `A xor B and C`.
- AND, OR en XOR mag je herhalen zonder haakjes: `A xor B xor C`.
- Een herhaalde NAND, NOR of XNOR heeft haakjes nodig: `(A nand B) nand C`. Zonder haakjes zou je `A nand B nand C` ook kunnen lezen als één NAND-poort met drie ingangen, en dat geeft een ander resultaat.

In andere notaties kunnen de regels anders zijn: in VHDL heeft bijvoorbeeld ook `A and B or C` haakjes nodig.

::: warning Schrijf operatoren als woorden
De validatie meldt symbolen zoals `!`, `&` en `+`, met één uitzondering: een `!` met een spatie erachter aan het begin van een formule. YAML laat dat teken weg, waardoor Dodona `Q: ! A and B` leest als `A and B`, zonder waarschuwing.
:::

::: warning Los de vraag zelf op
Dodona controleert niet of je met de aangeboden poorten en binnen `max_gates` een juiste schakeling kunt bouwen. Los de vraag dus zelf eens op in de voorvertoning.
:::

**Beoordeling.** [Alles of niets](#een-oplossing-beoordelen): de waarheidstabel van de schakeling moet gelijk zijn aan die van de formules, hoe de schakeling ook gebouwd is.

- Een uitgang die niet volledig verbonden is, telt als fout.
- Een schakeling die werkt maar meer poorten heeft dan `max_gates`, is `Fout`, en de student ziet de melding "Je schakeling werkt, maar het kan met minder poorten." Poorten waar geen enkele uitgang van afhangt, rechtstreeks of via andere poorten, worden niet geteld.
- Zonder `max_gates` maakt het aantal niet uit, maar een schakeling bevat nooit meer dan 50 poorten.

**Wat studenten zien.** Een knop voor elke aangeboden poort, een tekening van de schakeling en daaronder de lijst `Verbindingen`. Daar staat een keuzelijst voor elke ingang van een poort en elke uitgang van de schakeling, waarin studenten kiezen waar de waarde vandaan komt.

- Met de muis kunnen studenten ook twee punten in de tekening verbinden door erop te klikken. Met het toetsenbord kunnen ze alles doen via de knoppen en de keuzelijsten.
- Dodona plaatst de poorten in de tekening, dus studenten verslepen ze niet. De poorten hebben de gebogen symbolen (Amerikaans, ANSI), niet de rechthoekige.
- Een schakeling kan geen lus bevatten: in de keuzelijsten zijn de keuzes die een lus zouden maken, uitgeschakeld.
- Schermlezers kondigen elke toegevoegde of verwijderde poort aan. Met `gate_names: false` lezen ze bij de knoppen en in de lijst de vorm van elke poort in woorden voor.
- De vraag telt als beantwoord zodra de schakeling een poort of een verbonden uitgang heeft, maar de teller van beantwoorde vragen in het indienpaneel telt haar pas mee als elke uitgang een waarde krijgt.

**Aanpassen nadat studenten hebben ingediend.** Bij een hertest geldt:

- Als je een ingang hernoemd of verwijderd hebt, of een poort uit `gates` verwijderd hebt, tellen eerdere antwoorden die deze ingang of poort gebruiken als onbeantwoord.
- Als je een uitgang hernoemd of verwijderd hebt, telt elk eerder antwoord als onbeantwoord, omdat elk antwoord alle uitgangen bevat.
- Een uitgang die je toegevoegd hebt, telt als niet verbonden, waardoor een antwoord dat `Correct` was, `Fout` wordt, met 0 punten.
- Als je een naam aan `inputs` of een poort aan `gates` toegevoegd hebt, blijven eerdere antwoorden beantwoord.

Een student van wie het antwoord door zo'n aanpassing als onbeantwoord telt, begint opnieuw met een lege schakeling.

**Controles.**

- Een naam komt meer dan eens voor in `inputs` en `outputs` samen, of is de naam van een operator.
- Een uitgang heeft geen formule in `grading.outputs`, of `grading.outputs` heeft een formule voor een uitgang die niet bestaat.
- Een formule is niet leesbaar, stopt te vroeg of heeft haakjes nodig.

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

Een vraag met twee uitgangen en alle poorten, waarbij de knoppen enkel de vorm tonen:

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
