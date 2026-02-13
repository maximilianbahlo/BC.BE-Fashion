# BE-terna Fashion Demo Dataset

A comprehensive demo data creation app for Business Central that provides realistic fashion industry data to explore and learn the BE-terna Fashion solution capabilities.

## Overview

The **BE-terna Fashion Demo** app automatically creates a complete set of demo data for the BE-terna Fashion solution in Business Central. This app helps you:

- **Explore Features**: Test and understand BE-terna Fashion capabilities with realistic data
- **Training & Onboarding**: Provide a consistent training environment for new users
- **Solution Demonstrations**: Showcase fashion-specific functionality to prospects and customers
- **Development & Testing**: Work with representative data during customization and development

## What It Does

The app creates demo data across multiple business domains:

### Data Types Generated

For each module, the app creates:

1. **Setup Data**: Configuration and system settings required for the module
2. **Master Data**: Core business entities (customers, vendors, items, etc.)
3. **Transactional Data**: Sample documents and transactions
4. **Historical Data**: Historical records for reporting and analysis

## How to Use

### Prerequisites

Before installing the BE-terna Fashion Demo app, ensure you have:

1. **Business Central Environment**: BC 27.0 or higher (Cloud)
2. **BE-terna Fashion App**: Version 27.0.0.0 or higher must be installed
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
- To create your own demo data, read the `src/README.md` for detailed instructions on how to contribute and implement new demo data logic.