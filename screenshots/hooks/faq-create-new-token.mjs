// The dialog to create an API token, with "pycharm" as the description.
import { prepare as preparePage } from './faq-security-page.mjs';

export async function prepare(page) {
  await preparePage(page);
  await page.locator('d-new-api-token button').first().click();
  await page.locator('#new-api-token-description').fill('pycharm');
  await page.waitForTimeout(500);
  // No focus ring or text cursor in the picture
  await page.evaluate(() => document.activeElement?.blur());
  await page.waitForTimeout(300);
}
