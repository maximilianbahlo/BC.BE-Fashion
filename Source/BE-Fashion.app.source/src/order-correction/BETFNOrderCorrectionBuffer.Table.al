/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079254 "BET FN Order Correction Buffer"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Order Correction Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(3; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionCaption = 'Customer,Locaton';
            OptionMembers = Customer,Locaton;
        }
        field(4; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            TableRelation = if ("Source Type" = const(Customer)) Customer."No."
            else
            if ("Source Type" = const(Locaton)) Location.Code;
        }
        field(5; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(6; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = field("Item No."));
        }
        field(7; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(8; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(9; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(10; "Substitute Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Item No.';
            TableRelation = Item;
        }
        field(11; "Substitute Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Substitute Item No."));
        }
        field(12; "Substitute Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Colour';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Substitute Item No."));
        }
        field(13; "Substitute Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Substitute Item No."));
        }
        field(14; "Substitute Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Substitute Size Run"));
        }
        field(15; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(16; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(17; "Substitute Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(18; "Substitute Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Description 2';
        }
        field(19; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Source No.,Source No - Item Variant';
            OptionMembers = "Source No.","Source No - Item Variant";
        }
        field(20; "Source No. Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. Address';
        }
        field(21; "Source No. Address 2"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. Address 2';
        }
        field(22; "Source No. Address 3"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. Address 3';
        }
        field(23; "Source No. Address 4"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.Address 4';
        }
        field(24; "Source No. Address 5"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.Address 5';
        }
        field(25; "Source No. Address 6"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.Address 6';
        }
        field(26; "Source No. Address 7"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.Address 7';
        }
        field(27; "Source No. Address 8"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.Address 8';
        }
        field(28; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(29; "Document Table No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Document Table No.';
        }
        field(30; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Substitute Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Substitute Item No."),
                                                                                "Colour Code" = field("Substitute Colour")));
            Caption = 'Substitute Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "New Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'New Shipment Date';
        }
        field(33; "Affected Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Affected Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(34; "Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Source No.")));
            Caption = 'Customer Name';
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document Table No.", "Document Type", "Document No.", "Source Type", "Source No.", "Item No.", "Variant Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

