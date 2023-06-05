/// <summary>
/// [general-transfer]
/// Modules: 
/// </summary>
codeunit 5079345 "BET FN TransfOrd Without Trans"
{

    // MTH 26.04.2013 - Keine akt. Artikelposten, wenn Umlagerung aus Sollbestandsnachsortierung.
    // USC 11.10.2013 - in Funktion PostItemJnlLine auch Feld "Dimension Set ID" füllen.
    // FL  29.09.2014 - DIM vom Lagerort.
    // FL  29.09.2014 - Brutto VK-Preis.
    // CZ  22.04.2015 Geschäftsbuchungsgruppe mit durchbuchen.
    // TK  30.06.2015 - Ticket 459 Sourcefelder durchbuchen.
    // TK  08.07.2015 - Ticket 459 Sourcefelder durchbuchen.
    // SF  30.05.2016 - Source Felder auf Köpfe.
    // TJ  08.02.2017 - Innercompany Umlagerungen, die über VK- und EK-Rechnung gehen müssen.
    // DAN 08.11.2017 - Artikelpostenverbindung für Umlagerungseingang schreiben und Reservierungsposten löschen nach Buchung.
    // USC 21.03.2018 - notwendige Anpassungen nach Upgrade auf NAV 2018.
    // CLI 09.12.2018 - Code im Zuge Upgrade BC 130 CU1 auskommentiert.
    // CLI 04.07.2019 - Code-Isolierung: FN-Code auskommentiert.
    // SKe 25.08.2021 - Bug #15253 Do not post whse entries for transfer lines with qty. to ship = 0.

    Permissions = TableData "Item Entry Relation" = i;
    TableNo = "Transfer Header";

    trigger OnRun()
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        Inbound_L: Boolean;
        PostingType_L: Option Shipment,Receipt,WithoutTransit;
    begin
        OnBeforePostTransferWithoutTransit(Rec);

        // Innercompany Umlagerungen: Es wird keine Umlagerung gebucht, sondern über VK- und EK-Rechnung gebucht.
        PostAsInnercompany_G := InnercompanyPostingMgt_LC.IsSalesNeeded(Rec, Inbound_L, PostingType_L::WithoutTransit);
        if PostAsInnercompany_G then
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(Rec, Inbound_L, PostingType_L::WithoutTransit);

        FashionPostShipment(Rec);

        OnAfterPostTransferWithoutTransit(Rec, TransShptHeader_GT, TransRcptHeader_GT);
    end;

    var
        GLEntry_GT: Record "G/L Entry";
        InventoryPostingSetup_GT: Record "Inventory Posting Setup";
        InvtSetup_GT: Record "Inventory Setup";
        TempItemEntryRelation_GTT: Record "Item Entry Relation" temporary;
        ItemJnlLine_GT: Record "Item Journal Line";
        Location_GT: Record Location;
        NoSeriesLine_GT: Record "No. Series Line";
        PostedWhseShptHeader_GT: Record "Posted Whse. Shipment Header";
        PostedWhseShptLine_GT: Record "Posted Whse. Shipment Line";
        TempHandlingSpecification_GT: Record "Tracking Specification" temporary;
        TempWhseSplitSpecification_GT: Record "Tracking Specification" temporary;
        TransferHeader_GT: Record "Transfer Header";
        TransHeader_GT: Record "Transfer Header";
        TransferLine_PT: Record "Transfer Line";
        TransLine2_GT: Record "Transfer Line";
        TransRcptHeader_GT: Record "Transfer Receipt Header";
        TransRcptLine_GT: Record "Transfer Receipt Line";
        TransShptHeader_GT: Record "Transfer Shipment Header";
        TempWhseRcptHeader_GTT: Record "Warehouse Receipt Header" temporary;
        WhseRqst_GT: Record "Warehouse Request";
        WhseShptHeader_GT: Record "Warehouse Shipment Header";
        TempWhseShptHeader_GT: Record "Warehouse Shipment Header" temporary;
        WhseShptLine_GT: Record "Warehouse Shipment Line";
        InvtAdjmt_GC: Codeunit "Inventory Adjustment";
        ItemJnlPostLine_GC: Codeunit "Item Jnl.-Post Line";
        ReserveTransLine_GC: Codeunit "Transfer Line-Reserve";
        WhsePostShpt_GC: Codeunit "Whse.-Post Shipment";
        WhseTransferRelease_GC: Codeunit "Whse.-Transfer Release";
        HideValidationDialog_G: Boolean;
        InvtPickPutaway_G: Boolean;
        PostAsInnercompany_G: Boolean;
        WhsePosting_G: Boolean;
        WhsePostingReceipt_G: Boolean;
        WhseReceive_G: Boolean;
        WhseShip_G: Boolean;
        SourceCode_G: Code[10];
        OriginalQuantity_G: Decimal;
        OriginalQuantityBase_G: Decimal;
        Window_G: Dialog;
        WhseReference_G: Integer;
        PostingTransferLinesLbl: Label 'Posting transfer lines     #2######', Comment = '%2';
        NothingToPostErr: Label 'There is nothing to post.';
        OrderMustBeCompleteShipmentErr: Label 'This order must be a complete shipment.';
        TransferOrderLbl: Label 'Transfer Order %1', Comment = '%1';
        WhseHandlingRequiredForTransferOrderErr: Label 'Warehouse handling is required for Transfer order = %1, %2 = %3.', Comment = '%1 %2 %3';

    procedure FashionPostShipment(var Rec_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
        SourceCodeSetup_LT: Record "Source Code Setup";
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        UpdateAnalysisView_LC: Codeunit "Update Analysis View";
        UpdateItemAnalysisView_LC: Codeunit "Update Item Analysis View";
        WHSPostWhseJnlLineBatch_LC: Codeunit "BET FN Whse Posting Mgt";
        LineCount_L: Integer;
        NextLineNo_L: Integer;
        IsHandled: Boolean;
    begin
        if Rec_PT.Status = Rec_PT.Status::Open then begin
            Codeunit.Run(Codeunit::"Release Transfer Document", Rec_PT);
            Rec_PT.Status := Rec_PT.Status::Open;
            Rec_PT.Modify();
            Rec_PT.Status := Rec_PT.Status::Released;
        end;

        TransferHeader_GT := Rec_PT;

        TempItemEntryRelation_GTT.DeleteAll();

        TransHeader_GT := Rec_PT;
        TransHeader_GT.SetHideValidationDialog(HideValidationDialog_G);

        TransHeader_GT.TestField(TransHeader_GT."Transfer-from Code");
        TransHeader_GT.TestField(TransHeader_GT."Transfer-to Code");
        TransHeader_GT.TestField(TransHeader_GT."In-Transit Code", '');
        TransHeader_GT.TestField(TransHeader_GT.Status, TransHeader_GT.Status::Released);

        WHSPostWhseJnlLineBatch_LC.TransOrderPostWithoutTransPreparePosting(TransHeader_GT);

        TransHeader_GT.TestField(TransHeader_GT."Posting Date");

        WhseReference_G := TransHeader_GT."Posting from Whse. Ref.";
        TransHeader_GT."Posting from Whse. Ref." := 0;

        if (TransHeader_GT."Shipping Advice" = TransHeader_GT."Shipping Advice"::Complete) then
            if not GetShippingAdvice() then
                Error(OrderMustBeCompleteShipmentErr);

        TransferLine_PT.Reset();
        TransferLine_PT.SetRange("Document No.", TransHeader_GT."No.");
        TransferLine_PT.SetRange("Derived From Line No.", 0);
        TransferLine_PT.SetFilter(Quantity, '<>0');
        TransferLine_PT.SetFilter("Qty. to Ship", '<>0');
        if not TransferLine_PT.Find('-') then
            Error(NothingToPostErr);

        WhseShip_G := TempWhseShptHeader_GT.Find('-');
        InvtPickPutaway_G := WhseReference_G <> 0;

        GetLocation(TransHeader_GT."Transfer-from Code");
        if Location_GT."Bin Mandatory" and not (WhseShip_G or InvtPickPutaway_G) then
            WhsePosting_G := true;

        if GuiAllowed then begin
            Window_G.Open(
              '#1#################################\\' +
              PostingTransferLinesLbl);
            Window_G.Update(1, StrSubstNo(TransferOrderLbl, TransHeader_GT."No."));
        end;

        SourceCodeSetup_LT.Get();
        SourceCode_G := SourceCodeSetup_LT.Transfer;
        InvtSetup_GT.Get();
        InvtSetup_GT.TestField("Posted Transfer Shpt. Nos.");

        IsHandled := false;
        OnBeforeCheckInventoryPostingTransferFromLocation(TransHeader_GT, IsHandled);

        if not IsHandled then begin
            InventoryPostingSetup_GT.SetRange("Location Code", TransHeader_GT."Transfer-from Code");
            InventoryPostingSetup_GT.Find('-');
        end;

        IsHandled := false;
        OnBeforeCheckInventoryPostingTransferToLocation(TransHeader_GT, IsHandled);

        if not IsHandled then begin
            InventoryPostingSetup_GT.SetRange("Location Code", TransHeader_GT."Transfer-to Code");
            InventoryPostingSetup_GT.Find('-');
        end;

        if TransHeader_GT.RecordLevelLocking() then begin
            NoSeriesLine_GT.LockTable();
            if NoSeriesLine_GT.Find('+') then;
            if InvtSetup_GT."Automatic Cost Posting" then begin
                GLEntry_GT.LockTable();
                if GLEntry_GT.Find('+') then;
            end;
        end;

        InsertTransShptHeader(TransHeader_GT);

        if InvtSetup_GT."Copy Comments Order to Shpt." then
            CopyCommentLines(Enum::"Inventory Comment Document Type"::"Transfer Order", Enum::"Inventory Comment Document Type"::"Posted Transfer Shipment", TransHeader_GT."No.", TransShptHeader_GT."No.");

        if WhseShip_G then begin
            WhseShptHeader_GT.Get(TempWhseShptHeader_GT."No.");
            WhsePostShpt_GC.CreatePostedShptHeader(PostedWhseShptHeader_GT, WhseShptHeader_GT, TransShptHeader_GT."No.", TransHeader_GT."Posting Date");
        end;
        // Insert shipment lines
        LineCount_L := 0;

        if WhseShip_G then
            PostedWhseShptLine_GT.LockTable();
        if InvtPickPutaway_G then
            WhseRqst_GT.LockTable();

        TransferLine_PT.SetRange(Quantity);
        TransferLine_PT.SetRange("Qty. to Ship");
        if TransferLine_PT.Find('-') then
            repeat
                LineCount_L := LineCount_L + 1;
                Window_G.Update(2, LineCount_L);

                if TransferLine_PT."Item No." <> '' then begin
                    Item_LT.Get(TransferLine_PT."Item No.");
                    Item_LT.TestField(Blocked, false);
                end;

                InsertTransShptLine(TransShptHeader_GT, TransferLine_PT);

            until TransferLine_PT.Next() = 0;

        InvtSetup_GT.Get();
        if InvtSetup_GT."Automatic Cost Adjustment" <>
           InvtSetup_GT."Automatic Cost Adjustment"::Never
        then begin
            InvtAdjmt_GC.SetProperties(true, InvtSetup_GT."Automatic Cost Posting");
            InvtAdjmt_GC.MakeMultiLevelAdjmt();
        end;


        if WhseShip_G then
            WhseShptLine_GT.LockTable();

        TransferLine_PT.LockTable();
        TransferLine_PT.SetFilter(Quantity, '<>0');
        TransferLine_PT.SetFilter("Qty. to Ship", '<>0');
        if TransferLine_PT.Find('-') then begin
            NextLineNo_L := AssignLineNo(TransferLine_PT."Document No.");
            repeat
                if TransferLine_PT."In-Transit Code" <> '' then begin
                    TransLine2_GT.Init();
                    TransLine2_GT := TransferLine_PT;
                    TransLine2_GT."Transfer-from Code" := TransferLine_PT."In-Transit Code";
                    TransLine2_GT."In-Transit Code" := '';
                    TransLine2_GT."Derived From Line No." := TransferLine_PT."Line No.";
                    TransLine2_GT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 10000;
                    TransLine2_GT.Quantity := TransferLine_PT."Qty. to Ship";
                    TransLine2_GT."Quantity (Base)" := TransferLine_PT."Qty. to Ship (Base)";
                    TransLine2_GT."Qty. to Ship" := TransLine2_GT.Quantity;
                    TransLine2_GT."Qty. to Ship (Base)" := TransLine2_GT."Quantity (Base)";
                    TransLine2_GT."Qty. to Receive" := TransLine2_GT.Quantity;
                    TransLine2_GT."Qty. to Receive (Base)" := TransLine2_GT."Quantity (Base)";
                    TransLine2_GT."Quantity Shipped" := 0;
                    TransLine2_GT."Qty. Shipped (Base)" := 0;
                    TransLine2_GT."Quantity Received" := 0;
                    TransLine2_GT."Qty. Received (Base)" := 0;
                    TransLine2_GT."Qty. in Transit" := 0;
                    TransLine2_GT."Qty. in Transit (Base)" := 0;
                    TransLine2_GT."Outstanding Quantity" := TransLine2_GT.Quantity;
                    TransLine2_GT."Outstanding Qty. (Base)" := TransLine2_GT."Quantity (Base)";
                    TransLine2_GT.Insert();

                    TransferTracking(TransferLine_PT, TransLine2_GT, TransferLine_PT."Qty. to Ship (Base)");
                end;

                TransferLine_PT.Validate("Quantity Shipped", TransferLine_PT."Quantity Shipped" + TransferLine_PT."Qty. to Ship");

                TransferLine_PT.Modify();
            until TransferLine_PT.Next() = 0;
        end;

        if WhseShip_G then
            WhseShptLine_GT.LockTable();

        TransHeader_GT.LockTable();
        if WhseShip_G then begin
            WhsePostShpt_GC.PostUpdateWhseDocuments(WhseShptHeader_GT);
            TempWhseShptHeader_GT.Delete();
        end;
        TransHeader_GT."Last Shipment No." := TransShptHeader_GT."No.";
        // Post receipt
        FashionPostReceipt(TransHeader_GT);

        TransHeader_GT.Modify();

        TransferLine_PT.SetRange(Quantity);
        TransferLine_PT.SetRange("Qty. to Ship");

        if TransHeader_GT.ShouldDeleteOneTransferOrder(TransferLine_PT) then begin
            TransHeader_GT.DeleteOneTransferOrder(TransHeader_GT, TransferLine_PT);
            ProcessReceiptReservationEntry(TransHeader_GT);
        end else begin
            WhseTransferRelease_GC.Release(TransHeader_GT);
            ReserveTransLine_GC.UpdateItemTrackingAfterPosting(TransHeader_GT, Enum::"Transfer Direction"::Outbound);
        end;

        Clear(WhsePostShpt_GC);
        Clear(InvtAdjmt_GC);

        Window_G.Close();

        UpdateAnalysisView_LC.UpdateAll(0, true);
        UpdateItemAnalysisView_LC.UpdateAll(0, true);
        Rec_PT := TransHeader_GT;

    end;

    procedure FashionPostReceipt(var TransHeader_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        LineCount_L: Integer;
    begin
        TransferLine_PT.Reset();
        TransferLine_PT.SetRange("Document No.", TransHeader_PT."No.");
        TransferLine_PT.SetRange("Derived From Line No.", 0);
        TransferLine_PT.SetFilter(Quantity, '<>0');
        TransferLine_PT.SetFilter("Qty. to Receive", '<>0');
        if not TransferLine_PT.Find('-') then
            Error(NothingToPostErr);

        GetLocation(TransHeader_PT."Transfer-to Code");
        WhseReceive_G := TempWhseRcptHeader_GTT.FindFirst();
        WhsePostingReceipt_G := IsWarehousePostingReceipt(Location_GT.Code);

        InsertTransRcptHeader(TransHeader_PT);

        if InvtSetup_GT."Copy Comments Order to Rcpt." then
            RCopyCommentLines(Enum::"Inventory Comment Document Type"::"Transfer Order", Enum::"Inventory Comment Document Type"::"Posted Transfer Receipt", TransHeader_PT."No.", TransRcptHeader_GT."No.");
        // Insert receipt lines
        LineCount_L := 0;
        TransRcptLine_GT.LockTable();
        TransferLine_PT.SetRange(Quantity);
        TransferLine_PT.SetRange("Qty. to Receive");
        if TransferLine_PT.Find('-') then
            repeat
                LineCount_L := LineCount_L + 1;
                Window_G.Update(2, LineCount_L);

                if TransferLine_PT."Qty. to Receive" > 0 then begin
                    OriginalQuantity_G := TransferLine_PT."Qty. to Receive";
                    OriginalQuantityBase_G := TransferLine_PT."Qty. to Receive (Base)";
                end else begin
                    Clear(OriginalQuantity_G);
                    Clear(OriginalQuantityBase_G);
                end;

                if TransferLine_PT."Item No." <> '' then begin
                    Item_LT.Get(TransferLine_PT."Item No.");
                    Item_LT.TestField(Blocked, false);
                end;

                InsertTransRcptLine(TransRcptHeader_GT, TransferLine_PT);
            until TransferLine_PT.Next() = 0;

        TransHeader_PT."Last Receipt No." := TransRcptHeader_GT."No.";

        TransHeader_PT."BET FN Receiving No" := '';

    end;

    local procedure CreateItemJnlLine(var TransLine3_PT: Record "Transfer Line"; TransShptHeader2_PT: Record "Transfer Shipment Header"; TransShptLine2_PT: Record "Transfer Shipment Line")
    var
        Item_LT: Record Item;
    begin
        // Create Item Journal Line to post the item transfer.
        ItemJnlLine_GT.Init();
        ItemJnlLine_GT."Posting Date" := TransShptHeader2_PT."Posting Date";
        ItemJnlLine_GT."Document Date" := TransShptHeader2_PT."Posting Date";
        ItemJnlLine_GT."Document No." := TransShptHeader2_PT."No.";
        ItemJnlLine_GT."Order Type" := ItemJnlLine_GT."Order Type"::Transfer;
        ItemJnlLine_GT."Order No." := TransShptHeader2_PT."Transfer Order No.";
        ItemJnlLine_GT."Document Line No." := TransShptLine2_PT."Line No.";
        ItemJnlLine_GT."Order Line No." := TransLine3_PT."Line No.";
        ItemJnlLine_GT."External Document No." := TransShptHeader2_PT."External Document No.";
        ItemJnlLine_GT."Entry Type" := ItemJnlLine_GT."Entry Type"::Transfer;
        ItemJnlLine_GT."Item No." := TransShptLine2_PT."Item No.";
        ItemJnlLine_GT."BET FN Item No 2" := TransShptLine2_PT."BET FN Item No 2";
        ItemJnlLine_GT.Description := TransShptLine2_PT.Description;
        ItemJnlLine_GT."Shortcut Dimension 1 Code" := TransShptLine2_PT."Shortcut Dimension 1 Code";
        ItemJnlLine_GT."New Shortcut Dimension 1 Code" := TransShptLine2_PT."Shortcut Dimension 1 Code";
        ItemJnlLine_GT."Shortcut Dimension 2 Code" := TransShptLine2_PT."Shortcut Dimension 2 Code";
        ItemJnlLine_GT."New Shortcut Dimension 2 Code" := TransShptLine2_PT."Shortcut Dimension 2 Code";
        ItemJnlLine_GT."New Shortcut Dimension 1 Code" := ItemJnlLine_GT."Shortcut Dimension 1 Code";
        ItemJnlLine_GT."New Shortcut Dimension 2 Code" := ItemJnlLine_GT."Shortcut Dimension 2 Code";
        ItemJnlLine_GT."Dimension Set ID" := TransShptLine2_PT."Dimension Set ID";
        ItemJnlLine_GT."New Dimension Set ID" := ItemJnlLine_GT."Dimension Set ID";
        ItemJnlLine_GT."New Shortcut Dimension 1 Code" := TransShptLine2_PT."BET FN New Shortcut Dim 1 Code";
        ItemJnlLine_GT."New Shortcut Dimension 2 Code" := TransShptLine2_PT."BET FN New Shortcut Dim 2 Code";
        ItemJnlLine_GT."New Dimension Set ID" := TransShptLine2_PT."BET FN New Dim Set ID";
        ItemJnlLine_GT."BET FN New Gross Sales Pr LCY" := TransLine3_PT."BET FN New Gross Sales Pr LCY";
        ItemJnlLine_GT."BET FN New Valuation Price" := ItemJnlLine_GT."BET FN New Gross Sales Pr LCY";
        ItemJnlLine_GT."Location Code" := TransShptHeader2_PT."Transfer-from Code";
        ItemJnlLine_GT."New Location Code" := TransHeader_GT."Transfer-to Code";
        ItemJnlLine_GT.Quantity := TransShptLine2_PT.Quantity;
        ItemJnlLine_GT."Invoiced Quantity" := TransShptLine2_PT.Quantity;
        ItemJnlLine_GT."Quantity (Base)" := TransShptLine2_PT."Quantity (Base)";
        ItemJnlLine_GT."Invoiced Qty. (Base)" := TransShptLine2_PT."Quantity (Base)";
        ItemJnlLine_GT."Source Code" := SourceCode_G;
        ItemJnlLine_GT."Gen. Prod. Posting Group" := TransShptLine2_PT."Gen. Prod. Posting Group";
        ItemJnlLine_GT."Inventory Posting Group" := TransShptLine2_PT."Inventory Posting Group";
        ItemJnlLine_GT."Unit of Measure Code" := TransShptLine2_PT."Unit of Measure Code";
        ItemJnlLine_GT."Qty. per Unit of Measure" := TransShptLine2_PT."Qty. per Unit of Measure";
        ItemJnlLine_GT."Variant Code" := TransShptLine2_PT."Variant Code";
        ItemJnlLine_GT."Bin Code" := TransferLine_PT."Transfer-from Bin Code";
        ItemJnlLine_GT."New Bin Code" := TransferLine_PT."Transfer-To Bin Code";

        ItemJnlLine_GT."Country/Region Code" := TransShptHeader2_PT."Trsf.-from Country/Region Code";
        ItemJnlLine_GT."Transaction Type" := TransShptHeader2_PT."Transaction Type";
        ItemJnlLine_GT."Transport Method" := TransShptHeader2_PT."Transport Method";
        ItemJnlLine_GT."Entry/Exit Point" := TransShptHeader2_PT."Entry/Exit Point";
        ItemJnlLine_GT.Area := TransShptHeader2_PT.Area;
        ItemJnlLine_GT."Transaction Specification" := TransShptHeader2_PT."Transaction Specification";
        ItemJnlLine_GT."Item Category Code" := TransferLine_PT."Item Category Code";

        ReserveTransLine_GC.TransferTransferToItemJnlLine(TransLine3_PT,
          ItemJnlLine_GT, ItemJnlLine_GT."Quantity (Base)", Enum::"Transfer Direction".FromInteger(0));

        ItemJnlLine_GT."BET FN Colour" := TransferLine_PT."BET FN Colour";
        ItemJnlLine_GT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        ItemJnlLine_GT."BET FN Size" := TransferLine_PT."BET FN Size";
        ItemJnlLine_GT."BET FN EAN Code" := TransferLine_PT."BET FN EAN Code";

        Item_LT.Get(ItemJnlLine_GT."Item No.");
        ItemJnlLine_GT."BET FN Identification Nos Type" := Item_LT."BET FN Identification Nos Type";
        ItemJnlLine_GT."Item Category Code" := Item_LT."Item Category Code";
        ItemJnlLine_GT."BET FN Season" := Item_LT."BET FN Season";
        ItemJnlLine_GT."BET FN Vendor No" := Item_LT."Vendor No.";
        ItemJnlLine_GT."BET FN Label Price LCY" := Item_LT."BET FN Label Price LCY";
        ItemJnlLine_GT."BET FN Division" := Item_LT."BET FN Division";
        ItemJnlLine_GT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
        ItemJnlLine_GT."BET FN Brand" := Item_LT."BET FN Brand";

        ItemJnlLine_GT."Gen. Bus. Posting Group" := TransLine3_PT."BET FN General Bus Post Gr";
        ItemJnlLine_GT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        ItemJnlLine_GT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        ItemJnlLine_GT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";

        OnAfterCreateItemJnlLine(TransLine3_PT, TransShptHeader2_PT, TransShptLine2_PT, ItemJnlLine_GT);
    end;

    local procedure PostItemJnlLine(var TransLine3_PT: Record "Transfer Line"; TransShptHeader2_PT: Record "Transfer Shipment Header"; TransShptLine2_PT: Record "Transfer Shipment Line")
    var
        Item_LT: Record Item;
        Location_LT: Record Location;
        Location2_LT: Record Location;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostItemJnlLine(TransShptHeader2_PT, TransLine3_PT, TransShptLine2_PT, IsHandled);

        if IsHandled then
            exit;

        // Post transfer
        CreateItemJnlLine(TransLine3_PT, TransShptHeader2_PT, TransShptLine2_PT);
        ItemJnlPostLine_GC.RunWithCheck(ItemJnlLine_GT);
    end;

    local procedure CopyCommentLines(FromDocumentType_P: Enum "Inventory Comment Document Type"; ToDocumentType_P: Enum "Inventory Comment Document Type"; FromNumber_P: Code[20]; ToNumber_P: Code[20])
    var
        InvtCommentLine_LT: Record "Inventory Comment Line";
        InvtCommentLine2_LT: Record "Inventory Comment Line";
    begin
        InvtCommentLine_LT.SetRange("Document Type", FromDocumentType_P);
        InvtCommentLine_LT.SetRange("No.", FromNumber_P);
        if InvtCommentLine_LT.Find('-') then
            repeat
                InvtCommentLine2_LT := InvtCommentLine_LT;
                InvtCommentLine2_LT."Document Type" := ToDocumentType_P;
                InvtCommentLine2_LT."No." := ToNumber_P;
                InvtCommentLine2_LT.Insert();
            until InvtCommentLine_LT.Next() = 0;
    end;

    procedure SetHideValidationDialog(NewHideValidationDialog_P: Boolean)
    begin
        HideValidationDialog_G := NewHideValidationDialog_P;
    end;

    local procedure AssignLineNo(FromDocNo_P: Code[20]): Integer
    var
        TransLine3_LT: Record "Transfer Line";
    begin
        TransLine3_LT.SetRange("Document No.", FromDocNo_P);
        if TransLine3_LT.Find('+') then
            exit(TransLine3_LT."Line No." + 10000);
    end;

    local procedure InsertShptEntryRelation(var TransShptLine_PT: Record "Transfer Shipment Line"): Integer
    var
        TempHandlingSpecification2_LT: Record "Tracking Specification" temporary;
        ItemEntryRelation_LT: Record "Item Entry Relation";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WhseSNRequired_L: Boolean;
        WhseLNRequired_L: Boolean;
    begin
        // PostWhs...
        if WhsePosting_G then begin
            TempWhseSplitSpecification_GT.Reset();
            TempWhseSplitSpecification_GT.DeleteAll();
        end;
        // ...PostWhs

        TempHandlingSpecification2_LT.Reset();
        if ItemJnlPostLine_GC.CollectTrackingSpecification(TempHandlingSpecification2_LT) then begin
            TempHandlingSpecification2_LT.SetRange("Buffer Status", 0);
            if TempHandlingSpecification2_LT.Find('-') then begin
                repeat
                    // PostWhs...
                    if WhsePosting_G or WhseShip_G or InvtPickPutaway_G then
                        if ItemTrackingMgt_LC.GetWhseItemTrkgSetup(TransShptLine_PT."Item No.") then begin // if tracking required
                            TempWhseSplitSpecification_GT := TempHandlingSpecification2_LT;
                            TempWhseSplitSpecification_GT."Source Type" := Database::"Transfer Line";
                            TempWhseSplitSpecification_GT."Source ID" := TransferLine_PT."Document No.";
                            TempWhseSplitSpecification_GT."Source Ref. No." := TransferLine_PT."Line No.";
                            TempWhseSplitSpecification_GT.Insert();
                        end;

                    // ...PostWhs
                    ItemEntryRelation_LT.Init();
                    ItemEntryRelation_LT."Item Entry No." := TempHandlingSpecification2_LT."Entry No.";
                    ItemEntryRelation_LT."Serial No." := TempHandlingSpecification2_LT."Serial No.";
                    ItemEntryRelation_LT."Lot No." := TempHandlingSpecification2_LT."Lot No.";
                    ItemEntryRelation_LT.TransferFieldsTransShptLine(TransShptLine_PT);
                    ItemEntryRelation_LT.Insert();

                    // beterna DAN 08.11.17..
                    TempItemEntryRelation_GTT := ItemEntryRelation_LT;
                    TempItemEntryRelation_GTT.Insert();
                    // ..beterna DAN 08.11.17

                    TempHandlingSpecification_GT := TempHandlingSpecification2_LT;
                    TempHandlingSpecification_GT."Source Prod. Order Line" := TransShptLine_PT."Line No.";
                    TempHandlingSpecification_GT."Buffer Status" := TempHandlingSpecification_GT."Buffer Status"::MODIFY;
                    TempHandlingSpecification_GT.Insert();
                until TempHandlingSpecification2_LT.Next() = 0;
                exit(0);
            end;
        end else
            exit(ItemJnlLine_GT."Item Shpt. Entry No.");
    end;

    procedure TransferTracking(var FromTransLine_PT: Record "Transfer Line"; var ToTransLine_PT: Record "Transfer Line"; TransferQty_P: Decimal)
    var
        DummySpecification_LT: Record "Tracking Specification";
    begin
        TempHandlingSpecification_GT.Reset();
        TempHandlingSpecification_GT.SetRange("Source Prod. Order Line", ToTransLine_PT."Derived From Line No.");
        if TempHandlingSpecification_GT.Find('-') then begin
            repeat
                ReserveTransLine_GC.TransferTransferToTransfer(
                  FromTransLine_PT, ToTransLine_PT, -TempHandlingSpecification_GT."Quantity (Base)", Enum::"Transfer Direction"::Inbound, TempHandlingSpecification_GT);
                TransferQty_P += TempHandlingSpecification_GT."Quantity (Base)";
            until TempHandlingSpecification_GT.Next() = 0;
            TempHandlingSpecification_GT.DeleteAll();
        end;

        if TransferQty_P > 0 then
            ReserveTransLine_GC.TransferTransferToTransfer(
              FromTransLine_PT, ToTransLine_PT, TransferQty_P, Enum::"Transfer Direction"::Inbound, DummySpecification_LT);
    end;

    local procedure CheckWarehouse(var TransLine_PT: Record "Transfer Line")
    var
        TransLine2_LT: Record "Transfer Line";
        WhseValidateSourceLine_LC: Codeunit "Whse. Validate Source Line";
        ShowError_L: Boolean;
    begin
        TransLine2_LT.Copy(TransLine_PT);
        if TransLine2_LT.Find('-') then
            repeat
                GetLocation(TransLine2_LT."Transfer-from Code");
                if Location_GT."Require Pick" or Location_GT."Require Shipment" then begin
                    if Location_GT."Bin Mandatory" then
                        ShowError_L := true
                    else
                        if WhseValidateSourceLine_LC.WhseLinesExist(
                             Database::"Transfer Line",
                             0, // Out
                             TransLine2_LT."Document No.",
                             TransLine2_LT."Line No.",
                             0,
                             TransLine2_LT.Quantity)
                        then
                            ShowError_L := true;

                    if ShowError_L then
                        Error(
                          WhseHandlingRequiredForTransferOrderErr,
                          TransLine2_LT."Document No.",
                          TransLine2_LT.FieldCaption("Line No."),
                          TransLine2_LT."Line No.");
                end;
            until TransLine2_LT.Next() = 0;
    end;

    local procedure GetLocation(LocationCode_P: Code[10])
    begin
        if LocationCode_P = '' then
            Location_GT.GetLocationSetup(LocationCode_P, Location_GT)
        else
            if Location_GT.Code <> LocationCode_P then
                Location_GT.Get(LocationCode_P);
    end;

    local procedure RCopyCommentLines(FromDocumentType_P: Enum "Inventory Comment Document Type"; ToDocumentType_P: Enum "Inventory Comment Document Type"; FromNumber_P: Code[20]; ToNumber_P: Code[20])
    var
        InvtCommentLine_LT: Record "Inventory Comment Line";
        InvtCommentLine2_LT: Record "Inventory Comment Line";
    begin
        InvtCommentLine_LT.SetRange("Document Type", FromDocumentType_P);
        InvtCommentLine_LT.SetRange("No.", FromNumber_P);
        if InvtCommentLine_LT.Find('-') then
            repeat
                InvtCommentLine2_LT := InvtCommentLine_LT;
                InvtCommentLine2_LT."Document Type" := ToDocumentType_P;
                InvtCommentLine2_LT."No." := ToNumber_P;
                InvtCommentLine2_LT.Insert();
            until InvtCommentLine_LT.Next() = 0;
    end;

    local procedure PostWhseJnlLineForShipment(ItemJnlLine_PT: Record "Item Journal Line"; OriginalQuantity_P: Decimal; OriginalQuantityBase_P: Decimal)
    var
        WhseJnlLine_LT: Record "Warehouse Journal Line";
        TempWhseJnlLine2_LT: Record "Warehouse Journal Line" temporary;
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WMSMgmt_LC: Codeunit "WMS Management";
        WhseJnlPostLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        ItemJnlLine_PT.Quantity := OriginalQuantity_P;
        ItemJnlLine_PT."Quantity (Base)" := OriginalQuantityBase_P;
        GetLocation(ItemJnlLine_PT."Location Code");
        if Location_GT."Bin Mandatory" then
            if WMSMgmt_LC.CreateWhseJnlLine(ItemJnlLine_PT, 1, WhseJnlLine_LT, false) then begin
                WMSMgmt_LC.SetTransferLine(TransferLine_PT, WhseJnlLine_LT, 0, TransShptHeader_GT."No.");

                ItemTrackingMgt_LC.SplitWhseJnlLine(
                  WhseJnlLine_LT, TempWhseJnlLine2_LT, TempWhseSplitSpecification_GT, true);
                if TempWhseJnlLine2_LT.Find('-') then
                    repeat
                        WMSMgmt_LC.CheckWhseJnlLine(TempWhseJnlLine2_LT, 1, 0, true);
                        WhseJnlPostLine_LC.Run(TempWhseJnlLine2_LT);
                    until TempWhseJnlLine2_LT.Next() = 0;
            end;

    end;

    local procedure PostWhseJnlLineForReceipt(ItemJnlLine: Record "Item Journal Line"; OriginalQuantity: Decimal; OriginalQuantityBase: Decimal; var TempHandlingSpecification: Record "Tracking Specification" temporary)
    var
        WhseJnlLine: Record "Warehouse Journal Line";
        TempWhseJnlLine2: Record "Warehouse Journal Line" temporary;
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        WMSMgmt: Codeunit "WMS Management";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        // Post warehouse journal line for transfer receipt
        ItemJnlLine.Quantity := OriginalQuantity;
        ItemJnlLine."Quantity (Base)" := OriginalQuantityBase;
        GetLocation(ItemJnlLine."New Location Code");
        if Location_GT."Bin Mandatory" then
            if WMSMgmt.CreateWhseJnlLine(ItemJnlLine, 1, WhseJnlLine, true) then begin
                WMSMgmt.SetTransferLine(TransferLine_PT, WhseJnlLine, 1, TransRcptHeader_GT."No.");
                ItemTrackingMgt.SplitWhseJnlLine(WhseJnlLine, TempWhseJnlLine2, TempHandlingSpecification, true);
                if TempWhseJnlLine2.Find('-') then
                    repeat
                        WMSMgmt.CheckWhseJnlLine(TempWhseJnlLine2, 1, 0, true);
                        WhseJnlRegisterLine_LC.RegisterWhseJnlLine(TempWhseJnlLine2);
                    until TempWhseJnlLine2.Next() = 0;
            end;

    end;

    local procedure IsWarehousePostingReceipt(LocationCode: Code[10]): Boolean
    begin
        // SKe
        GetLocation(LocationCode);
        if Location_GT."Bin Mandatory" and not (WhseReceive_G or InvtPickPutaway_G) then
            exit(true);
        exit(false);
    end;

    procedure SetWhseShptHeader(var WhseShptHeader2_PT: Record "Warehouse Shipment Header")
    begin
        WhseShptHeader_GT := WhseShptHeader2_PT;
        TempWhseShptHeader_GT := WhseShptHeader_GT;
        TempWhseShptHeader_GT.Insert();
    end;

    local procedure GetShippingAdvice(): Boolean
    var
        TransLine_LT: Record "Transfer Line";
    begin
        TransLine_LT.SetRange("Document No.", TransHeader_GT."No.");
        if TransLine_LT.Find('-') then
            repeat
                if TransLine_LT."Quantity (Base)" <>
                   TransLine_LT."Qty. to Ship (Base)" + TransLine_LT."Qty. Shipped (Base)"
                then
                    exit(false);
            until TransLine_LT.Next() = 0;
        exit(true);
    end;

    local procedure ProcessReceiptReservationEntry(TransferHeader_PT: Record "Transfer Header")
    var
        ShipItemLedgerEntry_LT: Record "Item Ledger Entry";
        TempReceiptItemLedgerEntry_LTT: Record "Item Ledger Entry" temporary;
        ItemEntryRelation_LT: Record "Item Entry Relation";
        ReservationEntry_LT: Record "Reservation Entry";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
    begin
        // beterna DAN 08.11.17 erstellt
        TempItemEntryRelation_GTT.Reset();
        if TempItemEntryRelation_GTT.FindSet() then
            repeat
                ShipItemLedgerEntry_LT.Get(TempItemEntryRelation_GTT."Item Entry No.");
                FindAppliedEntries(ShipItemLedgerEntry_LT, TempReceiptItemLedgerEntry_LTT);
                TempReceiptItemLedgerEntry_LTT.Reset();
                TempReceiptItemLedgerEntry_LTT.FindSet();
                repeat
                    ItemEntryRelation_LT := TempItemEntryRelation_GTT;
                    ItemEntryRelation_LT."Item Entry No." := TempReceiptItemLedgerEntry_LTT."Entry No.";
                    TransferReceiptLine_LT.Get(TransRcptHeader_GT."No.", ItemEntryRelation_LT."Source Ref. No.");
                    ItemEntryRelation_LT.TransferFieldsTransRcptLine(TransferReceiptLine_LT);
                    ItemEntryRelation_LT.Insert();
                until TempReceiptItemLedgerEntry_LTT.Next() = 0;
            until TempItemEntryRelation_GTT.Next() = 0;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line", "Reservation Status", "Shipment Date", "Expected Receipt Date");
        ReservationEntry_LT.SetRange("Source Type", 5741);
        ReservationEntry_LT.SetRange("Source Subtype", 1);
        ReservationEntry_LT.SetRange("Source ID", TransferHeader_PT."No.");
        if not ReservationEntry_LT.IsEmpty() then
            ReservationEntry_LT.DeleteAll();
    end;

    local procedure FindAppliedEntries(ShipItemLedgerEntry_PT: Record "Item Ledger Entry"; var ReceiptItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        ItemApplicationEntry_LT: Record "Item Application Entry";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // Holt Artikelausgleichsposten für die Umlagerung
        if not ReceiptItemLedgerEntry_PT.IsTemporary() then
            exit;

        ReceiptItemLedgerEntry_PT.Reset();
        ReceiptItemLedgerEntry_PT.DeleteAll();

        ItemApplicationEntry_LT.Reset();
        ItemApplicationEntry_LT.Reset();
        ItemApplicationEntry_LT.SetCurrentKey("Outbound Item Entry No.", "Item Ledger Entry No.", "Cost Application");
        ItemApplicationEntry_LT.SetRange("Outbound Item Entry No.", ShipItemLedgerEntry_PT."Entry No.");
        ItemApplicationEntry_LT.SetFilter("Item Ledger Entry No.", '<>%1', ShipItemLedgerEntry_PT."Entry No.");
        ItemApplicationEntry_LT.SetFilter("Inbound Item Entry No.", '<>%1', 0);
        if ItemApplicationEntry_LT.FindSet() then
            repeat
                ItemLedgerEntry_LT.Get(ItemApplicationEntry_LT."Inbound Item Entry No.");
                ReceiptItemLedgerEntry_PT := ItemLedgerEntry_LT;
                ReceiptItemLedgerEntry_PT.Insert();
            until ItemApplicationEntry_LT.Next() = 0;

    end;

    local procedure InsertTransShptHeader(TransferHeader_LT: Record "Transfer Header")
    var
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        PostedWhseShptHeader_GT.LockTable();
        TransShptHeader_GT.LockTable();
        TransShptHeader_GT.Init();
        TransShptHeader_GT."Transfer-from Code" := TransferHeader_LT."Transfer-from Code";
        TransShptHeader_GT."Transfer-from Name" := TransferHeader_LT."Transfer-from Name";
        TransShptHeader_GT."Transfer-from Name 2" := TransferHeader_LT."Transfer-from Name 2";
        TransShptHeader_GT."Transfer-from Address" := TransferHeader_LT."Transfer-from Address";
        TransShptHeader_GT."Transfer-from Address 2" := TransferHeader_LT."Transfer-from Address 2";
        TransShptHeader_GT."Transfer-from Post Code" := TransferHeader_LT."Transfer-from Post Code";
        TransShptHeader_GT."Transfer-from City" := TransferHeader_LT."Transfer-from City";
        TransShptHeader_GT."Transfer-from County" := TransferHeader_LT."Transfer-from County";
        TransShptHeader_GT."Trsf.-from Country/Region Code" := TransferHeader_LT."Trsf.-from Country/Region Code";
        TransShptHeader_GT."Transfer-from Contact" := TransferHeader_LT."Transfer-from Contact";
        TransShptHeader_GT."Transfer-to Code" := TransferHeader_LT."Transfer-to Code";
        TransShptHeader_GT."Transfer-to Name" := TransferHeader_LT."Transfer-to Name";
        TransShptHeader_GT."Transfer-to Name 2" := TransferHeader_LT."Transfer-to Name 2";
        TransShptHeader_GT."Transfer-to Address" := TransferHeader_LT."Transfer-to Address";
        TransShptHeader_GT."Transfer-to Address 2" := TransferHeader_LT."Transfer-to Address 2";
        TransShptHeader_GT."Transfer-to Post Code" := TransferHeader_LT."Transfer-to Post Code";
        TransShptHeader_GT."Transfer-to City" := TransferHeader_LT."Transfer-to City";
        TransShptHeader_GT."Transfer-to County" := TransferHeader_LT."Transfer-to County";
        TransShptHeader_GT."Trsf.-to Country/Region Code" := TransferHeader_LT."Trsf.-to Country/Region Code";
        TransShptHeader_GT."Transfer-to Contact" := TransferHeader_LT."Transfer-to Contact";
        TransShptHeader_GT."Transfer Order Date" := TransferHeader_LT."Posting Date";
        TransShptHeader_GT."Posting Date" := TransferHeader_LT."Posting Date";
        TransShptHeader_GT."Shipment Date" := TransferHeader_LT."Shipment Date";
        TransShptHeader_GT."Receipt Date" := TransferHeader_LT."Receipt Date";
        TransShptHeader_GT."Shortcut Dimension 1 Code" := TransferHeader_LT."Shortcut Dimension 1 Code";
        TransShptHeader_GT."Shortcut Dimension 2 Code" := TransferHeader_LT."Shortcut Dimension 2 Code";
        TransShptHeader_GT."Dimension Set ID" := TransferHeader_LT."Dimension Set ID";
        TransShptHeader_GT."Transfer Order No." := TransferHeader_LT."No.";
        TransShptHeader_GT."External Document No." := TransferHeader_LT."External Document No.";
        TransShptHeader_GT."In-Transit Code" := TransferHeader_LT."In-Transit Code";    // hier leer
        TransShptHeader_GT."Shipping Agent Code" := TransferHeader_LT."Shipping Agent Code";
        TransShptHeader_GT."Shipping Agent Service Code" := TransferHeader_LT."Shipping Agent Service Code";
        TransShptHeader_GT."Shipment Method Code" := TransferHeader_LT."Shipment Method Code";
        TransShptHeader_GT."Transaction Type" := TransferHeader_LT."Transaction Type";
        TransShptHeader_GT."Transport Method" := TransferHeader_LT."Transport Method";
        TransShptHeader_GT."Entry/Exit Point" := TransferHeader_LT."Entry/Exit Point";
        TransShptHeader_GT.Area := TransferHeader_LT.Area;
        TransShptHeader_GT."Transaction Specification" := TransferHeader_LT."Transaction Specification";
        TransShptHeader_GT."No. Series" := InvtSetup_GT."Posted Transfer Shpt. Nos.";

        TransShptHeader_GT."BET FN Source Type" := TransferHeader_LT."BET FN Source Type";
        TransShptHeader_GT."BET FN Source Subtype" := TransferHeader_LT."BET FN Source Subtype";
        TransShptHeader_GT."BET FN Source No" := TransferHeader_LT."BET FN Source No";

        TransShptHeader_GT."BET FN Creation Date" := TransferHeader_LT."BET FN Creation Date";
        TransShptHeader_GT."BET FN Creation Time" := TransferHeader_LT."BET FN Creation Time";

        if (TransferHeader_LT."BET FN Shipping No" <> '') then
            TransShptHeader_GT."No." := TransferHeader_LT."BET FN Shipping No"
        else
            TransShptHeader_GT."No." :=
            NoSeriesMgt_LC.GetNextNo(
              InvtSetup_GT."Posted Transfer Shpt. Nos.", TransferHeader_LT."Posting Date", true);

        TransShptHeader_GT."BET FN Creation From User" := TransferHeader_LT."BET FN Creation From User";
        TransShptHeader_GT."BET FN Creation Date" := TransferHeader_LT."BET FN Creation Date";

        TransShptHeader_GT."BET FN Transfer From Zone Code" := TransferHeader_LT."BET FN Transfer From Zone Code";
        TransShptHeader_GT."BET FN Transfer To Zone Code" := TransferHeader_LT."BET FN Transfer To Zone Code";

        TransShptHeader_GT."BET FN General Bus Post Gr" := TransferHeader_LT."BET FN General Bus Post Gr";

        OnBeforeInsertTransferShipmentHeader(TransferHeader_LT, TransShptHeader_GT);

        TransShptHeader_GT.Insert();
    end;

    local procedure InsertTransShptLine(TransShptHeader_LT: Record "Transfer Shipment Header"; TransferLine_LT: Record "Transfer Line")
    var
        TransShptLine_LT: Record "Transfer Shipment Line";
    begin
        TransShptLine_LT.Init();
        TransShptLine_LT."Document No." := TransShptHeader_LT."No.";
        TransShptLine_LT."Line No." := TransferLine_LT."Line No.";
        TransShptLine_LT."Item No." := TransferLine_LT."Item No.";
        TransShptLine_LT."BET FN Item No 2" := TransferLine_LT."BET FN Item No 2";
        TransShptLine_LT.Description := TransferLine_LT.Description;
        TransShptLine_LT.Quantity := TransferLine_LT."Qty. to Ship";
        TransShptLine_LT."Unit of Measure" := TransferLine_LT."Unit of Measure";
        TransShptLine_LT."Shortcut Dimension 1 Code" := TransferLine_LT."Shortcut Dimension 1 Code";
        TransShptLine_LT."Shortcut Dimension 2 Code" := TransferLine_LT."Shortcut Dimension 2 Code";
        TransShptLine_LT."Dimension Set ID" := TransferLine_LT."Dimension Set ID";

        TransShptLine_LT."BET FN New Shortcut Dim 1 Code" := TransferLine_LT."BET FN New Shortcut Dim 1 Code";
        TransShptLine_LT."BET FN New Shortcut Dim 2 Code" := TransferLine_LT."BET FN New Shortcut Dim 2 Code";
        TransShptLine_LT."BET FN Transit Shc Dim 1 Code" := TransferLine_LT."BET FN Transit Shc Dim 1 Code";
        TransShptLine_LT."BET FN Transit Shc Dim 2 Code" := TransferLine_LT."BET FN Transit Shc Dim 2 Code";
        TransShptLine_LT."BET FN New Dim Set ID" := TransferLine_LT."BET FN New Dim Set ID";
        TransShptLine_LT."BET FN Transit Dim Set ID" := TransferLine_LT."BET FN Transit Dim Set ID";

        TransShptLine_LT."Gen. Prod. Posting Group" := TransferLine_LT."Gen. Prod. Posting Group";
        TransShptLine_LT."Inventory Posting Group" := TransferLine_LT."Inventory Posting Group";
        TransShptLine_LT."Quantity (Base)" := TransferLine_LT."Qty. to Ship (Base)";
        TransShptLine_LT."Qty. per Unit of Measure" := TransferLine_LT."Qty. per Unit of Measure";
        TransShptLine_LT."Unit of Measure Code" := TransferLine_LT."Unit of Measure Code";
        TransShptLine_LT."Gross Weight" := TransferLine_LT."Gross Weight";
        TransShptLine_LT."Net Weight" := TransferLine_LT."Net Weight";
        TransShptLine_LT."Unit Volume" := TransferLine_LT."Unit Volume";
        TransShptLine_LT."Variant Code" := TransferLine_LT."Variant Code";
        TransShptLine_LT."Units per Parcel" := TransferLine_LT."Units per Parcel";
        TransShptLine_LT."Description 2" := TransferLine_LT."Description 2";
        TransShptLine_LT."Transfer Order No." := TransferLine_LT."Document No.";
        TransShptLine_LT."Shipment Date" := TransferLine_LT."Shipment Date";
        TransShptLine_LT."Shipping Agent Code" := TransferLine_LT."Shipping Agent Code";
        TransShptLine_LT."Shipping Agent Service Code" := TransferLine_LT."Shipping Agent Service Code";
        TransShptLine_LT."In-Transit Code" := TransferLine_LT."In-Transit Code";
        TransShptLine_LT."Transfer-from Code" := TransferLine_LT."Transfer-from Code";
        TransShptLine_LT."Transfer-to Code" := TransferLine_LT."Transfer-to Code";
        TransShptLine_LT."Transfer-from Bin Code" := TransferLine_LT."Transfer-from Bin Code";
        TransShptLine_LT."Shipping Time" := TransferLine_LT."Shipping Time";
        TransShptLine_LT."Item Category Code" := TransferLine_LT."Item Category Code";
        TransShptLine_LT."BET FN Identification Nos Type" := TransferLine_LT."BET FN Identification Nos Type";
        TransShptLine_LT."BET FN Size Run" := TransferLine_LT."BET FN Size Run";
        TransShptLine_LT."BET FN Size" := TransferLine_LT."BET FN Size";
        TransShptLine_LT."BET FN Colour" := TransferLine_LT."BET FN Colour";
        TransShptLine_LT."BET FN EAN Code" := TransferLine_LT."BET FN EAN Code";
        TransShptLine_LT."BET FN General Bus Post Gr" := TransferLine_LT."BET FN General Bus Post Gr";     // BEDAV CZ 22.04.15

        TransShptLine_LT."BET FN Source Type" := TransferLine_LT."BET FN Source Type";
        TransShptLine_LT."BET FN Source Subtype" := TransferLine_LT."BET FN Source Subtype";
        TransShptLine_LT."BET FN Source No" := TransferLine_LT."BET FN Source No";
        TransShptLine_LT."BET FN Source Line No" := TransferLine_LT."BET FN Source Line No";
        TransShptLine_LT."BET FN Source Subline No" := TransferLine_LT."BET FN Source Subline No";

        TransShptLine_LT."BET FN VAT Bus Posting Gr Pr" := TransferLine_LT."BET FN VAT Bus Posting Gr Pr";
        TransShptLine_LT."BET FN VAT Prod Posting Group" := TransferLine_LT."BET FN VAT Prod Posting Group";

        TransShptLine_LT."BET FN Retail Consignment Type" := TransferLine_LT."BET FN Retail Consignment Type";

        if TransferLine_LT."Qty. to Ship" > 0 then begin
            OriginalQuantity_G := TransferLine_LT."Qty. to Ship";
            OriginalQuantityBase_G := TransferLine_LT."Qty. to Ship (Base)";

            if not PostAsInnercompany_G then
                PostItemJnlLine(TransferLine_LT, TransShptHeader_LT, TransShptLine_LT);

            TransShptLine_LT."Item Shpt. Entry No." := InsertShptEntryRelation(TransShptLine_LT);
            if WhseShip_G then begin
                WhseShptLine_GT.SetCurrentKey(
                  "No.", "Source Type", "Source Subtype", "Source No.", "Source Line No.");
                WhseShptLine_GT.SetRange("No.", WhseShptHeader_GT."No.");
                WhseShptLine_GT.SetRange("Source Type", Database::"Transfer Line");
                WhseShptLine_GT.SetRange("Source No.", TransferLine_LT."Document No.");
                WhseShptLine_GT.SetRange("Source Line No.", TransferLine_LT."Line No.");
                WhseShptLine_GT.Find('-');
                WhseShptLine_GT.TestField("Qty. to Ship", TransShptLine_LT.Quantity);
                WhsePostShpt_GC.CreatePostedShptLine(
                  WhseShptLine_GT, PostedWhseShptHeader_GT, PostedWhseShptLine_GT, TempWhseSplitSpecification_GT);
            end;

            if WhsePosting_G then
                PostWhseJnlLineForShipment(ItemJnlLine_GT, OriginalQuantity_G, OriginalQuantityBase_G);

        end;

        OnBeforeInsertTransferShipmentLine(TransShptHeader_LT, TransferLine_LT, TransShptLine_LT);

        TransShptLine_LT.Insert();
    end;

    local procedure InsertTransRcptHeader(TransferHeader_LT: Record "Transfer Header")
    var
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        TransRcptHeader_GT.LockTable();
        TransRcptHeader_GT.Init();
        TransRcptHeader_GT."Transfer-from Code" := TransferHeader_LT."Transfer-from Code";
        TransRcptHeader_GT."Transfer-from Name" := TransferHeader_LT."Transfer-from Name";
        TransRcptHeader_GT."Transfer-from Name 2" := TransferHeader_LT."Transfer-from Name 2";
        TransRcptHeader_GT."Transfer-from Address" := TransferHeader_LT."Transfer-from Address";
        TransRcptHeader_GT."Transfer-from Address 2" := TransferHeader_LT."Transfer-from Address 2";
        TransRcptHeader_GT."Transfer-from Post Code" := TransferHeader_LT."Transfer-from Post Code";
        TransRcptHeader_GT."Transfer-from City" := TransferHeader_LT."Transfer-from City";
        TransRcptHeader_GT."Transfer-from County" := TransferHeader_LT."Transfer-from County";
        TransRcptHeader_GT."Trsf.-from Country/Region Code" := TransferHeader_LT."Trsf.-from Country/Region Code";
        TransRcptHeader_GT."Transfer-from Contact" := TransferHeader_LT."Transfer-from Contact";
        TransRcptHeader_GT."Transfer-to Code" := TransferHeader_LT."Transfer-to Code";
        TransRcptHeader_GT."Transfer-to Name" := TransferHeader_LT."Transfer-to Name";
        TransRcptHeader_GT."Transfer-to Name 2" := TransferHeader_LT."Transfer-to Name 2";
        TransRcptHeader_GT."Transfer-to Address" := TransferHeader_LT."Transfer-to Address";
        TransRcptHeader_GT."Transfer-to Address 2" := TransferHeader_LT."Transfer-to Address 2";
        TransRcptHeader_GT."Transfer-to Post Code" := TransferHeader_LT."Transfer-to Post Code";
        TransRcptHeader_GT."Transfer-to City" := TransferHeader_LT."Transfer-to City";
        TransRcptHeader_GT."Transfer-to County" := TransferHeader_LT."Transfer-to County";
        TransRcptHeader_GT."Trsf.-to Country/Region Code" := TransferHeader_LT."Trsf.-to Country/Region Code";
        TransRcptHeader_GT."Transfer-to Contact" := TransferHeader_LT."Transfer-to Contact";
        TransRcptHeader_GT."Transfer Order Date" := TransferHeader_LT."Posting Date";
        TransRcptHeader_GT."Posting Date" := TransferHeader_LT."Posting Date";
        TransRcptHeader_GT."Shipment Date" := TransferHeader_LT."Shipment Date";
        TransRcptHeader_GT."Receipt Date" := TransferHeader_LT."Receipt Date";
        TransRcptHeader_GT."Shortcut Dimension 1 Code" := TransferHeader_LT."Shortcut Dimension 1 Code";
        TransRcptHeader_GT."Shortcut Dimension 2 Code" := TransferHeader_LT."Shortcut Dimension 2 Code";
        TransRcptHeader_GT."Dimension Set ID" := TransferHeader_LT."Dimension Set ID";
        TransRcptHeader_GT."Transfer Order No." := TransferHeader_LT."No.";
        TransRcptHeader_GT."External Document No." := TransferHeader_LT."External Document No.";
        TransRcptHeader_GT."In-Transit Code" := TransferHeader_LT."In-Transit Code";
        TransRcptHeader_GT."Shipping Agent Code" := TransferHeader_LT."Shipping Agent Code";
        TransRcptHeader_GT."Shipping Agent Service Code" := TransferHeader_LT."Shipping Agent Service Code";
        TransRcptHeader_GT."Shipment Method Code" := TransferHeader_LT."Shipment Method Code";
        TransRcptHeader_GT."Transaction Type" := TransferHeader_LT."Transaction Type";
        TransRcptHeader_GT."Transport Method" := TransferHeader_LT."Transport Method";
        TransRcptHeader_GT."Entry/Exit Point" := TransferHeader_LT."Entry/Exit Point";
        TransRcptHeader_GT.Area := TransferHeader_LT.Area;
        TransRcptHeader_GT."Transaction Specification" := TransferHeader_LT."Transaction Specification";
        TransRcptHeader_GT."No. Series" := InvtSetup_GT."Posted Transfer Rcpt. Nos.";

        TransRcptHeader_GT."BET FN Source Type" := TransferHeader_LT."BET FN Source Type";
        TransRcptHeader_GT."BET FN Source Subtype" := TransferHeader_LT."BET FN Source Subtype";
        TransRcptHeader_GT."BET FN Source No" := TransferHeader_LT."BET FN Source No";

        if (TransferHeader_LT."BET FN Receiving No" <> '') then
            TransRcptHeader_GT."No." := TransferHeader_LT."BET FN Receiving No"
        else
            TransRcptHeader_GT."No." :=
            NoSeriesMgt_LC.GetNextNo(
              InvtSetup_GT."Posted Transfer Rcpt. Nos.", TransferHeader_LT."Posting Date", true);

        TransRcptHeader_GT."BET FN Creation From User" := TransferHeader_LT."BET FN Creation From User";
        TransRcptHeader_GT."BET FN Creation Date" := TransferHeader_LT."BET FN Creation Date";
        TransRcptHeader_GT."BET FN Creation Time" := TransferHeader_LT."BET FN Creation Time";

        TransRcptHeader_GT."BET FN Transfer From Zone Code" := TransferHeader_LT."BET FN Transfer From Zone Code";
        TransRcptHeader_GT."BET FN Transfer To Zone Code" := TransferHeader_LT."BET FN Transfer To Zone Code";

        TransRcptHeader_GT."BET FN General Bus Post Gr" := TransferHeader_LT."BET FN General Bus Post Gr";

        OnBeforeInsertTransferReceiptHeader(TransferHeader_LT, TransRcptHeader_GT);

        TransRcptHeader_GT.Insert();
    end;

    local procedure InsertTransRcptLine(TransRcptHeader_PT: Record "Transfer Receipt Header"; var TransferLine_PT: Record "Transfer Line")
    var
        TransShptLine_LT: Record "Transfer Shipment Line";
    begin
        TransRcptLine_GT.Init();
        TransRcptLine_GT."Document No." := TransRcptHeader_PT."No.";
        TransRcptLine_GT."Line No." := TransferLine_PT."Line No.";
        TransRcptLine_GT."Item No." := TransferLine_PT."Item No.";
        TransRcptLine_GT."BET FN Item No 2" := TransferLine_PT."BET FN Item No 2";
        TransRcptLine_GT.Description := TransferLine_PT.Description;
        TransRcptLine_GT.Quantity := TransferLine_PT."Qty. to Receive";
        TransRcptLine_GT."Unit of Measure" := TransferLine_PT."Unit of Measure";
        TransRcptLine_GT."Shortcut Dimension 1 Code" := TransferLine_PT."Shortcut Dimension 1 Code";
        TransRcptLine_GT."Shortcut Dimension 2 Code" := TransferLine_PT."Shortcut Dimension 2 Code";
        TransRcptLine_GT."Dimension Set ID" := TransferLine_PT."Dimension Set ID";

        TransRcptLine_GT."BET FN New Shortcut Dim 1 Code" := TransferLine_PT."BET FN New Shortcut Dim 1 Code";
        TransRcptLine_GT."BET FN New Shortcut Dim 2 Code" := TransferLine_PT."BET FN New Shortcut Dim 2 Code";
        TransRcptLine_GT."BET FN Transit Shc Dim 1 Code" := TransferLine_PT."BET FN Transit Shc Dim 1 Code";
        TransRcptLine_GT."BET FN Transit Shc Dim 2 Code" := TransferLine_PT."BET FN Transit Shc Dim 2 Code";
        TransRcptLine_GT."BET FN New Dim Set ID" := TransferLine_PT."BET FN New Dim Set ID";
        TransRcptLine_GT."BET FN Transit Dim Set ID" := TransferLine_PT."BET FN Transit Dim Set ID";

        TransRcptLine_GT."Gen. Prod. Posting Group" := TransferLine_PT."Gen. Prod. Posting Group";
        TransRcptLine_GT."Inventory Posting Group" := TransferLine_PT."Inventory Posting Group";
        TransRcptLine_GT."Quantity (Base)" := TransferLine_PT."Qty. to Receive (Base)";
        TransRcptLine_GT."Qty. per Unit of Measure" := TransferLine_PT."Qty. per Unit of Measure";
        TransRcptLine_GT."Unit of Measure Code" := TransferLine_PT."Unit of Measure Code";
        TransRcptLine_GT."Gross Weight" := TransferLine_PT."Gross Weight";
        TransRcptLine_GT."Net Weight" := TransferLine_PT."Net Weight";
        TransRcptLine_GT."Unit Volume" := TransferLine_PT."Unit Volume";
        TransRcptLine_GT."Variant Code" := TransferLine_PT."Variant Code";
        TransRcptLine_GT."Units per Parcel" := TransferLine_PT."Units per Parcel";
        TransRcptLine_GT."Description 2" := TransferLine_PT."Description 2";
        TransRcptLine_GT."Transfer Order No." := TransferLine_PT."Document No.";
        TransRcptLine_GT."Receipt Date" := TransferLine_PT."Receipt Date";
        TransRcptLine_GT."Shipping Agent Code" := TransferLine_PT."Shipping Agent Code";
        TransRcptLine_GT."Shipping Agent Service Code" := TransferLine_PT."Shipping Agent Service Code";
        TransRcptLine_GT."In-Transit Code" := TransferLine_PT."In-Transit Code";
        TransRcptLine_GT."Transfer-from Code" := TransferLine_PT."Transfer-from Code";
        TransRcptLine_GT."Transfer-to Code" := TransferLine_PT."Transfer-to Code";
        TransRcptLine_GT."Transfer-To Bin Code" := TransferLine_PT."Transfer-To Bin Code";
        TransRcptLine_GT."Shipping Time" := TransferLine_PT."Shipping Time";
        TransRcptLine_GT."Item Category Code" := TransferLine_PT."Item Category Code";
        TransRcptLine_GT."BET FN Identification Nos Type" := TransferLine_PT."BET FN Identification Nos Type";
        TransRcptLine_GT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        TransRcptLine_GT."BET FN Size" := TransferLine_PT."BET FN Size";
        TransRcptLine_GT."BET FN Colour" := TransferLine_PT."BET FN Colour";
        TransRcptLine_GT."BET FN EAN Code" := TransferLine_PT."BET FN EAN Code";

        TransRcptLine_GT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        TransRcptLine_GT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        TransRcptLine_GT."BET FN General Bus Post Gr" := TransferLine_PT."BET FN General Bus Post Gr";

        TransRcptLine_GT."BET FN Source Type" := TransferLine_PT."BET FN Source Type";
        TransRcptLine_GT."BET FN Source Subtype" := TransferLine_PT."BET FN Source Subtype";
        TransRcptLine_GT."BET FN Source No" := TransferLine_PT."BET FN Source No";
        TransRcptLine_GT."BET FN Source Line No" := TransferLine_PT."BET FN Source Line No";
        TransRcptLine_GT."BET FN Source Subline No" := TransferLine_PT."BET FN Source Subline No";

        TransRcptLine_GT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";

        OnBeforeInsertTransferReceiptLine(TransRcptHeader_PT, TransferLine_PT, TransRcptLine_GT);

        TransRcptLine_GT.Insert();

        TransferLine_PT.Validate("Quantity Received", TransferLine_PT."Quantity Shipped");

        OnBeforeModifyTransferReceiptLine(TransRcptHeader_PT, TransferLine_PT, TransRcptLine_GT);

        TransferLine_PT.Modify();

        if WhsePostingReceipt_G then begin
            Clear(ItemJnlLine_GT);
            Clear(TempWhseSplitSpecification_GT);
            TransShptLine_LT.Reset();
            TransShptLine_LT.SetRange("Transfer Order No.", TransferLine_PT."Document No.");
            TransShptLine_LT.SetRange("Line No.", TransferLine_PT."Line No.");
            TransShptLine_LT.FindFirst();
            TransShptLine_LT.TestField("Item No.", TransferLine_PT."Item No.");
            TransShptLine_LT.TestField("Variant Code", TransferLine_PT."Variant Code");
            CreateItemJnlLine(TransferLine_PT, TransShptHeader_GT, TransShptLine_LT); // create dummy journal line
            PostWhseJnlLineForReceipt(ItemJnlLine_GT, OriginalQuantity_G, OriginalQuantityBase_G, TempWhseSplitSpecification_GT);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJnlLine(var TransLine3_PT: Record "Transfer Line"; TransShptHeader2_PT: Record "Transfer Shipment Header"; TransShptLine2_PT: Record "Transfer Shipment Line"; var ItemJournalLine: Record "Item Journal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostTransferWithoutTransit(var TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostTransferWithoutTransit(var TransferHeader: Record "Transfer Header"; TransferShipmentHeader: Record "Transfer Shipment Header"; TransferReceiptHeader: Record "Transfer Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferShipmentHeader(TransferHeader: Record "Transfer Header"; var TransferShipmentHeader: Record "Transfer Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferReceiptHeader(TransferHeader: Record "Transfer Header"; var TransferReceiptHeader: Record "Transfer Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferShipmentLine(TransferShipmentHeader: Record "Transfer Shipment Header"; TransferLine: Record "Transfer Line"; var TransferShipmentLine: Record "Transfer Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferReceiptLine(TransferReceiptHeader: Record "Transfer Receipt Header"; TransferLine: Record "Transfer Line"; var TransferReceiptLine: Record "Transfer Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyTransferReceiptLine(TransferReceiptHeader: Record "Transfer Receipt Header"; TransferLine: Record "Transfer Line"; var TransferReceiptLine: Record "Transfer Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostItemJnlLine(TransferShipmentHeader: Record "Transfer Shipment Header"; TransferLine: Record "Transfer Line"; TransferShipmentLine: Record "Transfer Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckInventoryPostingTransferFromLocation(TransferHeader: Record "Transfer Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckInventoryPostingTransferToLocation(TransferHeader: Record "Transfer Header"; var IsHandled: Boolean)
    begin
    end;
}

