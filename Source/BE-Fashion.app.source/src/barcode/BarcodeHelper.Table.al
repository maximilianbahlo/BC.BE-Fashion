table 5407858 "Barcode Helper"
{
    // beterna KWE 06.08.18 - angelegt


    fields
    {
        field(1; CharA; Text[10])
        {
            Caption = 'CharA';
            DataClassification = ToBeClassified;
        }
        field(2; CharB; Text[10])
        {
            Caption = 'CharB';
            DataClassification = ToBeClassified;
        }
        field(3; CharC; Text[10])
        {
            Caption = 'CharC';
            DataClassification = ToBeClassified;
        }
        field(4; Value; Code[3])
        {
            Caption = 'Value';
            DataClassification = ToBeClassified;
        }
        field(5; Encoding; Code[12])
        {
            Caption = 'Encoding';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; CharA)
        {
            Clustered = true;
        }
        key(Key2; Value)
        {
        }
    }

    fieldgroups
    {
    }
}

