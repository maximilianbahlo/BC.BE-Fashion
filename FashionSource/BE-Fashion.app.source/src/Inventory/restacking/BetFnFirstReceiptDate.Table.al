/// <summary>
/// [restacking]
/// </summary>
table 5594120 "BET FN First Receipt Date"
{
    Caption = 'First Receipt Date';
    DrillDownPageId = "BET FN First Receipt Date";
    LookupPageId = "BET FN First Receipt Date";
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
        field(3; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            ToolTip = 'Specifies the First Receipt Date.';
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(5; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(6; "Swimming Goods Whse."; Boolean)
        {
            Caption = 'Swimming Goods Whse.';
            ToolTip = 'Specifies the Swimming Goods Whse.';
        }
        field(7; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the Item Category Code.';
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Item No.", "First Receipt Date", "Swimming Goods Whse.")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; "Item Category Code", "First Receipt Date", "Swimming Goods Whse.")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

