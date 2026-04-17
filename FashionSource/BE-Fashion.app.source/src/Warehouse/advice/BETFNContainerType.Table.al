table 5232583 "BET FN Container Type"
{
    Caption = 'Container Type';
    DataClassification = CustomerContent;
    Extensible = true;
    LookupPageId = "BET FN Container Types";
    DrillDownPageId = "BET FN Container Types";
    Access = Public;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
