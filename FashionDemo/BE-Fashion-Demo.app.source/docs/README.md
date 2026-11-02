# BE-terna Fashion Demo Dataset

> **👨‍💻 Contributing? See [src/README.md](../src/README.md)**

A comprehensive demo data creation app for Business Central that provides realistic fashion industry data to explore and learn the BE-terna Fashion solution capabilities.

## Overview

The **BE-terna Fashion Demo** app automatically creates a complete set of demo data for the BE-terna Fashion solution in Business Central. This app helps you:

- **Explore Features**: Test and understand BE-terna Fashion capabilities with realistic data
- **Training & Onboarding**: Provide a consistent training environment for new users
- **Solution Demonstrations**: Showcase fashion-specific functionality to prospects and customers
- **Development & Testing**: Work with representative data during customization and development

## What It Does

The app creates demo data across multiple business domains:

### Demo Data Modules

| Module | Description | Data Created |
|--------|-------------|--------------|
| **Core** | Foundation data for fashion business | Setup data, master data, labels, and core entities |
| **Consi** | Consignment management | Master data and transactional documents for consignment operations |
| **Finance** | Financial setup and data | Setup data, master data, labels for financial operations |
| **Inventory** | Stock and warehouse data | Setup data, items, labels for inventory management |
| **Merchandise Management** | Fashion-specific item handling | Setup data, master data, labels for merchandise operations |
| **Pricing** | Pricing structures | Price configurations and pricing rules |
| **Purchase** | Procurement data | Vendor data, purchase documents, and procurement workflows |
| **Sales** | Sales operations | Customer data, sales documents, and sales workflows |
| **Warehouse** | Advanced warehouse operations | Warehouse setup, deficiency management, and warehouse documents |

### Data Types Generated

For each module, the app creates:

1. **Setup Data**: Configuration and system settings required for the module
2. **Master Data**: Core business entities (customers, vendors, items, etc.)
3. **Transactional Data**: Sample documents and transactions
4. **Historical Data**: Historical records for reporting and analysis

## How to Use

### Prerequisites

Before installing the BE-terna Fashion Demo app, ensure you have:

1. **Business Central Environment**
2. **BE-terna Fashion App**
3. **Contoso Coffee Demo Datasets**: The app depends on:
   - Contoso Coffee Demo Dataset (Microsoft)
   - Contoso Coffee Demo Dataset (DE) (Microsoft)
4. **Language Setting**: Global language must be set to **German (Germany)**

> **Important**: The demo data can only be created when German (Germany) is set as the global language. The app will validate this requirement before generating data.

### Installation

1. **Install Dependencies**: Ensure BE-terna Fashion and Contoso Coffee Demo Datasets are installed
2. **Install Demo App**: Install the BE-terna Fashion Demo app from AppSource (coming soon) or publish from VSCode
3. **Configure Language**: Verify your environment is set to German (Germany) as the global language

### Creating Demo Data

1. **Create new company**: Select option without data
2. **Switch to new company**: Reload BC client if new company not visible in company switcher
3. **Open Demo Tool**: Search for "Demo-Tool for Contoso" in Business Central
4. **Select all Microsoft Modules and click "generate"**: takes approximately three minutes. Afterwards confirm the opened dialogs and post entries if prompted.
5. **Select all BE-terna Fashion Modules and click "generate"**: takes approximately two minutes.
6. **Verify Results**: Review created data in respective pages (customers, items, orders, etc.)

### Data Creation Options

The app provides flexible data creation:

- **Incremental Creation**: Create data module by module as needed
- **Selective Creation**: Choose specific modules to generate data for
- **Full Suite**: Generate complete demo dataset across all modules

### Data Creation Type (Minimal / Full)

The **Data Creation Type** in the Fashion Demo Data Setup controls how much master data is created:

- **Minimal**: Only the data used by the demo processes (sales, purchase, warehouse, manufacturing, consignment scenarios), e.g. 55 items with their variants, GTINs and assignments.
- **Full**: Everything from Minimal plus a store-like assortment, e.g. 73 more items across all product groups (blazers, suits, shoes, T-shirts, accessories, ...), additional customers, vendors, locations and entry/exit points.

Full contains no test items or near-identical duplicates: it extends the demo with a realistic assortment but does not generate bulk data.

## Scenario-Driven Walkthrough

Use the following guided scenarios after generation to quickly validate that the demo dataset is usable for presentations and onboarding.

### Scenario 1: End-to-End Sales And Shipment

Goal: show a complete sales flow from order to warehouse shipment.

1. Open **Sales Orders** and search for customer `10200` (or `Trendy Ways GmbH`).
2. Open the seeded order containing item `Pants Slim Rift` and variant `112`.
3. Verify that quantities and location are filled with demo values.
4. Open **Warehouse Shipments** for the same source document.
5. Review posted shipment outcome and confirm no duplicate documents were created after rerun.

What to highlight:
- Sales and warehouse modules are connected.
- Seeded transactional data is idempotent for reruns.

### Scenario 2: Purchase Over-Receipt Behavior

Goal: demonstrate purchasing controls and tolerance setup.

1. Open **Over-Receipt Codes** and verify the seeded tolerance entry.
2. Open a seeded purchase order with the configured over-receipt scenario.
3. Inspect line quantities and over-receipt tolerance behavior.
4. Confirm vendor and item are aligned with the scenario setup.

What to highlight:
- Procurement setup, vendor setup, and document behavior are aligned.
- Over-receipt is configured, reproducible, and visible for training.

### Scenario 3: Merchandise And Store Setup Baseline

Goal: validate that store-related module data is present and reusable.

1. Open **Locations** and verify `Leipzig`, `Vienna`, and `Munich` exist.
2. Confirm location group assignments for merchandise/store flows.
3. Open **Shop Classifications** and validate seeded classes.
4. Re-run Merchandise Management generation and verify records remain consistent.

What to highlight:
- Core merchandise setup is ready for demos.
- Baseline flows are idempotent and safe for repeated workshops.

### Recommended Demo Sequence

1. Start with Scenario 3 (setup visibility).
2. Continue with Scenario 2 (process rules).
3. Finish with Scenario 1 (end-to-end operational flow).

This order keeps the walkthrough intuitive: first structure, then controls, then full business execution.

## Technical Details

### Architecture

The app follows a modular architecture with:

- **Interface-Based Design**: Each module implements `Fashion Demo Data Module` interface
- **Phase-Based Creation**: Data created in logical phases (Setup → Master → Transactional → Historical)
- **Module Independence**: Modules can be executed independently or as a complete suite
- **Integration with Contoso**: Leverages Microsoft's Contoso Coffee demo framework

## Troubleshooting

### Common Issues

**Issue**: Demo data creation fails with language error
- **Solution**: Change global language to German (Germany) and retry

**Issue**: Missing dependencies error
- **Solution**: Install BE-terna Fashion app and Contoso Coffee Demo Datasets first

**Issue**: Partial data creation
- **Solution**: Check module-specific error logs and re-run specific module creation

## Development Notes

For developers working with this app:

- Module implementations are in `/src/<ModuleName>/Start/` folders
- Each module has separate codeunits for Setup, Master Data, and Transactional Data
- Comprehensive documentation available in `/docs/` folder