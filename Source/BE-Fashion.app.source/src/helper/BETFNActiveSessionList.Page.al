/// <summary>
/// [helper]
/// Modules: 
/// </summary>
page 5407613 "BET FN Active Session List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Active Sessions';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Session,SQL Trace';
    RefreshOnActivate = true;
    SourceTable = "Active Session";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(SessionIdText; SessionIdText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Session ID.';
                    Caption = 'Session ID';
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                    Caption = 'User ID';
                    Editable = false;
                }
                field(IsSQLTracing; IsSQLTracing_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SQL Tracing.';
                    Caption = 'SQL Tracing';

                    trigger OnValidate()
                    begin
                        Debugger.EnableSqlTrace(Rec."Session ID", IsSQLTracing_G);
                    end;
                }
                field("Client Type"; ClientTypeText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Client Type.';
                    Caption = 'Client Type';
                    Editable = false;
                }
                field("Login Datetime"; Rec."Login Datetime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Login Date.';
                    Caption = 'Login Date';
                    Editable = false;
                }
                field("Server Computer Name"; Rec."Server Computer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Server Computer Name.';
                    Caption = 'Server Computer Name';
                    Editable = false;
                }
                field("Server Instance Name"; Rec."Server Instance Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Server Instance Name.';
                    Caption = 'Server Instance Name';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Kill Session")
            {
                ApplicationArea = All;
                Caption = 'Kill Session';
                Tooltip = 'Kill Session';
                Image = Close;

                trigger OnAction()
                var
                    KillSessionQst: Label 'Would you like to kill the Session? (%1, %2)', Comment = '%1, %2';
                begin
                    if Confirm(KillSessionQst, true, Rec."Session ID", Rec."User ID") then
                        StopSession(Rec."Session ID");
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IsSQLTracing_G := Debugger.EnableSqlTrace(Rec."Session ID");

        // If this is the empty row, clear the Session ID and Client Type
        if Rec."Session ID" = 0 then begin
            SessionIdText_G := '';
            ClientTypeText_G := '';
        end else begin
            SessionIdText_G := Format(Rec."Session ID");
            ClientTypeText_G := Format(Rec."Client Type");
        end;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        // If the session list is empty, insert an empty row to carry the button state to the client
        if not Rec.Find(Which) then begin
            Rec.Init();
            Rec."Session ID" := 0;
        end;

        exit(true);
    end;

    trigger OnOpenPage()
    begin
        Rec.FilterGroup(2);
        //SetFilter("Server Instance ID",'=%1',SERVICEINSTANCEID);
        //SetFilter("Session ID",'<>%1',SESSIONID);
        Rec.FilterGroup(0);

        FullSQLTracingStarted_G := Debugger.EnableSqlTrace(0);
    end;

    var
        [InDataSet]
        FullSQLTracingStarted_G: Boolean;
        IsSQLTracing_G: Boolean;
        SessionIdText_G: Text;
        ClientTypeText_G: Text;
}

