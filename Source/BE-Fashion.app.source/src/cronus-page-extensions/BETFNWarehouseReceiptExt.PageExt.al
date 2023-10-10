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
            editable = IsBinMandantory_G;
            Importance = Additional;
        }
        modify("Zone Code")
        {
            editable = IsBinMandantory_G;
            Importance = Additional;
        }
        modify("Location Code")
        {
            trigger OnAfterValidate()
            begin
                CurrPage.SaveRecord();
                IsBinMandatory(rec."Location Code");
                SetCreateAdviceAllowed(rec."Location Code");
            end;
        }


        addafter("Document Status")
        {
            field("BET FN Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Type.';
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
                ShowMandatory = true;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
            field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Code.';
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("BET FN Purch Order"; PurchOrder_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Purchase Order No. or the Advice No.';
                Caption = 'Purch. Order No./Advice No.';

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
        }

        addafter("Vendor Shipment No.")
        {
            field("BET FN Vendor Invoice No"; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the value that will be transfered as Vendor Invoice No. to the Purchase Invoice.';
                ShowMandatory = true;
            }
            group("BET FN Advice")
            {
                Caption = 'Advice';
                field("BET FN Create Advice"; Rec."BET FN Create Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an advice will be created.';
                    Editable = CreateAdviceAllowed_G;
                }
                field("BET FN Expected Receipt Date"; Rec."BET FN Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    ShowMandatory = true;
                }
                field("BET FN Finish Advice"; Rec."BET FN Finish Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an advice will be finished.';
                    Editable = IsSourceAdvice_G;
                }
            }
        }

        addafter(General)
        {
            group("BET FN Advice Information")
            {
                Caption = 'Advice Information';
                field("BET FN Transport Method"; Rec."BET FN Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                    Importance = Promoted;
                }
                field("BET FN Transport Method Desc"; Rec."BET FN Transport Method Desc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
                field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                    Importance = Promoted;
                }
                field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("BET FN Bill Of Freight No"; Rec."BET FN Bill Of Freight No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                    Importance = Promoted;
                }
                field("BET FN Container Type"; Rec."BET FN Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                    Importance = Promoted;
                }
                field("BET FN Container No"; Rec."BET FN Container No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                    Importance = Promoted;
                }
                field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field("BET FN Weight"; Rec."BET FN Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customs Registration No.';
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
                SubPageLink = "No." = FIELD("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseReceiptLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field("BET FN Colour");
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = WhseReceiptLines;
                SubPageLink = "No." = FIELD("Item No.");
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
                Tooltip = 'Statistics';
                Image = Statistics;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatistics_LP: Page "BET FN Warehouse Doc Stats";
                begin
                    // [licensing]
                    CheckLicence();

                    WhseDocStatistics_LP.CallCalculateValues(Rec."No.", Database::"Warehouse Receipt Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }
        }

        addafter("Posted &Whse. Receipts")
        {
            action("BET FN Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintChecklistReport;
                RunObject = Page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = CONST(7316),
                                  "Source No." = FIELD("No.");
                ToolTip = 'Shows all label print jobs that were created from this warehouse receipt.';
            }
        }

        addafter("Get Source Documents")
        {
            action("BET FN Purchase Order Advice")
            {
                ApplicationArea = All;
                Caption = 'Receive Purch. Order/Advice';
                Tooltip = 'Specifies the Receive Purch. Order/Advice.';
                Image = Import;

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    // [licensing]
                    CheckLicence();

                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                end;
            }
            action("BET FN Get Items From Order")
            {
                ApplicationArea = All;
                Caption = 'Get items from order';
                Tooltip = 'Get items from order';
                Image = GetLines;
                ShortCutKey = 'Shift+F11';

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    // [licensing]
                    CheckLicence();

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
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the warehouse receipt will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    // beterna THK 17.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromWarehouseReceipt(Rec, false, false, false, true);
                end;
            }
            action("BET FN Create Identification Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create Ident Numbers';
                Tooltip = 'Create Ident Numbers';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
                    IdentNumbersCreatedMsg: Label 'Ident Numbers created';
                begin
                    // [licensing]
                    CheckLicence();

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
                    CheckLicence();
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
                Tooltip = 'Open the list of attached external documents.';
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
                Tooltip = 'Open the list of attached external documents.';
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
        addfirst(Category_Process)
        {
            actionref("BET FN Purchase Order Advice_Promoted"; "BET FN Purchase Order Advice")
            {
            }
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
            actionref("BET FN Label Print Jobs_Promoted"; "BET FN Label Print Jobs")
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
        IsBinMandatory(rec."Location Code");
        IsSourceAdvice();
        CurrPage.WhseReceiptLines.Page.BETFNSetQSQuantEditable(not IsSourceAdvice_G);
        SetCreateAdviceAllowed(rec."Location Code");
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        IsBinMandatory(rec."Location Code");
        IsSourceAdvice();
        CurrPage.WhseReceiptLines.Page.BETFNSetQSQuantEditable(not IsSourceAdvice_G);
        SetCreateAdviceAllowed(rec."Location Code");

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    local procedure IsBinMandatory(Location_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        IsBinMandantory_G := (Location_P <> '') and
                             Location_LT.Get(Location_P) and
                             Location_LT."Bin Mandatory";
        CurrPage.Update(false);
    end;

    local procedure IsSourceAdvice()
    var
    begin
        IsSourceAdvice_G := rec."BET FN Source Type" = 5079407;
    end;

    local procedure SetCreateAdviceAllowed(Location_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        if Location_LT.Get(Location_P) then
            CreateAdviceAllowed_G := (not IsSourceAdvice_G and (Location_LT."BET FN Advice Def Target Loc" <> '') and Location_LT."BET FN Advice Location")
        else
            CreateAdviceAllowed_G := false;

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
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchOrder_G: Code[20];
        IsBinMandantory_G: Boolean;
        IsSourceAdvice_G: Boolean;
        CreateAdviceAllowed_G: Boolean;
        ExtDocsNewVisible_G: Boolean;
        ExtDocsVisible_G: Boolean;
        UseAssignedColours: Boolean;
}
