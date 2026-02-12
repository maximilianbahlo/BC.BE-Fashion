# Process Chain API Documentation

## Overview

The Process Chain module provides a comprehensive API layer for external integrations and internal module communication. This document covers all public interfaces, usage patterns, and integration examples.

## Public Interfaces

### 1. I Process Chain Interface

The primary interface for Process Chain operations.

**Location**: `Interface/IProcessChain.Interface.al`
**Access**: Public
**Namespace**: `BeTerna.PDM.ProcessChain.Interface`

#### Interface Definition

```al
interface "I Process Chain"
{
    Access = Public;

    procedure CreateProcessChain(SourceRecord: Variant; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)
    procedure OpenProcessChainList(SourceRecord: Variant)
    procedure CopyProcessChain(SourceRecord: Variant; TargetRecord: Variant)
    procedure ProcessChainExist(SourceRecord: Variant): Boolean
    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
    procedure SetItemNoForProcessChainLn(ProcessChainHdr: Record "Process Chain Hdr"; var ProcessChainLn: Record "Process Chain Ln")
}
```

#### Method Details

##### CreateProcessChain
Creates a new process chain for a source document.

**Parameters**:
- `SourceRecord: Variant` - Source document (Item, Purchase Header, etc.)
- `Confirm: Boolean` - Show confirmation dialog
- `OnlyIfNotExists: Boolean` - Only create if doesn't exist
- `OpenPage: Boolean` - Open the created process chain page

**Usage Example**:
```al
// Create process chain for an item
var
    Item: Record Item;
    ProcessChainFacade: Codeunit "Process Chain Facade";
begin
    ProcessChainFacade.CreateProcessChain(Item, true, false, true);
end;
```

##### OpenProcessChainList
Opens the process chain list filtered by source document.

**Parameters**:
- `SourceRecord: Variant` - Source document to filter by

**Usage Example**:
```al
// Open process chains for specific item
var
    Item: Record Item;
    ProcessChainFacade: Codeunit "Process Chain Facade";
begin
    ProcessChainFacade.OpenProcessChainList(Item);
end;
```

##### CopyProcessChain
Copies process chain from source to target document.

**Parameters**:
- `SourceRecord: Variant` - Source document
- `TargetRecord: Variant` - Target document

**Usage Example**:
```al
// Copy process chain between items
var
    SourceItem: Record Item;
    TargetItem: Record Item;
    ProcessChainFacade: Codeunit "Process Chain Facade";
begin
    ProcessChainFacade.CopyProcessChain(SourceItem, TargetItem);
end;
```

##### ProcessChainExist
Checks if process chain exists for source document.

**Parameters**:
- `SourceRecord: Variant` - Source document to check

**Returns**: `Boolean` - True if process chain exists

**Usage Example**:
```al
// Check if item has process chain
var
    Item: Record Item;
    ProcessChainFacade: Codeunit "Process Chain Facade";
    HasProcessChain: Boolean;
begin
    HasProcessChain := ProcessChainFacade.ProcessChainExist(Item);
end;
```

##### OpenSourceDocument
Opens the source document for a process chain header.

**Parameters**:
- `ProcessChainHdr: Record "Process Chain Hdr"` - Process chain header

**Usage Example**:
```al
// Open source document from process chain
var
    ProcessChainHdr: Record "Process Chain Hdr";
    ProcessChainFacade: Codeunit "Process Chain Facade";
begin
    ProcessChainFacade.OpenSourceDocument(ProcessChainHdr);
end;
```

##### SetItemNoForProcessChainLn
Sets the item number for a process chain line based on the process chain header.

**Parameters**:
- `ProcessChainHdr: Record "Process Chain Hdr"` - Process chain header
- `ProcessChainLn: Record "Process Chain Ln"` - Process chain line (var)

