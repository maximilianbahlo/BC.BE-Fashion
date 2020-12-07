/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
table 5079353 "BET FN Stocktaking Depr Invt"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 27.10.15 Anpassung an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Stockt. Depr. Inventory';
    DataCaptionFields = "No.";
    DrillDownPageID = "BET FN Stocktaking Depr Invt";
    LookupPageID = "BET FN Stocktaking Depr Invt";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            TableRelation = "BET FN Stocktaking Depr";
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
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 27.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(7; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';

            trigger OnValidate()
            begin
                CalculateValue();
            end;
        }
        field(8; "Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price';
        }
        field(9; "Season Age Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Age Group';

            trigger OnLookup()
            var
                Season_LT: Record "BET FN Season";
                AgeGroup_LT: Record "BET FN Stock Depr Age Group";
            begin
                if "Depreciation Type" = "Depreciation Type"::Season then begin
                    Season_LT.Reset();
                    if Page.RunModal(0, Season_LT) = Action::LookupOK then;
                end else begin
                    AgeGroup_LT.Reset();
                    if Page.RunModal(0, AgeGroup_LT) = Action::LookupOK then;
                end;
            end;
        }
        field(10; "Previous Stocktaking"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Previous Stocktaking';
            TableRelation = "BET FN Stocktaking Depr";
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Comparison Stocktaking';
            Editable = false;
            TableRelation = "BET FN Stocktaking Depr";
        }
        field(20; "Item Category Depreciation %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Depreciation %';
            DecimalPlaces = 1 : 1;
            Editable = false;

            trigger OnValidate()
            begin
                CalculateValue();
            end;
        }
        field(21; "Fashion Risk %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Fashion Risk %';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                CalculateValue();
            end;
        }
        field(22; "Value before Depreciation"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Value before Depreciation';
        }
        field(23; "Value after Depreciation"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Value after Depreciation';
        }
        field(24; "Valuation Price after Depr."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price after Depr.';
        }
        field(25; "Average Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Average Unit Cost';
            Editable = false;
        }
        field(26; Description; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "Depreciation Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Depreciation Amount';
        }
        field(28; Manual; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manuel';
            Editable = false;
        }
        field(29; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
            TableRelation = "BET FN Division";
        }
        field(30; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(31; "Fashion Risk Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Fashion Risk Group';
        }
        field(40; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(42; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 27.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "Item Category Text"; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(44; "Comparison Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Stocktaking Depr Invt".Quantity WHERE("No." = FIELD("Comparison Stocktaking"),
                                                                        "Item No." = FIELD("Item No."),
                                                                        "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Comparison Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(45; "Comparison Price"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" WHERE("No." = FIELD("Comparison Stocktaking"),
                                                                                          "Item No." = FIELD("Item No."),
                                                                                          "Season Age Group" = FIELD("Season Age Group")));
            Caption = 'Comparison Price';
            Editable = false;
            FieldClass = FlowField;
        }
        field(46; "Depreciation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Depreciation Type';
            OptionCaption = 'Season,Age Group';
            OptionMembers = Season,"Age Group";
        }
    }

    keys
    {
        key(Key1; "No.", "Stocktaking Date", "Item No.", "Season Age Group")
        {
            Clustered = true;
            SumIndexFields = Quantity, "Value before Depreciation", "Value after Depreciation", "Depreciation Amount", "Valuation Price after Depr.";
        }
        key(Key2; "No.", "Stocktaking Date", "Item Category Code", "Item No.", Colour, "Season Age Group")
        {
            SumIndexFields = Quantity, "Value before Depreciation", "Value after Depreciation", "Depreciation Amount", "Valuation Price after Depr.";
        }
        key(Key3; "Stocktaking Date", "Season Age Group", Division, "Item Category Code", "Item No.", Colour)
        {
            SumIndexFields = Quantity, "Value before Depreciation", "Value after Depreciation", "Depreciation Amount", "Valuation Price after Depr.";
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure CalculateValue()
    begin
        "Value after Depreciation" := (1 - "Item Category Depreciation %" / 100) * "Value before Depreciation";
        if "Fashion Risk %" <> 0 then
            "Value after Depreciation" := (1 - "Fashion Risk %" / 100) * "Value after Depreciation";
        if Quantity <> 0 then
            "Valuation Price after Depr." := Round("Value after Depreciation" / Quantity)
        else
            "Valuation Price after Depr." := 0;
        "Depreciation Amount" := "Value before Depreciation" - "Value after Depreciation";
    end;
}

