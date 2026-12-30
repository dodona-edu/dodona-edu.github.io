// Walks the submissions-export wizard (series 54) to the step each shot
// needs. Ported from capture-en-part2.mjs / capture-nl-se.mjs. The wizard is
// found by its data attributes and control names, which are the same in
// every locale, so no locale-specific text is needed here.
export async function prepare(page, { shot }) {
  await page.locator('d-export-selection input[name="all"]').click();
  await page.waitForTimeout(200);
  await page.locator('[data-export-next]').click();
  await page.waitForTimeout(1000);

  if (shot.id === 'SE-3') return;

  if (shot.id === 'SE-4') {
    const startBtn = page.locator('button[type="submit"][form="download_submissions"]');
    await startBtn.scrollIntoViewIfNeeded();
    await startBtn.click();
    await page.waitForTimeout(2500);
    return;
  }

  throw new Error(`series-export hook: no case for ${shot.id}`);
}
