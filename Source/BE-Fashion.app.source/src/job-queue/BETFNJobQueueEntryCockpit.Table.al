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
            DataClassification = CustomerContent;
            Caption = 'ID';
        }
        field(2; "User ID"; Text[65])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(3; XML; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'XML';
        }
        field(4; "Last Ready State"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Ready State';
            Editable = false;
        }
        field(5; "Expiration Date/Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Expiration Date/Time';
        }
        field(6; "Earliest Start Date/Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Earliest Start Date/Time';
        }
        field(7; "Object Type to Run"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Object Type to Run';
            InitValue = "Report";
            OptionCaption = ',,,Report,,Codeunit';
            OptionMembers = ,,,"Report",,"Codeunit";
        }
        field(8; "Object ID to Run"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Object ID to Run';
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = FIELD("Object Type to Run"));
        }
        field(9; "Object Caption to Run"; Text[250])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = FIELD("Object Type to Run"),
                                                                           "Object ID" = FIELD("Object ID to Run")));
            Caption = 'Object Caption to Run';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Report Output Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Report Output Type';
            OptionCaption = 'PDF,Word,Excel,Print,None (Processing only)';
            OptionMembers = PDF,Word,Excel,Print,"None (Processing only)";
        }
        field(11; "Maximum No. of Attempts to Run"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Maximum No. of Attempts to Run';
        }
        field(13; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Ready,In Process,Error,On Hold,Finished';
            OptionMembers = Ready,"In Process",Error,"On Hold",Finished;
        }
        field(14; Priority; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            InitValue = 1000;
        }
        field(15; "Record ID to Process"; RecordID)
        {
            DataClassification = CustomerContent;
            Caption = 'Record ID to Process';
        }
        field(16; "Parameter String"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Parameter String';
        }
        field(17; "Recurring Job"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Recurring Job';
        }
        field(18; "No. of Minutes between Runs"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Minutes between Runs';
        }
        field(19; "Run on Mondays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run on Mondays';
        }
        field(20; "Run on Tuesdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run on Tuesdays';
        }
        field(21; "Run on Wednesdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run on Wednesdays';
        }
        field(22; "Run on Thursdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run on Thursdays';
        }
        field(23; "Run on Fridays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run on Fridays';
        }
        field(24; "Run on Saturdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run on Saturdays';
        }
        field(25; "Run on Sundays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run on Sundays';
        }
        field(26; "Starting Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Time';
        }
        field(27; "Ending Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Time';
        }
        field(28; "Reference Starting Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Reference Starting Time';
            Editable = false;
        }
        field(30; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(31; "Run in User Session"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Run in User Session';
            Editable = false;
        }
        field(32; "User Session ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'User Session ID';
        }
        field(33; "Job Queue Category Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Job Queue Category Code';
            TableRelation = "Job Queue Category";
        }
        field(34; "Error Message"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Message';
        }
        field(35; "Error Message 2"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Message 2';
        }
        field(36; "Error Message 3"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Message 3';
        }
        field(37; "Error Message 4"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Message 4';
        }
        field(40; "User Service Instance ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'User Service Instance ID';
        }
        field(41; "User Session Started"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'User Session Started';
            Editable = false;
        }
        field(42; "Timeout (sec.)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Timeout (sec.)';
            MinValue = 0;
        }
        field(43; "Notify On Success"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Notify On Success';
        }
        field(44; "User Language ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'User Language ID';
        }
        field(45; "Printer Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Printer Name';
        }
        field(46; "Report Request Page Options"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Report Request Page Options';
        }
        field(50; Company; Text[30])
        {
            DataClassification = CustomerContent;
            Description = 'FN YB 21.02.2017';
        }
        field(51; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Description = 'FN YB 21.02.2017';
        }
        field(52; "Delete Date Formular Job Q. L."; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Date Formular Job Queue Log Entry';
            Description = 'FN YB 21.02.2017';
            InitValue = '-1M';
        }
        field(60; "Error Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code WHERE("Type of Use" = CONST("Job Queue"));
        }
        field(61; "Success Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Success Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code WHERE("Type of Use" = CONST("Job Queue"));
        }
        field(62; "Next Start Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Start Calculation';
        }
        field(63; "No. of Seconds between Runs"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Seconds between Runs';
        }
        field(553; "Start Job after Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Job after Error';
            Description = 'FN YB 21.02.2017';
            InitValue = true;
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

