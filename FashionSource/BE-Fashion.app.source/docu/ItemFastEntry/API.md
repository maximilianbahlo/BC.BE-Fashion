# Item Fast Entry API Documentation

## Overview

The Item Fast Entry module provides a comprehensive set of public interfaces and facade components for integrating with the rapid item creation functionality. This document covers all public APIs, usage patterns, integration examples, and extension points.

## Public Interfaces

The module follows interface segregation principles with specialized interfaces for different functional areas.

### Core Interface: I Item Fast Entry

The primary interface for item fast entry validation and business logic.

```al
interface "I Item Fast Entry"
{
    Access = Public;
    
    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateItemCategoryCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateVendorItemNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateRetailConsignmentType(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateBrandCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);
    procedure OnInsert(var Rec: Record "Item Fast Entry Item");
}
```

#### Usage Example
```al
// Custom implementation of the core interface
codeunit 50000 "Custom Item Fast Entry"
{
    Access = Internal;
    
    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        // Custom vendor validation logic
        if Rec."Vendor No." <> xRec."Vendor No." then begin
            // Apply custom defaults
            ApplyCustomVendorDefaults(Rec);
        end;
    end;
    
    local procedure ApplyCustomVendorDefaults(var Rec: Record "Item Fast Entry Item")
    begin
        // Custom default logic implementation
    end;
}
```

### Item Creation Interface: I Item Fast Entry Item Creation

Specialized interface for item creation strategies and workflows.

```al
interface "I Item Fast Entry Item Creation"
{
    Access = Public;
    
    procedure CheckData(ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; CreateVendorColour: Boolean);
    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20];
    procedure CreateColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]; CreateVendorColour: Boolean);
    procedure CreateSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]);
    procedure CreateVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]): Code[10];
    procedure CreateGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]);
    procedure CreatePrices(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]);
}
```

#### Usage Example
```al
// Custom item creation implementation
codeunit 50001 "Custom Item Creation"
{
    Access = Internal;
    
    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20]
    var
        Item: Record Item;
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        // Custom item creation logic
        Item.Init();
        Item."No." := NoSeriesMgt.GetNextNo('ITEM', WorkDate(), true);
        
        // Apply custom fields
        ApplyCustomItemFields(Item, ItemFastEntryItem);
        
        Item.Insert(true);
        exit(Item."No.");
    end;
    
    local procedure ApplyCustomItemFields(var Item: Record Item; ItemFastEntryItem: Record "Item Fast Entry Item")
    begin
        // Custom field mapping logic
        Item.Description := ItemFastEntryItem.Description;
        Item."Unit Cost" := ItemFastEntryItem."Unit Cost (LCY)";
        // Additional custom mappings
    end;
}
```

### Colour Management Interface: I Item Fast Entry Colour

Interface for color-specific validation and processing.

```al
interface "I Item Fast Entry Colour"
{
    Access = Public;
    
    procedure ValidateColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer);
    procedure ValidateSizeFrom(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);
    procedure ValidateSizeTo(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);
    procedure ValidateVendorColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer);
    procedure ValidateVendorColourDescription(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer);
    procedure OnInsert(var Rec: Record "Item Fast Entry Colour");
    procedure OnDelete(var Rec: Record "Item Fast Entry Colour"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);
}
```

### GTIN Creation Interface: I Item Fast Entry GTIN Creation

Specialized interface for GTIN generation strategies.

```al
interface "I Item Fast Entry GTIN Creation"
{
    Access = Public;
    
    procedure CreateInternalGTINsForItemFastEntryColourSizeRun(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);
}
```

### Variant Management Interface: I Item Fast Entry Variant

Interface for variant-specific processing (referenced but implementation details configurable).

```al
interface "I Item Fast Entry Variant"
{
    Access = Public;
    // Variant-specific validation and processing procedures
}
```

## Facade Components

The module provides facade components that simplify access to complex functionality.

### Main Facade: Item Fast Entry Facade

The primary facade orchestrating all item fast entry operations.

```al
codeunit 5407550 "Item Fast Entry Facade"
{
    Access = Public;
    
    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateItemCategoryCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateVendorItemNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateRetailConsignmentType(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateBrandCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    procedure OnInsert(var Rec: Record "Item Fast Entry Item")
}
```

#### Usage Example
```al
// Using the facade for field validation
trigger OnValidate()
var
    ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
begin
    ItemFastEntryFacade.ValidateVendorNo(Rec, xRec, CurrFieldNo);
end;
```

