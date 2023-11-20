/// <summary>
/// [cronus-page-extensions]
/// Modules: [item-request]
/// </summary>
pageextension 5079218 "BET FN Transfer Order Ext" extends "Transfer Order"
{
    layout
    {
        addafter("Transfer-from Name 2")
        {
            field("BET FN Transfer-from Company"; Rec."BET FN Transfer-from Company")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transfer-from Company name. Depends on the attached to company field for the transfer-from location';
                QuickEntry = false;
                Visible = ShowTransferCompanyFields;
            }
        }

        addafter("Transfer-to Name 2")
        {
            field("BET FN Transfer-to Company"; Rec."BET FN Transfer-to Company")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transfer-to Company name. Depends on the attached to company field for the transfer-to location';
                QuickEntry = false;
                Visible = ShowTransferCompanyFields;
            }
        }

        addafter("In-Transit Code")
        {
            field("BET FN Return Reason Code"; Rec."BET FN Return Reason Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Return Reason Code.';
            }
        }

        addafter(Status)
        {
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source Type.';
                Editable = false;
                Visible = false;
            }
            field("BET FN Source Type2"; Rec."BET FN Source Type2")
            {
                ToolTip = 'Specifies the Source Type.';
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source No.';
                Editable = false;

                trigger OnDrillDown()
                var
                    BETFNTransferHeaderFunctions: Codeunit "BET FN Transfer Header Funcs";
                begin
                    BETFNTransferHeaderFunctions.DrillDownSourceNo(Rec."BET FN Source No", Rec."BET FN Source Type2");
                end;
            }
            group("BET FN Fast Entry")
            {
                Caption = 'Fast Entry';
                field("BET FN FastEntry"; ItemNo2_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Enter an Item No. or an Item No. 2 to open the input matrix.';
                    Caption = 'Input Matrix (Item No./No. 2)';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                            ItemNo2_G := Item_LT."No. 2";

                            Rec.Modify(true);
                            TransferHeaderFunctions_LC.InsertTransferLineFromItemNo2_FN(ItemNo2_G, Rec, true, Item_LT."No.");
                            Clear(ItemNo2_G);
                        end;
                        CurrPage.Update(false);
                    end;

                    trigger OnValidate()
                    var
                        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
                    begin
                        Rec.Modify(true);
                        TransferHeaderFunctions_LC.InsertTransferLineFromItemNo2_FN(ItemNo2_G, Rec, true, '');
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;
                }
            }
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
                    begin
                        CurrPage.BETFNScanField.Caption('Scan');
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        TransferLine_LT: Record "Transfer Line";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
                        Barcode_L: Code[20];
                    begin
                        if Value = '' then
                            exit;
                        Clear(TransferLine_LT);

                        Rec.Modify(true);
                        Barcode_L := CopyStr(Value, 1, 20);

                        BarcodeScanMgt_LC.InsertTransLineFromScanfield(Barcode_L, Rec, Cancel_G);

                        Barcode_L := CopyStr(Value, 1, 20);

                        TransferHeaderFunctions_LC.GetLastScannInformation_FN(Rec, Barcode_L,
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
                        CurrPage.TransferLines.Page.BETFNFindLastRecord();
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the scanned item will be cancelled.';
                    Caption = 'Cancel';
                }
                group("BET FN Information")
                {
                    Caption = 'Information';
                    Editable = false;
                    field("BET FN LastScanItemNo"; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("BET FN LastScanItemDescription"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the item description of the scanned item.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("BET FN LastScanColour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the colour of the scanned item.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("BET FN LastScanSize"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the size of the scanned item.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("BET FN LastEAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the EAN of the scanned item.';
                        Caption = 'Barcode';
                        Editable = false;
                    }
                    field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the quantity of the scanned item.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("BET FN QtyTotalScanned"; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the total scanned quantity.';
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
                Provider = TransferLines;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = TransferLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("BET FN Colour");
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = TransferLines;
                SubPageLink = "No." = field("Item No.");
                Visible = true;
            }
        }
    }

    actions
    {
        addafter("Get Bin Content")
        {
            action("BET FN Copy Document")
            {
                ApplicationArea = All;
                Caption = 'Copy Document';
                ToolTip = 'Copy Document';
                Image = Copy;

                trigger OnAction()
                var
                    CopyTransferDocument_LR: Report "BET FN Copy Document Transfer";
                begin
                    // [licensing]
                    CheckLicence();

                    Clear(CopyTransferDocument_LR);

                    CopyTransferDocument_LR.SetTransferHeader(Rec);
                    CopyTransferDocument_LR.RunModal();
                end;
            }

            #region [scancheck]

            action("BET FN Scan Document")
            {
                ApplicationArea = All;
                Caption = 'Scan';
                ToolTip = 'Creates a new scan document.';
                Image = BarCode;
                Gesture = RightSwipe;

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
                    BETFNScanCheckMgt.DeleteScanCheck(Database::"Transfer Header", 0, Rec."No.", true);
                end;
            }
            action("BET FN Scan Documents")
            {
                ObsoleteState = Pending;
                ObsoleteTag = '22.1';
                ObsoleteReason = '#26273 Pending removal - action will be removed.';
                Visible = false;
                ApplicationArea = All;
                Caption = 'Scan Documents';
                ToolTip = 'Show all scan documents for the current transfer order.';
                Image = ShowList;
                RunObject = page "BET FN Scan Check List";
                RunPageLink = "Source No." = field("No.");
                RunPageView = sorting("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
            }

            #endregion [scancheck]

            action("BET FN Get completly Inventory")
            {
                ApplicationArea = All;
                Caption = 'Get completly Inventory';
                ToolTip = 'Get completly Inventory';
                Image = Info;

                trigger OnAction()
                var
                    TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
                begin
                    // [licensing]
                    CheckLicence();

                    TransferHeaderFunctions_LC.GetCompletlyInventory_FN(Rec, true);
                end;
            }
            action("BET FN Get completly Availaible Quantities")
            {
                ApplicationArea = All;
                Caption = 'Get completly Availaible Quantities';
                ToolTip = 'Get completly Availaible Quantities';
                Image = Info;

                trigger OnAction()
                var
                    TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
                begin
                    // [licensing]
                    CheckLicence();

                    TransferHeaderFunctions_LC.GetAvailableQuantityWithItemFilter_FN(Rec);
                end;
            }
        }
        addlast(processing)
        {
            group("BET FN Item Request")
            {
                Caption = 'Item Request';
                action("BET FN Reject Item Request")
                {
                    ApplicationArea = All;
                    Caption = 'Reject and forward';
                    ToolTip = 'Reject this transfer order and forward it to the next location. A new transfer order will be created and linked to the item request.';
                    Image = Cancel;
                    ObsoleteState = Pending;
                    ObsoleteTag = '22.4';
                    ObsoleteReason = '#27363 Pending removal - action will be removed in future updates';
                    Visible = false;

                    trigger OnAction()
                    begin
                        ;// RejectItemRequestTransferOrderAndForward();
                    end;
                }
                action("BET FN Reject Item Request Def")
                {
                    ApplicationArea = All;
                    Caption = 'Reject';
                    ToolTip = 'Reject this Transfer Order. If you modified the quantity and the requested quantity differs than you will reject partly otherwise completely.';
                    Image = Cancel;
                    Visible = RejectItemRequestTransferOrderVisible;

                    trigger OnAction()
                    begin
                        RejectItemRequestTransferOrder();
                    end;
                }
            }
        }

        addlast(Promoted)
        {
            actionref("BET FN Copy Document_Promoted"; "BET FN Copy Document")
            {
            }
            group("BET FN Scanning_Promoted")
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
#pragma warning disable AL0432
                actionref("BET FN Scan Documents_Promoted"; "BET FN Scan Documents")
                {
                    Visible = false;
                }
#pragma warning restore AL0432
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.SetRange("No.");
        if Rec."No." <> xRec."No." then
            Cancel_G := false;

        // [item-request]
        ShowRejectItemRequestTransferOrder();
    end;

    trigger OnOpenPage()
    begin
        // [item-request]
        ShowRejectItemRequestTransferOrder();
        SetGlobals();
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        ShowTransferCompanyFields: Boolean;
        Cancel_G: Boolean;
        RejectItemRequestTransferOrderVisible: Boolean;
        UseAssignedColours: Boolean;
        LastScanSize_G: Code[10];
        ItemNo2_G: Code[20];
        LastEAN_G: Code[20];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];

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

    #region [item-request]

    local procedure RejectItemRequestTransferOrder()
    var
        BETFNRejTransferOrderMgt: Codeunit "BET FN Rej. Transfer Order Mgt";
    begin
        BETFNRejTransferOrderMgt.Run(Rec);
    end;

    local procedure ShowRejectItemRequestTransferOrder()
    var
        BETFNRejTransferOrderMgt: Codeunit "BET FN Rej. Transfer Order Mgt";
    begin
        BETFNRejTransferOrderMgt.ShowRejectTransferRequest(Rec, RejectItemRequestTransferOrderVisible);
    end;

    #endregion [item-request]

    local procedure SetGlobals()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;

        // [intercomapny]
        BETFNHelpersSetup.GetFashionICSetup(BETFNIntercompanySetup);
        if BETFNIntercompanySetup."Use IC Transfer Order" then
            ShowTransferCompanyFields := true
        else
            ShowTransferCompanyFields := false;
    end;
}
