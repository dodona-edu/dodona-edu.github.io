---
title: API en API tokens
---

# FAQ: API en API tokens

[[toc]]

## Wat is een API token?

Een API token is een unieke identificatiecode waarmee externe applicaties namens jouw account met Dodona kunnen communiceren zonder jouw wachtwoord nodig te hebben. Het fungeert als een authenticatiesleutel die deze applicaties kunnen gebruiken om acties namens jou uit te voeren. Je kunt bijvoorbeeld een API-token gebruiken om de [Dodona-plugin voor JetBrains IDE's](/nl/faq/ide-plugins/#hoe-installeer-ik-de-pycharm-plugin) toegang te geven tot jouw Dodona-account.

## Hoe maak ik een API token aan?

Volg de onderstaande stappen om een API token aan te maken op Dodona:

1. **Ga naar je profielpagina**: Klik op `Mijn profiel` in het gebruikersmenu rechtsboven op de pagina. Je kan ook rechtstreeks naar [dodona.be/profile](https://dodona.be/nl/profile) gaan.
  ![Open gebruikersmenu met bovenaan het menu-item Mijn profiel](./my-profile-nl.png)

2. **Open je API tokens**: Klik op `API tokens` in de kaart `Aanmelden en beveiliging`.
  ![Kaart Aanmelden en beveiliging op de profielpagina, met links naar de actieve sessies, de API tokens en de aanmeldmethodes](./sign-in-and-security-nl.png)

3. **Maak een nieuw token aan**: Klik op de knop `Nieuw token`. Geef je token een beschrijving (bijvoorbeeld "pycharm"), zodat je het later herkent. Kies daarna hoelang het token geldig is: 30 dagen, 90 dagen of 1 jaar. Klik ten slotte op `Token aanmaken`.
  ![Venster om een API token aan te maken, met een beschrijving en hoelang het token geldig is](./create-new-token-nl.png)

4. **Kopieer het token**: Kopieer het token meteen en plak het in de toepassing die je toegang wil geven, bijvoorbeeld de PyCharm-plugin of de VS Code-extensie. Je kan het token niet meer bekijken nadat je dit venster sluit.
  ![Venster dat het nieuwe token één keer toont, met een knop om het te kopiëren](./token-generated-nl.png)

::: tip
Maak voor elke toepassing een apart token aan. Gebruik je een toepassing niet meer, dan kan je naast het bijbehorende token op `Intrekken` klikken zonder dat dit gevolgen heeft voor de andere. Een ingetrokken token werkt onmiddellijk niet meer.
:::

## Hoelang blijft een API token geldig?

Een API token is maximaal één jaar geldig. Je kiest de duur wanneer je het token aanmaakt en kan die achteraf niet verlengen. In de lijst met je API tokens zie je tot wanneer elk token geldig is en wanneer het laatst gebruikt werd.

![Lijst met API tokens, waarvan er één verlopen is](./api-tokens-nl.png)

Na de laatste dag wordt het token gemarkeerd als `Verlopen` en hebben de toepassingen die het gebruiken geen toegang meer tot Dodona. [Maak dan een nieuw token aan](#mijn-api-token-werkt-niet-meer-wat-moet-ik-doen).

::: info Tokens van voor 30 december 2026
Vroeger bleven API tokens altijd geldig. Ook tokens die voor 30 december 2026 aangemaakt zijn, hebben nu een einddatum gekregen: ze zijn geldig tot en met 31 juli 2027 als je Dodona tussen 1 september en 30 december 2026 gebruikt hebt. Alle andere tokens zijn verlopen.
:::

## Mijn API token werkt niet meer, wat moet ik doen?

Waarschijnlijk is je token verlopen of ingetrokken. Je kan dit nakijken in de [lijst met je API tokens](#hoelang-blijft-een-api-token-geldig): een verlopen token is gemarkeerd als `Verlopen`, een ingetrokken token staat niet meer in de lijst. Je kan een verlopen token niet verlengen en een ingetrokken token niet herstellen, maar een nieuw token is snel gemaakt:

1. [Maak een nieuw API token aan](#hoe-maak-ik-een-api-token-aan). Je kan de beschrijving van het oude token opnieuw gebruiken. Is dat token verlopen, dan komt het nieuwe in de plaats ervan in de lijst.
2. Vervang het oude token door het nieuwe in je toepassing. Op de pagina over IDE plugins lees je hoe je dit doet in [PyCharm](/nl/faq/ide-plugins/#de-pycharm-plugin-aanvaardt-mijn-api-token-niet-meer-wat-moet-ik-doen) en in [VS Code](/nl/faq/ide-plugins/#de-vs-code-extensie-aanvaardt-mijn-api-token-niet-meer-wat-moet-ik-doen).

Gebruik je het token in een eigen script, dan herken je een token dat niet meer werkt aan de statuscode `401 Unauthorized` in het antwoord van Dodona.

## Hoe kan ik de Dodona API gebruiken?

::: warning
Als je een applicatie, tool of plugin wilt bouwen die de Dodona API gebruikt, neem dan contact met ons op via [support@dodona.be](mailto:support@dodona.be) zodat we je kunnen helpen. Zo kunnen we je ook op de hoogte brengen als we de API wijzigen.
:::

Veel van de acties die je kunt uitvoeren op Dodona kunnen ook worden gedaan via de API. Helaas hebben we nog geen volledige documentatie van de API. De eenvoudigste manier om te controleren of een bepaalde actie mogelijk is via de API is door `.json` toe te voegen aan het einde van de URL. Als je bijvoorbeeld een lijst wilt van alle uitgelichte cursussen op Dodona, kun je naar [dodona.be/courses.json?tab=featured](https://dodona.be/courses.json?tab=featured) gaan. Dit geeft een JSON-object met alle uitgelichte cursussen op Dodona.

Voor endpoints waar je voor ingelogd moet zijn, kan je een [API token](#wat-is-een-api-token) gebruiken om je te authenticeren. Dit kan je doen door het token toe te voegen aan een `Authorization` header bij je request:

```bash
curl \
  -H "Authorization: {YOUR TOKEN}" \
  -H "Accept: application/json" \
  "https://dodona.be/nl/submissions.json"
```

In Python ziet dit er als volgt uit:

```python
#!/usr/bin/python3
# Name: Get submissions
# By Robbert Gurdeep Singh
######################################################################
TOKEN = "TOKEN HERE"


import http.client
conn = http.client.HTTPSConnection("dodona.be")
headers = {
    "Content-type": "application/json",
    "Accept": "application/json",
    "Authorization" : TOKEN
}

conn.request("GET", "/nl/submissions.json", headers=headers)
res = conn.getresponse()
print(res.status, res.reason)
data = res.read()
conn.close()
print(data)
```

### Alle resultaten van een lange lijst ophalen

De meeste lijsten zijn opgedeeld in pagina's van 20 resultaten, dus met één request krijg je niet altijd alles. Voeg `per_page` toe aan de URL om meer resultaten per pagina te krijgen (maximaal 100), en `page` om de pagina te kiezen, bijvoorbeeld [dodona.be/activities.json?per_page=50&page=2](https://dodona.be/activities.json?per_page=50&page=2).

De headers van het antwoord vertellen je welke pagina je gekregen hebt:

- `link`: de URL's van andere pagina's. Zolang er een URL met `rel="next"` bij staat, zijn er nog meer resultaten.
- `current-page`: het nummer van deze pagina.
- `page-limit`: het maximale aantal resultaten per pagina.
- `total-count` en `total-pages`: het totale aantal resultaten en pagina's. Sommige lange lijsten, zoals je indieningen, hebben deze twee headers niet, omdat alles tellen te traag zou zijn.

Om de volledige lijst op te halen, blijf je de `next`-URL opvragen tot er geen meer is. De activiteiten van een reeks zijn een uitzondering: zonder `per_page` krijg je ze allemaal tegelijk.
