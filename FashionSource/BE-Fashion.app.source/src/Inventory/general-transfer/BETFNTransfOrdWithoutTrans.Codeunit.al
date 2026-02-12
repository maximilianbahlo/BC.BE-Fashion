/// <summary>
/// [general-transfer]
/// Modules: 
/// </summary>
codeunit 5079345 "BET FN TransfOrd Without Trans"
{
    TableNo = "Transfer Header";
    Access = Public;
    Permissions = tabledata "G/L Account" = r,
                            tabledata "G/L Entry" = r,
                              tabledata "Inventory Comment Line" = ri,
                              tabledata "Inventory Posting Setup" = r,
                              tabledata "Inventory Setup" = r,
                              tabledata "Item" = r,
                              tabledata "Item Application Entry" = r,
                              tabledata "Item Entry Relation" = rid,
                              tabledata "Item Journal Line" = r,
                              tabledata "Item Ledger Entry" = r,
                              tabledata "Location" = r,
                              tabledata "Posted Whse. Shipment Header" = r,
                              tabledata "Posted Whse. Shipment Line" = r,
                              tabledata "Reservation Entry" = rd,
                              tabledata "Source Code Setup" = r,
                              tabledata "Tracking Specification" = rid,
                              tabledata "Transfer Header" = rm,
                              tabledata "Transfer Line" = rmi,
                              tabledata "Transfer Receipt Header" = ri,
                              tabledata "Transfer Receipt Line" = ri,
                              tabledata "Transfer Shipment Header" = ri,
                              tabledata "Transfer Shipment Line" = ri,
                              tabledata "Warehouse Journal Line" = r,
                              tabledata "Warehouse Receipt Header" = r,
                              tabledata "Warehouse Request" = r,
                              tabledata "Warehouse Shipment Header" = rid,
                              tabledata "Warehouse Shipment Line" = r;

    trigger OnRun()
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
        Inbound_L: Boolean;
        PostingType_L: Option Shipment,Receipt,WithoutTransit;
    begin
#pragma warning disable AL0432
        OnBeforePostTransferWithoutTransit(Rec);
#pragma warning restore AL0432
        OnBeforePostTransferWithoutTransit2(Rec, TempWhseShptHeader_GT, TempWhseRcptHeader_GTT);

        // [Innercompany] Innercompany Umlagerungen: Es wird keine Umlagerung gebucht, sondern über VK- und EK-Rechnung gebucht.
        PostAsInnercompany_G := InnercompanyPostingMgt_LC.IsSalesNeeded(Rec, Inbound_L, PostingType_L::WithoutTransit);
        if PostAsInnercompany_G then
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(Rec, Inbound_L, PostingType_L::WithoutTransit);

        FashionPostShipment(Rec);

        OnAfterPostTransferWithoutTransit(Rec, TransferShipmentHeader, TransferReceiptHeader);

        // [intercompany] create and post sales order from transfer order if order is IC.
        BETFNICTransferOrder.PostICSalesOrderFromTransfer(Rec, TransferShipmentHeader);
    end;

    var
        InventoryPostingSetup_GT: Record "Inventory Posting Setup";
        InvtSetup_GT: Record "Inventory Setup";
        TempItemEntryRelation_GTT: Record "Item Entry Relation" temporary;
        ItemJnlLine_GT: Record "Item Journal Line";
        Location_GT: Record Location;
        PostedWhseShptHeader_GT: Record "Posted Whse. Shipment Header";
        PostedWhseShptLine_GT: Record "Posted Whse. Shipment Line";
        TempHandlingSpecification_GT: Record "Tracking Specification" temporary;
        TempWhseSplitSpecification_GT: Record "Tracking Specification" temporary;
        TransHeader_GT: Record "Transfer Header";
        TransferLine_PT: Record "Transfer Line";
        TransLine2_GT: Record "Transfer Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransRcptLine_GT: Record "Transfer Receipt Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TempWhseRcptHeader_GTT: Record "Warehouse Receipt Header" temporary;
        WhseRqst_GT: Record "Warehouse Request";
        TempWhseShptHeader_GT: Record "Warehouse Shipment Header" temporary;
        WhseShptHeader_GT: Record "Warehouse Shipment Header";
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
        NothingToPostErr: Label 'There is nothing to post.';
        OrderMustBeCompleteShipmentErr: Label 'This order must be a complete shipment.';
        PostingTransferLinesLbl: Label 'Posting transfer lines     #2######', Comment = '%2';
        TransferOrderLbl: Label 'Transfer Order %1', Comment = '%1';

    procedure FashionPostShipment(var Rec_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
        SourceCodeSetup_LT: Record "Source Code Setup";
        UpdateAnalysisView_LC: Codeunit "Update Analysis View";
        UpdateItemAnalysisView_LC: Codeunit "Update Item Analysis View";
        BETFNWhsePostingMgt: Codeunit "BET FN Whse Posting Mgt";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
        BETFNConsgtAdjmtMgt: Codeunit "BET FN Consgt Adjmt Mgt";
        IsHandled: Boolean;
        LineCount_L: Integer;
        NextLineNo_L: Integer;
    begin
        if Rec_PT.Status = Rec_PT.Status::Open then begin
            Codeunit.Run(Codeunit::"Release Transfer Document", Rec_PT);
            Rec_PT.Status := Rec_PT.Status::Open;
            Rec_PT.Modify();
            Rec_PT.Status := Rec_PT.Status::Released;
        end;

        TempItemEntryRelation_GTT.DeleteAll();

        TransHeader_GT := Rec_PT;
        TransHeader_GT.SetHideValidationDialog(HideValidationDialog_G);

        TransHeader_GT.TestField("Transfer-from Code");
        TransHeader_GT.TestField("Transfer-to Code");
        TransHeader_GT.TestField("In-Transit Code", '');
        TransHeader_GT.TestField(Status, TransHeader_GT.Status::Released);

        BETFNWhsePostingMgt.TransOrderPostWithoutTransPreparePosting(TransHeader_GT);

        TransHeader_GT.TestField("Posting Date");

        BETFNConsgtAdjmtMgt.CheckNegativeInventoryForTransferShipment(TransHeader_GT);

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

        if GuiAllowed() then begin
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

        if not IsHandled then
            if not BETFNICTransferOrder.IsIntercompanyTransfer(Rec_PT) then begin   // Skip InventoryPostingSetup if Rec is IC 
                InventoryPostingSetup_GT.SetRange("Location Code", TransHeader_GT."Transfer-to Code");
                InventoryPostingSetup_GT.Find('-');
            end;

        LockTables(InvtSetup_GT."Automatic Cost Posting");

        InsertTransShptHeader(TransHeader_GT);

        if InvtSetup_GT."Copy Comments Order to Shpt." then
            CopyCommentLines(Enum::"Inventory Comment Document Type"::"Transfer Order", Enum::"Inventory Comment Document Type"::"Posted Transfer Shipment", TransHeader_GT."No.", TransferShipmentHeader."No.");

        if WhseShip_G then begin
            WhseShptHeader_GT.Get(TempWhseShptHeader_GT."No.");
            WhsePostShpt_GC.CreatePostedShptHeader(PostedWhseShptHeader_GT, WhseShptHeader_GT, TransferShipmentHeader."No.", TransHeader_GT."Posting Date");
        end;
        // Insert shipment lines
        LineCount_L := 0;

#pragma warning disable LC0031
        // these locktables cannot be removed, since alle record instances must do UPDLOCK here
        if WhseShip_G then
            PostedWhseShptLine_GT.LockTable();
        if InvtPickPutaway_G then
            WhseRqst_GT.LockTable();
#pragma warning restore LC0031            

        TransferLine_PT.SetRange(Quantity);
        TransferLine_PT.SetRange("Qty. to Ship");
        if TransferLine_PT.Find('-') then
            repeat
                LineCount_L := LineCount_L + 1;

                if GuiAllowed() then
                    Window_G.Update(2, LineCount_L);

                if TransferLine_PT."Item No." <> '' then begin
                    Item_LT.Get(TransferLine_PT."Item No.");
                    Item_LT.TestField(Blocked, false);
                end;

                InsertTransShptLine(TransferShipmentHeader, TransferLine_PT);

            until TransferLine_PT.Next() = 0;

        OnFashionPostShipmentAfterInsertTransfShipLines(TransferShipmentHeader, TransHeader_GT);

        InvtSetup_GT.Get();
        if InvtSetup_GT."Automatic Cost Adjustment" <>
           InvtSetup_GT."Automatic Cost Adjustment"::Never
        then begin
            InvtAdjmt_GC.SetProperties(true, InvtSetup_GT."Automatic Cost Posting");
            InvtAdjmt_GC.MakeMultiLevelAdjmt();
        end;


        if WhseShip_G then
            WhseShptLine_GT.ReadIsolation := WhseShptLine_GT.ReadIsolation::UpdLock;

        TransferLine_PT.SetFilter(Quantity, '<>0');
        TransferLine_PT.SetFilter("Qty. to Ship", '<>0');

        if TransferLine_PT.FindSet(true) then begin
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

#pragma warning disable LC0031
        // these locktables cannot be removed, since alle record instances must do UPDLOCK here
        if WhseShip_G then
            WhseShptLine_GT.LockTable();

        TransHeader_GT.LockTable();
#pragma warning restore LC0031

        if WhseShip_G then begin
            WhsePostShpt_GC.PostUpdateWhseDocuments(WhseShptHeader_GT);
            TempWhseShptHeader_GT.Delete();
        end;
        TransHeader_GT."Last Shipment No." := TransferShipmentHeader."No.";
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

        if GuiAllowed() then
            Window_G.Close();

        UpdateAnalysisView_LC.UpdateAll(0, true);
        UpdateItemAnalysisView_LC.UpdateAll(0, true);
        Rec_PT := TransHeader_GT;

    end;

    procedure FashionPostReceipt(var TransHeader_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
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
            RCopyCommentLines(Enum::"Inventory Comment Document Type"::"Transfer Order", Enum::"Inventory Comment Document Type"::"Posted Transfer Receipt", TransHeader_PT."No.", TransferReceiptHeader."No.");
        // Insert receipt lines
        LineCount_L := 0;

        TransferLine_PT.SetRange(Quantity);
        TransferLine_PT.SetRange("Qty. to Receive");

        if TransferLine_PT.FindSet(true) then
            repeat
                LineCount_L := LineCount_L + 1;
                if GuiAllowed() then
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

                InsertTransRcptLine(TransferReceiptHeader, TransferLine_PT);
            until TransferLine_PT.Next() = 0;

        TransHeader_PT."Last Receipt No." := TransferReceiptHeader."No.";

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
        ItemJnlLine_GT."BET FN GTIN Code" := TransferLine_PT."BET FN GTIN Code";

        Item_LT.Get(ItemJnlLine_GT."Item No.");
        ItemJnlLine_GT."BET FN Ident Nos Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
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

    local procedure PostItemJnlLine(var TransferLine: Record "Transfer Line"; TransferShipmentHeader_L: Record "Transfer Shipment Header"; TransShipmentLine: Record "Transfer Shipment Line")
    var
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostItemJnlLine(TransferShipmentHeader_L, TransferLine, TransShipmentLine, IsHandled);

        if IsHandled then
            exit;

        // [intercompany] skip create Item Journal Line 
        if BETFNICTransferOrder.IsIntercompanyTransfer(TransferShipmentHeader_L) then
            exit;

        // Post transfer
        CreateItemJnlLine(TransferLine, TransferShipmentHeader_L, TransShipmentLine);
        ItemJnlPostLine_GC.RunWithCheck(ItemJnlLine_GT);
    end;

    local procedure CopyCommentLines(FromDocumentType_P: Enum "Inventory Comment Document Type"; ToDocumentType_P: Enum "Inventory Comment Document Type"; FromNumber_P: Code[20]; ToNumber_P: Code[20])
    var
        InvtCommentLine2_LT: Record "Inventory Comment Line";
        InvtCommentLine_LT: Record "Inventory Comment Line";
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
        if TransLine3_LT.FindLast() then
            exit(TransLine3_LT."Line No." + 10000);
    end;

    local procedure InsertShptEntryRelation(var TransShptLine_PT: Record "Transfer Shipment Line"): Integer
    var
        ItemEntryRelation_LT: Record "Item Entry Relation";
        TempHandlingSpecification2_LT: Record "Tracking Specification" temporary;
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
    begin
        // PostWhs...
        if WhsePosting_G then begin
            TempWhseSplitSpecification_GT.Reset();
            TempWhseSplitSpecification_GT.DeleteAll();
        end;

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
                    ItemEntryRelation_LT.Init();
                    ItemEntryRelation_LT."Item Entry No." := TempHandlingSpecification2_LT."Entry No.";
                    ItemEntryRelation_LT."Serial No." := TempHandlingSpecification2_LT."Serial No.";
                    ItemEntryRelation_LT."Lot No." := TempHandlingSpecification2_LT."Lot No.";
                    ItemEntryRelation_LT.TransferFieldsTransShptLine(TransShptLine_PT);
                    ItemEntryRelation_LT.Insert();
                    TempItemEntryRelation_GTT := ItemEntryRelation_LT;
                    TempItemEntryRelation_GTT.Insert();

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
        InvtCommentLine2_LT: Record "Inventory Comment Line";
        InvtCommentLine_LT: Record "Inventory Comment Line";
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
        TempWhseJnlLine2_LT: Record "Warehouse Journal Line" temporary;
        WhseJnlLine_LT: Record "Warehouse Journal Line";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WhseJnlPostLine_LC: Codeunit "Whse. Jnl.-Register Line";
        WMSMgmt_LC: Codeunit "WMS Management";
    begin
        ItemJnlLine_PT.Quantity := OriginalQuantity_P;
        ItemJnlLine_PT."Quantity (Base)" := OriginalQuantityBase_P;
        GetLocation(ItemJnlLine_PT."Location Code");
        if Location_GT."Bin Mandatory" then
            if WMSMgmt_LC.CreateWhseJnlLine(ItemJnlLine_PT, 1, WhseJnlLine_LT, false) then begin
                WMSMgmt_LC.SetTransferLine(TransferLine_PT, WhseJnlLine_LT, 0, TransferShipmentHeader."No.");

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
        TempWhseJnlLine2: Record "Warehouse Journal Line" temporary;
        WhseJnlLine: Record "Warehouse Journal Line";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
        WMSMgmt: Codeunit "WMS Management";
    begin
        // Post warehouse journal line for transfer receipt
        ItemJnlLine.Quantity := OriginalQuantity;
        ItemJnlLine."Quantity (Base)" := OriginalQuantityBase;
        GetLocation(ItemJnlLine."New Location Code");
        if Location_GT."Bin Mandatory" then
            if WMSMgmt.CreateWhseJnlLine(ItemJnlLine, 1, WhseJnlLine, true) then begin
                WMSMgmt.SetTransferLine(TransferLine_PT, WhseJnlLine, 1, TransferReceiptHeader."No.");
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
        ItemEntryRelation_LT: Record "Item Entry Relation";
        ShipItemLedgerEntry_LT: Record "Item Ledger Entry";
        TempReceiptItemLedgerEntry_LTT: Record "Item Ledger Entry" temporary;
        ReservationEntry_LT: Record "Reservation Entry";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
    begin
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
                    TransferReceiptLine_LT.Get(TransferReceiptHeader."No.", ItemEntryRelation_LT."Source Ref. No.");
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
#pragma warning disable LC0068
        ReceiptItemLedgerEntry_PT.DeleteAll();
#pragma warning restore LC0068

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
#pragma warning disable LC0068
                ReceiptItemLedgerEntry_PT.Insert();
#pragma warning restore LC0068
            until ItemApplicationEntry_LT.Next() = 0;

    end;

    local procedure InsertTransShptHeader(TransferHeader: Record "Transfer Header")
    var
        NoSeries: Codeunit "No. Series";
    begin
        TransferShipmentHeader.Init();
        TransferShipmentHeader.CopyFromTransferHeader(TransferHeader);
        TransferShipmentHeader."No. Series" := InvtSetup_GT."Posted Transfer Shpt. Nos.";

        if (TransferHeader."BET FN Shipment No." <> '') then
            TransferShipmentHeader."No." := TransferHeader."BET FN Shipment No."
        else
            TransferShipmentHeader."No." :=
            NoSeries.GetNextNo(
              InvtSetup_GT."Posted Transfer Shpt. Nos.", TransferHeader."Posting Date", true);

        TransferShipmentHeader."BET FN Transfer From Zone Code" := TransferHeader."BET FN Transfer From Zone Code";
        TransferShipmentHeader."BET FN Transfer To Zone Code" := TransferHeader."BET FN Transfer To Zone Code";

        OnBeforeInsertTransferShipmentHeader(TransferHeader, TransferShipmentHeader);

        TransferShipmentHeader.Insert();
    end;

    local procedure InsertTransShptLine(TransShptHeader_LT: Record "Transfer Shipment Header"; TransferLine_LT: Record "Transfer Line")
    var
        TransShptLine_LT: Record "Transfer Shipment Line";
    begin
        TransShptLine_LT.Init();
        TransShptLine_LT."Document No." := TransShptHeader_LT."No.";
        TransShptLine_LT.CopyFromTransferLine(TransferLine_LT);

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

    local procedure InsertTransRcptHeader(TransferHeader: Record "Transfer Header")
    var
        NoSeries: Codeunit "No. Series";
    begin
        TransferReceiptHeader.Init();
        TransferReceiptHeader.CopyFromTransferHeader(TransferHeader);
        TransferReceiptHeader."No. Series" := InvtSetup_GT."Posted Transfer Rcpt. Nos.";

        if (TransferHeader."BET FN Receiving No" <> '') then
            TransferReceiptHeader."No." := TransferHeader."BET FN Receiving No"
        else
            TransferReceiptHeader."No." :=
            NoSeries.GetNextNo(
              InvtSetup_GT."Posted Transfer Rcpt. Nos.", TransferHeader."Posting Date", true);

        TransferReceiptHeader."BET FN Transfer From Zone Code" := TransferHeader."BET FN Transfer From Zone Code";
        TransferReceiptHeader."BET FN Transfer To Zone Code" := TransferHeader."BET FN Transfer To Zone Code";

        OnBeforeInsertTransferReceiptHeader(TransferHeader, TransferReceiptHeader);

        TransferReceiptHeader.Insert();
    end;

    local procedure InsertTransRcptLine(TransRcptHeader_PT: Record "Transfer Receipt Header"; var TransferLine: Record "Transfer Line")
    var
        TransShptLine_LT: Record "Transfer Shipment Line";
    begin
        TransRcptLine_GT.Init();
        TransRcptLine_GT.CopyFromTransferLine(TransferLine);
        TransRcptLine_GT."Document No." := TransRcptHeader_PT."No.";

        OnBeforeInsertTransferReceiptLine(TransRcptHeader_PT, TransferLine, TransRcptLine_GT);

        TransRcptLine_GT.Insert();

        TransferLine.Validate("Quantity Received", TransferLine."Quantity Shipped");

        OnBeforeModifyTransferReceiptLine(TransRcptHeader_PT, TransferLine, TransRcptLine_GT);

        TransferLine.Modify();

        if WhsePostingReceipt_G then begin
            Clear(ItemJnlLine_GT);
            Clear(TempWhseSplitSpecification_GT);
            TransShptLine_LT.Reset();
            TransShptLine_LT.SetRange("Transfer Order No.", TransferLine."Document No.");
            TransShptLine_LT.SetRange("Line No.", TransferLine."Line No.");
            TransShptLine_LT.FindFirst();
            TransShptLine_LT.TestField("Item No.", TransferLine."Item No.");
            TransShptLine_LT.TestField("Variant Code", TransferLine."Variant Code");
            CreateItemJnlLine(TransferLine, TransferShipmentHeader, TransShptLine_LT); // create dummy journal line
            PostWhseJnlLineForReceipt(ItemJnlLine_GT, OriginalQuantity_G, OriginalQuantityBase_G, TempWhseSplitSpecification_GT);
        end;
    end;

    local procedure LockTables(AutoCostPosting: Boolean)
    var
        GLEntry: Record "G/L Entry";
    begin
        if AutoCostPosting then begin
            GLEntry.ReadIsolation := GLEntry.ReadIsolation::UpdLock;

#pragma warning disable AA0175
            if GLEntry.FindLast() then;
#pragma warning restore AA0175
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJnlLine(var TransLine3_PT: Record "Transfer Line"; TransShptHeader2_PT: Record "Transfer Shipment Header"; TransShptLine2_PT: Record "Transfer Shipment Line"; var ItemJournalLine: Record "Item Journal Line")
    begin
    end;

    [Obsolete('#47850: use OnBeforePostTransferWithoutTransit2() instead.', '27.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforePostTransferWithoutTransit(var TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostTransferWithoutTransit2(var TransferHeader: Record "Transfer Header"; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary)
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

    [IntegrationEvent(false, false)]
    local procedure OnFashionPostShipmentAfterInsertTransfShipLines(var TransferShipmentHeader: Record "Transfer Shipment Header"; var TransHeader: Record "Transfer Header")
    begin
    end;
}

