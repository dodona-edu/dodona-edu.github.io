---
title: Accounts
---

# FAQ: Accounts and settings

[[toc]]

## How do accounts work on Dodona?

Accounts on Dodona are automatically created when you log in for the first time. You can log in with your institutional account (e.g. UGent, Smartschool, ...) or with a personal account (e.g. Google, Microsoft, ...). If you use an institutional account, your account is automatically linked to your school or university.

It is not possible to manually create an account on Dodona with a username and password.

If your institution signs in with Microsoft and restricts which applications its users may consent to, your IT department can find everything they need in [Allowing Dodona in Microsoft Entra ID](/en/guides/administrators/microsoft-entra/).

## I work in several schools, how does this work?

Your account on Dodona is linked to the way you log in. For example, if you have Smartschool accounts at several schools, each of them will be linked to a different Dodona account.

## I get an error about linked accounts when I try to sign in, what should I do?

Your Dodona account is linked to the way you log in. However, some schools use more than one way to log in. For example, they have both Smartschool and Microsoft 365. To prevent students from these schools from ending up with multiple accounts on Dodona, we can (manually) link multiple sign-in methods to a single school.

When you sign in for the first time, we will check if your school already has an account with the same name or email that used a different login method. If this is the case, we will try to link the two accounts. To do this, you will need to confirm your identity using the original sign-in method.

## I have created a course for my students, but only some of them can see it. What is going on?

If you limit the visibility of your course to a specific school, only students from that school will be able to see your course. If one of your students can't see your course, it's probably because their account is not correctly linked to their school. This can happen for two reasons:

- They have signed in with a personal Google or Microsoft account instead of their institutional account. In this case, they should log out and log in again with their institutional account.

- Your school has multiple authentication methods (e.g. Smartschool and Microsoft 365) and Dodona thinks they are different schools. In this case, you should contact us to manually merge the two authentication methods for your school. Use the contact form at [dodona.be/en/contact](https://dodona.be/en/contact) to contact us.

## My name or email is wrong, how can I change it?

Dodona automatically gets your name and email from the login provider (e.g. Smartschool) when you log in. If you want to change your name or email, you should change it in Smartschool (or your other login provider). The next time you log in, Dodona will automatically update your name and email.

## I get a warning that my time zone is wrong, what should I do?

All deadlines on Dodona are displayed in your local time. To do this, Dodona needs to associate a time zone with your account. If we detect that the time zone of your device is different from the time zone of your account, we will show a warning that names both time zones. Click the `Switch to ...` button in the warning to use the time zone of your device, or pick another time zone in your [Account Settings](https://dodona.be/en/profile). See [setting your personal preferences](/en/guides/students/login-and-settings/#setting-your-personal-preferences) for more details.

## How long do I stay signed in?

You stay signed in for as long as you keep using Dodona. If you don't visit Dodona for 30 days in a browser, you are automatically signed out in that browser and have to sign in again the next time.

If you use Dodona on a shared computer, always sign out when you are done: click on `Sign out` in the user menu at the top right of the page.

## How do I sign out of Dodona on another device?

Did you forget to sign out on a school computer, or did you lose your laptop? You can sign out there from any other device:

1. Go to your [profile page](https://dodona.be/en/profile) and click on `Active sessions` in the `Sign-in and security` card. You will see a list of all browsers in which you are signed in to Dodona, with the date you signed in and your last visit.
  ![List of active sessions, with the current browser at the top and a Sign out button next to the other browsers](./active-sessions-en.png)

2. Click `Sign out` next to the browser you want to sign out. To sign out of all browsers except the one you are using now, click `Sign out everywhere else`.

A closed browser can stay in the list for up to 30 days, so you may see more browsers than you expect.

::: warning Do you see a browser you don't recognise?
Click `Sign out everywhere else`. If you have [API tokens](/en/faq/api-tokens/), also select the option to revoke them in the window that opens, because they keep working after you sign out. Then change the password of the account you use to sign in to Dodona, such as your school account. Otherwise, someone who knows that password can simply sign in again.
:::

## How do I get teacher rights? <Badge type="tip" text="teacher" />

New accounts start out as student accounts. You need teacher rights to create your own courses and exercises. You can request them free of charge: sign in and fill out the [teacher rights request form](https://dodona.be/en/rights_requests/new). The form asks why you need teacher rights, some information about your educational institution, and a bit about you (your role and how you know Dodona).

We review your request as soon as possible and you will get an email when it has been processed. Once your request is approved, the [getting started guide for teachers](/en/guides/teachers/getting-started/) walks you through creating your first course.
