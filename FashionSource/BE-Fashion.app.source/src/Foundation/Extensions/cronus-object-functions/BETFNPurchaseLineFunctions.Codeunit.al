/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079403 "BET FN Purchase Line Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Brands Assigned" = r,
        tabledata "BET FN Colour" = r,
        tabledata "BET FN Colours Assigned" = ri,
        tabledata "BET FN Consignment Invoice Ent" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Item Category Vendor" = ri,
        tabledata "BET FN Lot Detail Line" = r,
        tabledata "BET FN Lot Header" = r,
        tabledata "BET FN Season" = r,
        tabledata "BET FN Size Runs Assigned" = r,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "BET FN Statistic Colour" = r,
        tabledata "BET FN Vendor Colour" = ri,
        tabledata "BET FN Vendor Colours Assigned" = ri,
        tabledata "Currency" = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r,
        tabledata "Item Category" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Purchase Header" = rm,
        tabledata "Purchase Line" = rmi,
        tabledata "Reservation Entry" = rd,
        tabledata "Vendor" = r;


    /// <summary>
    /// BeforeUpdateDirectUnitCost_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure BeforeUpdateDirectUnitCost_FN(var PurchaseLine_PT: Record "Purchase Line")
    begin
        if not CheckItemExists_FN(PurchaseLine_PT) then begin
            PurchaseLine_PT.UpdateUnitCost();
            PurchaseLine_PT.UpdateAmounts();
            exit;
        end;
    end;

    /// <summary>
    /// AfterUpdateDirectUnitCost_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchLine_PT">Record "Purchase Line".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure AfterUpdateDirectUnitCost_FN(var PurchLine_PT: Record "Purchase Line"; xPurchLine_PT: Record "Purchase Line"; CalledByFieldNo_P: Integer; CurrFieldNo_P: Integer)
    begin
        if (CalledByFieldNo_P = PurchLine_PT.FieldNo("Return Reason Code")) and (not PurchLine_PT.IsTemporary()) then begin
            // Do not replace unit cost wenn unit cost is defined by return reason code
            PurchLine_PT.Validate("Direct Unit Cost", xPurchLine_PT."Direct Unit Cost");
            PurchLine_PT.Validate("Line Discount %", xPurchLine_PT."Line Discount %");
        end;
    end;

    /// <summary>
    /// ShowUnpostedInvoiceLines.
    /// </summary>
    /// <param name="PurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    procedure ShowUnpostedInvoiceLines(PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        PurchLine_LT: Record "Purchase Line";
        PageManagement: Codeunit "Page Management";
    begin
        // Übernommen aus PAG137
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Receipt No.", "Receipt Line No.");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Invoice);
        PurchLine_LT.SetRange("Receipt No.", PurchRcptLine_PT."Document No.");
        PurchLine_LT.SetRange("Receipt Line No.", PurchRcptLine_PT."Line No.");
        PageManagement.PageRun(PurchRcptLine_PT);
    end;

    /// <summary>
    /// InitRecord_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    [Obsolete('#34214 Pending removal - Combined InitRecord_FN + InitHeaderDefaults_FN')]
    procedure InitRecord_FN(var PurchaseLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header")
    var
        BrandsAssi_LT: Record "BET FN Brands Assigned";
        Season_LT: Record "BET FN Season";
    begin
        GetPurchHeader(PurchaseLine_PT, PurchHeader_PT);
        PurchaseLine_PT."Buy-from Vendor No." := PurchHeader_PT."Buy-from Vendor No.";
        PurchaseLine_PT."Currency Code" := PurchHeader_PT."Currency Code";
        PurchaseLine_PT."Expected Receipt Date" := PurchHeader_PT."Expected Receipt Date";
        PurchaseLine_PT."BET FN Due Date" := PurchHeader_PT."Due Date";
        PurchaseLine_PT."Shortcut Dimension 1 Code" := PurchHeader_PT."Shortcut Dimension 1 Code";
        PurchaseLine_PT."Shortcut Dimension 2 Code" := PurchHeader_PT."Shortcut Dimension 2 Code";
        PurchaseLine_PT."Dimension Set ID" := PurchHeader_PT."Dimension Set ID";
        PurchaseLine_PT."Location Code" := PurchHeader_PT."Location Code";
        PurchaseLine_PT."Transaction Type" := PurchHeader_PT."Transaction Type";
        PurchaseLine_PT."Transport Method" := PurchHeader_PT."Transport Method";
        PurchaseLine_PT."Pay-to Vendor No." := PurchHeader_PT."Pay-to Vendor No.";
        PurchaseLine_PT."Gen. Bus. Posting Group" := PurchHeader_PT."Gen. Bus. Posting Group";
        PurchaseLine_PT."VAT Bus. Posting Group" := PurchHeader_PT."VAT Bus. Posting Group";
        PurchaseLine_PT."Entry Point" := PurchHeader_PT."Entry Point";
        PurchaseLine_PT."Area" := PurchHeader_PT.Area;
        PurchaseLine_PT."Transaction Specification" := PurchHeader_PT."Transaction Specification";
        PurchaseLine_PT."Tax Area Code" := PurchHeader_PT."Tax Area Code";
        PurchaseLine_PT."Tax Liable" := PurchHeader_PT."Tax Liable";
        PurchaseLine_PT."Responsibility Center" := PurchHeader_PT."Responsibility Center";
        PurchaseLine_PT."Requested Receipt Date" := PurchHeader_PT."Requested Receipt Date";
        PurchaseLine_PT."Promised Receipt Date" := PurchHeader_PT."Promised Receipt Date";
        PurchaseLine_PT."Inbound Whse. Handling Time" := PurchHeader_PT."Inbound Whse. Handling Time";
        PurchaseLine_PT."Order Date" := PurchHeader_PT."Order Date";
        PurchaseLine_PT."BET FN Season" := PurchHeader_PT."BET FN Order Season";
        PurchaseLine_PT."BET FN Order Season" := PurchHeader_PT."BET FN Order Season";
        PurchaseLine_PT."BET FN Purchase Type" := PurchHeader_PT."BET FN Purchase Type";
        if PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item then begin
            BrandsAssi_LT.Reset();
            BrandsAssi_LT.SetRange("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
            if BrandsAssi_LT.Find('-') and (BrandsAssi_LT.Next() = 0) then
                PurchaseLine_PT."BET FN Brand" := BrandsAssi_LT."Brand Code";
            if Season_LT.Get(PurchHeader_PT."BET FN Order Season") then
                PurchaseLine_PT."BET FN Season Type" := Season_LT."Season Type";
        end;

#pragma warning disable AL0432
        OnAfterInitRecord_FN(PurchaseLine_PT, PurchHeader_PT);
#pragma warning restore AL0432
    end;

    /// <summary>
    /// CheckItemExists_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckItemExists_FN(PurchaseLine_PT: Record "Purchase Line"): Boolean
    var
        Item_LT: Record Item;
    begin
        if (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) or ((PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) and (PurchaseLine_PT."No." <> '') and Item_LT.Get(PurchaseLine_PT."No.")) then
            exit(true)
        else
            exit(false);
    end;

    /// <summary>
    /// CalcGrossSalesPriceForUnitofMeasureCode.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine">Record "Purchase Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CalcGrossSalesPriceForUnitofMeasureCode(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        if (xPurchaseLine."Unit of Measure Code" <> PurchaseLine."Unit of Measure Code") and (PurchaseLine.Type = PurchaseLine.Type::Item) then
            CalcGrossSalesPrice_FN(PurchaseLine);
    end;

    /// <summary>
    /// CalcGrossSalesPriceForDirectUnitCost.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CalcGrossSalesPriceForDirectUnitCost(var PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        // Calc Gross Sales Price
        if (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) and (CurrFieldNo = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Direct Unit Cost")) then
            CalcGrossSalesPrice_FN(PurchaseLine_PT);
    end;

    /// <summary>
    /// CalcGrossSalesPriceForVariantCode.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">Record "Purchase Line".</param>
    procedure CalcGrossSalesPriceForVariantCode(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // Calc Gross Sales Price
        if xPurchaseLine_PT."Variant Code" <> PurchaseLine_PT."Variant Code" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type, PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", PurchaseLine_PT."Location Code", PurchaseLine_PT."Unit of Measure Code", PurchaseLine_PT."Expected Receipt Date"));
    end;

    /// <summary>
    /// CalcGrossSalesPrice_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure CalcGrossSalesPrice_FN(var PurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        Clear(SalesPriceCalcFunctions_LC);
        PurchaseLine_PT.Validate(
            "BET FN Gross Sales Price LCY",
            SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type,
            PurchaseLine_PT."No.",
            PurchaseLine_PT."Variant Code",
            PurchaseLine_PT."Location Code",
            PurchaseLine_PT."Unit of Measure Code",
            PurchaseLine_PT."Expected Receipt Date"));
    end;

    /// <summary>
    /// CalculateProfitForNo.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure CalculateProfitForNo(var PurchaseLine_PT: Record "Purchase Line")
    begin
        // Calc Gross Sales Profit for No.
        if PurchaseLine_PT.Type <> PurchaseLine_PT.Type::" " then
            CalculateProfit_FN(PurchaseLine_PT);
    end;

    /// <summary>
    /// CalculateProfit_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure CalculateProfit_FN(var PurchaseLine_PT: Record "Purchase Line")
    begin
        // Calc Gross Sales Profit
        if PurchaseLine_PT."BET FN Gross Sales Price LCY" = 0 then
            PurchaseLine_PT."BET FN Gross Sales Profit Pctg" := 0
        else
            PurchaseLine_PT."BET FN Gross Sales Profit Pctg" := Round((PurchaseLine_PT."BET FN Gross Sales Price LCY" - PurchaseLine_PT."Unit Cost (LCY)") / PurchaseLine_PT."BET FN Gross Sales Price LCY" * 100, 0.1);
    end;

    /// <summary>
    /// VendorOversizeSurcharge_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    [Obsolete('Replaced by V16 Price Calculation.', '17.0')]
    procedure VendorOversizeSurcharge_FN(var PurchaseLine_PT: Record "Purchase Line"; PurchaseHeader_PT: Record "Purchase Header")
    var
        VendorOversize_LT: Record "BET FN Vendor Oversizes";
    begin
        if (PurchaseLine_PT."BET FN Size Run" <> '') and (PurchaseLine_PT."BET FN Size" <> '') then begin
            GetPurchHeader(PurchaseLine_PT, PurchaseHeader_PT);
            VendorOversize_LT.SetRange("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
            VendorOversize_LT.SetRange("Size Run", PurchaseLine_PT."BET FN Size Run");
            VendorOversize_LT.SetRange(Size, PurchaseLine_PT."BET FN Size");
            VendorOversize_LT.SetFilter("Oversize Charge %", '>0');
            if VendorOversize_LT.FindFirst() then
                PurchaseLine_PT."Direct Unit Cost" := PurchaseLine_PT."Direct Unit Cost" * (1 + VendorOversize_LT."Oversize Charge %" / 100);
        end;
    end;

    /// <summary>
    /// CheckChangeConsiInvLine_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure CheckChangeConsiInvLine_FN(PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        ConsiInvEntries_LT: Record "BET FN Consignment Invoice Ent";
        ConsignmentEntriesExistErr: Label 'Changing is not allowed, because consignment entries exists.';
    begin
        if not ((PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice) and (PurchaseLine_PT."BET FN Purchase Type" = PurchaseLine_PT."BET FN Purchase Type"::"Consigned Goods") and
            (CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT.Quantity))) then
            exit;

        ConsiInvEntries_LT.Reset();
        ConsiInvEntries_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        ConsiInvEntries_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        ConsiInvEntries_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        if not ConsiInvEntries_LT.IsEmpty() then
            Error(ConsignmentEntriesExistErr);

    end;

    /// <summary>
    /// ExplodeLot_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    procedure ExplodeLot_FN(var PurchLine_PT: Record "Purchase Line")
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        LotHead_LT: Record "BET FN Lot Header";
        NewPurchLine_LT: Record "Purchase Line";
        PurchaseLineCopy_LT: Record "Purchase Line";
        TempPurchLine_LT: Record "Purchase Line" temporary;
        FirstLineUpdate_L: Boolean;
        LineNo_L: Integer;
    begin
        if (PurchLine_PT."BET FN Lot Code" <> '') and (PurchLine_PT."BET FN Size" = '') then begin
            LotHead_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Lot Code");
            LotDetailLine_LT.Reset();
            LotDetailLine_LT.SetRange("Item No.", PurchLine_PT."No.");
            LotDetailLine_LT.SetRange("Lot Code", PurchLine_PT."BET FN Lot Code");
            if LotDetailLine_LT.FindSet() then begin
                FirstLineUpdate_L := true;
                LineNo_L := PurchLine_PT."Line No.";
                TempPurchLine_LT := PurchLine_PT;
                PurchaseLineCopy_LT := PurchLine_PT;
                repeat
                    if LotDetailLine_LT.Quantity <> 0 then
                        if FirstLineUpdate_L then begin
                            PurchaseLineCopy_LT.Validate("Variant Code", LotDetailLine_LT."Variant Code");
                            PurchaseLineCopy_LT."BET FN Lot Code" := LotHead_LT."Lot Code";
                            PurchaseLineCopy_LT."BET FN Lot Quantity" := 1;
                            PurchaseLineCopy_LT.Validate("BET FN Lot Quantity Base", LotDetailLine_LT.Quantity);
                            PurchaseLineCopy_LT.Validate(Quantity, LotDetailLine_LT.Quantity);
                            PurchLine_PT := PurchaseLineCopy_LT;
                            PurchLine_PT.Modify();
                            FirstLineUpdate_L := false
                        end else begin
                            LineNo_L += 10;
                            NewPurchLine_LT := TempPurchLine_LT;
                            NewPurchLine_LT."Line No." := LineNo_L;
                            NewPurchLine_LT.Validate("Variant Code", LotDetailLine_LT."Variant Code");
                            NewPurchLine_LT."BET FN Lot Code" := LotHead_LT."Lot Code";
                            NewPurchLine_LT."BET FN Lot Quantity" := 1;
                            NewPurchLine_LT.Validate("BET FN Lot Quantity Base", LotDetailLine_LT.Quantity);
                            NewPurchLine_LT.Validate(Quantity, LotDetailLine_LT.Quantity);
                            while not NewPurchLine_LT.Insert() do begin
                                LineNo_L += 10;
                                NewPurchLine_LT."Line No." := LineNo_L;
                            end;
                        end;
                until LotDetailLine_LT.Next() = 0;
            end;
        end;
    end;

    /// <summary>
    /// RemoveLotCode_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    procedure RemoveLotCode_FN(var PurchLine_PT: Record "Purchase Line")
    var
        PurchLine2_LT: Record "Purchase Line";
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", PurchLine_PT."No.");
        PurchLine_LT.SetRange("BET FN Lot Code", PurchLine_PT."BET FN Lot Code");
        PurchLine_LT.SetFilter("Line No.", '<>%1', PurchLine_PT."Line No.");

        if PurchLine_LT.FindSet(true) then
            repeat
                PurchLine2_LT := PurchLine_LT;
                PurchLine2_LT."BET FN Lot Code" := '';
                PurchLine2_LT."BET FN Lot Quantity" := 0;
                PurchLine2_LT."BET FN Lot Quantity Base" := 0;
                PurchLine2_LT.Modify();
            until PurchLine_LT.Next() = 0;
    end;

    /// <summary>
    /// UpdateLotQuantity_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    procedure UpdateLotQuantity_FN(var PurchLine_PT: Record "Purchase Line")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", PurchLine_PT."No.");
        PurchLine_LT.SetRange("BET FN Lot Code", PurchLine_PT."BET FN Lot Code");
        PurchLine_LT.SetRange("Location Code", PurchLine_PT."Location Code");

        if PurchLine_LT.FindSet(true) then
            repeat
                PurchLine_LT."BET FN Lot Quantity" := PurchLine_PT."BET FN Lot Quantity";
                PurchLine_LT.Validate(Quantity, PurchLine_LT."BET FN Lot Quantity Base" * PurchLine_LT."BET FN Lot Quantity");
                PurchLine_LT.Modify();
            until PurchLine_LT.Next() = 0;

        PurchLine_PT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.", PurchLine_PT."Line No.");
    end;


    /// <summary>
    /// DeleteReservEntryLine_FN.
    /// </summary>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure DeleteReservEntryLine_FN(PurchLine_PT: Record "Purchase Line")
    var
        ReservLine_LT: Record "Reservation Entry";
    begin

        ReservLine_LT.Reset();
        ReservLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line",
                                    "Source Ref. No.", "Reservation Status", "Expected Receipt Date");
        ReservLine_LT.SetRange("Source Type", Database::"Purchase Line");
        ReservLine_LT.SetRange("Source Subtype", PurchLine_PT."Document Type");
        ReservLine_LT.SetRange("Source ID", PurchLine_PT."Document No.");
        ReservLine_LT.SetRange("Source Batch Name", '');
        ReservLine_LT.SetRange("Source Prod. Order Line", 0);
        ReservLine_LT.SetRange("Source Ref. No.", PurchLine_PT."Line No.");
        if not ReservLine_LT.IsEmpty() then
            ReservLine_LT.DeleteAll();
    end;

    /// <summary>
    /// CheckItemVariantExists_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckItemVariantExists_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        ItemVariantNotExistErr: Label 'Item Variant %1 %2 %3 %4 not existing.', Comment = '%1 %2 %3 %4';
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            if not ItemVariant_PT.FindFirst() then
                Error(ItemVariantNotExistErr, ItemNo_P, SizeRunCode_P, SizeCode_P, ColourCode_P);
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                                                ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                                                ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                                                ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);

    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    procedure GetEAN_FN(var PurchaseLine_PT: Record "Purchase Line"): Boolean
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432        
    begin
        if ((PurchaseLine_PT."BET FN Ident Nos Type Enum" <> PurchaseLine_PT."BET FN Ident Nos Type Enum"::Default) and (PurchaseLine_PT."Variant Code" = '')) or (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) then
            exit;
        if EAN_LT.GetEAN_FN(PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", EAN_LT) then
            PurchaseLine_PT."BET FN EAN Code" := EAN_LT.Code
    end;

    procedure GetGTIN(var PurchaseLine: Record "Purchase Line"): Boolean
    var
        ItemReference: Record "Item Reference";
    begin
        if ((PurchaseLine."BET FN Ident Nos Type Enum" <> PurchaseLine."BET FN Ident Nos Type Enum"::Default) and (PurchaseLine."Variant Code" = '')) or (PurchaseLine.Type <> PurchaseLine.Type::Item) then
            exit;

        if ItemReference.BETFNGetGTIN(PurchaseLine."No.", PurchaseLine."Variant Code", ItemReference) then
            PurchaseLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// GetSingleFashionAttributes_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    procedure GetSingleFashionAttributes_FN(var PurchLine_PT: Record "Purchase Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if (PurchLine_PT.Type <> PurchLine_PT.Type::Item) or (PurchLine_PT."No." = '') then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", PurchLine_PT."No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then begin
            PurchLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
            PurchLine_PT.UpdateDirectUnitCost(PurchLine_PT.FieldNo("No."));
        end else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then begin
                PurchLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");
                PurchLine_PT."BET FN Colour Description" := ColoursAssigned_LT."Colour Description";
                PurchLine_PT."BET FN Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";
            end;

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                PurchLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");
                SizesAssi_LT.Reset();
                SizesAssi_LT.SetRange(SizesAssi_LT."Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                    PurchLine_PT.Validate("BET FN Size", SizesAssi_LT.Size);
            end;
        end;
    end;

    /// <summary>
    /// ColourMgmt_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    procedure ColourMgmt_FN(var PurchLine_PT: Record "Purchase Line")
    var
        Colours_LT: Record "BET FN Colour";
        ColourAss_LT: Record "BET FN Colours Assigned";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        StatisticColour_LT: Record "BET FN Statistic Colour";
        VendorColour_LT: Record "BET FN Vendor Colour";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        Vendor_LT: Record Vendor;
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
        PurchaseExistingItemVariantsErr: Label 'You are only allowed to purchase existing item variants. Please add new colours on item card.';
        VendorColourDoesNotExistErr: Label 'Vendor Colour %1 does not exist. Please create Vendor Colour first.', Comment = '%1';
    begin
        if not (PurchLine_PT.Type = PurchLine_PT.Type::Item) then
            exit;

        FashionSetup_LT.Get();

        if PurchLine_PT."BET FN Colour" = '' then begin
            PurchLine_PT."BET FN Statistic Colour Code" := '';
            PurchLine_PT."BET FN Colour Description" := '';
        end else begin
            // Colour <> ''
            if PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) and ColourAss_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour") then begin
                PurchLine_PT."BET FN Statistic Colour Code" := ColourAss_LT."Statistic Colour Code";
                PurchLine_PT."BET FN Colour Description" := ColourAss_LT."Colour Description";
                if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" then begin
                    VendorColoursAssigned_LT.Reset();
                    VendorColoursAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");
                    VendorColoursAssigned_LT.SetRange("Colour Code", PurchLine_PT."BET FN Colour");
                    VendorColoursAssigned_LT.SetRange("Vendor No.", Vendor_LT."No.");
                    if VendorColoursAssigned_LT.FindFirst() then begin
                        PurchLine_PT."BET FN Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                        PurchLine_PT."BET FN Vendor Colour Desc" := VendorColoursAssigned_LT."Vendor Colour Description";
                    end;
                end;
            end else
                if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" and FashionSetup_LT."Use Vendor Colour as Internal" then begin
                    if VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Colour") then begin
                        PurchLine_PT."BET FN Vendor Colour Code" := VendorColour_LT."Vendor Colour Code";
                        PurchLine_PT."BET FN Vendor Colour Desc" := VendorColour_LT."Vendor Colour Description 2";
                        PurchLine_PT."BET FN Statistic Colour Code" := VendorColour_LT."Statistic Colour Code";
                        case FashionSetup_LT."Source for Colour Description" of
                            FashionSetup_LT."Source for Colour Description"::"Internal Colour":
                                if Colours_LT.Get(PurchLine_PT."BET FN Colour") then
                                    PurchLine_PT."BET FN Colour Description" := Colours_LT.Description;
                            FashionSetup_LT."Source for Colour Description"::"Vendor Colour":
                                PurchLine_PT."BET FN Colour Description" := VendorColour_LT."Vendor Colour Description 2";
                            FashionSetup_LT."Source for Colour Description"::"Statistic Colour":
                                if StatisticColour_LT.Get(PurchLine_PT."BET FN Statistic Colour Code") then
                                    PurchLine_PT."BET FN Colour Description" := StatisticColour_LT.Description;
                        end;
                    end else
                        Error(VendorColourDoesNotExistErr, PurchLine_PT."BET FN Colour");
                end else begin
                    Colours_LT.Get(PurchLine_PT."BET FN Colour");
                    PurchLine_PT."BET FN Statistic Colour Code" := Colours_LT."Statistic Colour Code";
                    PurchLine_PT."BET FN Colour Description" := Colours_LT.Description;
                end;
            // neue zugeordnete Farbe eintragen
            if PurchLine_PT."Document Type" = PurchLine_PT."Document Type"::Order then begin
                if PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) and (not ColourAss_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour")) then begin
                    if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."BET FN Purch Only Allowd Vrnts" then
                        Error(PurchaseExistingItemVariantsErr);
                    ColourAss_LT.Init();
                    ColourAss_LT."Item No." := PurchLine_PT."No.";
                    if Colours_LT.Get(PurchLine_PT."BET FN Colour") then
                        ColourAss_LT.Validate("Colour Code", PurchLine_PT."BET FN Colour")
                    else
                        ColourAss_LT."Colour Code" := PurchLine_PT."BET FN Colour";
                    ColourAss_LT."Colour Description" := PurchLine_PT."BET FN Colour Description";
                    ColourAss_LT."Statistic Colour Code" := PurchLine_PT."BET FN Statistic Colour Code";
                    ColourAss_LT.Insert();
                end;
                if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" and (PurchLine_PT."BET FN Vendor Colour Code" <> '') and PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) then begin
                    if (not VendorColoursAssigned_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour", PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code")) then begin
                        VendorColoursAssigned_LT.Init();
                        VendorColoursAssigned_LT."Item No." := PurchLine_PT."No.";
                        VendorColoursAssigned_LT."Colour Code" := PurchLine_PT."BET FN Colour";
                        VendorColoursAssigned_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                        VendorColoursAssigned_LT."Vendor Colour Code" := PurchLine_PT."BET FN Vendor Colour Code";
                        VendorColoursAssigned_LT."Vendor Colour Description" := PurchLine_PT."BET FN Vendor Colour Desc";
                        VendorColoursAssigned_LT."Colour Description" := PurchLine_PT."BET FN Colour Description";
                        VendorColoursAssigned_LT."Statistic Colour Code" := PurchLine_PT."BET FN Statistic Colour Code";
                        VendorColoursAssigned_LT.Insert();
                    end;
                    if Vendor_LT."BET FN Unified Vend Colour Lt" then
                        if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code") then begin
                            VendorColour_LT.Init();
                            VendorColour_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                            VendorColour_LT."Vendor Colour Code" := PurchLine_PT."BET FN Vendor Colour Code";
                            VendorColour_LT."Vendor Colour Description 2" := PurchLine_PT."BET FN Vendor Colour Desc";
                            VendorColour_LT."Colour Code" := PurchLine_PT."BET FN Colour";
                            VendorColour_LT.Insert();
                        end;
                end;
            end;
        end;
    end;

    /// <summary>
    /// VendorColourMgmt_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">VAR Integer.</param>
    procedure VendorColourMgmt_FN(var PurchLine_PT: Record "Purchase Line"; var CurrFieldNo_P: Integer)
    var
        Colours_LT: Record "BET FN Colour";
        ColourAss_LT: Record "BET FN Colours Assigned";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        StatisticColour_LT: Record "BET FN Statistic Colour";
        VendorColour_LT: Record "BET FN Vendor Colour";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        Vendor_LT: Record Vendor;
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
        xCurrFieldNo_L: Integer;
        VendorColourDoesNotExistErr: Label 'Vendor Colour %1 does not exist. Please create Vendor Colour first.', Comment = '%1';
    begin
        if not (PurchLine_PT.Type = PurchLine_PT.Type::Item) then
            exit;

        if PurchLine_PT."BET FN Vendor Colour Code" = '' then begin
            PurchLine_PT."BET FN Vendor Colour Desc" := '';
            xCurrFieldNo_L := CurrFieldNo_P;
            CurrFieldNo_P := PurchLine_PT.FieldNo(PurchLine_PT."BET FN Colour");
            PurchLine_PT.Validate(PurchLine_PT."BET FN Colour", '');
            CurrFieldNo_P := xCurrFieldNo_L;
        end else begin
            // "Vendor Colour Code" <> ''
            if PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) and VendorColoursAssigned_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour", PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code") then begin
                PurchLine_PT."BET FN Vendor Colour Desc" := VendorColoursAssigned_LT."Vendor Colour Description";
                FashionSetup_LT.Get();
                if FashionSetup_LT."Use Vendor Colour as Internal" then
                    if PurchLine_PT."BET FN Colour" = '' then
                        PurchLine_PT.Validate(PurchLine_PT."BET FN Colour", VendorColoursAssigned_LT."Colour Code");
            end else begin
                Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.");
                if Vendor_LT."BET FN Unified Vend Colour Lt" then
                    if VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code") then begin
                        PurchLine_PT."BET FN Vendor Colour Desc" := VendorColour_LT."Vendor Colour Description 2";
                        FashionSetup_LT.Get();
                        if FashionSetup_LT."Use Vendor Colour as Internal" then begin
                            VendorColour_LT.TestField("Colour Code");
                            PurchLine_PT."BET FN Colour" := VendorColour_LT."Colour Code";
                            PurchLine_PT."BET FN Statistic Colour Code" := VendorColour_LT."Statistic Colour Code";
                            case FashionSetup_LT."Source for Colour Description" of
                                FashionSetup_LT."Source for Colour Description"::"Internal Colour":
                                    if Colours_LT.Get(PurchLine_PT."BET FN Colour") then
                                        PurchLine_PT."BET FN Colour Description" := Colours_LT.Description;
                                FashionSetup_LT."Source for Colour Description"::"Vendor Colour":
                                    PurchLine_PT."BET FN Colour Description" := PurchLine_PT."BET FN Vendor Colour Desc";
                                FashionSetup_LT."Source for Colour Description"::"Statistic Colour":
                                    if StatisticColour_LT.Get(PurchLine_PT."BET FN Statistic Colour Code") then
                                        PurchLine_PT."BET FN Colour Description" := StatisticColour_LT.Description;
                            end;
                        end else
                            if PurchLine_PT."BET FN Colour" = '' then begin
                                PurchLine_PT."BET FN Colour" := VendorColour_LT."Colour Code";
                                PurchLine_PT."BET FN Statistic Colour Code" := VendorColour_LT."Statistic Colour Code";
                            end;
                    end else begin
                        FashionSetup_LT.Get();
                        if FashionSetup_LT."Use Vendor Colour as Internal" then
                            if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code") then
                                Error(VendorColourDoesNotExistErr, PurchLine_PT."BET FN Vendor Colour Code");
                    end;
            end;
            // neue Vendor Colours Assigned und ggf. Vendor Colour eintragen
            if (PurchLine_PT."Document Type" = PurchLine_PT."Document Type"::Order) and PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) then begin
                FashionSetup_LT.Get();
                if FashionSetup_LT."Use Vendor Colour as Internal" then
                    if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code") then
                        Error(VendorColourDoesNotExistErr, PurchLine_PT."BET FN Vendor Colour Code");
                //Prüfe Anlage zug. Farbe
                if (PurchLine_PT."BET FN Colour" <> '') and not ColourAss_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour") then begin
                    xCurrFieldNo_L := CurrFieldNo_P;
                    CurrFieldNo_P := PurchLine_PT.FieldNo(PurchLine_PT."BET FN Colour");
                    PurchLine_PT.Validate(PurchLine_PT."BET FN Colour", PurchLine_PT."BET FN Colour");
                    CurrFieldNo_P := xCurrFieldNo_L;
                end;

                if (not VendorColoursAssigned_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour", PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code")) and (PurchLine_PT."BET FN Colour" <> '') then begin
                    VendorColoursAssigned_LT.Init();
                    VendorColoursAssigned_LT."Item No." := PurchLine_PT."No.";
                    VendorColoursAssigned_LT."Colour Code" := PurchLine_PT."BET FN Colour";
                    VendorColoursAssigned_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                    VendorColoursAssigned_LT."Vendor Colour Code" := PurchLine_PT."BET FN Vendor Colour Code";
                    VendorColoursAssigned_LT."Vendor Colour Description" := PurchLine_PT."BET FN Vendor Colour Desc";
                    VendorColoursAssigned_LT."Colour Description" := PurchLine_PT."BET FN Colour Description";
                    VendorColoursAssigned_LT."Statistic Colour Code" := PurchLine_PT."BET FN Statistic Colour Code";
                    VendorColoursAssigned_LT.Insert();
                end;
                if Vendor_LT."BET FN Unified Vend Colour Lt" then
                    if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."BET FN Vendor Colour Code") then begin
                        VendorColour_LT.Init();
                        VendorColour_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                        VendorColour_LT."Vendor Colour Code" := PurchLine_PT."BET FN Vendor Colour Code";
                        VendorColour_LT."Vendor Colour Description 2" := PurchLine_PT."BET FN Vendor Colour Desc";
                        VendorColour_LT."Colour Code" := PurchLine_PT."BET FN Colour";
                        VendorColour_LT.Insert();
                    end;
            end;
        end;
    end;

    /// <summary>
    /// SetNOSInHeader_FN.
    /// </summary>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure SetNOSInHeader_FN(PurchLine_PT: Record "Purchase Line")
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        PurchHeader_LT: Record "Purchase Header";
    begin
        // Fashion EKM..
        if (PurchLine_PT."Document Type" <> PurchLine_PT."Document Type"::Order) or
           (PurchLine_PT.Type <> PurchLine_PT.Type::Item) or
           (PurchLine_PT."No." = '') or
           (PurchLine_PT."BET FN Colour" = '')
        then
            exit;

        PurchHeader_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");
        if ColourAssi_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour") then begin
            if ColourAssi_LT.NOS and not PurchHeader_LT."BET FN NOS Order" then begin
                PurchHeader_LT.Validate("BET FN NOS Order", true);
                PurchHeader_LT.Modify();
            end;
            if not ColourAssi_LT.NOS and PurchHeader_LT."BET FN NOS Order" then begin
                PurchHeader_LT.Validate("BET FN NOS Order", false);
                PurchHeader_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// GetWeights_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure GetWeights_FN(var PurchaseLine_PT: Record "Purchase Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item then
            exit;

        if (PurchaseLine_PT."No." <> '') and (PurchaseLine_PT."Variant Code" <> '') then begin
            ItemVariant_LT.Get(PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code");
            PurchaseLine_PT."Gross Weight" := ItemVariant_LT."BET FN Gross Weight" * PurchaseLine_PT."Qty. per Unit of Measure";
            PurchaseLine_PT."Net Weight" := ItemVariant_LT."BET FN Net Weight" * PurchaseLine_PT."Qty. per Unit of Measure";
        end else begin
            PurchaseLine_PT."Gross Weight" := 0;
            PurchaseLine_PT."Net Weight" := 0;
        end;

    end;

    /// <summary>
    /// GetVendorColourFields_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure GetVendorColourFields_FN(var PurchaseLine_PT: Record "Purchase Line")
    var
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        Vendor_LT: Record Vendor;
    begin
        if (PurchaseLine_PT."BET FN Colour" = '') or (PurchaseLine_PT."No." = '') then
            exit;
        if Vendor_LT.Get(PurchaseLine_PT."Buy-from Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" then begin
            VendorColoursAssigned_LT.Reset();
            VendorColoursAssigned_LT.SetRange("Item No.", PurchaseLine_PT."No.");
            VendorColoursAssigned_LT.SetRange("Colour Code", PurchaseLine_PT."BET FN Colour");
            VendorColoursAssigned_LT.SetRange("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
            if VendorColoursAssigned_LT.FindFirst() then begin
                PurchaseLine_PT."BET FN Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                PurchaseLine_PT."BET FN Vendor Colour Desc" := VendorColoursAssigned_LT."Vendor Colour Description";
            end;
        end;

    end;

    /// <summary>
    /// VerifyFashionAttributes_FN.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="PurchHeader">Record "Purchase Header".</param>
    /// <param name="CalledByFieldNo">Integer.</param>
    procedure VerifyFashionAttributes_FN(var PurchaseLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; CalledByFieldNo: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        CreateVariantsAndMore_LC: Codeunit "BET FN Create Vrnts And More";
        IsHandled, ItemVariantTestFieldPurchBlockedIsHandled : Boolean;
    begin
        OnBeforeVerifyFashionAttributes_FN(PurchaseLine, PurchHeader, CalledByFieldNo, IsHandled);
        if IsHandled then
            exit;

        Vendor_LT.Get(PurchaseLine."Buy-from Vendor No.");

        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        if PurchaseLine."No." = '' then
            exit;

        if PurchaseLine."BET FN Ident Nos Type Enum" = PurchaseLine."BET FN Ident Nos Type Enum"::Default then
            exit;

        case true of
            CalledByFieldNo in [PurchaseLine.FieldNo("Variant Code"), PurchaseLine.FieldNo("BET FN GTIN Code")]:
                if PurchaseLine."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(PurchaseLine."No.", PurchaseLine."Variant Code");
                    ItemVariantTestFieldPurchBlockedIsHandled := false;
                    OnBeforeVerifyFnAttrTestFieldVariantPurchBlocked(PurchaseLine, PurchHeader, ItemVariant_LT, Vendor_LT, CalledByFieldNo, ItemVariantTestFieldPurchBlockedIsHandled);
                    if not ItemVariantTestFieldPurchBlockedIsHandled then
                        if BETFNFeatureKeyMig.IsPurchasingBlockedEnabled() then
                            ItemVariant_LT.TestField("Purchasing Blocked", false)
                        else
#pragma warning disable AL0432
                        ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);
#pragma warning restore AL0432
                    PurchaseLine."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                    PurchaseLine."BET FN Size" := ItemVariant_LT."BET FN Size";
                    PurchaseLine."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                    PurchaseLine."BET FN Statistic Colour Code" := ItemVariant_LT."BET FN Statistic Colour Code";
                    ItemVariant_LT.CalcFields("BET FN Colour Description");
                    PurchaseLine."BET FN Colour Description" := ItemVariant_LT."BET FN Colour Description";
                end else begin
                    PurchaseLine.Validate("BET FN Size Run", '');
                    PurchaseLine.Validate("BET FN Size", '');
                    PurchaseLine.Validate("BET FN Colour", '');
                end;
            (CalledByFieldNo = PurchaseLine.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo = PurchaseLine.FieldNo("BET FN Size")) or
            (CalledByFieldNo = PurchaseLine.FieldNo("BET FN Colour")):
                if (PurchaseLine."BET FN Size Run" <> '') and
                    (PurchaseLine."BET FN Size" <> '') and
                    (PurchaseLine."BET FN Colour" <> '')
                then begin
                    if not Vendor_LT."BET FN Purch Only Allowd Vrnts" then begin
                        // wenn bsbw. unbekannte Größe eingtragen, dann Fehler, wenn unbekannte Varianten nicht erlaubt
                        if not CheckItemVariantExists_FN(ItemVariant_LT,
                                                            PurchaseLine."No.",
                                                            PurchaseLine."BET FN Size Run",
                                                            PurchaseLine."BET FN Size",
                                                            PurchaseLine."BET FN Colour",
                                                            Vendor_LT."BET FN Purch Only Allowd Vrnts")
                        then
                            ItemVariant_LT.Code := CreateVariantsAndMore_LC.CreateNewVariant(PurchaseLine."No.", PurchaseLine."BET FN Colour", PurchaseLine."BET FN Size Run", PurchaseLine."BET FN Size");
                    end else
                        CheckItemVariantExists_FN(ItemVariant_LT, PurchaseLine."No.", PurchaseLine."BET FN Size Run", PurchaseLine."BET FN Size", PurchaseLine."BET FN Colour", true);

                    if ItemVariant_LT.Code <> PurchaseLine."Variant Code" then begin
                        ItemVariantTestFieldPurchBlockedIsHandled := false;
                        OnBeforeVerifyFnAttrTestFieldVariantPurchBlocked(PurchaseLine, PurchHeader, ItemVariant_LT, Vendor_LT, CalledByFieldNo, ItemVariantTestFieldPurchBlockedIsHandled);
                        if not ItemVariantTestFieldPurchBlockedIsHandled then
                            if BETFNFeatureKeyMig.IsPurchasingBlockedEnabled() then
                                ItemVariant_LT.TestField("Purchasing Blocked", false)
                            else
#pragma warning disable AL0432
                        ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);
#pragma warning restore AL0432
                    end;
                    PurchaseLine.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if PurchaseLine."Variant Code" <> '' then
                        PurchaseLine.Validate("Variant Code", '');
        end;
        GetVendorColourFields_FN(PurchaseLine);

        GetWeights_FN(PurchaseLine);

        OnAfterVerifyFashionAttributes_FN(PurchaseLine, CalledByFieldNo);
    end;

    /// <summary>
    /// CheckLotCode.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure CheckLotCode(PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeCheckLotCode_FN(PurchaseLine_PT, CurrFieldNo_P, IsHandled);
        if IsHandled then
            exit;
        // Check if purchase line is assigned to lot
        if CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT.Quantity) then
            PurchaseLine_PT.TestField(PurchaseLine_PT."BET FN Lot Code", '');
    end;

    /// <summary>
    /// ResetAmountLCY.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure ResetAmountLCY(PurchaseLine_PT: Record "Purchase Line")
    begin
        // Set "Amount (LCY)" to zero if amount/quantity is zero
        if PurchaseLine_PT.Amount = 0 then
            PurchaseLine_PT."BET FN Amount LCY" := 0;
    end;

    /// <summary>
    /// FillOriginalQuantity.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    procedure FillOriginalQuantity(var PurchaseLine: Record "Purchase Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeFillOriginalQuantity(PurchaseLine, IsHandled);
        if IsHandled then
            exit;

        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        if PurchaseLine."BET FN Original Quantity" <> 0 then
            exit;

        if PurchaseLine."BET FN Original Quantity" = PurchaseLine.Quantity then
            exit;

        PurchaseLine.Validate("BET FN Original Quantity", PurchaseLine.Quantity);
        PurchaseLine.Modify(true);
    end;

    /// <summary>
    /// FillOriginalQuantityFromHeader.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <returns>Return value of type Integer.</returns>
    procedure FillOriginalQuantityFromHeader(var PurchaseHeader: Record "Purchase Header"): Integer
    var
        PurchaseLine: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdatedLines: Integer;
        IsHandled: Boolean;
        Confirmed: Boolean;
        ConfirmFillOriginalQtyQst: Label 'Original Quantity will be filled for item lines. Previous value will be overwritten. Do you want to continue?';
    begin
        IsHandled := false;
        OnBeforeFillOriginalQuantityFromHeader(PurchaseHeader, IsHandled);
        if IsHandled then
            exit;

        Confirmed := true;
        if GuiAllowed() then
            Confirmed := ConfirmManagement.GetResponse(ConfirmFillOriginalQtyQst, false);
        if not Confirmed then
            exit;

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);

        if PurchaseLine.FindSet(true) then
            repeat
                if PurchaseLine.Quantity <> PurchaseLine."BET FN Original Quantity" then begin
                    PurchaseLine.Validate("BET FN Original Quantity", PurchaseLine.Quantity);
                    PurchaseLine.Modify(true);
                    UpdatedLines += 1;
                end;
            until PurchaseLine.Next() = 0;

        exit(UpdatedLines);
    end;

    /// <summary>
    /// FillOriginalQuantityOnRelease.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <param name="LinesWereModified">VAR Boolean.</param>
    procedure FillOriginalQuantityOnRelease(var PurchaseHeader: Record "Purchase Header"; var LinesWereModified: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
        OriginalQuantityBefore: Decimal;
    begin
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet(true) then
            repeat
                OriginalQuantityBefore := PurchaseLine."BET FN Original Quantity";
                FillOriginalQuantity(PurchaseLine);
                if PurchaseLine."BET FN Original Quantity" <> OriginalQuantityBefore then
                    LinesWereModified := true;
            until PurchaseLine.Next() = 0;
    end;

    /// <summary>
    /// SetQtyToOneForGLAccAndRessource.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetQtyToOneForGLAccAndRessource(var PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    begin
        // Set quantity to 1 for gl accounts and ressources
        if ((PurchaseLine_PT.Type = PurchaseLine_PT.Type::"G/L Account")
              or (PurchaseLine_PT.Type = PurchaseLine_PT.Type::"Charge (Item)"))
              and (CurrFieldNo_P <> 0)
            then
            PurchaseLine_PT.Validate(PurchaseLine_PT.Quantity, 1);
    end;

    /// <summary>
    /// InitHeaderDefaults_FN.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    procedure InitHeaderDefaults_FN(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header")
    var
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNSeason: Record "BET FN Season";
    begin
        PurchaseLine."BET FN Purchaser Code" := PurchaseHeader."Purchaser Code";
        PurchaseLine."BET FN Due Date" := PurchaseHeader."Due Date";
        PurchaseLine."BET FN Season" := PurchaseHeader."BET FN Order Season";
        PurchaseLine."BET FN Order Season" := PurchaseHeader."BET FN Order Season";
        PurchaseLine."BET FN Campaign No" := PurchaseHeader."Campaign No.";
        PurchaseLine."BET FN Order Type Variable" := PurchaseHeader."BET FN Order Type Variable";
        PurchaseLine."BET FN Agent No" := PurchaseHeader."BET FN Agent No";
        PurchaseLine."BET FN Status" := PurchaseHeader.Status;
        PurchaseLine."BET FN Component Providing D" := PurchaseHeader."BET FN Component Providing D";
        PurchaseLine."BET FN Shipment Date Ex Work" := PurchaseHeader."BET FN Shipment Date Ex Work";

        PurchaseLine."BET FN Purchase Type" := PurchaseHeader."BET FN Purchase Type";
        if PurchaseLine.Type = PurchaseLine.Type::Item then begin
            BETFNBrandsAssigned.Reset();
            BETFNBrandsAssigned.SetRange("Vendor No.", PurchaseLine."Buy-from Vendor No.");
            if BETFNBrandsAssigned.Find('-') and (BETFNBrandsAssigned.Next() = 0) then
                PurchaseLine."BET FN Brand" := BETFNBrandsAssigned."Brand Code";
            if BETFNSeason.Get(PurchaseHeader."BET FN Order Season") then
                PurchaseLine."BET FN Season Type" := BETFNSeason."Season Type";
        end;

        OnAfterInitHeaderDefaults_FN(PurchaseLine, PurchaseHeader);
    end;

    /// <summary>
    /// CheckItemNo.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrentFieldNo_P">Integer.</param>
    procedure CheckItemNo(var PurchLine_PT: Record "Purchase Line"; var xPurchLine_PT: Record "Purchase Line"; CurrentFieldNo_P: Integer)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
        PurchHeader_LT: Record "Purchase Header";
        ItemNoIsConnectedWithVendorMsg: Label 'Attention. Item No. %1 is connected with Vendor %2 Vendor Item %3.', Comment = '%1 %2 %3';
    begin
        // Perform FN checks
        if (PurchLine_PT.Type = PurchLine_PT.Type::Item) and CheckItemExists_FN(PurchLine_PT) then begin
            PurchHeader_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");
            Item_LT.Get(PurchLine_PT."No.");
            if Item_LT."Vendor No." <> '' then
                if CurrentFieldNo_P = PurchLine_PT.FieldNo(PurchLine_PT."No.") then
                    if Item_LT."Vendor No." <> PurchHeader_LT."Buy-from Vendor No." then
                        Message(ItemNoIsConnectedWithVendorMsg, PurchLine_PT."No.", Item_LT."Vendor No.", Item_LT."Vendor Item No.");
        end;
        if PurchHeader_LT."Document Type" = PurchHeader_LT."Document Type"::Order then
            if FashionSetup_LT.Get() then begin
                if FashionSetup_LT."Check PO Exp. Rec. Date" then
                    PurchHeader_LT.TestField("Expected Receipt Date");
                if FashionSetup_LT."Check PO Order Date" then
                    PurchHeader_LT.TestField("Order Date");
            end;
    end;

    /// <summary>
    /// CalcGrossSalesPriceForExpectedReceiptDate.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">Record "Purchase Line".</param>
    procedure CalcGrossSalesPriceForExpectedReceiptDate(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // Get() Gross Sales Price for Expected Receipt Date
        if xPurchaseLine_PT."Expected Receipt Date" <> PurchaseLine_PT."Expected Receipt Date" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type, PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", PurchaseLine_PT."Location Code", PurchaseLine_PT."Unit of Measure Code", PurchaseLine_PT."Expected Receipt Date"));
    end;

    /// <summary>
    /// CalcGrossSalesPrice.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">Record "Purchase Line".</param>
    procedure CalcGrossSalesPrice(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // Get() Gross Sales Price
        PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type, PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", PurchaseLine_PT."Location Code", PurchaseLine_PT."Unit of Measure Code", PurchaseLine_PT."Expected Receipt Date"));
    end;

    /// <summary>
    /// CalcGrossSalesPriceForLocationCode.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">Record "Purchase Line".</param>
    procedure CalcGrossSalesPriceForLocationCode(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // Get() Gross Sales Price for Location
        //
        if xPurchaseLine_PT."Location Code" <> PurchaseLine_PT."Location Code" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type, PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", PurchaseLine_PT."Location Code", PurchaseLine_PT."Unit of Measure Code", PurchaseLine_PT."Expected Receipt Date"));
    end;

    /// <summary>
    /// Copies specific fields from the Item record to the Purchase Line record.
    /// </summary>
    /// <param name="PurchLine">The Purchase Line record to which the fields will be copied.</param>
    /// <param name="Item">The Item record from which the fields will be copied.</param>
    procedure CopyFromItem_FN(var PurchLine: Record "Purchase Line"; Item: Record Item)
    begin
        // Copy fields from Item to PurchLine
        PurchLine."BET FN Season Type" := Item."BET FN Season Type";
        PurchLine."Vendor Item No." := Item."Vendor Item No.";
        PurchLine."BET FN Label Type" := Item."BET FN Label Type";
        PurchLine."BET FN Season" := Item."BET FN Season";
        PurchLine."BET FN Brand" := Item."BET FN Brand";
        PurchLine."BET FN Division" := Item."BET FN Division";
        PurchLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
        PurchLine."BET FN Sales Zone" := Item."BET FN Sales Zone";
        PurchLine.Validate(PurchLine."BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
        PurchLine."BET FN No 2" := Item."No. 2";

        // Get additional fashion attributes
        GetSingleFashionAttributes_FN(PurchLine);

        // Set label price
        if Item."BET FN Label Price LCY" <> 0 then
            PurchLine."BET FN Label Price LCY" := Item."BET FN Label Price LCY"
        else
            PurchLine."BET FN Label Price LCY" := Item."Unit Price";

        // Copy dimension fields from Item to PurchLine
        PurchLine."BET FN FDim1" := Item."BET FN FDim1";
        PurchLine."BET FN FDim2" := Item."BET FN FDim2";
        PurchLine."BET FN FDim3" := Item."BET FN FDim3";
        PurchLine."BET FN FDim4" := Item."BET FN FDim4";
        PurchLine."BET FN FDim5" := Item."BET FN FDim5";
        PurchLine."BET FN FDim6" := Item."BET FN FDim6";
        PurchLine."BET FN FDim7" := Item."BET FN FDim7";
        PurchLine."BET FN FDim8" := Item."BET FN FDim8";
        PurchLine."BET FN FDim9" := Item."BET FN FDim9";
        PurchLine."BET FN FDim10" := Item."BET FN FDim10";

        // Validate and copy purchase type if the document type is Order or Return Order
        if (PurchLine."Document Type" = PurchLine."Document Type"::Order) or (PurchLine."Document Type" = PurchLine."Document Type"::"Return Order") then begin
            Item.TestField("BET FN Purchase Type", PurchLine."BET FN Purchase Type");
            PurchLine."BET FN Purchase Type" := Item."BET FN Purchase Type";
        end;

    end;

    /// <summary>
    /// ValidateVariant_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">Record "Purchase Line".</param>
    procedure ValidateVariant_FN(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        PurchHeader_LT: Record "Purchase Header"; // empty record
    begin
        // Set FN fields after variant validation
        VerifyFashionAttributes_FN(PurchaseLine_PT, PurchHeader_LT, PurchaseLine_PT.FieldNo("Variant Code"));
        if PurchaseLine_PT."Variant Code" = '' then begin
            PurchaseLine_PT."BET FN Statistic Colour Code" := '';
            PurchaseLine_PT."BET FN Colour Description" := '';
        end;

        if PurchaseLine_PT."Variant Code" <> xPurchaseLine_PT."Variant Code" then
            PurchaseLine_PT."BET FN GTIN Code" := '';

        GetGTIN(PurchaseLine_PT);
    end;

    /// <summary>
    /// ValidateItemCategoryCode_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure ValidateItemCategoryCode_FN(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        FashSetup_LT: Record "BET FN Fashion Setup";
        FashItemCatVendor_LT: Record "BET FN Item Category Vendor";
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        Currency_LT: Record Currency;
        Item_LT: Record Item;
        ItemCat_LT: Record "Item Category";
        PurchHeader_LT: Record "Purchase Header";
    begin
        if ItemCat_LT.Get(PurchaseLine_PT."Item Category Code") then begin
            if PurchaseLine_PT.Description = '' then
                PurchaseLine_PT.Description := CopyStr(ItemCat_LT.Description, 1, 30);
            if (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) then begin
                if not Item_LT.Get(PurchaseLine_PT."No.") then begin
                    PurchaseLine_PT.GetPurchHeader(PurchHeader_LT, Currency_LT);
                    PurchHeader_LT.TestField("Buy-from Vendor No.");
                    if PurchaseLine_PT.Type = PurchaseLine_PT.Type::" " then
                        PurchaseLine_PT.Type := PurchaseLine_PT.Type::Item;
                    PurchaseLine_PT."Buy-from Vendor No." := PurchHeader_LT."Buy-from Vendor No.";
                    PurchaseLine_PT."Currency Code" := PurchHeader_LT."Currency Code";
                    if PurchaseLine_PT."Expected Receipt Date" = 0D then
                        PurchaseLine_PT."Expected Receipt Date" := PurchHeader_LT."Expected Receipt Date";
                    PurchaseLine_PT."Shortcut Dimension 1 Code" := PurchHeader_LT."Shortcut Dimension 1 Code";
                    PurchaseLine_PT."Shortcut Dimension 2 Code" := PurchHeader_LT."Shortcut Dimension 2 Code";
                    PurchaseLine_PT."Dimension Set ID" := PurchHeader_LT."Dimension Set ID";
                    if PurchaseLine_PT."Location Code" = '' then
                        PurchaseLine_PT."Location Code" := PurchHeader_LT."Location Code";
                    PurchaseLine_PT."Transaction Type" := PurchHeader_LT."Transaction Type";
                    PurchaseLine_PT."Transport Method" := PurchHeader_LT."Transport Method";
                    PurchaseLine_PT."Pay-to Vendor No." := PurchHeader_LT."Pay-to Vendor No.";
                    PurchaseLine_PT."Gen. Bus. Posting Group" := PurchHeader_LT."Gen. Bus. Posting Group";
                    PurchaseLine_PT."VAT Bus. Posting Group" := PurchHeader_LT."VAT Bus. Posting Group";
                    PurchaseLine_PT."Entry Point" := PurchHeader_LT."Entry Point";
                    PurchaseLine_PT."Area" := PurchHeader_LT.Area;
                    PurchaseLine_PT."Transaction Specification" := PurchHeader_LT."Transaction Specification";
                    PurchaseLine_PT."Tax Area Code" := PurchHeader_LT."Tax Area Code";
                    PurchaseLine_PT."Tax Liable" := PurchHeader_LT."Tax Liable";
                    PurchaseLine_PT."BET FN Label Type" := ItemCat_LT."BET FN Def Label Type";

                    if PurchaseLine_PT."Item Category Code" <> '' then begin
                        PurchaseLine_PT."BET FN Ident Nos Type Enum" := ItemCat_LT."BET FN Def Ident Nos Type Enum";
                        PurchaseLine_PT."BET FN Division" := ItemCat_LT."BET FN Division";
                        PurchaseLine_PT."BET FN Main Waregroup" := ItemCat_LT."BET FN Main Waregroup";
                        PurchaseLine_PT."Posting Group" := ItemCat_LT."BET FN Def Inventory Post Gr";
                        PurchaseLine_PT."Gen. Prod. Posting Group" := ItemCat_LT."BET FN Def Gen Prod Post Gr";
                        PurchaseLine_PT."VAT Prod. Posting Group" := ItemCat_LT."BET FN Def VAT Prod Post Gr";
                        if ItemCat_LT."BET FN Def Size Run" <> '' then begin
                            PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Size Run", ItemCat_LT."BET FN Def Size Run");
                            SizesAssi_LT.Reset();
                            SizesAssi_LT.SetRange(SizesAssi_LT."Size Run", ItemCat_LT."BET FN Def Size Run");
                            if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                                PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Size", SizesAssi_LT.Size);
                        end;
                    end;
                    PurchaseLine_PT.Validate(PurchaseLine_PT."VAT Prod. Posting Group");

                    CalcSalesPriceForDefCalculation(PurchaseLine_PT);

                end else
                    if CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Item Category Code") then
                        PurchaseLine_PT.TestField(PurchaseLine_PT."Item Category Code", Item_LT."Item Category Code");

                if not ItemCat_LT."BET FN Manage Colours" then begin
                    FashSetup_LT.Get();
                    FashSetup_LT.TestField(FashSetup_LT."Default Colour");
                    PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Colour", FashSetup_LT."Default Colour");
                end;
            end;

            if CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Item Category Code") then
                if (PurchaseLine_PT."Item Category Code" <> '') and (PurchaseLine_PT."Buy-from Vendor No." <> '') then
                    if not FashItemCatVendor_LT.Get(PurchaseLine_PT."Item Category Code", PurchaseLine_PT."Buy-from Vendor No.") then begin
                        FashItemCatVendor_LT.Init();
                        FashItemCatVendor_LT."Item Category Code" := PurchaseLine_PT."Item Category Code";
                        FashItemCatVendor_LT."Vendor No." := PurchaseLine_PT."Buy-from Vendor No.";
                        FashItemCatVendor_LT.Insert();
                    end;
        end;
    end;

    /// <summary>
    /// SetGLQty.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    [Obsolete('#37216 Pending removal - replaced by Default G/L Account Quantity in  Purchases & Payables Setup', '25.4')]
    procedure SetGLQty(var PurchaseLine_PT: Record "Purchase Line")
    begin
        // Set qty = 1     
    end;

    /// <summary>
    /// CalcAmountLCY.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure CalcAmountLCY(var PurchaseLine_PT: Record "Purchase Line")
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        PurchHeader_LT: Record "Purchase Header";
    begin
        // Calc "Amount (LCY)"
        PurchHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
        Currency_LT.InitRoundingPrecision();
        if PurchHeader_LT."Currency Code" <> '' then
            PurchaseLine_PT."BET FN Amount LCY" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(PurchaseLine_PT.GetDate(), PurchaseLine_PT."Currency Code", PurchaseLine_PT.Amount,
              PurchHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision")
        else
            PurchaseLine_PT."BET FN Amount LCY" := Round(PurchaseLine_PT.Amount, Currency_LT."Amount Rounding Precision");

    end;

    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="OrderLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure GetVariant_FN(var OrderLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        Variant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
        FashionCreateNewVariants_LC: Codeunit "BET FN Create Vrnts And More";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if (OrderLine_PT."BET FN Ident Nos Type Enum" <> OrderLine_PT."BET FN Ident Nos Type Enum"::Default) then
            if (OrderLine_PT.Type = OrderLine_PT.Type::Item) and (OrderLine_PT."No." <> '') then begin
                if (OrderLine_PT."BET FN Colour" = '') or (OrderLine_PT."BET FN Size Run" = '') or (OrderLine_PT."BET FN Size" = '') then begin
                    if OrderLine_PT."Variant Code" <> '' then
                        OrderLine_PT."Variant Code" := '';
                end else
                    if OrderLine_PT."Variant Code" <> '' then begin
                        Variant_LT.Get(OrderLine_PT."No.", OrderLine_PT."Variant Code");
                        OrderLine_PT.TestField("BET FN Colour", Variant_LT."BET FN Colour");
                        OrderLine_PT.TestField("BET FN Size Run", Variant_LT."BET FN Size Run");
                        OrderLine_PT.TestField("BET FN Size", Variant_LT."BET FN Size");
                    end else begin
                        Variant_LT.SetRange("Item No.", OrderLine_PT."No.");
                        Variant_LT.SetRange("BET FN Colour", OrderLine_PT."BET FN Colour");
                        Variant_LT.SetRange("BET FN Size Run", OrderLine_PT."BET FN Size Run");
                        Variant_LT.SetRange("BET FN Size", OrderLine_PT."BET FN Size");
                        if Variant_LT.FindFirst() then
                            OrderLine_PT."Variant Code" := Variant_LT.Code
                        else begin
                            Vendor_LT.Get(OrderLine_PT."Buy-from Vendor No.");
                            if not Vendor_LT."BET FN Purch Only Allowd Vrnts" then
                                OrderLine_PT."Variant Code" := FashionCreateNewVariants_LC.CreateNewVariant(OrderLine_PT."No.", OrderLine_PT."BET FN Colour", OrderLine_PT."BET FN Size Run", OrderLine_PT."BET FN Size");
                        end;
                    end;

                case CurrFieldNo_P of
                    OrderLine_PT.FieldNo(OrderLine_PT."BET FN Size"):
                        begin
                            OrderLine_PT.UpdateDirectUnitCost(OrderLine_PT.FieldNo(OrderLine_PT."BET FN Size"));
                            PurchaseLineFunctions_LC.CalcGrossSalesPrice_FN(OrderLine_PT);
                        end;
                    OrderLine_PT.FieldNo(OrderLine_PT."BET FN GTIN Code"):
                        begin
                            OrderLine_PT.UpdateDirectUnitCost(OrderLine_PT.FieldNo(OrderLine_PT."BET FN GTIN Code"));
                            PurchaseLineFunctions_LC.CalcGrossSalesPrice_FN(OrderLine_PT);
                        end;
                end;
            end;
    end;

    [Obsolete('#21730 use UpdCanceledAmountLCY_FN instead, procedure will be removed in future updates', '25.2')]
    /// <summary>
    /// CalcCanceledAmountLCY_FN.
    /// </summary>
    /// <param name="PurchaseLineSave_PT">Record "Purchase Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcCanceledAmountLCY_FN(PurchaseLineSave_PT: Record "Purchase Line"): Decimal
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        PurchHeader_LT: Record "Purchase Header";
    begin
        if PurchaseLineSave_PT.Quantity <> 0 then begin
            GetPurchHeader(PurchaseLineSave_PT, PurchHeader_LT);
            if PurchHeader_LT."Currency Code" <> '' then begin
                Currency_LT.Get(PurchHeader_LT."Currency Code");
                exit(Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(PurchaseLineSave_PT.GetDate(), Currency_LT.Code, (PurchaseLineSave_PT."Line Amount" /
                  PurchaseLineSave_PT.Quantity) * PurchaseLineSave_PT."BET FN Canceled Quantity", PurchHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision"))
            end else begin
                Currency_LT.InitRoundingPrecision();
                exit(Round((PurchaseLineSave_PT."Line Amount" / PurchaseLineSave_PT.Quantity) * PurchaseLineSave_PT."BET FN Canceled Quantity",
                  Currency_LT."Amount Rounding Precision"));
            end;
        end else
            exit(0);
    end;

    /// <summary>
    /// UpdCanceledAmountLCY_FN.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure UpdCanceledAmountLCY_FN(var PurchaseLine: Record "Purchase Line"): Decimal
    var
        Currency: Record Currency;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        PurchHeader: Record "Purchase Header";
        CanceledDiscountAmount: Decimal;
        CanceledLineAmount: Decimal;
    begin
        CanceledDiscountAmount := Round(Round(PurchaseLine."BET FN Canceled Quantity" * PurchaseLine."Direct Unit Cost",
                                              Currency."Amount Rounding Precision") *
                                        PurchaseLine."Line Discount %" / 100,
                                        Currency."Amount Rounding Precision");

        CanceledLineAmount := Round(PurchaseLine."BET FN Canceled Quantity" * PurchaseLine."Direct Unit Cost",
                                    Currency."Amount Rounding Precision") -
                              CanceledDiscountAmount;

        GetPurchHeader(PurchaseLine, PurchHeader);
        if PurchHeader."Currency Code" <> '' then begin
            OnUpdCnceledAmtLCYBeforeCurrGet(PurchaseLine, PurchHeader, Currency);
            Currency.Get(PurchHeader."Currency Code");
            PurchaseLine."BET FN Canceled Amount LCY" := Round(CurrencyExchangeRate.ExchangeAmtFCYToLCY(PurchaseLine.GetDate(),
                                                                                                        Currency.Code,
                                                                                                        CanceledLineAmount,
                                                                                                        PurchHeader."Currency Factor"), Currency."Amount Rounding Precision")
        end else
            PurchaseLine."BET FN Canceled Amount LCY" := CanceledLineAmount;

        PurchaseLine."BET FN Canceled Amount" := CanceledLineAmount;
    end;

    /// <summary>
    /// UpdateCanceledAmounts.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    /// <returns></returns>
    procedure UpdateCanceledAmounts(var PurchaseLine: Record "Purchase Line"): Decimal
    var
        Currency: Record Currency;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        PurchaseHeader: Record "Purchase Header";
        CanceledDiscountAmount: Decimal;
        CanceledLineAmount: Decimal;
    begin
        CanceledDiscountAmount := Round(Round(PurchaseLine."BET FN Quantity Canceled" * PurchaseLine."Direct Unit Cost",
                                              Currency."Amount Rounding Precision") *
                                        PurchaseLine."Line Discount %" / 100,
                                        Currency."Amount Rounding Precision");

        CanceledLineAmount := Round(PurchaseLine."BET FN Quantity Canceled" * PurchaseLine."Direct Unit Cost",
                                    Currency."Amount Rounding Precision") -
                              CanceledDiscountAmount;

        GetPurchHeader(PurchaseLine, PurchaseHeader);
        if PurchaseHeader."Currency Code" <> '' then begin
            OnUpdtCnceledAmtLCYBeforeCurrGet(PurchaseLine, PurchaseHeader, Currency);
            Currency.Get(PurchaseHeader."Currency Code");
            PurchaseLine."BET FN Canceled Amount LCY" := Round(CurrencyExchangeRate.ExchangeAmtFCYToLCY(PurchaseLine.GetDate(),
                                                                                                        Currency.Code,
                                                                                                        CanceledLineAmount,
                                                                                                        PurchaseHeader."Currency Factor"), Currency."Amount Rounding Precision")
        end else
            PurchaseLine."BET FN Canceled Amount LCY" := CanceledLineAmount;

        PurchaseLine."BET FN Canceled Amount" := CanceledLineAmount;
    end;

    /// <summary>
    /// InitOutstandingAmount_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    /// <param name="Currency_PT">Record Currency.</param>
    procedure InitOutstandingAmount_FN(var PurchLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header"; Currency_PT: Record Currency)
    var
        AmountExclVAT_L: Decimal;
    begin
        // Calc fn amount fields
        if PurchLine_PT.Quantity = 0 then begin
            PurchLine_PT."BET FN Net Outstanding Amount" := 0;
            PurchLine_PT."BET FN Net Outstanding Amt LCY" := 0;
            PurchLine_PT."BET FN Outstd Gs Sales Amt" := 0;
            PurchLine_PT."BET FN Outstd Gs Sales Amt LCY" := 0;
        end else begin
            if PurchHeader_PT.Status = PurchHeader_PT.Status::Released then
                AmountExclVAT_L := PurchLine_PT.Amount
            else
                AmountExclVAT_L := (PurchLine_PT."Line Amount" - PurchLine_PT."Inv. Discount Amount");
            PurchLine_PT.Validate(
              PurchLine_PT."BET FN Net Outstanding Amount",
              Round(
                AmountExclVAT_L * PurchLine_PT."Outstanding Quantity" / PurchLine_PT.Quantity,
                Currency_PT."Amount Rounding Precision"));

            PurchLine_PT.Validate(
              PurchLine_PT."BET FN Outstd Gs Sales Amt LCY",
              Round(
                PurchLine_PT."BET FN Gross Sales Price LCY" * PurchLine_PT."Outstanding Quantity",
                Currency_PT."Amount Rounding Precision"));
        end;
    end;

    /// <summary>
    /// SkipQtyVerification.
    /// </summary>
    /// <param name="NewRecRef">RecordRef.</param>
    /// <param name="OldRecRef">RecordRef.</param>
    /// <param name="FieldNumber">Integer.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure SkipQtyVerification(NewRecRef: RecordRef; OldRecRef: RecordRef; FieldNumber: Integer; var IsHandled: Boolean)
    var
        PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
    begin
        // Skip qty check in purchase line
        if PurchaseLineFlags_LC.GetFashionWHAllowChangeQty() then
            IsHandled := true;
    end;


    /// <summary>
    /// FillBETFNVendorItemNo.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    [Obsolete('#25694 Pending removal - procedure will be removed in future updates.')]
    procedure FillBETFNVendorItemNo(var PurchaseLine: Record "Purchase Line")
    begin
        // if not PurchaseLine.IsTemporary() then
        //     PurchaseLine.Validate("BET FN Vendor Item No.", PurchaseLine."Vendor Item No.");
    end;

    local procedure GetPurchHeader(var PurchaseLine_PT: Record "Purchase Line"; var PurchHeader_PT: Record "Purchase Header")
    var
        Currency_LT: Record Currency;
        IsHandled: Boolean;
    begin
        OnBeforeGetPurchHeader(PurchaseLine_PT, PurchHeader_PT, Currency_LT, IsHandled);
        if IsHandled then
            exit;

        PurchaseLine_PT.TestField(PurchaseLine_PT."Document No.");
        if (PurchaseLine_PT."Document Type" <> PurchHeader_PT."Document Type") or (PurchaseLine_PT."Document No." <> PurchHeader_PT."No.") then begin
            PurchHeader_PT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
            if PurchHeader_PT."Currency Code" = '' then
                Currency_LT.InitRoundingPrecision()
            else begin
                PurchHeader_PT.TestField("Currency Factor");
                Currency_LT.Get(PurchHeader_PT."Currency Code");
                Currency_LT.TestField("Amount Rounding Precision");
            end;
        end;
    end;

    /// <summary>
    /// SetIsHandledOnOnValidateLineDiscountPercentOnAfterTestStatusOpen.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure SetIsHandledOnOnValidateLineDiscountPercentOnAfterTestStatusOpen(var PurchaseLine_PT: Record "Purchase Line"; var IsHandled: Boolean)
    var
        CurrExchangeRate_LT: Record "Currency Exchange Rate";
        PurchHeader_LT: Record "Purchase Header";
        DiscountAmountPerQty: Decimal;
        OverheadRateFCY: Decimal;
    begin
        if (PurchaseLine_PT."No." = '') and (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) then begin

            DiscountAmountPerQty := 0;
            OverheadRateFCY := 0;
            PurchHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

            if PurchaseLine_PT."VAT Calculation Type" = PurchaseLine_PT."VAT Calculation Type"::"Full VAT" then
                PurchaseLine_PT."Unit Cost" := 0
            else
                if PurchHeader_LT."Prices Including VAT" then
                    PurchaseLine_PT."Unit Cost" :=
                      (PurchaseLine_PT."Direct Unit Cost" - DiscountAmountPerQty) * (1 + PurchaseLine_PT."Indirect Cost %" / 100) / (1 + PurchaseLine_PT."VAT %" / 100) +
                      OverheadRateFCY - PurchaseLine_PT."VAT Difference"
                else
                    PurchaseLine_PT."Unit Cost" :=
                      (PurchaseLine_PT."Direct Unit Cost" - DiscountAmountPerQty) * (1 + PurchaseLine_PT."Indirect Cost %" / 100) +
                      OverheadRateFCY;


            if PurchHeader_LT."Currency Code" <> '' then begin
                PurchHeader_LT.TestField("Currency Factor");
                PurchaseLine_PT."Unit Cost (LCY)" :=
                  CurrExchangeRate_LT.ExchangeAmtFCYToLCY(
                    PurchaseLine_PT.GetDate(), PurchHeader_LT."Currency Code",
                    PurchaseLine_PT."Unit Cost", PurchHeader_LT."Currency Factor");
            end else
                PurchaseLine_PT."Unit Cost (LCY)" := PurchaseLine_PT."Unit Cost";
            IsHandled := true;
        end else
            IsHandled := false;

    end;

    /// <summary>
    /// CalcUnitCostConsignment.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    [Obsolete('#49172 Pending removal - replaced by CalcUnitCostConsignmentEx (will be removed in [CurrentVersion +2 Major Versions])', '28.1')]
    procedure CalcUnitCostConsignment(var PurchaseLine: Record "Purchase Line")
    var
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchaseHeader: Record "Purchase Header";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        UnitCost: Decimal;
    begin
        // [consignment]
        if (PurchaseLine.Type <> PurchaseLine.Type::Item) then
            exit;

        if (PurchaseLine."BET FN Retail Consignment Type" = PurchaseLine."BET FN Retail Consignment Type"::" ") then
            exit;

        PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");

        UnitCost := BETFNConsgtCalcMgtDef.CalcPurchasePriceFromSalesPriceInclVAT(PurchaseLine."Buy-from Vendor No.", '', PurchaseHeader."Posting Date", PurchaseLine."VAT Bus. Posting Group", PurchaseLine."VAT Prod. Posting Group", PurchaseLine."BET FN Gross Sales Price LCY", PurchaseLine."BET FN Gross Sales Price LCY");

        if UnitCost <> 0 then begin
            if PurchaseHeader."Currency Code" <> '' then
                UnitCost := Round(CurrExchRate.ExchangeAmtLCYToFCY(PurchaseHeader."Posting Date", PurchaseHeader."Currency Code", UnitCost,
                  PurchaseHeader."Currency Factor"), Currency."Amount Rounding Precision");
            if PurchaseHeader."Prices Including VAT" then begin
                GeneralLedgerSetup.Get();
                UnitCost := Round(UnitCost * (1 + PurchaseLine."VAT %" / 100), GeneralLedgerSetup."Unit-Amount Rounding Precision");
            end;
            PurchaseLine.Validate("Direct Unit Cost", UnitCost);
        end;
    end;

    /// <summary>
    /// Calculates and applies the consignment direct unit cost for purchase lines with margin.
    /// Returns true if the unit cost was calculated and applied.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <returns>True if the unit cost was updated; otherwise false.</returns>
    procedure CalcUnitCostConsignmentEx(var PurchaseLine: Record "Purchase Line"): Boolean
    var
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        PurchaseHeader: Record "Purchase Header";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        UnitCost: Decimal;
    begin
        // [consignment]
        if (PurchaseLine.Type <> PurchaseLine.Type::Item) then
            exit(false);

        if (PurchaseLine."BET FN Retail Consignment Type" = PurchaseLine."BET FN Retail Consignment Type"::" ") then
            exit(false);

        PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");

        UnitCost := BETFNConsgtCalcMgtDef.CalcPurchasePriceFromSalesPriceInclVAT(PurchaseLine."Buy-from Vendor No.", '', PurchaseHeader."Posting Date", PurchaseLine."VAT Bus. Posting Group", PurchaseLine."VAT Prod. Posting Group", PurchaseLine."BET FN Gross Sales Price LCY", PurchaseLine."BET FN Gross Sales Price LCY");

        if UnitCost = 0 then
            exit(false);

        Currency.Initialize(PurchaseHeader."Currency Code");

        if PurchaseHeader."Currency Code" <> '' then
            UnitCost := Round(CurrExchRate.ExchangeAmtLCYToFCY(PurchaseHeader."Posting Date", PurchaseHeader."Currency Code", UnitCost, PurchaseHeader."Currency Factor"), Currency."Amount Rounding Precision");

        if PurchaseHeader."Prices Including VAT" then
            UnitCost := Round(UnitCost * (1 + PurchaseLine."VAT %" / 100), Currency."Amount Rounding Precision");

        PurchaseLine.Validate("Direct Unit Cost", UnitCost);

        exit(true);
    end;

    /// <summary>
    /// CalcSalesPriceForDefCalculation.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure CalcSalesPriceForDefCalculation(var PurchaseLine_PT: Record "Purchase Line")
    var
        ItemCat_LT: Record "Item Category";

    begin
        if (PurchaseLine_PT."Unit Cost (LCY)" > 0) and
        (PurchaseLine_PT."No." = '') and
        (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) and
        (PurchaseLine_PT."Item Category Code" <> '') and
        (ItemCat_LT.Get(PurchaseLine_PT."Item Category Code")) then
            PurchaseLine_PT.Validate("BET FN Gross Sales Price LCY", Round(PurchaseLine_PT."Unit Cost (LCY)" * ((1 + ItemCat_LT."BET FN Def Calculation Pctg" / 100))));

    end;

    /// <summary>
    /// ChangeInboundWhseHandlingTime.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine">VAR Record "Purchase Line".</param>
    procedure ChangeInboundWhseHandlingTime(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line")
    var
        Location: Record Location;
        TargetLocation: Record Location;
    begin
        if (PurchaseLine."Location Code" <> '') and
            Location.Get(PurchaseLine."Location Code") and
            Location."BET FN Advice Location" and
            TargetLocation.Get(Location."BET FN Advice Def Target Loc") then
            PurchaseLine."Inbound Whse. Handling Time" := TargetLocation."Inbound Whse. Handling Time";
    end;

    /// <summary>
    /// BETFNCancelSelectedLines.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="IsCancel">Boolean.</param>
    procedure BETFNCancelSelectedLines(var PurchaseLine: Record "Purchase Line"; IsCancel: Boolean)
    var
        BETFNCancelReason: Record "BET FN Cancel Reason";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine2: Record "Purchase Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
        ActivatingCancelQst: Label 'Activating Cancel for %1 line(s). Continue?', Comment = '%1';
        CancelledTxt: Label 'Canceled...';
        DeactivatingCancelQst: Label 'Deactivating Cancel for %1 line(s). Continue?', Comment = '%1';
        PurchaseLineCount: Integer;
        IsHandled: Boolean;
    begin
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
                if BETFNFeatureKeyMig.IsCancelEntryEnabled() then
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

                if BETFNFeatureKeyMig.IsCancelEntryEnabled() then
                    PurchaseLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;

                if IsCancel then begin
                    PurchaseLine2.Validate("BET FN Canceled", true);
                    if not BETFNFeatureKeyMig.IsCancelEntryEnabled() then
                        if PurchaseLine2."BET FN Canceled Quantity" > 0 then
                            PurchaseLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;
                end else begin
                    PurchaseLine2.Validate("BET FN Canceled", false);
                    PurchaseLine2."BET FN Cancel Reason Code" := '';
                end;

                PurchaseLine2.Modify();
            until PurchaseLine.Next() = 0;
            BETFNDialogMgt.CloseDialog();

            IsHandled := false;
            OnBeforeFinishComponentProviding(PurchaseHeader, PurchaseLine, IsHandled);
            if not IsHandled then
                BETFNPurchaseComponentMgt.FinishComponentProviding(PurchaseHeader, false);

            BETFNOnAfterCancelSelectedLines(PurchaseHeader);
        end;
    end;


    /// <summary>
    /// Copy of CopyFromItem_FN(PurchaseLine, Item);
    /// because of recursion in CopyFromItem_FN from call GetSingleFashionAttributes_FN
    /// </summary>
    /// <param name="PurchaseLine"></param>
    /// <param name="xPurchaseLine"></param>
    internal procedure OnAfterValidateVendorItemNo(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line")
    var
        Item: Record Item;
        PurchaseHeader: Record "Purchase Header";
    begin
        if not GuiAllowed() then
            exit;

        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        if PurchaseLine."No." <> '' then
            exit;

        if (xPurchaseLine."Vendor Item No." = PurchaseLine."Vendor Item No.") then
            exit;

        if (PurchaseLine."Vendor Item No." = '') then
            exit;

        PurchaseHeader := PurchaseLine.GetPurchHeader();
        PurchaseLine.InitHeaderDefaults(PurchaseHeader, PurchaseLine);

        Item.Reset();
        Item.SetRange("Vendor Item No.", PurchaseLine."Vendor Item No.");
        if Item.FindSet() and (Item.Next() = 0) then begin
            PurchaseLine."No." := Item."No.";
            PurchaseLine."BET FN Season Type" := Item."BET FN Season Type";
            PurchaseLine."Vendor Item No." := Item."Vendor Item No.";
            PurchaseLine."BET FN Label Type" := Item."BET FN Label Type";
            PurchaseLine."BET FN Season" := Item."BET FN Season";
            PurchaseLine."BET FN Brand" := Item."BET FN Brand";
            PurchaseLine."BET FN Division" := Item."BET FN Division";
            PurchaseLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
            PurchaseLine."BET FN Sales Zone" := Item."BET FN Sales Zone";
            PurchaseLine.Validate("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
            PurchaseLine."BET FN No 2" := Item."No. 2";

            PurchaseLine."BET FN FDim1" := Item."BET FN FDim1";
            PurchaseLine."BET FN FDim2" := Item."BET FN FDim2";
            PurchaseLine."BET FN FDim3" := Item."BET FN FDim3";
            PurchaseLine."BET FN FDim4" := Item."BET FN FDim4";
            PurchaseLine."BET FN FDim5" := Item."BET FN FDim5";
            PurchaseLine."BET FN FDim6" := Item."BET FN FDim6";
            PurchaseLine."BET FN FDim7" := Item."BET FN FDim7";
            PurchaseLine."BET FN FDim8" := Item."BET FN FDim8";
            PurchaseLine."BET FN FDim9" := Item."BET FN FDim9";
            PurchaseLine."BET FN FDim10" := Item."BET FN FDim10";

            if Item."BET FN Label Price LCY" <> 0 then
                PurchaseLine."BET FN Label Price LCY" := Item."BET FN Label Price LCY"
            else
                PurchaseLine."BET FN Label Price LCY" := Item."Unit Price";

            if (PurchaseLine."Document Type" = PurchaseLine."Document Type"::Order) or (PurchaseLine."Document Type" = PurchaseLine."Document Type"::"Return Order") then begin
                Item.TestField("BET FN Purchase Type", PurchaseLine."BET FN Purchase Type");
                PurchaseLine."BET FN Purchase Type" := Item."BET FN Purchase Type";
            end;
        end;
    end;

    procedure CheckShouldErrorForFindDescription(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line"; var ShouldErrorForFindDescription: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        if not BETFNFashionSetup.Get() then
            exit;

        if BETFNFashionSetup."Create Item f. Vendor Item No." and (PurchaseLine."No." = '') then
            ShouldErrorForFindDescription := false;
    end;

    /// <summary>
    /// CalcLeadTime_FN.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="FieldNo_P">Integer.</param>
    procedure CalcLeadTime_FN(var PurchaseLine: Record "Purchase Line"; FieldNo_P: Integer)
    var
        IsHandled: Boolean;
        LeadTimeCalc_L: Text;
    begin
        IsHandled := false;
        OnCalcLeadTimeFN_OnBeforeCalcLeadTimeFN(PurchaseLine, FieldNo_P, IsHandled);
        if IsHandled then
            exit;

        case FieldNo_P of
            PurchaseLine.FieldNo(PurchaseLine."Expected Receipt Date"):
                if Format(PurchaseLine."Lead Time Calculation") <> '' then
                    PurchaseLine.Validate(
                        PurchaseLine."BET FN Shipment Date Ex Work",
                        CalcDate('-' + Format(PurchaseLine."Lead Time Calculation"), PurchaseLine."Expected Receipt Date"))
                else
                    if (PurchaseLine."BET FN Shipment Date Ex Work" = 0D) or
                       (PurchaseLine."Expected Receipt Date" < PurchaseLine."BET FN Shipment Date Ex Work")
                    then
                        PurchaseLine.Validate(
                            PurchaseLine."BET FN Shipment Date Ex Work",
                            PurchaseLine."Expected Receipt Date");

            PurchaseLine.FieldNo(PurchaseLine."Lead Time Calculation"),
            PurchaseLine.FieldNo(PurchaseLine."BET FN Shipment Date Ex Work"):
                if Format(PurchaseLine."Lead Time Calculation") <> '' then begin
                    if PurchaseLine."BET FN Shipment Date Ex Work" <> 0D then begin
                        OnCalcLeadTimeFN_OnBeforeValidateExpectedReceiptDate(PurchaseLine, FieldNo_P, IsHandled);
                        if not IsHandled then
                            PurchaseLine.Validate(
                                PurchaseLine."Expected Receipt Date",
                                CalcDate(PurchaseLine."Lead Time Calculation", PurchaseLine."BET FN Shipment Date Ex Work"));
                    end;

                    if (PurchaseLine."BET FN Shipment Date Ex Work" = 0D) and
                       (PurchaseLine."Expected Receipt Date" <> 0D)
                    then begin
                        LeadTimeCalc_L := '-' + Format(PurchaseLine."Lead Time Calculation");
                        PurchaseLine.Validate(
                            PurchaseLine."BET FN Shipment Date Ex Work",
                            CalcDate(LeadTimeCalc_L, PurchaseLine."Expected Receipt Date"));
                    end;
                end else
                    if (PurchaseLine."BET FN Shipment Date Ex Work" > PurchaseLine."Expected Receipt Date") or
                       (PurchaseLine."Expected Receipt Date" = 0D)
                    then
                        PurchaseLine.Validate(
                            PurchaseLine."Expected Receipt Date",
                            PurchaseLine."BET FN Shipment Date Ex Work");
        end;
    end;

    /// <summary>
    /// OnAfterValidateExpectedReceiptDate_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateExpectedReceiptDate_FN(var PurchaseLine_PT: Record "Purchase Line"; var xPurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    begin
        if (CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Expected Receipt Date")) and
        (PurchaseLine_PT."Expected Receipt Date" <> 0D) and (Format(PurchaseLine_PT."Lead Time Calculation") <> '')
        then
            CalcLeadTime_FN(PurchaseLine_PT, PurchaseLine_PT.FieldNo(PurchaseLine_PT."Expected Receipt Date"));
    end;
    /// <summary>
    /// OnAfterValidateLeadTimeCalculation_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateLeadTimeCalculation_FN(var PurchaseLine_PT: Record "Purchase Line"; var xPurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    begin
        if (CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Lead Time Calculation")) and (Format(PurchaseLine_PT."Lead Time Calculation") <> '') then
            CalcLeadTime_FN(PurchaseLine_PT, PurchaseLine_PT.FieldNo(PurchaseLine_PT."Lead Time Calculation"));
    end;

    procedure CheckCreateItemVisibility(var CreateItemVisible: Boolean)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        if FashionSetup.Get() then
            CreateItemVisible := FashionSetup."Create Item f. Vendor Item No."
        else
            CreateItemVisible := false;
    end;

    internal procedure SyncDirectUnitCostForLotLines(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line")
    var
        PurchaseLine2: Record "Purchase Line";
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        if PurchaseLine."BET FN Lot Code" = '' then
            exit
        else
            if PurchaseLine."Direct Unit Cost" = xPurchaseLine."Direct Unit Cost" then
                exit;

        FashionSetup.Get();
        if not FashionSetup."Sync Price for Lot Lines" then
            exit;

        // Set Prices in other Lot Lines
        PurchaseLine2.Reset();
        PurchaseLine2.SetRange("Document Type", PurchaseLine."Document Type");
        PurchaseLine2.SetRange("Document No.", PurchaseLine."Document No.");
        PurchaseLine2.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine2.SetRange("No.", PurchaseLine."No.");
        PurchaseLine2.SetRange("BET FN Lot Code", PurchaseLine."BET FN Lot Code");
        PurchaseLine2.SetFilter("Line No.", '<>%1', PurchaseLine."Line No.");
        if PurchaseLine2.FindSet(true) then begin
            PurchaseLine2.ModifyAll("Direct Unit Cost", PurchaseLine."Direct Unit Cost");
            PurchaseLine2.ModifyAll("Unit Cost (LCY)", PurchaseLine."Unit Cost (LCY)");
            PurchaseLine2.ModifyAll("BET FN Gross Sales Profit Pctg", PurchaseLine."BET FN Gross Sales Profit Pctg");
        end;
    end;

    procedure SetVendorColourVisible(VendorNo: Code[20]; var BETFNShowVendorColours: Boolean)
    var
        Vendor: Record Vendor;
    begin
        Vendor.SetLoadFields("BET FN Use Vendor Colours");

        if Vendor.Get(VendorNo) then
            BETFNShowVendorColours := Vendor."BET FN Use Vendor Colours";
    end;

    procedure ValidateIdentNosType_FN(var PurchaseLine: Record "Purchase Line")
    var
        Item: Record Item;
        ItemCategory: Record "Item Category";
    begin
        if (PurchaseLine.Type = PurchaseLine.Type::Item) then
            if (PurchaseLine."No." <> '') then begin
                GetItem_BETFN(Item, PurchaseLine."No.");
                PurchaseLine.TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
            end else
                if PurchaseLine."Item Category Code" <> '' then begin
                    ItemCategory.Get(PurchaseLine."Item Category Code");
                    PurchaseLine.TestField("BET FN Ident Nos Type Enum", ItemCategory."BET FN Def Ident Nos Type Enum");
                end;
    end;

    procedure GetItem_BETFN(var Item: Record Item; ItemNo: Code[20])
    begin
        if ItemNo <> '' then
            Item.Get(ItemNo);
    end;

    procedure GetPurchHeader_BETFN(var PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line")
    begin

        PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
    end;

    procedure ValidateComponentPriceLCY_FN(var PurchaseLine: Record "Purchase Line")
    var
        Item: Record Item;
    begin
        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine.TestField("No.");

        Item.Get(PurchaseLine."No.");
        PurchaseLine.Validate("Overhead Rate", Item."Overhead Rate" + PurchaseLine."BET FN Component Price LCY");
    end;

    procedure UpdateComponentProvidingDate_FN(var PurchaseLine: Record "Purchase Line")
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
    begin

        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseLine."Document Type");
        BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseLine."Document No.");
        BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchaseLine."Line No.");
        if not BETFNPurchaseComponentLine.IsEmpty() then
            BETFNPurchaseComponentLine.ModifyAll("Providing Date", PurchaseLine."BET FN Component Providing D");
    end;

    procedure LookupNo2_FN(var PurchaseLine: Record "Purchase Line")
    var
        Item: Record Item;
    begin
        Item.Reset();
        if (PurchaseLine.Type = PurchaseLine.Type::Item) and (PurchaseLine."No." <> '') then
            Item.Get(PurchaseLine."No.");
        if Page.RunModal(0, Item) = Action::LookupOK then begin
            PurchaseLine.Validate("BET FN No 2", Item."No. 2");
            PurchaseLine.UpdateDirectUnitCost(PurchaseLine.FieldNo("BET FN No 2"));
        end;
    end;

    procedure ValidateNo2_FN(var PurchaseLine: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if PurchaseLine."BET FN No 2" <> '' then begin
            Item.Reset();
            Item.SetCurrentKey("No. 2");
            Item.SetRange("No. 2", PurchaseLine."BET FN No 2");
            if Item.Find('-') and (Item.Next() = 0) then begin
                PurchaseLine.Validate("No.", Item."No.");
                PurchaseLine.UpdateDirectUnitCost(PurchaseLine.FieldNo("BET FN No 2"));

                if CurrFieldNo = PurchaseLine.FieldNo("BET FN No 2") then
                    GetSingleFashionAttributes_FN(PurchaseLine);

            end else
                Error(NoIsNotUniqueErr);
        end;
    end;

    procedure UpdateVendorColourDescription_FN(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line")
    var
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        Vendor: Record Vendor;
    begin
        if (PurchaseLine."Document Type" <> PurchaseLine."Document Type"::Order)
          or (PurchaseLine.Type <> PurchaseLine.Type::Item)
          or (not CheckItemExists_FN(PurchaseLine))
        then
            exit;

        if PurchaseLine."BET FN Vendor Colour Desc" <> xPurchaseLine."BET FN Vendor Colour Desc" then begin
            Vendor.Get(PurchaseLine."Buy-from Vendor No.");
            if Vendor."BET FN Unified Vend Colour Lt" then
                if BETFNVendorColour.Get(PurchaseLine."Buy-from Vendor No.", PurchaseLine."BET FN Vendor Colour Code") then begin
                    BETFNVendorColour."Vendor Colour Description 2" := PurchaseLine."BET FN Vendor Colour Desc";
                    BETFNVendorColour.Modify();
                end;
            if BETFNVendorColoursAssigned.Get(PurchaseLine."No.", PurchaseLine."BET FN Colour", PurchaseLine."Buy-from Vendor No.", PurchaseLine."BET FN Vendor Colour Code") then begin
                BETFNVendorColoursAssigned."Vendor Colour Description" := PurchaseLine."BET FN Vendor Colour Desc";
                BETFNVendorColoursAssigned.Modify();
            end;
        end;
    end;

    procedure LookupSizeCode_FN(var PurchaseLine: Record "Purchase Line")
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
    begin
        Vendor.Get(PurchaseLine."Buy-from Vendor No.");
        if Vendor."BET FN Purch Only Allowd Vrnts" then begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
            ItemVariant.SetRange("Item No.", PurchaseLine."No.");
            ItemVariant.SetRange("BET FN Size Run", PurchaseLine."BET FN Size Run");
            ItemVariant.SetRange("BET FN Colour", PurchaseLine."BET FN Colour");

            if PurchaseLine.Type = PurchaseLine.Type::Item then
                if Page.RunModal(Page::"Item Variants", ItemVariant) = Action::LookupOK then
                    PurchaseLine.Validate("BET FN Size", ItemVariant."BET FN Size");
        end else
            if PurchaseLine."BET FN Size Run" <> '' then begin
                BETFNSizesAssigned.Reset();
                BETFNSizesAssigned.SetRange("Size Run", PurchaseLine."BET FN Size Run");

                if Page.RunModal(Page::"BET FN Sizes Assigned", BETFNSizesAssigned) = Action::LookupOK then
                    PurchaseLine.Validate("BET FN Size", BETFNSizesAssigned.Size);
            end;
    end;

    procedure ValidateStatisticColourCode_FN(var PurchaseLine: Record "Purchase Line")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNStatisticColour: Record "BET FN Statistic Colour";
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Source for Colour Description" = BETFNFashionSetup."Source for Colour Description"::"Statistic Colour" then
            if PurchaseLine."BET FN Statistic Colour Code" <> '' then begin
                BETFNStatisticColour.Get(PurchaseLine."BET FN Statistic Colour Code");
                PurchaseLine."BET FN Colour Description" := BETFNStatisticColour.Description;
            end else
                PurchaseLine."BET FN Colour Description" := '';
    end;

    procedure UpdateColourDescription_FN(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        if (PurchaseLine."Document Type" <> PurchaseLine."Document Type"::Order)
          or (PurchaseLine.Type <> PurchaseLine.Type::Item)
          or (not CheckItemExists_FN(PurchaseLine))
        then
            exit;

        if PurchaseLine."BET FN Colour Description" <> xPurchaseLine."BET FN Colour Description" then
            if BETFNColoursAssigned.Get(PurchaseLine."No.", PurchaseLine."BET FN Colour") then begin
                BETFNColoursAssigned."Colour Description" := PurchaseLine."BET FN Colour Description";
                BETFNColoursAssigned.Modify();
            end;
    end;

    procedure ValidateGTINCode_FN(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line")
    var
        ItemReference: Record "Item Reference";
        PurchaseLine_LT: Record "Purchase Line";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
    begin
        // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
        BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Purchase Line", xPurchaseLine, PurchaseLine, PurchaseLine.FieldNo("BET FN GTIN Code"));

        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        if (PurchaseLine."BET FN GTIN Code" <> '') and (PurchaseLine."BET FN GTIN Code" <> xPurchaseLine."BET FN GTIN Code") then begin
            BETFNFashionCheckMgt.CheckGTINCode(PurchaseLine."BET FN GTIN Code", true);

            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", PurchaseLine."BET FN GTIN Code");
            ItemReference.FindFirst();  // must exist

            case ItemReference."Reference Type" of
                "Item Reference Type"::"BET FN GTIN":
                    begin
                        PurchaseLine_LT := PurchaseLine;
                        PurchaseLine.Validate("No.", ItemReference."Item No.");
                        PurchaseLine.Validate("Variant Code", ItemReference."Variant Code");
                        PurchaseLine.UpdateDirectUnitCost(PurchaseLine.FieldNo("BET FN GTIN Code"));
                        PurchaseLine."BET FN GTIN Code" := PurchaseLine_LT."BET FN GTIN Code";

                    end;

                "Item Reference Type"::"BET FN Lot GTIN":
                    begin
                        PurchaseLine.Validate("No.", ItemReference."Item No.");
                        PurchaseLine.Validate("BET FN Lot Code", CopyStr(ItemReference."Reference Type No.", 1, 10));
                    end;
            end;
        end;
    end;

    procedure ValidateGrossSalesPriceLCY_FN(var PurchaseLine: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        VATPostingSetup: Record "VAT Posting Setup";
        CanNotBeNegativeErr: Label '%1 can not be negative.', Comment = '%1';
    begin
        if PurchaseLine."BET FN Gross Sales Price LCY" < 0 then
            Error(CanNotBeNegativeErr, PurchaseLine.FieldCaption("BET FN Gross Sales Price LCY"));
        if PurchaseLine.Type = PurchaseLine.Type::Item then begin
            if CurrFieldNo <> PurchaseLine.FieldNo("Direct Unit Cost") then
                CalcUnitCostConsignmentEx(PurchaseLine);

            if VATPostingSetup.Get(PurchaseLine."VAT Bus. Posting Group", PurchaseLine."VAT Prod. Posting Group") then begin
                if VATPostingSetup."VAT Calculation Type" = VATPostingSetup."VAT Calculation Type"::"Normal VAT" then
                    PurchaseLine."Unit Price (LCY)" := Round(PurchaseLine."BET FN Gross Sales Price LCY" / (1 + VATPostingSetup."VAT %" / 100), 0.00001);
                PurchaseLine.UpdateAmounts();
                if PurchaseLine.Type = PurchaseLine.Type::Item then
                    CalculateProfit_FN(PurchaseLine);
                PurchaseLine."BET FN Label Price LCY" := PurchaseLine."BET FN Gross Sales Price LCY";
            end;
        end;
    end;

    [Obsolete('#34214 Pending removal - Combined InitRecord_FN + InitHeaderDefaults_FN')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterInitRecord_FN(var PurchaseLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitHeaderDefaults_FN(var PurchLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterVerifyFashionAttributes_FN(var PurchaseLine: Record "Purchase Line"; CalledByFieldNo_P: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckLotCode_FN(PurchaseLine: Record "Purchase Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeVerifyFashionAttributes_FN(var PurchaseLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeVerifyFnAttrTestFieldVariantPurchBlocked(var PurchaseLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; ItemVariant_LT: Record "Item Variant"; Vendor_LT: Record Vendor; CalledByFieldNo: Integer; var ItemVariantTestFieldPurchBlockedIsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnAfterCancelSelectedLines(PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchHeader(var PurchaseLine_PT: Record "Purchase Line"; var PurchHeader_PT: Record "Purchase Header"; var Currency: Record Currency; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillOriginalQuantity(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillOriginalQuantityFromHeader(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpdCnceledAmtLCYBeforeCurrGet(var PurchaseLine: Record "Purchase Line"; var PurchHeader: Record "Purchase Header"; var Currency: Record Currency)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcLeadTimeFN_OnBeforeCalcLeadTimeFN(var PurchaseLine: Record "Purchase Line"; FieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcLeadTimeFN_OnBeforeValidateExpectedReceiptDate(var PurchaseLine: Record "Purchase Line"; FieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishComponentProviding(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpdtCnceledAmtLCYBeforeCurrGet(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; var Currency: Record Currency)
    begin
    end;
}