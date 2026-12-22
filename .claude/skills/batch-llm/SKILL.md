---
name: batch-llm
description: Run LLM classification or extraction at large volume (thousands of items) using a small evaluation set first and Anthropic's Batch API to cut cost. Use for batch jobs.
---

# Batch LLM jobs

## Required order
1. **Eval set first**: set aside ~50 hand-labeled (or reviewed) rows, including the hard cases, and measure accuracy before scaling. Keep some of them unseen while tuning the prompt, to get an honest final number. Never run 50,000 without this.
2. Iterate the prompt on the eval set until the metric is acceptable. Record the prompt and metric in `docs/`.
3. **Batch script**, versioned, with:
   - streaming reads (don't load everything into memory)
   - incremental output + checkpoint to resume after a failure
   - response format validation (JSON schema) and a failure count, including refusals and truncated answers (`stop_reason`)
   - a `custom_id` per item: batch results can come back in any order
   - idempotency (re-running doesn't duplicate)
4. **Batch API** (Anthropic's Message Batches): asynchronous processing at a lower cost, ideal when you don't need an immediate response. Check the current documentation for limits and format.
5. Sample 100 results from the final batch and check them by hand before using the data.

## Cost
Compute `items × average tokens × price` from a real sample before launching, and confirm with the user.

## Security
API key in an environment variable. Personal data: minimize what is sent and respect the project's privacy policy.
