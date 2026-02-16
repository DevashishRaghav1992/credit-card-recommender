import { test, expect } from '@playwright/test';

test('has title', async ({ page }) => {
    await page.goto('http://localhost:3000/');

    // Expect a title "to contain" a substring.
    await expect(page).toHaveTitle(/Credit Card Recommender/);
});

test('recommendation flow', async ({ page }) => {
    await page.goto('http://localhost:3000/');

    // Check if the main heading is present
    await expect(page.locator('h1')).toBeVisible();

    // Check if we can start the recommendation flow
    // You might need to update selectors based on actual UI
    // await page.getByRole('button', { name: 'Get Recommendations' }).click();

    // Verify navigation or modal opening
    // await expect(page).toHaveURL(/.*recommend/);
});
