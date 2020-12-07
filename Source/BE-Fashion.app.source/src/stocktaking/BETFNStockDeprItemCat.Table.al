/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
table 5079352 "BET FN Stock Depr Item Cat"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Stockt. Depr. Item Category';
    DataCaptionFields = "No.", Description;
    DrillDownPageID = "BET FN Stock Depr Item Cat Lt";
    LookupPageID = "BET FN Stock Depr Item Cat Lt";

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
        field(4; Description; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
        }
        field(7; Quantity; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt".Quantity WHERE("No." = FIELD("No."),
                                                                        "Item Category Code" = FIELD("Item Category Code")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Value before Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" WHERE("No." = FIELD("No."),
                                                                                           "Item Category Code" = FIELD("Item Category Code")));
            Caption = 'Value before Stocktaking';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Value after Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" WHERE("No." = FIELD("No."),
                                                                                          "Item Category Code" = FIELD("Item Category Code")));
            Caption = 'Value after Stocktaking';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Depreciation Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" WHERE("No." = FIELD("No."),
                                                                                     "Item Category Code" = FIELD("Item Category Code")));
            Caption = 'Depreciation Amount';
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
        key(Key1; "No.", "Stocktaking Date", "Item Category Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        "Stocktaking%ItemCat/Season_GT".SetRange("No.", "No.");
        "Stocktaking%ItemCat/Season_GT".SetRange("Item Category Code", "Item Category Code");
        "Stocktaking%ItemCat/Season_GT".DeleteAll();
    end;

    var
        "Stocktaking%ItemCat/Season_GT": Record "BET FN Stock Depr Item Cat Prd";
}

