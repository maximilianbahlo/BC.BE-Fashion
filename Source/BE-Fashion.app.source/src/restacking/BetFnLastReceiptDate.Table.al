/// <summary>
/// [restacking]
/// </summary>
table 5594121 "BET FN Last Receipt Date"
{
    Caption = 'Last Receipt Date';
    DrillDownPageId = "BET FN Last Receipt Date";
    LookupPageId = "BET FN Last Receipt Date";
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
        field(3; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
            DataClassification = CustomerContent;
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(5; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
            DataClassification = CustomerContent;
        }
        field(6; "Last Receipt Quantity"; Decimal)
        {
            Caption = 'Last Receipt Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(7; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            DataClassification = CustomerContent;
            TableRelation = "Item Ledger Entry";
        }
        field(8; "Origin Purch. Order No."; Code[20])
        {
            Caption = 'Origin Purch. Order No.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code", "Location Code")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Colour Code", "Last Receipt Date")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

