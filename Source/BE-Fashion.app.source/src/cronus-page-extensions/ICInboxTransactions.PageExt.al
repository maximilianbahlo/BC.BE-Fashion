pageextension 5407705 "IC Inbox Transactions Ext" extends "IC Inbox Transactions"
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
            field("Has Error"; "Has Error")
            {
            }
            field("Error Date"; "Error Date")
            {
            }
            field("Error Time"; "Error Time")
            {
            }
            field(Park; Park)
            {
            }
        }
        addafter("Document Type")
        {
            field("Document Type FN"; "Document Type FN")
            {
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
            action("Process Transaction")
            {
                Caption = 'Process Transaction';
                Image = CompleteLine;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
                begin
                    Clear(ICPostingMgt_LC);
                    ICPostingMgt_LC.Run(Rec);
                    CurrPage.Update(true);
                end;
            }
        }
    }
}
