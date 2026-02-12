/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079355 "BET FN Stock Depr Div"
{
    Caption = 'Stockt. Depr. Division';
    DataCaptionFields = "No.", Description;
    DrillDownPageId = "BET FN Stocktaking Depr Div Lt";
    LookupPageId = "BET FN Stocktaking Depr Div Lt";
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
        field(4; Description; Text[30])
        {
            CalcFormula = lookup("BET FN Division".Description where(Code = field(Division)));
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
                                                                        Division = field(Division)));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(8; "Value before Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" where("No." = field("No."),
                                                                                           Division = field(Division)));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value before Depreciation.';
        }
        field(9; "Value after Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" where("No." = field("No."),
                                                                                          Division = field(Division)));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value after Depreciation.';
        }
        field(10; "Depreciation Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" where("No." = field("No."),
                                                                                     Division = field(Division)));
            Caption = 'Depreciation Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            Caption = 'Comparison Stocktaking';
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
        key(Key1; "No.", "Stocktaking Date", Division)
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
        BETFNStockDeprItemCatPrd.SetRange(Division, Division);
        BETFNStockDeprItemCatPrd.DeleteAll();
    end;
}

