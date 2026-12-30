// Creates the "pycharm" token of the previous shot and stops at the dialog that shows it.
// The name is only free once, so the token of the pass for the other language is revoked first.
import { prepare as prepareDialog } from './faq-create-new-token.mjs';

export async function prepare(page) {
  await page.locator('d-api-tokens .card-row').first().waitFor();
  const previous = page.locator('d-api-tokens .card-row', { hasText: /pycharm/i });
  if (await previous.count()) {
    page.once('dialog', (dialog) => dialog.accept());
    await previous.locator('button').click();
    // The row goes away once the server has deleted the token
    await previous.waitFor({ state: 'detached' });
  }
  await prepareDialog(page);
  await page.locator('.modal.show button[type="submit"]').click();
  await page.locator('.modal.show d-copy-container').waitFor();
  await page.waitForTimeout(500);
  await page.evaluate(() => document.activeElement?.blur());
  await page.waitForTimeout(300);
}
