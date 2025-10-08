/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594094 "BET FN Deficiency Task"
{
    Caption = 'Deficiency Task';
    DrillDownPageId = "BET FN Deficiency Task";
    LookupPageId = "BET FN Deficiency Task";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Base Quantity"; Decimal)
        {
            Caption = 'Base Quantity';
            DecimalPlaces = 0 : 5;
            MaxValue = 1;
            MinValue = 0;
            ToolTip = 'Specifies the Base Quantity.';
        }
        field(4; "Price (LCY)"; Decimal)
        {
            Caption = 'Price (LCY)';
            MinValue = 0;
            ToolTip = 'Specifies the Price (LCY).';
        }
        field(6; "Description 2"; Text[80])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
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

