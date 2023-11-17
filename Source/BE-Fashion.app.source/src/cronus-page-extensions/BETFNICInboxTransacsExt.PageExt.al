/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407705 "BET FN IC Inbox Transacs Ext" extends "IC Inbox Transactions"
{
    layout
    {
        modify(Control25)
        {
            Visible = false;
        }

        modify("Line Action")
        {
            Visible = false;
        }

        addafter("Line Action")
        {
            field("BET FN Has Error"; Rec."BET FN Has Error")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the IC Inbox Transaction has an Error.';
            }
            field("BET FN Error Date"; Rec."BET FN Error Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Error Date.';
            }
            field("BET FN Error Time"; Rec."BET FN Error Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Error Time.';
            }
            field("BET FN Park"; Rec."BET FN Park")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the IC Inbox Transaction is suspended.';
            }
            field("BET FN ReOpen Sales Document"; Rec."BET FN ReOpen Sales Document")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies that the transaction should only reopen the sales document.';
                Editable = false;
            }
        }
    }

    actions
    {
        modify("&Inbox Transaction")
        {
            Visible = false;
        }

        modify(Details)
        {
            Visible = false;
        }

        modify(Comments)
        {
            Visible = false;
        }

        modify("Set Line Action")
        {
            Visible = false;
        }

        modify("No Action")
        {
            Visible = false;
        }

        modify(Accept)
        {
            Visible = false;
        }

        modify("Return to IC Partner")
        {
            Visible = false;
        }

        modify(Cancel)
        {
            Visible = false;
        }

        modify("Complete Line Actions")
        {
            Visible = false;
        }

        modify("Import Transaction File")
        {
            Visible = false;
        }

        addafter("Import Transaction File")
        {
            action("BET FN Process Transaction")
            {
                ApplicationArea = All;
                Caption = 'Process Transaction';
                ToolTip = 'Process Transaction';
                Image = CompleteLine;

                trigger OnAction()
                var
                    ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
                begin
                    Clear(ICPostingMgt_LC);
                    ICPostingMgt_LC.Run(Rec);
                    CurrPage.Update(true);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Process Transaction_Promoted"; "BET FN Process Transaction")
            {
            }
        }
    }
}
