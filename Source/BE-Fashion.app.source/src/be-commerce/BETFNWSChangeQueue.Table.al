/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407556 "BET FN WS Change Queue"
{

    Caption = 'Webshop Change Queue';
    DrillDownPageID = "BET FN WS Change Queue";
    LookupPageID = "BET FN WS Change Queue";
    DataPerCompany = true;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Editable = false;
            AutoIncrement = true;
        }
        field(2; "Table ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Table ID';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(3; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(4; "Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code 2';
        }
        field(5; "Code 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code 3';
        }
        field(7; Processed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Processed';
        }
        field(8; Skip; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Skip';
        }
        field(9; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(10; "Webshop Channel Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN WS Channel".Description WHERE(Code = FIELD("Webshop Channel Code")));
            Caption = 'Webshop Channel Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1000; "No. of HTTP Requests"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'No. of HTTP Requests';
            Editable = false;
            InitValue = 0;
        }
        field(1001; "Last Send Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Send Date';
            Editable = false;
        }
        field(1002; "Last Send Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Send Time';
        }
        field(1003; Name; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Table ID")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(1004; Request; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Request';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(1005; "Latest Endpoint Response"; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Response';
        }
        field(1007; "Latest Request Successful"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Request Successful';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Table ID", "Code", "Code 2", "Code 3", Skip, "No. of HTTP Requests")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "No. of HTTP Requests", Skip)
        {
        }
    }

    fieldgroups
    {
    }
}

