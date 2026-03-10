# Sample Error Responses

All REST APIs must adhere to this exact canonical JSON structure. Notice the difference in verbosity based on the scenario.

## Scenario 1: Missing Mandatory Field (400 Bad Request)
This typically occurs at the APIKit router validation phase.

```json
{
  "timestamp": "2023-11-20T08:35:12.441Z",
  "correlationId": "887a4100-8772-11ee-b9d1-0242ac120002",
  "applicationName": "order-process-api",
  "apiLayer": "Process",
  "error": {
    "code": "VAL-400-001",
    "category": "VALIDATION",
    "message": "Bad Request. The request failed schema validation.",
    "userMessage": "Please check your payload. A mandatory field is missing or incorrectly formatted.",
    "downstreamSystem": null,
    "retryable": false,
    "supportReference": "CORR-887a4100-8772-11ee-b9d1-0242ac120002",
    "details": [
      {
        "path": "/body/shippingAddress",
        "message": "shippingAddress is a required object."
      }
    ]
  }
}
```

## Scenario 2: Legacy SAP Backend Timeout (504 Gateway Timeout)
This occurs when a System API calls an underlying legacy system that hangs. Notice how the internal Java timeout trace is **omitted** from this payload, but the correlation ID stays intact.

```json
{
  "timestamp": "2023-11-20T08:40:01.112Z",
  "correlationId": "4f1c9800-8773-11ee-b9d1-0242ac120002",
  "applicationName": "sap-customer-system-api",
  "apiLayer": "System",
  "error": {
    "code": "DCT-504-001",
    "category": "DOWNSTREAM_TIMEOUT",
    "message": "Gateway Timeout. An underlying system failed to respond.",
    "userMessage": "We are currently experiencing delays processing your request. Please try again later.",
    "downstreamSystem": "SAP_ERP_ECC",
    "retryable": true,
    "supportReference": "CORR-4f1c9800-8773-11ee-b9d1-0242ac120002",
    "details": []
  }
}
```

## Scenario 3: Internal DataWeave Crash (500 Internal Server Error)
A code defect occurred. The response is heavily scrubbed to prevent leaking code logic.

```json
{
  "timestamp": "2023-11-20T08:45:30.999Z",
  "correlationId": "9abbcf20-8773-11ee-b9d1-0242ac120002",
  "applicationName": "invoice-experience-api",
  "apiLayer": "Experience",
  "error": {
    "code": "SYS-500-001",
    "category": "TRANSFORMATION",
    "message": "Internal Server Error. An unexpected execution failure occurred.",
    "userMessage": "An unexpected system error occurred while processing your request.",
    "downstreamSystem": null,
    "retryable": false,
    "supportReference": "CORR-9abbcf20-8773-11ee-b9d1-0242ac120002",
    "details": []
  }
}
```
