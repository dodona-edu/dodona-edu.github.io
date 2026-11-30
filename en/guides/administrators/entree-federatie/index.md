---
title: "Allowing Dodona in Entree Federatie"
description: "For administrators of Dutch schools: activating Dodona in Mijn Entree Federatie, and which attributes Dodona receives and why."
order: 2
---

# Allowing Dodona in Entree Federatie

This page is written for the person who manages [Entree Federatie](https://www.kennisnet.nl/diensten/entree-federatie/) for a Dutch school: often the ICT administrator or access coordinator. It explains why your school has to activate Dodona in Mijn Entree Federatie, how you do that, and exactly which data Dodona receives, so that your pupils and teachers can sign in to Dodona with their school account.

Pupils and teachers don't need anything on this page. Once your school has activated Dodona, they sign in at [dodona.be](https://dodona.be) with the `Entree Federatie` button.

## About Dodona

<!--@include: ../../_what-is-dodona.md-->

Dodona is developed and operated by Dodona Learning Technologies BV.

## Why you might be reading this

Entree Federatie is Kennisnet's single sign-on for primary, secondary and vocational education. Dodona is connected to it as a service, so pupils and teachers can sign in with the account they already use for their school's login platform.

Entree Federatie passes two kinds of user data, which Kennisnet calls [attributes](https://developers.wiki.kennisnet.nl/index.php?title=KNF:Attributen_overzicht_voor_Service_Providers):

- **Standard attributes**, such as a pseudonymous user identifier, the first name and the school, are passed to every connected service.
- **Additional attributes**, such as the last name and the email address, are only passed to a service once the school has explicitly agreed to it in Mijn Entree Federatie.

Dodona needs a few additional attributes, the last name and the email address among them (see [below](#which-attributes-dodona-receives)). That's why your school has to activate Dodona first. Until it does, Entree Federatie stops the sign-in itself and your users see this message instead of Dodona:

> Fout - Geen toegang
>
> Jouw school heeft deze dienst niet geactiveerd voor toegang met jouw schoolaccount. Neem contact op met de ICT beheerder van jouw school om toegang te krijgen tot de dienst.

## Activating Dodona

You activate Dodona in [Mijn Entree Federatie](https://www.kennisnet.nl/diensten/entree-federatie/mijn-entree-federatie/), the self-service portal where schools manage which services they use and which data those services receive.

### Before you start

To sign in to Mijn Entree Federatie you need:

- to be registered as your school's administrator for Entree Federatie. If your school doesn't have an administrator yet, contact Kennisnet at [support@kennisnet.nl](mailto:support@kennisnet.nl). An existing administrator can add other administrators in Mijn Entree Federatie.
- an [eHerkenning](https://www.eherkenning.nl/) means at assurance level EH3 or higher, with a mandate for Kennisnet (`Ondertekenen` or `Beheren`).

According to Kennisnet, the administrator doesn't need technical knowledge, but should have some basic knowledge of privacy law and know which learning materials the school uses. Kennisnet's [FAQ](https://support.kennisnet.org/display/FAQ/Federatie+FAQ) answers questions about this role.

### Activating the service

1. Sign in at [mef.entree.kennisnet.nl](https://mef.entree.kennisnet.nl/) with eHerkenning.
2. Click `Diensten activeren`.
3. Search for `Dodona`. This is the service you'll also find in the [Entree Federatie catalogue](https://catalogus.entree.kennisnet.nl/details/6af5d19288439fd82ba1d179).
4. Click the switch next to Dodona to turn it on, and accept the conditions.

Through `meer details` you can see which data Dodona receives before you activate it. That list should match the [tables below](#which-attributes-dodona-receives).

After the activation, your users can sign in to Dodona with Entree Federatie. If you ever deactivate Dodona again, Entree Federatie stops their sign-in, as described in [Kennisnet's documentation](https://developers.wiki.kennisnet.nl/index.php?title=KNF:Diensten_blokkeren).

## Which attributes Dodona receives

Dodona signs users in through Entree Federatie with OpenID Connect, and only reads the attributes in the tables below. Dodona never sees your users' passwords: they sign in on the pages of Entree Federatie and of your login platform.

### Standard attributes

Entree Federatie passes these to every service.

| Attribute | What Dodona does with it | Used now? |
| --- | --- | --- |
| `uid` | Recognises a returning user. This is an encrypted identifier, not the login name itself. | Yes |
| `givenName` | First name in the Dodona profile. | Yes |
| `nlEduPersonHomeOrganizationId` | Your school's BRIN number, to link the account to your school in Dodona. | Yes |
| `nlEduPersonHomeOrganization` | Your school's name, shown in Dodona. | Yes |
| `eduPersonAffiliation` | The user's role: pupil, teacher or other staff. | Not yet |

### Additional attributes

Entree Federatie only passes these once your school has activated Dodona.

| Attribute | What Dodona does with it | Used now? |
| --- | --- | --- |
| `sn` | Last name in the Dodona profile. | Yes |
| `nlEduPersonTussenvoegsels` | Name prefix ("van", "de"), placed in front of the last name. | Yes |
| `mail` | Email address in the Dodona profile. Dodona also uses it to recognise someone who has signed in to Dodona at your school before in another way, for example with Microsoft. | Yes |
| `nlEduPersonRealId` | The unhashed version of `uid`, stored as the Dodona username. With it, we can restore the link with an existing Dodona account if the `uid` of a user would ever change. | Stored |
| `nlEduPersonHomeOrganizationBranchId` | The branch number (BRIN 6) of the user's school location. | Not yet |
| `digiDeliveryId` | The ECK digital delivery address, used when licences are ordered through an educational distributor. | Not yet |

::: tip Why Dodona already requests attributes it doesn't use yet

When a service adds an attribute later, every school has to activate that service again. To spare you that extra round, we requested the attributes we may need in the future right away:

- `eduPersonAffiliation`: to give teachers their teacher rights in Dodona automatically, instead of on request.
- `nlEduPersonHomeOrganizationBranchId`: to tell the locations of one school apart, if a school wants that.
- `digiDeliveryId`: in case Dodona licences are ever ordered through an educational distributor.

As long as Dodona doesn't use these attributes, it doesn't save them with the user's account. Whenever that changes, we'll update this page.
:::

Dodona requests none of the other attributes Entree Federatie offers, such as the date of birth, class, ECK iD or education programme.

What Dodona does with personal data is described in our [data policy](https://dodona.be/en/data/). Dodona has joined the Convenant Digitale Onderwijsmiddelen en Privacy: you'll find the matching data processing agreement in section 4 of our [privacy policy](https://dodona.be/en/privacy/).

## If your school already uses Dodona

On the first Entree Federatie sign-in from your school, Dodona creates a new institution for it, based on the BRIN number. If your pupils and teachers already sign in to Dodona in another way, for example with Microsoft, that is a separate institution in Dodona, and Dodona doesn't link the two automatically.

Your school can use both sign-in methods side by side, but we have to link the two institutions manually first. Contact us through the [contact form](https://dodona.be/en/contact) before your pupils start signing in with Entree Federatie, so that we can do this in time. Once both sign-in methods belong to the same institution, Dodona recognises an existing user by their email address. The first time they sign in with Entree Federatie, Dodona asks them to sign in once more with the method they used before, and then links both to the same account, with all their courses and submissions.

## Linking directly to Dodona

To start Dodona from your learning environment or from a link in Magister or Somtoday, use this address:

```
https://dodona.be/users/auth/entree
```

It skips Dodona's sign-in page and sends your users straight to Entree Federatie.

You can also skip Entree Federatie's school picker by adding the `login_hint` parameter with the entity ID of your school's login platform:

```
https://dodona.be/users/auth/entree?login_hint={entity ID}
```

Entree Federatie publishes the entity IDs of all connected schools in a [public list](https://engine.entree.kennisnet.nl/sso/wayfsearch) (a JSON file): search it for your school's BRIN number and use the `entity_id` value under `idp`. Remember to URL-encode it.

## Still stuck?

For questions about Entree Federatie itself, such as becoming an administrator, eHerkenning or Mijn Entree Federatie, contact Kennisnet at [support@kennisnet.nl](mailto:support@kennisnet.nl) or 0800 321 22 33, or have a look at their [FAQ](https://support.kennisnet.org/display/FAQ/Federatie+FAQ).

If sign-in to Dodona keeps failing after you activated it, or if you need something we haven't listed here, use the contact form at [dodona.be/en/contact](https://dodona.be/en/contact). We're happy to help, and all comments and suggestions are more than welcome.

For questions about accounts on Dodona in general, see the [FAQ about accounts and settings](/en/faq/accounts/).
