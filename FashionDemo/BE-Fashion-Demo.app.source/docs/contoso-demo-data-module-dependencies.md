# Contoso Demo Data Module Dependencies

This document lists all local codeunits that implement `Contoso Demo Data Module` in the BE-terna Fashion Demo app and maps the values returned by each `GetDependencies()` procedure.

## Local Implementations

| Enum value | Codeunit | Source |
|---|---|---|
| `BET FN Fashion Core` | `BE-Fashion Core Impl` | `src/Core/Start/BEFashionCoreImpl.Codeunit.al` |
| `BET FN Fashion Finance` | `BE-Fashion Finance Impl` | `src/Finance/Start/BEFashionFinanceImpl.Codeunit.al` |
| `BET FN Fashion Inventory` | `BE-Fashion Inventory Impl` | `src/Inventory/Start/BEFashionInventoryImpl.Codeunit.al` |
| `BET FN Fashion MerchandiseMgt` | `BE-Fashion MerchandiseMgt Impl` | `src/MerchandiseMgt/Start/BEFashionMerchandiseMgtImpl.Codeunit.al` |
| `BET FN Fashion Purchase` | `BE-Fashion Purchase Impl` | `src/Purchase/Start/BEFashionPurchaseImpl.Codeunit.al` |
| `BET FN Fashion Sales` | `BE-Fashion Sales Impl` | `src/Sales/Start/BEFashionSalesImpl.Codeunit.al` |
| `BET FN Fashion Consignment` | `BE-Fashion Consignment Impl` | `src/Consi/Start/BEFashionConsignmentImpl.Codeunit.al` |
| `BET FN Fashion Warehouse` | `BE-Fashion Warehouse Impl` | `src/Warehouse/Start/BEFashionWarehouseImpl.Codeunit.al` |
| `BET FN Fashion Pricing` | `BE-Fashion Pricing Impl` | `src/Pricing/Start/BEFashionPricingImpl.Codeunit.al` |

## Direct Dependencies

| Module | Dependencies returned by `GetDependencies()` |
|---|---|
| `BET FN Fashion Core` | `Common Module`, `Warehouse Module` |
| `BET FN Fashion Finance` | `BET FN Fashion Core` |
| `BET FN Fashion Inventory` | `BET FN Fashion Core`, `BET FN Fashion Finance` |
| `BET FN Fashion MerchandiseMgt` | `BET FN Fashion Core`, `BET FN Fashion Finance`, `BET FN Fashion Inventory` |
| `BET FN Fashion Pricing` | `BET FN Fashion Core`, `BET FN Fashion Inventory` |
| `BET FN Fashion Warehouse` | `BET FN Fashion Core`, `BET FN Fashion Inventory` |
| `BET FN Fashion Purchase` | `BET FN Fashion Core`, `BET FN Fashion Finance`, `BET FN Fashion Warehouse`, `BET FN Fashion Inventory` |
| `BET FN Fashion Consignment` | `BET FN Fashion Core`, `BET FN Fashion Finance`, `BET FN Fashion Inventory`, `BET FN Fashion Warehouse`, `BET FN Fashion Purchase` |
| `BET FN Fashion Sales` | `BET FN Fashion Core`, `BET FN Fashion Warehouse`, `BET FN Fashion Inventory`, `BET FN Fashion Pricing`, `BET FN Fashion Purchase`, `BET FN Fashion Consignment` |

## Dependency Audit

The current dependency graph is conservative: most modules list every upstream data area they use, even when another dependency already brings that module in transitively. If the Contoso demo tool resolves dependencies transitively, several direct dependencies can be removed without changing the effective execution order.

