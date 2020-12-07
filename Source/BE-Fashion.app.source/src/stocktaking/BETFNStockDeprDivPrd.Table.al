/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
table 5079354 "BET FN Stock Depr Div Prd"
{
    Caption = 'Stockt. Depr.% Division/Period';
    DataCaptionFields = "No.";
    DrillDownPageID = "BET FN Stocktaking Depr Div Lt";
    LookupPageID = "BET FN Stocktaking Depr Div Lt";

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
        field(3; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
        }
        field(4; "Season Age Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Age Group';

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
            DataClassification = CustomerContent;
            Caption = 'Decrepation %';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                StocktakingInventory_GT.SetRange("No.", "No.");
                StocktakingInventory_GT.SetRange("Stocktaking Date", "Stocktaking Date");

                "Stocktaking%ItemCat/Season_GT".SetRange("No.", "No.");
                "Stocktaking%ItemCat/Season_GT".SetRange("Stocktaking Date", "Stocktaking Date");
                "Stocktaking%ItemCat/Season_GT".SetRange(Division, Division);
                "Stocktaking%ItemCat/Season_GT".SetRange("Season Age Group", "Season Age Group");
                if "Stocktaking%ItemCat/Season_GT".Find('-') then
                    repeat
                        "Stocktaking%ItemCat/Season_GT".Validate("Depreciation %", "Depreciation %");
                        "Stocktaking%ItemCat/Season_GT".Modify();
                        StocktakingInventory_GT.SetRange("Item Category Code", "Stocktaking%ItemCat/Season_GT"."Item Category Code");
                        StocktakingInventory_GT.SetRange("Season Age Group", "Stocktaking%ItemCat/Season_GT"."Season Age Group");
                        if StocktakingInventory_GT.Find('-') then
                            repeat
                                StocktakingInventory_GT.Validate("Item Category Depreciation %", "Stocktaking%ItemCat/Season_GT"."Depreciation %");
                                StocktakingInventory_GT.Modify();
                            until StocktakingInventory_GT.Next() = 0;
                    until "Stocktaking%ItemCat/Season_GT".Next() = 0;
            end;
        }
        field(7; Quantity; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt".Quantity WHERE("No." = FIELD("No."),
                                                                        Division = FIELD(Division),
                                                                        "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Value before Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" WHERE("No." = FIELD("No."),
                                                                                           Division = FIELD(Division),
                                                                                           "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Value after Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" WHERE("No." = FIELD("No."),
                                                                                          Division = FIELD(Division),
                                                                                          "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Depreciation Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" WHERE("No." = FIELD("No."),
                                                                                     Division = FIELD(Division),
                                                                                     "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Depreciation Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Description; Text[30])
        {

            CalcFormula = Lookup("BET FN Division".Description WHERE(Code = FIELD(Division)));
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
        field(15; "Description Season"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description Season';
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
        "Stocktaking%ItemCat/Season_GT": Record "BET FN Stock Depr Item Cat Prd";
        StocktakingAmortise_GT: Record "BET FN Stocktaking Depr";
        StocktakingInventory_GT: Record "BET FN Stocktaking Depr Invt";
}

