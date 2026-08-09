# Test Plan

## Objective

Demonstrate a maintainable Robot Framework UI automation project against the Automation Exercise demo e-commerce application.

## Current scope

| Area | Scenario | Type | Tag |
|---|---|---|---|
| Authentication | Invalid credentials show an error | Negative | `regression` |
| Products | Search for an existing product | Positive | `smoke`, `regression` |
| Cart | Guest adds a product to the cart | End-to-end | `smoke`, `regression` |

## Planned scope

- Valid login using a test account provided through environment variables
- Product quantity and total-price validation
- Remove a product from the cart
- Checkout flow
- REST API coverage
- Cross-browser execution

## Out of scope

- Real payments
- Load and performance testing
- Testing third-party advertisements
