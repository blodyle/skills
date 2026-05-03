---
name: meaningful-tests
description: Add or improve high-signal automated tests for application code. Use when Codex is asked to test a recent implementation, add coverage without testing framework plumbing, refactor code to expose pure logic for tests, review whether tests are meaningful, or work in an optional TDD flow before implementation.
---

# Meaningful Tests

## Purpose

Add tests that protect behavior contracts and transformation logic, not tests that merely prove the framework, ORM, component library, browser, or test runner works.

Use one skill for both normal testing and TDD. TDD changes the order, not the standard: first define the behavior contract, then add focused failing tests, then implement the smallest code that makes them pass.

## Workflow

1. Inspect the change and name the behavior contracts before writing tests.
2. Identify risks: value transformations, branching, state derivation, validation, permissions, external boundaries, and regression-prone edge cases.
3. Separate pure logic from framework or IO code when needed. Extract mappers, validators, serializers, date/amount helpers, reducers, policy checks, and state derivation functions into testable functions.
4. Write the test so it reads like a small specification: Given this setup, when this action occurs, then this observable result follows.
5. Write tests at the lowest useful level. Prefer fast unit tests for pure logic, a small number of integration tests for cross-module contracts, and end-to-end tests only for critical user journeys that cannot be trusted by lower-level tests.
6. Prefer tests that exercise public behavior and user-observable outcomes. Avoid asserting implementation details unless the implementation detail is itself the contract.
7. Use table-driven tests for variants and boundaries. Include at least one realistic happy path and the meaningful failure/edge cases.
8. Run the narrowest relevant tests first, then the repo's broader test command if practical.
9. If broad verification fails because of known unrelated noise, report the exact unrelated failure and keep the changed-code test signal clear.

## Test Selection

Choose the smallest test that can fail for the right reason:

- Pure helper/module tests for mappers, validation, formatting, calculations, policy decisions, serialization, reducers, selectors, and state derivation.
- Contract tests when two modules exchange shaped data and regressions are likely at that boundary.
- Component tests only when behavior depends on rendered structure, accessibility semantics, user interaction, or visible state.
- API/route tests only for request parsing, auth/permission policy, response shape, error mapping, or serialization that is owned by the route.
- End-to-end tests only for multi-step flows where wiring is the risk and lower-level tests cannot give confidence.

Prefer not to test:

- Framework lifecycle, router behavior, ORM query-chain construction, component-library internals, native browser validation, generated clients, simple getters/setters, or one-line pass-through wrappers.
- Private call order, hook names, CSS class strings, object identity, snapshots, or mocks that recreate the implementation.
- One test file per production class by reflex. Organize tests around behavior contracts when that makes refactoring safer.
- Both sides of the same seam when one clear contract test would cover it.

## Clean Test Principles

- Treat tests as first-class code. Keep them clean, maintained, and readable enough that a failing test explains the behavior that broke.
- Prefer Given/When/Then or Arrange/Act/Assert structure. Complex setup belongs in intention-revealing helpers, not inline noise.
- Keep tests fast. Slow tests raise the cost of refactoring and encourage developers to stop running them.
- Let tests pressure the design toward decoupled code. If logic is hard to test without booting infrastructure, extract the behavior behind a clear boundary.
- Avoid fragile tests that mirror production structure. Refactors that preserve behavior should not force broad test rewrites.
- Avoid over-mocking collaborators. Use mocks for slow or external boundaries, not every object that happens to be nearby.
- For TDD, prefer a small cycle: failing test, clean up the test until it says exactly what it means, minimal production code, then refactor production code.
- If a new test forces a large leap in implementation, pause and look for a smaller behavior slice or a better seam.

## What To Test

Prioritize these surfaces:

- Mappers between persistence/API rows and domain/UI records, especially null/default/enum/numeric conversion.
- Schema validation and normalization, including invalid payloads, boundary values, defaults, and user-facing error mapping.
- Money, date, timezone, rounding, sorting, filtering, deduplication, and eligibility logic.
- State derivation that decides whether an action appears, is enabled, is already complete, or is blocked.
- Permission, ownership, feature-flag, and policy decisions.
- Serialization boundaries such as JSON shape, base64 extraction, file-size validation, CSV parsing, URL construction, and download metadata formatting.
- Idempotency, upsert/update behavior, duplicate handling, and preserving source-of-truth data.
- Error paths that change behavior or user-visible output, not errors already guaranteed by the language or framework.
- Regression cases from bugs, review comments, migrations, or user corrections.
- Coding exercises and algorithms: examples from the prompt, boundary values, empty/singleton inputs, duplicate inputs, sorted/reversed inputs, invalid input contracts, and simple invariants.

Good tests usually say something like:

- "refund amounts are stored as negative values while payment amounts are stored as positive values"
- "already completed periods are removed from selectable periods and the default falls back to the newest open period"
- "editing an existing record updates it instead of creating a duplicate"
- "missing optional attachment data maps to null metadata and a false availability flag"
- "foreign-currency totals use the stored exchange rate and preserve two-decimal money precision"
- "invalid non-empty amount input is rejected, while truly empty optional amount input maps to null"
- "records owned by another user are treated as not found"
- "cancelled future invoices are excluded from projections but confirmed future invoices remain included"
- "unknown enum values are rejected before they reach domain calculations"
- "a repeated webhook event is idempotent and does not double-apply the side effect"

Weak tests usually say something like:

