/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407665 "BET FN Sanction Card"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Sanction Card';
    PageType = Document;
    SourceTable = "BET FN Sanction Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Sanction Template No."; "Sanction Template No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sanction Template No.';
                    Caption = 'Vorlagennr.';
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Credit Memo created"; "Credit Memo created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Purchase Credit Memo was created.';
                }
                field("Credit Memo posted"; "Credit Memo posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Purchase Credit Memo was posted.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Total Amount"; "Total Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Amount.';
                }
            }
            part(Lines; "BET FN Sanction Subpage")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Importance = Promoted;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Importance = Promoted;
                }
                field("Order No."; "Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order No.';
                    Importance = Promoted;
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                    Importance = Promoted;
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Release';
                    Tooltip = 'Release';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    begin
                        SanctionMgt_GC.ReleaseSanction(Rec);
                    end;
                }
                action(Reopen)
                {
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    Tooltip = 'Reopen';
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
                    ApplicationArea = All;
                    Caption = 'Close';
                    Tooltip = 'Close';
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
                    ApplicationArea = All;
                    Caption = 'Create Credit Memo';
                    Tooltip = 'Create Credit Memo';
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
                ApplicationArea = All;
                Caption = 'Credit Memos';
                Tooltip = 'Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Purchase Credit Memos";
                RunPageLink = "Document Type" = CONST("Credit Memo"),
                              "BET FN Source Type" = CONST(5407665),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Purch. Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Posted Purch. Credit Memos';
                Tooltip = 'Posted Purch. Credit Memos';
                Image = PostedMemo;
                RunObject = Page "Posted Purchase Credit Memos";
                RunPageLink = "BET FN Source Type" = CONST(5407665),
                              "BET FN Source No" = FIELD("No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.Editable(Status <> Status::Finished);
    end;

    var
        SanctionMgt_GC: Codeunit "BET FN Sanction Mgt";
}

