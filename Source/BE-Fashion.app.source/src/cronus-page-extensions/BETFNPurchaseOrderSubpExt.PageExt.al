/// <summary>
/// [cronus-page-extensions]
/// Modules: [purch-line-matrix]
/// </summary>
pageextension 5079402 "BET FN Purchase Order Subp Ext" extends "Purchase Order Subform"
{
    layout
    {
        modify(Control1)
        {
            FreezeColumn = "No.";
        }
        modify("Qty. to Assign")
        {
            BlankZero = true;
            Visible = false;
        }
        modify("Item Reference No.")
        {
            Visible = false;
        }
        modify("Bin Code")
        {
            Visible = false;
        }
        modify("Reserved Quantity")
        {
            Visible = false;
        }
        modify("Tax Area Code")
        {
            Visible = false;
        }
        modify("Tax Group Code")
        {
            Visible = false;
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }

        modify("Shortcut Dimension 1 Code")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Visible = false;
        }
        modify(ShortcutDimCode3)
        {
            Visible = false;
        }
        modify(ShortcutDimCode4)
        {
            Visible = false;
        }
        modify(ShortcutDimCode5)
        {
            Visible = false;
        }
        modify(ShortcutDimCode6)
        {
            Visible = false;
        }
        modify(ShortcutDimCode7)
        {
            Visible = false;
        }
        modify(ShortcutDimCode8)
        {
            Visible = false;
        }
        modify("Promised Receipt Date")
        {
            Visible = false;
        }

        modify("Planned Receipt Date")
        {
            Visible = false;
        }
        modify("Unit Cost (LCY)")
        {
            Visible = true;

        }

        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
                Visible = false;
            }
            field("BET FN Vendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Item No.';
                Visible = false;
                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
            field("BET FN Brand"; Rec."BET FN Brand")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Brand.';
            }
            field("BET FN Item Category Code"; Rec."Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
            }
        }

        addafter("Unit Price (LCY)")
        {

            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Gross Sales Price (LCY).';
            }
            field("BET FN Gross Sales Profit Pctg"; Rec."BET FN Gross Sales Profit Pctg")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Gross Sales Profit %.';
            }
            field("BET FN Label Price LCY"; Rec."BET FN Label Price LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Label Price (LCY).';
            }

        }

        addafter("Location Code")
        {
            field("BET FN Lot Code"; Rec."BET FN Lot Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Code.';
                Visible = false;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity"; Rec."BET FN Lot Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Quantity.';
                Visible = false;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity Base"; Rec."BET FN Lot Quantity Base")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Quantity (Base).';
                Visible = false;
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
        }

        addafter("Quantity Invoiced")
        {
            field("BET FN Quantity To Overship"; Rec."BET FN Quantity To Overship")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Qty. to overship.';
                Visible = ShowOvershippingFields;
                Enabled = ShowOvershippingFields;
                ObsoleteState = Pending;
                ObsoleteReason = '#30848 Pending removal - field will be replaced with field Over-Receipt Quantity.';
                ObsoleteTag = '23.5';
            }
            field("BET FN Quantity Overshipped"; Rec."BET FN Quantity Overshipped")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the overshipped quantity.';
                Visible = ShowOvershippingFields;
                Enabled = ShowOvershippingFields;
                ObsoleteState = Pending;
                ObsoleteReason = '#30848 Pending removal - field will be replaced with field Over-Receipt Quantity.';
                ObsoleteTag = '23.5';
            }
        }


        addafter("Job Line Disc. Amount (LCY)")
        {
            field("BET FN Advertised Quantity"; Rec."BET FN Advertised Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Advertised Quantity.';
                Visible = false;
            }

            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Season.';
                Visible = false;
            }
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Season.';
                Visible = false;
            }
            field("BET FN Sales Zone"; Rec."BET FN Sales Zone")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Sales Zone.';
                Visible = false;
            }
            field("BET FN Campaign No"; Rec."BET FN Campaign No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Campaign No.';
                Visible = false;
            }

            field("BET FN Posting Group"; Rec."Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Posting Group.';
                Visible = false;
            }
            field("BET FN Vendor Colour Code"; Rec."BET FN Vendor Colour Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Colour Code.';
                Enabled = BETFNShowVendorColours;
            }
            field("BET FN Vendor Colour Desc"; Rec."BET FN Vendor Colour Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Colour Description.';
                Enabled = BETFNShowVendorColours;
            }
            field("BET FN Label Type"; Rec."BET FN Label Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Label Type.';
                Visible = false;
            }
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ident Numbers Type.';
                Visible = false;
            }
            field("BET FN Component Price LCY"; Rec."BET FN Component Price LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Component Price (LCY).';
                Visible = false;
            }
            field("BET FN Overhead Rate"; Rec."Overhead Rate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Overhead Rate.';
                Visible = false;
            }

            field("BET FN Canceled"; Rec."BET FN Canceled")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the record is canceled.';
            }
            field("BET FN Cancel Date2"; Rec."BET FN Cancel Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Cancel Date.';
                Visible = false;
                Editable = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#18647 Pending removal - Duplicate field.';
                ObsoleteTag = '22.5';
            }
            field("BET FN Canceled Quantity2"; Rec."BET FN Canceled Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the canceled quantity.';
                BlankZero = true;
                Visible = false;
                Editable = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#18647 Pending removal - Duplicate field.';
                ObsoleteTag = '22.5';
            }
            field("BET FN Canceled2"; Rec."BET FN Canceled")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the record is canceled.';
                Visible = false;
                Editable = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#18647 Pending removal - Duplicate field.';
                ObsoleteTag = '22.5';
            }
            field("BET FN Cancel Date"; Rec."BET FN Cancel Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Cancel Date.';
                Visible = false;
            }
            field("BET FN Canceled Quantity"; Rec."BET FN Canceled Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the canceled quantity.';
                Visible = false;
            }
            field("BET FN Cancel Reason Code"; Rec."BET FN Cancel Reason Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Cancel Reason Code.';
                Visible = false;
            }
        }



        addafter("Expected Receipt Date")
        {
            field("BET FN Shipment Date Ex Work"; Rec."BET FN Shipment Date Ex Work")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "Shipment Date Ex Work".';
            }
        }

        addafter("Lead Time Calculation")
        {
            field("BET FN Component Providing D"; Rec."BET FN Component Providing D")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Component Providing Date.';
                Editable = false;
            }
        }

        modify("Over-Receipt Code")
        {
            Visible = not ShowOvershippingFields;
            Enabled = not ShowOvershippingFields;
        }

        modify("Over-Receipt Quantity")
        {
            Visible = not ShowOvershippingFields;
            Enabled = not ShowOvershippingFields;
        }
    }

    actions
    {
        addafter(SelectMultiItems)
        {
            action("BET FN Matrix")
            {
                ApplicationArea = All;
                Caption = 'Matrix';
                ToolTip = 'Matrix';
                Image = ShowMatrix;
                ShortcutKey = 'Alt+L';


                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNCallPurchaseLineMatrixLot(false, true);
                end;
            }
        }

        addafter("Item Tracking Lines")
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = WageLines;
                RunObject = page "BET FN Document Commission Lns";
                RunPageLink = Type = const(Purchase),
                                  "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }

        addlast("&Line")
        {
            action("BET FN Identification Reservation Entries")
            {
                ApplicationArea = All;
                Caption = 'Ident Reservation Entries';
                ToolTip = 'Ident Reservation Entries';
                Image = ReservationLedger;

                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNShowIDNREntries();
                end;
            }
            action("BET FN New Vendor Item With Old Vendor Item No")
            {
                ApplicationArea = All;
                Caption = 'New Vendor Item with old Vendor Item No.';
                ToolTip = 'New Vendor Item with old Vendor Item No.';
                Image = NewItem;

                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNDefNewVendorItem();
                end;
            }
            action("BET FN Component Lines")
            {
                ApplicationArea = All;
                Caption = 'Component Lines';
                ToolTip = 'Component Lines';
                Image = ItemLines;
                RunObject = page "BET FN Purchase Comp Lns Lt";
                RunPageLink = "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No.");
                RunPageView = sorting("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
        }

        addfirst("F&unctions")
        {
            action("BET FN Get Items From Quote")
            {
                ApplicationArea = All;
                Caption = 'Get items from quote';
                ToolTip = 'Get items from quote';
                Image = Quote;
                ShortcutKey = 'Shift+F11';

                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNGetOrderLines(Rec);
                end;
            }
        }

        addafter("Insert Ext. Texts")
        {
            action("BET FN InsertAdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Insert Advanced Texts';
                ToolTip = 'Insert Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    CurrPage.SaveRecord();
                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.InsertAdvancedTexts(RecRef_LRR, false, Rec.FieldNo("No."), true);
                end;
            }
            action("BET FN EditAdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Edit Advanced Texts';
                ToolTip = 'Edit Advanced Texts';
                Image = LotInfo;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecRef_LRR, false);
                end;
            }
        }

        addlast("F&unctions")
        {
            action("BET FN Create Item")
            {
                ApplicationArea = All;
                Caption = 'Create Item';
                ToolTip = 'Create Item';
                Image = NewItemNonStock;
                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNCreateItem();
                end;
            }
            action("BET FN Matrix Prefacing")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                ToolTip = 'Open the purchase line matrix.';
                Ellipsis = true;
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    // [purch-line-matrix]
                    BETFNCallPurchaseLineMatrix();
                end;
            }
            action("BET FN Activate Cancel")
            {
                ApplicationArea = All;
                Caption = 'Activate cancel';
                ToolTip = 'Activate cancel';
                Image = CancelLine;

                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNCancelSelectedLines(true);
                end;
            }
            action("BET FN Deactivate Cancel")
            {
                ApplicationArea = All;
                Caption = 'Deactivate cancel';
                ToolTip = 'Deactivate cancel';
                Image = CancelLine;

                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    BETFNCancelSelectedLines(false);
                end;
            }
            action("BET FN Take Picture")
            {
                ApplicationArea = All;
                Caption = 'Take Picture';
                ToolTip = 'Takes a photo via the device''s camera and assigns it to this data record.';
                Image = Camera;

                trigger OnAction()
                begin
                    BETFNTakePicture();
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        ShowOvershippingFields := not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled();
    end;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        SourceRef: RecordRef;
        BETFNShowVendorColours: Boolean;
        ShowOvershippingFields: Boolean;

    /// <summary>
    /// BETFNCreateItem.
    /// </summary>
    procedure BETFNCreateItem()
    var
        Item: Record Item;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        CreateItemCardQst: Label 'Create new item?';
    begin
        CurrPage.SaveRecord();
        if (Rec.Type <> Rec.Type::Item) then
            exit;
        if (Rec."No." <> '') then
            Item.Get(Rec."No.")
        else begin
            IsHandled := false;

#pragma warning disable AL0432
            OnBETFNCreateItemBeforeTestfields(Rec, IsHandled);
#pragma warning restore AL0432
            BETFNOnCreateItemBeforeTestfields(Rec, IsHandled);

            if not IsHandled then begin
                Rec.TestField("BET FN Size Run");
                Rec.TestField("BET FN Colour");
            end;

            if ConfirmManagement.GetResponse(CreateItemCardQst, true) then begin
                CurrPage.SaveRecord();
                BETFNCreateItemsFromOrder.SetBETFNPriceListSourceType(Enum::"BET FN Price List Source Type"::"Purchase Order");
                // BETFNCreateItemsFromOrder.SetBETFNPriceListSourceSubtype();
                BETFNCreateItemsFromOrder.SetBETFNPriceListSourceNo(Rec."Document No.");
                BETFNCreateItemsFromOrder.SetBETFNPriceListSourceLineNo(Rec."Line No.");
                BETFNCreateItemsFromOrder.SetBETFNPriceListSourceNo(Rec."Document No.");
                BETFNCreateItemsFromOrder.SetBETFNPriceListSourceID(Rec.SystemId);
                BETFNCreateItemsFromOrder.CreateItemFromOrderLine(Rec);
                Clear(BETFNCreateItemsFromOrder);
                CurrPage.Update();
                Commit();
            end;
        end;
    end;

    /// <summary>
    /// TakePicture.
    /// </summary>
    [Obsolete('#25904 Pending removal - replaced by procedure BETFNTakePicture', '22.1')]
    procedure TakePicture()
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        PurchaseLine: Record "Purchase Line";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        MyNotification: Notification;
        ExternalDocumentErrorLbl: Label 'No external documents can be created for table %1. Please add the table in the external documents setup.', Comment = '%1';
    begin
        if not BETFNFashionDocSrcTabs.Get(Database::"Purchase Line") then begin
            MyNotification.Message := StrSubstNo(ExternalDocumentErrorLbl, PurchaseLine.TableCaption);
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end
        else begin
            SourceRef.GetTable(Rec);
            BETFNFashionDocumentMgt.CreateDocumentFromCamera(SourceRef);
        end;
    end;

    /// <summary>
    /// BETFNTakePicture.
    /// </summary>
    procedure BETFNTakePicture()
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        PurchaseLine: Record "Purchase Line";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        MyNotification: Notification;
        ExternalDocumentErrorLbl: Label 'No external documents can be created for table %1. Please add the table in the external documents setup.', Comment = '%1';
    begin
        if not BETFNFashionDocSrcTabs.Get(Database::"Purchase Line") then begin
            MyNotification.Message := StrSubstNo(ExternalDocumentErrorLbl, PurchaseLine.TableCaption);
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end
        else begin
            SourceRef.GetTable(Rec);
            BETFNFashionDocumentMgt.CreateDocumentFromCamera(SourceRef);
        end;
    end;

    /// <summary>
    /// BETFNCallPurchaseLineMatrix.
    /// </summary>
    procedure BETFNCallPurchaseLineMatrix()
    var
        Vendor: Record Vendor;
        BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
    begin
        // BEDAV USC 16.10.15..
        Vendor.Get(Rec."Buy-from Vendor No.");
        BETFNPurchLnMatrixMgt.SetVendorColours(Vendor."BET FN Use Vendor Colours");
        // ..BEDAV USC 16.10.15

        BETFNCreateItem();

        BETFNPurchLnMatrixMgt.MatrixOpenPrefacing(Rec);

        CurrPage.Update();  // BEDAV USC
    end;

    /// <summary>
    /// BETFNShowIDNREntries.
    /// </summary>
    procedure BETFNShowIDNREntries()
    var
        ReservationEntry_LT: Record "Reservation Entry";
    begin
        ReservationEntry_LT.SetFilter("Source Type", '= %1', Database::"Purchase Line");
        ReservationEntry_LT.SetFilter("Source ID", Rec."Document No.");
        ReservationEntry_LT.SetRange("Source Ref. No.", Rec."Line No.");
        case Rec."Document Type" of
            Rec."Document Type"::Quote:
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Prospect);
            Rec."Document Type"::Order:
                ReservationEntry_LT.SetFilter("Reservation Status",
                                              '%1|%2',
                                              ReservationEntry_LT."Reservation Status"::Surplus,
                                              ReservationEntry_LT."Reservation Status"::Reservation);
            Rec."Document Type"::Invoice:
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Prospect);
            Rec."Document Type"::"Return Order":
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Surplus);
            Rec."Document Type"::"Credit Memo":
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Prospect);
        end;
        Page.RunModal(Page::"BET FN ID No Reserv Entrs", ReservationEntry_LT);
    end;

    /// <summary>
    /// BETFNDefNewVendorItem.
    /// </summary>
    procedure BETFNDefNewVendorItem()
    var
        ConfirmManagement: Codeunit "Confirm Management";
        NewVendorItemQst: Label 'New Vendor Item with the same Vendor Item No.?';
    begin
        Rec.TestField(Type, Rec.Type::Item);
        Rec.TestField("No.");
        Rec.TestField("Quantity Received", 0);
        if not ConfirmManagement.GetResponse(NewVendorItemQst, false) then
            exit;

        Rec."No." := '';
        Rec."BET FN Season" := Rec."BET FN Order Season";
        Rec."BET FN Size Run" := '';
        Rec."BET FN Size" := '';
        Rec."BET FN Colour" := '';
        Rec."BET FN Statistic Colour Code" := '';  // BEDAV USC 16.10.15
        Rec."BET FN Colour Description" := '';
        Rec."BET FN EAN Code" := '';
        Rec."Direct Unit Cost" := 0;
        Rec."Unit Cost (LCY)" := 0;
        Rec.Modify();
    end;

    local procedure BETFNCallPurchaseLineMatrixLot(IsCompleteDocument_P: Boolean; ShowAllColours_P: Boolean)
    var
        BETFNPurchLineMatrixLot: Page "BET FN Purch Line Matrix Lot";
    begin
        BETFNCreateItem();

        BETFNPurchLineMatrixLot.SetPurchaseLine(Rec, IsCompleteDocument_P, ShowAllColours_P);
        BETFNPurchLineMatrixLot.RunModal();
    end;

    /// <summary>
    /// BETFNCancelSelectedLines.
    /// </summary>
    /// <param name="IsCancel_P">Boolean.</param>
    procedure BETFNCancelSelectedLines(IsCancel_P: Boolean)
    var
        CancelReasonCode_LT: Record "BET FN Cancel Reason";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ActivatingCancelQst: Label 'Activating Cancel for %1 line(s). Continue?', Comment = '%1';
        CancelledTxt: Label 'Canceled...';
        DeactivatingCancelQst: Label 'Deactivating Cancel for %1 line(s). Continue?', Comment = '%1';
    begin
        PurchLine_LT.Reset();
        CurrPage.SetSelectionFilter(PurchLine_LT);
        if PurchLine_LT.FindFirst() then begin
            PurchHeader_LT.Get(PurchLine_LT."Document Type", PurchLine_LT."Document No.");
            PurchHeader_LT.TestField(Status, PurchHeader_LT.Status::Open);

            if IsCancel_P then
                if not (Page.RunModal(Page::"BET FN Cancel Reason", CancelReasonCode_LT) = Action::LookupOK) then
                    exit;

            if IsCancel_P then begin
                if not ConfirmManagement.GetResponse(StrSubstNo(ActivatingCancelQst, PurchLine_LT.Count()), false) then
                    exit;
            end else
                if not ConfirmManagement.GetResponse(StrSubstNo(DeactivatingCancelQst, PurchLine_LT.Count()), false) then
                    exit;

            PurchLine_LT.FindSet(true);
            //BEDAV LT 20.04.15...
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(PurchLine_LT.Count(), CancelledTxt);
            //...BEDAV LT 20.04.15
            repeat
                DialogMgt_LC.UpdateDialog(50); //BEDAV LT 20.04.15
                if IsCancel_P then begin
                    PurchLine_LT.Validate("BET FN Canceled", true);
                    if PurchLine_LT."BET FN Canceled Quantity" > 0 then begin  //BEDAV LT 20.04.15
                        PurchLine_LT."BET FN Cancel Reason Code" := CancelReasonCode_LT.Code;
                        PurchLine_LT."BET FN Cancel User" := BETFNHelpersGeneral.ReturnUserId();
                    end;
                end else begin
                    PurchLine_LT.Validate("BET FN Canceled", false);
                    PurchLine_LT."BET FN Cancel Reason Code" := '';
                    PurchLine_LT."BET FN Cancel User" := '';
                end;

                PurchLine_LT.Modify();
            until PurchLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();  //BEDAV LT 20.04.15

            BETFNOnAfterCancelSelectedLines(PurchHeader_LT);
        end;
    end;

    procedure BETFNSetVendorColourVisible(VendorNo: Code[20])
    var
        Vendor: Record Vendor;
    begin
        // BEDAV USC 05.11.15...
        Vendor.SetLoadFields("BET FN Use Vendor Colours");

        if Vendor.Get(VendorNo) then
            BETFNShowVendorColours := Vendor."BET FN Use Vendor Colours";
        // ..BEDAV USC 05.11.15
    end;

    /// <summary>
    /// BETFNGetOrderLines.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure BETFNGetOrderLines(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchLinSel_LP: Page "BET FN Purchase Lines Selctn";
    begin
        Clear(PurchLinSel_LP);
        PurchLinSel_LP.SetValuesFromPurchaseOrderLine(PurchaseLine_PT);
        PurchLinSel_LP.LookupMode(true);
        PurchLinSel_LP.RunModal();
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

    [Obsolete('#25904 Pending removal - replaced by procedure BETFNOnCreateItemBeforeTestfields', '22.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBETFNCreateItemBeforeTestfields(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnCreateItemBeforeTestfields(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnAfterCancelSelectedLines(PurchaseHeader: Record "Purchase Header")
    begin
    end;
}
