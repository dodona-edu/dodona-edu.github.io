---
title: "Dodona activeren in Entree Federatie"
description: "Voor beheerders van Nederlandse scholen: Dodona activeren in Mijn Entree Federatie, en welke attributen Dodona ontvangt en waarom."
order: 2
---

# Dodona activeren in Entree Federatie

Deze pagina is bedoeld voor wie [Entree Federatie](https://www.kennisnet.nl/diensten/entree-federatie/) beheert voor een Nederlandse school: vaak de ICT-beheerder of de coördinator toegang. Ze legt uit waarom je school Dodona moet activeren in Mijn Entree Federatie, hoe je dat doet, en welke gegevens Dodona precies ontvangt, zodat je leerlingen en lesgevers zich op Dodona kunnen aanmelden met hun schoolaccount.

Leerlingen en lesgevers hebben niets van deze pagina nodig. Zodra je school Dodona geactiveerd heeft, melden zij zich aan op [dodona.be](https://dodona.be) met de knop `Entree Federatie`.

## Over Dodona

<!--@include: ../../_what-is-dodona.md-->

Dodona wordt ontwikkeld en beheerd door Dodona Learning Technologies BV.

## Waarom je hier terechtkomt

Entree Federatie is de single sign-on van Kennisnet voor het primair onderwijs, het voortgezet onderwijs en het mbo. Dodona is erop aangesloten als dienst, zodat leerlingen en lesgevers zich kunnen aanmelden met het account dat ze al gebruiken voor het inlogplatform van hun school.

Entree Federatie geeft twee soorten gebruikersgegevens door, die Kennisnet [attributen](https://developers.wiki.kennisnet.nl/index.php?title=KNF:Attributen_overzicht_voor_Service_Providers) noemt:

- **Standaard attributen**, zoals een pseudonieme gebruikers-ID, de voornaam en de school, krijgt elke aangesloten dienst.
- **Aanvullende attributen**, zoals de achternaam en het e-mailadres, krijgt een dienst pas nadat de school daar in Mijn Entree Federatie uitdrukkelijk toestemming voor gegeven heeft.

Dodona heeft een paar aanvullende attributen nodig, waaronder de achternaam en het e-mailadres (zie [verder](#welke-attributen-dodona-ontvangt)). Daarom moet je school Dodona eerst activeren. Tot dan houdt Entree Federatie het aanmelden zelf tegen, en zien je gebruikers deze melding in plaats van Dodona:

> Fout - Geen toegang
>
> Jouw school heeft deze dienst niet geactiveerd voor toegang met jouw schoolaccount. Neem contact op met de ICT beheerder van jouw school om toegang te krijgen tot de dienst.

## Dodona activeren

Je activeert Dodona in [Mijn Entree Federatie](https://www.kennisnet.nl/diensten/entree-federatie/mijn-entree-federatie/), de selfserviceomgeving waar scholen beheren welke diensten ze gebruiken en welke gegevens die diensten krijgen.

### Voor je begint

Om je aan te melden bij Mijn Entree Federatie heb je het volgende nodig:

- je moet geregistreerd zijn als beheerder van Entree Federatie voor je school. Heeft je school nog geen beheerder, neem dan contact op met Kennisnet via [support@kennisnet.nl](mailto:support@kennisnet.nl). Een bestaande beheerder kan in Mijn Entree Federatie andere beheerders toevoegen.
- een [eHerkenning](https://www.eherkenning.nl/)-middel op betrouwbaarheidsniveau EH3 of hoger, met een machtiging voor Kennisnet (`Ondertekenen` of `Beheren`).

Volgens Kennisnet heeft de beheerder geen technische kennis nodig, maar wel wat basiskennis van privacywetgeving, en weet die welke leermiddelen de school gebruikt. De [veelgestelde vragen](https://support.kennisnet.org/display/FAQ/Federatie+FAQ) van Kennisnet beantwoorden vragen over deze rol.

### De dienst activeren

1. Meld je aan op [mef.entree.kennisnet.nl](https://mef.entree.kennisnet.nl/) met eHerkenning.
2. Klik op `Diensten activeren`.
3. Zoek naar `Dodona`. Dat is de dienst die je ook in de [catalogus van Entree Federatie](https://catalogus.entree.kennisnet.nl/details/6af5d19288439fd82ba1d179) terugvindt.
4. Zet het schuifje naast Dodona aan en accepteer de voorwaarden.

Via `meer details` zie je welke gegevens Dodona ontvangt voor je de dienst activeert. Die lijst hoort overeen te komen met de [tabellen hieronder](#welke-attributen-dodona-ontvangt).

Na de activering kunnen je gebruikers zich met Entree Federatie aanmelden op Dodona. Deactiveer je Dodona later opnieuw, dan houdt Entree Federatie hun aanmelding tegen, zoals beschreven in de [documentatie van Kennisnet](https://developers.wiki.kennisnet.nl/index.php?title=KNF:Diensten_blokkeren).

## Welke attributen Dodona ontvangt

Dodona meldt gebruikers aan via Entree Federatie met OpenID Connect, en leest enkel de attributen uit de tabellen hieronder. Dodona ziet nooit de wachtwoorden van je gebruikers: die melden zich aan op de pagina's van Entree Federatie en van je inlogplatform.

### Standaard attributen

Deze geeft Entree Federatie door aan elke dienst.

| Attribuut | Wat Dodona ermee doet | Nu in gebruik? |
| --- | --- | --- |
| `uid` | Een terugkerende gebruiker herkennen. Dit is een versleutelde identificatie, niet de inlognaam zelf. | Ja |
| `givenName` | Voornaam in het Dodona-profiel. | Ja |
| `nlEduPersonHomeOrganizationId` | Het BRIN-nummer van je school, om het account aan je school in Dodona te koppelen. | Ja |
| `nlEduPersonHomeOrganization` | De naam van je school, zoals Dodona die toont. | Ja |
| `eduPersonAffiliation` | De rol van de gebruiker: leerling, lesgever of ander personeel. | Nog niet |

### Aanvullende attributen

Deze geeft Entree Federatie pas door nadat je school Dodona geactiveerd heeft.

| Attribuut | Wat Dodona ermee doet | Nu in gebruik? |
| --- | --- | --- |
| `sn` | Achternaam in het Dodona-profiel. | Ja |
| `nlEduPersonTussenvoegsels` | Tussenvoegsels ("van", "de"), vóór de achternaam geplaatst. | Ja |
| `mail` | E-mailadres in het Dodona-profiel. Dodona gebruikt het ook om iemand te herkennen die zich al eerder op een andere manier op Dodona aanmeldde bij je school, bijvoorbeeld met Microsoft. | Ja |
| `nlEduPersonRealId` | De onversleutelde versie van `uid`, bewaard als gebruikersnaam in Dodona. Daarmee kunnen we de koppeling met een bestaand Dodona-account herstellen als de `uid` van een gebruiker ooit zou veranderen. | Bewaard |
| `nlEduPersonHomeOrganizationBranchId` | Het vestigingsnummer (BRIN 6) van de schoollocatie van de gebruiker. | Nog niet |
| `digiDeliveryId` | Het digitale afleveradres van de ECK-keten, gebruikt wanneer licenties via een educatieve distributeur besteld worden. | Nog niet |

::: tip Waarom Dodona nu al attributen vraagt die het nog niet gebruikt

Wanneer een dienst later een attribuut toevoegt, moet elke school die dienst opnieuw activeren. Om je die extra ronde te besparen, vroegen we de attributen die we in de toekomst mogelijk nodig hebben meteen aan:

- `eduPersonAffiliation`: om lesgevers automatisch lesgeversrechten te geven in Dodona, in plaats van op aanvraag.
- `nlEduPersonHomeOrganizationBranchId`: om de locaties van één school uit elkaar te houden, als een school dat wil.
- `digiDeliveryId`: voor het geval Dodona-licenties ooit via een educatieve distributeur besteld worden.

Zolang Dodona deze attributen niet gebruikt, bewaart het ze niet bij het account van de gebruiker. Verandert dat, dan passen we deze pagina aan.
:::

Dodona vraagt geen van de andere attributen die Entree Federatie aanbiedt, zoals de geboortedatum, de klas, het ECK iD of de opleiding.

Wat Dodona doet met persoonsgegevens, staat in ons [gegevensbeleid](https://dodona.be/nl/data/). Dodona heeft zich aangesloten bij het Convenant Digitale Onderwijsmiddelen en Privacy: de bijbehorende verwerkersovereenkomst vind je in sectie 4 van onze [privacyverklaring](https://dodona.be/nl/privacy/).

## Als je school Dodona al gebruikt

Bij de eerste aanmelding via Entree Federatie vanuit je school maakt Dodona een nieuwe instelling aan, op basis van het BRIN-nummer. Melden je leerlingen en lesgevers zich al op een andere manier aan op Dodona, bijvoorbeeld met Microsoft, dan is dat in Dodona een aparte instelling, en Dodona koppelt de twee niet automatisch.

Je school kan beide aanmeldmethodes naast elkaar gebruiken, maar dan moeten wij de twee instellingen eerst manueel koppelen. Neem contact met ons op via het [contactformulier](https://dodona.be/nl/contact) voor je leerlingen zich met Entree Federatie beginnen aan te melden, zodat we dat op tijd kunnen doen. Zodra beide aanmeldmethodes bij dezelfde instelling horen, herkent Dodona een bestaande gebruiker aan het e-mailadres. De eerste keer dat die zich met Entree Federatie aanmeldt, vraagt Dodona om nog één keer aan te melden met de vorige methode, en koppelt het daarna beide aan hetzelfde account, met alle cursussen en oplossingen.

## Rechtstreeks naar Dodona linken

Om Dodona te openen vanuit je elektronische leeromgeving of vanuit een link in Magister of Somtoday, gebruik je dit adres:

```
https://dodona.be/users/auth/entree
```

Het slaat de aanmeldpagina van Dodona over en stuurt je gebruikers meteen door naar Entree Federatie.

Je kan ook de schoolkeuze van Entree Federatie overslaan door de parameter `login_hint` toe te voegen, met de entity ID van het inlogplatform van je school:

```
https://dodona.be/users/auth/entree?login_hint={entity ID}
```

Entree Federatie publiceert de entity ID's van alle aangesloten scholen in een [openbare lijst](https://engine.entree.kennisnet.nl/sso/wayfsearch) (een JSON-bestand): zoek daarin het BRIN-nummer van je school op en gebruik de waarde `entity_id` onder `idp`. Vergeet die niet te URL-encoderen.

## Nog vragen?

Voor vragen over Entree Federatie zelf, zoals beheerder worden, eHerkenning of Mijn Entree Federatie, neem je contact op met Kennisnet via [support@kennisnet.nl](mailto:support@kennisnet.nl) of 0800 321 22 33, of kijk je bij hun [veelgestelde vragen](https://support.kennisnet.org/display/FAQ/Federatie+FAQ).

Blijft het aanmelden op Dodona mislukken nadat je de dienst geactiveerd hebt, of heb je iets nodig dat hier niet staat? Gebruik dan het contactformulier op [dodona.be/nl/contact](https://dodona.be/nl/contact). We helpen je graag verder, en alle opmerkingen en suggesties zijn meer dan welkom.

Voor algemene vragen over accounts op Dodona kan je terecht bij de [FAQ over accounts en instellingen](/nl/faq/accounts/).
