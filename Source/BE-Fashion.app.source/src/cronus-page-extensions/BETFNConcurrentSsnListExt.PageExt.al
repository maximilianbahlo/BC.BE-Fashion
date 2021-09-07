/// <summary>
/// 
/// Modules: [cronus-page-extensions]
/// </summary>
pageextension 5079268 "BET FN Concurrent Ssn List Ext" extends "Concurrent Session List"
{
    layout
    {
        addlast(Group)
        {
#if ONPREM
            field(SessionIdText; SessionIdText_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Session ID.';
                Caption = 'Session ID';
                Editable = false;
            }
#endif
#if ONPREM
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
#endif
            field("BET FN Login Datetime"; Rec."Login Datetime")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Login Date.';
                Caption = 'Login Date';
                Editable = false;
            }
            field("BET FN Server Computer Name"; Rec."Server Computer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Server Computer Name.';
                Caption = 'Server Computer Name';
                Editable = false;
            }
            field("BET FN Server Instance Name"; Rec."Server Instance Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Server Instance Name.';
                Caption = 'Server Instance Name';
                Editable = false;
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action("BET FN Kill Session")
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

#if ONPREM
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
#endif

#if ONPREM
    trigger OnOpenPage()
    begin
        Rec.FilterGroup(2);
        //SetFilter("Server Instance ID",'=%1',SERVICEINSTANCEID);
        //SetFilter("Session ID",'<>%1',SESSIONID);
        Rec.FilterGroup(0);

        FullSQLTracingStarted_G := Debugger.EnableSqlTrace(0);
    end;
#endif

#if ONPREM
    var
        [InDataSet]
        FullSQLTracingStarted_G: Boolean;
        IsSQLTracing_G: Boolean;
        SessionIdText_G: Text;
        ClientTypeText_G: Text;
#endif
}