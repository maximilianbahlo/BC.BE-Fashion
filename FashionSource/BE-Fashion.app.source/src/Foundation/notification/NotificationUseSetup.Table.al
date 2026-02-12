/// <summary>
/// [notification]
/// Modules: 
/// </summary>
table 5232612 "BET FN Notification Use Setup"
{
    // !!! Achtung: Für weitere Verwendungen muss das Optionsfeld "Type of Use" erweitert werden und entsprechend die Programmierung in dem Prozess integriert werden!!!
    //                              Feld "Page Name to Show Rec in NAV" auf Text 80 geändert
    //                              TableRelation/LookUp von Feldern "Page No. to Show Rec in NAV", "Page Name to Show Rec in NAV" auf AllObjWithCaption geändert

    Caption = 'Notification Use Setup';
    DrillDownPageId = "BET FN Notif Use Setup View";
    LookupPageId = "BET FN Notif Use Setup View";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Notification Tmplt Hdr" = r,
                      tabledata "Comment Line" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(10; "Type of Use"; Option)
        {
            Caption = 'Type of Use';
            OptionCaption = ' ,Job Queue,Webshop';
            OptionMembers = " ","Job Queue",Webshop;
            ToolTip = 'Specifies the Type of Use.';
            trigger OnValidate()
            begin
                // if ("Type of Use" = "Type of Use"::"5") and ("Page No. to Show Rec in NAV" = 0) then
                //     "Page No. to Show Rec in NAV" := 674; // Page "Job Queue Log Entries"
            end;
        }
        field(20; "Notification Template Code"; Code[10])
        {
            Caption = 'Notification Template Code';
            TableRelation = "BET FN Notification Tmplt Hdr";
            ToolTip = 'Specifies the Notification Template Code.';
        }
        field(30; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies if the notification is active.';
        }
        field(40; "Typ of Sending"; Option)
        {
            Caption = 'Typ of Sending';
            OptionCaption = 'Internal NOT,E-Mail,Internal not  E-Mail';
            OptionMembers = "Internal NOT","E-Mail","Internal not & E-Mail";
            ToolTip = 'Specifies the Typ of Sending.';
        }
        field(50; "Page No. to Show Rec in NAV"; Integer)
        {
            Caption = 'Page No. to Show Rec in NAV';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Page));
            ToolTip = 'Specifies the Page No. to Show Rec in NAV.';
        }
        field(60; "Sender User ID"; Code[50])
        {
            Caption = 'Sender User ID';
            TableRelation = "User Setup"."User ID";
            ToolTip = 'Specifies the Sender User ID.';
        }
        field(100; "No. of Receipents"; Integer)
        {

            CalcFormula = count("BET FN Notif Temp Rcpt Assgd" where("Notification Template Code" = field("Notification Template Code")));
            Caption = 'No. of Receipents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Receipents.';
        }
        field(110; "Notification Template Desc."; Text[50])
        {

            CalcFormula = lookup("BET FN Notification Tmplt Hdr".Description where(Code = field("Notification Template Code")));
            Caption = 'Notification Template Desc.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Notification Template Description.';
        }
        field(120; "Page Name to Show Rec in NAV"; Text[249])
        {

            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Page),
                                                                           "Object ID" = field("Page No. to Show Rec in NAV")));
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

