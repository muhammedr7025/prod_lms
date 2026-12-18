import { execFileSync } from 'node:child_process';
import { apiEnv, expect, loginAs, reseed, test } from './fixtures';

/**
 * Online MCQ tests: a teacher builds and publishes a test; a student takes it
 * (one attempt, saved answers, submit); results, release and "copy to Marks".
 * Mutates data — every run starts from the seed. Seeded tests: "Module 2 ·
 * Search quiz" (DM-A, open now, Anjali has not taken it), "Module 1 ·
 * Foundations quiz" (DM-A, closed, results released, Anjali took it) and the
 * DM-B draft "Google Ads basics".
 */
test.beforeAll(() => reseed());
test.use({ viewport: { width: 390, height: 844 } });
test.describe.configure({ mode: 'serial', timeout: 120_000 });

const DB = process.env.DATABASE_URL ?? apiEnv().DATABASE_URL ?? 'postgres://localhost:5432/exatech';
function sql(query: string): string {
  return execFileSync('psql', [DB, '-qtAX', '-v', 'ON_ERROR_STOP=1', '-c', query], { encoding: 'utf8' }).trim();
}

/** `YYYY-MM-DDTHH:mm` in IST, `minutes` from now (the editor's datetime-local format). */
function istInput(minutes: number): string {
  return new Date(Date.now() + minutes * 60_000 + 330 * 60_000).toISOString().slice(0, 16);
}

const TITLE = `E2E capitals quiz ${Date.now().toString(36).slice(-4).toUpperCase()}`;
let testId = '';

