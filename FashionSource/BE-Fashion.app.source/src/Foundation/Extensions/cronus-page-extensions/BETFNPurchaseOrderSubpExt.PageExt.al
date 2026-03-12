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
                Visible = false;
            }
            field("BET FN Vendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Item No.';
                Visible = CreateItemVisible;
                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
            field("BET FN Brand"; Rec."BET FN Brand")
            {
                ApplicationArea = All;
            }
            field("BET FN Item Category Code"; Rec."Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
            }
            field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Visible = false;
                Editable = true;
            }
        }

        addafter("Unit Price (LCY)")
        {

            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Gross Sales Profit Pctg"; Rec."BET FN Gross Sales Profit Pctg")
            {
                ApplicationArea = All;
            }
            field("BET FN Label Price LCY"; Rec."BET FN Label Price LCY")
            {
                ApplicationArea = All;
            }

        }

        addafter("Location Code")
        {
            field("BET FN Lot Code"; Rec."BET FN Lot Code")
            {
                ApplicationArea = All;
                Visible = LotFieldsVisible;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity"; Rec."BET FN Lot Quantity")
            {
                ApplicationArea = All;
                Visible = LotFieldsVisible;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity Base"; Rec."BET FN Lot Quantity Base")
            {
                ApplicationArea = All;
                Visible = LotFieldsVisible;
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        addafter("Job Line Disc. Amount (LCY)")
        {
            field("BET FN Advertised Quantity"; Rec."BET FN Advertised Quantity")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Sales Zone"; Rec."BET FN Sales Zone")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Campaign No"; Rec."BET FN Campaign No")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field("BET FN Posting Group"; Rec."Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Posting Group.';
                Visible = false;
                Editable = true;
            }
            field("BET FN Vendor Colour Code"; Rec."BET FN Vendor Colour Code")
            {
                ApplicationArea = All;
                Enabled = BETFNShowVendorColours;
            }
            field("BET FN Vendor Colour Desc"; Rec."BET FN Vendor Colour Desc")
            {
                ApplicationArea = All;
                Enabled = BETFNShowVendorColours;
            }
            field("BET FN Label Type"; Rec."BET FN Label Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum field to support extensibility';
                ObsoleteTag = '27.0';
            }
            field("BET FN Ident Nos Type Enum"; Rec."BET FN Ident Nos Type Enum")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Component Price LCY"; Rec."BET FN Component Price LCY")
            {
                ApplicationArea = All;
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
            }
            field("BET FN Cancel Date"; Rec."BET FN Cancel Date")
            {
                ApplicationArea = All;
                Visible = not UseCancelEntries;
                Editable = not UseCancelEntries;
                Enabled = not UseCancelEntries;
            }
            field("BET FN Canceled Quantity"; Rec."BET FN Canceled Quantity")
            {
                ApplicationArea = All;
                Visible = not UseCancelEntries;
                Editable = not UseCancelEntries;
                Enabled = not UseCancelEntries;
            }
            field("BET FN Cancel Reason Code"; Rec."BET FN Cancel Reason Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Canceled Amount LCY"; Rec."BET FN Canceled Amount LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Canceled Amount"; Rec."BET FN Canceled Amount")
            {
                ApplicationArea = All;
            }
            field("BET FN Qty. to Cancel"; Rec."BET FN Qty. to Cancel")
            {
                ApplicationArea = All;
                Visible = UseCancelEntries;
                Editable = UseCancelEntries;
                Enabled = UseCancelEntries;
                BlankZero = true;
            }
            field("BET FN Quantity Canceled"; Rec."BET FN Quantity Canceled")
            {
                ApplicationArea = All;
                Visible = UseCancelEntries;
                Enabled = UseCancelEntries;
                BlankZero = true;
            }
            field("BET FN Original Quantity"; Rec."BET FN Original Quantity")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }



        addafter("Expected Receipt Date")
        {
            field("BET FN Shipment Date Ex Work"; Rec."BET FN Shipment Date Ex Work")
            {
                ApplicationArea = All;
            }
        }

        addafter("Lead Time Calculation")
        {
            field("BET FN Component Providing D"; Rec."BET FN Component Providing D")
            {
                ApplicationArea = All;
                Editable = false;
            }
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
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNCallPurchaseLineMatrixLot(false, true);
                end;
            }
        }

        addafter("BET FN Item Fast Entry")
        {
            action("BET FN Create Item")
            {
                ApplicationArea = All;
                Caption = 'Create Item';
                ToolTip = 'Create Item from Purchase Line. Required fields are Vendor Item No., Item Category, Size Run, Colour, Season, Description, Unit Cost. Additional fields may also be required depending on setup and vendor settings';
                ShortcutKey = 'Alt+I';
                Image = NewItemNonStock;
                Visible = CreateItemVisible;
                Enabled = (Rec.Type = Rec.Type::Item) and (Rec."No." = '');
                trigger OnAction()
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNCreateItem();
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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                    BETFNLicenseCheckMgt.CheckLicense();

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
            action("BET FN Cancel Entries")
            {
                ApplicationArea = All;
                Caption = 'Cancel Entries';
                ToolTip = 'Cancel Entries';
                Image = CancelledEntries;
                Visible = UseCancelEntries;
                Enabled = UseCancelEntries;
                RunObject = page "BET FN Purchase Cancel Entries";
                RunPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("Document No."),
                              "Document Line No." = field("Line No.");
                RunPageMode = View;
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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                    BETFNLicenseCheckMgt.CheckLicense();

                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecRef_LRR, false);
                end;
            }
        }

        addlast("F&unctions")
        {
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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                var
                    PurchaseLine: Record "Purchase Line";
                    BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    PurchaseLine.Reset();
                    CurrPage.SetSelectionFilter(PurchaseLine);

                    BETFNPurchaseLineFunctions.BETFNCancelSelectedLines(PurchaseLine, true);

                end;
            }
            action("BET FN Deactivate Cancel")
            {
                ApplicationArea = All;
                Caption = 'Deactivate cancel';
                ToolTip = 'Deactivate cancel';
                Image = Stop;

                trigger OnAction()
                var
                    PurchaseLine: Record "Purchase Line";
                    BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    PurchaseLine.Reset();
                    CurrPage.SetSelectionFilter(PurchaseLine);

                    BETFNPurchaseLineFunctions.BETFNCancelSelectedLines(PurchaseLine, false);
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

    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        SourceRef: RecordRef;
        BETFNShowVendorColours: Boolean;
        UseCancelEntries: Boolean;
        CreateItemVisible: Boolean;
        LotFieldsVisible: Boolean;

    trigger OnOpenPage()
    var
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        UseCancelEntries := BETFNFeatureKeyMgt.IsCancelEntryEnabled();
        BETFNPurchaseLineFunctions.CheckCreateItemVisibility(CreateItemVisible);
        LotFieldsVisible := BETFNFashionCheckMgt.GetLotVisibility(Page::"Purchase Order Subform");
    end;

    /// <summary>
    /// BETFNCreateItem.
    /// </summary>
    procedure BETFNCreateItem()
    var
        Item: Record Item;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        ConfirmManagement: Codeunit "Confirm Management";
        CreateItemCardQst: Label 'Create new item?';
    begin
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension        
        CurrPage.SaveRecord();
        if (Rec.Type <> Rec.Type::Item) then
            exit;
        if (Rec."No." <> '') then
            Item.Get(Rec."No.")
        else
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
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension        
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
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
        if not BETFNFashionDocSrcTabs.Get(Database::"Purchase Line") then begin
            MyNotification.Message := StrSubstNo(ExternalDocumentErrorLbl, PurchaseLine.TableCaption);
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end
        else begin
            SourceRef.GetTable(Rec);
            BETFNFashionDocumentMgt.CreateDocumentFromCamera(SourceRef);
        end;
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension        
    end;

    /// <summary>
    /// BETFNCallPurchaseLineMatrix.
    /// </summary>
    procedure BETFNCallPurchaseLineMatrix()
    var
        Vendor: Record Vendor;
        BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
    begin
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
        Vendor.Get(Rec."Buy-from Vendor No.");
        BETFNPurchLnMatrixMgt.SetVendorColours(Vendor."BET FN Use Vendor Colours");

        BETFNCreateItem();

        BETFNPurchLnMatrixMgt.MatrixOpenPrefacing(Rec);

        CurrPage.Update();
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension        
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
        Rec."BET FN Statistic Colour Code" := '';
        Rec."BET FN Colour Description" := '';
        Rec."BET FN GTIN Code" := '';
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
    /// <param name="IsCancel">Boolean.</param>
    [Obsolete('#38921 Pending removal- Moved. Use BETFNCancelSelectedLines in CU "BET FN Purchase Line Functions" instead', '26.3')]
    procedure BETFNCancelSelectedLines(IsCancel: Boolean)
    var
        BETFNCancelReason: Record "BET FN Cancel Reason";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ActivatingCancelQst: Label 'Activating Cancel for %1 line(s). Continue?', Comment = '%1';
        CancelledTxt: Label 'Canceled...';
        DeactivatingCancelQst: Label 'Deactivating Cancel for %1 line(s). Continue?', Comment = '%1';
        PurchaseLineCount: Integer;
    begin
        PurchaseLine.Reset();
        CurrPage.SetSelectionFilter(PurchaseLine);
        PurchaseLineCount := PurchaseLine.Count();
        if PurchaseLine.FindFirst() then begin
            PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
            PurchaseHeader.TestField(Status, PurchaseHeader.Status::Open);

            if IsCancel then begin
                if not (Page.RunModal(Page::"BET FN Cancel Reason", BETFNCancelReason) = Action::LookupOK) then
                    exit;

                if not ConfirmManagement.GetResponse(StrSubstNo(ActivatingCancelQst, PurchaseLineCount), false) then
                    exit;
            end else begin
                if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                    if not (Page.RunModal(Page::"BET FN Cancel Reason", BETFNCancelReason) = Action::LookupOK) then
                        exit;

                if not ConfirmManagement.GetResponse(StrSubstNo(DeactivatingCancelQst, PurchaseLineCount), false) then
                    exit;
            end;

            PurchaseLine.FindSet(true);
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(PurchaseLineCount, CancelledTxt);
            repeat
                BETFNDialogMgt.UpdateDialog(50);
                PurchaseLine2 := PurchaseLine;

                if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                    PurchaseLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;

                if IsCancel then begin
                    PurchaseLine2.Validate("BET FN Canceled", true);
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        if PurchaseLine2."BET FN Canceled Quantity" > 0 then
                            PurchaseLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;
                end else begin
                    PurchaseLine2.Validate("BET FN Canceled", false);
                    PurchaseLine2."BET FN Cancel Reason Code" := '';
                end;

                PurchaseLine2.Modify();
            until PurchaseLine.Next() = 0;
            BETFNDialogMgt.CloseDialog();

#pragma warning disable AL0432
            BETFNOnAfterCancelSelectedLines(PurchaseHeader);
#pragma warning restore AL0432
        end;
    end;

    procedure BETFNSetVendorColourVisible(VendorNo: Code[20])
    var
        Vendor: Record Vendor;
    begin
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension        
        Vendor.SetLoadFields("BET FN Use Vendor Colours");

        if Vendor.Get(VendorNo) then
            BETFNShowVendorColours := Vendor."BET FN Use Vendor Colours";
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension            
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
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt1: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt1.CheckLicense();
    end;

    [Obsolete('#37315 Pending removal - Remove Use OnBeforeTestPurchLineFields in CU "BET FN Create Items From Order" instead', '27.3')]
    [IntegrationEvent(false, false)]
    local procedure BETFNOnCreateItemBeforeTestfields(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#38921 Pending removal - Moved. Use BETFNOnAfterCancelSelectedLines in CU "BET FN Purchase Line Functions" instead', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure BETFNOnAfterCancelSelectedLines(PurchaseHeader: Record "Purchase Header")
    begin
    end;
}
