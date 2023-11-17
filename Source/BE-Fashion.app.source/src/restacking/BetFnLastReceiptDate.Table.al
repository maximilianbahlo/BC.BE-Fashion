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
            TableRelation = Item;
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(5; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
        }
        field(6; "Last Receipt Quantity"; Decimal)
        {
            Caption = 'Last Receipt Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(7; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(8; "Origin Purch. Order No."; Code[20])
        {
            Caption = 'Origin Purch. Order No.';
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
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

