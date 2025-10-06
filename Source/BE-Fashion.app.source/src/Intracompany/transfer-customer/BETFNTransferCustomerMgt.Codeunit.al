/// <summary>
/// [transfer-customer]
/// Modules: 
/// </summary>
codeunit 5232621 "BET FN Transfer Customer Mgt"
{
    Access = Public;
    Permissions = tabledata "Item" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Source Code Setup" = r,
                      tabledata "Value Entry" = r;

    /// <summary>
    /// Clears the Buffer in the single instance codeunit that ist used to store global values from cod80.
    /// </summary>
    /// <param name="SalesHeader"></param>
    procedure ClearBuffer(SalesHeader: Record "Sales Header")
    var
        TransferCustomerBuffer_LC: Codeunit "BET FN Transfer Customer Buf";
    begin
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        TransferCustomerBuffer_LC.ClearBuffer();
    end;

    /// <summary>
    /// Post transfer between the current location and the transfer customer locaton code.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="SalesLine"></param>
    /// <param name="QtyToBeShipped"></param>
    /// <param name="QtyToBeShippedBase"></param>
    /// <param name="QtyToBeInvoiced"></param>
    /// <param name="QtyToBeInvoicedBase"></param>
    /// <param name="ItemLedgShptEntryNo"></param>
    /// <param name="ItemChargeNo"></param>
    /// <param name="TrackingSpecification"></param>
    /// <param name="IsATO"></param>
    /// <param name="CommitIsSuppressed"></param>
    /// <param name="IsHandled"></param>

    [Obsolete('#33565 Resolve warnings. Method will be replaced by "PostTransferProcess"', '24.4')]
    procedure PostTransfer(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var QtyToBeShipped: Decimal; var QtyToBeShippedBase: Decimal; var QtyToBeInvoiced: Decimal; var QtyToBeInvoicedBase: Decimal; var ItemLedgShptEntryNo: Integer; var ItemChargeNo: Code[20]; var TrackingSpecification: Record "Tracking Specification"; var IsATO: Boolean; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    var
        Location_LT: Record Location;
    begin
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        IsHandled := true;

        SalesHeader.TestField("BET FN Transfer Cust Loc Code");
        Location_LT.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        if Location_LT."BET FN Trans With Inv Cr Memo" then
            // Innercompany transfer
            PostTransferAsInvoiceProcess(SalesHeader, SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase)
        else
            PostItemJnlLineForTransfer(SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, ItemLedgShptEntryNo, ItemChargeNo, TrackingSpecification, SalesHeader, IsATO);
    end;

    procedure PostTransferProcess(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; ItemLedgShptEntryNo: Integer; ItemChargeNo: Code[20]; var TrackingSpecification: Record "Tracking Specification"; var IsATO: Boolean; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    var
        Location_LT: Record Location;
    begin
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        IsHandled := true;

        SalesHeader.TestField("BET FN Transfer Cust Loc Code");
        Location_LT.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        if Location_LT."BET FN Trans With Inv Cr Memo" then
            // Innercompany transfer
            PostTransferAsInvoiceProcess(SalesHeader, SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase)
        else
            PostItemJnlLineForTransfer(SalesLine, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, ItemLedgShptEntryNo, ItemChargeNo, TrackingSpecification, SalesHeader, IsATO);
    end;

    procedure PostItemJnlLineForTransfer(var TransLine3: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; ItemLedgShptEntryNo: Integer; ItemChargeNo: Code[20]; TrackingSpecification: Record "Tracking Specification"; var SalesHeader: Record "Sales Header"; var IsATO: Boolean): Integer
    var
        FashionItem_LT: Record Item;
        Item_LT: Record Item;
        ItemJnlLine_LT: Record "Item Journal Line";
        Location_LT: Record Location;
        NewLocation_LT: Record Location;
        SourceCodeSetup_LT: Record "Source Code Setup";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        PostTransfer_L: Boolean;
        SrcCode_L: Code[10];
        DecimalBuffer_L: Decimal;
        Inventory_L: Decimal;
        QtyNotValidErr: Label 'Quantity invalid.';
    begin
        DecimalBuffer_L := 0;
        PostTransfer_L := true;
        if TransLine3."Document Type" = TransLine3."Document Type"::"Return Order" then begin
            if (QtyToBeShipped <> QtyToBeShippedBase) or (QtyToBeShipped = 0) or (QtyToBeInvoiced <> QtyToBeInvoicedBase) or
                (QtyToBeInvoiced <> QtyToBeShipped)
            then
                Error(QtyNotValidErr);

            Item_LT.Get(TransLine3."No.");

            // Get inventory of item to calculate the quantity that can be shipped from the transfer customer location code
            Inventory_L := GetInventory(TransLine3, SalesHeader);
            if Inventory_L > 0 then
                DecimalBuffer_L := QtyToBeShipped - Inventory_L
            else
                DecimalBuffer_L := QtyToBeShipped;

            if DecimalBuffer_L > 0 then begin
                if QtyToBeShipped <> 0 then
                    QtyToBeShipped := QtyToBeShipped - DecimalBuffer_L;
                if QtyToBeShippedBase <> 0 then
                    QtyToBeShippedBase := QtyToBeShippedBase - DecimalBuffer_L;
                if QtyToBeInvoiced <> 0 then
                    QtyToBeInvoiced := QtyToBeInvoiced - DecimalBuffer_L;
                if QtyToBeShipped <> 0 then
                    QtyToBeInvoicedBase := QtyToBeInvoicedBase - DecimalBuffer_L;
            end;

            if QtyToBeShipped = 0 then
                PostTransfer_L := false;
        end;

        SourceCodeSetup_LT.Get();
        SrcCode_L := SourceCodeSetup_LT.Sales;

        ItemJnlLine_LT.Init();
        ItemJnlLine_LT."Posting Date" := SalesHeader."Posting Date";
        ;
        ItemJnlLine_LT."Document Date" := SalesHeader."Document Date";

        ItemJnlLine_LT."Order Type" := ItemJnlLine_LT."Order Type"::Transfer;
        ItemJnlLine_LT."Order No." := SalesHeader."No.";

        ItemJnlLine_LT."External Document No." := SalesHeader."External Document No.";
        ItemJnlLine_LT."Entry Type" := ItemJnlLine_LT."Entry Type"::Transfer;

        ItemJnlLine_LT.Validate("Item No.", TransLine3."No.");
        ItemJnlLine_LT.Validate("Variant Code", TransLine3."Variant Code");

        ItemJnlLine_LT."BET FN Warehouse Source Type" := Database::"Sales Line";
        ItemJnlLine_LT."BET FN Warehouse Source Subt" := TransLine3."Document Type".AsInteger();
        ItemJnlLine_LT."BET FN Warehouse Source No" := TransLine3."Document No.";
        ItemJnlLine_LT."BET FN Warehouse Source Ln No" := TransLine3."Line No.";
        ItemJnlLine_LT."BET FN Warehouse Src Subl No" := 0;

        case TransLine3."Document Type" of
            TransLine3."Document Type"::Order:
                ItemJnlLine_LT."BET FN Warehouse Source Doc" := ItemJnlLine_LT."BET FN Warehouse Source Doc"::"S. Order";
            TransLine3."Document Type"::Invoice:
                ItemJnlLine_LT."BET FN Warehouse Source Doc" := ItemJnlLine_LT."BET FN Warehouse Source Doc"::"S. Invoice";
            TransLine3."Document Type"::"Credit Memo":
                ItemJnlLine_LT."BET FN Warehouse Source Doc" := ItemJnlLine_LT."BET FN Warehouse Source Doc"::"S. Credit Memo";
            TransLine3."Document Type"::"Return Order":
                ItemJnlLine_LT."BET FN Warehouse Source Doc" := ItemJnlLine_LT."BET FN Warehouse Source Doc"::"S. Return Order";
        end;

        ItemJnlLine_LT.Description := TransLine3.Description;
        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    ItemJnlLine_LT."Document No." := SalesHeader."Shipping No.";
                    ItemJnlLine_LT."Location Code" := TransLine3."Location Code";
                    ItemJnlLine_LT."New Location Code" := SalesHeader."BET FN Transfer Cust Loc Code";
                end;
            SalesHeader."Document Type"::"Return Order":
                begin
                    ItemJnlLine_LT."Document No." := SalesHeader."Return Receipt No.";
                    ItemJnlLine_LT."Location Code" := SalesHeader."BET FN Transfer Cust Loc Code";
                    ItemJnlLine_LT."New Location Code" := TransLine3."Location Code";
                end;
        end;
        // ist unwarscheinlich, dennoch
        ItemJnlLine_LT."BET FN Is Intercompany Sale" := SalesHeader."Sell-to IC Partner Code" <> '';

        ItemJnlLine_LT."Shortcut Dimension 1 Code" := TransLine3."Shortcut Dimension 1 Code";
        ItemJnlLine_LT."Shortcut Dimension 2 Code" := TransLine3."Shortcut Dimension 2 Code";
        ItemJnlLine_LT."Dimension Set ID" := TransLine3."Dimension Set ID";
        ItemJnlLine_LT."New Shortcut Dimension 1 Code" := TransLine3."Shortcut Dimension 1 Code";
        ItemJnlLine_LT."New Shortcut Dimension 2 Code" := TransLine3."Shortcut Dimension 2 Code";
        ItemJnlLine_LT."New Dimension Set ID" := TransLine3."Dimension Set ID";

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    NewLocation_LT.Get(ItemJnlLine_LT."New Location Code");
                    if (NewLocation_LT."BET FN Global Dim 1 Code" <> ItemJnlLine_LT."New Shortcut Dimension 1 Code") or
                      (NewLocation_LT."BET FN Global Dim 2 Code" <> ItemJnlLine_LT."New Shortcut Dimension 2 Code") then
                        CreateNewTransferDim_FN(
                          ItemJnlLine_LT,
                          true,
                          Database::Location, ItemJnlLine_LT."New Location Code",
                          Database::Item, ItemJnlLine_LT."Item No.",
                          Database::"Salesperson/Purchaser", ItemJnlLine_LT."Salespers./Purch. Code",
                          Database::"Work Center", ItemJnlLine_LT."Work Center No.");
                end;
            SalesHeader."Document Type"::"Return Order":
                begin
                    Location_LT.Get(ItemJnlLine_LT."Location Code");
                    if (Location_LT."BET FN Global Dim 1 Code" <> ItemJnlLine_LT."Shortcut Dimension 1 Code") or
                      (Location_LT."BET FN Global Dim 2 Code" <> ItemJnlLine_LT."Shortcut Dimension 2 Code") then
                        CreateNewTransferDim_FN(
                          ItemJnlLine_LT,
                          false,
                          Database::Location, ItemJnlLine_LT."Location Code",
                          Database::Item, ItemJnlLine_LT."Item No.",
                          Database::"Salesperson/Purchaser", ItemJnlLine_LT."Salespers./Purch. Code",
                          Database::"Work Center", ItemJnlLine_LT."Work Center No.");
                end;
        end;

        ItemJnlLine_LT."Source Code" := SrcCode_L;
        ItemJnlLine_LT."Gen. Prod. Posting Group" := TransLine3."Gen. Prod. Posting Group";
        ItemJnlLine_LT."Inventory Posting Group" := TransLine3."Posting Group";
        ItemJnlLine_LT."Gen. Bus. Posting Group" := TransLine3."Gen. Bus. Posting Group";
        ItemJnlLine_LT."Unit of Measure Code" := TransLine3."Unit of Measure Code";
        ItemJnlLine_LT."Qty. per Unit of Measure" := TransLine3."Qty. per Unit of Measure";

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                ItemJnlLine_LT."Bin Code" := TransLine3."Bin Code";
            SalesHeader."Document Type"::"Return Order":
                ItemJnlLine_LT."New Bin Code" := TransLine3."Bin Code";
        end;

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    ItemJnlLine_LT.Quantity := -QtyToBeShipped;
                    ItemJnlLine_LT."Invoiced Quantity" := -QtyToBeInvoiced;
                    ItemJnlLine_LT."Quantity (Base)" := -QtyToBeShippedBase;
                    ItemJnlLine_LT."Invoiced Qty. (Base)" := -QtyToBeInvoicedBase;
                end;
            SalesHeader."Document Type"::"Return Order":
                begin
                    ItemJnlLine_LT.Quantity := QtyToBeShipped;
                    ItemJnlLine_LT."Invoiced Quantity" := QtyToBeInvoiced;
                    ItemJnlLine_LT."Quantity (Base)" := QtyToBeShippedBase;
                    ItemJnlLine_LT."Invoiced Qty. (Base)" := QtyToBeInvoicedBase;
                end;
        end;

        ItemJnlLine_LT.Validate(Quantity);

        FashionItem_LT.Get(TransLine3."No.");
        ItemJnlLine_LT."BET FN Label Type" := FashionItem_LT."BET FN Label Type";
        ItemJnlLine_LT."BET FN Vendor No" := FashionItem_LT."Vendor No.";
        ItemJnlLine_LT."BET FN Vendor Item No 50" := FashionItem_LT."Vendor Item No.";
        ItemJnlLine_LT."Item Category Code" := TransLine3."Item Category Code";
        ItemJnlLine_LT."BET FN Season" := FashionItem_LT."BET FN Season";
        ItemJnlLine_LT."BET FN Colour" := TransLine3."BET FN Colour";
        ItemJnlLine_LT."BET FN Size Run" := TransLine3."BET FN Size Run";
        ItemJnlLine_LT."BET FN Size" := TransLine3."BET FN Size";
        ItemJnlLine_LT."BET FN Identification Nos Type" := TransLine3."BET FN Identification Nos Type";
        ItemJnlLine_LT."BET FN GTIN Code" := TransLine3."BET FN GTIN Code";
        ItemJnlLine_LT."BET FN Agent No" := SalesHeader."BET FN Agent No";
        ItemJnlLine_LT."Country/Region Code" := SalesHeader."Sell-to Country/Region Code";
        ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";
        ItemJnlLine_LT."BET FN Order Season" := TransLine3."BET FN Order Season";
        ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
        ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";

        ItemJnlLine_LT."BET FN Statistic Colour Code" := TransLine3."BET FN Statistic Colour Code";
        ItemJnlLine_LT."BET FN Brand" := TransLine3."BET FN Brand";
        ItemJnlLine_LT."BET FN Division" := FashionItem_LT."BET FN Division";
        ItemJnlLine_LT."BET FN Main Waregroup" := FashionItem_LT."BET FN Main Waregroup";
        ItemJnlLine_LT."Planned Delivery Date" := TransLine3."Planned Delivery Date";
        ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";

        ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
        ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";
        ItemJnlLine_LT."BET FN FDim1" := TransLine3."BET FN FDim1";
        ItemJnlLine_LT."BET FN FDim2" := TransLine3."BET FN FDim2";
        ItemJnlLine_LT."BET FN FDim3" := TransLine3."BET FN FDim3";
        ItemJnlLine_LT."BET FN FDim4" := TransLine3."BET FN FDim4";
        ItemJnlLine_LT."BET FN FDim5" := TransLine3."BET FN FDim5";
        ItemJnlLine_LT."BET FN FDim6" := TransLine3."BET FN FDim6";
        ItemJnlLine_LT."BET FN FDim7" := TransLine3."BET FN FDim7";
        ItemJnlLine_LT."BET FN FDim8" := TransLine3."BET FN FDim8";
        ItemJnlLine_LT."BET FN FDim9" := TransLine3."BET FN FDim9";
        ItemJnlLine_LT."BET FN FDim10" := TransLine3."BET FN FDim10";
        ItemJnlLine_LT."BET FN Gross Sales Price LCY" := TransLine3."BET FN Gross Sales Price LCY";
        ItemJnlLine_LT."BET FN Valuation Price" := ItemJnlLine_LT."BET FN Gross Sales Price LCY";

        if ItemJnlLine_LT."Location Code" <> ItemJnlLine_LT."New Location Code" then begin
            Location_LT.Get(ItemJnlLine_LT."Location Code");
            NewLocation_LT.Get(ItemJnlLine_LT."New Location Code");
            if Location_LT."BET FN Location Price Group" <> NewLocation_LT."BET FN Location Price Group" then begin
                ItemJnlLine_LT."BET FN New Gross Sales Pr LCY" := SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(Enum::"Sales Line Type".FromInteger(2),
                                                                                                                    ItemJnlLine_LT."Item No.",
                                                                                                                    ItemJnlLine_LT."Variant Code",
                                                                                                                    ItemJnlLine_LT."New Location Code",
                                                                                                                    ItemJnlLine_LT."Unit of Measure Code",
                                                                                                                    ItemJnlLine_LT."Posting Date");
                ItemJnlLine_LT."BET FN New Valuation Price" := ItemJnlLine_LT."BET FN New Gross Sales Pr LCY";
            end;
        end;

        OnPostItemJnlLineForTransferBeforeRunWithCheck(ItemJnlLine_LT, TransLine3, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, ItemLedgShptEntryNo, ItemChargeNo, TrackingSpecification, SalesHeader, IsATO);

        if PostTransfer_L then
            ItemJnlPostLine_LC.RunWithCheck(ItemJnlLine_LT);

        if DecimalBuffer_L > 0 then begin
            PostNegPosAdjustment_FN(TransLine3, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, TrackingSpecification, 1, SalesHeader);
            // Abgang
            PostNegPosAdjustment_FN(TransLine3, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, TrackingSpecification, 0, SalesHeader);
            // Zugang
        end;

    end;

    [Obsolete('#33565 Resolve warnings. Will be replaced by "PostTransferAsInvoiceProcess".', '24.4')]
    local procedure PostTransferAsInvoice(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var QtyToBeShipped: Decimal; var QtyToBeShippedBase: Decimal; var QtyToBeInvoiced: Decimal; var QtyToBeInvoicedBase: Decimal)
    var
        PostAsInvoicePurchHeader_LT: Record "Purchase Header";
        PostAsInvoicePurchLine_LT: Record "Purchase Line";
        PostAsInvoiceSalesHeader_LT: Record "Sales Header";
        PostAsInvoiceSalesLine_LT: Record "Sales Line";
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        TransferCustomerBuffer_LC: Codeunit "BET FN Transfer Customer Buf";
        HeaderCreated_L: Boolean;
        InvoiceLineNo_L: Integer;
    begin
        // Get values from single instance buffer
        TransferCustomerBuffer_LC.GetHeaderCreated(HeaderCreated_L);
        TransferCustomerBuffer_LC.GetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader_LT);
        TransferCustomerBuffer_LC.GetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader_LT);
        TransferCustomerBuffer_LC.GetInvoiceLineNo(InvoiceLineNo_L);

        InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromSalesDocument(SalesHeader,
                                                                        SalesLine,
                                                                        QtyToBeShipped,
                                                                        QtyToBeShippedBase,
                                                                        QtyToBeInvoiced,
                                                                        QtyToBeInvoicedBase,
                                                                        HeaderCreated_L,
                                                                        InvoiceLineNo_L,
                                                                        PostAsInvoiceSalesHeader_LT,
                                                                        PostAsInvoiceSalesLine_LT,
                                                                        PostAsInvoicePurchHeader_LT,
                                                                        PostAsInvoicePurchLine_LT);

        // set values to single instance buffer
        TransferCustomerBuffer_LC.SetHeaderCreated(HeaderCreated_L);
        TransferCustomerBuffer_LC.SetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader_LT);
        TransferCustomerBuffer_LC.SetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader_LT);
        TransferCustomerBuffer_LC.SetInvoiceLineNo(InvoiceLineNo_L);
    end;

    local procedure PostTransferAsInvoiceProcess(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal)
    var
        PostAsInvoicePurchHeader_LT: Record "Purchase Header";
        PostAsInvoicePurchLine_LT: Record "Purchase Line";
        PostAsInvoiceSalesHeader_LT: Record "Sales Header";
        PostAsInvoiceSalesLine_LT: Record "Sales Line";
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        TransferCustomerBuffer_LC: Codeunit "BET FN Transfer Customer Buf";
        HeaderCreated_L: Boolean;
        InvoiceLineNo_L: Integer;
    begin
        // Get values from single instance buffer
        TransferCustomerBuffer_LC.GetHeaderCreated(HeaderCreated_L);
        TransferCustomerBuffer_LC.GetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader_LT);
        TransferCustomerBuffer_LC.GetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader_LT);
        TransferCustomerBuffer_LC.GetInvoiceLineNo(InvoiceLineNo_L);

        InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromSalesDocument(SalesHeader,
                                                                        SalesLine,
                                                                        QtyToBeShipped,
                                                                        QtyToBeShippedBase,
                                                                        QtyToBeInvoiced,
                                                                        QtyToBeInvoicedBase,
                                                                        HeaderCreated_L,
                                                                        InvoiceLineNo_L,
                                                                        PostAsInvoiceSalesHeader_LT,
                                                                        PostAsInvoiceSalesLine_LT,
                                                                        PostAsInvoicePurchHeader_LT,
                                                                        PostAsInvoicePurchLine_LT);

        // set values to single instance buffer
        TransferCustomerBuffer_LC.SetHeaderCreated(HeaderCreated_L);
        TransferCustomerBuffer_LC.SetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader_LT);
        TransferCustomerBuffer_LC.SetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader_LT);
        TransferCustomerBuffer_LC.SetInvoiceLineNo(InvoiceLineNo_L);
    end;

    procedure PostInnerCompanyDocuments(SalesHeader: Record "Sales Header")
    var
        Location_LT: Record Location;
        PostAsInvoicePurchHeader_LT: Record "Purchase Header";
        PostAsInvoiceSalesHeader_LT: Record "Sales Header";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        TransferCustomerBuffer_LC: Codeunit "BET FN Transfer Customer Buf";
        DocsNotFountErr: Label '''%1'' could not be posted because the documents could not have been created.', Comment = '%1';
    begin
        // Innercompany Verkaufsrechnung und Einkaufsrechnung buchen
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        SalesHeader.TestField("BET FN Transfer Cust Loc Code");
        Location_LT.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        if not Location_LT."BET FN Trans With Inv Cr Memo" then
            exit;

        TransferCustomerBuffer_LC.GetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader_LT);
        TransferCustomerBuffer_LC.GetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader_LT);

        if (PostAsInvoicePurchHeader_LT."No." = '') or (PostAsInvoicePurchHeader_LT."No." = '') then
            Error(DocsNotFountErr, Location_LT.FieldCaption("BET FN Trans With Inv Cr Memo"));

        Clear(BETFNSalesPostingFunctions);
        BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(PostAsInvoiceSalesHeader_LT);

        Clear(BETFNPurchasePostingFuncs);
        BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PostAsInvoicePurchHeader_LT);

        TransferCustomerBuffer_LC.ClearBuffer();
    end;

    procedure SetPostingFlags(var SalesHeader: Record "Sales Header")
    var
        DocTypeNotAllowedErr: Label 'Transfercustomer only for Order and Return Order.';
    begin
        // Posting Flags setzen
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    SalesHeader.Receive := false;
                    SalesHeader.Ship := true;
                    SalesHeader.Invoice := true;
                end;
            SalesHeader."Document Type"::"Return Order":
                begin
                    SalesHeader.Receive := true;
                    SalesHeader.Ship := false;
                    SalesHeader.Invoice := true;
                end;
            else
                Error(DocTypeNotAllowedErr);
        end;
    end;

    procedure DisableForTransferCustomer(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        IsHandled := true;
    end;

    procedure CheckSalesLine(SalesHeader: Record "Sales Header"; SalesLine_PT: Record "Sales Line")
    var
        DropShipErr: Label 'A direct shipment is not possible for transfer customers.  ''%1'' is ''%2'' in sales line %3 %4.', Comment = '%1 %2 %3 %4';
        LineTypeErr: Label 'Linetype %1 %2 %3 is not possible with transfer customers.', Comment = '%1 %2 %3';
    begin
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        if not (SalesLine_PT.Type in [SalesLine_PT.Type::" ", SalesLine_PT.Type::Item]) then
            Error(LineTypeErr, SalesLine_PT.Type, SalesLine_PT.FieldCaption("Line No."), SalesLine_PT."Line No.");

        case SalesLine_PT."Document Type" of
            SalesLine_PT."Document Type"::Order:
                SalesLine_PT.TestField(SalesLine_PT."Quantity Shipped", SalesLine_PT."Quantity Invoiced");
            SalesLine_PT."Document Type"::Invoice:
                SalesLine_PT.TestField(SalesLine_PT."Quantity Shipped", SalesLine_PT."Quantity Invoiced");
            SalesLine_PT."Document Type"::"Return Order":
                SalesLine_PT.TestField(SalesLine_PT."Return Qty. Received", SalesLine_PT."Quantity Invoiced");
            SalesLine_PT."Document Type"::"Credit Memo":
                SalesLine_PT.TestField(SalesLine_PT."Return Qty. Received", SalesLine_PT."Quantity Invoiced");
        end;

        // Kein Drop Shipment
        if SalesLine_PT."Purch. Order Line No." <> 0 then
            Error(DropShipErr, SalesLine_PT.FieldCaption("Purch. Order Line No."),
                            SalesLine_PT."Purch. Order Line No.",
                            SalesLine_PT."Document No.",
                            SalesLine_PT."Line No.");
    end;

    procedure SetQtyToInvoice(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var EverythingInvoiced: Boolean)
    begin
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        case SalesLine."Document Type" of
            SalesLine."Document Type"::Order:
                begin
                    SalesLine."Qty. to Invoice" := SalesLine."Qty. to Ship";
                    SalesLine."Qty. to Invoice (Base)" := SalesLine."Qty. to Ship (Base)";
                    if SalesLine."Qty. to Ship" + SalesLine."Quantity Shipped" <> SalesLine.Quantity then
                        EverythingInvoiced := false;
                end;
            SalesLine."Document Type"::"Return Order":
                begin
                    SalesLine."Qty. to Invoice" := SalesLine."Return Qty. to Receive";
                    SalesLine."Qty. to Invoice (Base)" := SalesLine."Return Qty. to Receive (Base)";
                    if SalesLine."Return Qty. to Receive" + SalesLine."Return Qty. Received" <> SalesLine.Quantity then
                        EverythingInvoiced := false;
                end;
        end;
    end;

    procedure SetInvoicedQty(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit;

        if SalesHeader.Ship then begin
            SalesLine."Quantity Invoiced" := SalesLine."Quantity Shipped" + SalesLine."Qty. to Ship";
            SalesLine."Qty. Invoiced (Base)" := SalesLine."Qty. Shipped (Base)" + SalesLine."Qty. to Ship (Base)";
        end;
        if SalesHeader.Receive then begin
            SalesLine."Quantity Invoiced" := SalesLine."Return Qty. Received" + SalesLine."Return Qty. to Receive";
            SalesLine."Qty. Invoiced (Base)" := SalesLine."Return Qty. Received (Base)" + SalesLine."Return Qty. to Receive (Base)";
        end;
    end;

    local procedure CreateNewTransferDim_FN(var ItemJournalLine_PT: Record "Item Journal Line"; ForNewLocation_P: Boolean; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20])
    var
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        if not (ItemJournalLine_PT."Entry Type" in [ItemJournalLine_PT."Entry Type"::Transfer, ItemJournalLine_PT."Entry Type"::"Positive Adjmt.", ItemJournalLine_PT."Entry Type"::"Negative Adjmt."]) then
            exit;

        if ForNewLocation_P then begin
            ItemJournalLine_PT."New Shortcut Dimension 1 Code" := '';
            ItemJournalLine_PT."New Shortcut Dimension 2 Code" := '';
            ItemJournalLine_PT."New Dimension Set ID" := 0;
        end else begin
            ItemJournalLine_PT."Shortcut Dimension 1 Code" := '';
            ItemJournalLine_PT."Shortcut Dimension 2 Code" := '';
            ItemJournalLine_PT."Dimension Set ID" := 0;
        end;

        DimensionManagement.AddDimSource(DimSource, Type1, No1, true);
        DimensionManagement.AddDimSource(DimSource, Type2, No2);
        DimensionManagement.AddDimSource(DimSource, Type3, No3);

        // Für DIM vom Lagerort
        DimensionManagement.AddDimSource(DimSource, Type4, No4);

        if ForNewLocation_P then
            ItemJournalLine_PT."New Dimension Set ID" :=
              DimensionManagement.GetDefaultDimID(
                DimSource, ItemJournalLine_PT."Source Code",
                ItemJournalLine_PT."New Shortcut Dimension 1 Code", ItemJournalLine_PT."New Shortcut Dimension 2 Code", 0, 0)
        else
            ItemJournalLine_PT."Dimension Set ID" :=
              DimensionManagement.GetDefaultDimID(
                DimSource, ItemJournalLine_PT."Source Code",
                ItemJournalLine_PT."Shortcut Dimension 1 Code", ItemJournalLine_PT."Shortcut Dimension 2 Code", 0, 0);
    end;

    procedure PostNegPosAdjustment_FN(var TransLine3: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; TrackingSpecification: Record "Tracking Specification"; EntryType_P: Option PosAdj,NegAdj; SalesHeader: Record "Sales Header"): Integer
    var
        FashionItem_LT: Record Item;
        ItemJnlLine_LT: Record "Item Journal Line";
        Location_LT: Record Location;
        SourceCodeSetup_LT: Record "Source Code Setup";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        SrcCode_L: Code[10];
    begin
        // Transfer
        if TransLine3."Job No." <> '' then
            exit(0);
        //  if not ItemJnlRollRndg then begin #todo
        //    RemAmt := 0;
        //    RemDiscAmt := 0;
        //  end;
        ItemJnlLine_LT.Init();
        ItemJnlLine_LT."Posting Date" := SalesHeader."Posting Date";
        ;
        ItemJnlLine_LT."Document Date" := SalesHeader."Document Date";

        ItemJnlLine_LT."Order Type" := ItemJnlLine_LT."Order Type"::Transfer;
        ItemJnlLine_LT."Order No." := SalesHeader."No.";
        ItemJnlLine_LT."Order Line No." := TransLine3."Line No.";
        ItemJnlLine_LT."External Document No." := SalesHeader."External Document No.";

        case EntryType_P of
            EntryType_P::NegAdj:
                ItemJnlLine_LT."Entry Type" := ItemJnlLine_LT."Entry Type"::"Negative Adjmt.";
            EntryType_P::PosAdj:
                ItemJnlLine_LT."Entry Type" := ItemJnlLine_LT."Entry Type"::"Positive Adjmt.";
        end;

        ItemJnlLine_LT.Validate("Item No.", TransLine3."No.");
        ItemJnlLine_LT.Validate("Variant Code", TransLine3."Variant Code");

        ItemJnlLine_LT.Description := TransLine3.Description;
        ItemJnlLine_LT."Document No." := SalesHeader."Return Receipt No.";

        ItemJnlLine_LT."Shortcut Dimension 1 Code" := TransLine3."Shortcut Dimension 1 Code";
        ItemJnlLine_LT."Shortcut Dimension 2 Code" := TransLine3."Shortcut Dimension 2 Code";
        ItemJnlLine_LT."Dimension Set ID" := TransLine3."Dimension Set ID";

        case EntryType_P of
            EntryType_P::NegAdj:
                begin
                    ItemJnlLine_LT."Location Code" := SalesHeader."BET FN Transfer Cust Loc Code";
                    Location_LT.Get(ItemJnlLine_LT."Location Code");
                    if (Location_LT."BET FN Global Dim 1 Code" <> ItemJnlLine_LT."Shortcut Dimension 1 Code") or
                      (Location_LT."BET FN Global Dim 2 Code" <> ItemJnlLine_LT."Shortcut Dimension 2 Code") then
                        CreateNewTransferDim_FN(
                          ItemJnlLine_LT,
                          false,
                          Database::Location, ItemJnlLine_LT."Location Code",
                          Database::Item, ItemJnlLine_LT."Item No.",
                          Database::"Salesperson/Purchaser", ItemJnlLine_LT."Salespers./Purch. Code",
                          Database::"Work Center", ItemJnlLine_LT."Work Center No.");
                end;
            EntryType_P::PosAdj:
                ItemJnlLine_LT."Location Code" := TransLine3."Location Code";
        end;
        //HB HW 29.10.15  ItemJnlLine_LT."New Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
        //HB HW 29.10.15  ItemJnlLine_LT."New Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
        //HB HW 29.10.15  ItemJnlLine_LT."New Dimension Set ID" := "Dimension Set ID"; //Fashion HW 29.10.15 statt: // ?? USC ItemJnlLine_LT."New Dimension Set ID" := "New Dimension Set ID";
        SourceCodeSetup_LT.Get();
        SrcCode_L := SourceCodeSetup_LT.Sales;

        ItemJnlLine_LT."Source Code" := SrcCode_L;
        ItemJnlLine_LT."Gen. Prod. Posting Group" := TransLine3."Gen. Prod. Posting Group";
        ItemJnlLine_LT."Inventory Posting Group" := TransLine3."Posting Group";
        ItemJnlLine_LT."Gen. Bus. Posting Group" := TransLine3."Gen. Bus. Posting Group";
        ItemJnlLine_LT."Unit of Measure Code" := TransLine3."Unit of Measure Code";
        ItemJnlLine_LT."Qty. per Unit of Measure" := TransLine3."Qty. per Unit of Measure";
        ItemJnlLine_LT."Bin Code" := TransLine3."Bin Code";

        ItemJnlLine_LT.Quantity := QtyToBeShipped;
        ItemJnlLine_LT."Invoiced Quantity" := QtyToBeInvoiced;
        ItemJnlLine_LT."Quantity (Base)" := QtyToBeShippedBase;
        ItemJnlLine_LT."Invoiced Qty. (Base)" := QtyToBeInvoicedBase;

        ItemJnlLine_LT.Validate(Quantity);

        FashionItem_LT.Get(TransLine3."No.");
        ItemJnlLine_LT."BET FN Label Type" := FashionItem_LT."BET FN Label Type";
        ItemJnlLine_LT."BET FN Vendor No" := FashionItem_LT."Vendor No.";
        ItemJnlLine_LT."BET FN Vendor Item No 50" := FashionItem_LT."Vendor Item No.";
        ItemJnlLine_LT."Item Category Code" := TransLine3."Item Category Code";
        ItemJnlLine_LT."BET FN Season" := FashionItem_LT."BET FN Season";
        ItemJnlLine_LT."BET FN Colour" := TransLine3."BET FN Colour";
        ItemJnlLine_LT."BET FN Size Run" := TransLine3."BET FN Size Run";
        ItemJnlLine_LT."BET FN Size" := TransLine3."BET FN Size";
        ItemJnlLine_LT."BET FN Identification Nos Type" := TransLine3."BET FN Identification Nos Type";
        ItemJnlLine_LT."BET FN GTIN Code" := TransLine3."BET FN GTIN Code";
        ItemJnlLine_LT."BET FN Agent No" := SalesHeader."BET FN Agent No";
        ItemJnlLine_LT."Country/Region Code" := SalesHeader."Sell-to Country/Region Code";
        ItemJnlLine_LT."Planned Delivery Date" := TransLine3."Planned Delivery Date";
        ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";
        ItemJnlLine_LT."BET FN Order Season" := TransLine3."BET FN Order Season";
        ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
        ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";
        ItemJnlLine_LT."BET FN Statistic Colour Code" := TransLine3."BET FN Statistic Colour Code";
        ItemJnlLine_LT."BET FN Brand" := TransLine3."BET FN Brand";
        ItemJnlLine_LT."BET FN Division" := FashionItem_LT."BET FN Division";
        ItemJnlLine_LT."BET FN Main Waregroup" := FashionItem_LT."BET FN Main Waregroup";
        ItemJnlLine_LT."Planned Delivery Date" := TransLine3."Planned Delivery Date";
        ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";
        ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
        ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";
        ItemJnlLine_LT."BET FN FDim1" := TransLine3."BET FN FDim1";
        ItemJnlLine_LT."BET FN FDim2" := TransLine3."BET FN FDim2";
        ItemJnlLine_LT."BET FN FDim3" := TransLine3."BET FN FDim3";
        ItemJnlLine_LT."BET FN FDim4" := TransLine3."BET FN FDim4";
        ItemJnlLine_LT."BET FN FDim5" := TransLine3."BET FN FDim5";
        ItemJnlLine_LT."BET FN FDim6" := TransLine3."BET FN FDim6";
        ItemJnlLine_LT."BET FN FDim7" := TransLine3."BET FN FDim7";
        ItemJnlLine_LT."BET FN FDim8" := TransLine3."BET FN FDim8";
        ItemJnlLine_LT."BET FN FDim9" := TransLine3."BET FN FDim9";
        ItemJnlLine_LT."BET FN FDim10" := TransLine3."BET FN FDim10";
        ItemJnlLine_LT."BET FN Gross Sales Price LCY" := TransLine3."BET FN Gross Sales Price LCY";
        ItemJnlLine_LT."BET FN Valuation Price" := ItemJnlLine_LT."BET FN Gross Sales Price LCY";
        ItemJnlLine_LT."Salespers./Purch. Code" := SalesHeader."Salesperson Code";

        OnPostNegPosAdjustmentBeforeRunWithCheck(ItemJnlLine_LT, TransLine3, QtyToBeShipped, QtyToBeShippedBase, QtyToBeInvoiced, QtyToBeInvoicedBase, TrackingSpecification, EntryType_P, SalesHeader);

        ItemJnlPostLine_LC.RunWithCheck(ItemJnlLine_LT);
    end;

    /// <summary>
    /// Set transfer customer fields.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    /// <param name="Customer_PT"></param>
    procedure SetTransferCustomerFields(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Order,
            SalesHeader_PT."Document Type"::"Return Order":
                begin
                    SalesHeader_PT."BET FN Transfer Customer" := Customer_PT."BET FN Transfer Customer";
                    SalesHeader_PT."BET FN Transfer Cust Loc Code" := Customer_PT."BET FN Transfer Cust Loc Code";
                    #region [shadow-stock]
                    SalesHeader_PT."BET FN Shadow Loc Customer" := Customer_PT."BET FN Shadow Loc Customer";
                    SalesHeader_PT."BET FN Shadow Location Code" := Customer_PT."BET FN Shadow Location Code";
                    #endregion [shadow-stock]
                end;
            SalesHeader_PT."Document Type"::Invoice,
                SalesHeader_PT."Document Type"::"Credit Memo":
                if Customer_PT."BET FN Transfer Customer" and (Customer_PT."BET FN Transfer Cust Loc Code" <> '') then
                    SalesHeader_PT.Validate(SalesHeader_PT."Location Code", Customer_PT."BET FN Transfer Cust Loc Code");
        end;
    end;

    /// <summary>
    /// Check if document ist a sales order or sales return order of a transfer customer.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <returns></returns>
    local procedure IsTransferCustomerWorkingDoc(SalesHeader: Record "Sales Header"): Boolean
    begin
        if not SalesHeader."BET FN Transfer Customer" then
            exit(false);

        if not (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"]) then
            exit(false);

        exit(true);
    end;

    /// <summary>
    /// Get inventory of item to calculate the quantity that can be shipped from the transfer customer location code.
    /// </summary>
    /// <param name="SalesLine_PT"></param>
    /// <param name="SalesHeader_PT"></param>
    /// <returns></returns>
    local procedure GetInventory(SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header"): Decimal
    var
        ValueEntry_LT: Record "Value Entry";
    begin
        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Item No.", "Valuation Date", "Location Code", "Variant Code");
        ValueEntry_LT.SetRange("Item No.", SalesLine_PT."No.");
        ValueEntry_LT.SetRange("Variant Code", SalesLine_PT."Variant Code");
        ValueEntry_LT.SetRange("Location Code", SalesHeader_PT."BET FN Transfer Cust Loc Code");
        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
        exit(ValueEntry_LT."Item Ledger Entry Quantity");
    end;

    /// <summary>
    /// Handler that decides if whse jnl line should be posted.
    /// </summary>
    /// <param name="PostedWhseShipmentLine"></param>
    /// <returns></returns>
    procedure CheckPostWhseJnlForTransferCustomer(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"): Boolean
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        if PostedWhseShipmentLine."Source Type" <> Database::"Sales Line" then
            exit(true);

        SalesHeader.Get(PostedWhseShipmentLine."Source Subtype", PostedWhseShipmentLine."Source No.");
        if not IsTransferCustomerWorkingDoc(SalesHeader) then
            exit(true);

        SalesHeader.TestField("BET FN Transfer Cust Loc Code");
        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        exit(not Location."BET FN Trans With Inv Cr Memo");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostNegPosAdjustmentBeforeRunWithCheck(var ItemJnlLine: Record "Item Journal Line"; var TransLine3: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; TrackingSpecification: Record "Tracking Specification"; EntryType: Option; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostItemJnlLineForTransferBeforeRunWithCheck(var ItemJnlLine: Record "Item Journal Line"; var TransLine3: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; ItemLedgShptEntryNo: Integer; ItemChargeNo: Code[20]; TrackingSpecification: Record "Tracking Specification"; var SalesHeader: Record "Sales Header"; var IsATO: Boolean)
    begin
    end;
}

