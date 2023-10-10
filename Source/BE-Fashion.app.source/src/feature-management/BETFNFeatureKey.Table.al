/// <summary>
/// [feature-management]
/// </summary>
table 5079372 "BET FN Feature Key"
{
    Caption = 'BE-terna Fashion Feature Key';
    DataPerCompany = false;

    fields
    {
        field(1; ID; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'ID';
        }
        field(2; Enabled; Enum "BET FN Feature Key Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Enabled';
        }
        field(3; Description; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Learn More Link"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'Learn more';
        }
        field(5; "Is One Way"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is One Way';
        }
        field(6; "Data Update Required"; Boolean)
        {
            DataClassification = CustomerContent;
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