/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079354 "BET FN Stock Depr Div Prd"
{
    Caption = 'Stockt. Depr.% Division/Period';
    DataCaptionFields = "No.";
    DrillDownPageId = "BET FN Stock Depr Div Prd";
    LookupPageId = "BET FN Stock Depr Div Prd";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Season" = r,
                      tabledata "BET FN Stock Depr Age Group" = r,
                      tabledata "BET FN Stock Depr Div" = r,
                      tabledata "BET FN Stock Depr Item Cat Prd" = rm,
                      tabledata "BET FN Stocktaking Depr" = r,
                      tabledata "BET FN Stocktaking Depr Invt" = rm;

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
        field(3; Division; Code[10])
        {
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(4; "Season Age Group"; Code[10])
        {
            Caption = 'Season Age Group';
            ToolTip = 'Specifies the Season Age Group.';
            trigger OnLookup()
            var
                Season_LT: Record "BET FN Season";
                AgeGroup_LT: Record "BET FN Stock Depr Age Group";
                StocktDeprDivision_LT: Record "BET FN Stock Depr Div";
            begin
                StocktDeprDivision_LT.Get("No.", "Stocktaking Date", Division);
                case StocktDeprDivision_LT."Depreciation Type" of
                    StocktDeprDivision_LT."Depreciation Type"::Season:
                        begin
                            Season_LT.Reset();
                            if Page.RunModal(0, Season_LT) = Action::LookupOK then
                                Validate("Season Age Group", Season_LT.Code);
                        end;
                    StocktDeprDivision_LT."Depreciation Type"::"Age Group":
                        begin
                            AgeGroup_LT.Reset();
                            if Page.RunModal(0, AgeGroup_LT) = Action::LookupOK then
                                Validate("Season Age Group", AgeGroup_LT.Code);
                        end;
                end;
            end;
        }
        field(5; "Depreciation %"; Decimal)
        {
            Caption = 'Decrepation %';
            DecimalPlaces = 1 : 1;
            ToolTip = 'Specifies the Depreciation %.';
            trigger OnValidate()
            begin
                StocktakingInventory_GT.SetRange("No.", "No.");
                StocktakingInventory_GT.SetRange("Stocktaking Date", "Stocktaking Date");

                BETFNStockDeprItemCatPrd.SetRange("No.", "No.");
                BETFNStockDeprItemCatPrd.SetRange("Stocktaking Date", "Stocktaking Date");
                BETFNStockDeprItemCatPrd.SetRange(Division, Division);
                BETFNStockDeprItemCatPrd.SetRange("Season Age Group", "Season Age Group");
                if BETFNStockDeprItemCatPrd.Find('-') then
                    repeat
                        BETFNStockDeprItemCatPrd.Validate("Depreciation %", "Depreciation %");
                        BETFNStockDeprItemCatPrd.Modify();
                        StocktakingInventory_GT.SetRange("Item Category Code", BETFNStockDeprItemCatPrd."Item Category Code");
                        StocktakingInventory_GT.SetRange("Season Age Group", BETFNStockDeprItemCatPrd."Season Age Group");
                        if StocktakingInventory_GT.Find('-') then
                            repeat
                                StocktakingInventory_GT.Validate("Item Category Depreciation %", BETFNStockDeprItemCatPrd."Depreciation %");
                                StocktakingInventory_GT.Modify();
                            until StocktakingInventory_GT.Next() = 0;
                    until BETFNStockDeprItemCatPrd.Next() = 0;
            end;
        }
        field(7; Quantity; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt".Quantity where("No." = field("No."),
                                                                        Division = field(Division),
                                                                        "Season Age Group" = field("Season Age Group")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(8; "Value before Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" where("No." = field("No."),
                                                                                           Division = field(Division),
                                                                                           "Season Age Group" = field("Season Age Group")));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value before Depreciation.';
        }
        field(9; "Value after Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" where("No." = field("No."),
                                                                                          Division = field(Division),
                                                                                          "Season Age Group" = field("Season Age Group")));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value after Depreciation.';
        }
        field(10; "Depreciation Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" where("No." = field("No."),
                                                                                     Division = field(Division),
                                                                                     "Season Age Group" = field("Season Age Group")));
            Caption = 'Depreciation Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(11; Description; Text[30])
        {
            CalcFormula = lookup("BET FN Division".Description where(Code = field(Division)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            Caption = 'Comparison Stocktaking';
            Editable = false;
            TableRelation = "BET FN Stocktaking Depr";
        }
        field(15; "Description Season"; Text[30])
        {
            Caption = 'Description Season';
            Editable = false;
            ToolTip = 'Specifies the Description Season.';
        }
        field(16; "Depreciation Type"; Enum "BET FN Depreciation Type")
        {
            Caption = 'Depreciation Type';
        }
    }

    keys
    {
        key(Key1; "No.", "Stocktaking Date", Division, "Season Age Group")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    var
        WasAlreadyCalculatedErr: Label '%1 %2 was already calculated.', Comment = '%1, %2';
    begin
        StocktakingAmortise_GT.Get("No.");
        if StocktakingAmortise_GT.Status = StocktakingAmortise_GT.Status::Closed then
            Error(WasAlreadyCalculatedErr, StocktakingAmortise_GT.TableCaption(), StocktakingAmortise_GT."No.");
    end;

    var
        BETFNStockDeprItemCatPrd: Record "BET FN Stock Depr Item Cat Prd";
        StocktakingAmortise_GT: Record "BET FN Stocktaking Depr";
        StocktakingInventory_GT: Record "BET FN Stocktaking Depr Invt";
}

