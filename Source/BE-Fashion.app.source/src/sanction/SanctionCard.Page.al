page 5407665 "Sanction Card"
{
    Caption = 'Sanction Card';
    PageType = Document;
    SourceTable = "Sanction Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field("Sanction Template No."; "Sanction Template No.")
                {
                    Caption = 'Vorlagennr.';
                }
                field(Comment; Comment)
                {
                }
                field("Credit Memo created"; "Credit Memo created")
                {
                }
                field("Credit Memo posted"; "Credit Memo posted")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Total Amount"; "Total Amount")
                {
                }
            }
            part(Lines; "Sanction Subform")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("Vendor No."; "Vendor No.")
                {
                    Importance = Promoted;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    Importance = Promoted;
                }
                field("Order No."; "Order No.")
                {
                    Importance = Promoted;
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    Importance = Promoted;
                }
                field("Creation Date"; "Creation Date")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(Release)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    begin
                        SanctionMgt_GC.ReleaseSanction(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Reopen';
                    Image = ChangeStatus;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        SanctionMgt_GC.ResetStatus(Rec);
                    end;
                }
                action(Close)
                {
                    Caption = 'Close';
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        SanctionMgt_GC.CloseSanction(Rec);
                    end;
                }
                action("Create Credit Memo")
                {
                    Caption = 'Create Credit Memo';
                    Image = CreateCreditMemo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SanctionMgt_GC.CreateCreditMemo(Rec);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Credit Memos")
            {
                Caption = 'Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Purchase Credit Memos";
                RunPageLink = "Document Type" = CONST("Credit Memo"),
                              "Source Type" = CONST(5407665),
                              "Source No." = FIELD("No.");
            }
            action("Posted Purch. Credit Memos")
            {
                Caption = 'Posted Purch. Credit Memos';
                Image = PostedMemo;
                RunObject = Page "Posted Purchase Credit Memos";
                RunPageLink = "Source Type" = CONST(5407665),
                              "Source No." = FIELD("No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.Editable(Status <> Status::Finished);
    end;

    var
        SanctionMgt_GC: Codeunit "Sanction Mgt.";
}

