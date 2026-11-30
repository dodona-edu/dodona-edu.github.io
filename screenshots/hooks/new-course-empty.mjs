// CC-4: the new course page with "Empty course" chosen. Picks the empty
// option in the type step, waits for the course form, and caps the form step
// so the crop shows the answered first step and the top of the form.
import { capHeight } from './_util.mjs';

export async function prepare(page, { shot }) {
  await page.locator('#new-course').first().click({ force: true });
  await page.locator('#form-step input[name="course[name]"]').first().waitFor({ state: 'visible', timeout: 10000 });
  await page.waitForTimeout(800);
  await capHeight(page, '#form-step', shot.cap_height ?? 640);
}
