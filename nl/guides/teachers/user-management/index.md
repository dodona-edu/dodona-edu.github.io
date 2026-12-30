---
title: "Gebruikersbeheer"
description: "Tutorial: gebruikersbeheer"
order: 4
---

# Gebruikersbeheer

Op deze pagina vind je alle informatie over gebruikersbeheer op Dodona.

Als cursusbeheerder krijg je toegang tot de lijst van alle geregistreerde gebruikers in je cursus.
Dit overzicht bereik je door te klikken op het gebruikersicoontje in de navigatiebalk bovenaan de cursuspagina.
Hierin zie je alle gebruikers die ooit voor de cursus geregistreerd geweest zijn of die ooit een registratieverzoek voor de cursus ingediend hebben.
Je kunt hun cursusoverzichtspagina bekijken, hun oplossingen bekijken, hun registratiestatus aanpassen en hun beheersrechten wijzigen.
De beheersrechten geven aan wat een gebruiker mag doen binnenin een cursus.
Voor meer informatie hierover, zie de handleiding over [cursusbeheer](../course-management/).

## Gebruikersoverzicht

Als lesgever navigeer je naar het gebruikersoverzicht van je cursus door naar je cursus te navigeren en vervolgens op `Geregistreerde gebruikers` te klikken in de cursusbeschrijving.
Je kan ook op het gebruikersicoontje klikken in de navigatiebalk.

![Navigatiebalk van de cursus met het gebruikersicoontje, boven de cursuskaart met de statistiek "Geregistreerde gebruikers"](./course-nav-users-nl.png)

