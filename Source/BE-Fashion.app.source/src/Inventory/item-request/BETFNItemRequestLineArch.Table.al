table 5079290 "BET FN Item Request Line Arch"
{
    Caption = 'Item Request Line Archive';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Item Request Head Arch"."No." where("Version No." = field("Version No."));
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the item No. of the line.';
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the item.';
        }
        field(5; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the second item No. of the line.';
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Colour";
            ToolTip = 'Specifies the colour of the item.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the sizeRun of the item.';
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the size of the item.';
        }
        field(9; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant Code of the item.';
        }
        field(10; Brand; Code[10])
        {
            Caption = 'Brand Code';
            ToolTip = 'Specifies the brand of the item.';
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
            Caption = 'Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the quantity of the item.';
        }
        field(13; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Price';
            ToolTip = 'Specifies the unit Price of the item.';
        }
        field(14; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            ToolTip = 'Specifies the whole price of the line.';
        }
        field(15; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies how much of the quantity in this line is still outstanding.';
        }
        field(16; "Quantity Received"; Decimal)
        {
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies how much of the quantity has already received.';
        }
        field(17; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the expected Receipt Date of the line.';
        }
        field(18; "Quantity Shipped"; Decimal)
        {
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the value of the Quantity Shipped field.';
        }
        field(19; "Quantity In Transfer Orders"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity In Transfer Orders';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies how much Quantity is in the transfer order currently.';
        }
        field(20; "Check Availability"; Boolean)
        {
            Caption = 'Check Availability';
        }
        field(30; "EAN-Code"; Code[20])
        {
            Caption = 'EAN-Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN Code of the line.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(33; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN Code of the item.';
        }
        field(31; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false),
                                           "BET FN Shop" = const(true));
        }
        field(32; "Order Date"; Date)
        {
            Caption = 'Order Date';
        }
        field(60; "Target Type"; Integer)
        {
            Caption = 'Target Type';
            ToolTip = 'Specifies the Target Type of the line.';
        }
        field(61; "Target Subtype"; Integer)
        {
            Caption = 'Target Subtype';
            ToolTip = 'Specifies the Target Subtype of the line.';
        }
        field(62; "Target No."; Code[20])
        {
            Caption = 'Target No.';
            ToolTip = 'Specifies the target No of the line.';
        }
        field(63; "Target Line No."; Integer)
        {
            Caption = 'Target Line No.';
            ToolTip = 'Specifies the target Line No of the line.';
        }
        field(65; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(66; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(67; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(68; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(70; "Transfer-from Code"; Code[10])
        {
            Caption = 'Transfer-from Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies from which location the item is delivered.';
        }
        field(75; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = Item,Surcharge;
            OptionCaption = 'Item, Surcharge';
            ToolTip = 'Specifies the type of the line.';
        }
        field(80; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies the value of the Canceled field.';
        }
        field(81; "Cancel Reason Code"; Code[10])
        {
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the value of the Cancel Reason Code field.';
        }
        field(84; "Canceled Quantity"; Decimal)
        {
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(100; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(101; "Doc. No. Occurrence"; Integer)
        {
            Caption = 'Doc. No. Occurrence';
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

