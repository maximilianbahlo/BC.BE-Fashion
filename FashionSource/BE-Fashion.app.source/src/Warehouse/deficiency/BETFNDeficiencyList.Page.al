/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594092 "BET FN Deficiency List"
{
    AccessByPermission = tabledata "BET FN Deficiency Header" = R;
    ApplicationArea = All;
    Caption = 'Deficiencies';
    CardPageId = "BET FN Deficiency Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Deficiency Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079209)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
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
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecRef: RecordRef;
                begin
                    RecRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecRef);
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
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecRef: RecordRef;
                begin
                    RecRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecRef);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        SetActionsVisible();
    end;

    var
        ExtDocsNewVisible: Boolean;
        ExtDocsVisible: Boolean;

    local procedure SetActionsVisible()
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Rec);
        if BETFNFashionDocumentMgt.HasDocument(RecRef) then begin
            ExtDocsNewVisible := false;
            ExtDocsVisible := true;
        end else begin
            ExtDocsNewVisible := true;
            ExtDocsVisible := false;
        end;
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