**Usage Example**:
```al
// Set item number for process chain line
var
    ProcessChainHdr: Record "Process Chain Hdr";
    ProcessChainLn: Record "Process Chain Ln";
    ProcessChainFacade: Codeunit "Process Chain Facade";
begin
    ProcessChainFacade.SetItemNoForProcessChainLn(ProcessChainHdr, ProcessChainLn);
end;
```


### 2. IProc Chain Handle Trg Doc Interface

Interface for target document handling.

**Location**: `TargetDocument/IProcChainHandleTrgDoc.Interface.al`
**Access**: Public
**Namespace**: `BeTerna.PDM.ProcessChain.TargetDocument`

#### Interface Definition

```al
interface "IProc Chain Handle Trg Doc"
{
    procedure HandleTargetDocument(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean);
}
```

#### Method Details

##### HandleTargetDocument
Handles target document creation and opening for process chain lines.

**Parameters**:
- `ProcessChainLn: Record "Process Chain Ln"` - Process chain line (var)
- `CreateTrgDoc: Boolean` - Create target document if it doesn't exist
- `OpenTrgDoc: Boolean` - Open target document after creation/retrieval

**Implementation Examples**:

**Purchase Order Target Document**:
```al
codeunit 5232612 "Proc Chain Handle Purchase Ord" implements "IProc Chain Handle Trg Doc"
{
    procedure HandleTargetDocument(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean)
    begin
        // Purchase order specific implementation
    end;
}
```

**Sales Order Target Document**:
```al
codeunit 5232613 "Proc Chain Handle Sales Order" implements "IProc Chain Handle Trg Doc"
{
    procedure HandleTargetDocument(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean)
    begin
        // Sales order specific implementation
    end;
}
```

## Management Codeunits

### Process Chain Header Management

**Location**: `Document/ProcessChainHdrMgt.Codeunit.al`
**Access**: Public

```al
codeunit 5138646 "Process Chain Hdr Mgt"
{
    procedure OpenSourceDocumentForProcessChainHdr(ProcessChainHdr: Record "Process Chain Hdr")
}
```

**Usage**:
```al
// Open source document
var
    ProcessChainHdr: Record "Process Chain Hdr";
    ProcessChainHdrMgt: Codeunit "Process Chain Hdr Mgt";
begin
    ProcessChainHdrMgt.OpenSourceDocumentForProcessChainHdr(ProcessChainHdr);
end;
```

### Process Chain Task Management

**Location**: `Tasks/ProcessChainTaskMgt.Codeunit.al`
**Access**: Public

```al
codeunit 5232533 "Process Chain Task Mgt"
{
    procedure ProcessChainTaskOnValidateResponsibility(var ProcessChainTask: Record "Process Chain Task")
}
```

### Target Document Management

**Location**: `TargetDocument/ProcChainTargetDocumentMgt.Codeunit.al`
**Access**: Public

```al
codeunit 5232610 "Proc Chain Target Document Mgt"
{
    procedure HandleTargetDocumentForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean)
    procedure OpenDialog(Count_P: Integer; Text_P: Text[100])
    procedure UpdateDialog(Period_P: Integer)
}
```

## Error Handling

### Standard Error Patterns

```al
// Example of proper error handling
procedure CreateProcessChainWithErrorHandling(SourceRecord: Variant)
var
    ProcessChainFacade: Codeunit "Process Chain Facade";
begin
    if not ValidateSourceRecord(SourceRecord) then
        Error('Invalid source record provided');
        
    try
        ProcessChainFacade.CreateProcessChain(SourceRecord, false, true, false);
    except
        // Handle specific errors
        Error('Failed to create process chain: %1', GetLastErrorText());
    end;
end;
```

### Validation Patterns

```al
// Validation example
procedure ValidateProcessChainData(var ProcessChainHdr: Record "Process Chain Hdr"): Boolean
begin
    if ProcessChainHdr."No." = '' then
        exit(false);
        
    if ProcessChainHdr."Source Type" = 0 then
        exit(false);
        
    if ProcessChainHdr."Source No." = '' then
        exit(false);
        
    exit(true);
end;
```

