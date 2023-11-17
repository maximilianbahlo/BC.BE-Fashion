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
            field("BET FN Login Datetime"; Rec."Login Datetime")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Login Date.';
                Caption = 'Login Date';
                Editable = false;
            }
            field("BET FN Server Computer Name"; Rec."Server Computer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Server Computer Name.';
                Caption = 'Server Computer Name';
                Editable = false;
            }
            field("BET FN Server Instance Name"; Rec."Server Instance Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Server Instance Name.';
                Caption = 'Server Instance Name';
                Editable = false;
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action("BET FN Kill Session")
            {
                ApplicationArea = All;
                Caption = 'Kill Session';
                ToolTip = 'Kill Session';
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
}