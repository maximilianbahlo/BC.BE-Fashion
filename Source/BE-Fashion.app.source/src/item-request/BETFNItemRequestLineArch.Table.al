table 5079290 "BET FN Item Request Line Arch"
{
    Caption = 'Item Request Line Archive';
    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Item Request Head Arch"."No." where("Version No." = field("Version No."));
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Colour";
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total";
        }
        field(8; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
        }
        field(9; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(10; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(11; "Brand Description"; Text[30])
        {
            CalcFormula = lookup("BET FN Brand".Description where(Code = field(Brand)));
            Caption = 'Brand Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            MinValue = 0;
        }
        field(13; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Unit Price';
        }
        field(14; "Line Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Amount';
        }
        field(15; "Outstanding Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(16; "Quantity Received"; Decimal)
        {
            DataClassification = CustomerContent;
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(17; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
        }
        field(18; "Quantity Shipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(19; "Quantity In Transfer Orders"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity In Transfer Orders';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(20; "Check Availability"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Availability';
        }
        field(30; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            TableRelation = "BET FN EAN";
        }
        field(31; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false),
                                           "BET FN Shop" = const(true));
        }
        field(32; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(60; "Target Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Type';
        }
        field(61; "Target Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Subtype';
        }
        field(62; "Target No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Target No.';
        }
        field(63; "Target Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Line No.';
        }
        field(65; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(66; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(67; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(68; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(70; "Transfer-from Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(75; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionMembers = Item,Surcharge;
            OptionCaption = 'Item, Surcharge';
        }
        field(80; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
        }
        field(81; "Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(84; "Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(100; "Version No."; Integer)
        {
            Caption = 'Version No.';
            DataClassification = CustomerContent;
        }
        field(101; "Doc. No. Occurrence"; Integer)
        {
            Caption = 'Doc. No. Occurrence';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Version No.", "Doc. No. Occurrence")
        {
        }
        key(Key2; "Document No.", "Line No.", "Doc. No. Occurrence", "Version No.")
        {
        }
    }
}