### Creation Facade: Item Fast Entry Create Facade

Specialized facade for item creation operations.

```al
codeunit 5079391 "Item Fast Entry Create Facade"
{
    Access = Public;
    
    procedure CheckData(ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; CreateVendorColour: Boolean)
    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20]
    procedure CreateColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]; CreateVendorColour: Boolean)
    procedure CreateSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20])
    procedure CreateVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]): Code[10]
    procedure CreateGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    procedure CreatePrices(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
}
```

### Domain-Specific Facades

#### Colour Facade
```al
codeunit "Item Fast Entry Colour Facade"
{
    Access = Public;
    // Color-specific operations
}
```

#### Variant Facade
```al
codeunit "Item Fast Entry Variant Facade"
{
    Access = Public;
    // Variant-specific operations
}
```

#### GTIN Facade
```al
codeunit "Item Fast Entry GTIN Facade"
{
    Access = Public;
    // GTIN generation operations
}
```

## Core Management Codeunit

### Item Fast Entry Mgt

The core management codeunit provides central functionality for the module.

```al
codeunit 5079274 "Item Fast Entry Mgt"
{
    Access = Public;
    
    // Key public procedures
    procedure OpenItemFastEntryPageFromPurchaseOrderLine(var PurchaseLine: Record "Purchase Line")
    procedure CreateItemFromItemFastEntryItem(var ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary): Code[20]
    procedure InitItemFastEntryItemRecord(var ItemFastEntryItem: Record "Item Fast Entry Item")
    procedure ClearItemFastEntryItemRecord(var ItemFastEntryItem: Record "Item Fast Entry Item"; SaveFields: Boolean)
    procedure SelectAndApplyItemTemplateToItemFastEntryItem(var ItemFastEntryItem: Record "Item Fast Entry Item"; CalledFromPurchaseOrder: Boolean)
    procedure CalculateSalesPriceFromUnitCostAndCalculationPercent(UnitCost: Decimal; CalculationPercent: Decimal; ItemCategoryCode: Code[20]): Decimal
    procedure CalculateProfit(CalcCalculation: Boolean; UnitCost: Decimal; GrossSalesPrice: Decimal; var GrossSalesProfitPercent: Decimal; var CalculationPercent: Decimal)
}
```

#### Integration Examples

##### Purchase Order Integration
```al
// Opening Item Fast Entry from purchase order line
procedure CreateNewItemFromPurchaseLine()
var
    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
begin
    ItemFastEntryMgt.OpenItemFastEntryPageFromPurchaseOrderLine(Rec);
end;
```

##### Standalone Item Creation
```al
// Creating items programmatically
procedure CreateItemProgrammatically()
var
    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    ItemFastEntryItem: Record "Item Fast Entry Item";
    TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;
    TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary;
    ItemNo: Code[20];
begin
    // Initialize item fast entry record
    ItemFastEntryMgt.InitItemFastEntryItemRecord(ItemFastEntryItem);
    
    // Set required fields
    ItemFastEntryItem."Vendor No." := 'VENDOR001';
    ItemFastEntryItem."Item Category Code" := 'APPAREL';
    ItemFastEntryItem.Description := 'Test Item';
    ItemFastEntryItem."Unit Cost (LCY)" := 50;
    
    // Set up colors and variants
    SetupColorsAndVariants(TempItemFastEntryColour, TempItemFastEntryVariant);
    
    // Create the item
    ItemNo := ItemFastEntryMgt.CreateItemFromItemFastEntryItem(ItemFastEntryItem, TempItemFastEntryVariant, TempItemFastEntryColour);
end;
```

##### Price Calculations
```al
// Using price calculation functionality
procedure CalculateSellingPrice(UnitCost: Decimal; MarkupPercent: Decimal; ItemCategory: Code[20]): Decimal
var
    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
begin
    exit(ItemFastEntryMgt.CalculateSalesPriceFromUnitCostAndCalculationPercent(UnitCost, MarkupPercent, ItemCategory));
end;
```

## Configuration and Setup APIs

### Item Fast Entry Setup Access

```al
// Accessing setup configuration
procedure GetItemFastEntrySetup(var ItemFastEntrySetup: Record "Item Fast Entry Setup")
var
    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
begin
    ItemFastEntryMgt.GetItemFastEntrySetup(ItemFastEntrySetup);
end;
```

