//// <summary>
/// [activities]
/// Modules: 


page 5581085 "BET FN Concurrent Session List"
{
    // Copy from page 670 "Concurrent Session List"

    Caption = 'Concurrent Session List';
    Extensible = true;
    Editable = false;
    PageType = List;
    ShowFilter = false;
    SourceTable = "Active Session";
    SourceTableView = where("Client Type" = filter(<> "Web Service" & <> "Management Client" & <> NAS & <> "Client Service"));
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(CurrentSession; IsCurrentSession())
                {
                    Caption = 'Current Session';
                    ToolTip = 'Specifies if the line describes the current session.';
                    Editable = false;
                }
                field("Session ID"; Rec."Session ID")
                {
                    Caption = 'Session ID';
                    ToolTip = 'Specifies the Session ID.';
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the User ID.';
                    Editable = false;
                }
                field("Client Type"; Rec."Client Type")
                {
                    Caption = 'Client Type';
                    ToolTip = 'Specifies the Client Type.';
                    Editable = false;
                }
                field("Client Computer Name"; Rec."Client Computer Name")
                {
                    Caption = 'Client Computer Name';
                    ToolTip = 'Specifies the Client Computer Name.';
                    Editable = false;
                }
                field("BET FN Login Datetime"; Rec."Login Datetime")
                {
                    ToolTip = 'Specifies the Login Date.';
                    Caption = 'Login Date';
                    Editable = false;
                }

                field("BET FN Server Computer Name"; Rec."Server Computer Name")
                {
                    ToolTip = 'Specifies the Server Computer Name.';
                    Caption = 'Server Computer Name';
                    Editable = false;
                }

                field("BET FN Server Instance Name"; Rec."Server Instance Name")
                {
                    ToolTip = 'Specifies the Server Instance Name.';
                    Caption = 'Server Instance Name';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("BET FN Kill Session")
            {
                ApplicationArea = All;
                Caption = 'Kill Session';
                ToolTip = 'Kill Session';
                Image = Close;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    KillSessionQst: Label 'Would you like to kill the Session? (%1, %2)', Comment = '%1, %2';
                begin
                    if ConfirmManagement.GetResponse(StrSubstNo(KillSessionQst, Rec."Session ID", Rec."User ID"), true) then
                        StopSession(Rec."Session ID");
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange("Server Instance ID", ServiceInstanceId());
    end;

    local procedure IsCurrentSession(): Boolean
    begin
        exit(Rec."Session ID" = SessionId());
    end;
}

