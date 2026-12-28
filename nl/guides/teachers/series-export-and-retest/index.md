---
title: "Oplossingen exporteren en hertesten"
description: "Tutorial: oplossingen van een oefeningenreeks exporteren en hertesten"
order: 7
---

# Oplossingen exporteren en hertesten

Het [reeks-menu](../exercise-series-management/#het-reeks-menu) bevat twee acties die werken op alle oplossingen van een reeks: ze exporteren als zip-bestand en ze hertesten.
Op deze pagina overlopen we ze allebei.

## Oefeningenreeks oplossingen exporteren

In het actiemenu van een reeks kan je als lesgever kiezen om de ingezonden code van je studenten te exporteren als een zip-bestand, of enkel een samenvatting van hun oplossingen als csv-bestand. De code is bijvoorbeeld handig als je liever op papier verbetert en ze wil afdrukken.

![Onderste balk van de reekskaart met het geopende actiemenu en de rij Oplossingen van studenten exporteren](./series-export-action-nl.png)

Dit brengt je naar een exporteerpagina waar je eerst gevraagd wordt om de oefeningen in de reeks te selecteren waarvan je de inzendingen wenst.

![Exporteerwizard stap 1: tabel met oefeningen om te selecteren, met een selectievakje in de hoofding en de knop Volgende stap](./export-exercise-choice-nl.png)

Als je ze allemaal wenst te downloaden, dan kies je het selectievakje in de hoofding van de tabel. Daarna klik je op `Volgende stap` om verder te gaan.

Vervolgens kan je verschillende opties kiezen die de inhoud van de export beïnvloeden. Bij `Wat moet de export bevatten?` kies je tussen `De code en een samenvatting` (de standaardkeuze), `Enkel de code` en `Enkel de samenvatting`. Je kan ook kiezen of je alle oplossingen of enkel de laatste wil, of er rekening gehouden moet worden met de deadline, of de bestanden per student of per oefening gegroepeerd moeten worden en welke studenten meegerekend moeten worden. De vraag over de groepering verdwijnt als je enkel de samenvatting wil.

![Exporteerwizard stap 2: de vraag wat de export moet bevatten, gevolgd door de andere opties en de knop Start export](./export-options-nl.png)

Klik op `Start export` om de download te starten. Op dat moment worden de ingediende oplossingen gezipt, dit kan even duren. Daarna wordt de download automatisch gestart. Met `Enkel de samenvatting` krijg je in plaats van een zip-bestand één csv-bestand dat naar de reeks genoemd is. Dit gaat sneller, omdat er geen code ingelezen moet worden. De deadline, de indieningsgeschiedenis en de studentenopties bepalen welke rijen erin staan. Wil je een rij voor elke oplossing en niet enkel voor de laatste, antwoord dan op `Wil je de indieningsgeschiedenis downloaden?` met `Ja, alle oplossingen`.

![Exporteerwizard stap 3 met het voortgangsbericht "oplossingen aan het voorbereiden om te downloaden"](./export-started-nl.png)

::: tip Eén export tegelijk

Dodona bereidt per gebruiker één export tegelijk voor, en staat maximaal tien exports per uur toe.
Als je een tweede export start terwijl er nog een wordt voorbereid, dan meldt de exporteerpagina `Je hebt al een export lopen of je hebt het afgelopen uur te veel exports gestart. Probeer het later opnieuw.`
Wacht tot de lopende export klaar is en start daarna de volgende.
:::

## Oplossing hertesten

De actie `Oplossingen hertesten` in het reeks-menu hertest alle oplossingen die cursusgebruikers ingediend hebben voor oefeningen van de oefeningenreeks. Dit kan nuttig zijn als je bijvoorbeeld een aantal testen hebt toegevoegd of aangepast en je de al ingediende oplossingen opnieuw wil testen.

Bij het hertesten van een oplossing worden alle testen opnieuw uitgevoerd zonder dat de oplossing opnieuw moet ingediend worden. Op die manier blijft het originele tijdstip van indienen behouden. Als de configuratie van de oefening aangepast werd sinds de vorige beoordeling van de oplossing, dan kan de status van de oplossing wijzigen door het herevalueren.

Je kan ook een enkele oplossing herevalueren: klik op de herhaalknop in de rechterbovenhoek van de feedbackpagina van een oplossing van een gebruiker.

![Navigatiebalk met het hertest-icoontje, boven de statuskop van een oplossing](./submission-retest-button-nl.png)

::: tip Belangrijk

Bij het herevalueren krijgen oplossingen een lagere prioriteit in de wachtrij dan oplossingen die nieuw ingediend worden. Op die manier ondervindt het beoordelen van oplossingen die gebruikers indienen minimale vertraging, maar kan het herevalueren wel langer duren.

Gebruikers krijgen geen melding van het platform als hun oplossingen geherevalueerd worden. Als je beslist om oplossingen te herevalueren, is het belangrijk om gebruikers te informeren dat er zowel wijzigingen kunnen zijn van de status van oplossingen die ze vroeger ingediend hebben als van hun indienstatus voor oefeningen in de oefeningenreeksen van de cursus.
:::

## Statusoverzicht en evalueren

Wil je een overzicht van de indienstatus van je studenten in plaats van hun code, gebruik dan de actie `Statusoverzicht` die beschreven wordt bij [het reeks-menu](../exercise-series-management/#het-reeks-menu).

Correcte testresultaten zijn geen garantie voor goede code. Daarom biedt Dodona ook ondersteuning om de oplossingen manueel te evalueren en hen van feedback en punten te voorzien. Meer informatie hierover kan je vinden in de handleiding over [taken en toetsen verbeteren](/nl/guides/teachers/grading).
