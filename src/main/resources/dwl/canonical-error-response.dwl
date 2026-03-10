%dw 2.0
output application/json
---
{
    timestamp: now() as String {format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"},
    correlationId: correlationId default uuid(),
    applicationName: p('app.name'),
    apiLayer: p('app.layer'),
    error: {
        code: vars.customErrorCode default ((error.errorType.namespace default "ANY") ++ "-" ++ (vars.httpStatus default 500) ++ "-001"),
        category: vars.errorCategory default "UNEXPECTED",
        message: if (vars.httpStatus == 400) "Bad Request"
                 else if (vars.httpStatus == 401) "Unauthorized"
                 else if (vars.httpStatus == 403) "Forbidden"
                 else if (vars.httpStatus == 404) "Resource Not Found"
                 else if (vars.httpStatus == 409) "Conflict"
                 else if (vars.httpStatus == 415) "Unsupported Media Type"
                 else if (vars.httpStatus == 422) "Unprocessable Entity"
                 else if (vars.httpStatus == 429) "Too Many Requests"
                 else if (vars.httpStatus == 502) "Bad Gateway"
                 else if (vars.httpStatus == 503) "Service Unavailable"
                 else if (vars.httpStatus == 504) "Gateway Timeout"
                 else "Internal Server Error",
        userMessage: vars.userMessage default "An unexpected system error occurred while processing your request.",
        downstreamSystem: vars.downstreamSystem default null,
        retryable: vars.isRetryable default false,
        supportReference: "CORR-" ++ (correlationId default uuid()),
        (details: error.errorMessage.payload.details default []) if (p('error.expose-internal-details-externally') == "true"),
        (internalTrace: error.detailedDescription) if (p('error.expose-internal-details-externally') == "true")
    }
}
