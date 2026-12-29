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

- **`points`** (getal, optioneel): het aantal punten dat de vraag waard is, minstens `0`, in stappen van `0.01`. Standaard is dit `1`. Enkel een automatisch beoordeelde vraag (meerkeuzevraag, volgordevraag, invultekst, invultabel, Parsons-probleem en logische schakeling) gebruikt het. De automatisch beoordeelde vragen van één beschrijving zijn samen hoogstens `999.99` punten waard.
- **`grading`** (object, verplicht bij automatisch beoordeelde vragen): de gegevens waarmee de vraag beoordeeld wordt, bijvoorbeeld de juiste opties. Die worden niet met de pagina meegestuurd, behalve de code van de blokken van een [Parsons-probleem](#parsons-probleem). Na het indienen krijgt de student enkel het oordeel en de punten per vraag, met twee uitzonderingen. Bij een meerkeuzevraag krijgt de student ook de feedback bij de geselecteerde opties. Bij een logische schakeling die werkt maar meer poorten heeft dan `max_gates`, krijgt de student ook de melding dat het met minder poorten kan.
- de velden van het type, zie [Open vraag](#open-vraag), [Meerkeuzevraag](#meerkeuzevraag), [Volgordevraag](#volgordevraag), [Invultekst](#invultekst), [Invultabel](#invultabel), [Parsons-probleem](#parsons-probleem) en [Logische schakeling](#logische-schakeling).

Teksten kunnen per taal opgegeven worden, zoals beschreven onder [teksten per taal](/nl/references/exercise-description/widgets#teksten-per-taal). In een oefening maakt een ontbrekende taal de oefening ongeldig; bij andere activiteiten wordt het enkel gemeld.

### Id's moeten stabiel blijven

Hernoem geen widget-id, optie-id, item-id of id van een open plek nadat studenten hebben ingediend. De antwoorden blijven bewaard zoals ze ingediend zijn. Bij de volgende hertest telt een vraag met een gewijzigde id als onbeantwoord. Dat geldt ook voor een antwoord dat een hernoemde optie selecteerde of een hernoemd item of een hernoemde open plek bevat. De oplossing wordt dan `Onvolledig` (zie [Vragen aanpassen nadat studenten hebben ingediend](#vragen-aanpassen-nadat-studenten-hebben-ingediend)).

De blokken van een [Parsons-probleem](#parsons-probleem) hebben geen id's, maar als je de code van een blok aanpast of een blok verwijdert, tellen eerdere antwoorden die dat blok gebruikten bij de volgende hertest als onbeantwoord. Als je de volgorde of de inspringing van de oplossing wijzigt, of een blok toevoegt, blijven ze beantwoord en worden ze opnieuw beoordeeld.

Als je bij een [logische schakeling](#logische-schakeling) een ingang hernoemt of verwijdert, of een poort uit `gates` verwijdert, tellen eerdere antwoorden die deze ingang of poort gebruiken bij de volgende hertest als onbeantwoord. Als je een uitgang hernoemt of verwijdert, telt elk eerder antwoord als onbeantwoord, omdat elk antwoord alle uitgangen bevat. Een student met zo'n antwoord begint opnieuw met een lege schakeling. Als je een naam aan `inputs` of een poort aan `gates` toevoegt, blijven eerdere antwoorden beantwoord.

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

## Volgordevraag

`type: ordering`. Een student zet een lijst items in de juiste volgorde.

- **`prompt`** (tekst, verplicht): de vraag.
- **`items`** (lijst, verplicht, minstens 2): de items om te ordenen. Elk item heeft een `id` (met hetzelfde patroon als widget-id's) en een `text`, die een tekst per taal kan zijn. Markdown en HTML erin worden getoond zoals je ze typt; wiskundige formules worden opgemaakt.
- **`grading.order`** (lijst, verplicht): de id's van de items in de juiste volgorde, elk item precies één keer.

De beoordeling is alles of niets: de volgorde van de student moet gelijk zijn aan `grading.order` om de `points` van de vraag te verdienen, anders is de score 0. De student krijgt de juiste volgorde nooit te zien.

Er is geen veld `shuffle`. Dodona berekent de getoonde volgorde uit de activiteit, het widget-id en de item-id's, niet uit `grading.order`. Ze is dezelfde voor elke student en elke taal. Soms is het de juiste volgorde: bij ongeveer 1 op 6 vragen met 3 items, en ongeveer 1 op 24 met 4 items. Controleer de vraag dus in de voorvertoning. Wil je een andere volgorde, hernoem dan een item-id, maar enkel voordat studenten hebben ingediend (zie [id's moeten stabiel blijven](#id-s-moeten-stabiel-blijven)).

::: warning Item-id's zijn zichtbaar voor studenten
De item-id's staan in de broncode van de pagina. Kies geen id's die de volgorde verraden, zoals `step1` tot `step4`, of id's die alfabetisch gesorteerd de juiste volgorde geven. Dodona controleert dit niet.
:::

Studenten zien een genummerde lijst van de items, met knoppen om elk item omhoog of omlaag te verplaatsen. Met het toetsenbord gaan ze met `Tab` naar een item, pakken ze het op met `Enter` of `Spatie`, verplaatsen ze het met de pijltjes omhoog en omlaag en zetten ze het neer met `Enter`, `Spatie` of `Escape`. Schermlezers kondigen elke verplaatsing aan. De vraag telt als onbeantwoord tot de student minstens één keer een item verplaatst, ook wanneer de getoonde volgorde al juist is. In dat geval moet de student een item verplaatsen en weer terugzetten.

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

## Invultekst

`type: fill-in-text`. Een student vult de open plekken in een tekst aan, ook bekend als invuloefening, gatentekst of cloze-toets.

- **`prompt`** (tekst, optioneel): een instructie boven de tekst. Zonder prompt benoemt de tekst zelf de vraag.
- **`text`** (tekst, verplicht): de tekst met open plekken, die een tekst per taal kan zijn. Elke open plek schrijf je als <code v-pre>{{id}}</code>, waarbij de id hetzelfde patroon volgt als widget-id's. Het is platte tekst: Markdown en HTML worden niet omgezet, en regeleindes blijven behouden (een YAML-blok met `|` is handig voor meerdere regels). Wiskundige formules worden wel opgemaakt, met dezelfde scheidingstekens als in de [beschrijving](/nl/references/exercise-description/#wiskundige-formules). Een open plek mag maar één keer in een tekst voorkomen, en de tekst van elke taal moet dezelfde open plekken bevatten.
- **`bank`** (optioneel): een woordenbank, ofwel een lijst woorden (minstens één, nooit een losse waarde) ofwel een map van `en` en `nl` naar zulke lijsten. Met een woordenbank is elke open plek een keuzelijst met de woorden van de bank, alfabetisch gesorteerd, plus een lege keuze. Zonder woordenbank is elke open plek een tekstveld. De woordenbank moet van elke open plek een aanvaard antwoord bevatten, in elke taal.
- **`grading.blanks`** (map, verplicht): de aanvaarde antwoorden per id van een open plek, in een van deze vormen:
  - één waarde: `pi: "3,14"`;
  - een lijst: `capital: [Brussels, Bruxelles]`;
  - een map per taal, met telkens een waarde of een lijst: `river: { en: Scheldt, nl: Schelde }`;
  - een object met `accept` (een van de vormen hierboven) en `case_sensitive` (`true` of `false`) voor die open plek.
- **`grading.case_sensitive`** (boolean, optioneel): of hoofdletters belangrijk zijn in alle open plekken. Standaard is dit `false`. De `case_sensitive` van een afzonderlijke open plek krijgt voorrang.

De beoordeling geeft gedeeltelijke punten: de vraag levert `points × juiste open plekken / open plekken` op, afgerond op `0.01`. Ze is enkel `Correct` als elke open plek juist is. Anders is ze `Fout`, maar behoudt ze die score. Zodra minstens één open plek ingevuld is, telt een lege open plek als fout. Als elke open plek leeg is, is de vraag onbeantwoord, waardoor de oplossing `Onvolledig` wordt. Bij 3 open plekken waarvan er 2 juist zijn, geeft `points: 3` 2 op 3 punten, en de standaard van 1 punt geeft 0.67. Stel `points` in op het aantal open plekken om elke juiste open plek één punt waard te maken. De student krijgt nooit te zien welke open plekken juist zijn.

Spaties vooraan en achteraan worden genegeerd, en meerdere spaties na elkaar tellen als één. Dodona vergelijkt tekens na Unicode-normalisatie, dus superscript en subscript tellen als gewone tekens: `m²` komt overeen met `m2`, `H₂O` met `H2O` en `2³` met `23`. Gebruik dus geen exponent als aanvaard antwoord als de gewone cijfers fout moeten zijn.

::: warning Zet antwoorden die op getallen lijken tussen aanhalingstekens
Zet aanvaarde antwoorden en woorden van de woordenbank die op getallen lijken tussen aanhalingstekens. YAML leest `3,14` als 314, `012` als 10, `12:30` als 45000, `3.10` als 3.1 en `[3,14]` als twee antwoorden (3 en 14), en Dodona waarschuwt je niet. Een getal wordt als tekst vergeleken, dus `1989` zonder aanhalingstekens werkt. Gebruik bij twijfel aanhalingstekens. Ook woorden zoals `yes`, `no`, `true` en `false`, en datums, hebben ze nodig: zonder aanhalingstekens is de oefening ongeldig.
:::

::: warning Id's van open plekken zijn zichtbaar voor studenten
De id's van de open plekken staan in de broncode van de pagina, dus een id mag het antwoord niet zijn of bevatten. <code v-pre>{{brussels}}</code> verraadt het; gebruik <code v-pre>{{capital}}</code>.
:::

Schermlezers benoemen elke open plek, bijvoorbeeld "Open plek 1 van 3". De vraag telt als beantwoord zodra één open plek ingevuld is, maar de teller van beantwoorde vragen in het indienpaneel telt haar pas mee als elke open plek ingevuld is.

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

## Invultabel

`type: fill-in-table`. Een student vult de open plekken in een tabel aan, bijvoorbeeld in een tracetabel of een waarheidstabel.

- **`prompt`** (tekst, optioneel): de instructie boven de tabel. Zonder prompt benoemt de rij met kolomkoppen de vraag.
- **`columns`** (lijst, verplicht, minstens 1): de kolomkoppen, telkens een getal of een tekst, die een tekst per taal kan zijn.
- **`rows`** (lijst, verplicht, minstens 1): elke rij is een lijst met één cel per kolom. Een cel is een gegeven tekst of getal, of een open plek die je schrijft als `{ blank: id }`. Een gegeven tekst kan een tekst per taal zijn, en een lege gegeven cel schrijf je als `''`. De id van een open plek volgt hetzelfde patroon als widget-id's en komt maar in één cel voor.
- **`grading.blanks`** (map, verplicht) en **`grading.case_sensitive`** (boolean, optioneel): precies zoals bij de [invultekst](#invultekst).

De teksten in de tabel zijn platte tekst: Markdown en HTML worden niet omgezet, wiskundige formules worden wel opgemaakt. Er is geen woordenbank: elke open plek is een tekstveld.

Dodona vergelijkt de antwoorden en geeft gedeeltelijke punten zoals bij de [invultekst](#invultekst). Stel `points` in op het aantal open plekken om elke juiste open plek één punt waard te maken.

::: warning Zet True, False en waarden die op getallen lijken tussen aanhalingstekens
De regels over aanhalingstekens bij aanvaarde antwoorden van de [invultekst](#invultekst) gelden hier ook, en ook voor gegeven cellen en kolomkoppen:

- `True`, `False`, `yes`, `no`, `~` en datums zonder aanhalingstekens maken de oefening ongeldig. Dat geldt ook voor een lege cel tussen komma's (schrijf `''`) en voor een tekst die met `!` begint, zoals `!A`.
- Dodona toont `012` als 10, `12:30` als 45000 en `3.10` als 3.1, zonder waarschuwing.
- In een rij tussen vierkante haken telt `3,14` als twee cellen, 3 en 14.
- Ook een tekst met vierkante haken of accolades, zoals `a[i]` of `$$x^{2}$$`, heeft aanhalingstekens nodig. Zet een formule met een backslash tussen enkele aanhalingstekens, zoals `'$$\neg A$$'`: tussen dubbele aanhalingstekens verandert YAML de backslash, vaak zonder waarschuwing.
:::

De id's van de open plekken staan in de broncode van de pagina, net als bij de [invultekst](#invultekst): een id zoals `i-is-2` verraadt het antwoord.

Studenten zien een tabel met een tekstveld op elke open plek. Op een smal scherm kunnen ze een brede tabel opzij scrollen. Schermlezers benoemen elk veld met de kolomkop en het rijnummer, bijvoorbeeld "totaal, rij 2", dus geef elke kolom een kop. De vraag telt als beantwoord op dezelfde manier als een [invultekst](#invultekst).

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

## Parsons-probleem

`type: parsons`. Een student bouwt een programma uit blokken code door ze in de juiste volgorde te zetten en te laten inspringen. Dit is ook bekend als een Parsons-puzzel.

- **`prompt`** (tekst, verplicht): de vraag.
- **`language`** (verplicht): de programmeertaal van de code, bijvoorbeeld `python`, gebruikt om de code te kleuren. Het is gewone tekst, dezelfde voor alle talen van de pagina. Kent Dodona de taal niet, dan wordt de code zonder kleuren getoond. De validatie meldt dit niet.
- **`grading.solution`** (verplicht): het volledige programma, in de juiste volgorde en met de juiste inspringing, als een YAML-blok met `|`.
- **`grading.distractors`** (optioneel): extra blokken die niet in het programma thuishoren (afleiders), op dezelfde manier geschreven. Hun inspringing wordt genegeerd, maar laat de eerste regel niet verder inspringen dan een latere: dan is het bestand geen geldige YAML.

Er is geen veld `shuffle`, en je geeft de blokken geen id's.

Dodona splitst elk van de twee velden van `grading` apart in blokken:

- Zonder regel `---` is elke niet-lege regel een blok, ook een commentaarregel.
- Met een of meer regels `---` scheiden die regels de blokken, zodat een blok meerdere regels kan bevatten. Zo'n blok verplaats je als geheel, en de regels behouden hun inspringing tegenover elkaar. Je hebt dan in dat veld tussen elke twee blokken een `---` nodig.

Eén niveau inspringen is vier spaties, ook bij een taal die er gewoonlijk twee gebruikt; een tab telt als vier spaties. Er zijn hoogstens 20 niveaus.

::: warning Laat de scheidingsregels inspringen
Laat een regel `---` even ver inspringen als de code errond. Aan het begin van de regel sluit `---` het YAML-document af, en Dodona negeert dan de rest van het bestand, vaak zonder waarschuwing.
:::

De beoordeling is alles of niets: het programma van de student verdient de `points` van de vraag enkel met dezelfde blokken in dezelfde volgorde en met dezelfde inspringing als in `grading.solution`, anders is de score 0. De student krijgt nooit te zien welke regel fout is.

- Er is maar één juiste volgorde. Kunnen twee regels van plaats wisselen zonder dat het programma verandert, zet ze dan samen in één blok: een student die ze omwisselt, krijgt geen punten.
- Twee blokken met dezelfde code zijn onderling verwisselbaar.
- De beoordeling vergelijkt volledige blokken: twee afleiders van één regel die samen gelijk zijn aan een blok van twee regels, tellen niet als dat blok. Gebruik de regels van een blok met meerdere regels dus niet als aparte afleiders.

Anders dan bij de andere types wordt de code van alle blokken, ook die van de afleiders, met de pagina meegestuurd. De volgorde en de inspringing worden niet meegestuurd, en ook niet welke blokken afleiders zijn.

Studenten zien twee lijsten, `Blokken` en `Jouw programma`. Dodona toont de blokken zonder inspringing, in een volgorde die het berekent zoals bij een [volgordevraag](#volgordevraag), dezelfde voor elke student en elke taal. Met een knop voegen ze een blok toe aan het einde van het programma. Daar heeft elk blok knoppen om het omhoog of omlaag te verplaatsen, het minder of meer te laten inspringen en het te verwijderen. Met het toetsenbord werkt het zo:

- Met `Tab` gaan ze naar een blok.
- `Enter` of `Spatie` op een blok bij `Blokken` voegt het toe aan het programma en pakt het op. Op een blok dat al in het programma staat, pakt de toets het enkel op.
- Daarna verplaatsen de pijltjes omhoog en omlaag het blok, en wijzigen links en rechts de inspringing. `Delete` of `Backspace` zet het terug bij de blokken, en `Enter`, `Spatie` of `Escape` zet het neer.

Schermlezers kondigen elke wijziging aan. De vraag telt als onbeantwoord zolang het programma leeg is.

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

## Logische schakeling

`type: logic-circuit`. Een student bouwt een schakeling met logische poorten. Zo'n schakeling is ook bekend als een digitale schakeling. Dodona simuleert de schakeling om het antwoord te beoordelen.

- **`prompt`** (tekst, verplicht): de vraag.
- **`inputs`** en **`outputs`** (lijsten, verplicht, telkens minstens 1 en hoogstens 6 namen): de namen van de ingangen en uitgangen van de schakeling. Ze volgen hetzelfde patroon als widget-id's, en Dodona maakt een onderscheid tussen hoofdletters en kleine letters (`A` is niet `a`). Een naam mag maar één keer voorkomen in de twee lijsten samen, en mag niet de naam van een operator zijn (`and`, `Or`, ...).
- **`gates`** (lijst, verplicht, minstens 1): de poorten die je aanbiedt, in kleine letters en elk hoogstens één keer: `and`, `or`, `not`, `nand`, `nor`, `xor`, `xnor`. De knoppen om een poort toe te voegen, staan in de volgorde van deze lijst. NOT heeft één ingang, elke andere poort heeft er precies twee. De constanten 0 en 1 zijn niet beschikbaar.
- **`gate_names`** (boolean, optioneel, standaard `true`): met `false` tonen de knoppen enkel de vorm van een poort, en heten de poorten in de schakeling "Poort 1", "Poort 2" enzovoort in plaats van "AND 1". Bied in dat geval meer soorten poorten aan dan nodig, anders verraden de knoppen welke poorten studenten moeten gebruiken. De vormen zijn altijd zichtbaar, dus je kunt met deze vraag niet testen of studenten ze kunnen tekenen.
- **`grading.outputs`** (map, verplicht): een formule voor elke uitgang, bijvoorbeeld `Q: A and not (B or C)`.
- **`grading.max_gates`** (geheel getal, optioneel, minstens `1` en hoogstens `50`): hoeveel poorten een juiste schakeling hoogstens mag hebben.

In een formule zijn de namen van de zeven poorten hierboven de operatoren, in hoofdletters of kleine letters. Dodona heeft eigen regels voor hun voorrang:

- NOT heeft altijd voorrang, en AND heeft voorrang op OR: `not A and B or C` betekent `((not A) and B) or C`.
- Elke andere combinatie van verschillende operatoren heeft haakjes nodig: de validatie meldt `A xor B and C`.
- AND, OR en XOR mag je herhalen zonder haakjes: `A xor B xor C`.
- Een herhaalde NAND, NOR of XNOR heeft haakjes nodig: `(A nand B) nand C`. Zonder haakjes zou je `A nand B nand C` ook kunnen lezen als één NAND-poort met drie ingangen, en dat geeft een ander resultaat.

In andere notaties kunnen de regels anders zijn: in VHDL heeft bijvoorbeeld ook `A and B or C` haakjes nodig.

::: warning Schrijf operatoren als woorden
De validatie meldt symbolen zoals `!`, `&` en `+`, met één uitzondering: een `!` met een spatie erachter aan het begin van een formule. YAML laat dat teken weg, waardoor Dodona `Q: ! A and B` leest als `A and B`, zonder waarschuwing.
:::

De beoordeling is alles of niets. Dodona vergelijkt de waarheidstabel van de schakeling met die van de formules. Zijn de tabellen gelijk, dan verdient de schakeling de `points` van de vraag, hoe ze ook gebouwd is. Een uitgang die niet volledig verbonden is, telt als fout.

Gebruik `max_gates` als het aantal poorten van de schakeling meetelt. Studenten zien deze limiet niet, dus zeg in de prompt dat het aantal meetelt. Poorten waar geen enkele uitgang van afhangt, rechtstreeks of via andere poorten, worden niet geteld. Een schakeling die werkt maar te veel poorten heeft, is `Fout` met 0 punten, en de student ziet de melding "Je schakeling werkt, maar het kan met minder poorten." Zonder `max_gates` maakt het aantal niet uit, maar een schakeling bevat nooit meer dan 50 poorten.

Studenten krijgen nooit te zien welke uitgang of poort fout is.

::: warning Los de vraag zelf op
Dodona controleert niet of je met de aangeboden poorten en binnen `max_gates` een juiste schakeling kunt bouwen. Los de vraag dus zelf eens op in de voorvertoning.
:::

Studenten zien een knop voor elke aangeboden poort, een tekening van de schakeling en daaronder de lijst `Verbindingen`. Daar staat een keuzelijst voor elke ingang van een poort en elke uitgang van de schakeling, waarin studenten kiezen waar de waarde vandaan komt. Met de muis kunnen ze ook twee punten in de tekening verbinden door erop te klikken. Met het toetsenbord kunnen ze alles doen via de knoppen en de keuzelijsten.

Dodona plaatst de poorten in de tekening, dus studenten verslepen ze niet. Een schakeling kan geen lus bevatten: in de keuzelijsten zijn de keuzes die een lus zouden maken, uitgeschakeld. Dodona tekent de poorten met de gebogen symbolen (Amerikaans, ANSI), niet met de rechthoekige. Schermlezers kondigen elke toegevoegde of verwijderde poort aan. Met `gate_names: false` lezen ze bij de knoppen en in de lijst de vorm van elke poort in woorden voor.

De vraag telt als beantwoord zodra de schakeling een poort of een verbonden uitgang heeft, maar de teller van beantwoorde vragen in het indienpaneel telt haar pas mee als elke uitgang een waarde krijgt.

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

## Antwoorden controleren

Elke automatisch beoordeelde vraag heeft een knop `Controleer`, open vragen niet. Wie niet kan indienen, zoals een bezoeker, ziet die knop niet.

`Controleer` dient alle antwoorden in, net als `Indienen` in het indienpaneel. Het enige verschil is welke oordelen de student te zien krijgt:

- `Controleer` toont van de gecontroleerde vraag het oordeel (`Correct` of `Fout`), de punten en eventuele feedback, of `Niet beantwoord` als er geen antwoord is. Vragen die eerder gecontroleerd werden, behouden hun oordeel zolang hun antwoord niet verandert. De andere vragen tonen geen oordeel.
- `Indienen` toont het oordeel van elke automatisch beoordeelde vraag.

Een oordeel staat onder de vraag en in de lijst met antwoorden in het indienpaneel. `Op deze pagina` toont een vinkje bij `Correct` en een kruisje bij `Fout`. Als de student een antwoord wijzigt, verdwijnt het oordeel tot de student die vraag opnieuw controleert of op `Indienen` klikt.

Na het herladen van de pagina of bij een later bezoek krijgen ongewijzigde antwoorden het oordeel van de laatste oplossing terug. Dat gebeurt niet als je het widgetbestand van de vraag sindsdien aanpaste, of als de pagina nu in een andere taal staat dan bij het indienen.

In de indiengeschiedenis en op de pagina van een oplossing zien studenten alle antwoorden, maar enkel een oordeel bij de vragen die er meteen na het indienen een toonden. Na een hertest is dat het nieuwe oordeel. Een cursusbeheerder die de oplossing van een student opent, ziet elk oordeel.

Tussen twee oplossingen van een student moeten minstens 5 seconden zitten, ook als er een van `Controleer` komt. Klikt de student sneller op `Controleer`, dan wordt er niets ingediend en verschijnt een melding om even te wachten.

## Een oplossing beoordelen

Elke oplossing bevat de antwoorden op alle vragen van de pagina. Haar status is de eerste regel die van toepassing is:

1. Een vraag heeft geen antwoord: `Onvolledig`.
2. Een automatisch beoordeeld antwoord is fout: `Fout`.
3. Minstens één antwoord is beoordeeld en geen enkel is fout: `Correct`.
4. Anders (alle vragen zijn beantwoord, maar geen enkele is beoordeeld, bijvoorbeeld een pagina met enkel open vragen): `Ingediend`.

Ook een oplossing via `Controleer` krijgt deze status voor de hele pagina. Die kan dus `Onvolledig` of `Fout` zijn terwijl de gecontroleerde vraag juist is.

De score is de som van de scores die elke automatisch beoordeelde vraag toekent. De maximumscore telt enkel automatisch beoordeelde vragen. Als geen enkele vraag automatisch beoordeeld wordt, zijn de score en de maximumscore leeg.

### Vragen aanpassen nadat studenten hebben ingediend

::: warning Hertesten beoordeelt elk antwoord opnieuw
Wanneer je een oplossing hertest, wordt elk bewaard antwoord opnieuw beoordeeld aan de hand van de huidige widgetbestanden. De antwoorden zelf worden nooit herschreven.

- Een vraag die na het indienen toegevoegd is, telt als onbeantwoord, waardoor de oplossing `Onvolledig` wordt. Hetzelfde geldt voor een antwoord dat niet meer bij zijn vraag past, bijvoorbeeld een antwoord dat een optie selecteert die je verwijderd hebt, een volgorde van voor je een item toevoegde, of een Parsons-programma met een blok dat je aangepast of verwijderd hebt. Een open plek die je aan een invultekst of invultabel toevoegt, telt als leeg, waardoor een antwoord dat `Correct` was `Fout` wordt, met gedeeltelijke punten. Een uitgang die je aan een logische schakeling toevoegt, telt als niet verbonden, waardoor een antwoord dat `Correct` was `Fout` wordt, met 0 punten.
- Een vraag die verwijderd is valt weg uit het resultaat.

Een foute aanpassing gevolgd door hertesten verandert dus de resultaten. Draai de commit terug en hertest opnieuw om ze te herstellen.
:::

## Validatie

Dodona controleert de widgets van een oefening zoals die van elke activiteit (zie [Validatie](/nl/references/exercise-description/widgets#validatie)). In een oefening maakt elk probleem de oefening ongeldig, en de mail zegt: "Studenten kunnen deze samengestelde oefening niet gebruiken tot deze problemen opgelost zijn."

Een oefening krijgt ook deze controles, per taal van de beschrijving:

- een HTML-beschrijving;
- een tekstmap in de `text` van een optie of in `grading.feedback` waarin een taal van de beschrijving ontbreekt;
- een id in `grading.correct` of een sleutel van `grading.feedback` die geen optie is, of twee opties met dezelfde id;
- bij een volgordevraag: `grading.order` noemt een item dat niet bestaat, vermeldt niet elk item of vermeldt een item meer dan eens; twee items hebben dezelfde id; in de `text` van een item ontbreekt een taal van de beschrijving;
- bij een invultekst: de tekst heeft geen open plekken, of een open plek komt er meer dan eens in voor; de teksten van de talen bevatten niet dezelfde open plekken; een open plek heeft geen aanvaarde antwoorden in `grading.blanks`, of `grading.blanks` heeft antwoorden voor een open plek die niet bestaat; de woordenbank van een taal bevat geen enkel aanvaard antwoord van een open plek; in een tekst, woordenbank of map van antwoorden ontbreekt een taal van de beschrijving;
- bij een invultabel: de tabel heeft geen open plekken; dezelfde open plek staat in meer dan één cel; een rij heeft een ander aantal cellen dan er kolommen zijn; een open plek heeft geen aanvaarde antwoorden in `grading.blanks`, of `grading.blanks` heeft antwoorden voor een open plek die niet bestaat; in een kolomkop, cel of map van antwoorden ontbreekt een taal van de beschrijving;
- bij een Parsons-probleem: `grading.solution` heeft minder dan twee blokken; de inspringing van een blok is geen veelvoud van vier spaties; een blok springt meer dan 20 niveaus in;
- bij een logische schakeling: een naam komt meer dan eens voor in `inputs` en `outputs` samen, of is de naam van een operator; een uitgang heeft geen formule in `grading.outputs`, of `grading.outputs` heeft een formule voor een uitgang die niet bestaat; een formule is niet leesbaar, stopt te vroeg of heeft haakjes nodig; in de `prompt` ontbreekt een taal van de beschrijving;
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
