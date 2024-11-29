/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079254 "BET FN Order Correction Buffer"
{
    Caption = 'Order Correction Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(3; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Customer,Locaton';
            OptionMembers = Customer,Locaton;
            ToolTip = 'Specifies the Source Type.';
        }
        field(4; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = if ("Source Type" = const(Customer)) Customer."No."
            else
            if ("Source Type" = const(Locaton)) Location.Code;
            ToolTip = 'Specifies the Source No.';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(6; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(7; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(8; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(9; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(10; "Substitute Item No."; Code[20])
        {
            Caption = 'Substitute Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Substitute Item No.';
        }
        field(11; "Substitute Variant Code"; Code[10])
        {
            Caption = 'Substitute Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Variant Code.';
        }
        field(12; "Substitute Colour"; Code[35])
        {
            Caption = 'Substitute Colour';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Colour.';
        }
        field(13; "Substitute Size Run"; Code[10])
        {
            Caption = 'Substitute Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Size Run.';
        }
        field(14; "Substitute Size"; Code[10])
        {
            Caption = 'Substitute Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Substitute Size Run"));
            ToolTip = 'Specifies the Substitute Size.';
        }
        field(15; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(16; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(17; "Substitute Description"; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Substitute Description.';
        }
        field(18; "Substitute Description 2"; Text[50])
        {
            Caption = 'Substitute Description 2';
            ToolTip = 'Specifies the Substitute Description 2.';
        }
        field(19; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Source No.,Source No - Item Variant';
            OptionMembers = "Source No.","Source No - Item Variant";
            ToolTip = 'Specifies the Line Type.';
        }
        field(20; "Source No. Address"; Text[100])
        {
            Caption = 'Source No. Address';
            ToolTip = 'Specifies the Source No. Address.';
        }
        field(21; "Source No. Address 2"; Text[100])
        {
            Caption = 'Source No. Address 2';
            ToolTip = 'Specifies the Source No. Address 2.';
        }
        field(22; "Source No. Address 3"; Text[100])
        {
            Caption = 'Source No. Address 3';
            ToolTip = 'Specifies the Source No. Address 3.';
        }
        field(23; "Source No. Address 4"; Text[100])
        {
            Caption = 'Source No.Address 4';
            ToolTip = 'Specifies the Source No. Address 4.';
        }
        field(24; "Source No. Address 5"; Text[100])
        {
            Caption = 'Source No.Address 5';
            ToolTip = 'Specifies the Source No. Address 5.';
        }
        field(25; "Source No. Address 6"; Text[100])
        {
            Caption = 'Source No.Address 6';
            ToolTip = 'Specifies the Source No. Address 6.';
        }
        field(26; "Source No. Address 7"; Text[100])
        {
            Caption = 'Source No.Address 7';
            ToolTip = 'Specifies the Source No. Address 7.';
        }
        field(27; "Source No. Address 8"; Text[100])
        {
            Caption = 'Source No.Address 8';
            ToolTip = 'Specifies the Source No. Address 8.';
        }
        field(28; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(29; "Document Table No."; Integer)
        {
            BlankZero = true;
            Caption = 'Document Table No.';
            ToolTip = 'Specifies the Document Table No.';
        }
        field(30; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(31; "Substitute Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Substitute Item No."),
                                                                                "Colour Code" = field("Substitute Colour")));
            Caption = 'Substitute Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Substitute Colour Description.';
        }
        field(32; "New Shipment Date"; Date)
        {
            Caption = 'New Shipment Date';
            ToolTip = 'Specifies the New Shipment Date.';
        }
        field(33; "Affected Quantity"; Decimal)
        {
            Caption = 'Affected Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Affected Quantity.';
        }
        field(34; "Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Source No.")));
            Caption = 'Customer Name';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Customer Name.';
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

