/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581076 "BET FN Item Restg Colour ToLoc"
{
    Caption = 'Item Restacking Colour To Location';
    DrillDownPageID = "BET FN Item Restg ColourToLocs";
    LookupPageID = "BET FN Item Restg ColourToLocs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "BET FN Item Restg Header";
            DataClassification = CustomerContent;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
            DataClassification = CustomerContent;
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(11; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;
        }
        field(12; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(13; "Source Company"; Text[30])
        {
            Caption = 'Source Company';
            TableRelation = Company.Name;
            DataClassification = CustomerContent;
        }
        field(14; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(15; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            DataClassification = CustomerContent;
        }
        field(16; "No. of Weeks First Receipt"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of Weeks First Receipt';
            DataClassification = CustomerContent;
        }
        field(17; "Sales Rate Colour"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate Colour';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(18; "Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Price';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(19; "Direct Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(20; "Sales Margin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(21; "Sales Margin %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin %';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(22; "Cust. Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group".Code;
            DataClassification = CustomerContent;
        }
        field(23; "Sequence of Sorting"; Integer)
        {
            BlankZero = true;
            Caption = 'Sequence of Receive';
            DataClassification = CustomerContent;
        }
        field(24; "Quantity to Receive"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("BET FN Item Restg Inbound Qty"."Quantity to Receive" WHERE("Document No." = FIELD("Document No."),
                                                                                         "To Location Code" = FIELD("Location Code"),
                                                                                         "Item No." = FIELD("Item No."),
                                                                                         Colour = FIELD(Colour)));
            Caption = 'Quantity to Receive';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
        }
        field(25; "Modified Manually"; Boolean)
        {
            Caption = 'Modified Manually';
            DataClassification = CustomerContent;
        }
        field(26; "Starting Date Sales Rate"; Date)
        {
            Caption = 'Starting Date Sales Rate';
            DataClassification = CustomerContent;
        }
        field(27; "Ending Date Sales Rate"; Date)
        {
            Caption = 'Ending Date Sales Rate';
            DataClassification = CustomerContent;
        }
        field(100; "Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Location Address"; Text[100])
        {
            CalcFormula = Lookup(Location.Address WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Location City"; Text[30])
        {
            CalcFormula = Lookup(Location.City WHERE(Code = FIELD("Location Code")));
            Caption = 'Location City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Location Post Code"; Code[20])
        {
            CalcFormula = Lookup(Location."Post Code" WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Location Country/Region Code"; Code[10])
        {
            CalcFormula = Lookup(Location."Country/Region Code" WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Country/Region";
        }
        field(105; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Item No.", Colour, "Location Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Sales Rate Colour")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Item No.", Colour, "Sequence of Sorting", "Sales Rate Colour")
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; "Location Code")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

