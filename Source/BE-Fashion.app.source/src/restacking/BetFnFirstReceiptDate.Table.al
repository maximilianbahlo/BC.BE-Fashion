/// <summary>
/// [restacking]
/// </summary>
table 5594120 "BET FN First Receipt Date"
{
    Caption = 'First Receipt Date';
    DrillDownPageId = "BET FN First Receipt Date";
    LookupPageId = "BET FN First Receipt Date";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(3; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            DataClassification = CustomerContent;
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(5; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(6; "Swimming Goods Whse."; Boolean)
        {
            Caption = 'Swimming Goods Whse.';
            DataClassification = CustomerContent;
        }
        field(7; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code", "Location Code")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Colour Code", "First Receipt Date", "Swimming Goods Whse.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Item No.", "First Receipt Date", "Swimming Goods Whse.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Item Category Code", "First Receipt Date", "Swimming Goods Whse.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

