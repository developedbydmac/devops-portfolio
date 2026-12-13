# Explain-it checks

The starter code in this repo was drafted with AI. This file is how I make every piece mine.

**How each build day works**
1. Open only that day's files (listed below).
2. Retype or rewrite them in my own style. Rename anything that doesn't read right to me. Add comments in my own words.
3. Run it, break it once on purpose, and fix it.
4. Close every file and notes. Answer that day's questions out loud or on paper, from memory.
5. Write my short answers in the "My answers" box for that day and commit them.
6. Only then tick the day in the README checklist.

If I can't answer a question, that part isn't done yet.

---

## Mon Dec 21 · Domain and AWS account
Files: none yet (AWS console, Route 53)
- Why turn on MFA for the root user, and why not use root day to day?
- What is a hosted zone, and what are NS records for?
- What does the budget alarm protect me from?

My answers:

---

## Tue Dec 22 · Terraform state and keyless sign-in
Files: `infra/bootstrap/main.tf`, `infra/envs/prod/backend.tf`
- What is Terraform state, and what goes wrong if two people apply at once?
- What does `use_lockfile = true` do?
- How does OIDC let GitHub reach AWS without stored keys? Walk through the trust policy line by line.
- Why is the deploy role too broad right now, and what would least privilege look like?

My answers:

---

## Thu Dec 24 · Site live on my domain
Files: `infra/modules/static-site/*`, `infra/envs/prod/main.tf`
- Draw the request path from a browser to my page.
- Why is the S3 bucket private, and how does CloudFront still read it (OAC)?
- Why must the certificate live in us-east-1?
- Name each security header I set and what attack it helps stop.

My answers:

---

## Mon Dec 28 · Pipeline
Files: `.github/workflows/pr-checks.yml`, `.github/workflows/deploy.yml`
- What runs on a pull request vs. a merge to main, and why the split?
- What stops a broken change from reaching production?
- Why clear the CloudFront cache after a deploy?
- How would I roll back a bad deploy?

My answers:

---

## Tue Dec 29 · Visitor counter API
Files: `infra/modules/visitor-api/main.tf`, `api/visitor_counter/handler.py`
- Trace one visit from the page to DynamoDB and back.
- Why is `ADD visits :one` safe when two people visit at the same moment?
- What permissions does the Lambda have, and why only those?
- What does CORS do here, and what breaks if it's wrong?

My answers:

---

## Thu Dec 31 · Tests as gates
Files: `api/tests/test_handler.py`, `tests/smoke/site.spec.ts`, `playwright.config.ts`
- Why fake the table in unit tests instead of calling real DynamoDB?
- What does each smoke test prove about the live site?
- Why run smoke tests both before and after deploy?
- What Lighthouse score would make me block a release?

My answers:

---

## Fri Jan 1 · Monitoring and live score bar
Files: monitoring block in `infra/envs/prod/main.tf`, `status.json` step in `deploy.yml`
- How does the health check decide the site is down?
- What happens, step by step, when the alarm fires?
- Where does the score bar's data come from, and can it lie?

My answers:

---

## Sat Jan 2 · Proof
Files: `README.md`, `docs/runbook.md`
- Give the two-minute architecture walkthrough without notes. Record it once.
- What does this cost per month, and which part would grow first with traffic?
- What would I change if this had a million visitors a day?

My answers:

---

## Sun Jan 3 · Launch
- Explain how I used AI on this project in two sentences, honestly.
- What was the hardest bug or decision, and how did I solve it?

My answers:
