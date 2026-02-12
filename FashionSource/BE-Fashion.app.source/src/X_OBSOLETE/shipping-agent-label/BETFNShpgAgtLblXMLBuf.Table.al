/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5232730 "BET FN Shpg Agt Lbl XML Buf"
{
    Caption = 'Shipping Agent Label XML Buffer';
    TableType = Temporary;
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(20; "Line Type"; Enum "BET FN Shpg Agt Lbl XML Ln Typ")
        {
            Caption = 'Line Type';
        }
        field(30; Value; Text[250])
        {
            Caption = 'Value';
        }
        field(40; "Node Name"; Text[50])
        {
            Caption = 'Node Name';
        }
        field(50; Level; Integer)
        {
            Caption = 'Level';
        }
        field(60; "Big Value"; Blob)
        {
            Caption = 'Big Value';
        }
        field(61; "Is big Value Node"; Boolean)
        {
            Caption = 'Is big Value Node';
        }
        field(100; "Attribute Count"; Integer)
        {
            Caption = 'Attribute Count';
        }
        field(101; "Attribute 1"; Text[250])
        {
            Caption = 'Attribute 1';
        }
        field(102; "Attribute 2"; Text[250])
        {
            Caption = 'Attribute 2';
        }
        field(103; "Attribute 3"; Text[250])
        {
            Caption = 'Attribute 3';
        }
        field(104; "Attribute 4"; Text[250])
        {
            Caption = 'Attribute 4';
        }
        field(105; "Attribute 5"; Text[250])
        {
            Caption = 'Attribute 5';
        }
        field(106; "Attribute 6"; Text[250])
        {
            Caption = 'Attribute 6';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

