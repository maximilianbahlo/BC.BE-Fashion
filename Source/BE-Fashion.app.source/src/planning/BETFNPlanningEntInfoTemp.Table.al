/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138653 "BET FN Planning Ent Info Temp"
{

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Level1,Level2,Level3,Level4,Empty,Total';
            OptionMembers = L1,L2,L3,L4,Empty,Total;
        }
        field(3; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Einrückung';
        }
        field(4; Description; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; Level1; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene1';
        }
        field(11; Level2; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene2';
        }
        field(12; Level3; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene3';
        }
        field(13; Level4; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene4';
        }
        field(20; "Level 1 Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 1 Beschreibung';
        }
        field(21; "Level 2 Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 2 Beschreibung';
        }
        field(22; "Level 3 Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 3 Beschreibung';
        }
        field(23; "Level 4 Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 4 Beschreibung';
        }
        field(1000; "Purchase Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Quantity';
        }
        field(1001; "Purchase Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Value';
        }
        field(1002; "Purchase Value Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Value Sales';
        }
        field(1010; "Plan Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; Level1, Level2, Level3, Level4)
        {
        }
    }

    fieldgroups
    {
    }
}

