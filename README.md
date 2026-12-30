# Growth Radar & Growth Cockpit

A responsive browser prototype for an AI-assisted brand growth operations workspace. **Growth Radar** surfaces market and account opportunities; **Growth Cockpit** provides the operating view for pipeline, execution, conversion and risk.

## Open the prototype

Open `index.html` directly, or enable GitHub Pages:

1. Open **Settings → Pages**.
2. Select **Deploy from a branch**.
3. Choose the default branch and `/(root)`.
4. Save and open the Pages URL after deployment completes.

## Account intelligence and discovery

The prototype now has two distinct account acquisition paths:

1. **Global market signals:** configure geography, industry, signal category and lookback period. The UI defines the discovery request and intended evidence workflow. Live news, hiring, funding, company and intent-data providers are not yet connected.
2. **Your account sources:** import a CSV account list in the browser. Excel/XLSX parsing, Google Sheets, Excel Online, Firebase/Firestore, Salesforce, HubSpot and custom APIs are represented as connection targets and require secure backend connectors.

**On-demand account lookup:** enter a company name or domain (for example Lenovo or ServiceNow) to create an enrichment request. The production brief is designed to cover company profile, products, geography, leadership, recent news, hiring, investment, marketing footprint, technology stack, competitors and growth hypotheses, with evidence links and dates. The current front-end displays a research template and pending status; it does not claim to have fetched or verified live account intelligence.

## Product experience and operating story

The product is organised around one connected growth journey rather than a set of unrelated screens:

**Discover → Validate → Activate → Convert → Grow**

1. **Discover — Growth Radar:** identify where demand may be emerging. Use market/geography, industry, signal and lookback criteria; import a target universe; request account enrichment; review fit and intent indicators. Radar is the discovery and evidence layer, not the sales pipeline.
2. **Validate — Research & qualification:** select an account and run the guided Scout → Research → Signal steps. Check the business trigger, fit, likely need and stakeholders before spending sales effort. The workflow runner keeps the selected account in context.
3. **Activate — Account workspace:** promote an account from Radar into the shared account record. Assign an owner, stage, priority, indicative value, next action and due date. The same record is used by the Cockpit, workflow, activity history and revenue analysis.
4. **Convert — Growth Cockpit & Revenue Intelligence:** Growth Cockpit is the operating control tower for ownership, next actions, overdue work and pipeline momentum. Revenue Intelligence analyses open and weighted pipeline, expected close month, ageing, stage mix, owner performance, closed wins and lost reasons.
5. **Grow — Customer lifecycle:** connect the new-customer outcome to onboarding, retention, expansion, advocacy and winback activities.

**Growth Radar answers “where should we look?” Growth Cockpit answers “what is happening, who owns it, what happens next, and what revenue could result?”** The journey strip on the Radar, Cockpit and workflow screens links these steps. A promoted account remains selected when moving into the guided workflow so users can continue with the same account rather than restarting elsewhere.

- **Shared workspace:** one account record feeds prospects, AI agent roles, guided workflows, activity and change history, lifecycle, revenue intelligence, approvals and consolidated CSV export.

## Account data layer and cloud-readiness

The prototype now migrates account records into a versioned `dp_accounts_v2` browser store and assigns stable account IDs. It consolidates duplicate records by normalized company name (or domain where present), preserves existing activity history, and keeps the legacy prospect key available for compatibility with the current screens. Account 360 saves update the shared account collection.

**Current runtime boundary:** this is still local-first browser persistence. The app does not yet have cross-device sync, hosted authentication, server-side conflict resolution or live CRM connectivity. A stable ID and a central data contract are foundations, not a deployed cloud database.

A Supabase/Postgres schema contract is included at `backend/supabase-schema.sql`. It defines owner-scoped accounts and account activities, indexes, uniqueness constraints and row-level security policies. To activate cloud persistence, a Supabase project must be provisioned, the SQL applied, authentication configured, and a secure authenticated client adapter integrated. Do not put a Supabase service-role key in browser code. The schema file is not a live database connection.

## Unified Account 360 workspace

**Account 360** is the shared account workspace behind Growth Radar and Growth Cockpit. Open it from an account row in either the Radar discovery queue or the Cockpit account workspace. If a Radar-only account is opened before promotion, the prototype creates its local Cockpit account record so the same account can continue through qualification and execution.

The Account 360 view brings together:
- **Profile and qualification:** industry, website/domain, geography, ICP fit, buying signal, qualification status and research notes.
- **Evidence context:** Radar source, signal, fit and evidence URLs carried into the account record. Evidence remains user-supplied/imported or pending; the prototype does not independently verify it.
- **Commercial execution:** pipeline stage, priority, owner, opportunity value, next action, due date, expected close date and lost reason.
- **Customer lifecycle:** prospect, onboarding, active customer, at risk, expansion, advocacy or churned.
- **Activity and change history:** manually logged calls, meetings, emails, research, blockers and internal notes, plus stage/owner changes.

