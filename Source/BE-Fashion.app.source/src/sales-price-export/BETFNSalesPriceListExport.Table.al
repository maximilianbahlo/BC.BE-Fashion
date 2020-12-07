/// <summary>
/// [sales-price-export]
/// Modules: 
/// </summary>
table 5079304 "BET FN Sales Price List Export"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Sales Price Export';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(10; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(11; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(12; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(13; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(14; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(20; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code WHERE("Item No." = FIELD("Item No."),
                                            "Colour Code" = FIELD(Colour),
                                            "Size Run" = FIELD("Size Run"),
                                            Size = FIELD(Size));
        }
        field(21; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(25; "Sequence Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence Size';
        }
        field(100; "Cust. Price Group 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cust. Price Group 1';
            TableRelation = "Customer Price Group";
        }
        field(101; "Cust. Price Group 1 Currency"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cust. Price Group 1 Currency';
            TableRelation = Currency;
        }
        field(102; "Cust. Price Group 1 Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Cust. Price Group 1 Price';
        }
        field(103; "Cust. Price Group 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cust. Price Group 2';
            TableRelation = "Customer Price Group";
        }
        field(104; "Cust. Price Group 2 Currency"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cust. Price Group 2 Currency';
            TableRelation = Currency;
        }
        field(105; "Cust. Price Group 2 Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Cust. Price Group 2 Price';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No. 2", "Size Run", Colour, "Sequence Size")
        {
        }
    }

    fieldgroups
    {
    }
}

