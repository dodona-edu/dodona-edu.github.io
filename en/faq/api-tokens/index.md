---
title: API and API tokens
---

# FAQ: API tokens

[[toc]]

## What is an API token?

An API token is a unique identifier that allows external applications to interact with your account on a platform without needing your password. It acts as an authentication key that these applications can use to perform actions on your behalf. For example, you can use an API token to authorise the [Dodona plugin for JetBrains IDEs](/en/faq/ide-plugins/#how-do-i-install-the-pycharm-plugin) to access your Dodona account.

## How do I create an API token?

Follow the steps below to create an API token on Dodona:

1. **Go to your profile page**: Navigate to your profile page by clicking on the appropriate link in the drop down menu. You can also go directly to [dodona.be/profile](https://dodona.be/en/profile).
  ![My Profile](./my-profile-en.png)

2. **Generate a new token**: Once you're on your profile page, scroll to the middle of the page and click the `+` button to generate a new token. You will need to enter a description for your token (e.g. "pycharm"). This description will help you identify the purpose of the token in the future.
  ![Create a token](./create-new-token-en.png)

3. **Copy the token**: Once the token is generated, copy and paste it into the authentication dialog of the application you want to authorise, e.g. the PyCharm plugin or the VS Code extension.
  ![Token generated](./token-generated-en.png)

::: tip
Please note that for security reasons you will not be able to view the tokens on Dodona after creation. However, you can see a list of all your active tokens. You can delete a token at any time and it will stop working immediately.
:::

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
