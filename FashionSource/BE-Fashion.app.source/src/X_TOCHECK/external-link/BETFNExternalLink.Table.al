/// <summary>
/// [external-link]
/// Modules: 
/// </summary>
table 5407840 "BET FN External Link"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49903 Pending removal - has no references to other processes within Fashion (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'External Link';
    LookupPageId = "BET FN External Links";
    DrillDownPageId = "BET FN External Links";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Table ID"; Integer)
        {

            Caption = 'Table ID';
            TableRelation = "AllObj"."Object ID" where("Object Type" = filter(Table));
        }
        field(2; "Code"; Code[20])
        {

            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(3; Type; Option)
        {

            Caption = 'Type';
            InitValue = PATH;
            OptionCaption = 'URL,Path';
            OptionMembers = URL,PATH;
            ToolTip = 'Specifies the Type.';
        }
        field(11; Path1; Text[250])
        {

            Caption = 'Path 1';
            ToolTip = 'Specifies the Path1.';
        }
        field(12; Path2; Text[250])
        {

            Caption = 'Path 2';
            ToolTip = 'Specifies the Path2.';
        }
        field(13; Path3; Text[250])
        {

            Caption = 'Path 3';
            ToolTip = 'Specifies the Path3.';
        }
    }

    keys
    {
        key(Key1; "Table ID", "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

