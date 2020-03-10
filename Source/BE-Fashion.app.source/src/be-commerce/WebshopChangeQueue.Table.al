table 5407556 "Webshop Change Queue"
{
    // BE.Commerce

    Caption = 'Webshop Change Queue';
    DrillDownPageID = "Webshop Change Queue";
    LookupPageID = "Webshop Change Queue";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(2; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            TableRelation = Object.ID WHERE(Type = CONST(Table));
        }
        field(3; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(4; "Code 2"; Code[20])
        {
            Caption = 'Code 2';
        }
        field(5; "Code 3"; Code[20])
        {
            Caption = 'Code 3';
        }
        field(6; Date; Date)
        {
            Caption = 'Request Date';
            Editable = false;
        }
        field(7; Time; Time)
        {
            Caption = 'Request Time';
            Editable = false;
        }
        field(8; Skip; Boolean)
        {
            Caption = 'Skip';
        }
        field(9; "Webshop Channel Code"; Code[20])
        {
            Caption = 'Webshop Channel Code';
            TableRelation = "Webshop Channel".Code;
        }
        field(10; "Webshop Channel Description"; Code[20])
        {
            CalcFormula = Lookup ("Webshop Channel".Description WHERE(Code = FIELD("Webshop Channel Code")));
            Caption = 'Webshop Channel Description';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Webshop Channel".Code;
        }
        field(1000; "Sent Count"; Integer)
        {
            BlankZero = true;
            Caption = 'Sent Count';
            Editable = false;
        }
        field(1001; "Last Date Sent"; Date)
        {
            Caption = 'Last Date Sent';
            Editable = false;
        }
        field(1002; "Last Time Sent"; Time)
        {
            Caption = 'Last Time Sent';
        }
        field(1003; Name; Text[50])
        {
            CalcFormula = Lookup (AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Table ID")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(1004; Request; Text[50])
        {
            Caption = 'Request';
            TableRelation = "HTTP Request Command".Request;
        }
        field(1005; Response; BLOB)
        {
            Caption = 'Response';
        }
        field(1006; "Date Time"; DateTime)
        {
            Caption = 'Date Time';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Table ID", "Code", "Code 2", "Code 3", Skip, "Sent Count")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Sent Count", Skip)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        WebshopChangeQueue_LT: Record "Webshop Change Queue";
        DateTime_L: DateTime;
    begin
        TestField("Entry No.", 0);

        if "Table ID" <> 0 then
            TestField(Code);

        WebshopChangeQueue_LT.Reset();
        WebshopChangeQueue_LT.LockTable();

        if WebshopChangeQueue_LT.FindLast() then
            "Entry No." := WebshopChangeQueue_LT."Entry No." + 1
        else
            "Entry No." := 1;

        WebshopChangeQueue_LT.Reset();
        WebshopChangeQueue_LT.SetCurrentKey("Table ID", Code, "Code 2", "Code 3", Skip, "Sent Count");
        WebshopChangeQueue_LT.SetRange("Table ID", "Table ID");
        WebshopChangeQueue_LT.SetRange(Code, Code);
        WebshopChangeQueue_LT.SetRange("Code 2", "Code 2");
        WebshopChangeQueue_LT.SetRange("Code 3", "Code 3");
        WebshopChangeQueue_LT.SetRange("Webshop Channel Code", "Webshop Channel Code");
        WebshopChangeQueue_LT.SetRange(Skip, false);
        WebshopChangeQueue_LT.SetRange("Sent Count", 0);
        if WebshopChangeQueue_LT.FindSet(true, false) then begin
            WebshopChangeQueue_LT.Skip := true;
            WebshopChangeQueue_LT.Modify();
        end;

        DateTime_L := CurrentDateTime();
        Date := DT2Date(DateTime_L);
        Time := DT2Time(DateTime_L);
        "Date Time" := CurrentDateTime();
        "Sent Count" := 0;
    end;
}

