/// <summary>
/// [feature-management]
/// Table stores feature data update status per company.
/// </summary>
table 5079376 "BET FN Feature Data Update Sts"
{
    DataPerCompany = false;

    fields
    {
        field(1; "Feature Key"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Feature Key';
        }
        field(2; "Company Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Company Name';
            TableRelation = Company;
        }
        field(3; "Data Update Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Data Update Required';
        }
        field(4; "Feature Status"; Enum "BET FN Feature Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Current Company Status';
        }
        field(5; "Start Date/Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date/Time';

            trigger OnLookup()
            var
                BETFNFeatureMgtImpl: Codeunit "BET FN Feature Mgt Impl.";
            begin
                Validate("Start Date/Time", BETFNFeatureMgtImpl.LookupDateTime("Start Date/Time"));
            end;

            trigger OnValidate()
            begin
                if ("Start Date/Time" <> 0DT) and ("Start Date/Time" < CurrentDateTime()) then
                    "Start Date/Time" := CurrentDateTime();
            end;
        }
        field(6; Confirmed; Boolean)
        {
            Caption = 'Confirmed';
            DataClassification = SystemMetadata;
        }
        field(7; "Task Id"; Guid)
        {
            Caption = 'Task Id';
            DataClassification = SystemMetadata;
        }
        field(8; "Session Id"; Integer)
        {
            Caption = 'Session Id';
            DataClassification = SystemMetadata;
        }
        field(9; "Server Instance Id"; Integer)
        {
            Caption = 'Server Instance Id';
            DataClassification = SystemMetadata;
        }
        field(10; "Background Task"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Background Task';

            trigger OnValidate()
            begin
                if "Background Task" then
                    Rec."Start Date/Time" := CurrentDateTime()
                else
                    Clear(Rec."Start Date/Time");
            end;
        }
    }

    keys
    {
        key(PK; "Feature Key", "Company Name")
        { }
    }
}