### Factory Pattern Implementation

The module uses a factory pattern to select implementations based on setup:

```al
local procedure ItemFastEntryItemFactory(): Interface "I Item Fast Entry"
var
    ItemFastEntrySetup: Record "Item Fast Entry Setup";
    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
begin
    ItemFastEntryMgt.GetItemFastEntrySetup(ItemFastEntrySetup);
    exit(ItemFastEntrySetup."Item Fast Entry Item Type");
end;
```

## Data Structures

### Core Data Tables

#### Item Fast Entry Item (Table 5079386)
```al
table 5079386 "Item Fast Entry Item"
{
    TableType = Temporary;
    DataClassification = CustomerContent;
    
    // Key fields for API usage
    field(1; "Primary Key"; Integer) { }
    field(10; "Vendor No."; Code[20]) { }
    field(12; "Item Category Code"; Code[20]) { }
    field(15; Description; Text[100]) { }
    field(16; "Description 2"; Text[50]) { }
    field(30; "Unit Cost (LCY)"; Decimal) { }
    field(31; "Gross Sales Price (LCY)"; Decimal) { }
    field(32; "Calculation %"; Decimal) { }
    // Additional fields available for integration
}
```

#### Item Fast Entry Variant (Table 5079397)
```al
table 5079397 "Item Fast Entry Variant"
{
    TableType = Temporary;
    DataClassification = CustomerContent;
    
    field(1; "Colour Code"; Code[10]) { }
    field(2; "Size Code"; Code[10]) { }
    field(10; "Create Variant"; Boolean) { }
    field(11; "Vendor Item No."; Text[50]) { }
    // Additional variant-specific fields
}
```

#### Item Fast Entry Colour (Table 5079398)
```al
table 5079398 "Item Fast Entry Colour"
{
    TableType = Temporary;
    DataClassification = CustomerContent;
    
    field(1; "Colour Code"; Code[10]) { }
    field(2; Selected; Boolean) { }
    field(10; Description; Text[100]) { }
    // Additional color-specific fields
}
```

## Extension Points

### Custom Interface Implementations

#### Creating Custom Implementations

1. **Extend Enums**:
```al
enumextension 50000 "Custom Item Fast Entry Type" extends "Item Fast Entry Item Type"
{
    value(50000; "Custom Implementation")
    {
        Implementation = "I Item Fast Entry" = "Custom Item Fast Entry";
    }
}
```

2. **Implement Interface**:
```al
codeunit 50000 "Custom Item Fast Entry"
{
    Access = Internal;
    
    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        // Custom validation logic
    end;
    
    // Implement all interface procedures
}
```

### Event Integration

The module provides integration events for customization:

```al
[IntegrationEvent(false, false)]
local procedure OnBeforeRunItemFastEntryPage(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var ItemFastEntryItem: Record "Item Fast Entry Item"; var ItemFastEntry: Page "Item Fast Entry")
begin
end;

[IntegrationEvent(false, false)]
local procedure OnAfterOpenItemFastEntryPageFromPurchaseOrderLine(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
begin
end;
```

#### Event Usage Example
```al
[EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Fast Entry Mgt", 'OnBeforeRunItemFastEntryPage', '', false, false)]
local procedure OnBeforeRunItemFastEntryPage(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var ItemFastEntryItem: Record "Item Fast Entry Item"; var ItemFastEntry: Page "Item Fast Entry")
begin
    // Custom logic before page opens
    if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order then
        ItemFastEntryItem."Custom Field" := 'Special Value';
end;
```

### Page Extensions

#### Extending the Main Page
```al
pageextension 50000 "Custom Item Fast Entry" extends "Item Fast Entry"
{
    layout
    {
        addafter("Description 2")
        {
            field("Custom Field"; Rec."Custom Field")
            {
                ApplicationArea = All;
                Caption = 'Custom Field';
            }
        }
    }
    
    actions
    {
        addafter(CreateItem)
        {
            action(CustomAction)
            {
                Caption = 'Custom Action';
                trigger OnAction()
                begin
                    // Custom action logic
                end;
            }
        }
    }
}
```

### Table Extensions

#### Extending Core Tables
```al
tableextension 50000 "Custom Item Fast Entry Item" extends "Item Fast Entry Item"
{
    fields
    {
        field(50000; "Custom Field"; Text[50])
        {
            Caption = 'Custom Field';
            DataClassification = CustomerContent;
        }
    }
}
```

