/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
codeunit 5079245 "BET FN Label Print Job Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Label Print Job Header" = rimd,
                      tabledata "BET FN Label Print Job Line" = rim,
                      tabledata "BET FN Label Print Job Trkg Ln" = ri,
                      tabledata "BET FN Label Prt Job Item Fltr" = r,
                      tabledata "BET FN Label Type" = r,
                      tabledata "BET FN Mob Storemanager Setup" = r,
                      tabledata "BET FN Posted Price Mgt Header" = r,
                      tabledata "BET FN Price Mgt Detail Line" = r,
                      tabledata "BET FN Price Mgt Header" = r,
                      tabledata "BET FN Price Notif. Entry" = rm,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Customer Price Group" = r,
                      tabledata "Item" = r,
                      tabledata "Item Entry Relation" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Posted Whse. Receipt Line" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Reservation Entry" = r,
                      tabledata "Sales Line" = rd,
                      tabledata "User Setup" = r,
                      tabledata "Warehouse Receipt Line" = r,
                      tabledata "Warehouse Shipment Line" = r;

    // Calls

    procedure CreateLabelPrintJobFromPurchaseOrder(var PurchaseHeader_PT: Record "Purchase Header"; HideDialog_P: Boolean; Release_P: Boolean; Print_P: Boolean; OpenCard_P: Boolean)
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        TempLabelPrintJobHeader_LTT: Record "BET FN Label Print Job Header" temporary;
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        PurchaseLine_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        IsHandled_L: Boolean;
        OpenCard_L: Boolean;
        Print_L: Boolean;
        Release_L: Boolean;
        CurrencyCode_L: Code[10];
        LabelTypeCode_L: Code[10];
        LocationCode_L: Code[10];
        xLabelPrintJobNo_L: Code[20];
        LabelPrice_L: Decimal;
        Quantity_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        CreatePrintJobLbl: Label 'Create label print jobs:';
        NothingToCreateMsg: Label 'There is nothing to create.';
        PurchOrdLbl: Label 'Purchase Order';
        PrinterName_L: Text;
    begin
        SetParameters(HideDialog_L, HideDialog_P, Release_L, Release_P, Print_L, Print_P, OpenCard_L, OpenCard_P, IsHandled_L);
        OnBeforeCreateLabelPrintJobFromPurchaseOrder(PurchaseHeader_PT, HideDialog_L, Release_L, Print_L, OpenCard_L, IsHandled_L);
        if IsHandled_L then
            exit;

        if not ConfirmDialog(HideDialog_L, PurchOrdLbl, PurchaseHeader_PT."No.") then
            exit;

        TempLabelPrintJobHeader_LTT.Reset();
        TempLabelPrintJobHeader_LTT.DeleteAll();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("No.", '<>%1', '');
        PurchaseLine_LT.SetFilter("Variant Code", '<>%1', '');
        PurchaseLine_LT.SetFilter(Quantity, '>0');
        IsHandled_L := false;
        OnBeforeFindSetPurchaseLines(PurchaseHeader_PT, PurchaseLine_LT, IsHandled_L);
        if IsHandled_L then
            exit;
        if PurchaseLine_LT.FindSet(true) then begin
            if not HideDialog_L then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(PurchaseLine_LT.Count(), CreatePrintJobLbl);
            end;
            SetLocationCode(LocationCode_L, PurchaseHeader_PT."Location Code");
            CurrencyCode_L := PurchaseHeader_PT."Currency Code";

            repeat
                // Pro Etikettentyp ein Etikettendruckauftrag
                xLabelPrintJobNo_L := LabelPrintJobHeader_LT."No.";

                if CreateNewLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT, LabelTypeCode_L, PurchaseLine_LT."BET FN Label Type") then begin
                    OnBeforeCreateLabelPrintJobHeaderFromPurchaseOrder(PurchaseHeader_PT, PurchaseLine_LT, LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L);
                    CreateLabelPrintJobHeader(LabelPrintJobHeader_LT, Database::"Purchase Header", PurchaseHeader_PT."Document Type".AsInteger(), PurchaseHeader_PT."No.", LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L,
                                              0, '', 0D);

                    CreateTempLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT);
                end;

                if xLabelPrintJobNo_L <> LabelPrintJobHeader_LT."No." then
                    NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_LT);

                Quantity_L := PurchaseLine_LT.Quantity;
                UnitPrice_L := PurchaseLine_LT."BET FN Gross Sales Price LCY";
                LabelPrice_L := PurchaseLine_LT."BET FN Label Price LCY";
                OnBeforeCreateLabelPrintJobLineFromPurchaseOrder(PurchaseHeader_PT, PurchaseLine_LT, CurrencyCode_L, Quantity_L, UnitPrice_L, LabelPrice_L);
                CreateLabelPrintJobLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, NextLineNo_L, Database::"Purchase Line", PurchaseLine_LT."Document Type".AsInteger(), PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.", 0,
                                        PurchaseLine_LT."No.", PurchaseLine_LT."Variant Code", CopyStr(PurchaseLine_LT."BET FN GTIN Code", 1, 20), Quantity_L, LabelPrintJobHeader_LT."Location Code", '', '', UnitPrice_L, LabelPrice_L,
                                        CurrencyCode_L);

                SetTrackingFromReservationEntry(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, Database::"Purchase Line", PurchaseLine_LT."Document Type".AsInteger(), PurchaseLine_LT."Document No.",
                                                PurchaseLine_LT."Line No.", PurchaseLine_LT."No.", PurchaseLine_LT."Variant Code", PurchaseLine_LT."Location Code", true);

                if not HideDialog_L then
                    DialogMgt_LC.UpdateDialog(0);
            until PurchaseLine_LT.Next() = 0;
            if not HideDialog_L then
                DialogMgt_LC.CloseDialog();
        end else begin
            if not HideDialog_L then
                Message(NothingToCreateMsg);
            exit;
        end;

        ReleaseAndPrintLabelPrintJobs(TempLabelPrintJobHeader_LTT, HideDialog_L, Release_L, Print_L);
        OpenLabelPrintJobs(TempLabelPrintJobHeader_LTT, OpenCard_L);
    end;


    procedure CreateLabelPrintJobFromWarehouseReceipt(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; HideDialog_P: Boolean; Release_P: Boolean; Print_P: Boolean; OpenCard_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        TempLabelPrintJobHeader_LTT: Record "BET FN Label Print Job Header" temporary;
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        Item_LT: Record Item;
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        HideDialog_L: Boolean;
        IsHandled_L: Boolean;
        OpenCard_L: Boolean;
        Print_L: Boolean;
        Release_L: Boolean;
        CurrencyCode_L: Code[10];
        LabelTypeCode_L: Code[10];
        LocationCode_L: Code[10];
        xLabelPrintJobNo_L: Code[20];
        LabelPrice_L: Decimal;
        Quantity_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        CreatePrintjobLbl: Label 'Create label print jobs:';
        NothingToCreateLbl: Label 'There is nothing to create.';
        WhseRecLbl: Label 'Warehouse Receipt';
        PrinterName_L: Text;
    begin
        SetParameters(HideDialog_L, HideDialog_P, Release_L, Release_P, Print_L, Print_P, OpenCard_L, OpenCard_P, IsHandled_L);
        OnBeforeCreateLabelPrintJobFromWarehouseReceipt(WarehouseReceiptHeader_PT, HideDialog_L, Release_L, Print_L, OpenCard_L, IsHandled_L);
        if IsHandled_L then
            exit;

        if not ConfirmDialog(HideDialog_L, WhseRecLbl, WarehouseReceiptHeader_PT."No.") then
            exit;

        TempLabelPrintJobHeader_LTT.Reset();
        TempLabelPrintJobHeader_LTT.DeleteAll();

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_PT."No.");
        if WarehouseReceiptLine_LT.FindSet(true) then begin
            if not HideDialog_L then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(WarehouseReceiptLine_LT.Count(), CreatePrintjobLbl);
            end;
            SetLocationCode(LocationCode_L, WarehouseReceiptHeader_PT."Location Code");
            CurrencyCode_L := WarehouseReceiptHeader_PT."BET FN Currency Code";

            repeat
                // Pro Etikettentyp ein Etikettendruckauftrag
                xLabelPrintJobNo_L := LabelPrintJobHeader_LT."No.";
                Item_LT.Get(WarehouseReceiptLine_LT."Item No.");
                if CreateNewLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT, LabelTypeCode_L, Item_LT."BET FN Label Type") then begin
                    OnBeforeCreateLabelPrintJobHeaderFromWarehouseReceipt(WarehouseReceiptHeader_PT, WarehouseReceiptLine_LT, LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L);
                    CreateLabelPrintJobHeader(LabelPrintJobHeader_LT, Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader_PT."No.", LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L, 0, '', 0D);

                    CreateTempLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT);
                end;

                if xLabelPrintJobNo_L <> LabelPrintJobHeader_LT."No." then
                    NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_LT);

                Quantity_L := WarehouseReceiptLine_LT."Qty. Outstanding";
                if (WarehouseReceiptLine_LT."Source Document" in [WarehouseReceiptLine_LT."Source Document"::"Purchase Order", WarehouseReceiptLine_LT."Source Document"::"BET FN Advice"]) then begin
                    PurchaseLine_LT.Get(PurchaseLine_LT."Document Type"::Order, WarehouseReceiptLine_LT."BET FN Order No", WarehouseReceiptLine_LT."BET FN Order Line No");
                    UnitPrice_L := PurchaseLine_LT."BET FN Gross Sales Price LCY";
                    LabelPrice_L := PurchaseLine_LT."BET FN Label Price LCY";
                end else begin
                    FashionSetup_LT.Get();
                    if FashionSetup_LT."Retail Price Group" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Retail Price Group"));
                    GetSalesPrice(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, WarehouseReceiptLine_LT."Item No.", WarehouseReceiptLine_LT."Variant Code", UnitPrice_L, LabelPrice_L,
                                  WarehouseReceiptLine_LT."Unit of Measure Code", 1, FashionSetup_LT."Retail Price Group", WarehouseReceiptHeader_PT."Posting Date", WarehouseReceiptHeader_PT."BET FN Currency Code");
                end;

                OnBeforeCreateLabelPrintJobLineFromWarehouseReceipt(WarehouseReceiptHeader_PT, WarehouseReceiptLine_LT, CurrencyCode_L, Quantity_L, UnitPrice_L, LabelPrice_L);
                CreateLabelPrintJobLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, NextLineNo_L, Database::"Warehouse Receipt Line", 0, WarehouseReceiptLine_LT."No.", WarehouseReceiptLine_LT."Line No.", 0,
                                        WarehouseReceiptLine_LT."Item No.", WarehouseReceiptLine_LT."Variant Code", CopyStr(WarehouseReceiptLine_LT."BET FN GTIN Code", 1, 20), Quantity_L, LabelPrintJobHeader_LT."Location Code",
                                        WarehouseReceiptLine_LT."Zone Code", WarehouseReceiptLine_LT."Bin Code", UnitPrice_L, LabelPrice_L, CurrencyCode_L);

                SetTrackingFromReservationEntry(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, WarehouseReceiptLine_LT."Source Type", WarehouseReceiptLine_LT."Source Subtype", WarehouseReceiptLine_LT."Source No.",
                                                WarehouseReceiptLine_LT."Source Line No.", WarehouseReceiptLine_LT."Item No.", WarehouseReceiptLine_LT."Variant Code", WarehouseReceiptLine_LT."Location Code", true);

                if not HideDialog_L then
                    DialogMgt_LC.UpdateDialog(0);
            until WarehouseReceiptLine_LT.Next() = 0;
            if not HideDialog_L then
                DialogMgt_LC.CloseDialog();
        end else begin
            if not HideDialog_L then
                Message(NothingToCreateLbl);
            exit;
        end;

        ReleaseAndPrintLabelPrintJobs(TempLabelPrintJobHeader_LTT, HideDialog_L, Release_L, Print_L);
        OpenLabelPrintJobs(TempLabelPrintJobHeader_LTT, OpenCard_L);
    end;


    procedure CreateLabelPrintJobFromPostedWarehouseReceipt(var PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; HideDialog_P: Boolean; Release_P: Boolean; Print_P: Boolean; OpenCard_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        TempLabelPrintJobHeader_LTT: Record "BET FN Label Print Job Header" temporary;
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        Item_LT: Record Item;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseLine_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        HideDialog_L: Boolean;
        IsHandled_L: Boolean;
        OpenCard_L: Boolean;
        Print_L: Boolean;
        Release_L: Boolean;
        CurrencyCode_L: Code[10];
        LabelTypeCode_L: Code[10];
        LocationCode_L: Code[10];
        xLabelPrintJobNo_L: Code[20];
        LabelPrice_L: Decimal;
        Quantity_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        CreatePrintjobLbl: Label 'Create label print jobs:';
        NothingToCreateLbl: Label 'There is nothing to create.';
        PstWhseRecLbl: Label 'Posted Warehouse Receipt';
        PrinterName_L: Text;
    begin
        SetParameters(HideDialog_L, HideDialog_P, Release_L, Release_P, Print_L, Print_P, OpenCard_L, OpenCard_P, IsHandled_L);
        OnBeforeCreateLabelPrintJobFromPostedWarehouseReceipt(PostedWhseReceiptHeader_PT, HideDialog_L, Release_L, Print_L, OpenCard_L, IsHandled_L);
        if IsHandled_L then
            exit;

        if not ConfirmDialog(HideDialog_L, PstWhseRecLbl, PostedWhseReceiptHeader_PT."No.") then
            exit;

        TempLabelPrintJobHeader_LTT.Reset();
        TempLabelPrintJobHeader_LTT.DeleteAll();

        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_PT."No.");
        if PostedWhseReceiptLine_LT.FindSet(true) then begin
            if not HideDialog_L then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(PostedWhseReceiptLine_LT.Count(), CreatePrintjobLbl);
            end;
            SetLocationCode(LocationCode_L, PostedWhseReceiptHeader_PT."Location Code");
            CurrencyCode_L := PostedWhseReceiptHeader_PT."BET FN Currency Code";

            repeat
                // Pro Etikettentyp ein Etikettendruckauftrag
                xLabelPrintJobNo_L := LabelPrintJobHeader_LT."No.";
                Item_LT.Get(PostedWhseReceiptLine_LT."Item No.");
                if CreateNewLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT, LabelTypeCode_L, Item_LT."BET FN Label Type") then begin
                    OnBeforeCreateLabelPrintJobHeaderFromPostedWarehouseReceipt(PostedWhseReceiptHeader_PT, PostedWhseReceiptLine_LT, LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L);
                    CreateLabelPrintJobHeader(LabelPrintJobHeader_LT, Database::"Posted Whse. Receipt Header", 0, PostedWhseReceiptHeader_PT."No.", LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L, 0, '', 0D);

                    CreateTempLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT);
                end;

                if xLabelPrintJobNo_L <> LabelPrintJobHeader_LT."No." then
                    NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_LT);

                Quantity_L := PostedWhseReceiptLine_LT.Quantity;
                if (PostedWhseReceiptLine_LT."Source Document" in [PostedWhseReceiptLine_LT."Source Document"::"Purchase Order", PostedWhseReceiptLine_LT."Source Document"::"BET FN Advice"]) then begin
                    PurchaseLine_LT.Get(PurchaseLine_LT."Document Type"::Order, PostedWhseReceiptLine_LT."BET FN Order No", PostedWhseReceiptLine_LT."BET FN Order Line No");
                    UnitPrice_L := PurchaseLine_LT."BET FN Gross Sales Price LCY";
                    LabelPrice_L := PurchaseLine_LT."BET FN Label Price LCY";
                end else begin
                    FashionSetup_LT.Get();
                    if FashionSetup_LT."Retail Price Group" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Retail Price Group"));
                    GetSalesPrice(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, PostedWhseReceiptLine_LT."Item No.", PostedWhseReceiptLine_LT."Variant Code", UnitPrice_L, LabelPrice_L,
                                  PostedWhseReceiptLine_LT."Unit of Measure Code", 1, FashionSetup_LT."Retail Price Group", PostedWhseReceiptHeader_PT."Posting Date", PostedWhseReceiptHeader_PT."BET FN Currency Code");
                end;

                OnBeforeCreateLabelPrintJobLineFromPostedWarehouseReceipt(PostedWhseReceiptHeader_PT, PostedWhseReceiptLine_LT, CurrencyCode_L, Quantity_L, UnitPrice_L, LabelPrice_L);
                CreateLabelPrintJobLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, NextLineNo_L, Database::"Posted Whse. Receipt Line", 0, PostedWhseReceiptLine_LT."No.", PostedWhseReceiptLine_LT."Line No.", 0,
                                        PostedWhseReceiptLine_LT."Item No.", PostedWhseReceiptLine_LT."Variant Code", CopyStr(PostedWhseReceiptLine_LT."BET FN GTIN Code", 1, 20), Quantity_L, LabelPrintJobHeader_LT."Location Code",
                                        PostedWhseReceiptLine_LT."Zone Code", PostedWhseReceiptLine_LT."Bin Code", UnitPrice_L, LabelPrice_L, CurrencyCode_L);

                case PostedWhseReceiptLine_LT."Posted Source Document" of
                    PostedWhseReceiptLine_LT."Posted Source Document"::"Posted Receipt":
                        SetTrackingFromItemEntryRelation(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, Database::"Purch. Rcpt. Line", 0, PostedWhseReceiptLine_LT."Posted Source No.", PostedWhseReceiptLine_LT."Source Line No.");
                    PostedWhseReceiptLine_LT."Posted Source Document"::"Posted Return Receipt":
                        SetTrackingFromItemEntryRelation(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, Database::"Return Receipt Line", 0, PostedWhseReceiptLine_LT."Posted Source No.",
                                                         PostedWhseReceiptLine_LT."Source Line No.");
                    PostedWhseReceiptLine_LT."Posted Source Document"::"Posted Transfer Receipt":
                        SetTrackingFromItemEntryRelation(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, Database::"Transfer Receipt Line", 0, PostedWhseReceiptLine_LT."Posted Source No.",
                                                         PostedWhseReceiptLine_LT."Source Line No.")
                end;

                if not HideDialog_L then
                    DialogMgt_LC.UpdateDialog(0);
            until PostedWhseReceiptLine_LT.Next() = 0;
            if not HideDialog_L then
                DialogMgt_LC.CloseDialog();
        end else begin
            if not HideDialog_L then
                Message(NothingToCreateLbl);
            exit;
        end;

        ReleaseAndPrintLabelPrintJobs(TempLabelPrintJobHeader_LTT, HideDialog_L, Release_L, Print_L);
        OpenLabelPrintJobs(TempLabelPrintJobHeader_LTT, OpenCard_L);
    end;


    procedure CreateLabelPrintJobFromSalesOrder(var SalesHeader_PT: Record "Sales Header"; HideDialog_P: Boolean; Release_P: Boolean; Print_P: Boolean; OpenCard_P: Boolean)
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        TempLabelPrintJobHeader_LTT: Record "BET FN Label Print Job Header" temporary;
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        IsHandled_L: Boolean;
        OpenCard_L: Boolean;
        Print_L: Boolean;
        Release_L: Boolean;
        CurrencyCode_L: Code[10];
        LabelTypeCode_L: Code[10];
        LocationCode_L: Code[10];
        xLabelPrintJobNo_L: Code[20];
        LabelPrice_L: Decimal;
        Quantity_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        CreatePrintjobLbl: Label 'Create label print jobs:';
        NothingToCreateLbl: Label 'There is nothing to create.';
        ReturnOrderLbl: Label 'Return Order';
        SalesOrderLbl: Label 'Sales Order';
        PrinterName_L: Text;
    begin
        SetParameters(HideDialog_L, HideDialog_P, Release_L, Release_P, Print_L, Print_P, OpenCard_L, OpenCard_P, IsHandled_L);
        OnBeforeCreateLabelPrintJobFromSalesOrder(SalesHeader_PT, HideDialog_L, Release_L, Print_L, OpenCard_L, IsHandled_L);
        if IsHandled_L then
            exit;

        if SalesHeader_PT."Document Type" = "Sales Document Type"::"Return Order" then begin
            if not ConfirmDialog(HideDialog_L, ReturnOrderLbl, SalesHeader_PT."No.") then
                exit;
        end else
            if not ConfirmDialog(HideDialog_L, SalesOrderLbl, SalesHeader_PT."No.") then
                exit;

        TempLabelPrintJobHeader_LTT.Reset();
        TempLabelPrintJobHeader_LTT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("No.", '<>%1', '');
        SalesLine_LT.SetFilter("Variant Code", '<>%1', '');
        if SalesLine_LT.FindSet(true) then begin
            if not HideDialog_L then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(SalesLine_LT.Count(), CreatePrintjobLbl);
            end;
            SetLocationCode(LocationCode_L, SalesHeader_PT."Location Code");
            CurrencyCode_L := SalesHeader_PT."Currency Code";

            repeat
                // Pro Etikettentyp ein Etikettendruckauftrag
                xLabelPrintJobNo_L := LabelPrintJobHeader_LT."No.";
                Item_LT.Get(SalesLine_LT."No.");

                if CreateNewLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT, LabelTypeCode_L, Item_LT."BET FN Label Type") then begin
                    OnBeforeCreateLabelPrintJobHeaderFromSalesOrder(SalesHeader_PT, SalesLine_LT, LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L);
                    CreateLabelPrintJobHeader(LabelPrintJobHeader_LT, Database::"Sales Header", SalesHeader_PT."Document Type".AsInteger(), SalesHeader_PT."No.", LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L,
                                              0, '', 0D);

                    CreateTempLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT);
                end;

                if xLabelPrintJobNo_L <> LabelPrintJobHeader_LT."No." then
                    NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_LT);

                Quantity_L := SalesLine_LT.Quantity;
                UnitPrice_L := SalesLine_LT."Unit Price";
                LabelPrice_L := SalesLine_LT."BET FN Label Price LCY";
                OnBeforeCreateLabelPrintJobLineFromSalesOrder(SalesHeader_PT, SalesLine_LT, CurrencyCode_L, Quantity_L, UnitPrice_L, LabelPrice_L);
                CreateLabelPrintJobLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, NextLineNo_L, Database::"Sales Line", SalesLine_LT."Document Type".AsInteger(), SalesLine_LT."Document No.", SalesLine_LT."Line No.", 0,
                                        SalesLine_LT."No.", SalesLine_LT."Variant Code", CopyStr(SalesLine_LT."BET FN GTIN Code", 1, 20), Quantity_L, LabelPrintJobHeader_LT."Location Code", '', '', UnitPrice_L, LabelPrice_L,
                                        CurrencyCode_L);

                SetTrackingFromReservationEntry(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, Database::"Sales Line", SalesLine_LT."Document Type".AsInteger(), SalesLine_LT."Document No.", SalesLine_LT."Line No.",
                                                SalesLine_LT."No.", SalesLine_LT."Variant Code", SalesLine_LT."Location Code", false);

                if not HideDialog_L then
                    DialogMgt_LC.UpdateDialog(0);
            until SalesLine_LT.Next() = 0;
            if not HideDialog_L then
                DialogMgt_LC.CloseDialog();
        end else begin
            if not HideDialog_L then
                Message(NothingToCreateLbl);
            exit;
        end;

        ReleaseAndPrintLabelPrintJobs(TempLabelPrintJobHeader_LTT, HideDialog_L, Release_L, Print_L);
        OpenLabelPrintJobs(TempLabelPrintJobHeader_LTT, OpenCard_L);
    end;


    procedure CreateLabelPrintJobFromWarehouseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; HideDialog_P: Boolean; Release_P: Boolean; Print_P: Boolean; OpenCard_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        TempLabelPrintJobHeader_LTT: Record "BET FN Label Print Job Header" temporary;
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        HideDialog_L: Boolean;
        IsHandled_L: Boolean;
        OpenCard_L: Boolean;
        Print_L: Boolean;
        Release_L: Boolean;
        CurrencyCode_L: Code[10];
        LabelTypeCode_L: Code[10];
        LocationCode_L: Code[10];
        xLabelPrintJobNo_L: Code[20];
        LabelPrice_L: Decimal;
        Quantity_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        CreatePrintjobLbl: Label 'Create label print jobs:';
        NothingToCreateLbl: Label 'There is nothing to create.';
        WhseShipLabelLbl: Label 'Warehouse Shipment:';
        PrinterName_L: Text;
    begin
        SetParameters(HideDialog_L, HideDialog_P, Release_L, Release_P, Print_L, Print_P, OpenCard_L, OpenCard_P, IsHandled_L);
        OnBeforeCreateLabelPrintJobFromWarehouseShipment(WarehouseShipmentHeader_PT, HideDialog_L, Release_L, Print_L, OpenCard_L, IsHandled_L);
        if IsHandled_L then
            exit;

        if not ConfirmDialog(HideDialog_L, WhseShipLabelLbl, WarehouseShipmentHeader_PT."No.") then
            exit;

        TempLabelPrintJobHeader_LTT.Reset();
        TempLabelPrintJobHeader_LTT.DeleteAll();

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        if WarehouseShipmentLine_LT.FindSet(true) then begin
            if not HideDialog_L then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(WarehouseShipmentLine_LT.Count(), CreatePrintjobLbl);
            end;
            SetLocationCode(LocationCode_L, WarehouseShipmentHeader_PT."Location Code");
            CurrencyCode_L := WarehouseShipmentHeader_PT."BET FN Currency Code";

            repeat
                // Pro Etikettentyp ein Etikettendruckauftrag
                xLabelPrintJobNo_L := LabelPrintJobHeader_LT."No.";
                Item_LT.Get(WarehouseShipmentLine_LT."Item No.");
                if CreateNewLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT, LabelTypeCode_L, Item_LT."BET FN Label Type") then begin
                    OnBeforeCreateLabelPrintJobHeaderFromWarehouseShipment(WarehouseShipmentHeader_PT, WarehouseShipmentLine_LT, LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L);
                    CreateLabelPrintJobHeader(LabelPrintJobHeader_LT, Database::"Warehouse Shipment Header", 0, WarehouseShipmentHeader_PT."No.", LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L, 0, '', 0D);

                    CreateTempLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT);
                end;

                if xLabelPrintJobNo_L <> LabelPrintJobHeader_LT."No." then
                    NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_LT);

                Quantity_L := WarehouseShipmentLine_LT."Qty. Outstanding";
                if WarehouseShipmentLine_LT."Source Document" = WarehouseShipmentLine_LT."Source Document"::"Sales Order" then begin
                    SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, WarehouseShipmentLine_LT."Source No.", WarehouseShipmentLine_LT."Source Line No.");
                    UnitPrice_L := SalesLine_LT."Unit Price";
                    LabelPrice_L := SalesLine_LT."BET FN Label Price LCY";
                end else begin
                    FashionSetup_LT.Get();
                    if FashionSetup_LT."Retail Price Group" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Retail Price Group"));
                    GetSalesPrice(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, WarehouseShipmentLine_LT."Item No.", WarehouseShipmentLine_LT."Variant Code", UnitPrice_L, LabelPrice_L,
                                  WarehouseShipmentLine_LT."Unit of Measure Code", 1, FashionSetup_LT."Retail Price Group", WarehouseShipmentHeader_PT."Posting Date", WarehouseShipmentHeader_PT."BET FN Currency Code");
                end;

                OnBeforeCreateLabelPrintJobLineFromWarehouseShipment(WarehouseShipmentHeader_PT, WarehouseShipmentLine_LT, CurrencyCode_L, Quantity_L, UnitPrice_L, LabelPrice_L);
                CreateLabelPrintJobLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, NextLineNo_L, Database::"Warehouse Shipment Line", 0, WarehouseShipmentLine_LT."No.", WarehouseShipmentLine_LT."Line No.", 0,
                                        WarehouseShipmentLine_LT."Item No.", WarehouseShipmentLine_LT."Variant Code", CopyStr(WarehouseShipmentLine_LT."BET FN GTIN Code", 1, 20), Quantity_L, LabelPrintJobHeader_LT."Location Code",
                                        WarehouseShipmentLine_LT."Zone Code", WarehouseShipmentLine_LT."Bin Code", UnitPrice_L, LabelPrice_L, CurrencyCode_L);

                SetTrackingFromReservationEntry(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, WarehouseShipmentLine_LT."Source Type", WarehouseShipmentLine_LT."Source Subtype", WarehouseShipmentLine_LT."Source No.",
                                                WarehouseShipmentLine_LT."Source Line No.", WarehouseShipmentLine_LT."Item No.", WarehouseShipmentLine_LT."Variant Code", WarehouseShipmentLine_LT."Location Code", false);

                if not HideDialog_L then
                    DialogMgt_LC.UpdateDialog(0);
            until WarehouseShipmentLine_LT.Next() = 0;
            if not HideDialog_L then
                DialogMgt_LC.CloseDialog();
        end else begin
            if not HideDialog_L then
                Message(NothingToCreateLbl);
            exit;
        end;

        ReleaseAndPrintLabelPrintJobs(TempLabelPrintJobHeader_LTT, HideDialog_L, Release_L, Print_L);
        OpenLabelPrintJobs(TempLabelPrintJobHeader_LTT, OpenCard_L);
    end;


    procedure CreateLabelPrintJobFromPriceManagement(var PriceManagement_PT: Record "BET FN Price Mgt Header"; HideDialog_P: Boolean; Release_P: Boolean; Print_P: Boolean; OpenCard_P: Boolean)
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        TempLabelPrintJobHeader_LTT: Record "BET FN Label Print Job Header" temporary;
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        PriceManagementDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        LabelPrintJobInventory_LQ: Query "BET FN Label Print Job Invt";
        LabelPrintJobBinContent_LQ: Query "BET FN Label Prt Job Bin Ctnt";
        HideDialog_L: Boolean;
        IsHandled_L: Boolean;
        OpenCard_L: Boolean;
        Print_L: Boolean;
        Release_L: Boolean;
        CurrencyCode_L: Code[10];
        LabelTypeCode_L: Code[10];
        LocationCode_L: Code[10];
        xLabelPrintJobNo_L: Code[20];
        LabelPrice_L: Decimal;
        Quantity_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        CreatePrintjobLbl: Label 'Create label print jobs:';
        NothingToCreateLbl: Label 'There is nothing to create.';
        PriceMgtLbl: Label 'Price Management';
        PrinterName_L: Text;
    begin
        SetParameters(HideDialog_L, HideDialog_P, Release_L, Release_P, Print_L, Print_P, OpenCard_L, OpenCard_P, IsHandled_L);
        OnBeforeCreateLabelPrintJobFromPriceManagement(PriceManagement_PT, HideDialog_L, Release_L, Print_L, OpenCard_L, IsHandled_L);
        if IsHandled_L then
            exit;

        if not ConfirmDialog(HideDialog_L, PriceMgtLbl, PriceManagement_PT."No.") then
            exit;

        TempLabelPrintJobHeader_LTT.Reset();
        TempLabelPrintJobHeader_LTT.DeleteAll();

        PriceManagementDetailLine_LT.Reset();
        PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        if PriceManagementDetailLine_LT.FindSet(true) then begin
            if not HideDialog_L then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(PriceManagementDetailLine_LT.Count(), CreatePrintjobLbl);
            end;
            Clear(LocationCode_L);

            repeat
                // Pro Etikettentyp ein Etikettendruckauftrag
                xLabelPrintJobNo_L := LabelPrintJobHeader_LT."No.";
                Item_LT.Get(PriceManagementDetailLine_LT."Item No.");
                if CreateNewLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT, LabelTypeCode_L, Item_LT."BET FN Label Type") then begin
                    OnBeforeCreateLabelPrintJobHeaderFromPriceManagement(PriceManagement_PT, PriceManagementDetailLine_LT, LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L);
                    CreateLabelPrintJobHeader(LabelPrintJobHeader_LT, Database::"BET FN Price Mgt Header", 0, PriceManagement_PT."No.", LabelTypeCode_L, PrinterName_L, LocationCode_L, CurrencyCode_L, 1,
                                              PriceManagement_PT."Customer Price Group", PriceManagement_PT."Reduction Date");

                    CreateTempLabelPrintJobHeader(TempLabelPrintJobHeader_LTT, LabelPrintJobHeader_LT);
                end;

                if xLabelPrintJobNo_L <> LabelPrintJobHeader_LT."No." then
                    NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_LT);

                Clear(LabelPrintJobInventory_LQ);
                LabelPrintJobInventory_LQ.SetRange(Item_No, PriceManagementDetailLine_LT."Item No.");
                LabelPrintJobInventory_LQ.SetRange(Variant_Code, PriceManagementDetailLine_LT."Variant Code");
                OnBeforeOpenInventoryQueryFromPriceManagement(LabelPrintJobInventory_LQ, LabelPrintJobHeader_LT, PriceManagement_PT, PriceManagementDetailLine_LT);
                LabelPrintJobInventory_LQ.Open();
                while LabelPrintJobInventory_LQ.Read() do
                    if LabelPrintJobInventory_LQ.Sum_Quantity > 0 then begin
                        Quantity_L := LabelPrintJobInventory_LQ.Sum_Quantity;
                        UnitPrice_L := PriceManagementDetailLine_LT."New Gross Sales Price (LCY)";
                        LabelPrice_L := PriceManagementDetailLine_LT."New Label Price (LCY)";
                        OnBeforeCreateLabelPrintJobLineFromPriceManagement(PriceManagement_PT, PriceManagementDetailLine_LT, CurrencyCode_L, Quantity_L, UnitPrice_L, LabelPrice_L);

                        LabelPrintJobLine_LT.Reset();
                        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_LT."No.");
                        LabelPrintJobLine_LT.SetRange("Source Type", Database::"BET FN Price Mgt Detail Line");
                        LabelPrintJobLine_LT.SetRange("Source No.", PriceManagementDetailLine_LT."Document No.");
                        LabelPrintJobLine_LT.SetRange("Source Line No.", PriceManagementDetailLine_LT."Line No.");
                        LabelPrintJobLine_LT.SetRange("Source Subline No.", PriceManagementDetailLine_LT."Entry No.");
                        if LabelPrintJobLine_LT.FindFirst() then begin
                            LabelPrintJobLine_LT.Quantity += Quantity_L;
                            LabelPrintJobLine_LT.Modify();
                        end else
                            CreateLabelPrintJobLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, NextLineNo_L, Database::"BET FN Price Mgt Detail Line", 0, PriceManagementDetailLine_LT."Document No.",
                                                    PriceManagementDetailLine_LT."Line No.", PriceManagementDetailLine_LT."Entry No.", PriceManagementDetailLine_LT."Item No.", PriceManagementDetailLine_LT."Variant Code",
                                                    CopyStr(PriceManagementDetailLine_LT."GTIN Code", 1, 20), Quantity_L, LabelPrintJobInventory_LQ.Location_Code, '', '', UnitPrice_L, LabelPrice_L, CurrencyCode_L);

                        if (LabelPrintJobInventory_LQ.Serial_No <> '') or (LabelPrintJobInventory_LQ.Lot_No <> '') then
                            CreateLabelPrintJobTrackingLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, LabelPrintJobTrackingLine_LT, LabelPrintJobInventory_LQ.Serial_No, LabelPrintJobInventory_LQ.Lot_No,
                                                            Quantity_L);
                    end;
                LabelPrintJobInventory_LQ.Close();

                Clear(LabelPrintJobBinContent_LQ);
                LabelPrintJobBinContent_LQ.SetRange(Item_No, PriceManagementDetailLine_LT."Item No.");
                LabelPrintJobBinContent_LQ.SetRange(Variant_Code, PriceManagementDetailLine_LT."Variant Code");
                OnBeforeOpenBinContentQueryFromPriceManagement(LabelPrintJobBinContent_LQ, LabelPrintJobHeader_LT, PriceManagement_PT, PriceManagementDetailLine_LT);
                LabelPrintJobBinContent_LQ.Open();
                while LabelPrintJobBinContent_LQ.Read() do
                    if LabelPrintJobBinContent_LQ.Sum_Quantity > 0 then begin
                        Quantity_L := LabelPrintJobBinContent_LQ.Sum_Quantity;
                        UnitPrice_L := PriceManagementDetailLine_LT."New Gross Sales Price (LCY)";
                        LabelPrice_L := PriceManagementDetailLine_LT."New Label Price (LCY)";
                        OnBeforeCreateLabelPrintJobLineFromPriceManagement(PriceManagement_PT, PriceManagementDetailLine_LT, CurrencyCode_L, Quantity_L, UnitPrice_L, LabelPrice_L);

                        LabelPrintJobLine_LT.Reset();
                        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_LT."No.");
                        LabelPrintJobLine_LT.SetRange("Source Type", Database::"BET FN Price Mgt Detail Line");
                        LabelPrintJobLine_LT.SetRange("Source No.", PriceManagementDetailLine_LT."Document No.");
                        LabelPrintJobLine_LT.SetRange("Source Line No.", PriceManagementDetailLine_LT."Line No.");
                        LabelPrintJobLine_LT.SetRange("Source Subline No.", PriceManagementDetailLine_LT."Entry No.");
                        if LabelPrintJobLine_LT.FindFirst() then begin
                            LabelPrintJobLine_LT.Quantity += Quantity_L;
                            LabelPrintJobLine_LT.Modify();
                        end else
                            CreateLabelPrintJobLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, NextLineNo_L, Database::"BET FN Price Mgt Detail Line", 0, PriceManagementDetailLine_LT."Document No.",
                                                    PriceManagementDetailLine_LT."Line No.", PriceManagementDetailLine_LT."Entry No.", PriceManagementDetailLine_LT."Item No.", PriceManagementDetailLine_LT."Variant Code",
                                                    CopyStr(PriceManagementDetailLine_LT."GTIN Code", 1, 20), Quantity_L, LabelPrintJobBinContent_LQ.Location_Code, LabelPrintJobBinContent_LQ.Zone_Code, LabelPrintJobBinContent_LQ.Bin_Code,
                                                    UnitPrice_L, LabelPrice_L, CurrencyCode_L);

                        if (LabelPrintJobBinContent_LQ.Serial_No <> '') or (LabelPrintJobBinContent_LQ.Lot_No <> '') then
                            CreateLabelPrintJobTrackingLine(LabelPrintJobHeader_LT, LabelPrintJobLine_LT, LabelPrintJobTrackingLine_LT, LabelPrintJobBinContent_LQ.Serial_No, LabelPrintJobBinContent_LQ.Lot_No,
                                                            Quantity_L);
                    end;
                LabelPrintJobBinContent_LQ.Close();

                if not HideDialog_L then
                    DialogMgt_LC.UpdateDialog(0);
            until PriceManagementDetailLine_LT.Next() = 0;
            if not HideDialog_L then
                DialogMgt_LC.CloseDialog();
        end else begin
            if not HideDialog_L then
                Message(NothingToCreateLbl);
            exit;
        end;

        ReleaseAndPrintLabelPrintJobs(TempLabelPrintJobHeader_LTT, HideDialog_L, Release_L, Print_L);
        OpenLabelPrintJobs(TempLabelPrintJobHeader_LTT, OpenCard_L);
    end;


    procedure CheckIfPrintJobExists(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]): Boolean
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
    begin
        // Check if a print job exists
        LabelPrintJobHeader_LT.Reset();
        LabelPrintJobHeader_LT.SetRange("Source Type", SourceType_P);
        LabelPrintJobHeader_LT.SetRange("Source Subtype", SourceSubtype_P);
        LabelPrintJobHeader_LT.SetRange("Source No.", SourceNo_P);
        exit(not LabelPrintJobHeader_LT.IsEmpty());
    end;

    // General

    procedure Release(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; HideDialog_P: Boolean)
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        IsHandled_L: Boolean;
        AlreadyReleasedMsg: Label 'The document has already the status %1.', Comment = '%1';
        NothingToReleaseMsg: Label 'There is nothing to release.';
        QtyNotEquallErr: Label 'The item tracking quantity for document line %1 must be equal to the document line quantity.', Comment = '%1';
    begin
        IsHandled_L := false;
        OnBeforeReleaseLabelPrintJob(LabelPrintJobHeader_PT, IsHandled_L, HideDialog_P);
        if IsHandled_L then
            exit;

        if LabelPrintJobHeader_PT.Status <> LabelPrintJobHeader_PT.Status::Open then begin
            if not HideDialog_P then
                Message(AlreadyReleasedMsg, Format(LabelPrintJobHeader_PT.Status));
            exit;
        end;

        LabelPrintJobHeader_PT.TestField("Label Type");

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
        if LabelPrintJobLine_LT.FindSet(true) then
            repeat
                IsHandled_L := false;
                OnCheckLabelPrintjobLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, IsHandled_L, HideDialog_P);
                if not IsHandled_L then begin
                    LabelPrintJobLine_LT.TestField("Item No.");
                    LabelPrintJobLine_LT.TestField("Variant Code");
                    LabelPrintJobLine_LT.TestField(Quantity);
                    LabelPrintJobLine_LT.TestField("Print Size");

                    LabelPrintJobTrackingLine_LT.Reset();
                    LabelPrintJobTrackingLine_LT.SetRange("Document No.", LabelPrintJobLine_LT."Document No.");
                    LabelPrintJobTrackingLine_LT.SetRange("Document Line No.", LabelPrintJobLine_LT."Line No.");
                    if LabelPrintJobTrackingLine_LT.FindSet(true) then begin  // Auch wenn der Artikel für Verfolgung eingerichtet ist, muss Tracking hierbei keine Pflicht sein
                        repeat
                            LabelPrintJobTrackingLine_LT.TestField("Item No.");
                            LabelPrintJobTrackingLine_LT.TestField("Variant Code");
                            LabelPrintJobTrackingLine_LT.TestField(Quantity);
                        until LabelPrintJobTrackingLine_LT.Next() = 0;

                        LabelPrintJobTrackingLine_LT.CalcSums(Quantity);
                        if LabelPrintJobTrackingLine_LT.Quantity <> LabelPrintJobLine_LT.Quantity then
                            Error(QtyNotEquallErr, LabelPrintJobLine_LT."Line No.");
                    end;
                end;

                LabelPrintJobLine_LT.Status := LabelPrintJobLine_LT.Status::Released;
                OnReleaseLabelPrintjobLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, HideDialog_P);
                LabelPrintJobLine_LT.Modify();
            until LabelPrintJobLine_LT.Next() = 0
        else begin
            if not HideDialog_P then
                Message(NothingToReleaseMsg);
            exit;
        end;

        LabelPrintJobHeader_PT.Status := LabelPrintJobHeader_PT.Status::Released;
        LabelPrintJobHeader_PT.Modify();

        OnAfterReleaseLabelPrintJob(LabelPrintJobHeader_PT, HideDialog_P);
    end;


    procedure ReOpen(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; HideDialog_P: Boolean)
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        IsHandled_L: Boolean;
        AlreadyOpenMsg: Label 'The document has already the status %1.', Comment = '%1';
        AlreadyPrintedMsg: Label 'The document can not be reopened. It is already printed.';
    begin
        IsHandled_L := false;
        OnBeforeReOpenLabelPrintJob(LabelPrintJobHeader_PT, IsHandled_L, HideDialog_P);
        if IsHandled_L then
            exit;

        case LabelPrintJobHeader_PT.Status of
            LabelPrintJobHeader_PT.Status::Open:
                begin
                    if not HideDialog_P then
                        Message(AlreadyOpenMsg, Format(LabelPrintJobHeader_PT.Status::Open));
                    exit;
                end;
            LabelPrintJobHeader_PT.Status::Printed:
                begin
                    if not HideDialog_P then
                        Message(AlreadyPrintedMsg);
                    exit;
                end;
        end;

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
        if LabelPrintJobLine_LT.FindSet(true) then
            repeat
                LabelPrintJobLine_LT.Status := LabelPrintJobLine_LT.Status::Open;
                OnReOpenLabelPrintjobLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, HideDialog_P);
                LabelPrintJobLine_LT.Modify();
            until LabelPrintJobLine_LT.Next() = 0;

        LabelPrintJobHeader_PT.Status := LabelPrintJobHeader_PT.Status::Open;
        LabelPrintJobHeader_PT.Modify();

        OnAfterReOpenLabelPrintJob(LabelPrintJobHeader_PT, HideDialog_P);
    end;


    procedure PrintLabels(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; HideDialog_P: Boolean)
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        LabelType_LT: Record "BET FN Label Type";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled_L: Boolean;
        DocNotReleasedMsg: Label 'The document must be released.';
        InterfaceMsg: Label 'Here you can realize an interface e. g. to a label printer.';
        PrintLabelsQst: Label 'Do you really want to print the labels for label print job %1?', Comment = '%1';
        ProcessUnknownErr: Label 'Process unknown.';
        ReprintLabelsQst: Label 'The label print job %1 is already printed. Do you really want to print the labels again?', Comment = '%1';
    begin
        IsHandled_L := false;
        OnBeforePrintLabelPrintJob(LabelPrintJobHeader_PT, IsHandled_L, HideDialog_P);
        if IsHandled_L then
            exit;

        case LabelPrintJobHeader_PT.Status of
            LabelPrintJobHeader_PT.Status::Open:
                begin
                    if not HideDialog_P then
                        Message(DocNotReleasedMsg);
                    exit;
                end;
            LabelPrintJobHeader_PT.Status::Released:
                if not HideDialog_P then
                    if not ConfirmManagement.GetResponse(StrSubstNo(PrintLabelsQst, LabelPrintJobHeader_PT."No."), false) then
                        exit;
            LabelPrintJobHeader_PT.Status::Printed:
                if not HideDialog_P then
                    if not ConfirmManagement.GetResponse(StrSubstNo(ReprintLabelsQst, LabelPrintJobHeader_PT."No."), false) then
                        exit;
        end;

        LabelType_LT.Get(LabelPrintJobHeader_PT."Label Type");
        case LabelType_LT."Label Type Process" of
            LabelType_LT."Label Type Process"::"Self printing":
                begin
                    // Ausdruck über Report
                    IsHandled_L := false;
                    OnPrintSelfPrinting(LabelPrintJobHeader_PT, LabelType_LT, HideDialog_P, IsHandled_L);
                    if not IsHandled_L then
                        if LabelType_LT."Report ID" <> 0 then
                            Report.Print(LabelType_LT."Report ID", CreateXMLRequest(LabelPrintJobHeader_PT."No."), LabelPrintJobHeader_PT."Printer Name")  // umgeht Druckerauswahl und Request-Page
                        else
                            Report.Print(Report::"BET FN Item Label", CreateXMLRequest(LabelPrintJobHeader_PT."No."), LabelPrintJobHeader_PT."Printer Name");  // umgeht Druckerauswahl und Request-Page
                end;
            LabelType_LT."Label Type Process"::"Text output":
                begin
                    // Datei erstellen für Schnittstelle zu Etikettendrucker
                    IsHandled_L := false;
                    OnPrintTextExport(LabelPrintJobHeader_PT, LabelType_LT, HideDialog_P, IsHandled_L);
                    if not IsHandled_L then
                        Message(InterfaceMsg);
                end;
            else begin
                IsHandled_L := false;
                OnPrintUnknownProcess(LabelPrintJobHeader_PT, LabelType_LT, HideDialog_P, IsHandled_L);
                if not IsHandled_L then
                    Error(ProcessUnknownErr);
            end;
        end;

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
        LabelPrintJobLine_LT.ModifyAll(Status, LabelPrintJobLine_LT.Status::Printed);

        LabelPrintJobHeader_PT.Status := LabelPrintJobHeader_PT.Status::Printed;
        LabelPrintJobHeader_PT.Modify();

        // [price-management]
        CompletePriceNotifications(LabelPrintJobHeader_PT);

        OnAfterPrintLabelPrintJob(LabelPrintJobHeader_PT, HideDialog_P);
    end;

    procedure Preview(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        LabelType_LT: Record "BET FN Label Type";
        ItemLabel_LR: Report "BET FN Item Label";
        IsHandled_L: Boolean;
        DocMustBeReleasedMsg: Label 'The document must be released.';
        PreviewNotPossibleMsg: Label 'Preview not possible for text export.';
        ProcessUnkownErr: Label 'Process unknown.';
    begin
        IsHandled_L := false;
        OnBeforePreviewLabelPrintJob(LabelPrintJobHeader_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        if LabelPrintJobHeader_PT.Status = LabelPrintJobHeader_PT.Status::Open then begin
            Message(DocMustBeReleasedMsg);
            exit;
        end;

        LabelType_LT.Get(LabelPrintJobHeader_PT."Label Type");
        case LabelType_LT."Label Type Process" of
            LabelType_LT."Label Type Process"::"Self printing":
                begin
                    LabelPrintJobLine_LT.Reset();
                    LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
                    if LabelType_LT."Report ID" <> 0 then
                        Report.RunModal(LabelType_LT."Report ID", true, false, LabelPrintJobLine_LT)
                    else begin
                        Clear(ItemLabel_LR);
                        ItemLabel_LR.SetTableView(LabelPrintJobLine_LT);
                        ItemLabel_LR.RunModal();
                    end;
                end;
            LabelType_LT."Label Type Process"::"Text output":
                Message(PreviewNotPossibleMsg);
            else
                Error(ProcessUnkownErr)
        end;
    end;

    // Create

    procedure CreateLabelPrintJobLinesFromInventory(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        LabelPrintJobItemFilter_LT: Record "BET FN Label Prt Job Item Fltr";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        LabelPrintJobInventory_LQ: Query "BET FN Label Print Job Invt";
        LabelPrintJobBinContent_LQ: Query "BET FN Label Prt Job Bin Ctnt";
        FilterPageBuilder_L: FilterPageBuilder;
        IsHandled_L: Boolean;
        LabelPrice_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        CalvInvLbl: Label 'Calculate inventory:';
        FilterLbl: Label 'Filter';
    begin
        IsHandled_L := false;
        OnBeforeCreateLabelPrintJobLinesFromInventory(LabelPrintJobHeader_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        LabelPrintJobHeader_PT.TestField(Status, LabelPrintJobHeader_PT.Status::Open);
        if LabelPrintJobHeader_PT."Sales Type" <> LabelPrintJobHeader_PT."Sales Type"::"All Customers" then
            LabelPrintJobHeader_PT.TestField("Sales Code");
        LabelPrintJobHeader_PT.TestField("Sales Price Date");

        Clear(FilterPageBuilder_L);
        FilterPageBuilder_L.AddRecord(FilterLbl, LabelPrintJobItemFilter_LT);
        FilterPageBuilder_L.AddField(FilterLbl, LabelPrintJobItemFilter_LT."Item No.");
        FilterPageBuilder_L.AddField(FilterLbl, LabelPrintJobItemFilter_LT."Location Code", LabelPrintJobHeader_PT."Location Code");
        FilterPageBuilder_L.AddField(FilterLbl, LabelPrintJobItemFilter_LT."Bin Code");
        FilterPageBuilder_L.AddField(FilterLbl, LabelPrintJobItemFilter_LT."Serial No.");
        FilterPageBuilder_L.AddField(FilterLbl, LabelPrintJobItemFilter_LT."Lot No.");
        if FilterPageBuilder_L.RunModal() then begin
            LabelPrintJobItemFilter_LT.Reset();
            LabelPrintJobItemFilter_LT.SetView(FilterPageBuilder_L.GetView(FilterLbl));
            NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_PT);

            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenQueryDialog(CalvInvLbl);

            Clear(LabelPrintJobInventory_LQ);
            LabelPrintJobInventory_LQ.SetFilter(Location_Code, LabelPrintJobItemFilter_LT.GetFilter("Location Code"));
            LabelPrintJobInventory_LQ.SetFilter(Item_No, LabelPrintJobItemFilter_LT.GetFilter("Item No."));
            LabelPrintJobInventory_LQ.SetFilter(Colour, LabelPrintJobItemFilter_LT.GetFilter(Colour));
            LabelPrintJobInventory_LQ.SetFilter(Size_Run, LabelPrintJobItemFilter_LT.GetFilter("Size Run"));
            LabelPrintJobInventory_LQ.SetFilter(Size, LabelPrintJobItemFilter_LT.GetFilter(Size));
            LabelPrintJobInventory_LQ.SetFilter(Variant_Code, LabelPrintJobItemFilter_LT.GetFilter("Variant Code"));
            LabelPrintJobInventory_LQ.SetFilter(Serial_No, LabelPrintJobItemFilter_LT.GetFilter("Serial No."));
            LabelPrintJobInventory_LQ.SetFilter(Lot_No, LabelPrintJobItemFilter_LT.GetFilter("Lot No."));
            LabelPrintJobInventory_LQ.Open();
            while LabelPrintJobInventory_LQ.Read() do begin
                if LabelPrintJobInventory_LQ.Sum_Quantity > 0 then begin
                    LabelPrintJobLine_LT.Reset();
                    LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
                    LabelPrintJobLine_LT.SetRange("Location Code", LabelPrintJobInventory_LQ.Location_Code);
                    LabelPrintJobLine_LT.SetRange("Item No.", LabelPrintJobInventory_LQ.Item_No);
                    LabelPrintJobLine_LT.SetRange("Variant Code", LabelPrintJobInventory_LQ.Variant_Code);
                    LabelPrintJobLine_LT.SetRange("Source Type", Database::"Item Ledger Entry");
                    if LabelPrintJobLine_LT.FindFirst() then begin
                        LabelPrintJobLine_LT.Quantity += LabelPrintJobInventory_LQ.Sum_Quantity;
                        LabelPrintJobLine_LT.Modify();
                    end else begin
                        GetSalesPrice(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, LabelPrintJobInventory_LQ.Item_No, LabelPrintJobInventory_LQ.Variant_Code, UnitPrice_L, LabelPrice_L,
                                      LabelPrintJobInventory_LQ.Unit_of_Measure_Code, LabelPrintJobHeader_PT."Sales Type", LabelPrintJobHeader_PT."Sales Code", LabelPrintJobHeader_PT."Sales Price Date",
                                      LabelPrintJobHeader_PT."Currency Code");
                        CreateLabelPrintJobLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, NextLineNo_L, Database::"Item Ledger Entry", 0, '', 0, 0, LabelPrintJobInventory_LQ.Item_No, LabelPrintJobInventory_LQ.Variant_Code, '',
                                                LabelPrintJobInventory_LQ.Sum_Quantity, LabelPrintJobInventory_LQ.Location_Code, '', '', UnitPrice_L, LabelPrice_L, LabelPrintJobHeader_PT."Currency Code");
                    end;

                    if (LabelPrintJobInventory_LQ.Serial_No <> '') or (LabelPrintJobInventory_LQ.Lot_No <> '') then
                        CreateLabelPrintJobTrackingLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, LabelPrintJobTrackingLine_LT, LabelPrintJobInventory_LQ.Serial_No, LabelPrintJobInventory_LQ.Lot_No,
                                                        LabelPrintJobInventory_LQ.Sum_Quantity);
                end;
                DialogMgt_LC.UpdateQueryDialogAsDonut(200);
            end;
            LabelPrintJobInventory_LQ.Close();

            Clear(LabelPrintJobBinContent_LQ);
            LabelPrintJobBinContent_LQ.SetFilter(Location_Code, LabelPrintJobItemFilter_LT.GetFilter("Location Code"));
            LabelPrintJobBinContent_LQ.SetFilter(Zone_Code, LabelPrintJobItemFilter_LT.GetFilter("Zone Code"));
            LabelPrintJobBinContent_LQ.SetFilter(Bin_Code, LabelPrintJobItemFilter_LT.GetFilter("Bin Code"));
            LabelPrintJobBinContent_LQ.SetFilter(Item_No, LabelPrintJobItemFilter_LT.GetFilter("Item No."));
            LabelPrintJobBinContent_LQ.SetFilter(Colour, LabelPrintJobItemFilter_LT.GetFilter(Colour));
            LabelPrintJobBinContent_LQ.SetFilter(Size_Run, LabelPrintJobItemFilter_LT.GetFilter("Size Run"));
            LabelPrintJobBinContent_LQ.SetFilter(Size, LabelPrintJobItemFilter_LT.GetFilter(Size));
            LabelPrintJobBinContent_LQ.SetFilter(Variant_Code, LabelPrintJobItemFilter_LT.GetFilter("Variant Code"));
            LabelPrintJobBinContent_LQ.SetFilter(Serial_No, LabelPrintJobItemFilter_LT.GetFilter("Serial No."));
            LabelPrintJobBinContent_LQ.SetFilter(Lot_No, LabelPrintJobItemFilter_LT.GetFilter("Lot No."));
            LabelPrintJobBinContent_LQ.Open();
            while LabelPrintJobBinContent_LQ.Read() do begin
                if LabelPrintJobBinContent_LQ.Sum_Quantity > 0 then begin
                    LabelPrintJobLine_LT.Reset();
                    LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
                    LabelPrintJobLine_LT.SetRange("Location Code", LabelPrintJobBinContent_LQ.Location_Code);
                    LabelPrintJobLine_LT.SetRange("Zone Code", LabelPrintJobBinContent_LQ.Zone_Code);
                    LabelPrintJobLine_LT.SetRange("Bin Code", LabelPrintJobBinContent_LQ.Bin_Code);
                    LabelPrintJobLine_LT.SetRange("Item No.", LabelPrintJobBinContent_LQ.Item_No);
                    LabelPrintJobLine_LT.SetRange("Variant Code", LabelPrintJobBinContent_LQ.Variant_Code);
                    LabelPrintJobLine_LT.SetRange("Source Type", Database::"Warehouse Entry");
                    if LabelPrintJobLine_LT.FindFirst() then begin
                        LabelPrintJobLine_LT.Quantity += LabelPrintJobBinContent_LQ.Sum_Quantity;
                        LabelPrintJobLine_LT.Modify();
                    end else begin
                        GetSalesPrice(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, LabelPrintJobBinContent_LQ.Item_No, LabelPrintJobBinContent_LQ.Variant_Code, UnitPrice_L, LabelPrice_L,
                                      LabelPrintJobBinContent_LQ.Unit_of_Measure_Code, LabelPrintJobHeader_PT."Sales Type", LabelPrintJobHeader_PT."Sales Code", LabelPrintJobHeader_PT."Sales Price Date",
                                      LabelPrintJobHeader_PT."Currency Code");
                        CreateLabelPrintJobLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, NextLineNo_L, Database::"Warehouse Entry", 0, '', 0, 0, LabelPrintJobBinContent_LQ.Item_No, LabelPrintJobBinContent_LQ.Variant_Code, '',
                                                LabelPrintJobBinContent_LQ.Sum_Quantity, LabelPrintJobBinContent_LQ.Location_Code, LabelPrintJobBinContent_LQ.Zone_Code, LabelPrintJobBinContent_LQ.Bin_Code, UnitPrice_L,
                                                LabelPrice_L, LabelPrintJobHeader_PT."Currency Code");
                    end;
                    if (LabelPrintJobBinContent_LQ.Serial_No <> '') or (LabelPrintJobBinContent_LQ.Lot_No <> '') then
                        CreateLabelPrintJobTrackingLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, LabelPrintJobTrackingLine_LT, LabelPrintJobBinContent_LQ.Serial_No, LabelPrintJobBinContent_LQ.Lot_No,
                                                        LabelPrintJobBinContent_LQ.Sum_Quantity);
                end;
                DialogMgt_LC.UpdateQueryDialogAsDonut(200);
            end;
            LabelPrintJobBinContent_LQ.Close();
            DialogMgt_LC.CloseDialog();
        end;
    end;


    procedure ScanBarcode(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var Barcode_P: Text)
    var
        ItemReference: Record "Item Reference";
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        IsHandled_L: Boolean;
        LabelPrice_L: Decimal;
        UnitPrice_L: Decimal;
        NextLineNo_L: Integer;
        BarcodeUnknownMsg: Label 'Barcode unknown.';
    begin
        IsHandled_L := false;
        OnBeforeScanBarcode(LabelPrintJobHeader_PT, Barcode_P, IsHandled_L);
        if IsHandled_L then
            exit;

        if Barcode_P = '' then
            exit;

        LabelPrintJobHeader_PT.TestField(Status, LabelPrintJobHeader_PT.Status::Open);
        LabelPrintJobHeader_PT.TestField("Sales Code");
        LabelPrintJobHeader_PT.TestField("Sales Price Date");

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", Barcode_P);

        if ItemReference.FindFirst() then begin
            LabelPrintJobLine_LT.Reset();
            LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
            LabelPrintJobLine_LT.SetRange(GTIN, ItemReference."Reference No.");
            if LabelPrintJobLine_LT.FindFirst() then begin
                LabelPrintJobLine_LT.Quantity += 1;
                LabelPrintJobLine_LT.Modify();
            end else begin
                NextLineNo_L := GetLastLabelPrintJobLineNo(LabelPrintJobHeader_PT);
                LabelPrintJobLine_LT.Reset();
                GetSalesPrice(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, ItemReference."Item No.", ItemReference."Variant Code", UnitPrice_L, LabelPrice_L, ItemReference."Unit of Measure", LabelPrintJobHeader_PT."Sales Type",
                              LabelPrintJobHeader_PT."Sales Code", LabelPrintJobHeader_PT."Sales Price Date", LabelPrintJobHeader_PT."Currency Code");
                CreateLabelPrintJobLine(LabelPrintJobHeader_PT, LabelPrintJobLine_LT, NextLineNo_L, 0, 0, '', 0, 0, ItemReference."Item No.", ItemReference."Variant Code", CopyStr(ItemReference."Reference No.", 1, 20), 1, LabelPrintJobHeader_PT."Location Code", '', '',
                                        UnitPrice_L, LabelPrice_L, LabelPrintJobHeader_PT."Currency Code");
            end;
        end else
            Message(BarcodeUnknownMsg);
        Clear(Barcode_P);
    end;


    procedure GetLastLabelPrintJobLineNo(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"): Integer
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
    begin
        LabelPrintJobHeader_PT.TestField("No.");
        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_PT."No.");
        if LabelPrintJobLine_LT.FindLast() then
            exit(LabelPrintJobLine_LT."Line No.")
        else
            exit(0);
    end;


    procedure GetLastLabelPrintJobTrackingLineNo(LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"): Integer
    var
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
    begin
        LabelPrintJobLine_PT.TestField("Document No.");
        LabelPrintJobLine_PT.TestField("Document No.");

        LabelPrintJobTrackingLine_LT.Reset();
        LabelPrintJobTrackingLine_LT.SetRange("Document No.", LabelPrintJobLine_PT."Document No.");
        LabelPrintJobTrackingLine_LT.SetRange("Document Line No.", LabelPrintJobLine_PT."Line No.");
        if LabelPrintJobTrackingLine_LT.FindLast() then
            exit(LabelPrintJobTrackingLine_LT."Line No.")
        else
            exit(0);
    end;


    procedure CreateLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; LabelTypeCode_P: Code[10]; PrinterName_P: Text; LocationCode_P: Code[10]; CurrencyCode_P: Code[10]; SalesType_P: Option Customer,"Customer Price Group","All Customers",Campaign; SalesCode_P: Code[20]; SalesPriceDate_P: Date)
    var
        IsHandled: Boolean;
    begin
        OnBeforeCreateLabelPrintJobHeader(LabelPrintJobHeader_PT, SourceType_P, SourceSubtype_P, SourceNo_P, LabelTypeCode_P, PrinterName_P, LocationCode_P, CurrencyCode_P, SalesType_P, SalesCode_P, SalesPriceDate_P, IsHandled);
        if IsHandled then
            exit;

        Clear(LabelPrintJobHeader_PT);
        LabelPrintJobHeader_PT.Init();
        LabelPrintJobHeader_PT."No." := '';
        LabelPrintJobHeader_PT.Insert(true);

        LabelPrintJobHeader_PT."Source Type" := SourceType_P;
        LabelPrintJobHeader_PT."Source Subtype" := SourceSubtype_P;
        LabelPrintJobHeader_PT."Source No." := SourceNo_P;
        LabelPrintJobHeader_PT.Validate("Label Type", LabelTypeCode_P);
        LabelPrintJobHeader_PT."Printer Name" := CopyStr(PrinterName_P, 1, 250);

        LabelPrintJobHeader_PT."Location Code" := LocationCode_P;
        LabelPrintJobHeader_PT."Currency Code" := CurrencyCode_P;
        LabelPrintJobHeader_PT."Sales Type" := SalesType_P;
        LabelPrintJobHeader_PT."Sales Code" := SalesCode_P;
        LabelPrintJobHeader_PT."Sales Price Date" := SalesPriceDate_P;
        OnCreateLabelPrintJobHeader(LabelPrintJobHeader_PT);
        LabelPrintJobHeader_PT.Modify();
    end;


    procedure CreateLabelPrintJobLine(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; var NextLineNo_P: Integer; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer; SourceSublineNo_P: Integer; ItemNo_P: Code[20]; VariantCode_P: Code[10]; EAN_P: Code[20]; Quantity_P: Decimal; LocationCode_P: Code[10]; ZoneCode_P: Code[10]; BinCode_P: Code[20]; UnitPrice_P: Decimal; LabelPrice_P: Decimal; CurrencyCode_P: Code[10])
    begin
        Clear(LabelPrintJobLine_PT);
        LabelPrintJobLine_PT.Init();
        LabelPrintJobLine_PT."Document No." := LabelPrintJobHeader_PT."No.";
        NextLineNo_P += 10000;
        LabelPrintJobLine_PT."Line No." := NextLineNo_P;

        LabelPrintJobLine_PT."Source Type" := SourceType_P;
        LabelPrintJobLine_PT."Source Subtype" := SourceSubtype_P;
        LabelPrintJobLine_PT."Source No." := SourceNo_P;
        LabelPrintJobLine_PT."Source Line No." := SourceLineNo_P;
        LabelPrintJobLine_PT."Source Subline No." := SourceSublineNo_P;

        LabelPrintJobLine_PT.Validate("Item No.", ItemNo_P);
        LabelPrintJobLine_PT.Validate("Variant Code", VariantCode_P);
        if EAN_P <> '' then
            LabelPrintJobLine_PT.GTIN := EAN_P;

        LabelPrintJobLine_PT.Quantity := Quantity_P;
        LabelPrintJobLine_PT."Location Code" := LocationCode_P;
        LabelPrintJobLine_PT."Zone Code" := ZoneCode_P;
        LabelPrintJobLine_PT."Bin Code" := BinCode_P;
        LabelPrintJobLine_PT."Unit Price" := UnitPrice_P;
        LabelPrintJobLine_PT."Label Price (LCY)" := LabelPrice_P;
        LabelPrintJobLine_PT."Currency Code" := CurrencyCode_P;
        OnCreateLabelPrintJobLine(LabelPrintJobHeader_PT, LabelPrintJobLine_PT);
        LabelPrintJobLine_PT.Insert();
    end;


    procedure CreateLabelPrintJobTrackingLine(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; var LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln"; SerialNo_P: Code[50]; LotNo_P: Code[50]; Quantity_P: Decimal)
    var
        NextLineNo_L: Integer;
    begin
        if (LotNo_P <> '') or (SerialNo_P <> '') then begin
            NextLineNo_L := GetLastLabelPrintJobTrackingLineNo(LabelPrintJobLine_PT);
            LabelPrintJobTrackingLine_PT.Init();
            LabelPrintJobTrackingLine_PT."Document No." := LabelPrintJobLine_PT."Document No.";
            LabelPrintJobTrackingLine_PT."Document Line No." := LabelPrintJobLine_PT."Line No.";
            NextLineNo_L += 10000;
            LabelPrintJobTrackingLine_PT."Line No." := NextLineNo_L;
            LabelPrintJobTrackingLine_PT.SetTrackingInfoFromLabelPrintJobLine(LabelPrintJobTrackingLine_PT, LabelPrintJobLine_PT);
            LabelPrintJobTrackingLine_PT."Serial No." := SerialNo_P;
            LabelPrintJobTrackingLine_PT."Lot No." := LotNo_P;
            LabelPrintJobTrackingLine_PT.Quantity := Quantity_P;
            OnCreateLabelPrintJobTrackingLine(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, LabelPrintJobTrackingLine_PT);
            LabelPrintJobTrackingLine_PT.Insert();
        end;
    end;


    procedure GetSalesPriceForLabelPrintJobLine(var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        Item_LT: Record Item;
    begin
        if LabelPrintJobLine_PT."Item No." = '' then
            exit;

        Item_LT.Get(LabelPrintJobLine_PT."Item No.");
        LabelPrintJobHeader_LT.Get(LabelPrintJobLine_PT."Document No.");
        GetSalesPrice(LabelPrintJobHeader_LT, LabelPrintJobLine_PT, LabelPrintJobLine_PT."Item No.", LabelPrintJobLine_PT."Variant Code", LabelPrintJobLine_PT."Unit Price", LabelPrintJobLine_PT."Label Price (LCY)",
                      Item_LT."Base Unit of Measure", LabelPrintJobHeader_LT."Sales Type", LabelPrintJobHeader_LT."Sales Code", LabelPrintJobHeader_LT."Sales Price Date", LabelPrintJobHeader_LT."Currency Code");
    end;

    procedure CheckPrintJobWhsShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        Location_LT: Record Location;
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        DocNotFoundErr: Label 'No label print job found for warehouse shipment %1.', Comment = '%1';
        DocNotFoundQst: Label 'No label print job found for warehouse shipment %1. Should the warehouse shipment be posted?', Comment = '%1';
    begin
        Location_LT.Reset();
        Location_LT.Get(WarehouseShipmentHeader_PT."Location Code");
        if not Location_LT."BET FN Chk PJ Exist Whse Shpt" then
            exit;

        if not LabelPrintJobMgt_LC.CheckIfPrintJobExists(Database::"Warehouse Shipment Header", 0, WarehouseShipmentHeader_PT."No.") then
            if not ConfirmManagement.GetResponse(StrSubstNo(DocNotFoundQst, WarehouseShipmentHeader_PT."No."), false) then
                Error(DocNotFoundErr, WarehouseShipmentHeader_PT."No.");
    end;

    procedure BETFNCheckPrintJobWhsReceipt(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        Location_LT: Record Location;
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        NoPrintJobFoundErr: Label 'No label print job found for warehouse receipt %1.', Comment = '%1';
        PostWhseReceiptQst: Label 'No label print job found for warehouse receipt %1. Should the warehouse receipt be posted?', Comment = '%1';
        IsHandled: Boolean;
    begin
        Location_LT.Reset();
        Location_LT.Get(WarehouseReceiptHeader_PT."Location Code");
        if not Location_LT."BET FN Chk PJ Exist Whse Rcpt" then
            exit;

        OnBeforeCheckIfPrintJobExistsFN(WarehouseReceiptHeader_PT, Location_LT, IsHandled);
        if IsHandled then
            exit;

        if not LabelPrintJobMgt_LC.CheckIfPrintJobExists(Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader_PT."No.") then
            if not ConfirmManagement.GetResponse(StrSubstNo(PostWhseReceiptQst, WarehouseReceiptHeader_PT."No."), false) then
                Error(NoPrintJobFoundErr, WarehouseReceiptHeader_PT."No.");
    end;

    #region Locals

    local procedure CreateXMLRequest(LabelPrintJobNo_P: Code[20]): Text
    begin
        // Ersetzt den Aufruf der Requestpage für Report 5079340
        exit('<?xml version="1.0" standalone="yes"?><ReportParameters name="Item Label" id="5079340"><DataItems><DataItem name="Label Print Job Line">VERSION(1) SORTING(Field1,Field2) WHERE(Field1=1(' +
             LabelPrintJobNo_P +
             '))</DataItem></DataItems></ReportParameters>');
    end;

    local procedure GetSalesPrice(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal; UOMCode_P: Code[10]; SalesType_P: Option Customer,"Customer Price Group","All Customers",Campaign; SalesCode_P: Code[20]; SalesPriceDate_P: Date; CurrencyCode_P: Code[10])
    var
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        IsHandled_L: Boolean;
    begin
        IsHandled_L := false;
        OnBeforeGetSalesPrice(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, ItemNo_P, VariantCode_P, UnitPrice_P, LabelPrice_P, UOMCode_P, SalesType_P, SalesCode_P, SalesPriceDate_P, CurrencyCode_P, IsHandled_L);
        if IsHandled_L then
            exit;

        Clear(TempSalesLine_LTT);
        Clear(UnitPrice_P);
        Clear(LabelPrice_P);
        TempSalesLine_LTT.DeleteAll();
        if ItemVariant_LT.Get(ItemNo_P, VariantCode_P) then;
        case SalesType_P of
            SalesType_P::"All Customers":
                SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT, '', ItemNo_P, ItemVariant_LT, '', LabelPrintJobHeader_PT."Currency Code", '', '', SalesPriceDate_P);
            SalesType_P::Customer:
                SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT, SalesCode_P, ItemNo_P, ItemVariant_LT, '', LabelPrintJobHeader_PT."Currency Code", '', '', SalesPriceDate_P);
            SalesType_P::"Customer Price Group":
                SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT, '', ItemNo_P, ItemVariant_LT, '', LabelPrintJobHeader_PT."Currency Code", '', CopyStr(SalesCode_P, 1, 10), SalesPriceDate_P);
        end;

        UnitPrice_P := TempSalesLine_LTT."Unit Price";
        LabelPrice_P := TempSalesLine_LTT."BET FN Suggested Retail Price";
    end;

    local procedure ReleaseAndPrintLabelPrintJobs(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; HideDialog_P: Boolean; Release_P: Boolean; Print_P: Boolean)
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
    begin
        if Release_P then begin
            LabelPrintJobHeader_PT.Reset();
            if LabelPrintJobHeader_PT.FindSet() then
                repeat
                    LabelPrintJobHeader_LT.Get(LabelPrintJobHeader_PT."No.");
                    Release(LabelPrintJobHeader_LT, HideDialog_P);

                    if Print_P then
                        PrintLabels(LabelPrintJobHeader_LT, HideDialog_P);
                until LabelPrintJobHeader_PT.Next() = 0;
        end;
    end;

    local procedure OpenLabelPrintJobs(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; OpenCard_P: Boolean)
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        NoOfDocuments_L: Integer;
        LabelPrintJobNoFilter_L: Text;
    begin
        if OpenCard_P then begin
            LabelPrintJobHeader_PT.Reset();
            if LabelPrintJobHeader_PT.FindSet() then begin
                NoOfDocuments_L := LabelPrintJobHeader_PT.Count();
                case true of
                    NoOfDocuments_L = 1:
                        begin
                            LabelPrintJobHeader_LT.Get(LabelPrintJobHeader_PT."No.");
                            Page.Run(Page::"BET FN Label Print Job", LabelPrintJobHeader_LT);
                        end;
                    NoOfDocuments_L > 1:
                        begin
                            repeat
                                if LabelPrintJobNoFilter_L = '' then
                                    LabelPrintJobNoFilter_L := LabelPrintJobHeader_PT."No."
                                else
                                    LabelPrintJobNoFilter_L += '|' + LabelPrintJobHeader_PT."No.";
                            until LabelPrintJobHeader_PT.Next() = 0;

                            LabelPrintJobHeader_LT.Reset();
                            LabelPrintJobHeader_LT.SetFilter("No.", LabelPrintJobNoFilter_L);
                            Page.Run(Page::"BET FN Label Print Jobs", LabelPrintJobHeader_LT);
                        end;
                end;
            end;
        end;
    end;

    local procedure SetParameters(var HideDialog_P: Boolean; HideDialog2_P: Boolean; var Release_P: Boolean; Release2_P: Boolean; var Print_P: Boolean; Print2_P: Boolean; var OpenCard_P: Boolean; OpenCard2_P: Boolean; var IsHandled_P: Boolean)
    begin
        HideDialog_P := HideDialog2_P;
        Release_P := Release2_P;
        Print_P := Print2_P;
        OpenCard_P := OpenCard2_P;
        IsHandled_P := false;
    end;

    local procedure SetLocationCode(var LocationCode_P: Code[10]; LocationCode2_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        Clear(LocationCode_P);
        if Location_LT.Get(LocationCode2_P) then
            if Location_LT."BET FN Advice Location" then
                LocationCode_P := Location_LT."BET FN Advice Def Target Loc"
            else
                LocationCode_P := Location_LT.Code;
    end;

    local procedure ConfirmDialog(HideDialog_P: Boolean; Text001_P: Text; DocumentNo_P: Code[20]): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CreatePrintJobLbl: Label 'Do you really want to create label print jobs for %1 %2?', Comment = '%1 %2';
    begin
        if not HideDialog_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreatePrintJobLbl, Text001_P, DocumentNo_P), false) then
                exit(false);
        exit(true);
    end;

    local procedure CreateTempLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobHeader2_PT: Record "BET FN Label Print Job Header")
    begin
        LabelPrintJobHeader_PT.Reset();
        LabelPrintJobHeader_PT.Init();
        LabelPrintJobHeader_PT := LabelPrintJobHeader2_PT;
        LabelPrintJobHeader_PT.Insert();
    end;

    local procedure CreateNewLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobHeader2_PT: Record "BET FN Label Print Job Header"; var LabelTypeCode_P: Code[10]; LabelTypeCode2_P: Code[10]): Boolean
    var
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateNewLabelPrintJobHeader(LabelPrintJobHeader_PT, LabelPrintJobHeader2_PT, LabelTypeCode_P, LabelTypeCode2_P, IsHandled, Result);
        if IsHandled then
            exit(Result);

        LabelPrintJobHeader_PT.Reset();
        LabelPrintJobHeader_PT.SetRange("Label Type", LabelTypeCode2_P);
        if LabelPrintJobHeader_PT.FindFirst() then begin
            LabelPrintJobHeader2_PT.Get(LabelPrintJobHeader_PT."No.");
            Result := false;
        end else begin
            LabelTypeCode_P := LabelTypeCode2_P;
            Result := true;
        end;

        OnAfterCreateNewLabelPrintJobHeader(LabelPrintJobHeader_PT, LabelPrintJobHeader2_PT, LabelTypeCode_P, LabelTypeCode2_P, Result);
        exit(Result);
    end;

    local procedure SetTrackingFromReservationEntry(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; SourceType_P: Integer; SourceSubtype_P: Integer; SourceID_P: Code[20]; SourceRefNo_P: Integer; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; Positive_P: Boolean)
    var
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        ReservationEntry_LT: Record "Reservation Entry";
        IsHandled_L: Boolean;
    begin
        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Source Type", "Source Subtype", "Reservation Status", "Expected Receipt Date");
        ReservationEntry_LT.SetRange("Source Type", SourceType_P);
        ReservationEntry_LT.SetRange("Source Subtype", SourceSubtype_P);
        ReservationEntry_LT.SetRange("Source ID", SourceID_P);
        ReservationEntry_LT.SetRange("Source Ref. No.", SourceRefNo_P);
        ReservationEntry_LT.SetRange("Item No.", ItemNo_P);
        ReservationEntry_LT.SetRange("Variant Code", VariantCode_P);
        ReservationEntry_LT.SetRange("Location Code", LocationCode_P);
        ReservationEntry_LT.SetRange(Positive, Positive_P);
        if Positive_P then
            ReservationEntry_LT.SetFilter(Quantity, '>%1', 0)
        else
            ReservationEntry_LT.SetFilter(Quantity, '<%1', 0);
        OnBeforeFindReservationEntry(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, ReservationEntry_LT);
        if ReservationEntry_LT.FindSet(true) then
            repeat
                IsHandled_L := false;
                OnBeforeCreateTrackingFromReservationEntry(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, ReservationEntry_LT, IsHandled_L);
                if not IsHandled_L then
                    CreateLabelPrintJobTrackingLine(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, LabelPrintJobTrackingLine_LT, ReservationEntry_LT."Serial No.", ReservationEntry_LT."Lot No.",
                                                    Abs(ReservationEntry_LT.Quantity));
            until ReservationEntry_LT.Next() = 0;
    end;

    local procedure SetTrackingFromItemEntryRelation(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    var
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        ItemEntryRelation_LT: Record "Item Entry Relation";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        IsHandled_L: Boolean;
    begin
        ItemEntryRelation_LT.Reset();
        ItemEntryRelation_LT.SetCurrentKey("Source ID", "Source Type");
        ItemEntryRelation_LT.SetRange("Source Type", SourceType_P);
        ItemEntryRelation_LT.SetRange("Source Subtype", SourceSubtype_P);
        ItemEntryRelation_LT.SetRange("Source ID", SourceNo_P);
        ItemEntryRelation_LT.SetRange("Source Ref. No.", SourceLineNo_P);
        OnBeforeFindItemEntryRelation(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, ItemEntryRelation_LT);
        if ItemEntryRelation_LT.FindSet(true) then
            repeat
                IsHandled_L := false;
                OnBeforeCreateTrackingFromItemEntryRelation(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, ItemEntryRelation_LT, IsHandled_L);
                if not IsHandled_L then begin
                    ItemLedgerEntry_LT.Get(ItemEntryRelation_LT."Item Entry No.");
                    CreateLabelPrintJobTrackingLine(LabelPrintJobHeader_PT, LabelPrintJobLine_PT, LabelPrintJobTrackingLine_LT, ItemEntryRelation_LT."Serial No.", ItemEntryRelation_LT."Lot No.", ItemLedgerEntry_LT.Quantity);
                end;
            until ItemEntryRelation_LT.Next() = 0;
    end;

    #endregion Locals

    procedure CreatePrintJobFromPriceNotifications(BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer")
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        UserSetup: Record "User Setup";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        BETFNLabelPrintJob: Page "BET FN Label Print Job";
        CustPriceGroup: Code[10];
        LineNo: Integer;
    begin
        LineNo := 10000;

        if BETFNPriceMgtHeader.Get(BETFNPriceNotifBuffer."Document No.") then
            CustPriceGroup := BETFNPriceMgtHeader."Customer Price Group"
        else begin
            BETFNPostedPriceMgtHeader.SetRange("Source Document No.", BETFNPriceNotifBuffer."Document No.");
            if BETFNPostedPriceMgtHeader.FindLast() then
                CustPriceGroup := BETFNPostedPriceMgtHeader."Default Customer Price Group";
        end;
        CustomerPriceGroup.Get(CustPriceGroup);
        Item.Get(BETFNPriceNotifBuffer."Item No.");
        Item.TestField("BET FN Label Type");

        UserSetup.Get(UserId());
        UserSetup.TestField("BET FN Default Printer Name");

        //Use source fields from BET FN Price Notif. Entry (5079319)
        BETFNPriceNotifEntry.Reset();
        BETFNPriceNotifEntry.SetCurrentKey("Location Code", "Document No.", "Item No.", "Colour Code");
        BETFNPriceNotifEntry.SetRange("Location Code", BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), true));
        BETFNPriceNotifEntry.SetRange("Entry No.", BETFNPriceNotifBuffer."Source Entry No.");
        BETFNPriceNotifEntry.FindFirst(); // must exist

        BETFNLabelPrintJobHeader.Reset();
        BETFNLabelPrintJobHeader.SetRange("Source Type", Database::"BET FN Price Notif. Entry");
        BETFNLabelPrintJobHeader.SetRange("Source No.", Format(BETFNPriceNotifEntry."Entry No."));

        if BETFNLabelPrintJobHeader.IsEmpty() then begin
            Clear(BETFNLabelPrintJobHeader);
            BETFNLabelPrintJobMgt.CreateLabelPrintJobHeader(BETFNLabelPrintJobHeader, Database::"BET FN Price Notif. Entry", 0, Format(BETFNPriceNotifEntry."Entry No."), Item."BET FN Label Type", UserSetup."BET FN Default Printer Name", BETFNPriceNotifBuffer."Location Code",
            CustomerPriceGroup."BET FN Currency Code", BETFNLabelPrintJobHeader."Sales Type"::"Customer Price Group", CustomerPriceGroup.Code, WorkDate());

            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", BETFNPriceNotifBuffer."Item No.");
            ItemVariant.SetRange("BET FN Colour", BETFNPriceNotifBuffer."Colour Code");
            if ItemVariant.FindSet(true) then
                repeat
                    BETFNLabelPrintJobMgt.CreateLabelPrintJobLine(BETFNLabelPrintJobHeader, BETFNLabelPrintJobLine, LineNo, Database::"BET FN Price Notif. Entry", 0, Format(BETFNPriceNotifEntry."Entry No."), 0, 0, BETFNPriceNotifBuffer."Item No.", ItemVariant.Code, '',
                     BETFNPriceNotifBuffer.Inventory, BETFNPriceNotifBuffer."Location Code", '', '', BETFNPriceNotifBuffer."New Gross Sales Price", BETFNPriceNotifBuffer."New Gross Sales Price", '');
                    LineNo += 10000;
                until ItemVariant.Next() = 0;
        end;

        BETFNLabelPrintJob.SetTableView(BETFNLabelPrintJobHeader);
        BETFNLabelPrintJob.SetRecord(BETFNLabelPrintJobHeader);
        BETFNLabelPrintJob.Run();
    end;

    procedure CreateMultiplePrintJobsFromPriceNotifications(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer")
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        UserSetup: Record "User Setup";
        BETFNLabelPrintJobs: Page "BET FN Label Print Jobs";
        CustPriceGroup: Code[10];
        LineNo: Integer;
        FilterText: Text;
    begin
        BETFNPriceNotifBuffer.Reset();
        if BETFNPriceNotifBuffer.FindSet() then
            repeat
                LineNo := 10000;

                if BETFNPriceMgtHeader.Get(BETFNPriceNotifBuffer."Document No.") then
                    CustPriceGroup := BETFNPriceMgtHeader."Customer Price Group"
                else begin
                    BETFNPostedPriceMgtHeader.SetRange("Source Document No.", BETFNPriceNotifBuffer."Document No.");
                    if BETFNPostedPriceMgtHeader.FindLast() then
                        CustPriceGroup := BETFNPostedPriceMgtHeader."Default Customer Price Group";
                end;
                CustomerPriceGroup.Get(CustPriceGroup);

                Item.Get(BETFNPriceNotifBuffer."Item No.");
                Item.TestField("BET FN Label Type");

                UserSetup.Get(UserId());
                UserSetup.TestField("BET FN Default Printer Name");

                // Use Source Fields from "BET FN Price Notif. Entry", because is not an temporary table
                BETFNPriceNotifEntry.Reset();
                BETFNPriceNotifEntry.Get(BETFNPriceNotifBuffer."Source Entry No."); //must exist

                BETFNLabelPrintJobHeader.Reset();
                BETFNLabelPrintJobHeader.SetRange("Source Type", Database::"BET FN Price Notif. Entry");
                BETFNLabelPrintJobHeader.SetRange("Source No.", Format(BETFNPriceNotifEntry."Entry No."));

                if BETFNLabelPrintJobHeader.IsEmpty() then begin
                    Clear(BETFNLabelPrintJobHeader);
                    CreateLabelPrintJobHeader(BETFNLabelPrintJobHeader, Database::"BET FN Price Notif. Entry", 0, Format(BETFNPriceNotifEntry."Entry No."), Item."BET FN Label Type", UserSetup."BET FN Default Printer Name", BETFNPriceNotifBuffer."Location Code",
                    CustomerPriceGroup."BET FN Currency Code", BETFNLabelPrintJobHeader."Sales Type"::"Customer Price Group", CustomerPriceGroup.Code, WorkDate());

                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", BETFNPriceNotifBuffer."Item No.");
                    ItemVariant.SetRange("BET FN Colour", BETFNPriceNotifBuffer."Colour Code");

                    if ItemVariant.FindSet(false) then
                        repeat
                            CreateLabelPrintJobLine(BETFNLabelPrintJobHeader, BETFNLabelPrintJobLine, LineNo, Database::"BET FN Price Notif. Entry", 0, Format(BETFNPriceNotifEntry."Entry No."), 0, 0, BETFNPriceNotifBuffer."Item No.", ItemVariant.Code, '',
                            BETFNPriceNotifBuffer.Inventory, BETFNPriceNotifBuffer."Location Code", '', '', BETFNPriceNotifBuffer."New Gross Sales Price", BETFNPriceNotifBuffer."New Gross Sales Price", '');
                            LineNo += 10000;
                        until ItemVariant.Next() = 0;
                end else
                    BETFNLabelPrintJobHeader.FindFirst();

                if FilterText = '' then
                    FilterText := BETFNLabelPrintJobHeader."No."
                else
                    FilterText += '|' + BETFNLabelPrintJobHeader."No.";
            until BETFNPriceNotifBuffer.Next() = 0;

        BETFNLabelPrintJobHeader.Reset();
        BETFNLabelPrintJobHeader.SetFilter("No.", FilterText);
        BETFNLabelPrintJobs.SetTableView(BETFNLabelPrintJobHeader);
        BETFNLabelPrintJobs.Run();
    end;

    procedure CreatePrintJobFromItemVariant(ItemVariant: Record "Item Variant")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        TempSalesLine: Record "Sales Line" temporary;
        UserSetup: Record "User Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        SalesPriceCalcFunctions: Codeunit "BET FN Sales Price Calc Funcs";
        SalesCode: Code[10];
        LineNo: Integer;
    begin
        Item.Get(ItemVariant."Item No.");
        Item.TestField("BET FN Label Type");

        UserSetup.Get(UserId());
        UserSetup.TestField("BET FN Default Printer Name");

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        SalesCode := BETFNFashionSetup."Retail Price Group";

        CustomerPriceGroup.Get(SalesCode);

        Clear(BETFNLabelPrintJobHeader);
        CreateLabelPrintJobHeader(BETFNLabelPrintJobHeader, Database::"Item Variant", 0, ItemVariant.Code, Item."BET FN Label Type", UserSetup."BET FN Default Printer Name", '',
        CustomerPriceGroup."BET FN Currency Code", BETFNLabelPrintJobHeader."Sales Type"::"Customer Price Group", SalesCode, WorkDate());

        Clear(TempSalesLine);
        Clear(SalesPriceCalcFunctions);

        SalesPriceCalcFunctions.GetSalesPrice_FN(TempSalesLine, '', ItemVariant."Item No.", ItemVariant, '', '', '',
                                              SalesCode,
                                              WorkDate());
        LineNo := 10000;
        CreateLabelPrintJobLine(BETFNLabelPrintJobHeader, BETFNLabelPrintJobLine, LineNo, Database::"Item Variant", 0, ItemVariant.Code, 0, 0, ItemVariant."Item No.", ItemVariant.Code, '',
                  1, '', '', '', TempSalesLine."Unit Price", TempSalesLine."Unit Price", '');

        Release(BETFNLabelPrintJobHeader, true);
        Commit(); // persist the released print job before creating the notification
        CreateNotification(BETFNLabelPrintJobHeader."No.");
        Page.Run(Page::"BET FN Label Print Job", BETFNLabelPrintJobHeader);

        Preview(BETFNLabelPrintJobHeader);
    end;

    local procedure CreateNotification(DocumentNo: Code[20])
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        MyNotification: Notification;
        DocCreatedMsg: Label '%1 %2 has been created.', Comment = '%1 %2';
    begin
        MyNotification.Message := StrSubstNo(DocCreatedMsg, BETFNLabelPrintJobHeader.TableCaption(), DocumentNo);
        MyNotification.Send();
    end;

    /// <summary>
    /// will Complete the Price Notification Entry automatically after printing the label if taht is specified in the Storemanager Setup.
    /// [price-management]
    /// </summary>
    /// <param name="BETFNLabelPrintJobHeader"></param>
    local procedure CompletePriceNotifications(BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        SourceNoAsInteger: Integer;
        EvaluateErr: Label 'Could not evaluate the Source No. of the Label Print Job Line "%1".', Comment = '%1';
        LocationFilter: Text;
    begin
        if not BETFNMobStoremanagerSetup.Get() then
            exit;
        if not BETFNMobStoremanagerSetup."Price Notif. auto complete" then
            exit;

        if BETFNLabelPrintJobHeader."Source Type" <> Database::"BET FN Price Notif. Entry" then
            exit;

        BETFNLabelPrintJobLine.Reset();
        BETFNLabelPrintJobLine.SetRange("Document No.", BETFNLabelPrintJobHeader."No.");
        BETFNLabelPrintJobLine.SetRange("Source Type", Database::"BET FN Price Notif. Entry");

        if not BETFNLabelPrintJobLine.FindSet() then
            exit;

        BETFNPriceNotifEntry.ReadIsolation := BETFNPriceNotifEntry.ReadIsolation::UpdLock;
        LocationFilter := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), true);

        repeat
            BETFNPriceNotifEntry.Reset();
            if not Evaluate(SourceNoAsInteger, BETFNLabelPrintJobLine."Source No.") then
                Error(EvaluateErr);
            BETFNPriceNotifEntry.Get(SourceNoAsInteger);
            BETFNPriceNotifEntry.Validate(Status, BETFNPriceNotifEntry.Status::Completed);
            BETFNPriceNotifEntry.Modify();
        until BETFNLabelPrintJobLine.Next() = 0;
    end;

    procedure VerifyFashionAttributes(var BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line"; CalledByFieldNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemVariant: Record "Item Variant";
        SizesAssigned: Record "BET FN Sizes Assigned";
    begin
        // Get() Size Run, Size, Colour, Item Variant for given attributes
        if BETFNLabelPrintJobLine."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo in [BETFNLabelPrintJobLine.FieldNo("Variant Code"), BETFNLabelPrintJobLine.FieldNo(GTIN)]:
                if BETFNLabelPrintJobLine."Variant Code" <> '' then begin
                    ItemVariant.Get(BETFNLabelPrintJobLine."Item No.", BETFNLabelPrintJobLine."Variant Code");
                    BETFNLabelPrintJobLine."Size Run" := ItemVariant."BET FN Size Run";
                    BETFNLabelPrintJobLine.Size := ItemVariant."BET FN Size";
                    BETFNLabelPrintJobLine.Colour := ItemVariant."BET FN Colour";
                    BETFNColoursAssigned.Get(ItemVariant."Item No.", ItemVariant."BET FN Colour");
                    BETFNLabelPrintJobLine."Colour Description" := BETFNColoursAssigned."Colour Description";
                    SizesAssigned.Get(ItemVariant."BET FN Size Run", ItemVariant."BET FN Size");
                    BETFNLabelPrintJobLine."Size Sequence" := SizesAssigned.Sequence;
                    if SizesAssigned."Print Size" <> '' then
                        BETFNLabelPrintJobLine."Print Size" := SizesAssigned."Print Size"
                    else
                        BETFNLabelPrintJobLine."Print Size" := BETFNLabelPrintJobLine.Size;
                    GetSalesPriceForLabelPrintJobLine(BETFNLabelPrintJobLine);
                end else begin
                    BETFNLabelPrintJobLine."Size Run" := '';
                    BETFNLabelPrintJobLine.Size := '';
                    BETFNLabelPrintJobLine.Colour := '';
                    BETFNLabelPrintJobLine."Colour Description" := '';
                    BETFNLabelPrintJobLine."Size Sequence" := 0;
                    BETFNLabelPrintJobLine."Print Size" := '';
                    BETFNLabelPrintJobLine.GTIN := '';
                    BETFNLabelPrintJobLine."Unit Price" := 0;
                    BETFNLabelPrintJobLine."Label Price (LCY)" := 0;
                end;
            (CalledByFieldNo = BETFNLabelPrintJobLine.FieldNo("Size Run")) or
            (CalledByFieldNo = BETFNLabelPrintJobLine.FieldNo("Size")) or
            (CalledByFieldNo = BETFNLabelPrintJobLine.FieldNo("Colour")):
                begin
                    if (BETFNLabelPrintJobLine."Size Run" <> '') and (BETFNLabelPrintJobLine.Size <> '') and (BETFNLabelPrintJobLine.Colour <> '') then begin
                        GetItemVariant(ItemVariant, BETFNLabelPrintJobLine."Item No.", BETFNLabelPrintJobLine."Size Run", BETFNLabelPrintJobLine.Size, BETFNLabelPrintJobLine.Colour, true);
                        if ItemVariant.Code <> BETFNLabelPrintJobLine."Variant Code" then
                            BETFNLabelPrintJobLine.Validate("Variant Code", ItemVariant.Code);
                    end else
                        if BETFNLabelPrintJobLine."Variant Code" <> '' then
                            BETFNLabelPrintJobLine.Validate("Variant Code", '');

                    if CalledByFieldNo = BETFNLabelPrintJobLine.FieldNo(Colour) then
                        if BETFNLabelPrintJobLine.Colour <> '' then begin
                            BETFNColoursAssigned.Get(BETFNLabelPrintJobLine."Item No.", BETFNLabelPrintJobLine.Colour);
                            BETFNLabelPrintJobLine."Colour Description" := BETFNColoursAssigned."Colour Description";
                        end else
                            BETFNLabelPrintJobLine."Colour Description" := '';
                end;
        end;
    end;

    local procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    #region IntegrationEvents

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobFromPurchaseOrder(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean; var Release_P: Boolean; var Print_P: Boolean; var OpenCard_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobHeaderFromPurchaseOrder(PurchaseHeader_PT: Record "Purchase Header"; PurchaseLine_PT: Record "Purchase Line"; var LabelTypeCode_P: Code[10]; var PrinterName_P: Text; var LocationCode_P: Code[10]; var CurrencyCode_P: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobLineFromPurchaseOrder(PurchaseHeader_PT: Record "Purchase Header"; PurchaseLine_PT: Record "Purchase Line"; var CurrencyCode_P: Code[10]; var Quantity_P: Decimal; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobFromWarehouseReceipt(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var HideDialog_P: Boolean; var Release_P: Boolean; var Print_P: Boolean; var OpenCard_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobHeaderFromWarehouseReceipt(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var LabelTypeCode_P: Code[10]; var PrinterName_P: Text; var LocationCode_P: Code[10]; var CurrencyCode_P: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobLineFromWarehouseReceipt(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var CurrencyCode_P: Code[10]; var Quantity_P: Decimal; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobFromPostedWarehouseReceipt(var PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; var HideDialog_P: Boolean; var Release_P: Boolean; var Print_P: Boolean; var OpenCard_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobHeaderFromPostedWarehouseReceipt(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; var LabelTypeCode_P: Code[10]; var PrinterName_P: Text; var LocationCode_P: Code[10]; var CurrencyCode_P: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobLineFromPostedWarehouseReceipt(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; var CurrencyCode_P: Code[10]; var Quantity_P: Decimal; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobFromSalesOrder(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean; var Release_P: Boolean; var Print_P: Boolean; var OpenCard_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobHeaderFromSalesOrder(SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; var LabelTypeCode_P: Code[10]; var PrinterName_P: Text; var LocationCode_P: Code[10]; var CurrencyCode_P: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobLineFromSalesOrder(SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; var CurrencyCode_P: Code[10]; var Quantity_P: Decimal; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobFromWarehouseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var HideDialog_P: Boolean; var Release_P: Boolean; var Print_P: Boolean; var OpenCard_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobHeaderFromWarehouseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var LabelTypeCode_P: Code[10]; var PrinterName_P: Text; var LocationCode_P: Code[10]; var CurrencyCode_P: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobLineFromWarehouseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var CurrencyCode_P: Code[10]; var Quantity_P: Decimal; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobFromPriceManagement(var PriceManagement_PT: Record "BET FN Price Mgt Header"; var HideDialog_P: Boolean; var Release_P: Boolean; var Print_P: Boolean; var OpenCard_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobHeaderFromPriceManagement(PriceManagement_PT: Record "BET FN Price Mgt Header"; PriceManagementDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var LabelTypeCode_P: Code[10]; var PrinterName_P: Text; var LocationCode_P: Code[10]; var CurrencyCode_P: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobLineFromPriceManagement(PriceManagement_PT: Record "BET FN Price Mgt Header"; PriceManagementDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var CurrencyCode_P: Code[10]; var Quantity_P: Decimal; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenInventoryQueryFromPriceManagement(var LabelPrintJobInventory_LQ: Query "BET FN Label Print Job Invt"; LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header";
                                                                                                     PriceManagement_PT: Record "BET FN Price Mgt Header";
                                                                                                     PriceManagementDetailLine_PT: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenBinContentQueryFromPriceManagement(var LabelPrintJobBinContent_LQ: Query "BET FN Label Prt Job Bin Ctnt"; LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; PriceManagement_PT: Record "BET FN Price Mgt Header"; PriceManagementDetailLine_PT: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanBarcode(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var Barcode_P: Text; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobLinesFromInventory(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSalesPrice(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; var UnitPrice_P: Decimal; var LabelPrice_P: Decimal; UOMCode_P: Code[10]; SalesType_P: Option Customer,"Customer Price Group","All Customers",Campaign; SalesCode_P: Code[20]; SalesPriceDate_P: Date; CurrencyCode_P: Code[10]; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindReservationEntry(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; var ReservationEntry_PT: Record "Reservation Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindItemEntryRelation(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; var ItemEntryRelation_PT: Record "Item Entry Relation")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateTrackingFromReservationEntry(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; ReservationEntry_PT: Record "Reservation Entry"; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateTrackingFromItemEntryRelation(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; ItemEntryRelation_PT: Record "Item Entry Relation"; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateLabelPrintJobLine(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateLabelPrintJobTrackingLine(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; var LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleaseLabelPrintJob(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var IsHandled_P: Boolean; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReOpenLabelPrintJob(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var IsHandled_P: Boolean; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintLabelPrintJob(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var IsHandled_P: Boolean; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePreviewLabelPrintJob(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnReleaseLabelPrintjobLine(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckLabelPrintjobLine(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; var IsHandled_P: Boolean; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnReOpenLabelPrintjobLine(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPrintSelfPrinting(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelType_PT: Record "BET FN Label Type"; HideDialog_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPrintTextExport(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelType_PT: Record "BET FN Label Type"; HideDialog_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPrintUnknownProcess(LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; LabelType_PT: Record "BET FN Label Type"; HideDialog_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReleaseLabelPrintJob(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReOpenLabelPrintJob(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPrintLabelPrintJob(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; HideDialog_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; LabelTypeCode_P: Code[10]; PrinterName_P: Text; LocationCode_P: Code[10]; CurrencyCode_P: Code[10]; SalesType_P: Option Customer,"Customer Price Group","All Customers",Campaign; SalesCode_P: Code[20]; SalesPriceDate_P: Date; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfPrintJobExistsFN(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; Location_PT: Record Location; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSetPurchaseLines(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobHeader2_PT: Record "BET FN Label Print Job Header"; var LabelTypeCode_P: Code[10]; LabelTypeCode2_P: Code[10]; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateNewLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "BET FN Label Print Job Header"; var LabelPrintJobHeader2_PT: Record "BET FN Label Print Job Header"; var LabelTypeCode_P: Code[10]; var LabelTypeCode2_P: Code[10]; var Result: Boolean)
    begin
    end;

    #endregion IntegrationEvents
}