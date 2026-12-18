# Exatech Institution Management Platform — engineering guide

One system from enquiry to completion: leads → admissions → fees → timetable → attendance → marks → fee-gated notes, for 8 roles scoped by branch/batch.

**Source of truth for requirements & UI**
- `docs/design/exatech-prd.html` — the PRD (v1.0). Business rules in §12 are non-negotiable.
- `docs/design/exatech-platform.prototype.html` — the clickable prototype. **Every screen must match its markup, copy, layout and states.** Search it for `data-screen-label="…"` to find a screen. (The trailing script is truncated; behaviour comes from the PRD.)
- `docs/design/institution-management-platform.prd.md` — the longer source PRD (finance scenarios, data model, NFRs).

## Stack

pnpm + Turborepo monorepo. TypeScript strict everywhere.

| Path | What |
| --- | --- |
| `packages/domain` | Pure business rules (money in paise, IST dates, fee clearance, allocation, late fee, numbering, timetable conflicts, marks/grades, attendance, lead rules). Unit-tested with vitest. **Use these, never re-implement.** |
| `packages/db` | Drizzle schema (72 tables), migrations, seed. `import * as s from '@exatech/db'` gives tables + drizzle operators (`eq`, `and`, `sql`, …). |
| `packages/contracts` | Zod route contracts shared by API and web (`route({method, path, query?, body?, response})`), permissions, screens/nav, domain events. |
| `packages/ui` | shadcn-style components (Radix + cva) in the Industry "blueprint" design system. Feature code styles only through these + Tailwind tokens. |
| `apps/api` | NestJS 11 on Fastify. `src/core` = platform; `src/modules/<context>` = bounded contexts. Better Auth at `/api/auth/*`. |
| `apps/web` | Next.js 15 App Router. Same-origin: Next rewrites `/api/*` to the API. |

Infra: Postgres 16, Redis (BullMQ, cache, rate limits, SSE pub/sub), MinIO (S3) for files, Mailpit for email in dev. WhatsApp/Razorpay/Google run through adapters with dev sandboxes (no credentials needed).

## Running

```bash
pnpm install
pnpm setup:local          # build packages, create DB, migrate, seed, generate seeded files
pnpm dev                  # packages (watch) + API :4300 (+ worker loops) + web :3300
```
Open http://localhost:3300 — the sign-in page lists **demo personas** (DEMO_MODE). Mail: http://localhost:8025. WhatsApp/SMS outbox: http://localhost:3300/dev/outbox.

### Isolated environment (parallel work)
Every agent/worktree uses its own DB, ports, Redis prefix and bucket so nothing collides:
```bash
export EXA=<name> API_PORT=43NN WEB_PORT=33NN
export DATABASE_URL=postgres://localhost:5432/exatech_$EXA REDIS_PREFIX=exa_$EXA S3_BUCKET=exatech-$EXA
export WEB_ORIGIN=http://localhost:$WEB_PORT API_URL=http://localhost:$API_PORT WEB_URL=http://localhost:$WEB_PORT DEMO_MODE=true
pnpm install && pnpm setup:local
(cd apps/api && node dist/main.js > /tmp/exa-$EXA-api.log 2>&1 &)        # rebuild with `pnpm --filter @exatech/api build` after API changes, then restart
(cd apps/web && npx next dev --port $WEB_PORT > /tmp/exa-$EXA-web.log 2>&1 &)
```
`pnpm db:seed` (or `pnpm --filter @exatech/db seed`) resets demo data any time (it truncates everything); the db scripts read `apps/api/.env` when `DATABASE_URL` is not exported. Seed dates are relative to today (IST).

### Live institute data (Exatech Learning Hub)
Real data lives in **`exatech_live`**; `exatech` stays the demo database for development and e2e tests.
- Run the site on live data: `cd apps/api && node --env-file=.env.live dist/main.js` (`.env.live` is git-ignored: `DATABASE_URL=…/exatech_live`, `REDIS_PREFIX=exa_live`, `S3_BUCKET=exatech-live`, `DEMO_MODE=false`). Staff sign in by email magic link / phone OTP; no demo personas.
- Run e2e tests only against the demo stack (default `apps/api/.env`). The seed, e2e `reseed()` and `db:reset` **refuse to wipe a database marked live** (`institution.settings.live`); override only with `EXATECH_WIPE_LIVE=<db>`.
- (Re)import: `DATABASE_URL=…/exatech_live EXATECH_WIPE_LIVE=exatech_live node packages/db/dist/onboard/index.js ~/Documents/exatech-private/onboarding.json`. The JSON and the institute's spreadsheets hold personal data — keep them outside the repo (`*.xlsx`/`*.csv` are git-ignored).

