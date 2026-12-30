// Tags the "Sign-in and security" card on the profile page, which has no id of its own.
export async function prepare(page) {
  await page.evaluate(() => {
    document.querySelector('.card a[href*="/security/"]').closest('.card').setAttribute('data-shot', 'security-card');
  });
}
