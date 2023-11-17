/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594090 "BET FN Deficiency Card"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Deficiency Card';
    PageType = Document;
    SourceTable = "BET FN Deficiency Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Deficiency Template No."; Rec."Deficiency Template No.")
                {
                    ToolTip = 'Specifies the Deficiency Template No.';
                    Caption = 'Deficiency Template No.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
                field("Credit Memo created"; Rec."Credit Memo created")
                {
                    ToolTip = 'Specifies if a Purchase Credit Memo was created.';
                }
                field("Credit Memo posted"; Rec."Credit Memo posted")
                {
                    ToolTip = 'Specifies if a Purchase Credit Memo was posted.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ToolTip = 'Specifies the Total Amount.';
                }
            }
            part(Lines; "BET FN Deficiency Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    Importance = Promoted;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    Importance = Promoted;
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Purchase Order No.';
                    Importance = Promoted;
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                    Importance = Promoted;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(Release)
                {
                    Caption = 'Release';
                    ToolTip = 'Release';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F9';

                    trigger OnAction()
                    begin
                        BETFNDeficiencyMgt.ReleaseDeficiency(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Reopen';
                    ToolTip = 'Reopen';
                    Image = ChangeStatus;

                    trigger OnAction()
                    begin
                        BETFNDeficiencyMgt.ResetStatus(Rec);
                    end;
                }
                action(Close)
                {
                    Caption = 'Close';
                    ToolTip = 'Close';
                    Image = Close;

                    trigger OnAction()
                    begin
                        BETFNDeficiencyMgt.CloseDeficiency(Rec);
                    end;
                }
                action("Create Credit Memo")
                {
                    Caption = 'Create Credit Memo';
                    ToolTip = 'Create Credit Memo';
                    Image = CreateCreditMemo;

                    trigger OnAction()
                    begin
                        BETFNDeficiencyMgt.CreateCreditMemo(Rec);
                    end;
                }
            }
        }
        area(Navigation)
        {
            action("Credit Memos")
            {
                Caption = 'Credit Memos';
                ToolTip = 'Credit Memos';
                Image = CreditMemo;
                RunObject = page "Purchase Credit Memos";
                RunPageLink = "Document Type" = const("Credit Memo"),
                              "BET FN Source Type" = const(5594090),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Purch. Credit Memos")
            {
                Caption = 'Posted Purch. Credit Memos';
                ToolTip = 'Posted Purch. Credit Memos';
                Image = PostedMemo;
                RunObject = page "Posted Purchase Credit Memos";
                RunPageLink = "BET FN Source Type" = const(5594090),
                              "BET FN Source No" = field("No.");
            }
            action(BETFNExtDocsNew)
            {
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
                Image = NewSparkle;
                Visible = ExtDocsNewVisible;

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
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
                Image = Approve;
                Visible = ExtDocsVisible;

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
        BETFNDeficiencyMgt: Codeunit "BET FN Deficiency Mgt";
        ExtDocsNewVisible: Boolean;
        ExtDocsVisible: Boolean;

    local procedure SetActionsVisible()
    var
        FashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Rec);
        if FashionDocumentMgt.HasDocument(RecRef) then begin
            ExtDocsNewVisible := false;
            ExtDocsVisible := true;
        end else begin
            ExtDocsNewVisible := true;
            ExtDocsVisible := false;
        end;
    end;
}

