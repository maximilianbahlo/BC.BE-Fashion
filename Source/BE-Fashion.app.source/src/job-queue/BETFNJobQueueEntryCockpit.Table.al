/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
table 5079441 "BET FN Job Queue Entry Cockpit"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#27632 - Job Queue Entries Cockpit will be removed.';
    ObsoleteTag = '22.5';

    Caption = 'Job Queue Entry Cockpit';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ID; Guid)
        {
            Caption = 'ID';
        }
        field(2; "User ID"; Text[65])
        {
            Caption = 'User ID';
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(3; XML; Blob)
        {
            Caption = 'XML';
        }
        field(4; "Last Ready State"; DateTime)
        {
            Caption = 'Last Ready State';
            Editable = false;
            ToolTip = 'Specifies the Last Ready State.';
        }
        field(5; "Expiration Date/Time"; DateTime)
        {
            Caption = 'Expiration Date/Time';
        }
        field(6; "Earliest Start Date/Time"; DateTime)
        {
            Caption = 'Earliest Start Date/Time';
            ToolTip = 'Specifies the Earliest Start Date/Time.';
        }
        field(7; "Object Type to Run"; Option)
        {
            Caption = 'Object Type to Run';
            InitValue = "Report";
            OptionCaption = ',,,Report,,Codeunit';
            OptionMembers = ,,,"Report",,"Codeunit";
        }
        field(8; "Object ID to Run"; Integer)
        {
            Caption = 'Object ID to Run';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = field("Object Type to Run"));
        }
        field(9; "Object Caption to Run"; Text[250])
        {

            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = field("Object Type to Run"),
                                                                           "Object ID" = field("Object ID to Run")));
            Caption = 'Object Caption to Run';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Report Output Type"; Option)
        {
            Caption = 'Report Output Type';
            OptionCaption = 'PDF,Word,Excel,Print,None (Processing only)';
            OptionMembers = PDF,Word,Excel,Print,"None (Processing only)";
        }
        field(11; "Maximum No. of Attempts to Run"; Integer)
        {
            Caption = 'Maximum No. of Attempts to Run';
        }
        field(13; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Ready,In Process,Error,On Hold,Finished';
            OptionMembers = Ready,"In Process",Error,"On Hold",Finished;
            ToolTip = 'Specifies the Status.';
        }
        field(14; Priority; Integer)
        {
            Caption = 'Priority';
            InitValue = 1000;
            ToolTip = 'Specifies the Priority.';
        }
        field(15; "Record ID to Process"; RecordId)
        {
            Caption = 'Record ID to Process';
        }
        field(16; "Parameter String"; Text[250])
        {
            Caption = 'Parameter String';
            ToolTip = 'Specifies the Parameter String.';
        }
        field(17; "Recurring Job"; Boolean)
        {
            Caption = 'Recurring Job';
            ToolTip = 'Specifies the job queue is an recurring job.';
        }
        field(18; "No. of Minutes between Runs"; Integer)
        {
            Caption = 'No. of Minutes between Runs';
            ToolTip = 'Specifies the number of Minutes between Runs.';
        }
        field(19; "Run on Mondays"; Boolean)
        {
            Caption = 'Run on Mondays';
            ToolTip = 'Specifies if the job queue will run on Mondays.';
        }
        field(20; "Run on Tuesdays"; Boolean)
        {
            Caption = 'Run on Tuesdays';
            ToolTip = 'Specifies if the job queue will run on Tuesdays.';
        }
        field(21; "Run on Wednesdays"; Boolean)
        {
            Caption = 'Run on Wednesdays';
            ToolTip = 'Specifies if the job queue will run on Wednesdays.';
        }
        field(22; "Run on Thursdays"; Boolean)
        {
            Caption = 'Run on Thursdays';
            ToolTip = 'Specifies if the job queue will run on Thursdays.';
        }
        field(23; "Run on Fridays"; Boolean)
        {
            Caption = 'Run on Fridays';
            ToolTip = 'Specifies if the job queue will run on Fridays.';
        }
        field(24; "Run on Saturdays"; Boolean)
        {
            Caption = 'Run on Saturdays';
            ToolTip = 'Specifies if the job queue will run on Saturdays.';
        }
        field(25; "Run on Sundays"; Boolean)
        {
            Caption = 'Run on Sundays';
            ToolTip = 'Specifies if the job queue will run on Sundays.';
        }
        field(26; "Starting Time"; Time)
        {
            Caption = 'Starting Time';
            ToolTip = 'Specifies the Starting Time.';
        }
        field(27; "Ending Time"; Time)
        {
            Caption = 'Ending Time';
            ToolTip = 'Specifies the Ending Time.';
        }
        field(28; "Reference Starting Time"; DateTime)
        {
            Caption = 'Reference Starting Time';
            Editable = false;
        }
        field(30; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(31; "Run in User Session"; Boolean)
        {
            Caption = 'Run in User Session';
            Editable = false;
        }
        field(32; "User Session ID"; Integer)
        {
            Caption = 'User Session ID';
        }
        field(33; "Job Queue Category Code"; Code[10])
        {
            Caption = 'Job Queue Category Code';
            TableRelation = "Job Queue Category";
            ToolTip = 'Specifies the Job Queue Category Code.';
        }
        field(34; "Error Message"; Text[250])
        {
            Caption = 'Error Message';
        }
        field(35; "Error Message 2"; Text[250])
        {
            Caption = 'Error Message 2';
        }
        field(36; "Error Message 3"; Text[250])
        {
            Caption = 'Error Message 3';
        }
        field(37; "Error Message 4"; Text[250])
        {
            Caption = 'Error Message 4';
        }
        field(40; "User Service Instance ID"; Integer)
        {
            Caption = 'User Service Instance ID';
        }
        field(41; "User Session Started"; DateTime)
        {
            Caption = 'User Session Started';
            Editable = false;
            ToolTip = 'Specifies when the user session was started.';
        }
        field(42; "Timeout (sec.)"; Integer)
        {
            Caption = 'Timeout (sec.)';
            MinValue = 0;
        }
        field(43; "Notify On Success"; Boolean)
        {
            Caption = 'Notify On Success';
            ToolTip = 'Specifies if a notification will be created after a sucessfully run.';
        }
        field(44; "User Language ID"; Integer)
        {
            Caption = 'User Language ID';
        }
        field(45; "Printer Name"; Text[250])
        {
            Caption = 'Printer Name';
        }
        field(46; "Report Request Page Options"; Boolean)
        {
            Caption = 'Report Request Page Options';
        }
        field(50; Company; Text[30])
        {
            Description = 'FN YB 21.02.2017';
            ToolTip = 'Specifies the Company.';
        }
        field(51; Indentation; Integer)
        {
            Description = 'FN YB 21.02.2017';
        }
        field(52; "Delete Date Formular Job Q. L."; DateFormula)
        {
            Caption = 'Delete Date Formular Job Queue Log Entry';
            Description = 'FN YB 21.02.2017';
            InitValue = '-1M';
            ToolTip = 'Specifies the date formula that defines the log entries that will be deleted.';
        }
        field(60; "Error Notification"; Code[10])
        {
            Caption = 'Error Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code where("Type of Use" = const("Job Queue"));
            ToolTip = 'Specifies the Error Notification Code.';
        }
        field(61; "Success Notification"; Code[10])
        {
            Caption = 'Success Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code where("Type of Use" = const("Job Queue"));
            ToolTip = 'Specifies the Success Notification Code.';
        }
        field(62; "Next Start Calculation"; DateFormula)
        {
            Caption = 'Next Start Calculation';
        }
        field(63; "No. of Seconds between Runs"; Integer)
        {
            Caption = 'No. of Seconds between Runs';
            ToolTip = 'Specifies the number of Seconds between Runs.';
        }
        field(553; "Start Job after Error"; Boolean)
        {
            Caption = 'Start Job after Error';
            Description = 'FN YB 21.02.2017';
            InitValue = true;
            ToolTip = 'Specifies if the job queue will perform a restart after an error.';
        }
    }

    keys
    {
        key(Key1; ID, Company)
        {
            Clustered = true;
        }
        key(Key2; "Job Queue Category Code")
        {
        }
    }

    fieldgroups
    {
    }
}

