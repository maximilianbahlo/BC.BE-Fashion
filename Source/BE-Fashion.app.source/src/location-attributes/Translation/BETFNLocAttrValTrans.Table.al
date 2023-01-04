table 5079272 "BET FN Loc Attr Val Trans"
{
    Caption = 'Location Attribute Value Translation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Attribute ID"; Integer)
        {
            Caption = 'Attribute ID';
            NotBlank = true;
            DataClassification = CustomerContent;
        }
        field(2; ID; Integer)
        {
            Caption = 'ID';
            NotBlank = true;
            DataClassification = CustomerContent;
        }
        field(4; "Language Code"; Code[10])
        {
            Caption = 'Language Code';
            NotBlank = true;
            TableRelation = Language;
            DataClassification = CustomerContent;
        }
        field(5; Name; Text[250])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Attribute ID", ID, "Language Code")
        {
            Clustered = true;
        }
    }
}

