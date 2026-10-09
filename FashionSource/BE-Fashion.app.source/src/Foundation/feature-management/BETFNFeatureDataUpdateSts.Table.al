/// <summary>
/// [feature-management]
/// Table stores feature data update status per company.
/// </summary>
table 5079376 "BET FN Feature Data Update Sts"
{
    DataPerCompany = false;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';
    Permissions =
        tabledata "BET FN Feature Data Update Sts" = R;

    fields
    {
        field(1; "Feature Key"; Text[50])
        {
            Caption = 'Feature Key';
        }
        field(2; "Company Name"; Text[30])
        {
            Caption = 'Company Name';
            TableRelation = Company;
        }
        field(3; "Data Update Required"; Boolean)
        {
            Caption = 'Data Update Required';
        }
        field(4; "Feature Status"; Enum "BET FN Feature Status")
        {
            Caption = 'Current Company Status';
            ToolTip = 'Specifies the status of data update in the current company. Until it is complete the feature is not fully enabled in the current company.';
        }
        field(5; "Start Date/Time"; DateTime)
        {
            Caption = 'Start Date/Time';
            ToolTip = 'Specifies the earliest date and time when the data update task should be run.';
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
            ToolTip = 'Specifies the id of the scheduled task.';
        }
        field(8; "Session Id"; Integer)
        {
            Caption = 'Session Id';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies the session id where the task is being ran.';
        }
        field(9; "Server Instance Id"; Integer)
        {
            Caption = 'Server Instance Id';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies the service instance id where the task is being ran.';
        }
        field(10; "Background Task"; Boolean)
        {
            Caption = 'Background Task';
            ToolTip = 'Specifies whether the task should be run in the current or in the background session.';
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