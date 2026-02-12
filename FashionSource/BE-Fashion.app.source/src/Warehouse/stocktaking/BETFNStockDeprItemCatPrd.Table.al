/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079351 "BET FN Stock Depr Item Cat Prd"
{

    Caption = 'Stockt. Depr.% Item C./Period';
    DataCaptionFields = "No.";
    DrillDownPageId = "BET FN Stock Depr Item Cat Prd";
    LookupPageId = "BET FN Stock Depr Item Cat Prd";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Season" = r,
                      tabledata "BET FN Stock Depr Age Group" = r,
                      tabledata "BET FN Stock Depr Item Cat" = r,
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
        field(3; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(4; "Season Age Group"; Code[10])
        {
            Caption = 'Season Age Group';
            ToolTip = 'Specifies the Season Age Group.';
            trigger OnLookup()
            var
                Season_LT: Record "BET FN Season";
                AgeGroup_LT: Record "BET FN Stock Depr Age Group";
                StocktDeprItemCategory_LT: Record "BET FN Stock Depr Item Cat";
            begin
                StocktDeprItemCategory_LT.Get("No.", "Stocktaking Date", "Item Category Code");
                case StocktDeprItemCategory_LT."Depreciation Type" of
                    StocktDeprItemCategory_LT."Depreciation Type"::Season:
                        begin
                            Season_LT.Reset();
                            if Page.RunModal(0, Season_LT) = Action::LookupOK then
                                Validate("Season Age Group", Season_LT.Code);
                        end;
                    StocktDeprItemCategory_LT."Depreciation Type"::"Age Group":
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
            Caption = 'Depreciation %';
            DecimalPlaces = 1 : 1;
            ToolTip = 'Specifies the Depreciation %.';
            trigger OnValidate()
            var
                StocktakingInventory_LT: Record "BET FN Stocktaking Depr Invt";
            begin
                StocktakingInventory_LT.SetRange("No.", "No.");
                StocktakingInventory_LT.SetRange("Stocktaking Date", "Stocktaking Date");
                StocktakingInventory_LT.SetRange("Item Category Code", "Item Category Code");
                StocktakingInventory_LT.SetRange("Season Age Group", "Season Age Group");
                if StocktakingInventory_LT.Find('-') then
                    repeat
                        StocktakingInventory_LT.Validate("Item Category Depreciation %", "Depreciation %");
                        StocktakingInventory_LT.Modify();
                    until StocktakingInventory_LT.Next() = 0;
            end;
        }
        field(6; Division; Code[10])
        {
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(7; Quantity; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt".Quantity where("No." = field("No."),
                                                                        "Item Category Code" = field("Item Category Code"),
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
                                                                                           "Item Category Code" = field("Item Category Code"),
                                                                                           "Season Age Group" = field("Season Age Group")));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value before Depreciation.';
        }
        field(9; "Value after Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" where("No." = field("No."),
                                                                                          "Item Category Code" = field("Item Category Code"),
                                                                                          "Season Age Group" = field("Season Age Group")));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value after Depreciation.';
        }
        field(10; "Depreciation Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" where("No." = field("No."),
                                                                                     "Item Category Code" = field("Item Category Code"),
                                                                                     "Season Age Group" = field("Season Age Group")));
            Caption = 'Amount of Decrepation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(11; Description; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Description.';
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            Caption = 'Comparison Stocktaking';
            Editable = false;
            TableRelation = "BET FN Stocktaking Depr";
        }
        field(15; "Season Description"; Text[30])
        {
            Caption = 'Season Description';
            Editable = false;
            ToolTip = 'Specifies the Season Description.';
        }
        field(16; "Depreciation Type"; Enum "BET FN Depreciation Type")
        {
            Caption = 'Depreciation Type';
        }
    }

    keys
    {
        key(Key1; "No.", "Stocktaking Date", "Item Category Code", "Season Age Group")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    var
        StocktakingAmortise_LT: Record "BET FN Stocktaking Depr";
        WasAlreadyCalculatedErr: Label '%1 %2 was already calculated.', Comment = '%1, %2';
    begin
        StocktakingAmortise_LT.Get("No.");
        if StocktakingAmortise_LT.Status = StocktakingAmortise_LT.Status::Closed then
            Error(WasAlreadyCalculatedErr, StocktakingAmortise_LT.TableCaption(), StocktakingAmortise_LT."No.");
    end;
}

