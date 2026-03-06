# Test Library Types and Test Levels (BE-Fashion-Tests)

This document explains how test libraries are structured in `BE-Fashion-Tests` and when to use `UnitTest` vs `IntegrationTest`.

## Why this matters

- Keeps test code readable and maintainable.
- Prevents oversized test methods with mixed responsibilities.
- Improves runtime by reusing deterministic setup libraries.

## Test library types in this repository

The `src/**/lib` folders use consistent naming patterns. Treat the suffix in the codeunit name as the intent.

### `*Scenario`

**Role**
- Orchestrates business flows in test language.
- Combines multiple lower-level actions into one test-friendly operation.

**Typical content**
- Create/release/post document flows.
- End-to-end setup steps spanning multiple records.

**Examples**
- `src/sales/lib/SalesScenario.Codeunit.al`
- `src/purchase/lib/PurchaseScenario.Codeunit.al`
- `src/inventory/lib/InventoryScenario.Codeunit.al`

**Use when**
- A test needs a realistic process flow and not only a single record insert.

---

### `*Factory`

**Role**
- Builds records with valid defaults and deterministic/randomized test values.
- Focuses on object creation, not process orchestration.

**Typical content**
- `Init + Validate + Insert` patterns.
- Small builders for headers, lines, setup entities.

**Examples**
- `src/sales/lib/SalesFactory.Codeunit.al`
- `src/purchase/lib/PurchaseFactory.Codeunit.al`
- `src/edi/lib/EDIFactory.Codeunit.al`

**Use when**
- A test needs specific entities, but not full process behavior.

---

### `*Helper`

**Role**
- Provides reusable utility operations used by scenarios/tests.
- Encapsulates technical or repetitive operations.

**Typical content**
- Reusable posting/setup helpers.
- Small focused utilities.

**Examples**
- `src/warehouse/lib/WarehouseHelper.Codeunit.al`
- `src/inventory/lib/CoreHelper.Codeunit.al`
- `src/inventory/lib/InventoryCategoryHelper.Codeunit.al`

**Use when**
- Logic is cross-cutting and should not live in one test codeunit.

---

### `*Fixture`

**Role**
- Prepares baseline test context and reusable preconditions.
- Often used for one-time or common initialization.

**Typical content**
- Core setup/bootstrap.
- Test event handler fixtures.

**Examples**
- `src/LazySetup/lib/LazySetupFixture.Codeunit.al`
- `src/inventory/lib/DefaultLotFixture.Codeunit.al`
- `src/fn-core/lib/C132204LibWarehouseEHFixture.Codeunit.al`

**Use when**
- Multiple tests require the same baseline state.

---

### `*Assert`

**Role**
- Centralizes verification logic.
- Keeps test methods focused on scenario intent.

**Typical content**
- Domain-specific assertions.
- Multi-record verification helpers.

**Examples**
- `src/warehouse/lib/ScanCheckAssert.Codeunit.al`
- `src/inventory/lib/ItemRequestAssert.Codeunit.al`

**Use when**
- Assertions are repeated or domain-specific and deserve reuse.

## UnitTest vs IntegrationTest

### `UnitTest`

**Goal**
- Validate small, deterministic behavior in isolation.

**Characteristics**
- Narrow scope.
- Minimal setup.
- Fast runtime.
- Avoids full business process orchestration.

**Repository examples**
- `src/inventory/UnitTest/ItemDescSyncUTest.Codeunit.al`
- `src/inventory/UnitTest/CreateItemsFromOrderUTest.Codeunit.al`
- `src/Pricing/UnitTest/PriceListUTest.Codeunit.al`

### `IntegrationTest`

**Goal**
- Validate behavior across multiple components/tables/process steps.

**Characteristics**
- Realistic process flow (create/release/post/import/export).
- Uses scenarios/factories/fixtures heavily.
- Broader setup and slower runtime than unit tests.

**Repository examples**
- `src/sales/IntegrationTest/SalesDocumentsITest.Codeunit.al`
- `src/purchase/IntegrationTest/PurchaseDocumentsITest.Codeunit.al`
- `src/edi/IntegrationTest/EDIINORDERITest.Codeunit.al`

## Quick decision guide

Choose `UnitTest` when:
- You verify one rule/contract and can keep setup tiny.
- No cross-module orchestration is required.

Choose `IntegrationTest` when:
- You verify interactions across modules or posting/import pipelines.
- Correctness depends on realistic document/process lifecycle.

## Practical layering guideline

Preferred layering in test code:

1. **Fixture**: baseline context.
2. **Factory**: create needed entities.
3. **Scenario**: execute business flow.
4. **Assert**: verify outcome.
5. **Helper**: shared utilities behind the layers above.

This keeps tests readable, consistent, and easier to optimize.
