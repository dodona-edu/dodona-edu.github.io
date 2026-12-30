---
title: API and API tokens
---

# FAQ: API tokens

[[toc]]

## What is an API token?

An API token is a unique identifier that allows external applications to interact with your account on a platform without needing your password. It acts as an authentication key that these applications can use to perform actions on your behalf. For example, you can use an API token to authorise the [Dodona plugin for JetBrains IDEs](/en/faq/ide-plugins/#how-do-i-install-the-pycharm-plugin) to access your Dodona account.

## How do I create an API token?

Follow the steps below to create an API token on Dodona:

1. **Go to your profile page**: Click on `My profile` in the user menu at the top right of the page. You can also go directly to [dodona.be/profile](https://dodona.be/en/profile).
  ![Open user menu with the My profile item at the top](./my-profile-en.png)

2. **Open your API tokens**: Click on `API tokens` in the `Sign-in and security` card.
  ![Sign-in and security card on the profile page, with links to the active sessions, the API tokens and the sign-in methods](./sign-in-and-security-en.png)

3. **Create a new token**: Click the `New token` button. Enter a description for your token (e.g. "pycharm"), which will help you recognise it later. Then choose how long the token is valid: 30 days, 90 days or 1 year. Finally, click `Create token`.
  ![Dialog to create an API token, with a description and how long the token is valid](./create-new-token-en.png)

4. **Copy the token**: Copy the token right away and paste it into the application you want to authorise, e.g. the PyCharm plugin or the VS Code extension. You can't view the token again after you close this window.
  ![Dialog that shows the new token once, with a button to copy it](./token-generated-en.png)

::: tip
Create a separate token for each application. If you no longer use an application, you can then click `Revoke` next to its token without affecting the others. A revoked token stops working immediately.
:::

## How long does an API token stay valid?

An API token is valid for at most one year. You choose the duration when you create the token, and you can't extend it afterwards. The list of your API tokens shows until when each token is valid and when it was last used.

![List of API tokens, one of which has expired](./api-tokens-en.png)

After its last day, the token is marked as `Expired` and the applications that use it lose access to Dodona. In that case, [create a new token](#my-api-token-no-longer-works-what-should-i-do).

::: info Tokens from before 30 December 2026
API tokens used to stay valid forever. Tokens that were created before 30 December 2026 were given an end date as well: they are valid until 31 July 2027 if you used Dodona between 1 September and 30 December 2026. All other tokens have expired.
:::

## My API token no longer works, what should I do?

Your token has probably expired or been revoked. You can check this in the [list of your API tokens](#how-long-does-an-api-token-stay-valid): an expired token is marked as `Expired`, and a revoked token is no longer in the list. You can't renew an expired token or restore a revoked one, but you can easily replace it:

1. [Create a new API token](#how-do-i-create-an-api-token). You can reuse the description of the old token. If that token has expired, the new one replaces it in the list.
2. Replace the old token with the new one in your application. The page about IDE plugins explains how to do this in [PyCharm](/en/faq/ide-plugins/#the-pycharm-plugin-no-longer-accepts-my-api-token-what-should-i-do) and in [VS Code](/en/faq/ide-plugins/#the-vs-code-extension-no-longer-accepts-my-api-token-what-should-i-do).

If you use the token in your own script, you can recognise a token that no longer works by the status code `401 Unauthorized` in the response from Dodona.

## How can I use the Dodona API?

::: warning
If you want to build an application, tool or plugin that uses the Dodona API, please contact us at [support@dodona.be](mailto:support@dodona.be) so we can help you out. This will also allow us to notify you if we make any changes to the API.
:::

Many of the actions you can perform on Dodona can also be done through the API. Unfortunately, we do not have a complete documentation of the API yet. The easiest way to check if a certain action is possible through the API is to add `.json` to the end of the URL. For example, if you want to get a list of all the featured courses on Dodona, you can go to [dodona.be/courses.json?tab=featured](https://dodona.be/courses.json?tab=featured). This will return a JSON object with all the featured courses on Dodona.

For endpoints where you need to be signed in, you can use an [API token](#what-is-an-api-token) to authenticate. You can do this by adding the token to an `Authorization` header with your request:

```bash
curl \
  -H "Authorization: {YOUR TOKEN}" \
  -H "Accept: application/json" \
  "https://dodona.be/en/submissions.json"
```

In Python, this would look like:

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

conn.request("GET", "/en/submissions.json", headers=headers)
res = conn.getresponse()
print(res.status, res.reason)
data = res.read()
conn.close()
print(data)
```

### Getting all results of a long list

Most lists are split into pages of 20 results, so a single request does not always give you everything. Add `per_page` to the URL to get more results per page (at most 100), and `page` to choose the page, for example [dodona.be/activities.json?per_page=50&page=2](https://dodona.be/activities.json?per_page=50&page=2).

The headers of the response tell you which page you received:

- `link`: the URLs of other pages. As long as there is a URL marked `rel="next"`, there are more results.
- `current-page`: the number of this page.
- `page-limit`: the maximum number of results per page.
- `total-count` and `total-pages`: the total number of results and pages. Some long lists, such as your submissions, do not have these two headers, because counting everything would be too slow.

To get the full list, keep requesting the `next` URL until there is none left. The activities of a series are an exception: without `per_page`, you get all of them at once.
