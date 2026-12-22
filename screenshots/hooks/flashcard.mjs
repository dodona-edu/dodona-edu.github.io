// The card renders inside the description iframe: place a marker over it in the page for the crop, after turning it for FLASHCARD-BACK.

const BACK = { en: 'Brussels', nl: 'Brussel' };

export async function prepare(page, { locale, shot }) {
  const frame = page.frameLocator('.dodona-iframe');
  const card = frame.locator('d-flashcard');
  await card.waitFor({ state: 'visible', timeout: 15000 });

  if (shot.id === 'FLASHCARD-BACK') {
    await card.locator('button').first().click();
    await card.locator('.flashcard-text', { hasText: BACK[locale] }).waitFor({ state: 'visible', timeout: 10000 });
    // Drop the hover/focus tint the click leaves on the button.
    await card.locator('button').first().blur();
    await page.mouse.move(0, 0);
    await page.waitForTimeout(600);
  }
  // Expose the iframe card to the page-level crop below.
  const handle = await card.elementHandle();
  const box = await handle.boundingBox();
  if (!box) throw new Error('flashcard has no bounding box');
  // boundingBox() is already in page coordinates for elements inside frames.
  await page.evaluate(({ x, y, width, height }) => {
    let el = document.querySelector('[data-shot="flashcard"]');
    if (!el) {
      el = document.createElement('div');
      el.setAttribute('data-shot', 'flashcard');
      document.body.appendChild(el);
    }
    Object.assign(el.style, { position: 'absolute', left: `${x + scrollX}px`, top: `${y + scrollY}px`, width: `${width}px`, height: `${height}px`, pointerEvents: 'none', zIndex: '-1' });
  }, box);
}