## Integration Patterns

### Purchase Order Integration Pattern

```al
// Standard integration from purchase order subform
pageextension "Purchase Order Subform Ext" extends "Purchase Order Subform"
{
    actions
    {
        addafter("&Line")
        {
            action("Item Fast Entry")
            {
                ApplicationArea = All;
                Caption = 'Item Fast Entry';
                Image = NewItem;
                Enabled = Rec."No." = '';
                
                trigger OnAction()
                var
                    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
                begin
                    ItemFastEntryMgt.OpenItemFastEntryPageFromPurchaseOrderLine(Rec);
                end;
            }
        }
    }
}
```

### Batch Processing Pattern

```al
// Processing multiple items in batch
procedure CreateMultipleItems(var ItemDataList: List of [Record "Item Fast Entry Item"])
var
    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    ItemData: Record "Item Fast Entry Item";
    CreatedItems: List of [Code[20]];
    ItemNo: Code[20];
begin
    foreach ItemData in ItemDataList do begin
        ItemNo := ItemFastEntryMgt.CreateItemFromItemFastEntryItem(ItemData, TempVariants, TempColours);
        CreatedItems.Add(ItemNo);
    end;
end;
```

### Template Application Pattern

```al
// Applying templates programmatically
procedure ApplyTemplateToItem(var ItemFastEntryItem: Record "Item Fast Entry Item"; TemplateCode: Code[20])
var
    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    ItemTempl: Record "Item Templ.";
begin
    if ItemTempl.Get(TemplateCode) then
        ItemFastEntryMgt.ApplyItemTemplateToItemFastEntryItem(ItemFastEntryItem, ItemTempl, false);
end;
```

## Error Handling and Validation

### Standard Error Patterns

```al
// Error handling in custom implementations
procedure ValidateCustomField(var Rec: Record "Item Fast Entry Item")
begin
    if Rec."Custom Field" = '' then
        Error('Custom field cannot be empty');
        
    if not ValidateCustomFieldFormat(Rec."Custom Field") then
        Error('Custom field format is invalid');
end;
```

### Validation Helpers

```al
// Using built-in validation helpers
procedure ValidateRequiredFields(ItemFastEntryItem: Record "Item Fast Entry Item")
begin
    ItemFastEntryItem.TestField("Vendor No.");
    ItemFastEntryItem.TestField("Item Category Code");
    ItemFastEntryItem.TestField(Description);
    ItemFastEntryItem.TestField("Unit Cost (LCY)");
end;
```

## Performance Considerations

### Optimal Usage Patterns

1. **Use Temporary Tables**: All core tables are temporary for optimal performance
2. **Batch Operations**: Process multiple items together when possible
3. **Minimal Validation**: Only validate changed fields
4. **Efficient Queries**: Use proper filtering in custom implementations

### Performance Example
```al
// Efficient batch color processing
procedure ProcessMultipleColors(var TempColorList: Record "Item Fast Entry Colour" temporary)
begin
    if TempColorList.FindSet() then
        repeat
            // Process each color efficiently
            ProcessSingleColor(TempColorList);
        until TempColorList.Next() = 0;
end;
```

## Testing and Debugging

### Test Pattern Examples

```al
// Unit test pattern for custom implementations
procedure TestCustomValidation()
var
    ItemFastEntryItem: Record "Item Fast Entry Item";
    CustomImplementation: Codeunit "Custom Item Fast Entry";
begin
    // Arrange
    ItemFastEntryItem.Init();
    ItemFastEntryItem."Vendor No." := 'TEST001';
    
    // Act
    CustomImplementation.ValidateVendorNo(ItemFastEntryItem, ItemFastEntryItem, 0);
    
    // Assert
    Assert.AreEqual('Expected Value', ItemFastEntryItem."Custom Field", 'Custom validation failed');
end;
```

### Debugging Helpers

```al
// Debugging information access
procedure GetDebugInfo(ItemFastEntryItem: Record "Item Fast Entry Item"): Text
begin
    exit(StrSubstNo('Vendor: %1, Category: %2, Cost: %3', 
        ItemFastEntryItem."Vendor No.", 
        ItemFastEntryItem."Item Category Code", 
        ItemFastEntryItem."Unit Cost (LCY)"));
end;
```

This comprehensive API documentation provides all necessary information for integrating with, extending, and customizing the Item Fast Entry module while following Business Central best practices and maintaining optimal performance.