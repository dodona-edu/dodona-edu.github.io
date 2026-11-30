---
title: "Een nieuwe cursus aanmaken"
description: "Tutorial: cursus aanmaken"
order: 2
---

# Een nieuwe cursus aanmaken

:::tip Belangrijk

Je hebt extra rechten nodig om een cursus te kunnen aanmaken. Je kan deze rechten eenvoudig aanvragen door (na inloggen) [dit formulier](https://dodona.be/nl/rights_requests/new) in te vullen. We geven je account dan zo snel mogelijk de nodige toegangsrechten.

:::

Als je de nodige rechten hebt op Dodona, kan je eenvoudig zelf een cursus aanmaken. Dit doe je door op de knop `Maak een nieuwe cursus aan` te klikken in de rechterbovenhoek van het [cursusoverzicht](https://dodona.be/nl/courses). Vanaf de landingspagina bereik je dit overzicht door te klikken op `Blader door alle cursussen op Dodona`.

![Cursusoverzichtspagina met de knop Maak een nieuwe cursus aan rechtsboven](./courses-new-link-nl.png)

Om een nieuwe cursus aan te maken, zijn er twee opties. Ofwel vertrek je vanaf een reeds **bestaande cursus** en kopieer je de inhoud, ofwel maak je een **volledige nieuwe cursus** aan. Kies een van de twee opties om je keuze te maken. Als je er voor kiest om met een lege cursus te beginnen kan je direct naar de [sectie over cursuseigenschappen](#cursuseigenschappen) gaan

![Eerste stap van de pagina voor een nieuwe cursus met de opties Lege cursus en Bestaande cursus](./course-new-options-nl.png)

## Cursus kopiëren

::: tip Snel kopiëren

Als je een bestaande cursus snel wil kopiëren kan dat door onderstaande stappen te volgen.
* Navigeer naar de cursus die je wil kopiëren.
* Klik op de drie verticale puntjes `⋮` rechtsonder de bovenste kaart van de cursus.
* Kies voor `Deze cursus kopiëren`.

![Rechteronderhoek van de cursuskaart met het geopende kebabmenu en de rij Deze cursus kopiëren](./course-fast-copy-nl.png)

:::

Als je gekozen hebt om een bestaande cursus te kopiëren, dan krijg je een lijst van alle zichtbare cursussen op Dodona te zien. Via de zoekbalk kan je filteren om snel de gewenste cursus te vinden. Klik op de naam van een cursus om die in een nieuw tabblad te openen. Zo kan je snel controleren of dit de juiste cursus is. Klik ergens anders in de rij om die cursus te kiezen.

![Lijst van zichtbare cursussen om van te kopiëren, met een zoekbalk, filters en een keuzerondje per rij](./course-new-copy-course-options-nl.png)

Vervolgens moet je aangeven welke elementen van de cursus je wil overnemen. De reeksstructuur inclusief beschrijvingen worden altijd gekopieerd. Je kan dan nog kiezen of je de oefeningen, de deadlines en de cursusbeheerders wil overnemen. Vervolgens kan je er ook voor kiezen om de gekopieerde reeksen standaard allemaal op verborgen te zetten. Dit is zeer handig als je nog niet de volledige cursus wil vrijgeven aan je studenten.

![De eerste twee stappen afgevinkt met hun antwoord eronder, en de opties voor welke elementen over te nemen van de gekozen cursus: oefeningen, deadlines, beheerders en standaardzichtbaarheid van reeksen](./course-new-copy-nl.png)

::: warning Privé-oefeningen zijn nog niet toegelaten in de kopie

Gebruikt de cursus die je kopieert privé-oefeningen, dan kan de kopie die oefeningen nog niet gebruiken: een cursus krijgt pas toegang tot de privé-oefeningen van een repository nadat die cursus toegevoegd is aan de lijst met toegelaten cursussen van die repository. Het kopiëren van een cursus doet dit niet automatisch, ook niet als de oorspronkelijke cursus wel toegelaten was. Op de cursuspagina van de kopie staat zo'n oefening daardoor zonder link, met een oranje waarschuwingsicoontje ernaast.

Ben je zelf beheerder van de repository waar de oefening vandaan komt, dan kan je op dat icoontje klikken om de cursus toe te voegen aan de toegelaten cursussen. Dat geeft in één keer toegang tot alle privé-oefeningen van die repository. Ben je dat niet, neem dan contact op met de beheerder van de repository, of verwijder de oefening uit de cursus. De beheerder kan de cursus ook zelf toevoegen via de `Toegelaten cursussen`-pagina van de repository, met de knop `Cursussen toevoegen`.

:::

:::tip Een nieuw academiejaar
Geef je volgend jaar dezelfde cursus opnieuw? Kopieer dan de cursus van vorig jaar en geef de kopie het nieuwe academiejaar, in plaats van de oude cursus opnieuw te gebruiken. Dodona archiveert cursussen na hun academiejaar, zodat elke groep studenten een eigen cursus houdt met eigen oplossingen en resultaten. In de FAQ lees je [waarom cursussen gearchiveerd worden](/nl/faq/courses/#waarom-is-mijn-cursus-gearchiveerd).
:::

## Cursuseigenschappen

Finaal moet je nog enkele zaken over de cursus zelf, zoals de naam en lesgever, instellen. Deze worden vooraf ingevuld met de waarden van de gekopieerde cursus indien deze optie gekozen werd. Volgende eigenschappen kunnen ingesteld worden.

![Formulier voor een nieuwe cursus met Naam, Lesgevers, Conceptcursus, Academiejaar, Taal en de andere eigenschappen](./course-new-empty-nl.png)

* `Naam`: een naam voor de cursus. Verschillende cursussen kunnen dezelfde naam hebben, maar het is echter aangeraden om cursussen zoveel mogelijk een unieke naam te geven.

* `Lesgevers`: de naam of namen van de lesgevers van de cursus.

* `Conceptcursus`: maakt van de cursus een conceptcursus. Conceptcursussen zijn handig om een cursus voor te bereiden voordat die beschikbaar wordt voor studenten, of als sjabloon om inhoud uit te kopiëren. Twee zaken liggen vast voor een conceptcursus: er kan geen academiejaar ingesteld worden, en de instellingen voor `Vragen` en toegangsrechten kunnen niet aangepast worden. Studenten kunnen een conceptcursus nooit zien.

* `Academiejaar`: het academiejaar waarin de cursus wordt aangeboden.

* `Taal`: de natuurlijke taal waarin de cursus gegeven wordt. Dit kan ingesteld worden op een van de ondersteunde talen (bv. Nederlands, Engels, Frans, ...). Dit is optioneel en helpt gebruikers cursussen te vinden in hun voorkeurstaal. Daarnaast bepaalt de taal van de cursus in welke taal de activiteiten in de cursus getoond worden: als een activiteit een beschrijving heeft in de taal van de cursus, dan zal die beschrijving gebruikt worden.

* `Programmeertaal`: de programmeertaal die in de cursus gebruikt wordt. Dit is optioneel en wordt enkel gebruikt om gebruikers te helpen cursussen te vinden in hun voorkeursprogrammeertaal.

* `Beschrijving`: optioneel stuk dat bovenaan de cursuspagina wordt weergegeven. Voor het opmaken van de beschrijving kan je gebruikmaken van [Markdown](https://en.wikipedia.org/wiki/Markdown). Dodona maakt voor de weergave van Markdown gebruik van [kramdown](https://kramdown.gettalong.org) waardoor heel wat uitbreidingen van de standaard Markdown ondersteund worden. Voor meer uitleg over hoe deze formattering werkt, kan je [hier](/nl/references/exercise-description/) terecht.

* `Vragen`: deze instellingen bepalen of studenten vragen kunnen stellen bij hun code in de cursus, en of er automatisch een conceptantwoord gegenereerd wordt. Het conceptantwoord wordt nooit rechtstreeks aan studenten getoond, jij bepaalt als lesgever of je het gebruikt of niet.

### Toegangsrechten


* `Voor wie is deze cursus zichtbaar`: deze instelling bepaalt of niet-geregistreerde gebruikers de cursus kunnen zien. De volgende waarden kunnen ingesteld worden:

  * `Enkel gebruikers van de ingestelde onderwijsinstelling`: de cursus is enkel toegankelijk voor gebruikers van de ingestelde onderwijsinstelling (zie `Onderwijsinstelling` hierboven) en een directe link (zie volgend item).

  * `Enkel geregistreerde gebruikers`: alleen geregistreerde gebruikers zien de cursus in het publieke cursusoverzicht. Er staat een icoontje bij om hen er op te wijzen dat andere gebruikers de cursus daar niet kunnen zien. Dit icoontje is ook te vinden op de cursuspagina zelf. Enkel geregistreerde gebruikers kunnen naar deze pagina navigeren. Andere gebruikers kunnen zich enkel voor de cursus registreren als ze een rechtstreekse registratielink gebruiken.

* `Geheime link`: bij het aanmaken van een cursus wordt automatisch een geheime link gegenereerd als toegangsmechanisme voor verborgen cursussen. Met deze link kunnen gebruikers die de cursus normaal niet kunnen zien toegang krijgen tot je cursus en zich registreren. Dit kan gebruikt worden om gebruikers van buiten je onderwijsinstelling toegang te geven tot je cursus als die enkel zichtbaar staat voor gebruikers van je onderwijsinstelling. Je vindt deze geheime link op de cursus-bewerkenpagina.

  ![Veld met de geheime link op de cursus-bewerkpagina](./course-hidden-registration-link-nl.png)

  De geheime link heeft dus als voordeel dat gebruikers de cursus niet zelf moeten zoeken in het cursusoverzicht en dat ze meteen een verzoek krijgen om zich voor de cursus te registreren als ze dat nog niet gedaan hadden. Als cursusbeheerder krijg je de verantwoordelijkheid om de geheime link enkel te delen met niet-geregistreerde gebruikers die zich voor een verborgen cursus mogen registreren.

* `Hoe wil je nieuwe registraties goedkeuren`: deze instelling bepaalt hoe gebruikers zich voor de cursus kunnen registreren. Volgende waarden kunnen ingesteld worden:

  * `Open`: Iedereen die de cursus kan zien kan zich registreren (inclusief iedereen die toegang heeft tot de cursus via de geheime link).

  * `Gemodereerd`: Iedereen die de cursus kan zien kan een registratieverzoek indienen, maar ze zijn maar volledig geregistreerd wanneer ze goedgekeurd worden door een cursusbeheerder.

  * `Gesloten`: gebruikers kunnen zich niet zelf voor de cursus registreren.

  ::: tip Belangrijk

  Als je de registratieprocedure aanpast, dan blijven bestaande registraties voor de cursus gelden en blijven registratieverzoeken voor de cursus openstaan. Je moet zelf de bestaande registratiestatus van cursusgebruikers aanpassen.
  :::

Eenmaal alles naar wens is ingesteld klik je op de knop `Cursus aanmaken` om je cursus definitief aan te maken.

Na het aanmaken van de nieuwe cursus navigeer je automatisch naar de cursuspagina, waar je kunt vaststellen dat je automatisch geregistreerd bent als cursusgebruiker en dat je aangeduid bent als cursusbeheerder.

![Cursuspagina net na het aanmaken, met de huidige gebruiker geregistreerd als cursusbeheerder](./course-created-nl.png)
