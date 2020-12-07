/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
codeunit 5079253 "BET FN Purchase Order Spt Mgt"
{
    // BEDAV MTH 07.08.15 Übernahme aus HB
    // BEDAV FD 29.04.16  UpdatePlannedQtyProcessChain ColourCode_P Code10 -> Code35


    trigger OnRun()
    begin
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";

    [Scope('OnPrem')]
    procedure CheckVariantExists(ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        exit(ItemVariant_LT.Get(ItemNo_P, VariantCode_P));
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure FillVariantArray(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; var VariantArray_P: array[20] of Code[10])
    var
        RecordRef_LRR: RecordRef;
        i: Integer;
    begin
        Clear(VariantArray_P);

        RecordRef_LRR.GetTable(PurchaseOrderSplitLine_PT);

        for i := 1 to ArrayLen(VariantArray_P) do
            VariantArray_P[i] := Format(RecordRef_LRR.Field(100 + i));
    end;

    [Scope('OnPrem')]
    procedure CheckAssignedOrders(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        SplitOrderMustBeDeletedFirstErr: Label 'The splitorder %2 was created out from purchase %1. This splitorder must be deleted at first.', Comment = '%1 %2';
    begin
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetCurrentKey("BET FN Attached To Order");
        PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseHeader_LT.SetRange("BET FN Attached To Order", PurchaseHeader_PT."No.");
        if PurchaseHeader_LT.FindFirst() then
            Error(SplitOrderMustBeDeletedFirstErr, PurchaseHeader_PT."No.", PurchaseHeader_LT."No.");
    end;

    [Scope('OnPrem')]
    procedure CheckAssignedOrderLines(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
        SplitOrderMustBeDeletedFirstErr: Label 'The splitorder %2 was created out from purchase %1. This splitorder must be deleted at first.', Comment = '%1 %2';
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("BET FN Attached To Order No", "BET FN Assigned Order Line No");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine_LT.SetRange("BET FN Attached To Order No", PurchaseLine_PT."Document No.");
        PurchaseLine_LT.SetRange("BET FN Assigned Order Line No", PurchaseLine_PT."Line No.");
        if PurchaseLine_LT.FindFirst() then
            Error(SplitOrderMustBeDeletedFirstErr, PurchaseLine_PT."Document No.", PurchaseLine_LT."Document No.");
    end;

    [Scope('OnPrem')]
    procedure CallOrderSplit(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
        TempPurchaseOrderSplitEntry_LTT: Record "BET FN Purchase Order Spt Ent" temporary;
    begin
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
            if PurchaseOrderSplitEntry_LT.FindSet(true, false) then
                repeat
                    TempPurchaseOrderSplitEntry_LTT.Init();
                    TempPurchaseOrderSplitEntry_LTT := PurchaseOrderSplitEntry_LT;
                    TempPurchaseOrderSplitEntry_LTT.Insert();
                until PurchaseOrderSplitEntry_LT.Next() = 0;

            PurchaseOrderSplitHeader_LT.DeleteAll(true);
        end;

        CreateOrderSplitDocument(PurchaseHeader_PT, TempPurchaseOrderSplitEntry_LTT);

        PurchaseOrderSplitHeader_LT.Reset();
        PurchaseOrderSplitHeader_LT.SetCurrentKey("Source Document No.", Finished);
        PurchaseOrderSplitHeader_LT.SetRange("Source Document No.", PurchaseHeader_PT."No.");
        PurchaseOrderSplitHeader_LT.SetRange(Finished, false);
        if PurchaseOrderSplitHeader_LT.Find('-') then
            Page.Run(Page::"BET FN Purchase Order Spt Crd", PurchaseOrderSplitHeader_LT);
    end;

    [Scope('OnPrem')]
    procedure CreateOrderSplitDocument(PurchaseHeader_PT: Record "Purchase Header"; var PurchaseOrderSplitEntry_PTT: Record "BET FN Purchase Order Spt Ent" temporary)
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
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
        PurchaseOrderSplitHeader_LT.Insert(true);

        CreateOrderSplitDocumentLines(PurchaseOrderSplitHeader_LT);

        //gemerkte Eintragungen aus altem Beleg auf neuen Beleg schreiben
        PurchaseOrderSplitEntry_LT.Reset();
        PurchaseOrderSplitEntry_LT.LockTable();
        if PurchaseOrderSplitEntry_LT.Find('+') then
            NextEntryNo_L := PurchaseOrderSplitEntry_LT."Entry No." + 1
        else
            NextEntryNo_L := 1;

        PurchaseOrderSplitEntry_PTT.Reset();
        if PurchaseOrderSplitEntry_PTT.FindSet(false, false) then
            repeat
                PurchaseOrderSplitEntry_LT.Init();
                PurchaseOrderSplitEntry_LT := PurchaseOrderSplitEntry_PTT;
                PurchaseOrderSplitEntry_LT."Entry No." := NextEntryNo_L;
                NextEntryNo_L := NextEntryNo_L + 1;
                PurchaseOrderSplitEntry_LT."Document No." := PurchaseOrderSplitHeader_LT."No.";
                PurchaseOrderSplitEntry_LT.Insert();
            until PurchaseOrderSplitEntry_PTT.Next() = 0;

        CopyCommentsFromPurchaseOrderDocument(PurchaseOrderSplitHeader_LT);
    end;

    [Scope('OnPrem')]
    procedure CreateOrderSplitDocumentLines(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        SplitPurchaseOrderLine_LT: Record "BET FN Purchase Order Split Ln";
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
        if PurchaseLine_LT.FindSet(true, false) then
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
        if TempPurchaseLine_LTT.FindSet(false, false) then begin
            NextLineNo_L := 10000;
            repeat
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 2, NextLineNo_L); //Split-Menge
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 1, NextLineNo_L); //Restmenge Ursprungsbestellung
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 0, NextLineNo_L); //Mögliche Splitmenge
                InsertOrderSplitLine(PurchaseOrderSplitHeader_PT, TempPurchaseLine_LTT, 3, NextLineNo_L); //Separator
            until TempPurchaseLine_LTT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertOrderSplitLine(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"; var PurchaseLine_LTT: Record "Purchase Line" temporary; LineType_P: Option "Quantity in Source Purchase Order","Remaining Quantity in Source Purchase Order","Quantity for Split Order",Separator; var NextLineNo_P: Integer)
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
        PurchaseOrderSplitLine_LT.Insert();

        if LineType_P <> LineType_P::Separator then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
            ItemVariant_LT.SetRange("Item No.", PurchaseLine_LTT."No.");
            ItemVariant_LT.SetRange("BET FN Colour", PurchaseLine_LTT."BET FN Colour");
            ItemVariant_LT.SetRange("BET FN Size Run", PurchaseLine_LTT."BET FN Size Run");
            if ItemVariant_LT.FindSet(true, false) then begin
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

    [Scope('OnPrem')]
    procedure CopyCommentsFromPurchaseOrderDocument(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        PurchCommentLine_LT: Record "Purch. Comment Line";
        CommentLine_LT: Record "Comment Line";
        NextLineNo_L: Integer;
    begin
        NextLineNo_L := 10000;

        PurchCommentLine_LT.Reset();
        PurchCommentLine_LT.SetRange("Document Type", PurchCommentLine_LT."Document Type"::Order);
        PurchCommentLine_LT.SetRange("No.", PurchaseOrderSplitHeader_PT."Source Document No.");
        PurchCommentLine_LT.SetRange("Document Line No.", 0);
        if PurchCommentLine_LT.FindSet(true, false) then
            repeat
                CommentLine_LT.Init();
                //CommentLine_LT."Table Name" := CommentLine_LT."Table Name"::"17";
                Error('Table Name option not implemented');
            // CommentLine_LT."No." := PurchaseOrderSplitHeader_PT."No.";
            // CommentLine_LT."Line No." := NextLineNo_L;
            // NextLineNo_L := NextLineNo_L + 10000;
            // CommentLine_LT.Date := PurchCommentLine_LT.Date;
            // CommentLine_LT.Code := PurchCommentLine_LT.Code;
            // CommentLine_LT.Comment := PurchCommentLine_LT.Comment;
            // CommentLine_LT.Insert();
            until PurchCommentLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyCommentsFromSplitOrderDocument(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        CommentLine_LT: Record "Comment Line";
        NextLineNo_L: Integer;
    begin
        NextLineNo_L := 10000;

        CommentLine_LT.Reset();
        //CommentLine_LT.SetRange("Table Name", CommentLine_LT."Table Name"::"17");
        Error('Table Name option not implemented');
        // CommentLine_LT.SetRange("No.", PurchaseOrderSplitHeader_PT."No.");
        // if CommentLine_LT.FindSet(true, false) then begin
        //     repeat
        //         PurchCommentLine_LT.Init();
        //         PurchCommentLine_LT."Document Type" := PurchCommentLine_LT."Document Type"::Order;
        //         PurchCommentLine_LT."No." := PurchaseOrderSplitHeader_PT."Destination Document No.";
        //         PurchCommentLine_LT."Line No." := NextLineNo_L;
        //         NextLineNo_L := NextLineNo_L + 10000;
        //         PurchCommentLine_LT.Date := CommentLine_LT.Date;
        //         PurchCommentLine_LT.Code := CommentLine_LT.Code;
        //         PurchCommentLine_LT.Comment := CommentLine_LT.Comment;
        //         PurchCommentLine_LT.Insert();
        //     until CommentLine_LT.Next() = 0;
        // end;
    end;

    [Scope('OnPrem')]
    procedure CalculateMatrixValues(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; var ValueSet_P: array[20] of Decimal)
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
        VariantArray_L: array[20] of Code[10];
        i: Integer;
        Summe_L: Decimal;
    begin
        if not PurchaseOrderSplitHeader_LT.Get(PurchaseOrderSplitLine_PT."Document No.") then
            exit;
        Clear(ValueSet_P);

        FillVariantArray(PurchaseOrderSplitLine_PT, VariantArray_L);

        for i := 1 to ArrayLen(VariantArray_L) do begin
            ValueSet_P[i] := GetValueByType(PurchaseOrderSplitLine_PT, VariantArray_L[i]);

            Summe_L := Summe_L + ValueSet_P[i];

            ValueSet_P[21] := Summe_L;
        end;
    end;

    [Scope('OnPrem')]
    procedure SaveValueFromMatrix(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; NewValue_P: Decimal)
    var
        MayNotExceedErr: Label '%1 may not exceed %2.', Comment = '%1 %2';
    begin
        case PurchaseOrderSplitLine_PT."Line Type" of
            PurchaseOrderSplitLine_PT."Line Type"::"Quantity for Split Order":
                begin
                    PostPurchaseOrderSplitEntry(PurchaseOrderSplitLine_PT, Variant_P, NewValue_P);
                    if GetOrderSplitQty(PurchaseOrderSplitLine_PT, Variant_P) > GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) then
                        Error(MayNotExceedErr, Format(PurchaseOrderSplitLine_PT."Line Type"::"Quantity for Split Order"), Format(PurchaseOrderSplitLine_PT."Line Type"::"Outst. Quantity in Source Purchase Order"));
                end;
            PurchaseOrderSplitLine_PT."Line Type"::"Outst. Quantity in Source Purchase Order":
                begin
                    if GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) < NewValue_P then
                        Error(MayNotExceedErr, Format(PurchaseOrderSplitLine_PT."Line Type"::"Outst. Quantity in Source Purchase Order"), Format(PurchaseOrderSplitLine_PT."Line Type"::"Possible Quantity for Split Order"));

                    PostPurchaseOrderSplitEntry(PurchaseOrderSplitLine_PT, Variant_P, GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) - NewValue_P);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure PostPurchaseOrderSplitEntry(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; NewQuantity_P: Decimal): Decimal
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
        NextEntryNo_L: Integer;
        QuantityToPost_L: Decimal;
    begin
        PurchaseOrderSplitEntry_LT.Reset();
        PurchaseOrderSplitEntry_LT.LockTable();
        if PurchaseOrderSplitEntry_LT.Find('+') then
            NextEntryNo_L := PurchaseOrderSplitEntry_LT."Entry No." + 1
        else
            NextEntryNo_L := 1;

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
            PurchaseOrderSplitEntry_LT.Insert(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetValueByType(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]): Decimal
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure GetRemainingPurchaseOrderQty(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]): Decimal
    begin
        if Variant_P = '' then
            exit(0);

        exit(GetOutstPurchaseOrderQty(PurchaseOrderSplitLine_PT, Variant_P) - GetOrderSplitQty(PurchaseOrderSplitLine_PT, Variant_P));
    end;

    [Scope('OnPrem')]
    procedure CreateOrderFromOrderSplitDocument(var PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"): Boolean
    var
        SrcPurchaseHeader_LT: Record "Purchase Header";
        DstPurchaseHeader_LT: Record "Purchase Header";
        SrcPurchaseLine_LT: Record "Purchase Line";
        DstPurchaseLine_LT: Record "Purchase Line";
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        DestOrderNo_L: Code[20];
        VariantArray_L: array[20] of Code[10];
        i: Integer;
        SplitNo_L: Integer;
        NextLineNo_L: Integer;
        QtyToSplit_L: Decimal;
        DirectUnitCost_L: Decimal;
        GrossSalesPrice_L: Decimal;
        OrderCreated_L: Boolean;
        CreateSplitOrderLbl: Label 'Create Split Order';
    begin
        PurchaseOrderSplitHeader_PT.TestField(Finished, false);
        PurchaseOrderSplitHeader_PT.TestField("Expected Receipt Date");
        //PurchaseOrderSplitHeader_PT.TestField("Shipment Date Ex Work");

        CheckRemainingQuantities(PurchaseOrderSplitHeader_PT);

        SrcPurchaseHeader_LT.Get(SrcPurchaseHeader_LT."Document Type"::Order, PurchaseOrderSplitHeader_PT."Source Document No.");

        OrderCreated_L := false;

        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        PurchaseOrderSplitLine_LT.SetRange("Line Type", PurchaseOrderSplitLine_LT."Line Type"::"Quantity for Split Order");
        PurchaseOrderSplitLine_LT.SetRange(Finished, false);
        if PurchaseOrderSplitLine_LT.FindSet(true, false) then begin
            DialogMgt_GC.OpenDialog(PurchaseOrderSplitLine_LT.Count(), CreateSplitOrderLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                FillVariantArray(PurchaseOrderSplitLine_LT, VariantArray_L);

                for i := 1 to ArrayLen(VariantArray_L) do begin
                    QtyToSplit_L := GetOrderSplitQty(PurchaseOrderSplitLine_LT, VariantArray_L[i]);
                    if QtyToSplit_L <> 0 then begin
                        //Neuer Bestellkopf
                        if not OrderCreated_L then begin
                            //Splitextension bestimmen
                            SplitNo_L := 1;
                            while DstPurchaseHeader_LT.Get(DstPurchaseHeader_LT."Document Type"::Order, SrcPurchaseHeader_LT."No." + '+' + Format(SplitNo_L)) do
                                SplitNo_L := SplitNo_L + 1;

                            DstPurchaseHeader_LT.SetHideValidationDialog(true);
                            DstPurchaseHeader_LT.Init();
                            DstPurchaseHeader_LT := SrcPurchaseHeader_LT;
                            DstPurchaseHeader_LT."No." := SrcPurchaseHeader_LT."No." + '+' + Format(SplitNo_L);
                            DstPurchaseHeader_LT."Buy-from Vendor No." := '';
                            DstPurchaseHeader_LT.Insert();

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
                            DstPurchaseHeader_LT.Modify();

                            DestOrderNo_L := SrcPurchaseHeader_LT."No." + '+' + Format(SplitNo_L);

                            OrderCreated_L := true;
                        end;

                        //Neue Bestellzeilen
                        DstPurchaseLine_LT.LockTable();
                        DstPurchaseLine_LT.Reset();
                        DstPurchaseLine_LT.SetRange("Document Type", DstPurchaseHeader_LT."Document Type");
                        DstPurchaseLine_LT.SetRange("Document No.", DstPurchaseHeader_LT."No.");
                        if DstPurchaseLine_LT.Find('+') then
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
                        if SrcPurchaseLine_LT.FindSet(true, false) then
                            repeat
                                DstPurchaseLine_LT.Init();
                                DstPurchaseLine_LT := SrcPurchaseLine_LT;

                                DstPurchaseLine_LT."Document No." := DstPurchaseHeader_LT."No.";
                                DstPurchaseLine_LT."Line No." := NextLineNo_L;
                                NextLineNo_L := NextLineNo_L + 10000;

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

                                // DstPurchaseLine_LT.UpdateDirectOrdersNot_FN(true);

                                DirectUnitCost_L := SrcPurchaseLine_LT."Direct Unit Cost";
                                GrossSalesPrice_L := SrcPurchaseLine_LT."BET FN Gross Sales Price LCY";

                                if SrcPurchaseLine_LT.Quantity >= QtyToSplit_L then begin
                                    DstPurchaseLine_LT.Validate(Quantity, QtyToSplit_L);

                                    SrcPurchaseLine_LT.Validate(Quantity, SrcPurchaseLine_LT.Quantity - QtyToSplit_L);
                                    SrcPurchaseLine_LT.Validate("Direct Unit Cost", DirectUnitCost_L);
                                    SrcPurchaseLine_LT.Validate("BET FN Gross Sales Price LCY", GrossSalesPrice_L);
                                    SrcPurchaseLine_LT.Modify();
                                    QtyToSplit_L := 0;
                                end else begin
                                    DstPurchaseLine_LT.Validate(Quantity, SrcPurchaseLine_LT.Quantity);
                                    QtyToSplit_L := QtyToSplit_L - DstPurchaseLine_LT.Quantity;
                                end;

                                DstPurchaseLine_LT."BET FN Attached To Order No" := SrcPurchaseLine_LT."Document No.";
                                DstPurchaseLine_LT."BET FN Assigned Order Line No" := SrcPurchaseLine_LT."Line No.";
                                DstPurchaseLine_LT.Validate("Direct Unit Cost", DirectUnitCost_L);
                                DstPurchaseLine_LT.Validate("BET FN Gross Sales Price LCY", GrossSalesPrice_L);
                                DstPurchaseLine_LT.Insert(true);
                            until (SrcPurchaseLine_LT.Next() = 0) or (QtyToSplit_L = 0);
                    end;
                end;
            until PurchaseOrderSplitLine_LT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;


        if OrderCreated_L then begin
            PurchaseOrderSplitHeader_PT."Destination Document No." := DestOrderNo_L;
            PurchaseOrderSplitHeader_PT.Modify();

            //Beleg abschließen
            FinishOrderSplitDocument(PurchaseOrderSplitHeader_PT);

            //Bemerkungen kopieren
            CopyCommentsFromSplitOrderDocument(PurchaseOrderSplitHeader_PT);
        end;

        exit(OrderCreated_L);
    end;

    [Scope('OnPrem')]
    procedure UpdatePlannedQtyProcessChain(ProcessChainNo_P: Code[20]; OrderNo_P: Code[20]; ItemNo_P: Code[20]; ColourCode_P: Code[35])
    var
        ModelProcedureLine_LT: Record "BET FN Model Procedure Line";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        //BEDAV FD 29.04.16 ColourCode_P Code10 -> Code35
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

    [Scope('OnPrem')]
    procedure CheckRemainingQuantities(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        ItemVariant_LT: Record "Item Variant";
        VariantArray_L: array[20] of Code[10];
        i: Integer;
        NegativeRemainingQuantitiesNotAllowedErr: Label 'Negative remaining quantities or zero quantities in the source purchase order are not allowed. Affected:\\Item: %1 %2,\colour: %3 %4,\size run: %5,\size: %6.', Comment = '%1 %2 %3 %4 %5 %6';
    begin
        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        PurchaseOrderSplitLine_LT.SetRange("Line Type", PurchaseOrderSplitLine_LT."Line Type"::"Quantity for Split Order");
        PurchaseOrderSplitLine_LT.SetRange(Finished, false);
        if PurchaseOrderSplitLine_LT.FindSet(true, false) then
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

    [Scope('OnPrem')]
    procedure CheckSplitQuantities(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"): Boolean
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        VariantArray_L: array[20] of Code[10];
        i: Integer;
    begin
        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        PurchaseOrderSplitLine_LT.SetRange("Line Type", PurchaseOrderSplitLine_LT."Line Type"::"Quantity for Split Order");
        PurchaseOrderSplitLine_LT.SetRange(Finished, false);
        if PurchaseOrderSplitLine_LT.FindSet(true, false) then
            repeat
                FillVariantArray(PurchaseOrderSplitLine_LT, VariantArray_L);

                //Prüfung auf Negativrestmengen in Ursprungsbestellung
                for i := 1 to ArrayLen(VariantArray_L) do
                    if GetOrderSplitQty(PurchaseOrderSplitLine_LT, VariantArray_L[i]) <> 0 then
                        exit(true);
            until PurchaseOrderSplitLine_LT.Next() = 0;

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure FinishOrderSplitDocument(var PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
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
    end;

    [Scope('OnPrem')]
    procedure TakeOverQuantitiesToSourceOrder(DocumentNo_P: Code[20]; LineNo_P: Integer)
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLine2_LT: Record "Purchase Line";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        ReOpen_L: Boolean;
        Confirmed_L: Boolean;
        TakeOverQuantityQst: Label 'For Split Order %1 exists the source order %2. Do you want to takeover the quantity to this?', Comment = '%1 %2';
        TakeOverQuantityLineQst: Label 'For Split Order %1 Line %2 exists the source order %3 line %4. Do you want to takeover the quantity to this?', Comment = '%1 %2 %3 %4';
    begin
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, DocumentNo_P);

        if PurchaseHeader_LT."BET FN Attached To Order" = '' then
            exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        if LineNo_P <> 0 then
            PurchaseLine_LT.SetRange("Line No.", LineNo_P);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("BET FN Attached To Order No", '<>%1', '');
        PurchaseLine_LT.SetFilter("BET FN Assigned Order Line No", '<>%1', 0);
        PurchaseLine_LT.SetFilter(Quantity, '<>%1', 0);
        if PurchaseLine_LT.FindFirst() then
            if GuiAllowed() then
                if LineNo_P <> 0 then
                    Confirmed_L := Confirm(TakeOverQuantityLineQst, true, PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.", PurchaseLine_LT."BET FN Attached To Order No", PurchaseLine_LT."BET FN Assigned Order Line No")
                else
                    Confirmed_L := Confirm(TakeOverQuantityQst, true, PurchaseHeader_LT."No.", PurchaseHeader_LT."BET FN Attached To Order")
            else
                Confirmed_L := true;

        if not Confirmed_L then
            exit;

        PurchaseLine_LT.SetRange(Quantity);
        if PurchaseLine_LT.FindSet(true, false) then
            if PurchaseHeader2_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."BET FN Attached To Order") then begin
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

    [Scope('OnPrem')]
    procedure ProcessSplitHeaderOnPurchHeaderDelete(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
        OrderSplitMgt_LC: Codeunit "BET FN Purchase Order Spt Mgt";
    begin
        // beterna SKe 04.09.2019
        // Split Order Verarbeitung nach Löschen einer EK-Bestellung
        // Ursprünglich BEDAV MTH 07.08.15
        if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then begin
            OrderSplitMgt_LC.CheckAssignedOrders(PurchaseHeader_PT);
            OrderSplitMgt_LC.TakeOverQuantitiesToSourceOrder(PurchaseHeader_PT."No.", 0);

            PurchaseOrderSplitHeader_LT.Reset();
            PurchaseOrderSplitHeader_LT.SetCurrentKey("Destination Document No.");
            PurchaseOrderSplitHeader_LT.SetRange("Destination Document No.", PurchaseHeader_PT."No.");
            if not PurchaseOrderSplitHeader_LT.IsEmpty() then
                PurchaseOrderSplitHeader_LT.DeleteAll(true);
        end;
    end;
}

