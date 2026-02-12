/// <summary>
/// [feature-management]
/// </summary>
table 5079372 "BET FN Feature Key"
{
    Caption = 'BE-terna Fashion Feature Key';
    DataPerCompany = false;
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Feature Management";
    DrillDownPageId = "BET FN Feature Management";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    fields
    {
        field(1; ID; Text[50])
        {
            Caption = 'ID';
        }
        field(2; Enabled; Enum "BET FN Feature Key Status")
        {
            Caption = 'Enabled';
            ToolTip = 'Specifies whether the feature is enabled or not.';
        }
        field(3; Description; Text[2048])
        {
            Caption = 'Description';
            ToolTip = 'The name of the new capability or change in design.';
        }
        field(4; "Learn More Link"; Text[2048])
        {
            Caption = 'Learn more';
        }
        field(5; "Is One Way"; Boolean)
        {
            Caption = 'Is One Way';
        }
        field(6; "Data Update Required"; Boolean)
        {
            Caption = 'Data Update Required';
        }
    }

    keys
    {
        key(Key1; ID)
        {
            Clustered = true;
        }
    }
}