using BeTerna.Fashion.Warehouse;

/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079233 "BET FN Warehouse Receipt Ext" extends "Warehouse Receipt"
{
    layout
    {
        modify("Bin Code")
        {
            Editable = IsBinMandantory_G;
            Importance = Additional;
        }
        modify("Zone Code")
        {
            Editable = IsBinMandantory_G;
            Importance = Additional;
        }
        modify("Location Code")
        {
            trigger OnAfterValidate()
            begin
                CurrPage.SaveRecord();
                BETFNWarehouseReceiptFuncs.IsBinMandatory(Rec."Location Code", IsBinMandantory_G);
                BETFNWarehouseReceiptFuncs.SetCreateAdviceAllowed(Rec."Location Code", IsSourceAdvice_G, CreateAdviceAllowed_G);
                CurrPage.Update(false);
            end;
        }


        addafter("Document Status")
        {
            field("BET FN Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                ShowMandatory = true;
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("BET FN Purch Order"; PurchOrder_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Purchase Order No. or the Advice No.';
                Caption = 'Purch. Order No./Advice No.';
                Importance = Additional;
                trigger OnLookup(var Text: Text): Boolean
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    WarehouseReceiptFunctions_LC.LookUpPurchOrder_FN(Rec, PurchOrder_G);
                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                    CurrPage.Update();
                end;

                trigger OnValidate()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    CurrPage.SaveRecord();
                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                    CurrPage.Update(false);
                end;
            }
        }

        modify("Vendor Shipment No.")
        {
            ShowMandatory = true;
            Importance = Additional;
        }

        addafter("Vendor Shipment No.")
        {
            field("BET FN Vendor Invoice No"; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                ShowMandatory = true;
                Importance = Additional;
            }
            group("BET FN Advice")
            {
                Caption = 'Advice';
                ObsoleteState = Pending;
                ObsoleteReason = '#37888: No longer needed. Fields are moved to "BET FN Advice Information" group';
                ObsoleteTag = '28.0';
                Visible = false;
            }

        }

        addafter(General)
        {
            group("BET FN Advice Information")
            {
                Caption = 'Advice Information';
                field("BET FN Create Advice"; Rec."BET FN Create Advice")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN Expected Receipt Date"; Rec."BET FN Expected Receipt Date")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("BET FN Finish Advice"; Rec."BET FN Finish Advice")
                {
                    ApplicationArea = All;
                    Editable = IsSourceAdvice_G;
                }
                field("BET FN Transport Method"; Rec."BET FN Transport Method")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Transport Method Desc"; Rec."BET FN Transport Method Desc")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Bill Of Freight No"; Rec."BET FN Bill Of Freight No")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Container Type"; Rec."BET FN Container Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
                    ObsoleteTag = '27.4';
                    ApplicationArea = All;
                    Visible = false;
                    Enabled = false;
                    Editable = false;
                }
                field("BET FN Container Type 2"; Rec."BET FN Container Type 2")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Container No"; Rec."BET FN Container No")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Weight"; Rec."BET FN Weight")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
            }
            group("BET FN Information")
            {
                Caption = 'Information';
            }
        }

        movefirst("BET FN Information"; "Assigned User ID", "Assignment Date", "Assignment Time", "Sorting Method")

        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseReceiptLines;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Attached Documents List"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Documents';
                UpdatePropagation = Both;
                SubPageLink = "Table ID" = const(7316),
                              "No." = field("No.");
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseReceiptLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("BET FN Colour");
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = WhseReceiptLines;
                SubPageLink = "No." = field("Item No.");
            }
        }
    }

    actions
    {
        addfirst("&Receipt")
        {
            action("BET FN Statistics")
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                ToolTip = 'Statistics';
                Image = Statistics;
                ShortcutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatistics_LP: Page "BET FN Warehouse Doc Stats";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    WhseDocStatistics_LP.CallCalculateValues(Rec."No.", Database::"Warehouse Receipt Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }

            action("BET FN Visual Overview")
            {
                Caption = 'Visual Overview';
                Image = View;
                ApplicationArea = All;
                ToolTip = 'Opens a visual overview of the items to be shipped with the document.';

                trigger OnAction()
                var
                    VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    VisualDocSortingBy: Enum "Visual Doc. Sorting By";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    VisualDocMgt.ShowVisualDocOverview(Database::"Warehouse Receipt Line", 0, Rec."No.", VisualDocSortingBy::" ");
                end;
            }
            action("BET FN Send To OCR")
            {
                ApplicationArea = All;
                Caption = 'Send To OCR';
                ToolTip = 'Sends the warehouse receipt to OCR for processing.';
                Image = SendTo;

                trigger OnAction()
                var
                    OCRMgt: Codeunit "BET FN Warehouse Receipt OCR";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    CurrPage.SaveRecord();
                    OCRMgt.SendToOCR(Rec."No.");
                    Rec.Get(Rec."No.");
                    CurrPage.Update(false);
                end;
            }
            action("BET FN Reset OCR Test Data")
            {
                ApplicationArea = All;
                Caption = 'Reset OCR Test Data';
                ToolTip = 'Deletes all lines and clears Expected Receipt Date, Vendor Shipment No. and Vendor Invoice No. to repeat an OCR test. Only available in sandbox environments.';
                Image = Undo;
                Visible = ResetOCRTestDataVisible_G;

                trigger OnAction()
                var
                    OCRMgt: Codeunit "BET FN Warehouse Receipt OCR";
                begin
                    CurrPage.SaveRecord();
                    OCRMgt.ResetTestData(Rec."No.");
                    Rec.Get(Rec."No.");
                    CurrPage.Update(false);
                end;
            }
        }

        addafter("Posted &Whse. Receipts")
        {
            action("BET FN Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Image = PrintChecklistReport;
                RunObject = page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = const(7316),
                                  "Source No." = field("No.");
                ToolTip = 'Shows all label print jobs that were created from this warehouse receipt.';
            }
        }

        addafter("Get Source Documents")
        {
            action("BET FN Purchase Order Advice")
            {
                ApplicationArea = All;
                Caption = 'Receive Purch. Order/Advice';
                ToolTip = 'Specifies the Receive Purch. Order/Advice.';
                Image = Import;

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                end;
            }
            action("BET FN Get Items From Order")
            {
                ApplicationArea = All;
                Caption = 'Get items from order';
                ToolTip = 'Get items from order';
                Image = GetLines;
                ShortcutKey = 'Shift+F11';

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    WarehouseReceiptFunctions_LC.GetOrderLines_FN(Rec);
                end;
            }
        }

        addafter(CalculateCrossDock)
        {
            action("BET FN Create Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Jobs';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the warehouse receipt will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromWarehouseReceipt(Rec, false, false, false, true);
                end;
            }
            action("BET FN Create Identification Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create Ident Numbers';
                ToolTip = 'Create Ident Numbers';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
                    IdentNumbersCreatedMsg: Label 'Ident Numbers created';
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    IdentNoMgt_LC.CreateIdentNoFromWHReceipt(Rec);
                    Message(IdentNumbersCreatedMsg);
                end;
            }
            #region [scancheck]
            action("BET FN Scan Document")
            {
                ApplicationArea = All;
                Caption = 'Scan';
                ToolTip = 'Specifies the Scan Document.';
                Image = BarCode;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    ScanCheckMgt_LC.CreateScanDocument(Rec, true);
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
                    BETFNScanCheckMgt.DeleteScanCheck(Database::"Warehouse Receipt Header", 0, Rec."No.", true);
                end;
            }
            #endregion [scancheck]
        }
        addlast(navigation)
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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                    BETFNLicenseCheckMgt.CheckLicense();

                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Scan Document_Promoted"; "BET FN Scan Document")
            {
                Visible = false;
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Statistics_Promoted"; "BET FN Statistics")
            {
            }
            actionref("BET FN Visual Overview_Promoted"; "BET FN Visual Overview")
            {
            }
            actionref("BET FN Send To OCR_Promoted"; "BET FN Send To OCR")
            {
            }
            actionref("BET FN Reset OCR Test Data_Promoted"; "BET FN Reset OCR Test Data")
            {
            }
        }
        addlast(Category_Category6)
        {
            actionref(BETFNExtDocsNew_Promoted; BETFNExtDocsNew)
            {
            }
            actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
            {
            }
            actionref("BET FN Label Print Jobs_Promoted"; "BET FN Label Print Jobs")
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

                actionref("BET FN Scan Document_Promoted2"; "BET FN Scan Document")
                {
                }
                actionref("BET FN Delete Scan Document_Promoted"; "BET FN Delete Scan Document")
                {
                }
            }
        }
        addlast(Category_Category8)
        {
            actionref("BET FN Purchase Order Advice_Promoted"; "BET FN Purchase Order Advice")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."No." <> xRec."No." then
            PurchOrder_G := '';

        SetActionsVisible();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        PurchOrder_G := '';
    end;

    trigger OnAfterGetCurrRecord()
    begin
        BETFNWarehouseReceiptFuncs.IsBinMandatory(Rec."Location Code", IsBinMandantory_G);
        IsSourceAdvice();
        BETFNWarehouseReceiptFuncs.SetCreateAdviceAllowed(Rec."Location Code", IsSourceAdvice_G, CreateAdviceAllowed_G);
        CurrPage.WhseReceiptLines.Page.BETFNSetQSQuantEditable(not CreateAdviceAllowed_G);
        CurrPage.Update(false);
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        OCRMgt: Codeunit "BET FN Warehouse Receipt OCR";
    begin
        ResetOCRTestDataVisible_G := OCRMgt.IsResetTestDataAllowed();
        BETFNWarehouseReceiptFuncs.IsBinMandatory(Rec."Location Code", IsBinMandantory_G);
        IsSourceAdvice();
        BETFNWarehouseReceiptFuncs.SetCreateAdviceAllowed(Rec."Location Code", IsSourceAdvice_G, CreateAdviceAllowed_G);
        CurrPage.WhseReceiptLines.Page.BETFNSetQSQuantEditable(not CreateAdviceAllowed_G);

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;

        CurrPage.Update(false);
    end;

    local procedure IsSourceAdvice()
    var
    begin
        IsSourceAdvice_G := Rec."BET FN Source Type" = 5079407;
    end;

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
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt1: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt1.CheckLicense();
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        BETFNWarehouseReceiptFuncs: Codeunit "BET FN Warehouse Receipt Funcs";
        CreateAdviceAllowed_G: Boolean;
        ExtDocsNewVisible_G: Boolean;
        ExtDocsVisible_G: Boolean;
        IsBinMandantory_G: Boolean;
        IsSourceAdvice_G: Boolean;
        ResetOCRTestDataVisible_G: Boolean;
        UseAssignedColours: Boolean;
        PurchOrder_G: Code[20];
}
