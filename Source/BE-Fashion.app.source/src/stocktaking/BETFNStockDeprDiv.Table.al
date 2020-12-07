/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
table 5079355 "BET FN Stock Depr Div"
{
    Caption = 'Stockt. Depr. Division';
    DataCaptionFields = "No.", Description;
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
        field(4; Description; Text[30])
        {

            CalcFormula = Lookup("BET FN Division".Description WHERE(Code = FIELD(Division)));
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
                                                                        Division = FIELD(Division)));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Value before Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" WHERE("No." = FIELD("No."),
                                                                                           Division = FIELD(Division)));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Value after Depreciation"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" WHERE("No." = FIELD("No."),
                                                                                          Division = FIELD(Division)));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Depreciation Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" WHERE("No." = FIELD("No."),
                                                                                     Division = FIELD(Division)));
            Caption = 'Depreciation Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Comparison Stocktaking';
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
        key(Key1; "No.", "Stocktaking Date", Division)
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
        "Stocktaking%ItemCat/Season_GT".SetRange(Division, Division);
        "Stocktaking%ItemCat/Season_GT".DeleteAll();
    end;

    var
        "Stocktaking%ItemCat/Season_GT": Record "BET FN Stock Depr Item Cat Prd";
}

