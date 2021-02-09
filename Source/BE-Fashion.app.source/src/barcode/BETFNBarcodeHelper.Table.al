/// <summary>
/// [barcode]
/// Modules: 
/// </summary>
table 5407858 "BET FN Barcode Helper"
{
    // beterna KWE 06.08.18 - angelegt
    TableType = Temporary;

    fields
    {
        field(1; CharA; Text[10])
        {

            Caption = 'CharA';
            DataClassification = CustomerContent;
        }
        field(2; CharB; Text[10])
        {

            Caption = 'CharB';
            DataClassification = CustomerContent;
        }
        field(3; CharC; Text[10])
        {

            Caption = 'CharC';
            DataClassification = CustomerContent;
        }
        field(4; Value; Code[3])
        {

            Caption = 'Value';
            DataClassification = CustomerContent;
        }
        field(5; Encoding; Code[12])
        {

            Caption = 'Encoding';
            DataClassification = CustomerContent;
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