Het gebruikersoverzicht lijst de naam, het e-mailadres en de onderwijsinstelling van alle cursusgebruikers op, samen met hun [voortgang](#voortgangsstatus) en hun [labels](#labels).
Voor de naam van elke lesgever en beheerder staat een icoontje dat correspondeert met de beheersrechten die aan de gebruiker toegewezen werden.
Met de knop `Gebruikerslijst downloaden` boven de tabel kan je de gebruikerslijst downloaden als CSV-bestand.

![Gebruikersoverzicht met naam, e-mailadres, onderwijsinstelling, voortgang en labels van elke cursusgebruiker, met de knoppen Gebruikerslijst downloaden en Alle labels bewerken erboven](./users-overview-nl.png)

### Gebruiker zoeken

Gebruik de zoekbalk bovenaan het gebruikersoverzicht om te zoeken naar specifieke gebruikers op basis van een gebruikersnaam, een naam of een e-mailadres.
Met de dropdowns `Gebruikerslabels` en `Onderwijsinstelling` onder de zoekbalk kan je de lijst filteren op gebruikerslabel of onderwijsinstelling.
Verschillende filters kunnen tegelijkertijd actief zijn.

![Gebruikersoverzicht gefilterd op een gebruikerslabel en een onderwijsinstelling, met twee actieve filterchips boven de tabel](./users-filtered-nl.png)

### Voortgangsstatus

De voortgangsstatus van een gebruiker wordt weergegeven door een vooruitgangsbalkje.
Het groen-ingekleurde deel stelt het aandeel oefeningen in de cursus voor waarvoor de gebruiker een **correcte** oplossing heeft ingediend.
Het rode gedeelte stelt het aandeel oefeningen voor waar de gebruiker reeds oplossingen voor heeft ingediend, maar nog **niet correct** heeft opgelost.
Het grijze gedeelte stelt de oefeningen voor waar de gebruiker nog **niet aan begonnen** is.

![Tooltip op een voortgangsbalkje dat toont hoeveel oefeningen een student begonnen en hoeveel die opgelost heeft](./user-progress-tooltip-nl.png)

### Labels

Je kan labels toekennen aan cursusgebruikers, bijvoorbeeld om ze te groeperen per klas.
De labels van elke gebruiker staan in de kolom `Labels` van het gebruikersoverzicht, en je kan erop filteren met de dropdown `Gebruikerslabels`.
Om de labels van één gebruiker aan te passen, open je diens cursusoverzichtspagina en klik je op `Labels bewerken`.
Om de labels van veel gebruikers tegelijk aan te passen, klik je op `Alle labels bewerken` boven het gebruikersoverzicht: je downloadt de gebruikerslijst als CSV-bestand, past de kolom met labels aan (meerdere labels scheid je met puntkomma's) en laadt het aangepaste bestand terug op.

### Cursusbeheerders aanduiden

Elke cursus heeft minstens 1 cursusbeheerder.
Als cursusbeheerder kan je zelf andere ingeschreven gebruikers promoveren tot cursusbeheerder.
Dit doe je door naast die gebruiker op de knop `Promoveren tot cursusbeheerder` (een icoontje van een afstudeerhoed) te klikken.
Op dezelfde manier kan je een cursusbeheerder degraderen met de knop `Degraderen tot student`.

![Knoppen Promoveren tot cursusbeheerder en Degraderen tot student naast twee gebruikers in het overzicht](./users-edit-permissions-nl.png)

Je kan de cursusbeheerders herkennen aan het icoontje in de linkermarge.

![Afstudeerhoed-icoontje in de linkermarge van het gebruikersoverzicht, bij een cursusbeheerder](./users-admin-icon-nl.png)

::: tip Belangrijk

Een cursusbeheerder die zich uitschrijft uit een cursus verliest zijn status van cursusbeheerder.
Je kan ook steeds jezelf degraderen tot student.

Om ervoor te zorgen dat een cursus altijd minstens één cursusbeheerder heeft, kan de laatste cursusbeheerder zich niet uitschrijven en kan hij zichzelf ook niet degraderen tot student.

Na het aanmaken van een cursus kan een lesgever zich uitschrijven als hij minstens 1 andere cursusbeheerder heeft aangeduid.
Hij kan door andere cursusbeheerders ook gedegradeerd worden tot cursusgebruiker zonder beheersrechten voor de cursus.
:::

### Registratieverzoeken afhandelen

Afhankelijk van de ingestelde [registratieprocedure](../creating-a-course/#cursuseigenschappen) van een cursus zal je bij de gebruikerslijst meerdere tabbladen zien.
Elke tab biedt andere acties aan om de registratiestatus van de bijhorende gebruiker aan te passen.

* `Geregistreerd`: alle cursusgebruikers die momenteel geregistreerd zijn.
  Door te klikken op de knop `Uitschrijven` (een icoontje van een vuilnisbak) schrijf je de gebruiker uit de cursus.

* `Op de wachtlijst`: alle cursusgebruikers waarvoor er nog een registratieverzoek openstaat dat wacht op afhandeling door een cursusbeheerder.
  Door te klikken op de knop `Toelaten` (een icoontje van een vinkje) keur je het registratieverzoek goed. Afkeuren doe je met de knop `Afwijzen` (een icoontje van een vuilnisbak).
  Met `Iedereen toelaten` en `Iedereen afwijzen` boven de tabel kan je alle openstaande verzoeken in één keer afhandelen.
  Als je de lijst doorzocht of gefilterd hebt, handelen deze knoppen enkel de openstaande verzoeken af die de lijst toont.
  Deze tab is enkel zichtbaar als de cursus werkt met gemodereerde inschrijving.

* `Uitgeschreven`: alle cursusgebruikers die ooit geregistreerd waren, maar die ondertussen uitgeschreven zijn.
  Zo'n gebruiker kan je terug inschrijven voor de cursus door te klikken op de knop `Herinschrijven` (een icoontje van een gebruiker met een plusteken).

## Studenten opvolgen

Om de voortgang van een individuele student op te volgen is er een overzichtspagina per student voorzien.
Je kan deze pagina raadplegen door in het gebruikersoverzicht van een cursus op de naam van een student te klikken.
Op deze pagina krijg je een overzicht van de vooruitgang van een gebruiker binnenin de cursus.
Naast enkele statistieken kan je ook de status voor elke oefening en reeks binnen de cursus voor deze student raadplegen.

![Overzichtspagina per student met indienstatistieken, een punchcard, een heatmap en de status per reeks](./member-overview-nl.png)
