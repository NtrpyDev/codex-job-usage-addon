# Codex Job Usage

For each distinct user task/job, track Codex token usage and estimated USD cost with `codex-job-usage`.

- Start a snapshot before beginning substantive work: `codex-job-usage start "<short-task-label>"`.
- Finish the snapshot immediately before the final response: `codex-job-usage finish "<short-task-label>"`.
- Include the job delta tokens, job delta cost in USD, and today total from the command output in the final response.
- Treat one completed user request as one job. If the user explicitly splits work into multiple jobs, start and finish each one separately.
- If the command fails, say so briefly and continue the user task.

Known limitation: the final response tokens may not be included because the finish snapshot is taken before the final answer is sent.