| Module | Dependency that is probably redundant as a direct edge | Covered transitively by |
|---|---|---|
| `BET FN Fashion Inventory` | `BET FN Fashion Core` | `BET FN Fashion Finance` -> `BET FN Fashion Core` |
| `BET FN Fashion MerchandiseMgt` | `BET FN Fashion Core`, `BET FN Fashion Finance` | `BET FN Fashion Inventory` -> `BET FN Fashion Finance` -> `BET FN Fashion Core` |
| `BET FN Fashion Pricing` | `BET FN Fashion Core` | `BET FN Fashion Inventory` -> `BET FN Fashion Finance` -> `BET FN Fashion Core` |
| `BET FN Fashion Warehouse` | `BET FN Fashion Core` | `BET FN Fashion Inventory` -> `BET FN Fashion Finance` -> `BET FN Fashion Core` |
| `BET FN Fashion Purchase` | `BET FN Fashion Core`, `BET FN Fashion Finance`, `BET FN Fashion Inventory` | `BET FN Fashion Warehouse` -> `BET FN Fashion Inventory` -> `BET FN Fashion Finance` -> `BET FN Fashion Core` |
| `BET FN Fashion Consignment` | `BET FN Fashion Core`, `BET FN Fashion Finance`, `BET FN Fashion Inventory`, `BET FN Fashion Warehouse` | `BET FN Fashion Purchase` -> `BET FN Fashion Warehouse` -> `BET FN Fashion Inventory` -> `BET FN Fashion Finance` -> `BET FN Fashion Core` |
| `BET FN Fashion Sales` | `BET FN Fashion Core`, `BET FN Fashion Warehouse`, `BET FN Fashion Inventory` | `BET FN Fashion Purchase` -> `BET FN Fashion Warehouse` -> `BET FN Fashion Inventory` -> `BET FN Fashion Finance` -> `BET FN Fashion Core` |

### Suspicious Edges

| Module | Finding | Recommendation |
|---|---|---|
| `BET FN Fashion Sales` | `BET FN Fashion Consignment` is declared, but the Sales implementation does not call Consignment codeunits. Sales transactional data depends on inventory quantities created by Purchase, pricing data, warehouse/location setup, and inventory master data. | Treat `BET FN Fashion Consignment` as a candidate for removal from Sales unless a non-code data dependency exists outside the implementation files. |
| `BET FN Fashion Purchase` | Purchase code calls Sales-owned helper codeunits such as `Create Container Types`, `PurchOrder WhseRcpt Labels`, and `Create Fashion Customer`, but Purchase does not declare `BET FN Fashion Sales`. | Do not add Sales as a module dependency while Sales depends on Purchase; that would create a cycle. Either keep the direct idempotent helper calls, or move shared helpers/labels out of Sales if this should become an explicit dependency. |
| `BET FN Fashion Consignment` | Consignment code calls Sales-owned `Create Fashion Customer` through `Create Consignment Item`, but Consignment does not declare `BET FN Fashion Sales`. | Same cycle risk as Purchase. If Sales no longer depends on Consignment, Consignment could be reviewed for an explicit Sales dependency. |
| `BET FN Fashion Inventory` | `Create Fashion Location` references Pricing and Purchase namespaces for shared labels/helpers, but Inventory does not declare Pricing or Purchase. | Do not add Pricing or Purchase as module dependencies; those would point downstream and create an inverted dependency. Prefer moving shared labels/helpers if the coupling should be removed. |

### Recommended Direct Dependencies

Use this reduced list only if the demo tool is confirmed to resolve module dependencies transitively. Otherwise, keep the conservative current list.

| Module | Minimal direct dependencies candidate |
|---|---|
| `BET FN Fashion Core` | `Common Module`, `Warehouse Module` |
| `BET FN Fashion Finance` | `BET FN Fashion Core` |
| `BET FN Fashion Inventory` | `BET FN Fashion Finance` |
| `BET FN Fashion MerchandiseMgt` | `BET FN Fashion Inventory` |
| `BET FN Fashion Pricing` | `BET FN Fashion Inventory` |
| `BET FN Fashion Warehouse` | `BET FN Fashion Inventory` |
| `BET FN Fashion Purchase` | `BET FN Fashion Warehouse` |
| `BET FN Fashion Consignment` | `BET FN Fashion Purchase` |
| `BET FN Fashion Sales` | `BET FN Fashion Pricing`, `BET FN Fashion Purchase` |

