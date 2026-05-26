---
name: job-usage
description: Use when Codex should track or report token/cost usage for completed tasks, jobs, or requests using ccusage and the bundled codex-job-usage helper.
---

# Job Usage

Use `codex-job-usage` to measure per-job Codex token usage and estimated USD cost.

## Workflow

At the beginning of a user task:

```bash
codex-job-usage start "<short-task-label>"
```

At the end of a completed task, immediately before the final response:

```bash
codex-job-usage finish "<short-task-label>"
```

Include the reported delta tokens, delta cost, and today total in the final response.

## Notes

- A job is one successfully completed user request or distinct task boundary.
- This uses `ccusage codex daily --json` snapshots and diffs the totals.
- If multiple Codex sessions run at once, the delta can include usage from those sessions too.
- The final response tokens may not be included because the finish command runs before the final answer is sent.
