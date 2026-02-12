/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
table 5594070 "BET FN Value Added Service"
{
    // version FN,VAS

    Caption = 'Value Added Service';
    DrillDownPageId = "BET FN Value Added Services";
    LookupPageId = "BET FN Value Added Services";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Applies-To"; Option)
        {
            Caption = 'Applies-To';
            OptionCaption = 'Document,Position';
            OptionMembers = Document,Position;
            ToolTip = 'Specifies the Applies-To.';
        }
        field(4; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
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

