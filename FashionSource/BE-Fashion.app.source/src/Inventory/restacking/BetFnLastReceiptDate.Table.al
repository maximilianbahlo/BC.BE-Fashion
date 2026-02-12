/// <summary>
/// [restacking]
/// </summary>
table 5594121 "BET FN Last Receipt Date"
{
    Caption = 'Last Receipt Date';
    DrillDownPageId = "BET FN Last Receipt Date";
    LookupPageId = "BET FN Last Receipt Date";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No..';
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(3; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
            ToolTip = 'Specifies the Last Receipt Date.';
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(5; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(6; "Last Receipt Quantity"; Decimal)
        {
            Caption = 'Last Receipt Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Last Receipt Quantity.';
        }
        field(7; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(8; "Origin Purch. Order No."; Code[20])
        {
            Caption = 'Origin Purch. Order No.';
            ToolTip = 'Specifies the Origin Purch. Order No.';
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