### Production server (learner.exatechlearninghub.com)
Ubuntu 26.04 VPS (2 CPU / 4 GB + 4 GB swap). Everything lives under `/srv/exatech`; secrets are generated on the server in `/srv/exatech/secrets.env` and `api.env` (root-owned, never in git, never in chat).
- **Services** (systemd): `exatech-api` (:4300), `exatech-worker` (outbox, emails, jobs — **must run in production; the API does not embed it**), `exatech-web` (:3300), plus `garage` (S3 storage, :3900), `postgresql` (18), `redis-server`, `nginx`. Only 22/80/443 are open (ufw); everything else is bound to localhost.
- **Hostnames**: `learner.exatechlearninghub.com` (app) and `files.learner.exatechlearninghub.com` (storage — signed file links use `S3_ENDPOINT` directly, so it must be public). Both need DNS A records to the server and a Let's Encrypt certificate (`certbot --nginx -d learner.exatechlearninghub.com -d files.learner.exatechlearninghub.com`).
- **Deploy**: `DEPLOY_HOST=root@<server> scripts/deploy.sh` (ships committed code only, builds beside the live copy, backs up, migrates, swaps, restarts; previous copy kept in `app.prev`).
- **Backups**: `/usr/local/bin/exatech-backup` nightly 02:30 IST → `/var/backups/exatech` (14 days; restore-tested). Copy them off the server too.
- **Logs**: `journalctl -u exatech-api -u exatech-worker -u exatech-web -f`.
- **Payments**: the sandbox gateway is refused in production. Online payment stays off until `RAZORPAY_KEY_ID/SECRET/WEBHOOK_SECRET` are set in `api.env`.
- **2-step verification** is currently OFF on production (`DISABLE_2FA_ENFORCEMENT=true` in `api.env`; the API logs a warning at every start). Remove that line and restart `exatech-api` to force it again on the owner and finance roles; anyone who enrolled themselves still uses it.
- **Password sign-in** (Password tab on /sign-in) exists for accounts an administrator gave a password; nobody can register. Give or reset one on the server (password from the environment, never the command line): `EXA_NEW_PASSWORD='…' node apps/api/dist/scripts/set-password.js <email> --temporary` (`--temporary` forces choosing a new one at next sign-in; `--check` verifies without signing anyone in). Setting a password signs the account out everywhere. Wrong guesses: 5 per address and 30 per IP per 15 min (Redis; the IP comes from nginx's `X-Real-IP`). New-password rules live in `passwordProblem()` in `auth.service.ts`. While `mustChangePassword` is set the API refuses everything except `/api/me` (`PASSWORD_CHANGE_REQUIRED`).
- **Student passwords**: Branch Admin / Super Admin set a student's initial password from the student drawer (**Set password**; temporary by default → forced change at first sign-in). Students sign in on the Password tab with email, mobile or admission number. Every role can change their password later from the account menu.
- **Fee reductions** (referral / special / scholarship / other): given from a fee account (**Give a discount**, `finance:discount.approve`) or chosen in the admission wizard. Approval limits count the *cumulative* reduction against the course list price (Finance >10%, Super Admin >20%); only unpaid fee can be reduced (paid money is a refund); one pending request per student blocks other discounts. Applied discounts reuse `instalment.waived`, post a ledger credit, lower `enrollment.feeTotal` and are recorded in `fee_discount` (register + Finance dashboard panel + `GET /api/finance/discounts`). Logic: `apps/api/src/modules/finance/discounts.service.ts`; pure helpers in `packages/domain/src/fees.ts`.
- **Online MCQ tests** (PRD P1 online quizzes): teachers build them at `/teacher/tests` (`teaching:marks.enter`: draft → publish, unpublish while nobody has started, extend the closing time, release results, **Copy scores to Marks** creates a *draft* exam so §12's two-step publishing still applies). Students take them at `/student/tests` (one attempt; time = min(start + duration, closing time); questions/options shuffled per student; answers saved per tap; auto-submitted when time runs out, finalised lazily on the next read). Scores are always computed from the saved answers (`scoreAttempt` in `packages/domain/src/online-tests.ts`), never stored; the answer key reaches the browser only in the review after the test closes. Tables `online_test`, `online_test_question`, `online_test_attempt` (Teaching owns tests; Portal writes attempts). Logic: `apps/api/src/modules/teaching/tests.service.ts`, `apps/api/src/modules/portal/tests.service.ts`.
- **Email**: sign-in links need `RESEND_API_KEY` (or `SMTP_*`) and a verified `MAIL_FROM` in `api.env`, then `systemctl restart exatech-api exatech-worker`.
- Import data on the server: copy the JSON there (chmod 600) and run `node packages/db/dist/onboard/index.js <file>` as the `exatech` user with `api.env` loaded (needs `EXATECH_WIPE_LIVE=exatech_live` once the database is marked live).

### Demo personas (seed)
Deepu S Nath (Super Admin, `deepu@exatech.test`) · Priya Varghese (Branch Admin TVM + Teacher DA-C, `priya@`) · Meera Pillai (Sales, `meera@`) · Sanjay Kumar (Sales Manager TVM + Teacher FS-B/FS-C, `sanjay@`) · Joseph Mathew (Finance TVM·EKM + Branch Admin EKM, `joseph@`) · Rema Nair (cashier, `rema@`) · Nithin Raj (Teacher DM-A Search·SEO / DM-B Paid media, `nithin@`) · Anjali Menon (Student DM-A, TVM-DM-2027-00142, instalment 2 ₹15,000 overdue → fee-gated notes **locked**, `anjali.menon@example.test`) · Suresh Menon (Parent of Anjali + Rohan, `suresh.menon@example.test`). Rohan Menon (FS-B, TVM-FS-2027-00098) ₹15,000 overdue 10 days, attendance ~69%, 2 assignments missed. Admissions queue: Aiswarya Suresh (FS-C, 22% → waiting Super Admin), Divya Pillai (DM-B, ready for Branch Admin), Kiran Thomas & Neha George (Finance queue), Ashwin Mohan (returned to Sales).

## Architecture rules

- **Modular monolith.** One API + one worker (same codebase). Bounded contexts in `apps/api/src/modules/*`. A module owns its controllers/services and the tables it is the system of record for. It may *read* any table; it writes other contexts' tables only through events (or the documented exceptions below).
- **Events** (`core/events/event-bus.ts`): `await events.emit(tx, 'AdmissionApproved', payload)` inside your transaction. In-transaction subscribers (`events.onTx(type, fn)`) keep data consistent (they commit/rollback together). Async subscribers (`events.onAsync(type, 'unique-name', fn)`) run in the worker via the transactional outbox for side effects (notifications, WhatsApp, PDFs) — must be idempotent. Register subscribers in a service's `onModuleInit`.
- **Role × scope on the server for every query.** Use `@Can('perm:key')` on every endpoint and scope every list with `inBranchScope(table.branchId)` / `ScopeService` (teacher batches, student enrollment, parent children). The UI only hides what the server already refuses.
- **Money** is integer paise (`@exatech/domain` `rupees()`, `formatINR()`, `formatINRCompact()`). Never floats. Business amounts round to whole rupees.
- **Dates**: calendar dates are `YYYY-MM-DD` strings in IST (`todayIST()`, `addDays()`, `formatDayMonth()`…); instants are `Date`/ISO strings. Display IST.
- **Append-only**: `ledger_entry` and `audit_log` reject UPDATE/DELETE (DB trigger). Finance never deletes: void/reverse with a reason.
- **Audit every write**: `await audit.log(tx, { action, kind, entityType, entityId, entityLabel, summary: 'before → after', branchId })` in the same transaction.
- **Gap-free numbering**: `numbering.next(tx, branchId, 'receipt', fy)` + `formatNumber(pattern, …)`.
- **Notifications**: `await notify.notify(tx, { userIds, category, title, body, link, whatsapp?: {body}, email?: {subject, body} })`. Realtime query invalidation after commit: `notify.invalidate(tx, branchId, [['finance'], ['students']])` / `notify.invalidateUsers(tx, userIds, keys)`.
- Documented cross-context writes: the **Portal** module (BFF for students/parents) writes student-owned rows (submissions, announcement reads/acks, parent messages, PTM requests). Timetable (Academics) and attendance (Teaching) both write `class_session` (different columns). Exam status: Teaching (draft→submitted, recall) and Academics (publish/return).

### API patterns (copy `src/core/audit/audit.controller.ts`)
```ts
@Controller()                                   // no prefix — contract paths are absolute
export class LeadsController {
  constructor(private readonly db: Db, private readonly leads: LeadsService) {}

  @Endpoint(salesContract.createLead)           // binds method+path, validates response
  @Can('sales:leads.create')                    // any-of permission check
  async create(@Input() { body }: Args<typeof salesContract.createLead>) {   // body/query parsed by zod
    return this.leads.create(body);             // thin controller, logic in services
  }
}
```
- Transactions: `await this.db.tx(async (tx) => { … })` (never `db.db.transaction` — `afterCommit` hooks depend on it).
- Errors: throw `invalid('Room 2 is taken by UX-A 14:00–16:00', { room: '…' })`, `forbidden()`, `notFound('Batch')`, `conflict()` from `core/errors`. Messages are shown verbatim in the UI — make them specific.
- Context: `ctx()` → `{ userId, userName, roleKey, permissions, selectedBranchId, membershipBranchIds, readOnly, … }`; `branchScope()`, `assertInScope(branchId)`, `assertBranchAccess(branchId)`.
- Raw SQL params: pass `Date` as `.toISOString()` (postgres-js cannot bind Date in raw `sql\`\``). Drizzle query builder handles Dates fine.
- Files: `FilesService.store(tx, {buffer, filename, purpose, ownerUserId})` (validates by magic bytes), `signedUrl(fileId, 300)`. PDFs: `DocumentKit` (`core/documents/document-kit.ts`) — header, keyValues, table, barcode (Code 128), qr, watermark, footer; ₹ renders correctly.
- Jobs: `QueueService.add('imports'|'reminders'|'documents'|'maintenance', name, data)` and register processors with `queue.process(name, fn)` in `onModuleInit`.
- Register controllers/providers in your module file (`modules/<name>/<name>.module.ts`). Core services are global — just inject them.
- After API changes: `pnpm --filter @exatech/api build` (tsc, must be clean) and restart `node dist/main.js`.

### Contracts
Put your module's schemas in `packages/contracts/src/modules/<module>.ts` and add one `export *` line to `packages/contracts/src/index.ts`. Rebuild: `pnpm --filter @exatech/contracts build`. Response schemas use `zInstant` for timestamps (handlers may return `Date`), `zPaise` for money, `zDate` for calendar dates. Prefer computing display-ready fields on the server (labels, tag variants as enums) so screens stay thin.

### Web patterns (copy `src/app/(app)/audit/page.tsx` + `src/features/audit`)
- Route file (`src/app/(app)/<path>/page.tsx`) is thin: server prefetch of the primary query(s) then render the feature screen:
  ```tsx
  export default function Page() {
    return <Prefetch queries={[q(salesContract.pipeline, { query: {} })]}><PipelineScreen /></Prefetch>;
  }
  ```
- Feature code lives in `src/features/<feature>/{components,hooks,…}` with an `index.ts` public API. **Route files import the screen from its component file** (`@/features/sales/components/leads-screen`), never the barrel — a barrel imported from a server component puts the whole feature into that route's client JS.
- Data: `useApi(contract, { params, query })` and `useApiMutation(contract, { invalidate: [['sales']], success: 'Lead created' })`. Query keys are path segments (`['api','sales','leads',…]`) — invalidate by prefix. Money/marks: invalidate, never optimistic. Attendance taps / visibility toggles may be optimistic.
- Me/permissions: `useMe()`, `useCan('finance:payment.collect')`, `useBranch()`. Detail panels: `useDrawer().open('student' | 'teacher' | 'branch' | 'exam', id)`; drawer components use `<DrawerLayout kicker title sub tag>`.
- UI kit (`@exatech/ui`): `Page`, `PageHeader`, `Grid`, `Card` (blueprint corners by default; `tone` = white|line|tint|surface|ink|accent|dashed; `pad`), `CardButton`, `CardHead`, `Kicker`, `CardTitle`, `CardBody`, `CardMeta`, `Stat`, `Bar`, `Button` (`variant` primary|secondary|ghost|ink|white, `size` sm|md|lg|xl|icon, `blueprint` for the main CTA, `loading`), `Tag` (accent|neutral|outline|ink|solid|plain), `Input`, `Textarea`, `Select` (native), `Field` (label+error, auto-associated), `Seg`, `Checkbox`, `Radio`, `Table/TH/TD/TR/TableScroll/Sub/Mono`, `Dialog` (kicker/title/footer), `Sheet`, `Popover`, `Icon` (prototype icon set), `toast()` (with `undo`), `Issue` (Blocked/Needed/OK lines), `Row`, `LinkButton`, `EmptyState`, `Skeleton`.
- Tokens: `text-ink`, `bg-surface`, `border-divider`, `bg-accent`, `text-accent-700`, `bg-accent-100`, `text-neutral-600`, `font-heading`, `font-mono`, `tabular`. Overdue/attention states use **ink** (dark), not red — as in the prototype.
- Staff screens are desktop-first (sidebar collapses < 900 px; tables scroll horizontally with `TableScroll minWidth`). Portal screens (teacher/student/parent) are mobile-first inside a 480 px column with bottom nav; touch targets ≥ 44 px (`size="lg"`/`min-h-11`).
- Every blocking validation states its reason inline (`<Issue kind="blocked">…`). Disabled buttons need a visible reason nearby.
- No `any`, no hard-coded demo data in UI: everything comes from the API. Empty, loading (skeletons sized to content) and error states for every list.
- **Validation is the API's job.** In the browser `zod` is aliased to an inert stub (`src/lib/zod-browser.js`) — contract schemas exist only for types, and `.parse/.safeParse` throw. Send the input and show the API's per-field messages: `onError: (e) => setErrors(apiErrors(e))`. Simple presence checks (e.g. "Enter the capacity") can stay inline.
- **Bundle budget: 180 kB first-load JS per route** (PRD NFR) — check the `next build` table. Load anything not needed for first paint with `next/dynamic` (dialogs opened by a tap, success animations, the ⌘K palette). Only `/sales/pipeline` exceeds it (214 kB: `motion` for the PRD's spring-physics card drag).

## Quality bar (definition of done for a screen/flow)
1. Matches the prototype screen (layout, copy, columns, actions, states) and the PRD rules.
2. API endpoints have `@Can`, branch/scope filtering, zod-validated input, audit rows for writes, notifications/events where the PRD says so.
3. `pnpm --filter @exatech/api build` and `cd apps/web && npx tsc --noEmit` are clean.
4. Playwright spec `apps/web/e2e/<module>.spec.ts` covers the main journeys **and passes** against your running stack (`cd apps/web && WEB_URL=… npx playwright test e2e/<module>.spec.ts`). Use `loginAs(page, persona)` from `e2e/fixtures.ts`; the auto `guard` fixture fails on console/page errors. Tests must be re-runnable: reseed (`pnpm --filter @exatech/db seed`) before a run if a test mutates data, or make assertions robust to repeats.
5. Screenshots checked by eye (`node apps/web/scripts/shot.mjs <email> <path> out.png [w h]`).

## Gotchas
- zsh: never name a shell variable `path` (it is tied to `PATH`).
- `@exatech/db`, `@exatech/contracts`, `@exatech/domain` are consumed from `dist/` — rebuild them after edits (`pnpm --filter <pkg> build`). Contracts and domain build twice: CommonJS (`dist/`, the API) and ESM (`dist/esm/`, the web — tree-shaken, `sideEffects: false`). After changing package.json/exports, delete `apps/web/.next/cache` or webpack may keep resolving the old build.
- Drizzle uses `casing: 'snake_case'`; TS field names are camelCase.
- `numeric({mode:'number'})` columns come back as numbers; raw `sql` counts come back as strings — wrap with `Number()`.
- Next.js 15: `params`/`searchParams` in pages are Promises.
- The API runs worker loops in-process in dev (EMBED_WORKER default); async event handlers run there.
- Drizzle: in a single-table select, `${table.col}` inside a `sql\`…\`` subquery renders **unqualified** and can bind to the subquery's own column (e.g. a count that is always 0). Qualify explicitly (`sql\`… where m.material_id = material.id\``) or alias the outer table.
- Shared machine: name temp/pid/log files with your module prefix (`/tmp/exa-<module>-api.log`) and kill only the PIDs you started.
