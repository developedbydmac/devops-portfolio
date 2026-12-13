import { defineConfig } from '@playwright/test';

// SITE_URL comes from the pipeline after deploy. Locally it defaults to the file in /site.
const base = process.env.SITE_URL;

export default defineConfig({
  testDir: './tests/smoke',
  retries: 1,
  reporter: [['list'], ['html', { open: 'never' }]],
  use: { baseURL: base },
});
