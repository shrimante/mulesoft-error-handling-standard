# Architecture: Safe Responses vs Detailed Logging

A core tenet of this standard is preventing the leakage of internal infrastructure information to the public internet, while simultaneously ensuring Tier-2 support teams have maximum visibility.

## The Dual-View Strategy

When an exception occurs in Mule, the Global Error Handler performs two separate parallel actions:

### 1. The Operator Log View (Internal)
Using the standardized logging accelerator, we intercept the error and dump an enriched JSON payload strictly into the application logs (e.g., `stdout` to Splunk). 

This view contains:
- The actual Java exception stack trace
- The `downstreamSystem` failing endpoint URL
- Unmasked error details regarding DataWeave execution failures
- The `retryable` internal flag status

### 2. The Consumer Response View (External)
Before responding to the HTTP listener, the DataWeave script strips out all variables, stack traces, and internal connectivity metadata. 

This view enforces:
- Generic `userMessage` fallback phrases (e.g., "An unexpected system error occurred.") for any 500-level error.
- The `supportReference` field maps to a generic IT service desk ticket pattern or purely exposes the shared `correlationId`.
- Hiding the fact that it was a Database vs Salesforce vs SAP failure behind a generic 502/503 HTTP status.

## Error Propagation vs Continuation

### When to use `On-Error-Propagate` (Default)
In Experience and Process APIs, use `on-error-propagate`. The transaction fails, the HTTP listener responds with 4xx/5xx, and the caller is informed that their request died.

### When to use `On-Error-Continue`
Use `on-error-continue` inside explicit nested scopes (e.g., Batch Processing blocks or resilient parallel For-Eaches) where a single record failure should *not* crash the entire orchestration loop. The standard provides a specific subflow `error-handling-safe-continue-subflow` to execute the dual-view logging without failing the parent transaction.
