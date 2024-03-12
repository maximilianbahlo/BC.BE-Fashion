/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407882 "BET FN Purchase Return Ord Ext" extends "Purchase Return Order"
{
    layout
    {
        modify("Buy-from Vendor No.")
        {
            Importance = Standard;
        }

        addafter("Foreign Trade")
        {
            group("BET FN Item")
            {
                Caption = 'Item';
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    var
                        BarcodeScanCapLbl: Label 'Scan';
                    begin
                        CurrPage.BETFNScanField.Caption(BarcodeScanCapLbl);
                        CurrPage.BETFNScanField.Focus();
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        BarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
                        Barcode: Code[20];
                    begin
                        if Value = '' then
                            exit;

                        Rec.Modify(true);
                        Barcode := CopyStr(Value, 1, 20);
                        BarcodeScanMgt.InsertPurchLineFromScanfield(Barcode, Rec, Cancel_G, ReturnReason_G);

                        Cancel_G := false;
                        CurrPage.Update(false);
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field("BET FN ScanField"; Barcode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scanfield.';
                    Caption = 'Scan';
                    Visible = false;
                    ObsoleteReason = 'Replaced by field "BET ADD ScanField"';
                    ObsoleteState = Pending;
                    ObsoleteTag = '22.4';

                    trigger OnValidate()
                    var
                        PurchLine_LT: Record "Purchase Line";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                    begin
                        Clear(PurchLine_LT);
                        Rec.Modify(true);
                        BarcodeScanMgt_LC.InsertPurchLineFromScanfield(Barcode_G, Rec, Cancel_G, ReturnReason_G);
                        Clear(Barcode_G);
                        Cancel_G := false;

                        CurrPage.Update(false);
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item will be cancelled.';
                    Caption = 'Cancel';
                }
                field("BET FN Return Reason"; ReturnReason_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Return Reason.';
                    Caption = 'Returnreason';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ReturnReason_LT: Record "Return Reason";
                        IsHandled: Boolean;
                    begin
                        BETFNOnBeforeLookUpReturnReason(ReturnReason_G, ReturnReasonText_G, IsHandled);
                        if IsHandled then
                            exit;
                        ReturnReason_G := '';
                        ReturnReasonText_G := '';
                        ReturnReason_LT.Reset();
                        if Page.RunModal(0, ReturnReason_LT) = Action::LookupOK then begin
                            ReturnReason_G := ReturnReason_LT.Code;
                            ReturnReasonText_G := ReturnReason_LT.Description;
                        end;
                    end;

                    trigger OnValidate()
                    var
                        ReturnReason_LT: Record "Return Reason";
                    begin
                        ReturnReasonText_G := '';
                        if ReturnReason_G <> '' then begin
                            ReturnReason_LT.Get(ReturnReason_G);
                            ReturnReasonText_G := ReturnReason_LT.Description;
                        end;
                    end;
                }
                field("BET FN ReturnReasonText"; ReturnReasonText_G)
                {
                    ApplicationArea = All;
                    Caption = 'Return Reason Description';
                    ToolTip = 'Specifies the Return ReasonText.';
                    Editable = false;
                }
            }
            group("BET FN Pull Back-to Vendor")
            {
                Caption = 'Pull Back-to Vendor';
                Visible = PullBackVisible_G;
                Enabled = PullBackVisible_G;
                Editable = PullBackVisible_G;
                field("BET FN Source No"; Rec."BET FN Source No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source No.';
                    Caption = 'Source No.';
                }
                field("BET FN Freight Charge Code"; Rec."BET FN Freight Charge Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Freight Charge Code.';
                    Caption = 'Freight Charge Code';
                }
                field("BET FN Freight Charge"; Rec."BET FN Freight Charge")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Freight Charge.';
                    Caption = 'Freight Charge';
                }
            }
        }
        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = field("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("No."),
                              "Colour Code" = field("BET FN Colour");
            }
        }
    }

    actions
    {
        addlast("&Return Order")
        {
            action(BETFNExtDocsNew)
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
                Image = NewSparkle;
                Visible = ExtDocsNewVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            action(BETFNExtDocs)
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
                Image = Approve;
                Visible = ExtDocsVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        addafter(Reject)
        {
            #region [scancheck]
            action("BET FN Scan Document")
            {
                ApplicationArea = All;
                Caption = 'Scan';
                ToolTip = 'Creates a new scan document.';
                Image = BarCode;

                trigger OnAction()
                var
                    BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                begin
                    BETFNScanCheckMgt.CreateScanDocument(Rec, true);
                end;
            }
            action("BET FN Delete Scan Document")
            {
                ApplicationArea = All;
                Caption = 'Delete Scan Document';
                ToolTip = 'Deletes the current scan document. This is necessary if you want to post the document without the scan document!';
                Image = Delete;

                trigger OnAction()
                var
                    BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                begin
                    BETFNScanCheckMgt.DeleteScanCheck(Database::"Purchase Header", BETFNScanCheckMgt.GetSourceSubTypeFromPurchaseHeader(Rec), Rec."No.", true);
                end;
            }
            #endregion [scancheck]
        }
        addlast(Category_Category11)
        {
            actionref(BETFNExtDocsNew_Promoted; BETFNExtDocsNew)
            {
            }
            actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
            {
            }
        }
        addlast(Promoted)
        {
            group("BET FN Scanning")
            {
                Caption = 'Scanning';
                Image = BarCode;
                ShowAs = SplitButton;

                actionref("BET FN Scan Document_Promoted"; "BET FN Scan Document")
                {
                }
                actionref("BET FN Delete Scan Document_Promoted"; "BET FN Delete Scan Document")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."No." <> xRec."No." then begin
            ReturnReason_G := '';
            ReturnReasonText_G := '';
            Cancel_G := false;
        end;

        SetActionsVisible();
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        SetPullBackVisible();

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetPullBackVisible();
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Cancel_G: Boolean;
        ExtDocsNewVisible_G: Boolean;
        ExtDocsVisible_G: Boolean;
        PullBackVisible_G: Boolean;
        UseAssignedColours: Boolean;
        ReturnReason_G: Code[10];
        [Obsolete('Pending removal - replaced by field "BET ADD ScanField"', '20.2')]
        Barcode_G: Code[20];
        ReturnReasonText_G: Text[100];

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

    local procedure SetPullBackVisible();
    begin
        PullBackVisible_G := Rec."BET FN Source Type" = Database::"BET FN Pull Back Scan Request";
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

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeLookUpReturnReason(var ReturnReasonCode: Code[10]; var ReturnReasonText: Text[100]; var IsHandled: Boolean)
    begin
    end;
}
