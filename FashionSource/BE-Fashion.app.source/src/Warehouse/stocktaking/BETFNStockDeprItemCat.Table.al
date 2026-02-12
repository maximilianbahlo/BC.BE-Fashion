/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079352 "BET FN Stock Depr Item Cat"
{

    Caption = 'Stockt. Depr. Item Category';
    DataCaptionFields = "No.", Description;
    DrillDownPageId = "BET FN Stock Depr Item Cat Lt";
    LookupPageId = "BET FN Stock Depr Item Cat Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Stock Depr Item Cat Prd" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; "Stocktaking Date"; Date)
        {
            Caption = 'Stocktaking Date';
            ToolTip = 'Specifies the Stocktaking Date.';
        }
        field(3; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(4; Description; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Description.';
        }
        field(5; Division; Code[10])
        {
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(7; Quantity; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt".Quantity where("No." = field("No."),
                                                                        "Item Category Code" = field("Item Category Code")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(8; "Value before Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" where("No." = field("No."),
                                                                                           "Item Category Code" = field("Item Category Code")));
            Caption = 'Value before Stocktaking';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value before Depreciation.';
        }
        field(9; "Value after Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" where("No." = field("No."),
                                                                                          "Item Category Code" = field("Item Category Code")));
            Caption = 'Value after Stocktaking';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value after Depreciation.';
        }
        field(10; "Depreciation Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" where("No." = field("No."),
                                                                                     "Item Category Code" = field("Item Category Code")));
            Caption = 'Depreciation Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            Caption = 'Comparison Stocktaking';
            Editable = false;
            TableRelation = "BET FN Stocktaking Depr";
            ToolTip = 'Specifies the Comparison Stocktaking.';
        }
        field(16; "Depreciation Type"; Enum "BET FN Depreciation Type")
        {
            Caption = 'Depreciation Type';
        }
    }

    keys
    {
        key(Key1; "No.", "Stocktaking Date", "Item Category Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNStockDeprItemCatPrd: Record "BET FN Stock Depr Item Cat Prd";
    begin
        BETFNStockDeprItemCatPrd.SetRange("No.", "No.");
        BETFNStockDeprItemCatPrd.SetRange("Item Category Code", "Item Category Code");
        BETFNStockDeprItemCatPrd.DeleteAll();
    end;
}

