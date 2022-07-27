/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
table 5407669 "BET FN Sanction Task"
{
    Caption = 'Sanction Task';
    DrillDownPageID = "BET FN Sanction Task";
    LookupPageID = "BET FN Sanction Task";
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - table will be replaced by new table BET FN Deficiency Task';
    ObsoleteTag = '20.2';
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

