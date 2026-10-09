/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
table 5407672 "BET FN Transport Medium"
{
    Caption = 'Transport Medium';
    DataClassification = CustomerContent;
    ObsoleteReason = '#35376 - Transport Medium not used anymore';
    ObsoleteTag = '25.1';
    ObsoleteState = Removed;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }
}

