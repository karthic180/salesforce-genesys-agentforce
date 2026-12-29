import { test, expect } from '@playwright/test';

test('Experience Cloud IVR Triage Flow loads publicly', async ({ page }) => {
  await page.goto('https://site.com');
  await expect(page.getByText('UK Genesys IVR Service Triage')).toBeVisible();
});
