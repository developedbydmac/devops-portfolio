# Runbook

Fill this in on Feb 13. One section per alert.

## Site down alarm (portfolio-site-down)
1. Open the site in a private window. Does it load?
2. Check the last Deploy run in GitHub Actions. If it failed or changed something, re-run the previous good commit.
3. Check CloudFront in the AWS console for errors.
4. Write what happened and the fix under "Incident log" below.

## Budget alert
1. Open AWS Cost Explorer, group by service.
2. Find what grew, and fix or remove it.

## Incident log
| Date | What broke | Cause | Fix |
|------|-----------|-------|-----|
