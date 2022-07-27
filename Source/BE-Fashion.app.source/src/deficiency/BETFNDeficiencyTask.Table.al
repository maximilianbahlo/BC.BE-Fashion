/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594094 "BET FN Deficiency Task"
{
    Caption = 'Deficiency Task';
    DrillDownPageID = "BET FN Deficiency Task";
    LookupPageID = "BET FN Deficiency Task";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Base Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Base Quantity';
            DecimalPlaces = 0 : 5;
            MaxValue = 1;
            MinValue = 0;
        }
        field(4; "Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price (LCY)';
            MinValue = 0;
        }
        field(6; "Description 2"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