Saving Account 360 updates the browser-local prospect record used by the account workspace, Growth Cockpit and Revenue Intelligence. When a matching Radar record exists, its local intelligence fields are updated as well. The workflow selector and existing account activity views continue to use the same prospect record. This is a shared local-browser record model, not a server-side master database: it does not sync across browsers or devices, and it is not a CRM integration.

## Growth Radar → Growth Cockpit handoff

Accounts in the Radar discovery queue can be promoted into the shared Prospects workspace with **Send to Cockpit**. Each opportunity has an editable handoff record with stage (Discovered, Qualified, Opportunity, Evaluation, Proposal, Negotiation, Won or Lost), priority, accountable owner, estimated opportunity value (INR lakh), next action and due date. The Growth Cockpit displays a prioritised handoff queue; the Prospects workspace supports editing and filtering by stage. Handoff fields are saved with the account in browser localStorage and included in the consolidated CSV export. These are local demo records, not CRM writes or live pipeline updates. The Opportunity Management layer adds a due-action queue with overdue/due-soon highlighting, calculated open/overdue/won and closed-account win-rate metrics, manual account activity notes, and an account-level activity timeline. Stage and owner changes are automatically timestamped in each account's history. Activity history is stored locally with the prospect record; it is not a central audit log and does not sync across browsers or devices.

## Sample data and transparency

The prototype is preloaded with a fictional 12-account portfolio across retail, consumer goods, technology, financial services, healthcare, mobility, food and manufacturing. Sample records include fit and intent scores, buying signals, lifecycle stages, illustrative opportunity values, account owners and last-updated labels. Dashboard aggregates (including funnel, pipeline, retention and activity figures) are also illustrative demo metrics intended to make the screens testable and comparable during product review. They are not actual company performance, sourced market intelligence, forecasts or customer records. The UI labels sample/demo data; imported user records remain separate from the seeded portfolio.

## Implemented workspace

- **Growth Cockpit:** growth KPIs, funnel, pipeline by stage, execution pulse, agent team, priority account watchlist and opportunity accountability.
- **Opportunity management:** due/overdue action queue, stage and owner change history, manually logged account activity, open/overdue/won counts and a win rate calculated from locally tracked Won/Lost accounts.
- **Growth Radar:** global market signal criteria, sample signal summary, CSV import, source connection entry points and on-demand company lookup brief template.
- **Account export:** download a consolidated CSV with account details, source, lead stage, fit scores, signals, available research fields, evidence URLs/dates, workflow progress and related approval items. The CSV is UTF-8 with BOM for spreadsheet compatibility and opens in Excel.
- **Prospects:** search, fit-score filtering and add-account interaction.
- **AI agents:** six role-defined agents with responsibilities and example outputs.
- **Workflows:** interactive Scout → Research → Signal → Drafter sequence, account selection, step completion, output preview, reset and activity history.
- **Lifecycle:** awareness, onboarding, conversion, retention, advocacy and winback.
- **Analytics:** illustrative funnel conversion and trend metrics.
- **Approvals:** human approval centre with approve/decline decisions.
- **Settings:** governance boundaries and integration status.

## Agent roles

1. **GTM Scout** — account discovery and ICP matching.
2. **Research & Account Brief** — company context, stakeholders and opportunity hypotheses.
3. **GTM Drafter** — personalised outreach and campaign content drafts.
4. **Signal & Qualification** — fit/intent prioritisation and next-best-action recommendations.
5. **Lifecycle & Retention** — churn-risk, renewal, expansion and advocacy signals.
6. **Deal & Pipeline Reporter** — pipeline movement, blockers and follow-up visibility.

## Workflow behaviour

The workflow runner executes four ordered demo stages for a selected account. Each step produces a visible output and is recorded in browser local storage. The Drafter stage enables the option to send the draft to the approval centre. Approvals are explicit demo decisions; they do not send messages or change external systems.

Prospects, approval decisions, workflow progress and workflow activity are persisted in the current browser using local storage. Clearing browser storage or using another browser/device will remove or not show those local demo records.

## Important boundaries

This is a **front-end prototype**, not a production AI platform. The workflow outputs are deterministic illustrative examples based on the sample account fields. They are not generated by a live language model and are not verified research.

No external AI provider, CRM, CDP, web research, intent-data, email, advertising, analytics or revenue platform is connected. No outbound communication is sent, no external CRM records are updated, and no commercial offer is made.

## Production integration path

To turn the demo runner into live agents, the next implementation requires:
- A secure backend/API layer; provider keys must never be placed in browser JavaScript.
- Selected LLM and web/company research providers.
- CRM/CDP and marketing platform credentials plus field mappings.
- Authentication, workspace roles, audit logging and approval permissions.
- Server-side persistence, retry/error handling, rate limits and observability.
- Data-source citations and freshness metadata on research and buying signals.

The current UI and workflow sequence provide the interaction model for those integrations; they do not imply that integrations are already active. The seeded account portfolio and aggregate metrics are fictional demonstration values.

## Technology

Vanilla HTML, CSS and JavaScript. No build step or package installation is required.
