/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407667 "BET FN Sanction List"
{
    ApplicationArea = All;
    Caption = 'Sanctions';
    CardPageID = "BET FN Sanction Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Sanction Header";
    UsageCategory = Lists;
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - page will be replaced by new table BET FN Deficiency List';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Control5079209)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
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
                Caption = 'External Documents';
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
                Caption = 'External Documents';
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
    }

    trigger OnAfterGetRecord()
    begin
        // [licensing]
        CheckLicence();

        SetActionsVisible();
    end;

    var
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

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