test.describe('online tests', () => {
  test('teacher builds an MCQ test, sees what blocks publishing, and publishes it to DM-A', async ({ page }) => {
    await loginAs(page, 'teacher');
    await page.goto('/teacher/tests');
    await expect(page.getByRole('heading', { name: 'Tests' })).toBeVisible();
    await expect(page.getByTestId('test-card').filter({ hasText: 'Module 2 · Search quiz' })).toHaveAttribute('data-state', 'live');

    await page.getByTestId('new-test').click();
    await expect(page).toHaveURL(/\/teacher\/tests\/new$/);
    await page.getByTestId('test-title').fill(TITLE);
    await page.getByLabel(/^Batch/).selectOption({ label: 'DM-A' });
    await page.getByTestId('test-opens').fill(istInput(-5));
    await page.getByTestId('test-closes').fill(istInput(120));
    await page.getByTestId('test-duration').fill('10');
    await page.getByLabel('Students see their score').selectOption({ label: 'Right after submitting' });

    // An empty question blocks publishing (not saving) and says why.
    await expect(page.getByTestId('publish-test')).toBeDisabled();
    await expect(page.getByText('Question 1: write the question').first()).toBeAttached();

    const q1 = page.getByTestId('question-card').nth(0);
    await q1.getByLabel('Question 1', { exact: true }).fill('What is the capital of France?');
    await q1.getByLabel('Question 1 option A').fill('Rome');
    await q1.getByLabel('Question 1 option B').fill('Paris');
    await q1.getByLabel('Option B is correct').click();

    await page.getByTestId('add-question').click();
    const q2 = page.getByTestId('question-card').nth(1);
    await q2.getByLabel('Question 2', { exact: true }).fill('How many sides does a square have?');
    await q2.getByLabel('Question 2 option A').fill('Three');
    await q2.getByLabel('Question 2 option B').fill('Four');
    await q2.getByLabel('Option B is correct').click();

    await page.getByTestId('save-draft').click();
    await expect(page.getByText('Draft saved · publish when it is ready')).toBeVisible();
    await expect(page).toHaveURL(/\/teacher\/tests\/[0-9a-f-]{36}$/);
    testId = page.url().split('/').pop()!;

    await expect(page.getByTestId('publish-test')).toBeEnabled();
    await page.getByTestId('publish-test').click();
    await page.getByTestId('confirm-publish').click();
    await expect(page.getByText(/Published · \d+ students notified/)).toBeVisible();
    await expect(page).toHaveURL(/\/teacher\/tests$/);
    await expect(page.getByTestId('test-card').filter({ hasText: TITLE })).toHaveAttribute('data-state', 'live');
    expect(sql(`select status from online_test where id = '${testId}'`)).toBe('published');
  });

  test('student takes the test: answers save, one attempt, score shown right after submitting', async ({ page }) => {
    await loginAs(page, 'student');
    await page.goto('/student/tests');
    const card = page.getByTestId('student-test-card').filter({ hasText: TITLE });
    await expect(card).toHaveAttribute('data-state', 'open');
    await card.getByRole('link', { name: 'Start test' }).click();
    await expect(page).toHaveURL(new RegExp(`/student/tests/${testId}$`));

    await page.getByTestId('start-test').click();
    await page.getByTestId('confirm-start').click();
    await expect(page.getByTestId('test-timer')).toHaveText(/^(9|10):\d\d$/);
    await expect(page.getByTestId('test-answered')).toContainText('0');

    // Questions and options are shuffled per student: answer by text.
    const question = (text: string) => page.getByTestId('test-question').filter({ hasText: text });
    const france = question('capital of France');
    await france.getByRole('radio').filter({ hasText: 'Rome' }).click();
    await expect(france.getByTestId('save-state')).toHaveText('Saved');
    await france.getByRole('radio').filter({ hasText: 'Paris' }).click(); // change of mind
    await expect(france.getByRole('radio').filter({ hasText: 'Paris' })).toHaveAttribute('aria-checked', 'true');
    await expect(france.getByTestId('save-state')).toHaveText('Saved');
    const square = question('sides does a square');
    await square.getByRole('radio').filter({ hasText: 'Four' }).click();
    await expect(square.getByTestId('save-state')).toHaveText('Saved');
    await expect(page.getByTestId('test-answered')).toContainText('2');

    // Answers are on the server before submitting (survive a reload).
    await page.reload();
    await expect(question('capital of France').getByRole('radio').filter({ hasText: 'Paris' })).toHaveAttribute('aria-checked', 'true');

    await page.getByTestId('submit-test').click();
    await page.getByTestId('confirm-submit').click();
    const result = page.getByTestId('test-result');
    await expect(result).toBeVisible();
    await expect(result).toContainText('100%');
    await expect(result).toContainText('Correct answers appear after the test closes');

    // One attempt only: the server refuses a second start.
    const again = await page.request.post(`/api/portal/tests/${testId}/start`);
    expect(again.status()).toBe(409);
    expect((await again.json()).error.code).toBe('ALREADY_ATTEMPTED');
    // The answer key never reached the browser while the test is open.
    const view = await (await page.request.get(`/api/portal/tests/${testId}`)).text();
    expect(view).not.toContain('correctIndex');
  });

  test('student submits the seeded open quiz with questions left: score waits for release', async ({ page }) => {
    await loginAs(page, 'student');
    await page.goto('/student/tests');
    await page.getByTestId('student-test-card').filter({ hasText: 'Module 2 · Search quiz' }).getByRole('link', { name: 'Start test' }).click();
    await page.getByTestId('start-test').click();
    await page.getByTestId('confirm-start').click();
    const first = page.getByTestId('test-question').first();
    await first.getByRole('radio').first().click();
    await expect(first.getByTestId('save-state')).toHaveText('Saved');
    await page.getByTestId('submit-test').click();
    await expect(page.getByRole('dialog')).toContainText('5 unanswered questions — they score 0');
    await page.getByTestId('confirm-submit').click();
    await expect(page.getByTestId('test-pending')).toContainText('1 answer recorded. Your score appears here when your teacher releases the results.');
  });

  test('student reviews the released Foundations quiz question by question', async ({ page }) => {
    await loginAs(page, 'student');
    await page.goto('/student/tests');
    const card = page.getByTestId('student-test-card').filter({ hasText: 'Module 1 · Foundations quiz' });
    await expect(card).toHaveAttribute('data-state', 'submitted');
    await card.getByRole('link', { name: 'View result' }).click();
    await expect(page.getByTestId('test-result')).toBeVisible();
    expect(await page.getByTestId('review-question').count()).toBeGreaterThan(0);
  });

  test('teacher sees the submission, then copies the closed quiz scores to Marks as a draft exam', async ({ page }) => {
    await loginAs(page, 'teacher');
    await page.goto(`/teacher/tests/${testId}/results`);
    await expect(page.getByTestId('results-submitted')).toContainText('1');
    await expect(page.getByTestId('result-row').filter({ hasText: 'Anjali Menon' })).toContainText('2');
    await expect(page.getByTestId('release-results')).toHaveCount(0); // on_submit: nothing to release
    await expect(page.getByTestId('copy-to-marks')).toBeDisabled(); // still open

    await page.goto('/teacher/tests');
    await page.getByTestId('test-card').filter({ hasText: 'Module 1 · Foundations quiz' }).getByRole('link', { name: 'Results' }).click();
    await expect(page.getByTestId('results-submitted')).toContainText('24');
    await page.getByTestId('copy-to-marks').click();
    await expect(page).toHaveURL(/\/teacher\/marks\?exam=[0-9a-f-]{36}/);
    expect(sql(`select e.status from exam e join online_test t on t.exam_id = e.id where t.title = 'Module 1 · Foundations quiz'`)).toBe('draft');
  });

  test('teacher releases results once the quiz closes; the student then sees the score and review', async ({ page, browser }) => {
    // Close the seeded Search quiz (and end its running attempts) as if the window had passed.
    sql(`update online_test set closes_at = now() - interval '1 minute' where title = 'Module 2 · Search quiz'`);
    sql(`update online_test_attempt set deadline_at = least(deadline_at, now() - interval '1 minute') where test_id = (select id from online_test where title = 'Module 2 · Search quiz')`);
    await loginAs(page, 'teacher');
    await page.goto('/teacher/tests');
    await page.getByTestId('test-card').filter({ hasText: 'Module 2 · Search quiz' }).getByRole('link', { name: 'Results' }).click();
    await expect(page.getByTestId('release-results')).toBeEnabled();
    await page.getByTestId('release-results').click();
    await expect(page.getByTestId('release-results')).toHaveText('Results released');
    await expect(page.getByTestId('release-results')).toBeDisabled();

    const student = await browser.newPage({ viewport: { width: 390, height: 844 } });
    await loginAs(student, 'student');
    await student.goto('/student/tests');
    await student.getByTestId('student-test-card').filter({ hasText: 'Module 2 · Search quiz' }).getByRole('link', { name: 'View result' }).click();
    await expect(student.getByTestId('test-result')).toBeVisible();
    await expect(student.getByTestId('review-question')).toHaveCount(6);
    await student.close();
  });

  test('portal stays phone-width with long unbroken text (no sideways scroll)', async ({ page }) => {
    const long = 'https://example.test/' + 'very-long-unbroken-path-segment-'.repeat(8);
    sql(`update online_test set title = 'Search quiz ${long}', instructions = '${long}' where title = 'Module 2 · Search quiz'`);
    await page.setViewportSize({ width: 360, height: 780 });
    await loginAs(page, 'student');
    for (const route of ['/student/tests', '/student']) {
      await page.goto(route, { waitUntil: 'networkidle' });
      await expect(page.locator('h2').first()).toBeVisible();
      const width = await page.evaluate(() => document.documentElement.scrollWidth);
      expect(width, `${route} scrollWidth`).toBeLessThanOrEqual(360);
    }
  });
});
