// Shared prep for the shots of the "Sign-in and security" page (faq/api-tokens and
// faq/accounts): hides what only a dev server or this runner adds to the lists.
export async function prepare(page) {
  await page.locator('d-api-tokens .card-row').first().waitFor();
  await page.evaluate(() => {
    const rows = (list) => [...document.querySelectorAll(`${list} .card-row`)];
    const hide = (row) => row.style.setProperty('display', 'none', 'important');

    // The seeded token, and the "pycharm" token of the pass for the other language.
    rows('d-api-tokens').filter((row) => /Seeded token|pycharm/i.test(row.textContent)).forEach(hide);

    // The runner signs in again when it switches users: keep only its current session.
    rows('d-user-sessions')
      .filter((row) => !row.querySelector('.card-pill') && /Chrome/i.test(row.textContent))
      .forEach(hide);

    // The runner's browser calls itself "Headless Chrome".
    const texts = document.createTreeWalker(document.querySelector('d-user-sessions'), NodeFilter.SHOW_TEXT);
    while (texts.nextNode()) texts.currentNode.data = texts.currentNode.data.replace('Headless Chrome', 'Chrome');
  });
}
