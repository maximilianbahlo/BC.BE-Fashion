# Process Chain Setup Guide

## Overview

This document covers all setup possibilities for the Process Chain module, including initial configuration, number series setup, and system preparation.

## Initial Setup Requirements

### Prerequisites

Before setting up the Process Chain module, ensure the following prerequisites are met:

- Business Central environment with BE-Fashion app installed
- Appropriate user permissions (Process Chain Edit permission set)
- Access to system administration functions
- Number Series management access

### Required Permissions

Users need the following permission set:
- **Process Chain Edit** (`5079354`): Full access to Process Chain functionality

## Configuration Steps

### 1. Process Chain Setup

Navigate to **Process Chain Setup** page to configure basic settings:

**Location**: Search for "Process Chain Setup" in Business Central

#### Required Fields:

| Field | Description | Required | Default |
|-------|-------------|----------|---------|
| Process Chain Document Nos | Number series for Process Chain documents | Yes | - |

#### Setup Process:

1. Open Process Chain Setup page
2. Configure "Process Chain Document Nos" field with appropriate number series
3. Save the configuration

**Note**: The setup record is automatically created when first accessed.

### 2. Number Series Configuration

The Process Chain module requires number series for document numbering:

#### Process Chain Document Numbers
- **Purpose**: Unique identification for Process Chain Headers
- **Format**: Customizable based on business requirements
- **Location**: Number Series setup in BC

**Recommended Format**: `PC-NNNNNN` (e.g., PC-000001, PC-000002)

#### Setup Steps:
1. Navigate to Number Series setup
2. Create new number series for Process Chain documents
3. Configure starting number and increment
4. Link to Process Chain Setup

### 3. PDM Setup Integration

The Process Chain module integrates with PDM Setup for additional configuration:

**Access**: Via PDM Setup page
**Functions Available**:
- `SetDocumentNosForProcessChainSetup(DocumentNos: Code[20])`
- `GetDocumentNosForProcessChainSetup(): Code[20]`

### 4. Task Management Setup

#### Process Chain Tasks Configuration

Configure available tasks in the system:

**Location**: Process Chain Tasks page

**Required Setup**:
1. Define task codes and descriptions
2. Assign responsibilities (Salesperson/Purchaser)
3. Configure task sequences
4. Set up target document types

#### Task Responsibility Setup

Configure personnel responsible for tasks:

**Requirements**:
- Salesperson/Purchaser records with "BET FN Process Chain Person" flag enabled
- Team assignments for collaborative tasks
- Responsibility matrix definition

### 5. Template Configuration

#### Process Chain Templates

Set up template headers and lines:

**Template Types**:
- **PDM**: Product Development Management workflows
- **Shipment**: Shipping and logistics workflows

**Configuration Steps**:
1. Create Template Headers with codes and descriptions
2. Define Template Lines with task sequences
3. Configure task dependencies
4. Set up automatic progressions

### 6. Target Document Configuration

Configure target document handling:

**Available Target Types**:
- Purchase Orders
- Sales Orders
- Default documents

**Setup Requirements**:
1. Configure document type mappings
2. Set up document creation rules
3. Define approval workflows (if required)

## Default Setup Configuration

### Recommended Default Settings

```al
// Basic Setup
Process Chain Document Nos: "PC-NUMBERS" 

// Template Examples
Template Code: "STANDARD"
Description: "Standard Process Chain"
Process Chain Type: PDM

// Task Examples  
Task Code: "DESIGN"
Description: "Design Review"
Responsibility: [Assigned Person]
```

### TODO: Advanced Configuration Options

The following advanced setup options are planned for future implementation:

- [ ] Automated task progression rules
- [ ] Integration with external calendar systems
- [ ] Advanced approval workflows
- [ ] Custom field configurations
- [ ] Bulk template import/export
- [ ] Role-based dashboard configurations

## Validation and Testing

### Setup Validation Checklist

- [ ] Process Chain Setup record exists and is configured
- [ ] Number series is properly configured and functional
- [ ] Task definitions are complete with responsibilities assigned
- [ ] Template definitions are available for common workflows
- [ ] Target document configurations are tested
- [ ] User permissions are properly assigned
- [ ] Integration with PDM setup is functional

### Test Scenarios

1. **Document Creation Test**:
   - Create new Process Chain document
   - Verify number series assignment
   - Confirm setup field validation

2. **Template Application Test**:
   - Apply template to new process chain
   - Verify task creation and sequencing
   - Test responsibility assignments

3. **Target Document Test**:
   - Execute target document creation
   - Verify document generation
   - Test document linking

## Troubleshooting Common Setup Issues

### Issue: Number Series Not Found
**Solution**: Verify number series exists and is properly linked in Process Chain Setup

### Issue: Template Not Applying
**Solution**: Check template line configuration and task code validity

### Issue: Permissions Denied
**Solution**: Verify user has Process Chain Edit permission set assigned

### Issue: Tasks Not Creating
**Solution**: Validate task definitions and responsibility assignments

## Maintenance

### Regular Maintenance Tasks

- Review and update number series ranges
- Validate template configurations
- Update task responsibility assignments
- Monitor setup table integrity
- Review permission assignments

### Backup Considerations

Ensure the following setup data is included in backup procedures:
- Process Chain Setup table
- Task definitions
- Template configurations
- Number series assignments

## Support and References

For additional setup support:
- Review the [Q&A.md](./Q&A.md) for common issues
- Consult the [API.md](./API.md) for integration requirements
- Reference the [Overview.md](./Overview.md) for architecture details