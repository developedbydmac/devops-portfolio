import { test, expect } from '@playwright/test';
import path from 'path';

const target = process.env.SITE_URL
  ? '/'
  : 'file://' + path.resolve(__dirname, '../../site/index.html');

test.beforeEach(async ({ page }) => {
  await page.goto(target);
});

test('arcade view loads with name and Press Start', async ({ page }) => {
  await expect(page.locator('h1').first()).toContainText('DAQUAN');
  await expect(page.getByText('PRESS START').first()).toBeVisible();
});

test('recruiter mode switches to the plain resume and back', async ({ page }) => {
  await page.getByText('Switch to recruiter mode').click();
  const plain = page.locator('section.plain');
  await expect(plain).toBeVisible();
  await expect(plain.getByRole('heading', { level: 1 })).toHaveText('Daquan McDaniel');
  await page.getByText('Back to the arcade').click();
  await expect(plain).toBeHidden();
});

test('every quest opens its case study', async ({ page }) => {
  for (const name of ['AI Infra Ops Lab', 'PayFlow', 'HoopTapes', 'EventFlow']) {
    await page.locator('.roster label', { hasText: name }).click();
    await expect(page.locator('.card:visible h3')).toHaveText(name);
  }
});

test('contact links are present', async ({ page }) => {
  await expect(page.locator('a[href*="linkedin.com/in/daquanmcdaniel"]').first()).toBeAttached();
  await expect(page.locator('a[href*="github.com/developedbydmac"]').first()).toBeAttached();
});
