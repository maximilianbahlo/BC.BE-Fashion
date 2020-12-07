/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
table 5232730 "BET FN Shpg Agt Lbl XML Buf"
{
    Caption = 'Ship. Agent Label XML Buffer';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(20; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionMembers = Declaration,Start,"End",Value,Empty;
        }
        field(30; Value; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Value';
        }
        field(40; "Node Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Node Name';
        }
        field(50; Level; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Level';
        }
        field(60; "Big Value"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Big Value';
        }
        field(61; "Is big Value Node"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is big Value Node';
        }
        field(100; "Attribute Count"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attribute Count';
        }
        field(101; "Attribute 1"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Attribute 1';
        }
        field(102; "Attribute 2"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Attribute 2';
        }
        field(103; "Attribute 3"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Attribute 3';
        }
        field(104; "Attribute 4"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Attribute 4';
        }
        field(105; "Attribute 5"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Attribute 5';
        }
        field(106; "Attribute 6"; Text[250])
        {
            DataClassification = CustomerContent;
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