## Event Integration

### Publisher Events

The module publishes events at key integration points:

```al
// Example event publisher (conceptual)
[IntegrationEvent(false, false)]
local procedure OnBeforeCreateProcessChain(var SourceRecord: Variant; var IsHandled: Boolean)
begin
end;

[IntegrationEvent(false, false)]
local procedure OnAfterCreateProcessChain(ProcessChainHdr: Record "Process Chain Hdr")
begin
end;
```

### Subscriber Examples

```al
// Event subscriber example
codeunit 50002 "Process Chain Event Subscriber"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Process Chain Item", 'OnBeforeCreateProcessChain', '', false, false)]
    local procedure OnBeforeCreateProcessChain(var SourceRecord: Variant; var IsHandled: Boolean)
    begin
        // Custom logic before creation
    end;
    
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Process Chain Item", 'OnAfterCreateProcessChain', '', false, false)]
    local procedure OnAfterCreateProcessChain(ProcessChainHdr: Record "Process Chain Hdr")
    begin
        // Custom logic after creation
    end;
}
```

## Best Practices

### 1. Interface Usage
- Always use facade classes for simple operations
- Implement interfaces directly only for advanced customizations
- Follow the established error handling patterns

### 2. Performance Optimization
- Cache frequently accessed setup data
- Use appropriate filters when querying large datasets
- Minimize database round trips in loops

### 3. Security Considerations
- Validate all input parameters
- Check user permissions before operations
- Use appropriate data classification

### 4. Extension Guidelines
- Extend through interfaces rather than modifying core code
- Use event subscribers for custom logic
- Follow naming conventions for custom implementations

## Integration Examples

### Web Service Integration

```al
// Web service integration example
codeunit 50003 "Process Chain Web Service"
{
    procedure CreateProcessChainFromWebService(ItemNo: Code[20]): Text
    var
        Item: Record Item;
        ProcessChainFacade: Codeunit "Process Chain Facade";
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        if not Item.Get(ItemNo) then
            exit('Item not found');
            
        ProcessChainFacade.CreateProcessChain(Item, false, true, false);
        
        // Find created process chain
        ProcessChainHdr.SetRange("Source Type", Database::Item);
        ProcessChainHdr.SetRange("Source No.", ItemNo);
        if ProcessChainHdr.FindLast() then
            exit(ProcessChainHdr."No.")
        else
            exit('Failed to create process chain');
    end;
}
```

### Custom Page Integration

```al
// Custom page integration
pageextension 50000 "Custom Item Card Ext" extends "Item Card"
{
    actions
    {
        addlast(Functions)
        {
            action(CreateProcessChain)
            {
                Caption = 'Create Process Chain';
                Image = NewDocument;
                
                trigger OnAction()
                var
                    ProcessChainFacade: Codeunit "Process Chain Facade";
                begin
                    ProcessChainFacade.CreateProcessChain(Rec, true, false, true);
                end;
            }
        }
    }
}
```

## Support and Troubleshooting

For API-related issues:
1. Verify interface implementation is correct
2. Check parameter types and values
3. Validate user permissions
4. Review error logs for detailed information
5. Consult the [Q&A.md](./Q&A.md) for common API issues

## Version Compatibility

- Current API version is compatible with Business Central 2024 Wave 1+
- **Version 28.0 Changes**:
  - Interface name updated from "I_Process Chain" to "I Process Chain"
  - Old interface name deprecated with ObsoleteTag: 28.0
  - Unified ProcessChainFacade introduced as single dispatcher
  - Purchase Order source support added
  - Item No. field editability logic enhanced
- Breaking changes will be documented in release notes
- Deprecated methods will be marked with ObsoleteState

**Migration Guide for Interface Name Change**:
```al
// Old (deprecated, will be removed)
IProcessChain: Interface "I_Process Chain";

// New (recommended)
IProcessChain: Interface "I Process Chain";
```