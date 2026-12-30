// Creates the "pycharm" token of the previous shot and stops at the dialog that shows it.
// The name is only free once, so the token of the pass for the other language is revoked first.
import { prepare as prepareDialog } from './faq-create-new-token.mjs';

export async function prepare(page) {
  await page.evaluate(async () => {
    const rows = [...document.querySelectorAll('d-api-tokens .card-row')];
    const row = rows.find((row) => /pycharm/i.test(row.textContent));
    if (!row) return;
    window.confirm = () => true;
    row.querySelector('button').click();
    await new Promise((resolve) => setTimeout(resolve, 1000));
  });
  await prepareDialog(page);
  await page.locator('.modal.show button[type="submit"]').click();
  await page.locator('.modal.show d-copy-container').waitFor();
  await page.waitForTimeout(500);
  await page.evaluate(() => document.activeElement?.blur());
  await page.waitForTimeout(300);
}
