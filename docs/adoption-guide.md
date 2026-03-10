# Adoption Guide

This accelerator is designed to be pulled in as a Shared Maven Dependency across the enterprise, but can also be manually imported if you lack a central Nexus/JFrog repository.

## Adding to an existing Mule Project

1. Add the dependency to your `pom.xml`:
```xml
<dependency>
    <groupId>com.enterprise.architecture</groupId>
    <artifactId>mulesoft-error-handling-standard</artifactId>
    <version>1.0.0</version>
    <classifier>mule-plugin</classifier>
</dependency>
```

2. Open your Mule project's `global-elements.xml` (or similar file) and add an Import component to reference the global error handler file:
```xml
<import file="global-error-handler.xml" />
```

3. Configure your API's main HTTP Listener routing flow to reference the global error handler as its default strategy:
```xml
<flow name="main-api-flow">
    ...
    <error-handler ref="global-error-handler" />
</flow>
```

4. Provide the necessary configuration properties in your `config.yaml` or `config.properties`:
```yaml
app:
  name: "customer-experience-api"
  layer: "Experience"
  environment: "${env}"
error:
  detailed-logs-enabled: "true"
  expose-internal-details-externally: "false" # Keep false in Production!
```

## Throwing Custom Business Errors
If your application logic detects a domain failure (e.g., an account balance is too low), do not throw a raw `MULE:UNKNOWN`. Use the native Raise Error component and format the type as `APP:[CATEGORY]`.

```xml
<raise-error type="APP:BUSINESS" description="Account balance is below minimum threshold." />
```

The global error handler will catch this, recognize the `BUSINESS` category, automatically route it to HTTP 422 (Unprocessable Entity), look up the `BUS-422-*` code if you provided one via a variable, and format the canonical response.
