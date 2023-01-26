/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407665 "BET FN Sanction Card"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sanction Card';
    PageType = Document;
    SourceTable = "BET FN Sanction Header";
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - page will be replaced by new page BET FN Deficiency Card';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Sanction Template No."; Rec."Sanction Template No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sanction Template No.';
                    Caption = 'Vorlagennr.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Credit Memo created"; Rec."Credit Memo created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Purchase Credit Memo was created.';
                }
                field("Credit Memo posted"; Rec."Credit Memo posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Purchase Credit Memo was posted.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Total Amount"; Rec."Total Amount")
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
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Importance = Promoted;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Importance = Promoted;
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order No.';
                    Importance = Promoted;
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                    Importance = Promoted;
                }
                field("Creation Date"; Rec."Creation Date")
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
            action(BETFNExtDocsNew)
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = NewSparkle;
                Visible = ExtDocsNewVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            action(BETFNExtDocs)
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = Approve;
                Visible = ExtDocsVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create Credit Memo_Promoted"; "Create Credit Memo")
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref(Reopen_Promoted; Reopen)
                {
                }
                actionref(Close_Promoted; Close)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.Editable(Rec.Status <> Rec.Status::Finished);
        SetActionsVisible();
    end;

    var
        SanctionMgt_GC: Codeunit "BET FN Sanction Mgt";
        ExtDocsVisible_G: Boolean;
        ExtDocsNewVisible_G: Boolean;

    local procedure SetActionsVisible()
    var
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(Rec);
        if FashionDocumentMgt_LC.HasDocument(RecRef_LRR) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
    end;
}

