/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079353 "BET FN Stocktaking Depr Invt"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 27.10.15 Anpassung an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Stockt. Depr. Inventory';
    DataCaptionFields = "No.";
    DrillDownPageId = "BET FN Stocktaking Depr Invt";
    LookupPageId = "BET FN Stocktaking Depr Invt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = "BET FN Stocktaking Depr";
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
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 27.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(7; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            begin
                CalculateValue();
            end;
        }
        field(8; "Valuation Price"; Decimal)
        {
            Caption = 'Valuation Price';
            ToolTip = 'Specifies the Valuation Price.';
        }
        field(9; "Season Age Group"; Code[10])
        {
            Caption = 'Season Age Group';
            ToolTip = 'Specifies the Season Age Group.';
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
            Caption = 'Previous Stocktaking';
            TableRelation = "BET FN Stocktaking Depr";
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            Caption = 'Comparison Stocktaking';
            Editable = false;
            TableRelation = "BET FN Stocktaking Depr";
            ToolTip = 'Specifies the Comparison Stocktaking.';
        }
        field(20; "Item Category Depreciation %"; Decimal)
        {
            Caption = 'Item Category Depreciation %';
            DecimalPlaces = 1 : 1;
            Editable = false;
            ToolTip = 'Specifies the Item Category Depreciation %.';
            trigger OnValidate()
            begin
                CalculateValue();
            end;
        }
        field(21; "Fashion Risk %"; Decimal)
        {
            Caption = 'Fashion Risk %';
            DecimalPlaces = 1 : 1;
            ToolTip = 'Specifies the Fashion Risk %.';
            trigger OnValidate()
            begin
                CalculateValue();
            end;
        }
        field(22; "Value before Depreciation"; Decimal)
        {
            Caption = 'Value before Depreciation';
            ToolTip = 'Specifies the Value before Depreciation.';
        }
        field(23; "Value after Depreciation"; Decimal)
        {
            Caption = 'Value after Depreciation';
            ToolTip = 'Specifies the Value after Depreciation.';
        }
        field(24; "Valuation Price after Depr."; Decimal)
        {
            Caption = 'Valuation Price after Depr.';
            ToolTip = 'Specifies the Valuation Price after Depr.';
        }
        field(25; "Average Unit Cost"; Decimal)
        {
            Caption = 'Average Unit Cost';
            Editable = false;
            ToolTip = 'Specifies the Average Unit Cost.';
        }
        field(26; Description; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Description.';
        }
        field(27; "Depreciation Amount"; Decimal)
        {
            Caption = 'Depreciation Amount';
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(28; Manual; Boolean)
        {
            Caption = 'Manuel';
            Editable = false;
            ToolTip = 'Specifies the Manual.';
        }
        field(29; Division; Code[10])
        {
            Caption = 'Division Code';
            TableRelation = "BET FN Division";
        }
        field(30; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(31; "Fashion Risk Group"; Code[10])
        {
            Caption = 'Fashion Risk Group';
            ToolTip = 'Specifies the Fashion Risk Group.';
        }
        field(40; "Vendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(42; "Colour Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 27.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "Item Category Text"; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Text';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Category Text.';
        }
        field(44; "Comparison Quantity"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Stocktaking Depr Invt".Quantity where("No." = field("Comparison Stocktaking"),
                                                                        "Item No." = field("Item No."),
                                                                        "Season Age Group" = field("Season Age Group")));
            Caption = 'Comparison Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(45; "Comparison Price"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" where("No." = field("Comparison Stocktaking"),
                                                                                          "Item No." = field("Item No."),
                                                                                          "Season Age Group" = field("Season Age Group")));
            Caption = 'Comparison Price';
            Editable = false;
            FieldClass = FlowField;
        }
        field(46; "Depreciation Type"; Enum "BET FN Depreciation Type")
        {
            Caption = 'Depreciation Type';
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

