/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
codeunit 5079253 "BET FN Purchase Order Spt Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Purchase Order Split Ln" = rid,
        tabledata "BET FN Purchase Order Spt Ent" = ri,
        tabledata "BET FN Purchase Order Spt Hdr" = rimd,
        tabledata "Item Variant" = r,
        tabledata "Purchase Header" = rmi,
        tabledata "Purchase Line" = rmi;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";


    procedure CalculateMatrixValues(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; var ValueSet_P: array[40] of Decimal)
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
        VariantArray_L: array[40] of Code[10];
        Sum_L: Decimal;
        i: Integer;
    begin
        if not PurchaseOrderSplitHeader_LT.Get(PurchaseOrderSplitLine_PT."Document No.") then
            exit;
        Clear(ValueSet_P);

        FillVariantArray(PurchaseOrderSplitLine_PT, VariantArray_L);

        for i := 1 to ArrayLen(VariantArray_L) do begin
            ValueSet_P[i] := GetValueByType(PurchaseOrderSplitLine_PT, VariantArray_L[i]);

            Sum_L := Sum_L + ValueSet_P[i];

            ValueSet_P[41] := Sum_L;
        end;
    end;

    procedure CallOrderSplit(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
        TempPurchaseOrderSplitEntry_LTT: Record "BET FN Purchase Order Spt Ent" temporary;
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
        IsHandled: Boolean;
    begin
        OnBeforeCallOrderSplit(PurchaseHeader_PT, IsHandled);
        if IsHandled then
            exit;

        PurchaseHeader_PT.TestStatusOpen();

        PurchaseOrderSplitHeader_LT.Reset();
        PurchaseOrderSplitHeader_LT.SetCurrentKey("Source Document No.", Finished);
        PurchaseOrderSplitHeader_LT.SetRange("Source Document No.", PurchaseHeader_PT."No.");
        PurchaseOrderSplitHeader_LT.SetRange(Finished, false);
        if PurchaseOrderSplitHeader_LT.FindFirst() then begin
            //Ordersplit Posten vom ersten gefundenen Beleg merken
            PurchaseOrderSplitEntry_LT.Reset();
            PurchaseOrderSplitEntry_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
            PurchaseOrderSplitEntry_LT.SetRange("Document No.", PurchaseOrderSplitHeader_LT."No.");
            if PurchaseOrderSplitEntry_LT.FindSet(true) then
                repeat
                    TempPurchaseOrderSplitEntry_LTT.Init();
                    TempPurchaseOrderSplitEntry_LTT := PurchaseOrderSplitEntry_LT;
                    TempPurchaseOrderSplitEntry_LTT.Insert();
                until PurchaseOrderSplitEntry_LT.Next() = 0;

            PurchaseOrderSplitHeader_LT.DeleteAll(true);
        end;

        CreateOrderSplitDocument(PurchaseHeader_PT, TempPurchaseOrderSplitEntry_LTT);

        CallRunOrderSplitPage(PurchaseHeader_PT, PurchaseOrderSplitHeader_LT);

        OnAfterCallOrderSplit(PurchaseHeader_PT);
    end;

    procedure CheckIfVariantIsInPurchaseOrder(DocumentNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Document No.", DocumentNo_P);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", ItemNo_P);
        PurchaseLine_LT.SetRange("Variant Code", VariantCode_P);
        exit(not PurchaseLine_LT.IsEmpty());
    end;

    procedure CheckSplitQuantities(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"): Boolean
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        VariantArray_L: array[40] of Code[10];
        i: Integer;
    begin
        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        PurchaseOrderSplitLine_LT.SetRange("Line Type", PurchaseOrderSplitLine_LT."Line Type"::"Quantity for Split Order");
        PurchaseOrderSplitLine_LT.SetRange(Finished, false);
        if PurchaseOrderSplitLine_LT.FindSet(true) then
            repeat
                FillVariantArray(PurchaseOrderSplitLine_LT, VariantArray_L);

                //Prüfung auf Negativrestmengen in Ursprungsbestellung
                for i := 1 to ArrayLen(VariantArray_L) do
                    if GetOrderSplitQty(PurchaseOrderSplitLine_LT, VariantArray_L[i]) <> 0 then
                        exit(true);
            until PurchaseOrderSplitLine_LT.Next() = 0;

        exit(false);
    end;

    procedure CheckVariantExists(ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        exit(ItemVariant_LT.Get(ItemNo_P, VariantCode_P));
    end;

    procedure CreateOrderFromOrderSplitDocument(var PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        PurchCommentLine: Record "Purch. Comment Line";
        DstPurchaseHeader_LT: Record "Purchase Header";
        SrcPurchaseHeader_LT: Record "Purchase Header";
        DstPurchaseLine_LT: Record "Purchase Line";
        SrcPurchaseLine_LT: Record "Purchase Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NoSeries: Codeunit "No. Series";
        IsHandled: Boolean;
        OrderCreated_L: Boolean;
        VariantArray_L: array[40] of Code[10];
        DestOrderNo_L: Code[20];
        DirectUnitCost_L: Decimal;
        GrossSalesPrice_L: Decimal;
        QtyToSplit_L: Decimal;
        i: Integer;
        NextLineNo_L: Integer;
        SplitNo_L: Integer;
        CreateSplitOrderLbl: Label 'Create Split Order';
    begin
        PurchaseOrderSplitHeader_PT.TestField(Finished, false);
        PurchaseOrderSplitHeader_PT.TestField("Expected Receipt Date");
        //PurchaseOrderSplitHeader_PT.TestField("Shipment Date Ex Work");

        CheckRemainingQuantities(PurchaseOrderSplitHeader_PT);

        SrcPurchaseHeader_LT.Get(SrcPurchaseHeader_LT."Document Type"::Order, PurchaseOrderSplitHeader_PT."Source Document No.");

        OrderCreated_L := false;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        PurchaseOrderSplitLine_LT.SetRange("Line Type", PurchaseOrderSplitLine_LT."Line Type"::"Quantity for Split Order");
        PurchaseOrderSplitLine_LT.SetRange(Finished, false);
        if PurchaseOrderSplitLine_LT.FindSet(true) then begin
            DialogMgt_GC.OpenDialog(PurchaseOrderSplitLine_LT.Count(), CreateSplitOrderLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                FillVariantArray(PurchaseOrderSplitLine_LT, VariantArray_L);

                for i := 1 to ArrayLen(VariantArray_L) do begin
                    QtyToSplit_L := GetOrderSplitQty(PurchaseOrderSplitLine_LT, VariantArray_L[i]);
                    if QtyToSplit_L <> 0 then begin
                        //Neuer Bestellkopf
                        if not OrderCreated_L then begin
                            if BETFNFashionSetup."Split Order Nos." = '' then begin
                                //Splitextension bestimmen
                                SplitNo_L := 1;
                                while DstPurchaseHeader_LT.Get(DstPurchaseHeader_LT."Document Type"::Order, CopyStr(SrcPurchaseHeader_LT."No." + '+' + Format(SplitNo_L), 1, MaxStrLen(DstPurchaseHeader_LT."No."))) do
                                    SplitNo_L := SplitNo_L + 1;
                            end;
                            DstPurchaseHeader_LT.SetHideValidationDialog(true);
                            DstPurchaseHeader_LT.Init();
                            DstPurchaseHeader_LT := SrcPurchaseHeader_LT;

                            IsHandled := false;
                            OnBeforeSetSplitOrderDocumentNo(DstPurchaseHeader_LT, SrcPurchaseHeader_LT, IsHandled);
                            if not IsHandled then
                                if BETFNFashionSetup."Split Order Nos." = '' then
                                    DstPurchaseHeader_LT."No." := CopyStr(SrcPurchaseHeader_LT."No." + '+' + Format(SplitNo_L), 1, MaxStrLen(DstPurchaseHeader_LT."No."))
                                else
                                    DstPurchaseHeader_LT."No." := NoSeries.GetNextNo(BETFNFashionSetup."Split Order Nos.", WorkDate(), true);

                            DstPurchaseHeader_LT."Buy-from Vendor No." := '';
                            DstPurchaseHeader_LT.Insert();

                            IsHandled := false;
                            OnBeforeValidateBuyFromVendorNo(DstPurchaseHeader_LT, SrcPurchaseHeader_LT, PurchaseOrderSplitHeader_PT, IsHandled);
                            if not IsHandled then
                                DstPurchaseHeader_LT.Validate("Buy-from Vendor No.", SrcPurchaseHeader_LT."Buy-from Vendor No.");
                            DstPurchaseHeader_LT."BET FN Attached To Order" := PurchaseOrderSplitHeader_PT."Source Document No.";
                            DstPurchaseHeader_LT."Order Date" := SrcPurchaseHeader_LT."Order Date";

                            DstPurchaseHeader_LT."BET FN Shipping Agent Code" := PurchaseOrderSplitHeader_PT."Shipping Agent Code";
                            DstPurchaseHeader_LT."BET FN Shipping Agt Serv Code" := PurchaseOrderSplitHeader_PT."Shipping Agent Service Code";
                            DstPurchaseHeader_LT."BET FN Shipping Cntry Rgn Code" := PurchaseOrderSplitHeader_PT."Shipping Country/Region Code";
                            DstPurchaseHeader_LT."BET FN Exit Point" := PurchaseOrderSplitHeader_PT."Exit Point";
                            DstPurchaseHeader_LT."Lead Time Calculation" := PurchaseOrderSplitHeader_PT."Lead Time Calculation";

                            DstPurchaseHeader_LT.Validate("Expected Receipt Date", PurchaseOrderSplitHeader_PT."Expected Receipt Date");
                            DstPurchaseHeader_LT.Validate("BET FN Shipment Date Ex Work", PurchaseOrderSplitHeader_PT."Shipment Date Ex Work");

                            DstPurchaseHeader_LT."Shipment Method Code" := PurchaseOrderSplitHeader_PT."Shipment Method Code";

                            DstPurchaseHeader_LT."Shortcut Dimension 1 Code" := SrcPurchaseHeader_LT."Shortcut Dimension 1 Code";
                            DstPurchaseHeader_LT."Shortcut Dimension 2 Code" := SrcPurchaseHeader_LT."Shortcut Dimension 2 Code";
                            DstPurchaseHeader_LT."Dimension Set ID" := SrcPurchaseHeader_LT."Dimension Set ID";

                            DstPurchaseHeader_LT."Vendor Order No." := '';
                            DstPurchaseHeader_LT."Vendor Shipment No." := '';
                            DstPurchaseHeader_LT."Vendor Invoice No." := '';
                            DstPurchaseHeader_LT."BET FN Shipping Date ETD" := 0D;

                            UpdateShippingAndPayToOptions(DstPurchaseHeader_LT, SrcPurchaseHeader_LT);

                            OnCreateOrderFromSplitDocBeforeDestPurchHdrModify(DstPurchaseHeader_LT, SrcPurchaseHeader_LT, PurchaseOrderSplitHeader_PT);

                            DstPurchaseHeader_LT.Modify();

                            if BETFNFashionSetup."Split Order Nos." = '' then
                                DestOrderNo_L := CopyStr(SrcPurchaseHeader_LT."No." + '+' + Format(SplitNo_L), 1, MaxStrLen(DestOrderNo_L))
                            else
                                DestOrderNo_L := DstPurchaseHeader_LT."No.";

                            // Copy purchase comments
                            PurchCommentLine.CopyHeaderComments(SrcPurchaseHeader_LT."Document Type".AsInteger(), DstPurchaseHeader_LT."Document Type".AsInteger(), SrcPurchaseHeader_LT."No.", DstPurchaseHeader_LT."No.");

                            OrderCreated_L := true;
                        end;

                        //Neue Bestellzeilen                        
                        DstPurchaseLine_LT.Reset();
                        DstPurchaseLine_LT.SetRange("Document Type", DstPurchaseHeader_LT."Document Type");
                        DstPurchaseLine_LT.SetRange("Document No.", DstPurchaseHeader_LT."No.");
                        DstPurchaseLine_LT.ReadIsolation := DstPurchaseLine_LT.ReadIsolation::UpdLock;

                        if DstPurchaseLine_LT.FindLast() then
                            NextLineNo_L := DstPurchaseLine_LT."Line No." + 10000
                        else
                            NextLineNo_L := 10000;

                        SrcPurchaseLine_LT.Reset();
                        SrcPurchaseLine_LT.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %");
                        SrcPurchaseLine_LT.SetRange("Document Type", SrcPurchaseHeader_LT."Document Type");
                        SrcPurchaseLine_LT.SetRange("Document No.", SrcPurchaseHeader_LT."No.");
                        SrcPurchaseLine_LT.SetRange(Type, SrcPurchaseLine_LT.Type::Item);
                        SrcPurchaseLine_LT.SetRange("No.", PurchaseOrderSplitLine_LT."Item No.");
                        SrcPurchaseLine_LT.SetRange("Variant Code", VariantArray_L[i]);
                        SrcPurchaseLine_LT.SetFilter(Quantity, '>%1', 0);
                        SrcPurchaseLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
                        SrcPurchaseLine_LT.SetRange("BET FN Lot Code", '');
                        OnCreateOrderSplitLinesOnAfterSetSrcFilters(SrcPurchaseLine_LT, SrcPurchaseHeader_LT);
                        if SrcPurchaseLine_LT.FindSet(true) then
                            repeat
                                DstPurchaseLine_LT.Init();
                                DstPurchaseLine_LT := SrcPurchaseLine_LT;
                                OnAfterInitDstPurchaseLine(DstPurchaseLine_LT, SrcPurchaseLine_LT, DstPurchaseHeader_LT, SrcPurchaseHeader_LT);
                                DstPurchaseLine_LT."Document No." := DstPurchaseHeader_LT."No.";
                                DstPurchaseLine_LT."Line No." := NextLineNo_L;
                                NextLineNo_L := NextLineNo_L + 10000;
                                DstPurchaseLine_LT."Buy-from Vendor No." := DstPurchaseHeader_LT."Buy-from Vendor No.";
                                DstPurchaseLine_LT."Pay-to Vendor No." := DstPurchaseHeader_LT."Pay-to Vendor No.";
                                DstPurchaseLine_LT."Quantity Received" := 0;
                                DstPurchaseLine_LT."Qty. Received (Base)" := 0;
                                DstPurchaseLine_LT."Quantity Invoiced" := 0;
                                DstPurchaseLine_LT."Qty. Invoiced (Base)" := 0;
                                DstPurchaseLine_LT."Return Qty. Shipped" := 0;
                                DstPurchaseLine_LT."Return Qty. Shipped (Base)" := 0;
                                DstPurchaseLine_LT."Qty. Rcd. Not Invoiced" := 0;
                                DstPurchaseLine_LT."Qty. Rcd. Not Invoiced (Base)" := 0;
                                DstPurchaseLine_LT."Amt. Rcd. Not Invoiced" := 0;
                                DstPurchaseLine_LT."Amt. Rcd. Not Invoiced (LCY)" := 0;
                                DstPurchaseLine_LT."Return Shpd. Not Invd." := 0;
                                DstPurchaseLine_LT."Return Shpd. Not Invd. (LCY)" := 0;

                                DstPurchaseLine_LT.Validate("No.", PurchaseOrderSplitLine_LT."Item No.");
                                DstPurchaseLine_LT.Validate("Variant Code", VariantArray_L[i]);

                                DstPurchaseLine_LT."Shortcut Dimension 1 Code" := SrcPurchaseLine_LT."Shortcut Dimension 1 Code";
                                DstPurchaseLine_LT."Shortcut Dimension 2 Code" := SrcPurchaseLine_LT."Shortcut Dimension 2 Code";
                                DstPurchaseLine_LT."Dimension Set ID" := SrcPurchaseLine_LT."Dimension Set ID";

                                DstPurchaseLine_LT."BET FN Attached To Order No" := SrcPurchaseLine_LT."Document No.";
                                DstPurchaseLine_LT."BET FN Assigned Order Line No" := SrcPurchaseLine_LT."Line No.";

                                // DstPurchaseLine_LT.UpdateDirectOrdersNot_FN(true);

                                DirectUnitCost_L := SrcPurchaseLine_LT."Direct Unit Cost";
                                GrossSalesPrice_L := SrcPurchaseLine_LT."BET FN Gross Sales Price LCY";

                                HandleDeductionSrcPurchLineQty(PurchaseOrderSplitHeader_PT, DstPurchaseLine_LT, SrcPurchaseLine_LT, DirectUnitCost_L, GrossSalesPrice_L, QtyToSplit_L);

                                DstPurchaseLine_LT.Validate("Direct Unit Cost", DirectUnitCost_L);
                                DstPurchaseLine_LT.Validate("BET FN Gross Sales Price LCY", GrossSalesPrice_L);

                                IsHandled := false;
                                OnBeforeInsertDestinationPurchaseLine(DstPurchaseLine_LT, SrcPurchaseLine_LT, DstPurchaseHeader_LT, IsHandled);
                                if not IsHandled then begin
                                    DstPurchaseLine_LT.Insert(true);
                                    OnAfterInsertDestinationPurchaseLine(DstPurchaseLine_LT, SrcPurchaseLine_LT, DstPurchaseHeader_LT);
                                end;
                            until (SrcPurchaseLine_LT.Next() = 0) or (QtyToSplit_L = 0);
                    end;
                end;
            until PurchaseOrderSplitLine_LT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        // Copy purchase comment lines
        CopyComments(SrcPurchaseHeader_LT, DstPurchaseHeader_LT);

        if OrderCreated_L then begin
            PurchaseOrderSplitHeader_PT."Destination Document No." := DestOrderNo_L;
            PurchaseOrderSplitHeader_PT.Modify();

            //Beleg abschließen
            FinishOrderSplitDocument(PurchaseOrderSplitHeader_PT);
        end;

        OnAfterCreateOrderFromOrderSplitDocument(PurchaseOrderSplitHeader_PT, SrcPurchaseHeader_LT, DstPurchaseHeader_LT, OrderCreated_L);
        exit(OrderCreated_L);
    end;

    /// <summary>
    /// Distributes the split quantity to the destination purchase line and deducts it from the source purchase line.
    /// </summary>
    /// <param name="PurchaseOrderSptHdr">Purchase order split header that controls the split operation.</param>
    /// <param name="DstPurchaseLine">Destination purchase line to which the quantity is applied.</param>
    /// <param name="SrcPurchaseLine">Source purchase line from which the quantity is deducted.</param>
    /// <param name="DirectUnitCost">Direct unit cost that is restored on both source and destination lines after the quantity change.</param>
    /// <param name="GrossSalesPrice">Gross sales price (LCY) that is restored after the quantity change.</param>
    /// <param name="QtyToSplit">Split quantity to distribute; set to 0 after full transfer or reduced by the transferred quantity.</param>
    local procedure HandleDeductionSrcPurchLineQty(PurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr"; var DstPurchaseLine: Record "Purchase Line"; var SrcPurchaseLine: Record "Purchase Line"; DirectUnitCost: Decimal; GrossSalesPrice: Decimal; var QtyToSplit: Decimal)
    var
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        IsHandled: Boolean;
    begin
        OnBeforeHandleDeductionSrcPurchLineQty(PurchaseOrderSptHdr, DstPurchaseLine, SrcPurchaseLine, DirectUnitCost, GrossSalesPrice, QtyToSplit, IsHandled);
        if IsHandled then
            exit;

        BETFNPurchaseLineFunctions.FillOriginalQuantity(SrcPurchaseLine);

        if SrcPurchaseLine.Quantity >= QtyToSplit then begin
            DstPurchaseLine.Validate(Quantity, QtyToSplit);

            SrcPurchaseLine.Validate(Quantity, SrcPurchaseLine.Quantity - QtyToSplit);
            SrcPurchaseLine.Validate("Direct Unit Cost", DirectUnitCost);
            SrcPurchaseLine.Validate("BET FN Gross Sales Price LCY", GrossSalesPrice);
            SrcPurchaseLine.Modify();
            QtyToSplit := 0;
        end else begin
            DstPurchaseLine.Validate(Quantity, SrcPurchaseLine.Quantity);
            QtyToSplit := QtyToSplit - DstPurchaseLine.Quantity;
            SrcPurchaseLine.Validate(Quantity, 0);
            SrcPurchaseLine.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDestinationPurchaseLine(var DstPurchaseLine: Record "Purchase Line"; var SrcPurchaseLine: Record "Purchase Line"; var DstPurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertDestinationPurchaseLine(var DstPurchaseLine: Record "Purchase Line"; var SrcPurchaseLine: Record "Purchase Line"; var DstPurchaseHeader: Record "Purchase Header")
    begin
    end;

    local procedure UpdateShippingAndPayToOptions(var DstPurchaseHeader: Record "Purchase Header"; var SrcPurchaseHeader: Record "Purchase Header")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateShippingAndPayToOptions(DstPurchaseHeader, SrcPurchaseHeader, IsHandled);
        if not IsHandled then begin
            if SrcPurchaseHeader."Sell-to Customer No." <> DstPurchaseHeader."Sell-to Customer No." then
                DstPurchaseHeader.Validate("Sell-to Customer No.", SrcPurchaseHeader."Sell-to Customer No.");
            if SrcPurchaseHeader."Location Code" <> DstPurchaseHeader."Location Code" then
                DstPurchaseHeader.Validate("Location Code", SrcPurchaseHeader."Location Code");
            if SrcPurchaseHeader."Pay-to Vendor No." <> DstPurchaseHeader."Pay-to Vendor No." then
                DstPurchaseHeader.Validate("Pay-to Vendor No.", SrcPurchaseHeader."Pay-to Vendor No.");
            if SrcPurchaseHeader."Remit-to Code" <> DstPurchaseHeader."Remit-to Code" then
                DstPurchaseHeader.Validate("Remit-to Code", SrcPurchaseHeader."Remit-to Code");

            OnBeforeUpdateShipToAddress(DstPurchaseHeader, SrcPurchaseHeader, IsHandled);
            if not IsHandled then begin
                DstPurchaseHeader."Ship-to Code" := SrcPurchaseHeader."Ship-to Code";
                DstPurchaseHeader."Ship-to Name" := SrcPurchaseHeader."Ship-to Name";
                DstPurchaseHeader."Ship-to Name 2" := SrcPurchaseHeader."Ship-to Name 2";
                DstPurchaseHeader."Ship-to Address" := SrcPurchaseHeader."Ship-to Address";
                DstPurchaseHeader."Ship-to Address 2" := SrcPurchaseHeader."Ship-to Address 2";
                DstPurchaseHeader."Ship-to City" := SrcPurchaseHeader."Ship-to City";
                DstPurchaseHeader."Ship-to Contact" := SrcPurchaseHeader."Ship-to Contact";
                DstPurchaseHeader."Ship-to Post Code" := SrcPurchaseHeader."Ship-to Post Code";
                DstPurchaseHeader."Ship-to County" := SrcPurchaseHeader."Ship-to County";
                DstPurchaseHeader."Ship-to Country/Region Code" := SrcPurchaseHeader."Ship-to Country/Region Code";
            end;

            OnBeforeUpdatePayToAddress(DstPurchaseHeader, SrcPurchaseHeader, IsHandled);
            if not IsHandled then begin
                DstPurchaseHeader."Pay-to Name" := SrcPurchaseHeader."Pay-to Name";
                DstPurchaseHeader."Pay-to Name 2" := SrcPurchaseHeader."Pay-to Name 2";
                DstPurchaseHeader."Pay-to Address" := SrcPurchaseHeader."Pay-to Address";
                DstPurchaseHeader."Pay-to Address 2" := SrcPurchaseHeader."Pay-to Address 2";
                DstPurchaseHeader."Pay-to City" := SrcPurchaseHeader."Pay-to City";
                DstPurchaseHeader."Pay-to Contact" := SrcPurchaseHeader."Pay-to Contact";
                DstPurchaseHeader."Pay-to Post Code" := SrcPurchaseHeader."Pay-to Post Code";
                DstPurchaseHeader."Pay-to County" := SrcPurchaseHeader."Pay-to County";
                DstPurchaseHeader."Pay-to Country/Region Code" := SrcPurchaseHeader."Pay-to Country/Region Code";
            end;
        end;

        OnAfterUpdateShippingAndPayToOptions(DstPurchaseHeader, SrcPurchaseHeader);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePayToAddress(var DstPurchaseHeader: Record "Purchase Header"; var SrcPurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateShipToAddress(var DstPurchaseHeader: Record "Purchase Header"; var SrcPurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateShippingAndPayToOptions(var DstPurchaseHeader: Record "Purchase Header"; var SrcPurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateShippingAndPayToOptions(var DstPurchaseHeader: Record "Purchase Header"; var SrcPurchaseHeader: Record "Purchase Header")
    begin
    end;

    /// <summary>
    /// Split Order Verarbeitung nach Löschen einer EK-Bestellung.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Purchase header that is being deleted.</param>
    procedure ProcessSplitHeaderOnPurchHeaderDelete(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
    begin
        if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then begin
            CheckAssignedOrders(PurchaseHeader_PT);
            TakeOverQuantitiesToSourceOrder(PurchaseHeader_PT, 0);

            PurchaseOrderSplitHeader_LT.Reset();
            PurchaseOrderSplitHeader_LT.SetCurrentKey("Destination Document No.");
            PurchaseOrderSplitHeader_LT.SetRange("Destination Document No.", PurchaseHeader_PT."No.");
            if not PurchaseOrderSplitHeader_LT.IsEmpty() then
                PurchaseOrderSplitHeader_LT.DeleteAll(true);
        end;
    end;

    procedure SaveValueFromMatrix(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; NewValue_P: Decimal)
    var
        MayNotExceedErr: Label '%1 cannot be greater than %2.', Comment = '%1 %2';
    begin
        case PurchaseOrderSplitLine_PT."Line Type" of
            PurchaseOrderSplitLine_PT."Line Type"::"Quantity for Split Order":
                begin
                    PostPurchaseOrderSplitEntry(PurchaseOrderSplitLine_PT, Variant_P, NewValue_P);
                    CheckOutstandingQtyInPurchLine(PurchaseOrderSplitLine_PT, Variant_P, MayNotExceedErr);
                end;
            PurchaseOrderSplitLine_PT."Line Type"::"Outst. Quantity in Source Purchase Order":
                begin
                    if GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) < NewValue_P then
                        Error(MayNotExceedErr, Format(PurchaseOrderSplitLine_PT."Line Type"::"Outst. Quantity in Source Purchase Order"), Format(PurchaseOrderSplitLine_PT."Line Type"::"Possible Quantity for Split Order"));

                    PostPurchaseOrderSplitEntry(PurchaseOrderSplitLine_PT, Variant_P, GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) - NewValue_P);
                end;
        end;
    end;

    local procedure CheckOutstandingQtyInPurchLine(var PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; MayNotExceedErr: Text)
    var
        IsHandled: Boolean;
    begin
        OnBeforeCheckOutstandingQtyInPurchLine(PurchaseOrderSplitLine_PT, Variant_P, MayNotExceedErr, IsHandled);
        if IsHandled then
            exit;
#pragma warning disable LC0048
        if GetOrderSplitQty(PurchaseOrderSplitLine_PT, Variant_P) > GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) then
            Error(MayNotExceedErr, Format(PurchaseOrderSplitLine_PT."Line Type"::"Quantity for Split Order"), Format(PurchaseOrderSplitLine_PT."Line Type"::"Outst. Quantity in Source Purchase Order"));
    end;
#pragma warning restore LC0048

#pragma warning disable AL0432

    [Obsolete('#37157 Pending removal - Not Used', '26.0')]
    procedure UpdatePlannedQtyProcessChain(ProcessChainNo_P: Code[20]; OrderNo_P: Code[20]; ItemNo_P: Code[20]; ColourCode_P: Code[35])
    var
        ModelProcedureLine_LT: Record "BET FN Model Procedure Line";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Document No.", OrderNo_P);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", ItemNo_P);
        PurchaseLine_LT.SetRange("BET FN Colour", ColourCode_P);
        if not PurchaseLine_LT.IsEmpty() then begin
            PurchaseLine_LT.CalcSums(Quantity);
            ModelProcedureLine_LT.Reset();
            ModelProcedureLine_LT.SetRange("Process Chain No.", ProcessChainNo_P);
            if not ModelProcedureLine_LT.IsEmpty() then
                ModelProcedureLine_LT.ModifyAll(Quantity, PurchaseLine_LT.Quantity);
        end;
    end;
#pragma warning restore AL0432

    local procedure CheckAssignedOrders(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        SplitOrderMustBeDeletedFirstErr: Label 'The split purchase order %2 was created from purchase order %1. The split purchase order %2 must first be deleted before purchase order %1 can be deleted.', Comment = '%1 %2';
    begin
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetCurrentKey("BET FN Attached To Order");
        PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseHeader_LT.SetRange("BET FN Attached To Order", PurchaseHeader_PT."No.");
        if PurchaseHeader_LT.FindFirst() then
            Error(SplitOrderMustBeDeletedFirstErr, PurchaseHeader_PT."No.", PurchaseHeader_LT."No.");
    end;

    local procedure CheckRemainingQuantities(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
        VariantArray_L: array[40] of Code[10];
        i: Integer;
        NegativeRemainingQuantitiesNotAllowedErr: Label 'Negative remaining quantities or zero quantities in the source purchase order are not allowed. Affected:\\Item: %1 %2,\colour: %3 %4,\size run: %5,\size: %6.', Comment = '%1 %2 %3 %4 %5 %6';
    begin
        OnBeforeCheckRemainingQuantities(PurchaseOrderSplitHeader_PT, IsHandled);
        if IsHandled then
            exit;

        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        PurchaseOrderSplitLine_LT.SetRange("Line Type", PurchaseOrderSplitLine_LT."Line Type"::"Quantity for Split Order");
        PurchaseOrderSplitLine_LT.SetRange(Finished, false);
        if PurchaseOrderSplitLine_LT.FindSet(true) then
            repeat
                FillVariantArray(PurchaseOrderSplitLine_LT, VariantArray_L);

                //Prüfung auf Negativrestmengen in Ursprungsbestellung
                for i := 1 to ArrayLen(VariantArray_L) do
                    if GetRemainingPurchaseOrderQty(PurchaseOrderSplitLine_LT, VariantArray_L[i]) < 0 then begin
                        PurchaseOrderSplitLine_LT.CalcFields("Item Descritption", "Colour Description");
                        ItemVariant_LT.Get(PurchaseOrderSplitLine_LT."Item No.", VariantArray_L[i]);
                        Error(NegativeRemainingQuantitiesNotAllowedErr, PurchaseOrderSplitLine_LT."Item No.",
                                        PurchaseOrderSplitLine_LT."Item Descritption",
                                        PurchaseOrderSplitLine_LT.Colour,
                                        PurchaseOrderSplitLine_LT."Colour Description",
                                        PurchaseOrderSplitLine_LT."Size Run",
                                        ItemVariant_LT."BET FN Size");
                    end;
            until PurchaseOrderSplitLine_LT.Next() = 0;
    end;

    /// <summary>
    /// Copy purchase comment lines
    /// </summary>
    /// <param name="SrcPurchaseHeader">Source purchase header from which comments are copied.</param>
    /// <param name="DstPurchaseHeader">Destination purchase header to which comments are copied.</param>
    local procedure CopyComments(SrcPurchaseHeader: Record "Purchase Header"; DstPurchaseHeader: Record "Purchase Header")
    var
        PurchCommentLine: Record "Purch. Comment Line";
        DstPurchaseLine: Record "Purchase Line";
    begin
        DstPurchaseLine.Reset();
        DstPurchaseLine.SetRange("Document Type", DstPurchaseHeader."Document Type");
        DstPurchaseLine.SetRange("Document No.", DstPurchaseHeader."No.");
        DstPurchaseLine.FindSet();
        repeat
            PurchCommentLine.CopyLineComments(SrcPurchaseHeader."Document Type".AsInteger(), DstPurchaseHeader."Document Type".AsInteger(), DstPurchaseLine."BET FN Attached To Order No", DstPurchaseLine."Document No.", DstPurchaseLine."BET FN Assigned Order Line No", DstPurchaseLine."Line No.");
        until DstPurchaseLine.Next() = 0;
    end;

    local procedure CreateOrderSplitDocument(PurchaseHeader_PT: Record "Purchase Header"; var PurchaseOrderSplitEntry_PTT: Record "BET FN Purchase Order Spt Ent" temporary)
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Delivery Distribution Nos.");

        PurchaseOrderSplitHeader_LT.Init();
        PurchaseOrderSplitHeader_LT."No." := '';
        PurchaseOrderSplitHeader_LT.Description := '';
        PurchaseOrderSplitHeader_LT."Source Document No." := PurchaseHeader_PT."No.";
        PurchaseOrderSplitHeader_LT."Location Code" := PurchaseHeader_PT."Location Code";
        PurchaseOrderSplitHeader_LT."Expected Receipt Date" := PurchaseHeader_PT."Expected Receipt Date";
        PurchaseOrderSplitHeader_LT."Shipment Date Ex Work" := PurchaseHeader_PT."BET FN Shipment Date Ex Work";
        PurchaseOrderSplitHeader_LT."Shipping Agent Code" := PurchaseHeader_PT."BET FN Shipping Agent Code";
        PurchaseOrderSplitHeader_LT."Shipping Agent Service Code" := PurchaseHeader_PT."BET FN Shipping Agt Serv Code";
        PurchaseOrderSplitHeader_LT."Shipping Country/Region Code" := PurchaseHeader_PT."BET FN Shipping Cntry Rgn Code";
        PurchaseOrderSplitHeader_LT."Exit Point" := PurchaseHeader_PT."BET FN Exit Point";
        PurchaseOrderSplitHeader_LT."Lead Time Calculation" := PurchaseHeader_PT."Lead Time Calculation";
        PurchaseOrderSplitHeader_LT."Shipment Method Code" := PurchaseHeader_PT."Shipment Method Code";
        OnBeforePurchaseOrderSplitHeaderInsert(PurchaseOrderSplitHeader_LT, PurchaseHeader_PT);
        PurchaseOrderSplitHeader_LT.Insert(true);

        CreateOrderSplitDocumentLines(PurchaseOrderSplitHeader_LT);

        //gemerkte Eintragungen aus altem Beleg auf neuen Beleg schreiben
        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Purchase Order Spt Ent");

        PurchaseOrderSplitEntry_PTT.Reset();
        if PurchaseOrderSplitEntry_PTT.FindSet(false) then
            repeat
                PurchaseOrderSplitEntry_LT.Init();
                PurchaseOrderSplitEntry_LT := PurchaseOrderSplitEntry_PTT;
                PurchaseOrderSplitEntry_LT."Entry No." := NextEntryNo_L;
                NextEntryNo_L := NextEntryNo_L + 1;
                PurchaseOrderSplitEntry_LT."Document No." := PurchaseOrderSplitHeader_LT."No.";
                PurchaseOrderSplitEntry_LT.Insert();
            until PurchaseOrderSplitEntry_PTT.Next() = 0;
    end;

    local procedure CreateOrderSplitDocumentLines(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        SplitPurchaseOrderLine_LT: Record "BET FN Purchase Order Split Ln";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        NextLineNo_L: Integer;
    begin
        PurchaseOrderSplitHeader_PT.TestField(Finished, false);
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, PurchaseOrderSplitHeader_PT."Source Document No.");

        SplitPurchaseOrderLine_LT.Reset();
        SplitPurchaseOrderLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        if not SplitPurchaseOrderLine_LT.IsEmpty() then
            SplitPurchaseOrderLine_LT.DeleteAll();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("No.", '<>%1', '');
        PurchaseLine_LT.SetFilter("Variant Code", '<>%1', '');
        //PurchaseLine_LT.SetRange("Quantity Received",0);
        PurchaseLine_LT.SetRange("BET FN Lot Code", '');
        OnAfterSetPurchaseLineFilters(PurchaseLine_LT, PurchaseHeader_LT);
        if PurchaseLine_LT.FindSet(true) then
            repeat
                TempPurchaseLine_LTT.Reset();
                TempPurchaseLine_LTT.SetRange("No.", PurchaseLine_LT."No.");
                TempPurchaseLine_LTT.SetRange("BET FN Colour", PurchaseLine_LT."BET FN Colour");
                TempPurchaseLine_LTT.SetRange("BET FN Size Run", PurchaseLine_LT."BET FN Size Run");
                if TempPurchaseLine_LTT.IsEmpty() then begin
                    TempPurchaseLine_LTT.Init();
                    TempPurchaseLine_LTT := PurchaseLine_LT;
                    TempPurchaseLine_LTT.Insert();
                end;
            until PurchaseLine_LT.Next() = 0;

        TempPurchaseLine_LTT.Reset();
        if TempPurchaseLine_LTT.FindSet(false) then begin
            NextLineNo_L := 10000;
            repeat
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 2, NextLineNo_L); //Split-Menge
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 1, NextLineNo_L); //Restmenge Ursprungsbestellung
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 0, NextLineNo_L); //Mögliche Splitmenge
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 3, NextLineNo_L); //Separator
            until TempPurchaseLine_LTT.Next() = 0;
        end;
    end;

    local procedure FillVariantArray(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; var VariantArray_P: array[40] of Code[10])
    var
        RecordRef_LRR: RecordRef;
        i: Integer;
    begin
        Clear(VariantArray_P);

        RecordRef_LRR.GetTable(PurchaseOrderSplitLine_PT);

        for i := 1 to ArrayLen(VariantArray_P) do
            VariantArray_P[i] := Format(RecordRef_LRR.Field(100 + i));
    end;

    local procedure FinishOrderSplitDocument(var PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
    begin
        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        PurchaseOrderSplitLine_LT.SetFilter("Line Type", '<>%1', PurchaseOrderSplitLine_LT."Line Type"::"Quantity for Split Order");
        if not PurchaseOrderSplitLine_LT.IsEmpty() then
            PurchaseOrderSplitLine_LT.DeleteAll();

        PurchaseOrderSplitHeader_PT.Validate(Finished, true);
        PurchaseOrderSplitHeader_PT.Modify();
        
        OnAfterFinishOrderSplitDocument(PurchaseOrderSplitHeader_PT);
    end;

    procedure GetOrderSplitQty(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]): Decimal
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
    begin
        if Variant_P = '' then
            exit(0);

        PurchaseOrderSplitEntry_LT.Reset();
        PurchaseOrderSplitEntry_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        PurchaseOrderSplitEntry_LT.SetRange("Document No.", PurchaseOrderSplitLine_PT."Document No.");
        PurchaseOrderSplitEntry_LT.SetRange("Item No.", PurchaseOrderSplitLine_PT."Item No.");
        PurchaseOrderSplitEntry_LT.SetRange("Variant Code", Variant_P);
        if not PurchaseOrderSplitEntry_LT.IsEmpty() then
            PurchaseOrderSplitEntry_LT.CalcSums(Quantity);
        exit(PurchaseOrderSplitEntry_LT.Quantity);
    end;

    procedure GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]): Decimal
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        if Variant_P = '' then
            exit(0);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Document No.", PurchaseOrderSplitLine_PT."Source Document No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", PurchaseOrderSplitLine_PT."Item No.");
        PurchaseLine_LT.SetRange("Variant Code", Variant_P);
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        if not PurchaseLine_LT.IsEmpty() then
            PurchaseLine_LT.CalcSums("Outstanding Quantity");
        exit(PurchaseLine_LT."Outstanding Quantity");
    end;

    local procedure GetRemainingPurchaseOrderQty(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]): Decimal
    begin
        if Variant_P = '' then
            exit(0);

        exit(GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) - GetOrderSplitQty(PurchaseOrderSplitLine_PT, Variant_P));
    end;

    local procedure GetValueByType(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]): Decimal
    begin
        if Variant_P = '' then
            exit(0);

        case PurchaseOrderSplitLine_PT."Line Type" of
            PurchaseOrderSplitLine_PT."Line Type"::"Possible Quantity for Split Order":
                exit(GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P));            //Mögliche Menge für Splitorder
            PurchaseOrderSplitLine_PT."Line Type"::"Outst. Quantity in Source Purchase Order":
                exit(GetRemainingPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P)); //Restmenge in Ursprungsbestellung
            PurchaseOrderSplitLine_PT."Line Type"::"Quantity for Split Order":
                exit(GetOrderSplitQty(PurchaseOrderSplitLine_PT, Variant_P));                             //Menge für Split Order
        end;

        exit(0);
    end;

    local procedure InsertOrderSplitLine(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"; var PurchaseLine_LTT: Record "Purchase Line" temporary; LineType_P: Option "Quantity in Source Purchase Order","Remaining Quantity in Source Purchase Order","Quantity for Split Order",Separator; var NextLineNo_P: Integer)
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        ItemVariant_LT: Record "Item Variant";
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldCounter_L: Integer;
    begin
        PurchaseOrderSplitLine_LT.Init();
        PurchaseOrderSplitLine_LT."Document No." := PurchaseOrderSplitHeader_PT."No.";
        PurchaseOrderSplitLine_LT."Line No." := NextLineNo_P;
        NextLineNo_P := NextLineNo_P + 10000;
        PurchaseOrderSplitLine_LT."Line Type" := LineType_P;
        PurchaseOrderSplitLine_LT."Item No." := PurchaseLine_LTT."No.";
        PurchaseOrderSplitLine_LT.Colour := PurchaseLine_LTT."BET FN Colour";
        PurchaseOrderSplitLine_LT."Size Run" := PurchaseLine_LTT."BET FN Size Run";
        PurchaseOrderSplitLine_LT."Expected Receipt Date" := PurchaseOrderSplitHeader_PT."Expected Receipt Date";
        PurchaseOrderSplitLine_LT."Planned Shipment Date" := PurchaseOrderSplitHeader_PT."Shipment Date Ex Work";
        PurchaseOrderSplitLine_LT."Lead Time Calculation" := PurchaseOrderSplitHeader_PT."Lead Time Calculation";
        PurchaseOrderSplitLine_LT."Source Document No." := PurchaseOrderSplitHeader_PT."Source Document No.";
        OnBeforePurchaseOrderSplitLineInsert(PurchaseOrderSplitLine_LT, PurchaseLine_LTT, PurchaseOrderSplitHeader_PT);
        PurchaseOrderSplitLine_LT.Insert();

        if LineType_P <> LineType_P::Separator then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
            ItemVariant_LT.SetRange("Item No.", PurchaseLine_LTT."No.");
            ItemVariant_LT.SetRange("BET FN Colour", PurchaseLine_LTT."BET FN Colour");
            ItemVariant_LT.SetRange("BET FN Size Run", PurchaseLine_LTT."BET FN Size Run");
            if ItemVariant_LT.FindSet(true) then begin
                RecordRef_LRR.GetTable(PurchaseOrderSplitLine_LT);
                FieldCounter_L := 1;
                repeat
                    FieldRef_LFR := RecordRef_LRR.Field(100 + FieldCounter_L);
                    FieldRef_LFR.Value(ItemVariant_LT.Code);
                    FieldCounter_L := FieldCounter_L + 1;
                until (ItemVariant_LT.Next() = 0) or (FieldCounter_L = 20);
            end;
            RecordRef_LRR.Modify();
        end;
    end;

    local procedure PostPurchaseOrderSplitEntry(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; NewQuantity_P: Decimal): Decimal
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        QuantityToPost_L: Decimal;
        NextEntryNo_L: Integer;
    begin
        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Purchase Order Spt Ent");

        PurchaseOrderSplitEntry_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        PurchaseOrderSplitEntry_LT.SetRange("Document No.", PurchaseOrderSplitLine_PT."Document No.");
        PurchaseOrderSplitEntry_LT.SetRange("Item No.", PurchaseOrderSplitLine_PT."Item No.");
        PurchaseOrderSplitEntry_LT.SetRange("Variant Code", Variant_P);
        if not PurchaseOrderSplitEntry_LT.IsEmpty() then begin
            PurchaseOrderSplitEntry_LT.CalcSums(Quantity);
            QuantityToPost_L := NewQuantity_P - PurchaseOrderSplitEntry_LT.Quantity;
        end else
            QuantityToPost_L := NewQuantity_P;

        if QuantityToPost_L <> 0 then begin
            PurchaseOrderSplitEntry_LT.Init();
            PurchaseOrderSplitEntry_LT."Entry No." := NextEntryNo_L;
            PurchaseOrderSplitEntry_LT."Document No." := PurchaseOrderSplitLine_PT."Document No.";
            PurchaseOrderSplitEntry_LT."Item No." := PurchaseOrderSplitLine_PT."Item No.";
            PurchaseOrderSplitEntry_LT."Variant Code" := Variant_P;
            PurchaseOrderSplitEntry_LT.Quantity := QuantityToPost_L;
            OnPostPurchaseOrderSplitEntryBeforeInsert(PurchaseOrderSplitEntry_LT, PurchaseOrderSplitLine_PT);
            PurchaseOrderSplitEntry_LT.Insert(true);
        end;
    end;

    local procedure TakeOverQuantitiesToSourceOrder(var PurchaseHeader_PT: Record "Purchase Header"; LineNo_P: Integer)
    var
        PurchaseHeader2_LT: Record "Purchase Header";
        PurchaseLine2_LT: Record "Purchase Line";
        PurchaseLine_LT: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        Confirmed_L: Boolean;
        ReOpen_L: Boolean;
        TakeOverQuantityLineQst: Label 'An original purchase order line %3 %4 exists for this split purchase order line %1 %2. Would you like to transfer the quantities to the original purchase order?', Comment = '%1 %2 %3 %4';
        TakeOverQuantityQst: Label 'An original purchase order %2 exists for this split order %1. Would you like to transfer the quantities to the original purchase order?', Comment = '%1 %2';
    begin
        if PurchaseHeader_PT."BET FN Attached To Order" = '' then
            exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        if LineNo_P <> 0 then
            PurchaseLine_LT.SetRange("Line No.", LineNo_P);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("BET FN Attached To Order No", '<>%1', '');
        PurchaseLine_LT.SetFilter("BET FN Assigned Order Line No", '<>%1', 0);
        PurchaseLine_LT.SetFilter(Quantity, '<>%1', 0);
        if PurchaseLine_LT.FindFirst() then
            if not PurchaseHeader_PT.GetHideValidationDialog() then
                if LineNo_P <> 0 then
                    Confirmed_L := ConfirmManagement.GetResponse(StrSubstNo(TakeOverQuantityLineQst, PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.", PurchaseLine_LT."BET FN Attached To Order No", PurchaseLine_LT."BET FN Assigned Order Line No"), true)
                else
                    Confirmed_L := ConfirmManagement.GetResponse(StrSubstNo(TakeOverQuantityQst, PurchaseHeader_PT."No.", PurchaseHeader_PT."BET FN Attached To Order"), true)
            else
                Confirmed_L := true;

        if not Confirmed_L then
            exit;

        PurchaseLine_LT.SetRange(Quantity);
        if PurchaseLine_LT.FindSet(true) then
            if PurchaseHeader2_LT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."BET FN Attached To Order") then begin
                if PurchaseHeader2_LT.Status <> PurchaseHeader2_LT.Status::Open then begin
                    ReleasePurchaseDocument_LC.Reopen(PurchaseHeader2_LT);
                    ReOpen_L := true;
                end;

                //Bestellzeilen durchlaufen
                repeat
                    if (PurchaseLine_LT.Quantity <> 0) and Confirmed_L then
                        if PurchaseLine2_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."BET FN Attached To Order No", PurchaseLine_LT."BET FN Assigned Order Line No") then begin
                            PurchaseLine2_LT.Validate(Quantity, PurchaseLine2_LT.Quantity + PurchaseLine_LT.Quantity);
                            PurchaseLine2_LT.Modify();
                        end;
                until PurchaseLine_LT.Next() = 0;

                if ReOpen_L then
                    ReleasePurchaseDocument_LC.PerformManualRelease(PurchaseHeader2_LT);
            end;
    end;

    local procedure CallRunOrderSplitPage(var PurchaseHeader_PT: Record "Purchase Header"; var PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr")
    var
        IsHandled: Boolean;
    begin
        OnBeforeCallRunOrderSplitPage(PurchaseHeader_PT, PurchaseOrderSplitHeader_LT, IsHandled);
        if IsHandled then
            exit;

        PurchaseOrderSplitHeader_LT.Reset();
        PurchaseOrderSplitHeader_LT.SetCurrentKey("Source Document No.", Finished);
        PurchaseOrderSplitHeader_LT.SetRange("Source Document No.", PurchaseHeader_PT."No.");
        PurchaseOrderSplitHeader_LT.SetRange(Finished, false);
        if PurchaseOrderSplitHeader_LT.FindFirst() then
            Page.Run(Page::"BET FN Purchase Order Spt Crd", PurchaseOrderSplitHeader_LT);
    end;




    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateBuyFromVendorNo(var DestPurchaseHeader: Record "Purchase Header"; SrcPurchaseHeader: Record "Purchase Header"; BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetSplitOrderDocumentNo(var DstPurchaseHeader: Record "Purchase Header"; SrcPurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitDstPurchaseLine(var DstPurchaseLine: Record "Purchase Line"; var SrcPurchaseLine: Record "Purchase Line"; var DstPurchaseHeader: Record "Purchase Header"; var SrcPurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateOrderSplitLinesOnAfterSetSrcFilters(var SrcPurchaseLine: Record "Purchase Line"; var SrcPurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPurchaseLineFilters(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallRunOrderSplitPage(var PurchaseHeader_PT: Record "Purchase Header"; var PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchaseOrderSplitHeaderInsert(var PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr"; var PurchaseHeader_PT: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchaseOrderSplitLineInsert(var PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln"; var PurchaseLine_LTT: Record "Purchase Line" temporary; var PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateOrderFromSplitDocBeforeDestPurchHdrModify(var DstPurchaseHeader: Record "Purchase Header"; SrcPurchaseHeader: Record "Purchase Header"; PurchaseOrderSplitHeader: Record "BET FN Purchase Order Spt Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostPurchaseOrderSplitEntryBeforeInsert(var PurchaseOrderSplitEntry: Record "BET FN Purchase Order Spt Ent"; PurchaseOrderSplitLine: Record "BET FN Purchase Order Split Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleDeductionSrcPurchLineQty(PurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr"; var DstPurchaseLine: Record "Purchase Line"; var SrcPurchaseLine
    : Record "Purchase Line"; DirectUnitCost: Decimal; GrossSalesPrice: Decimal; var QtyToSplit: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckOutstandingQtyInPurchLine(var PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; MayNotExceedErr: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckRemainingQuantities(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallOrderSplit(var PurchaseHeader_PT: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCallOrderSplit(PurchaseHeader_PT: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFinishOrderSplitDocument(var PurchaseOrderSplitHeader: Record "BET FN Purchase Order Spt Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOrderFromOrderSplitDocument(var PurchaseOrderSplitHeader: Record "BET FN Purchase Order Spt Hdr"; var SrcPurchaseHeader: Record "Purchase Header"; var DstPurchaseHeader: Record "Purchase Header"; var OrderCreated: Boolean)
    begin

    end;
}

