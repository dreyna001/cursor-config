# LLM context budgets

Apply this reference when you add, change or review application model calls,
prompt assembly, conversation history, agent tool loops, retrieval packing or
model selection. It tells you how to keep each request inside the model's
context window.

This reference sets the method. Each application's LLM runtime contract sets
the numbers. Production calls go through Amazon Bedrock, Azure OpenAI or a
hosted local model server such as vLLM. They do not go directly to a model
vendor's API. [LLM efficiency](llm-efficiency.md) still applies. Do not cut
evidence to lower cost or to make a request fit.

## Terms

| Term | Meaning |
| --- | --- |
| Context window | The maximum number of tokens that the model API accepts for one request, input and output together. |
| Reserve | The tokens kept free for output, thinking, and schema, tool and repair overhead. |
| Input budget | The maximum number of input tokens that the application permits for one request. |
| Size check | A count of the full serialized request before dispatch, compared to the input budget. |
| Turn | One message in a conversation: one user message or one model reply. |
| Compaction | The replacement of older conversation turns with a summary or with pointers to the original turns. |
| Helper call | A model call that supports a main call, for example rerank, query rewrite, compaction or answer verification. |

## Model capability catalog

Each application keeps its own versioned catalog of model capabilities. All
applications use the same catalog schema. The key of each entry is the
exact deployment target. Use the Bedrock model ID or inference profile ID, the
Azure OpenAI deployment name, or the hosted local model name. A vendor
model name or a family name is not a key.

Each entry has these fields:

- `context_window_tokens`, with the source and the date of verification.
- `max_output_tokens`.
- `thinking_tokens`. Use 0 when the call does not use thinking.
- `token_counter`: `endpoint:<name>`, `tokenizer:<name>` or `estimate:<method>`.
  The section "Token counting" describes the three methods.
- `estimate_margin`, with the fixture and the date of measurement.
- `verified`: true only when a provider document or a live check shows the window.

Apply these rules:

1. Add an entry for each model that the application calls. This includes main,
   helper, fallback, vision and embedding models.
2. Check the catalog when the application starts. If a configured model has
   no entry, stop the start with an error.
3. Use the entry of the model that receives the request. A helper model does
   not use the entry of the main model.
4. An operator setting can lower a verified limit. It cannot raise the limit
   above the verified window.
5. An application ceiling, for example 300,000 tokens, never raises a smaller
   verified model limit.

## Budget formula

Use one formula for every call:

```text
reserve      = max_output_tokens + thinking_tokens + overhead_tokens
input_budget = min(floor(context_window_tokens * utilization_target),
                   context_window_tokens - reserve)
```

- Count each part of the reserve one time only.
- `overhead_tokens` covers schemas, tool definitions and repair instructions.
  The default is 2,048. The application contract can set a different value.
- The default `utilization_target` is 0.80. The application contract can set
  a different value.
- Use the same formula for the size check, for evidence packing and for the
  compaction trigger. Do not keep a second formula in another module.

## Token counting

Use the first method that is available for the exact deployment target:

1. The token-count endpoint of the deployment path. Use Bedrock CountTokens for
   Bedrock models that support it. Use the `/tokenize` endpoint for vLLM.
2. The exact tokenizer for the deployed model version. Use this for Azure
   OpenAI deployments and for Bedrock models without CountTokens support.
3. A conservative estimate: a stated estimator multiplied by `estimate_margin`.

Use method 3 only when methods 1 and 2 are not available. For method 3,
measure the margin against the usage that the deployment returns, with captured
requests. Record the fixture, the date and the result. Measure the margin again
when the model or the deployment path changes.

Count the full serialized request that goes to the provider. This includes the
system instructions, tool definitions, response schemas, history, retrieved
content, images and attachments.

Log the estimate and the actual provider input tokens for each call. Do not mix
two estimators in one budget calculation.

## Technique for each call type

| Call type | Technique | Compression |
| --- | --- | --- |
| Conversation | Keep recent turns word for word. Compact older turns. Retrieve evidence for each turn. Reserve space for evidence before you add history. | History only |
| Single-request analysis or generation | Send all required evidence. Rank advisory context and pack it into the remaining budget. Split independent items into batches. | None. Do not summarize or cut required evidence. |
| Map-reduce over a large evidence set | Use it only when the contract defines the output of each part and the merge step. Each part keeps its source references. | None inside a part |
| Agent tool loop | Set a size limit for each tool result. Return page handles or record IDs instead of raw bulk data. Do a size check before each turn. Compact the history or request a final answer before the window is full. | History only |
| Helper call | Use declared input limits, and do a size check against the helper model's own entry. If the contract permits, keep the deterministic order when the helper fails. | Declared limits only |
| Embedding | Split the input into chunks that fit the embedding model's token limit. Count with that model's tokenizer. | None |
| Prompt caching | Use it to lower cost and latency. Caching does not change the input budget. | Not applicable |

## Conversation compaction

1. Start compaction when the assembled request is larger than
   `compaction_threshold * input_budget`. The default `compaction_threshold`
   is 0.75. The application contract can set a different value.
2. Keep the most recent turns word for word. The application contract sets the
   number of turns. The minimum is 4.
3. Keep these items word for word or as exact references: analyst corrections,
   decisions, open questions, source references and superseded assessments.
4. Label the summary as working state. A summary is not evidence.
5. Do a size check on the compaction call itself. If the transcript is too large
   for one call, compact it in parts, oldest first.
6. Give every older turn to the compaction step. A recent-turn window must not
   remove turns before compaction can read them.
7. Bind each compaction result to its session and its transcript revision. Keep
   the original history. On failure, keep the previous compaction result.
8. If the request still does not fit after compaction, stop and return an
   explicit limit result.

The application can use an LLM summary or an extractive method that keeps
selected original turns. The contract states which method each flow uses.

## Overflow

- Do a size check before dispatch for every call, including helper calls.
- When a request does not fit, do one of these two things:
  1. Return an explicit error that names the limit and the size.
  2. Run one shrink-and-retry step that the application contract defines. The
     result must tell the user which content the model did not receive.
- Treat a provider context-length error as a failure. Treat a provider stop for
  output length as a failure. Neither is a partial success.
- Do not silently cut required evidence. The application contract must declare
  each input limit on advisory or helper content. The output must tell the user
  when the application left content out.
- Do not change to another model, endpoint, region or cloud to use a larger
  window.

## Verification

- Test the budget formula for each catalog entry, at the limit and one token
  above the limit.
- Test that each helper call goes through the size check.
- Test the compaction trigger with thinking enabled and with thinking disabled.
- Compare the estimate with actual provider usage on captured requests. Record
  the result in the application's evidence records.

## Application runtime contract

Each application's LLM runtime contract states these items:

- The location of the model capability catalog.
- `utilization_target`, `overhead_tokens` and `compaction_threshold`.
- The number of recent turns that each conversation flow keeps.
- The compaction method that each conversation flow uses.
- Each declared input limit on advisory or helper content.
- The shrink-and-retry step, if the application has one.
