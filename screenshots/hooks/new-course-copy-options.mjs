// CC-3: the new course page with "Existing course" chosen and course 11
// picked. Walks the type and course steps, waits for the copy options, and
// caps the form step so the crop shows the two answered steps and the
// copy options.
import { capHeight } from './_util.mjs';

export async function prepare(page, { shot }) {
  await page.locator('#copy-course').first().click({ force: true });
  const radio = page.locator('#course-step input[type="radio"][value="11"]');
  await radio.waitFor({ state: 'visible', timeout: 10000 });
  await radio.click();
  const next = page.locator('#course-step').getByRole('button', { name: /next|volgende/i });
  if (await next.count()) await next.first().click();
  await page.locator('#form-step input[name="course[name]"]').first().waitFor({ state: 'visible', timeout: 10000 });
  await page.waitForTimeout(800);
  await capHeight(page, '#form-step', shot.cap_height ?? 640);
}
