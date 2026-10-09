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
                QuickEntry = false;
                Visible = ShowTransferCompanyFields;
            }
        }

        addafter("Transfer-to Name 2")
        {
            field("BET FN Transfer-to Company"; Rec."BET FN Transfer-to Company")
            {
                ApplicationArea = All;
                QuickEntry = false;
                Visible = ShowTransferCompanyFields;
            }
        }

        addafter("In-Transit Code")
        {
            field("BET FN Return Reason Code"; Rec."BET FN Return Reason Code")
            {
                ApplicationArea = All;
            }
        }

        addafter(Status)
        {
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN Source Type2"; Rec."BET FN Source Type2")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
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
                usercontrol(BETFNSoundHandler; "BET ADD SoundHandler")
                {
                    ApplicationArea = All;
                }
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        CurrPage.BETFNScanField.Caption('Scan');
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    begin
                        ValidateScanField(Value);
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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                ObsoleteTag = '26.0';
                ObsoleteReason = '#26273 Pending removal - action will be removed. (29.0)';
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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                    BETFNLicenseCheckMgt.CheckLicense();

                    TransferHeaderFunctions_LC.GetAvailableQuantityWithItemFilter_FN(Rec);
                end;
            }

            action("BET FN Visual Overview")
            {
                Caption = 'Visual Overview';
                Image = View;
                ApplicationArea = All;
                ToolTip = 'Opens a visual overview of the items handled in the transfer lines.';

                trigger OnAction()
                var
                    VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    VisualDocSortingBy: Enum "Visual Doc. Sorting By";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    VisualDocMgt.ShowVisualDocOverview(Database::"Transfer Line", 0, Rec."No.", VisualDocSortingBy::" ");
                end;
            }
        }
        addlast(processing)
        {
            group("BET FN Item Request")
            {
                Caption = 'Item Request';
                action("BET FN Reject Item Request Def")
                {
                    AccessByPermission = tabledata "BET FN Item Request Header" = r;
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37755. Pending - Action got removed (29.0)';
                    ObsoleteTag = '26';
                    Visible = false;
                }
#pragma warning restore AL0432
            }
        }

        addbefore("Create &Whse. Receipt_Promoted")
        {
            actionref("BET FN Visual Overview_Promoted"; "BET FN Visual Overview")
            {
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
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        ShowTransferCompanyFields: Boolean;
        Cancel_G: Boolean;
        RejectItemRequestTransferOrderVisible: Boolean;
        UseAssignedColours: Boolean;
        LastScanSize_G: Code[10];
        ItemNo2_G: Code[20];
        LastEAN_G: Code[50];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];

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

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value">The new value of the ScanField.</param>
    local procedure ValidateScanField(Value: Text)
    var
        TransferLine_LT: Record "Transfer Line";
        BETFNInsertTransLineRunner: Codeunit "BET FN Insert TransLine Runner";
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
        Barcode_L: Code[20];
    begin
        if Value = '' then
            exit;
        Clear(TransferLine_LT);

        Barcode_L := CopyStr(Value, 1, MaxStrLen(Barcode_L));

        BETFNInsertTransLineRunner.SetParameters(Barcode_L, Rec, Cancel_G);
        if not BETFNInsertTransLineRunner.Run() then
            PlaySound(Enum::"BET ADD AudioType"::ErrorScan, GetLastErrorText())
        else
            PlaySound(Enum::"BET ADD AudioType"::Success, '');

        Barcode_L := CopyStr(Value, 1, MaxStrLen(Barcode_L));

        TransferHeaderFunctions_LC.GetLastScannInformation(Rec, Barcode_L,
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

    /// <summary>
    /// Play sound and show user message on Transfer Order Page
    /// </summary>
    /// <param name="BETADDAudioType">Audio Type</param>
    /// <param name="Message">Message Text</param>
    local procedure PlaySound(BETADDAudioType: Enum "BET ADD AudioType"; Message: Text)
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETFNSoundHandler.Play(BETADDAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message <> '' then
            BETFNMDEGeneralMgt.ShowErrorText(Message);
    end;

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
