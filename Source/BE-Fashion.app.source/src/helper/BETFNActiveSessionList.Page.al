/// <summary>
/// [helper]
/// Modules: 
/// </summary>
page 5407613 "BET FN Active Session List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Session List';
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
                field("User ID"; "User ID")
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
                        Debugger.EnableSqlTrace("Session ID", IsSQLTracing_G);
                    end;
                }
                field("Client Type"; ClientTypeText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Client Type.';
                    Caption = 'Client Type';
                    Editable = false;
                }
                field("Login Datetime"; "Login Datetime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Login Date.';
                    Caption = 'Login Date';
                    Editable = false;
                }
                field("Server Computer Name"; "Server Computer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Server Computer Name.';
                    Caption = 'Server Computer Name';
                    Editable = false;
                }
                field("Server Instance Name"; "Server Instance Name")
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
                    if Confirm(KillSessionQst, true, "Session ID", "User ID") then
                        StopSession("Session ID");
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IsSQLTracing_G := Debugger.EnableSqlTrace("Session ID");

        // If this is the empty row, clear the Session ID and Client Type
        if "Session ID" = 0 then begin
            SessionIdText_G := '';
            ClientTypeText_G := '';
        end else begin
            SessionIdText_G := Format("Session ID");
            ClientTypeText_G := Format("Client Type");
        end;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        // If the session list is empty, insert an empty row to carry the button state to the client
        if not Find(Which) then begin
            Init();
            "Session ID" := 0;
        end;

        exit(true);
    end;

    trigger OnOpenPage()
    begin
        FilterGroup(2);
        //SETFILTER("Server Instance ID",'=%1',SERVICEINSTANCEID);
        //SETFILTER("Session ID",'<>%1',SESSIONID);
        FilterGroup(0);

        FullSQLTracingStarted_G := Debugger.EnableSqlTrace(0);
    end;

    var
        [InDataSet]
        FullSQLTracingStarted_G: Boolean;
        IsSQLTracing_G: Boolean;
        SessionIdText_G: Text;
        ClientTypeText_G: Text;
}

