/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079207 "BET FN Sales Return Order Ext" extends "Sales Return Order"
{
    layout
    {
        addbefore("Sell-to Customer No.")
        {
            field("BET FN Return Type"; Rec."BET FN Return Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the type of the return order.';
            }
        }
        addbefore(Status)
        {
            field("BET FN Return Registered"; Rec."BET FN Return Registered")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the return order was registered.';
                Editable = false;
            }
            field("BET FN Return Refused"; Rec."BET FN Return Refused")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the return was refused.';
            }
            field("BET FN Retrieval Arranged"; Rec."BET FN Retrieval Arranged")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if a retrieval of the return was arranged.';
            }
        }
        addafter(Status)
        {
            group("BET FN Fast Entry")
            {
                Caption = 'Fast Entry';
                field("BET FN FastEntry"; ItemNo2_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Enter an Item No. or an Item No. 2 to open the input matrix.';
                    Caption = 'Input Matrix (Item No./No. 2)';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            FastEntry(Item_LT."No. 2", Item_LT."No.");
                    end;

                    trigger OnValidate()
                    begin
                        FastEntry(ItemNo2_G, '');
                    end;
                }
            }
        }

        addafter("Shipment Date")
        {
            field("BET FN Last Tracking ID"; Rec."BET FN Last Tracking ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Tracking ID.';
                Editable = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending Removal';
                ObsoleteTag = '20.2';
            }
        }

        addafter("Order Date")
        {
            field("BET FN Shipment Date"; Rec."Shipment Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Shipment Date.';
                Editable = true;
            }

        }

        modify("Package Tracking No.")
        {
            trigger OnAssistEdit()
            var
                CustomerSearch_LP: Page "BET FN Customer Search";
            begin
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Rec.Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
                CurrPage.Update(true);
            end;
        }

        addafter("Foreign Trade")
        {
            group("BET FN Item")
            {
                Caption = 'Item';
                usercontrol(BETFNScanField; "BET ADD Scanfield")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        CurrPage.BETFNScanField.Caption('Scannfeld');
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        SalesLine_LT: Record "Sales Line";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                        Barcode_L: Code[20];
                    begin
                        Clear(SalesLine_LT);

                        Rec.Modify(true);
                        Barcode_L := Value;

                        BarcodeScanMgt_LC.InsertSalesLineFromScanfield(Barcode_L, Rec, Cancel_G, ReturnReason_G);

                        Barcode_L := Value;

                        SalesHeaderFunctions_LC.GetLastScanInformation_FN(Rec, Barcode_L,
                                                                          LastScanItemNo_G,
                                                                          LastScanItemDescription_G,
                                                                          LastScanSize_G,
                                                                          LastScanColour_G,
                                                                          LastScanColourText_G,
                                                                          LastEAN_G,
                                                                          QtyScannedLastSKU_G,
                                                                          QtyTotalScanned_G);

                        Cancel_G := false;

                        CurrPage.Update(false);
                        CurrPage.SalesLines.Page.BETFNFindLastRecord();
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the scanned item will be cancelled.';
                    Caption = 'Cancel';
                }
                field("BET FN ReturnReason"; ReturnReason_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Reason.';
                    Caption = 'Returnreason';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ReturnReason_LT: Record "Return Reason";
                    begin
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
                    Tooltip = 'Specifies the Return Reason Description.';
                    Caption = 'Return Reason Description';
                    Editable = false;
                }
                group("BET FN Information")
                {
                    Caption = 'Information';
                    Editable = false;
                    field("BET FN LastScanItemNo"; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("BET FN LastScanItemDescription"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the item description of the scanned item.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("BET FN LastScanColour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the colour of the scanned item.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("BET FN LastScanSize"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the size of the scanned item.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("BET FN LastEAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the EAN of the scanned item.';
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of the scanned item.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("BET FN QtyTotalScanned"; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total scanned quantity.';
                        BlankZero = true;
                        Caption = 'Total Qty. scanned';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("No."),
                              "Colour Code" = Field("BET FN Colour");
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
        }
    }

    actions
    {
        modify("Cred&it Memos")
        {
            Visible = false;
        }

        addafter("Cred&it Memos")
        {
            action("BET FN Cred&it Memos")
            {
                ApplicationArea = All;
                Caption = 'Credit Memos';
                ToolTip = 'Credit Memos';
                Image = CreditMemo;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    Clear(AvailabilityCalcMgt_LC);
                    AvailabilityCalcMgt_LC.ShowSalesCrMemoFromReturnOrder(Rec."No.");
                end;
            }
        }

        addafter(GetPostedDocumentLinesToReverse)
        {
            action("BET FN Register Return Order")
            {
                ApplicationArea = All;
                Caption = 'Register return order';
                ToolTip = 'Register the return order. If there are quantities, they are moved to registered quantities.';
                Image = Register;

                trigger OnAction()
                var
                    BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNSalesHeaderFunctions.RegisterReturnOrder(Rec, true);
                end;
            }
        }

        addafter("F&unctions")
        {
            group("BET FN Print")
            {
                Caption = 'Print';
                action("BET FN Create Shipping Label")
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = BarCode;

                    trigger OnAction()
                    var
                        BETSALShipLabelPrintMgt: Codeunit "BET SAL Ship. Label Print Mgt.";
                        RecordVariant: Variant;
                    begin
                        // [licensing]
                        CheckLicence();

                        RecordVariant := Rec;
                        BETSALShipLabelPrintMgt.PrintShippingLabelFromSourceTable(RecordVariant, true);
                        Rec := RecordVariant;
                    end;
                }
            }
        }

        addlast("&Return Order")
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
            actionref("BET FN Create Shipping Label_Promoted"; "BET FN Create Shipping Label")
            {
            }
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
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ReturnReason_G: Code[10];
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        Cancel_G: Boolean;
        ExtDocsNewVisible_G: Boolean;
        ExtDocsVisible_G: Boolean;
        ReturnReasonText_G: Text[100];
        ItemNo2_G: Code[20];
        UseAssignedColours: Boolean;

    local procedure FastEntry(ItemNo2: Code[20]; ItemNo: Code[20])
    var
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        Rec.Modify(true);
        BETFNSalesHeaderFunctions.InsertSalesLineFromItemNo2_FN(ItemNo2, Rec, true, ItemNo);
        Clear(ItemNo2_G);
        CurrPage.Update(false);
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

}
