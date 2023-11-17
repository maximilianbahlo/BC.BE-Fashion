/// <summary>
/// [feature-management]
/// </summary>
table 5079372 "BET FN Feature Key"
{
    Caption = 'BE-terna Fashion Feature Key';
    DataPerCompany = false;
    DataClassification = CustomerContent;

    fields
    {
        field(1; ID; Text[50])
        {
            Caption = 'ID';
        }
        field(2; Enabled; Enum "BET FN Feature Key Status")
        {
            Caption = 'Enabled';
        }
        field(3; Description; Text[2048])
        {
            Caption = 'Description';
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