- "button renders"
- "calls useState"
- "route returns 401 when auth missing" unless auth behavior is the code under change
- "ORM was called with eq(...)" unless query construction itself is the product behavior
- "component matches snapshot"
- "state setter was called once"
- "CSS class contains text-blue"
- "mock service was called with the same object the implementation just created"
- "returns the value that was passed in"
- "renders provider without crashing"
- "clicking a library select opens the library menu"
- "date library formats dates correctly"
- "database insert returns a row" when the test uses a mocked insert chain
- "100% coverage of branches" with no assertion tied to a real behavior contract
- "UserService calls UserRepository.save" when the externally visible contract is that a user becomes active or receives a welcome command
- "Changing a private helper name breaks five tests"
- "A snapshot changed after moving markup with no behavior change"
- "A mock collaborator must be updated whenever an internal method is split"

## Good Vs Bad Examples

### Mapper

Good:

```ts
it("maps missing attachment payload to null metadata and unavailable flag", () => {
  expect(mapRow({ filename: null, payload: null })).toMatchObject({
    filename: null,
    hasAttachment: false,
  });
});
```

Bad:

```ts
it("calls mapRow", () => {
  expect(mapRow(row)).toBeDefined();
});
```

### Validation

Good:

```ts
it.each(["0", "-1", "abc"])("rejects invalid non-empty amount %s", (value) => {
  expect(parseAmount(value)).toEqual({ ok: false, error: "Enter a valid amount." });
});
```

Bad:

```ts
it("uses zod", () => {
  expect(schema.safeParse(input).success).toBe(true);
});
```

### UI Behavior

Good:

```ts
it("disables submit until a required period and valid amount are selected", async () => {
  render(<PaymentForm />);
  expect(screen.getByRole("button", { name: /save/i })).toBeDisabled();
  await user.selectOptions(screen.getByLabelText(/period/i), "2026-05");
  await user.type(screen.getByLabelText(/amount/i), "25");
  expect(screen.getByRole("button", { name: /save/i })).toBeEnabled();
});
```

Bad:

```ts
it("has a save button", () => {
  render(<PaymentForm />);
  expect(screen.getByText("Save")).toBeTruthy();
});
```

### Behavior-Oriented Structure

Good:

```ts
describe("checkout eligibility", () => {
  it("blocks checkout when the account has an unresolved payment hold", () => {
    const account = accountWithPaymentHold();

    const result = canCheckout(account);

    expect(result).toEqual({ allowed: false, reason: "payment_hold" });
  });
});
```

Bad:

```ts
describe("CheckoutEligibilityService", () => {
  it("calls getPaymentHold then getCartStatus", () => {
    service.canCheckout(account);

    expect(paymentMock.getPaymentHold).toHaveBeenCalledBefore(cartMock.getCartStatus);
  });
});
```

### Fast Boundary

Good:

```ts
it("builds a storage command for an uploaded PDF", () => {
  expect(buildUploadCommand(file)).toMatchObject({
    contentType: "application/pdf",
    bucket: "documents",
  });
});
```

Bad:

```ts
it("uploads a PDF", async () => {
  await realStorageClient.upload(file);
  expect(await realStorageClient.exists(file.name)).toBe(true);
});
```

### Coding Exercise

Good:

```ts
it.each([
  [[2, 7, 11, 15], 9, [0, 1]],
  [[3, 3], 6, [0, 1]],
  [[-1, 0, 1], 0, [0, 2]],
])("finds two numbers that sum to the target", (numbers, target, expected) => {
  expect(twoSum(numbers, target)).toEqual(expected);
});
```

Bad:

```ts
it("works", () => {
  expect(twoSum([1, 2], 3)).toBeTruthy();
});
```

### API Boundary

Good:

```ts
it("normalizes absent optional file fields to null before persistence", () => {
  expect(validatePayload({ title: "Report" })).toMatchObject({
    ok: true,
    value: { fileName: null, fileData: null },
  });
});
```

Bad:

```ts
it("returns JSON", async () => {
  expect(await route(request)).toBeInstanceOf(Response);
});
```

## Mocking Rules

- Mock external systems only at the boundary: network, filesystem, time, randomness, email, payments, storage, queues, and auth/session providers.
- Do not mock the function under test or duplicate its algorithm inside the mock expectation.
- Prefer real domain objects and in-memory data over deep mocks.
- Freeze time when date logic matters.
- Use generated/random data only when the randomness is controlled and the failing case is reproducible.
- Prefer fakes/stubs for data and mocks only when the interaction itself is the behavior contract.
- If a mock expectation describes internal choreography rather than outcome, replace it with an assertion on returned values, emitted commands, stored shape, or visible behavior.

## Assertion Rules

- Assert outputs, persisted shapes, normalized values, visible user outcomes, or emitted side-effect commands.
- Assert exact values for money, dates, signs, IDs, enum values, and nullability.
- Use approximate assertions only for floating-point math where exact representation is not the contract.
- Keep each test focused on one behavior, but allow several assertions when they describe one output contract.
- Make failure messages obvious from the test name and expected object.

## TDD Mode

When the user explicitly asks for TDD or tests first:

1. State the behavior contracts before editing implementation.
2. Add tests that fail for the missing behavior.
3. Run the focused tests and capture the failure.
4. Implement the code.
5. Rerun the same tests and broader verification.

Do not force TDD when the user asks to cover existing code; add tests around the current behavior and refactor only as needed.

## Verification Report

When done, report:

- New or changed test files.
- The behavior contracts covered.
- Commands run and whether they passed.
- Any broad-suite failures that are unrelated, with file and line if available.