The main behavioral question is Sales -> Consignment. Based on the current implementation files, Sales does not need Consignment as a prerequisite, while Consignment has hidden calls into Sales-owned customer helpers. That makes `BET FN Fashion Consignment` the strongest removal candidate from `BE-Fashion Sales Impl.GetDependencies()`.

## Dependency Tree

```mermaid
flowchart TD
    Common["Common Module<br/>(external Contoso module)"]
    BaseWarehouse["Warehouse Module<br/>(external Contoso module)"]

    Core["BET FN Fashion Core<br/>BE-Fashion Core Impl"]
    Finance["BET FN Fashion Finance<br/>BE-Fashion Finance Impl"]
    Inventory["BET FN Fashion Inventory<br/>BE-Fashion Inventory Impl"]
    Merchandise["BET FN Fashion MerchandiseMgt<br/>BE-Fashion MerchandiseMgt Impl"]
    Pricing["BET FN Fashion Pricing<br/>BE-Fashion Pricing Impl"]
    Warehouse["BET FN Fashion Warehouse<br/>BE-Fashion Warehouse Impl"]
    Purchase["BET FN Fashion Purchase<br/>BE-Fashion Purchase Impl"]
    Consignment["BET FN Fashion Consignment<br/>BE-Fashion Consignment Impl"]
    Sales["BET FN Fashion Sales<br/>BE-Fashion Sales Impl"]

    Common --> Core
    BaseWarehouse --> Core

    Core --> Finance

    Core --> Inventory
    Finance --> Inventory

    Core --> Merchandise
    Finance --> Merchandise
    Inventory --> Merchandise

    Core --> Pricing
    Inventory --> Pricing

    Core --> Warehouse
    Inventory --> Warehouse

    Core --> Purchase
    Finance --> Purchase
    Warehouse --> Purchase
    Inventory --> Purchase

    Core --> Consignment
    Finance --> Consignment
    Inventory --> Consignment
    Warehouse --> Consignment
    Purchase --> Consignment

    Core --> Sales
    Warehouse --> Sales
    Inventory --> Sales
    Pricing --> Sales
    Purchase --> Sales
    Consignment --> Sales
```

## Nested Dependency View

- `BET FN Fashion Core`
  - `Common Module` (external Contoso module)
  - `Warehouse Module` (external Contoso module)
- `BET FN Fashion Finance`
  - `BET FN Fashion Core`
    - `Common Module` (external Contoso module)
    - `Warehouse Module` (external Contoso module)
- `BET FN Fashion Inventory`
  - `BET FN Fashion Core`
    - `Common Module` (external Contoso module)
    - `Warehouse Module` (external Contoso module)
  - `BET FN Fashion Finance`
    - `BET FN Fashion Core`
- `BET FN Fashion MerchandiseMgt`
  - `BET FN Fashion Core`
  - `BET FN Fashion Finance`
  - `BET FN Fashion Inventory`
- `BET FN Fashion Pricing`
  - `BET FN Fashion Core`
  - `BET FN Fashion Inventory`
- `BET FN Fashion Warehouse`
  - `BET FN Fashion Core`
  - `BET FN Fashion Inventory`
- `BET FN Fashion Purchase`
  - `BET FN Fashion Core`
  - `BET FN Fashion Finance`
  - `BET FN Fashion Warehouse`
  - `BET FN Fashion Inventory`
- `BET FN Fashion Consignment`
  - `BET FN Fashion Core`
  - `BET FN Fashion Finance`
  - `BET FN Fashion Inventory`
  - `BET FN Fashion Warehouse`
  - `BET FN Fashion Purchase`
- `BET FN Fashion Sales`
  - `BET FN Fashion Core`
  - `BET FN Fashion Warehouse`
  - `BET FN Fashion Inventory`
  - `BET FN Fashion Pricing`
  - `BET FN Fashion Purchase`
  - `BET FN Fashion Consignment`

## Notes

- `Common Module` and `Warehouse Module` are referenced by `BE-Fashion Core Impl` but are not implemented by local codeunits in this app.
- The obsolete enum value `BET FN POCs` maps to `BE-Fashion Core Impl`, but it is not returned by any local `GetDependencies()` procedure and is not listed as a local module dependency here.