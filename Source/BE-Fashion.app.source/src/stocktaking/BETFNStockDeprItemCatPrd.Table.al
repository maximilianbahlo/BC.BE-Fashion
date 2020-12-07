/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
table 5079351 "BET FN Stock Depr Item Cat Prd"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Stockt. Depr.% Item C./Period';
    DataCaptionFields = "No.";
    DrillDownPageID = "BET FN Stock Depr Item Cat Prd";
    LookupPageID = "BET FN Stock Depr Item Cat Prd";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Stocktaking Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Stocktaking Date';
        }
        field(3; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(4; "Season Age Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Age Group';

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
            DataClassification = CustomerContent;
            Caption = 'Depreciation %';
            DecimalPlaces = 1 : 1;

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
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
        }
        field(7; Quantity; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt".Quantity WHERE("No." = FIELD("No."),
                                                                        "Item Category Code" = FIELD("Item Category Code"),
                                                                        "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Value before Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" WHERE("No." = FIELD("No."),
                                                                                           "Item Category Code" = FIELD("Item Category Code"),
                                                                                           "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Value after Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" WHERE("No." = FIELD("No."),
                                                                                          "Item Category Code" = FIELD("Item Category Code"),
                                                                                          "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Depreciation Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" WHERE("No." = FIELD("No."),
                                                                                     "Item Category Code" = FIELD("Item Category Code"),
                                                                                     "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Amount of Decrepation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Description; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Comparison Stocktaking';
            Editable = false;
            TableRelation = "BET FN Stocktaking Depr";
        }
        field(15; "Season Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Description';
            Editable = false;
        }
        field(16; "Depreciation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Depreciation Type';
            OptionCaption = 'Season,Age Group';
            OptionMembers = Season,"Age Group";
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

