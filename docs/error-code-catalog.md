# Error Code Catalog

A standardized catalog ensures that an error code string instantly informs the support team of the failure domain without needing to read the full stack trace.

## Naming Scheme
Format: `[DOMAIN]-[HTTP_STATUS]-[UNIQUE_ID]`

- **DOMAIN**: A 3-character prefix identifying the category.
- **HTTP_STATUS**: The expected HTTP response code.
- **UNIQUE_ID**: A sequential number indicating a specific distinct rule within that domain.

## Standard Catalog

### Validation (VAL)
- `VAL-400-001`: Generic schema validation failure against RAML/OAS.
- `VAL-400-002`: Missing mandatory headers (e.g., `client_id`).

### Business Rules (BUS)
- `BUS-422-001`: Generic business rule violation.
- `BUS-422-002`: Invalid state transition requested.

### Security (AUT)
- `AUT-401-001`: Missing or Invalid Bearer Token.
- `AUT-401-002`: Invalid Client ID or Secret.
- `AUT-403-001`: Insufficient Entitlements.

### Downstream Issues (DWS / DCT)
- `DWS-502-001`: Downstream system returned a 5xx error.
- `DCT-503-001`: Connection refused to downstream system.
- `DCT-504-001`: Downstream connection timed out.

### System & Platform (SYS / UNX)
- `SYS-500-001`: DataWeave Execution or Transformation Failure.
- `UNX-500-001`: Unhandled generic exception (Catch-All).

## Extending Codes
Projects utilizing this standard can extend the `UNIQUE_ID` segment for highly specific business logic. E.g., a specific "Invalid Currency" check could throw a custom error mapped to `BUS-422-014`. All standard codes are defined in a central `properties/error-messages.yaml` file so they can be securely overridden.
