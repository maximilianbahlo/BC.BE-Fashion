/// <summary>
/// [notification]
/// Modules: 
/// </summary>
table 5232612 "BET FN Notification Use Setup"
{
    // !!! Achtung: Für weitere Verwendungen muss das Optionsfeld "Type of Use" erweitert werden und entsprechend die Programmierung in dem Prozess integriert werden!!!
    // BEDAV SF 16.02.16 Type of Use erw. um Webshop
    // beterna FN TB 03.05.18 #1123 Feld "Code" auf 10 Zeichen verkürzt
    //                              Feld "Page Name to Show Rec in NAV" auf Text 80 geändert
    //                              TableRelation/LookUp von Feldern "Page No. to Show Rec in NAV", "Page Name to Show Rec in NAV" auf AllObjWithCaption geändert

    Caption = 'Notification Use Setup';
    DrillDownPageID = "BET FN Notif Use Setup View";
    LookupPageID = "BET FN Notif Use Setup View";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(10; "Type of Use"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Use';
            OptionCaption = ' ,Job Queue,Webshop';
            OptionMembers = " ","Job Queue",Webshop;

            trigger OnValidate()
            begin
                // if ("Type of Use" = "Type of Use"::"5") and ("Page No. to Show Rec in NAV" = 0) then
                //     "Page No. to Show Rec in NAV" := 674; // Page "Job Queue Log Entries"
            end;
        }
        field(20; "Notification Template Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Notification Template Code';
            TableRelation = "BET FN Notification Tmplt Hdr";
        }
        field(30; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
        }
        field(40; "Typ of Sending"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Typ of Sending';
            OptionCaption = 'Internal NOT,E-Mail,Internal NOT & E-Mail';
            OptionMembers = "Internal NOT","E-Mail","Internal NOT & E-Mail";
        }
        field(50; "Page No. to Show Rec in NAV"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Page No. to Show Rec in NAV';
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Page));
        }
        field(60; "Sender User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sender User ID';
            TableRelation = "User Setup"."User ID";
        }
        field(100; "No. of Receipents"; Integer)
        {

            CalcFormula = Count("BET FN Notif Temp Rcpt Assgd" WHERE("Notification Template Code" = FIELD("Notification Template Code")));
            Caption = 'No. of Receipents';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Notification Template Desc."; Text[50])
        {

            CalcFormula = Lookup("BET FN Notification Tmplt Hdr".Description WHERE(Code = FIELD("Notification Template Code")));
            Caption = 'Notification Template Desc.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(120; "Page Name to Show Rec in NAV"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Page),
                                                                           "Object ID" = FIELD("Page No. to Show Rec in NAV")));
            Caption = 'Page Name to Show Rec in NAV';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Type of Use")
        {
        }
    }

    fieldgroups
    {
    }

    procedure SEND(RecRef_P: RecordRef)
    var
        NotificationTemplateHeader_LT: Record "BET FN Notification Tmplt Hdr";
        TempCommentLine_LTT: Record "Comment Line" temporary;
    begin
        NotificationTemplateHeader_LT.SendNOT(Code, RecRef_P, TempCommentLine_LTT);
    end;
}

