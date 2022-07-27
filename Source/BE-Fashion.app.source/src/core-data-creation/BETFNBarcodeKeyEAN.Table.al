/// <summary>
/// [core-data-creation]
/// Modules: 
/// </summary>
table 5079345 "BET FN Barcode Key EAN"
{
    Caption = 'Fashion Bar Code Key';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Field 1"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field 1';
        }
        field(2; "Field 2"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field 2';
        }
        field(3; "Field 3"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field 3';
        }
        field(4; "Field 4"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field 4';
        }
        field(5; "Field 5"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field 5';
        }
        field(6; "Field 6"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field 6';
        }
        field(7; "Field 7"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field 7';
        }
        field(14; "Field A"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field A';
        }
        field(15; "Field B"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field B';
        }
        field(16; "Field C"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Field C';
        }
    }

    keys
    {
        key(Key1; "Field 1")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

