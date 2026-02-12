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
            Visible = not UseFNIntercompany;
        }

        modify("Line Action")
        {
            Visible = not UseFNIntercompany;
        }

        addafter("Line Action")
        {
            field("BET FN Has Error"; Rec."BET FN Has Error")
            {
                ApplicationArea = All;
                Visible = UseFNIntercompany;
            }
            field("BET FN Error Date"; Rec."BET FN Error Date")
            {
                ApplicationArea = All;
                Visible = UseFNIntercompany;
            }
            field("BET FN Error Time"; Rec."BET FN Error Time")
            {
                ApplicationArea = All;
                Visible = UseFNIntercompany;
            }
            field("BET FN Park"; Rec."BET FN Park")
            {
                ApplicationArea = All;
                Visible = UseFNIntercompany;
            }
            field("BET FN ReOpen Sales Document"; Rec."BET FN ReOpen Sales Document")
            {
                ApplicationArea = All;
                Visible = UseFNIntercompany;
                Editable = false;
            }
        }
    }

    actions
    {
        modify("&Inbox Transaction")
        {
            Visible = not UseFNIntercompany;
        }

        modify(Details)
        {
            Visible = not UseFNIntercompany;
        }

        modify(Comments)
        {
            Visible = not UseFNIntercompany;
        }

        modify("No Action")
        {
            Visible = not UseFNIntercompany;
        }

        modify(Accept)
        {
            Visible = not UseFNIntercompany;
        }

        modify("Return to IC Partner")
        {
            Visible = not UseFNIntercompany;
        }

        modify(Cancel)
        {
            Visible = not UseFNIntercompany;
        }

        modify("Complete Line Actions")
        {
            Visible = not UseFNIntercompany;
        }

        modify("Import Transaction File")
        {
            Visible = not UseFNIntercompany;
        }

        addafter("Import Transaction File")
        {
            action("BET FN Process Transaction")
            {
                ApplicationArea = All;
                Caption = 'Process Transaction';
                ToolTip = 'Process Transaction';
                Image = CompleteLine;
                Visible = UseFNIntercompany;

                trigger OnAction()
                var
                    ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
                begin
                    CurrPage.SaveRecord();
                    Clear(ICPostingMgt_LC);
                    ICPostingMgt_LC.Run(Rec);
                    CurrPage.Update(false);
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

    var
        UseFNIntercompany: Boolean;

    trigger OnOpenPage()
    var
        IntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        UseFNIntercompany := false;
        UseFNIntercompany := IntercompanyPostMgt.UseFNIntercompany();
    end;
}
