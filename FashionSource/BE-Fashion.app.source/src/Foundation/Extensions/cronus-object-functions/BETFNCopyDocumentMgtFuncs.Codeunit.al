/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138687 "BET FN Copy Document Mgt Funcs"
{
    Access = Public;
    Permissions = tabledata "Sales Comment Line" = ri,
        tabledata "Transfer Header" = rm,
        tabledata "Transfer Line" = rid,
        tabledata "Transfer Receipt Header" = r,
        tabledata "Transfer Receipt Line" = r,
        tabledata "Transfer Shipment Header" = r,
        tabledata "Transfer Shipment Line" = r;

    var
        TransferOldExtLines: Codeunit "Transfer Old Ext. Text Lines";
        CreateToHeader: Boolean;
        IncludeHeader: Boolean;
        EnterDocNoTxt: Label 'Please enter a Document No.';
        SelectPostedShipmentQst: Label 'The posted sales invoice %1 covers more than one shipment of linked assembly orders that potentially have different assembly components. Select Posted Shipment as document type, and then select a specific shipment of assembled items.', Comment = '%1';

    /// <summary>
    /// FillFNFieldsOnAfterInitSalesLine.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    procedure FillFNFieldsOnAfterInitSalesLine(var SalesLine: Record "Sales Line")
    begin
        SalesLine."Prepmt. Amt. Incl. VAT" := 0;
    end;

    /// <summary>
    /// ValidateAgentNoOnSalesLine.
    /// </summary>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterRecalculateSalesLine_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure ValidateAgentNoOnSalesLine(var ToSalesLine: Record "Sales Line")
    begin
        // [commission]
        ToSalesLine.Validate("BET FN Agent No");
    end;

    /// <summary>
    /// ValidateAgentNoOnPurchLine.
    /// </summary>
    /// <param name="ToPurchaseLine">VAR Record "Purchase Line".</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterRecalculatePurchLine_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure ValidateAgentNoOnPurchLine(var ToPurchaseLine: Record "Purchase Line")
    begin
        // [commission]
#pragma warning disable AL0432
        ToPurchaseLine.Validate("BET FN Agent No");
#pragma warning restore AL0432
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForBuffer.
    /// </summary>
    /// <param name="FromSalesShipmentLine">VAR Record "Sales Shipment Line".</param>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopySalesLineFromSalesShptLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopySalesPstdDocCommToDocCommForBuffer(var FromSalesShipmentLine: Record "Sales Shipment Line"; var ToSalesLine: Record "Sales Line"; RecalculateLines: Boolean)
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if not RecalculateLines then
            BETFNCommissionMgt.CopySalesPstdDocCommToDocComm(FromSalesShipmentLine."Document No.", FromSalesShipmentLine."Line No.", ToSalesLine);
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForSalesLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    /// <param name="FromSalesInvoiceLine">Record "Sales Invoice Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="ToSalesHeader">Record "Sales Header".</param>
    /// <param name="FromSalesLine">Record "Sales Line".</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopySalesLineFromSalesLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopySalesPstdDocCommToDocCommForSalesLineBuffer(var ToSalesLine: Record "Sales Line"; FromSalesInvoiceLine: Record "Sales Invoice Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; FromSalesLine: Record "Sales Line")
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if (FromSalesLine.Type = FromSalesLine.Type::Item) and (FromSalesLine.Quantity <> 0) and SalesDocCanReceiveTracking_FN(ToSalesHeader) then
            if not RecalculateLines then begin
                Clear(BETFNCommissionMgt);
                BETFNCommissionMgt.CopySalesPstdDocCommToDocComm(FromSalesInvoiceLine."Document No.", FromSalesInvoiceLine."Line No.", ToSalesLine);
            end;
    end;

    /// <summary>
    /// CopySalesCommentLineForSalesLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    /// <param name="FromSalesInvoiceLine">Record "Sales Invoice Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="ToSalesHeader">Record "Sales Header".</param>
    /// <param name="FromSalesLine">Record "Sales Line".</param>
    procedure CopySalesCommentLineForSalesLineBuffer(var ToSalesLine: Record "Sales Line"; FromSalesInvoiceLine: Record "Sales Invoice Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; FromSalesLine: Record "Sales Line")
    begin
        // [commission] 
        if (FromSalesLine.Type = FromSalesLine.Type::Item) and (FromSalesLine.Quantity <> 0) and SalesDocCanReceiveTracking_FN(ToSalesHeader) then
            CopySalesLineComment_FN(FromSalesInvoiceLine."Document No.", FromSalesInvoiceLine."Line No.", "Sales Comment Document Type"::"Posted Invoice", ToSalesLine."Document No.", ToSalesLine."Line No.", ToSalesLine."Document Type");
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForSalesCrMemoLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    /// <param name="FromSalesCrMemoLine">Record "Sales Cr.Memo Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="ToSalesHeader">Record "Sales Header".</param>
    /// <param name="FromSalesLine">Record "Sales Line".</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopySalesLineFromSalesCrMemoLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopySalesPstdDocCommToDocCommForSalesCrMemoLineBuffer(var ToSalesLine: Record "Sales Line"; FromSalesCrMemoLine: Record "Sales Cr.Memo Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; FromSalesLine: Record "Sales Line")
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if (FromSalesLine.Type = FromSalesLine.Type::Item) and (FromSalesLine.Quantity <> 0) then
            if not RecalculateLines then begin
                Clear(BETFNCommissionMgt);
                BETFNCommissionMgt.CopySalesPstdDocCommToDocComm(FromSalesCrMemoLine."Document No.", FromSalesCrMemoLine."Line No.", ToSalesLine);
            end;
    end;

    /// <summary>
    /// CopySalesLineCommentForSalesCrMemoLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    /// <param name="FromSalesCrMemoLine">Record "Sales Cr.Memo Line".</param>
    /// <param name="ToSalesHeader">Record "Sales Header".</param>
    /// <param name="FromSalesLine">Record "Sales Line".</param>
    procedure CopySalesLineCommentForSalesCrMemoLineBuffer(var ToSalesLine: Record "Sales Line"; FromSalesCrMemoLine: Record "Sales Cr.Memo Line"; ToSalesHeader: Record "Sales Header"; FromSalesLine: Record "Sales Line")
    begin
        if (FromSalesLine.Type = FromSalesLine.Type::Item) and (FromSalesLine.Quantity <> 0) then
            CopySalesLineComment_FN(FromSalesCrMemoLine."Document No.", FromSalesCrMemoLine."Line No.", "Sales Comment Document Type"::"Posted Credit Memo", ToSalesLine."Document No.", ToSalesLine."Line No.", ToSalesLine."Document Type");
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForReturnRcptLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    /// <param name="FromReturnRceiptLine">Record "Return Receipt Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="ToSalesHeader">Record "Sales Header".</param>
    /// <param name="CopyItemTrkg">Boolean.</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopySalesLineFromReturnRcptLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopySalesPstdDocCommToDocCommForReturnRcptLineBuffer(var ToSalesLine: Record "Sales Line"; FromReturnRceiptLine: Record "Return Receipt Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; CopyItemTrkg: Boolean)
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if CopyItemTrkg then
            if not RecalculateLines then begin
                Clear(BETFNCommissionMgt);
                BETFNCommissionMgt.CopySalesPstdDocCommToDocComm(FromReturnRceiptLine."Document No.", FromReturnRceiptLine."Line No.", ToSalesLine);
            end;
    end;


    /// <summary>
    /// CopySalesLineCommentForReturnRcptLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine">VAR Record "Sales Line".</param>
    /// <param name="FromReturnRceiptLine">Record "Return Receipt Line".</param>
    /// <param name="ToSalesHeader">Record "Sales Header".</param>
    /// <param name="CopyItemTrkg">Boolean.</param>
    procedure CopySalesLineCommentForReturnRcptLineBuffer(var ToSalesLine: Record "Sales Line"; FromReturnRceiptLine: Record "Return Receipt Line"; ToSalesHeader: Record "Sales Header"; CopyItemTrkg: Boolean)
    begin
        if CopyItemTrkg then
            CopySalesLineComment_FN(FromReturnRceiptLine."Document No.", FromReturnRceiptLine."Line No.", "Sales Comment Document Type"::"Posted Return Receipt", ToSalesLine."Document No.", ToSalesLine."Line No.", ToSalesLine."Document Type");
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromPurchRcptLineBuffer.
    /// </summary>
    /// <param name="ToPurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="FromPurchRcptLine">Record "Purch. Rcpt. Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="CopyItemTrkg">Boolean.</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopyPurchLineFromPurchRcptLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopyPurchPstdDocCommToDocCommFromPurchRcptLineBuffer(var ToPurchaseLine: Record "Purchase Line"; FromPurchRcptLine: Record "Purch. Rcpt. Line"; RecalculateLines: Boolean; CopyItemTrkg: Boolean)
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if CopyItemTrkg then
            if not RecalculateLines then
                BETFNCommissionMgt.CopyPurchPstdDocCommToDocComm(FromPurchRcptLine."Document No.", FromPurchRcptLine."Line No.", ToPurchaseLine);
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromPurchLineBuffer.
    /// </summary>
    /// <param name="ToPurchLine">VAR Record "Purchase Line".</param>
    /// <param name="FromPurchInvLine">Record "Purch. Inv. Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="ToPurchHeader">Record "Purchase Header".</param>
    /// <param name="FromPurchLineBuf">Record "Purchase Line".</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopyPurchLineFromPurchLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopyPurchPstdDocCommToDocCommFromPurchLineBuffer(var ToPurchLine: Record "Purchase Line"; FromPurchInvLine: Record "Purch. Inv. Line"; RecalculateLines: Boolean; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if (FromPurchLineBuf.Type = FromPurchLineBuf.Type::Item) and (FromPurchLineBuf.Quantity <> 0) and (FromPurchLineBuf."Prod. Order No." = '') and
              PurchaseDocCanReceiveTracking_FN(ToPurchHeader)
        then
            if not RecalculateLines then begin
                Clear(BETFNCommissionMgt);
                BETFNCommissionMgt.CopyPurchPstdDocCommToDocComm(FromPurchInvLine."Document No.", FromPurchInvLine."Line No.", ToPurchLine);
            end;
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromPurchCrMemoLineBuffer.
    /// </summary>
    /// <param name="ToPurchLine">VAR Record "Purchase Line".</param>
    /// <param name="FromPurchCrMemoLine">Record "Purch. Cr. Memo Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="FromPurchLineBuf">Record "Purchase Line".</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopyPurchLineFromPurchCrMemoLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopyPurchPstdDocCommToDocCommFromPurchCrMemoLineBuffer(var ToPurchLine: Record "Purchase Line"; FromPurchCrMemoLine: Record "Purch. Cr. Memo Line"; RecalculateLines: Boolean; FromPurchLineBuf: Record "Purchase Line")
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if (FromPurchLineBuf.Type = FromPurchLineBuf.Type::Item) and (FromPurchLineBuf.Quantity <> 0) and (FromPurchLineBuf."Prod. Order No." = '') then
            if not RecalculateLines then
                BETFNCommissionMgt.CopyPurchPstdDocCommToDocComm(FromPurchCrMemoLine."Document No.", FromPurchCrMemoLine."Line No.", ToPurchLine);
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromReturnShptLineBuffer.
    /// </summary>
    /// <param name="ToPurchLine">VAR Record "Purchase Line".</param>
    /// <param name="FromReturnShptLine">Record "Return Shipment Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="CopyItemTrkg">Boolean.</param>
    [Obsolete('Moved to Commission extension. Successor: subscriber OnAfterCopyPurchLineFromReturnShptLineBuffer_FN in codeunit "C6620 CopyDocumentMgt EH", app BE-terna Fashion Commission (will be removed in 31.0)', '29.0')]
    procedure CopyPurchPstdDocCommToDocCommFromReturnShptLineBuffer(var ToPurchLine: Record "Purchase Line"; FromReturnShptLine: Record "Return Shipment Line"; RecalculateLines: Boolean; CopyItemTrkg: Boolean)
    var
#pragma warning disable AL0432
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        // [commission]
        if CopyItemTrkg then
            if not RecalculateLines then
                BETFNCommissionMgt.CopyPurchPstdDocCommToDocComm(FromReturnShptLine."Document No.", FromReturnShptLine."Line No.", ToPurchLine);
    end;

    /// <summary>
    /// SetCopyOnlyHeader_FN.
    /// </summary>
    /// <param name="CopyOnlyHeader_P">Boolean.</param>
    procedure SetCopyOnlyHeader_FN(CopyOnlyHeader_P: Boolean)
    begin
        //CopyOnlyHeader_G := CopyOnlyHeader_P;
    end;

    /// <summary>
    /// ClearPurchLineFashionFields_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    procedure ClearPurchLineFashionFields_FN(var PurchLine_PT: Record "Purchase Line")
    begin
        PurchLine_PT."Over-Receipt Code" := '';
        PurchLine_PT."Over-Receipt Quantity" := 0;

        PurchLine_PT."BET FN Attached To Order No" := '';
        PurchLine_PT."BET FN Cancel Posting" := false;
        PurchLine_PT."BET FN Canceled" := false;
        PurchLine_PT."BET FN Cancel Date" := 0D;
        PurchLine_PT."BET FN Cancel User" := '';
        PurchLine_PT."BET FN Cancel Reason Code" := '';
        PurchLine_PT."BET FN Canceled Quantity" := 0;
        PurchLine_PT."BET FN Qty. to Cancel" := 0;
        PurchLine_PT."BET FN Quantity Canceled" := 0;
        PurchLine_PT."BET FN Canceled Amount LCY" := 0;
        PurchLine_PT."BET FN Canceled Amount" := 0;
        PurchLine_PT."BET FN Original Quantity" := 0;

        // [commission]
        //PurchLine_PT."Agent No." := '';

        PurchLine_PT."BET FN Vendor Order No" := '';
        PurchLine_PT."BET FN Campaign No" := '';
        PurchLine_PT."BET FN Assigned Order Line No" := 0;
        PurchLine_PT."BET FN Attached To Item Line" := 0;
        PurchLine_PT."BET FN Order Proposal No" := '';
        PurchLine_PT."BET FN No Of Order" := 0;
        PurchLine_PT."BET FN Net Outstanding Amount" := 0;
        PurchLine_PT."BET FN Net Outstanding Amt LCY" := 0;
        PurchLine_PT."BET FN Gross Sales Profit Pctg" := 0;
        PurchLine_PT."BET FN Outstd Gs Sales Amt" := 0;
        PurchLine_PT."BET FN Outstd Gs Sales Amt LCY" := 0;
        PurchLine_PT."BET FN Purchaser Code" := '';
        PurchLine_PT."BET FN Purchase Matrix" := false;
        PurchLine_PT."BET FN Due Date" := 0D;
        PurchLine_PT."BET FN Shipment Date Ex Work" := 0D;
        PurchLine_PT."BET FN Created From Advc Ln No" := 0;
        PurchLine_PT."BET FN Created From Advice No" := '';
        PurchLine_PT."BET FN Sales Order No Ord Prop" := '';
        PurchLine_PT."BET FN Sales Ord LnNo OrdPrpsl" := 0;

        PurchLine_PT."BET FN Component Prov Doc No" := '';
        PurchLine_PT."BET FN Component Prov Line No" := 0;
        PurchLine_PT."BET FN Component Price LCY" := 0;

        // [intercompany]
        PurchLine_PT."BET FN Intercompany Dest Co" := '';
        PurchLine_PT."BET FN Intercompany Dest Subt" := 0;
        PurchLine_PT."BET FN Intercompany Dest No" := '';
        PurchLine_PT."BET FN Intercompany Dest Ln No" := 0;
        PurchLine_PT."BET FN Posted Sales Doc No" := '';
        PurchLine_PT."BET FN Posted Sales Doc Ln No" := 0;

        // [currency-planning]
        PurchLine_PT."BET FN Currency Plan Document" := '';
    end;

    /// <summary>
    /// ClearPurchHeadFashionFields_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">VAR Record "Purchase Header".</param>
    procedure ClearPurchHeadFashionFields_FN(var PurchHeader_PT: Record "Purchase Header")
    begin
        PurchHeader_PT."BET FN Warehouse Receipt No" := '';
        PurchHeader_PT."BET FN Attached To Order" := '';
        PurchHeader_PT."BET FN Replenishment No" := '';
        PurchHeader_PT."BET FN No Of Order" := 0;
        PurchHeader_PT."BET FN Deleted Manually" := false;

        // [intercompany]
        PurchHeader_PT."BET FN Intercompany Dest Co" := '';
        PurchHeader_PT."BET FN Intercompany Dest Subt" := 0;
        PurchHeader_PT."BET FN Intercompany Dest No" := '';
        PurchHeader_PT."BET FN Crtd Frm ICInbx Transac" := false;
        PurchHeader_PT."BET FN Intercompany Transac No" := 0;

        // [commission]
        PurchHeader_PT."BET FN Component Prov Doc No" := '';

        // [currency-planning]
        //PurchHeader_PT."BET FN Fixed Exchange Rate" := false;
        PurchHeader_PT."BET FN IC Drop Shipping" := false;

        // [Component-Providing]
        PurchHeader_PT."BET FN Comp. Prov. Finished" := false;

    end;

    /// <summary>
    /// ClearSalesHeadFashionFields_FN.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure ClearSalesHeadFashionFields_FN(var SalesHeader: Record "Sales Header")
    begin
        SalesHeader."BET FN Allocation Document No" := '';

        // [distribution]
        SalesHeader."BET FN Block Order" := false;
        SalesHeader."BET FN Attached To Blk Ord No" := '';
        SalesHeader."BET FN From Return Order No" := '';

        SalesHeader."BET FN Deleted Manually" := false;

        if SalesHeader."BET FN Intercompany Source No" <> '' then
            SalesHeader."BET FN IC Drop Shipping" := false;
        SalesHeader."BET FN ICDS Company Name" := '';
        SalesHeader."BET FN ICDS Sales Doc. No." := '';
        SalesHeader."BET FN Final Customer No." := '';

        // [intercompany]
        SalesHeader."BET FN Intercompany Source Co" := '';
        SalesHeader."BET FN Intercompany Src Subt" := 0;
        SalesHeader."BET FN Intercompany Source No" := '';
        SalesHeader."BET FN Intercompany Transac No" := 0;

        // [commission]
        SalesHeader."BET FN Component Prov Doc No" := '';
    end;

    /// <summary>
    /// ClearSalesLineFashionFields_FN.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    procedure ClearSalesLineFashionFields_FN(var SalesLine: Record "Sales Line")
    begin
        SalesLine."BET FN Amount LCY" := 0;
        SalesLine."BET FN Attached To Item Line" := 0;
        SalesLine."BET FN Option Order" := false;
        SalesLine."BET FN Option Order End Date" := 0D;
        SalesLine."BET FN Canceled" := false;
        SalesLine."BET FN Cancel Date" := 0D;
        SalesLine."BET FN Canceled Quantity" := 0;
        SalesLine."BET FN Qty. to Cancel" := 0;
        SalesLine."BET FN Quantity Canceled" := 0;
        SalesLine."BET FN Cancel Reason Code" := '';
        SalesLine."BET FN Canceled Amount LCY" := 0;
        SalesLine."BET FN Canceled Amount" := 0;
        SalesLine."BET FN Quantity To Package" := 0;
        SalesLine."BET FN Quantity To Pkg Base" := 0;
        SalesLine."BET FN Original Quantity" := 0;

        // [distribution]
        SalesLine."BET FN Block Order" := false;
        SalesLine."BET FN Block Order Quantity" := 0;
        SalesLine."BET FN Block Order Qty. (Base)" := 0;
        SalesLine."BET FN Attached To Blk Ord No" := '';
        SalesLine."BET FN Attached To Blk Ord Ln" := 0;

        SalesLine."BET FN Substitute Order No" := '';
        SalesLine."BET FN Substitute Order Ln No" := 0;
        SalesLine."BET FN From Return Order No" := '';
        SalesLine."BET FN From Return Order Ln No" := 0;
        SalesLine."BET FN Price From Sales Inv No" := '';
        SalesLine."BET FN Pr Frm Sales Inv Ln No" := 0;
        SalesLine."BET FN Net Outstanding Amount" := 0;
        SalesLine."BET FN Net Outstanding Amt LCY" := 0;
        SalesLine."BET FN Latest Shipment Date" := 0D;
        SalesLine."BET FN Invoice Disc Amt LCY" := 0;
        SalesLine."BET FN Component Prov Doc No" := '';
        SalesLine."BET FN Component Prov Line No" := 0;

        // [intercompany]...
        SalesLine."BET FN Intercompany Source Co" := '';
        SalesLine."BET FN Intercompany Src Subt" := 0;
        SalesLine."BET FN Intercompany Source No" := '';
        SalesLine."BET FN Intercompany Src Ln No" := 0;
        // ...[intercompany]

        SalesLine."BET FN ICDS Company Name" := '';
        SalesLine."BET FN ICDS Sales Doc. No." := '';
        SalesLine."BET FN ICDS Sales Doc. L. No." := 0;
    end;

    /// <summary>
    /// CopyTransferDocument_FN.
    /// </summary>
    /// <param name="FromDocNo">Code[20].</param>
    /// <param name="DocType_P">Option "Transfer Order","Transfer Shpt","Transfer Rcpt.".</param>
    /// <param name="ToTransferHeader_PT">VAR Record "Transfer Header".</param>
    /// <param name="LinesWithoutQuantity_P">Boolean.</param>
    procedure CopyTransferDocument_FN(FromDocNo: Code[20]; DocType_P: Option "Transfer Order","Transfer Shpt","Transfer Rcpt.";
    var ToTransferHeader_PT: Record "Transfer Header"; LinesWithoutQuantity_P: Boolean)
    var
        FromTransferHeader: Record "Transfer Header";
        ToTransferLine_LT: Record "Transfer Line";
        FromTransferReceiptHeader: Record "Transfer Receipt Header";
        FromTransferShipmentHeader: Record "Transfer Shipment Header";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if not CreateToHeader then begin
            ToTransferHeader_PT.TestField(ToTransferHeader_PT.Status, ToTransferHeader_PT.Status::Open);

            if FromDocNo = '' then
                Error(EnterDocNoTxt);

            ToTransferHeader_PT.Find('=');
        end;

        TransferOldExtLines.ClearLineNumbers();

        ToTransferLine_LT.Reset();
        ToTransferLine_LT.SetRange("Document No.", ToTransferHeader_PT."No.");

        if IncludeHeader then
            if not ToTransferLine_LT.IsEmpty() then begin
                Commit(); // persist the transfer document changes before prompting for posted shipment selection
                if not
                   ConfirmManagement.GetResponse(StrSubstNo(SelectPostedShipmentQst, ToTransferHeader_PT."No."), true)
                then
                    exit;
                ToTransferLine_LT.DeleteAll(true);
            end;

        if IncludeHeader then begin
            case DocType_P of
                DocType_P::"Transfer Order":
                    begin
                        FromTransferHeader.Get(FromDocNo);
                        ToTransferHeader_PT.Validate("Transfer-from Code", FromTransferHeader."Transfer-from Code");
                        ToTransferHeader_PT.Validate("Transfer-to Code", FromTransferHeader."Transfer-to Code");
                        ToTransferHeader_PT.Validate("In-Transit Code", FromTransferHeader."In-Transit Code");
                    end;
                DocType_P::"Transfer Shpt":
                    begin
                        FromTransferShipmentHeader.Get(FromDocNo);
                        ToTransferHeader_PT.Validate("Transfer-from Code", FromTransferShipmentHeader."Transfer-from Code");
                        ToTransferHeader_PT.Validate("Transfer-to Code", FromTransferShipmentHeader."Transfer-to Code");
                        ToTransferHeader_PT.Validate("In-Transit Code", FromTransferShipmentHeader."In-Transit Code");
                    end;
                DocType_P::"Transfer Rcpt.":
                    begin
                        FromTransferReceiptHeader.Get(FromDocNo);
                        ToTransferHeader_PT.Validate("Transfer-from Code", FromTransferReceiptHeader."Transfer-from Code");
                        ToTransferHeader_PT.Validate("Transfer-to Code", FromTransferReceiptHeader."Transfer-to Code");
                        ToTransferHeader_PT.Validate("In-Transit Code", FromTransferReceiptHeader."In-Transit Code");
                    end;
            end;

            ToTransferHeader_PT."Shipment Date" := WorkDate();
            ToTransferHeader_PT."Receipt Date" := WorkDate();
            ToTransferHeader_PT."Assigned User ID" := '';
#pragma warning disable AL0432
            ToTransferHeader_PT."BET FN Creation Date" := 0D;
            ToTransferHeader_PT."BET FN Creation Time" := 0T;
#pragma warning restore AL0432
            ToTransferHeader_PT.Modify();

            if ToTransferHeader_PT.Status = ToTransferHeader_PT.Status::Released then
                ToTransferHeader_PT.Status := ToTransferHeader_PT.Status::Open;
        end;

        InsertTransferLines_FN(FromDocNo, DocType_P, ToTransferHeader_PT, LinesWithoutQuantity_P);
    end;

    /// <summary>
    /// CopySalesHeaderComment_FN.
    /// </summary>
    /// <param name="FromSalesDocNo">Code[20].</param>
    /// <param name="FromDocType">Enum "Sales Comment Document Type".</param>
    /// <param name="ToSalesDocNo">Code[20].</param>
    /// <param name="ToDocType">Enum "Sales Comment Document Type".</param>
    procedure CopySalesHeaderComment_FN(FromSalesDocNo: Code[20]; FromDocType: Enum "Sales Comment Document Type"; ToSalesDocNo: Code[20]; ToDocType: Enum "Sales Comment Document Type")
    var
        FromSalesCommentLine: Record "Sales Comment Line";
        ToSalesCommentLine: Record "Sales Comment Line";
        NextLineNo: Integer;
    begin
        FromSalesCommentLine.Reset();
        FromSalesCommentLine.SetRange("Document Type", FromDocType);
        /*
        case FromDocType_P of
          FromDocType_P::Order:FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: Order);
          FromDocType_P::Invoice:FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: Invoice);
          FromDocType_P::"Credit Memo":FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: "Credit Memo");
          FromDocType_P::"Blanket Order":FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: "Blanket Order");
          FromDocType_P::"Return Order":FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: "Return Order");
          FromDocType_P::"Posted Shipment":FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: Shipment);
          FromDocType_P::"Posted Invoice":FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: "Posted Invoice");
          FromDocType_P::"Posted Credit Memo":FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: "Posted Credit Memo");
          FromDocType_P::"Posted Return Receipt":FromSalesCommentLine_LT.SetRange("Document Type",FromSalesCommentLine_LT."Document Type" :: "Posted Return Receipt");
        end;
        */
        FromSalesCommentLine.SetRange("No.", FromSalesDocNo);
        FromSalesCommentLine.SetRange("Document Line No.", 0);
        if FromSalesCommentLine.IsEmpty() then
            exit;

        ToSalesCommentLine.Reset();
        ToSalesCommentLine.SetRange("Document Type", ToDocType);
        ToSalesCommentLine.SetRange("No.", ToSalesDocNo);
        ToSalesCommentLine.SetRange("Document Line No.", 0);
        if ToSalesCommentLine.FindLast() then
            NextLineNo := ToSalesCommentLine."Line No." + 10000
        else
            NextLineNo := 10000;

        FromSalesCommentLine.FindSet();
        repeat
            ToSalesCommentLine.Reset();
            ToSalesCommentLine.Init();
            ToSalesCommentLine.TransferFields(FromSalesCommentLine);
            ToSalesCommentLine."Document Type" := ToDocType;
            ToSalesCommentLine."No." := ToSalesDocNo;
            ToSalesCommentLine."Document Line No." := 0;
            ToSalesCommentLine."Line No." := NextLineNo;
            ToSalesCommentLine.Insert();

            NextLineNo += 10000;
        until FromSalesCommentLine.Next() = 0;

    end;

    /// <summary>
    /// CopySalesLineComment_FN.
    /// </summary>
    /// <param name="FromSalesDocNo">Code[20].</param>
    /// <param name="FromSalesDocLineNo">Integer.</param>
    /// <param name="FromDocType">Enum "Sales Comment Document Type".</param>
    /// <param name="ToSalesDocNo">Code[20].</param>
    /// <param name="ToSalesDocLineNo">Integer.</param>
    /// <param name="ToDocType">Enum "Sales Comment Document Type".</param>
    procedure CopySalesLineComment_FN(FromSalesDocNo: Code[20]; FromSalesDocLineNo: Integer; FromDocType: Enum "Sales Comment Document Type"; ToSalesDocNo: Code[20]; ToSalesDocLineNo: Integer; ToDocType: Enum "Sales Comment Document Type")
    var
        FromSalesCommentLine: Record "Sales Comment Line";
        ToSalesCommentLine: Record "Sales Comment Line";
        NextLineNo: Integer;
    begin
        FromSalesCommentLine.Reset();

        // Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Shipment,Posted Invoice,Posted Credit Memo,Posted Return Receipt -->Comment Line
        FromSalesCommentLine.SetRange("Document Type", FromDocType); //FromDocType_P --> wird in Document Typ umgewandelt mit der neuen fkt DeferralTypeForSalesDoc vom Standard (deswegen direkt FIltern)
        FromSalesCommentLine.SetRange("No.", FromSalesDocNo);
        FromSalesCommentLine.SetRange("Document Line No.", FromSalesDocLineNo);
        if FromSalesCommentLine.IsEmpty() then
            exit;

        ToSalesCommentLine.Reset();
        ToSalesCommentLine.SetRange("Document Type", ToDocType);
        ToSalesCommentLine.SetRange("No.", ToSalesDocNo);
        ToSalesCommentLine.SetRange("Document Line No.", ToSalesDocLineNo);
        if ToSalesCommentLine.FindLast() then
            NextLineNo := ToSalesCommentLine."Line No." + 10000
        else
            NextLineNo := 10000;

        FromSalesCommentLine.FindSet();
        repeat
            ToSalesCommentLine.Reset();
            ToSalesCommentLine.Init();
            ToSalesCommentLine.TransferFields(FromSalesCommentLine);
            ToSalesCommentLine."Document Type" := ToDocType;
            ToSalesCommentLine."No." := ToSalesDocNo;
            ToSalesCommentLine."Document Line No." := ToSalesDocLineNo;
            ToSalesCommentLine."Line No." := NextLineNo;
            ToSalesCommentLine.Insert();

            NextLineNo += 10000;
        until FromSalesCommentLine.Next() = 0;
    end;

    /// <summary>
    /// InsertTransferLines_FN.
    /// </summary>
    /// <param name="FromDocNo">Code[20].</param>
    /// <param name="DocType_P">Option "Transfer Order","Transfer Shpt","Transfer Rcpt".</param>
    /// <param name="ToTransferHeader_PT">VAR Record "Transfer Header".</param>
    /// <param name="LinesWithoutQuantity_P">Boolean.</param>
    procedure InsertTransferLines_FN(FromDocNo: Code[20]; DocType_P: Option "Transfer Order","Transfer Shpt","Transfer Rcpt";
    var ToTransferHeader_PT: Record "Transfer Header"; LinesWithoutQuantity_P: Boolean)
    var
        FromTransferLine: Record "Transfer Line";
        ToTransferLine: Record "Transfer Line";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentLine: Record "Transfer Shipment Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        CopyTransferOrderTxt: Label 'Kopiere Umlagerungsauftrag';
    begin
        case DocType_P of
            DocType_P::"Transfer Order":
                begin
                    FromTransferLine.Reset();
                    FromTransferLine.SetRange("Document No.", FromDocNo);
                    FromTransferLine.SetFilter("Transfer-from Code", '<>%1', '');
                    if FromTransferLine.FindSet() then begin
                        Clear(BETFNDialogMgt);
                        BETFNDialogMgt.OpenDialog(FromTransferLine.Count(), CopyTransferOrderTxt);
                        repeat
                            BETFNDialogMgt.UpdateDialog(1);

                            ToTransferLine.Init();
                            ToTransferLine."Document No." := ToTransferHeader_PT."No.";
                            ToTransferLine."Line No." := FromTransferLine."Line No.";
                            ToTransferLine.Validate("Item No.", FromTransferLine."Item No.");
                            ToTransferLine.Validate("Variant Code", FromTransferLine."Variant Code");

                            if not LinesWithoutQuantity_P then
                                ToTransferLine.Validate(ToTransferLine.Quantity, 0)
                            else
                                ToTransferLine.Validate(Quantity, FromTransferLine.Quantity);

                            ToTransferLine.Insert(true);
                        until FromTransferLine.Next() = 0;
                        BETFNDialogMgt.CloseDialog();
                    end;
                end;

            DocType_P::"Transfer Shpt":
                begin
                    TransferShipmentLine.Reset();
                    TransferShipmentLine.SetRange("Document No.", FromDocNo);
                    FromTransferLine.SetFilter("Transfer-from Code", '<>%1', '');
                    if TransferShipmentLine.FindSet() then begin
                        Clear(BETFNDialogMgt);
                        BETFNDialogMgt.OpenDialog(TransferShipmentLine.Count(), CopyTransferOrderTxt);
                        repeat
                            BETFNDialogMgt.UpdateDialog(1);

                            ToTransferLine.Init();
                            ToTransferLine."Document No." := ToTransferHeader_PT."No.";
                            ToTransferLine."Line No." := TransferShipmentLine."Line No.";
                            ToTransferLine.Validate("Item No.", TransferShipmentLine."Item No.");
                            ToTransferLine.Validate("Variant Code", TransferShipmentLine."Variant Code");

                            if not LinesWithoutQuantity_P then
                                ToTransferLine.Validate(ToTransferLine.Quantity, 0)
                            else
                                ToTransferLine.Validate(Quantity, TransferShipmentLine.Quantity);

                            ToTransferLine.Insert(true);
                        until TransferShipmentLine.Next() = 0;
                        BETFNDialogMgt.CloseDialog();
                    end;
                end;

            DocType_P::"Transfer Rcpt":
                begin
                    TransferReceiptLine.Reset();
                    TransferReceiptLine.SetRange("Document No.", FromDocNo);
                    FromTransferLine.SetFilter("Transfer-from Code", '<>%1', '');
                    if TransferReceiptLine.FindSet() then begin
                        Clear(BETFNDialogMgt);
                        BETFNDialogMgt.OpenDialog(TransferReceiptLine.Count(), CopyTransferOrderTxt);
                        repeat
                            BETFNDialogMgt.UpdateDialog(1);

                            ToTransferLine.Init();
                            ToTransferLine."Document No." := ToTransferHeader_PT."No.";
                            ToTransferLine."Line No." := TransferReceiptLine."Line No.";
                            ToTransferLine.Validate("Item No.", TransferReceiptLine."Item No.");
                            ToTransferLine.Validate("Variant Code", TransferReceiptLine."Variant Code");

                            if not LinesWithoutQuantity_P then
                                ToTransferLine.Validate(ToTransferLine.Quantity, 0)
                            else
                                ToTransferLine.Validate(Quantity, TransferReceiptLine.Quantity);

                            ToTransferLine.Insert(true);
                        until TransferReceiptLine.Next() = 0;
                        BETFNDialogMgt.CloseDialog();
                    end;
                end;
        end;

        ToTransferLine.Reset();
        ToTransferLine.SetRange("Document No.", ToTransferHeader_PT."No.");
        ToTransferLine.SetRange("Item No.", '');
        ToTransferLine.DeleteAll(true);
    end;

    #region Invoice Correction
    internal procedure GetFNInvoiceCorrectionWithoutOrders(): Boolean
    var
        FNSetup: Record "BET FN Fashion Setup";
    begin
        if not FNSetup.Get() then
            Clear(FNSetup);

        exit(FNSetup."Disable Inv. Corr. with Orders");
    end;

    internal procedure SetCancellingPropertiesForCopyDocBuffer(var ToSalesHeader: Record "Sales Header")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        CopyDocMgtBuf: Codeunit "Copy Document Mgt. Buf";
        ReturnReason: Code[10];
        CorrLocation: Code[10];
        IsHandled: Boolean;
    begin
        CopyDocMgtBuf.ClearCopyDocCancelling();
        OnBeforeRetrieveCancellingProperties(ToSalesHeader, CorrLocation, ReturnReason, IsHandled);
        if not IsHandled then begin
            if not FashionSetup.Get() then
                exit;

            FashionSetup.TestField("Def. Return Reason Inv. Corr.");
            FashionSetup.TestField("Def. Inv. Correction Location");

            CorrLocation := FashionSetup."Def. Inv. Correction Location";
            ReturnReason := FashionSetup."Def. Return Reason Inv. Corr.";
        end;

        if (ReturnReason <> '') or (CorrLocation <> '') then
            CopyDocMgtBuf.SetCopyDocCancellingProperties(ReturnReason, CorrLocation);
    end;

    internal procedure SetLocationForCopyDocCancelling(var ToSalesLine: Record "Sales Line")
    var
        CopyDocMgtBuf: Codeunit "Copy Document Mgt. Buf";
        LocationCode: Code[10];
    begin
        if not CopyDocMgtBuf.GetIsCopyDocCancelling() then
            exit;

        LocationCode := CopyDocMgtBuf.GetCancellingLocation();
        if LocationCode <> '' then
            ToSalesLine.Validate("Location Code", LocationCode);
    end;

    internal procedure SetReturnReasonForCopyDocCancelling(var ToSalesLine: Record "Sales Line")
    var
        CopyDocMgtBuf: Codeunit "Copy Document Mgt. Buf";
        ReturnReasonCode: Code[10];
    begin
        if not ToSalesLine.IsCreditDocType() or not CopyDocMgtBuf.GetIsCopyDocCancelling() then
            exit;

        ReturnReasonCode := CopyDocMgtBuf.GetCancellingReturnReason();
        if ReturnReasonCode <> '' then
            ToSalesLine.Validate("Return Reason Code", ReturnReasonCode);
    end;
    #endregion Invoice Correction

    local procedure SalesDocCanReceiveTracking_FN(SalesHeader: Record "Sales Header"): Boolean
    begin
        exit(
          (SalesHeader."Document Type" <> SalesHeader."Document Type"::Quote) and
          (SalesHeader."Document Type" <> SalesHeader."Document Type"::"Blanket Order"));
    end;

    local procedure PurchaseDocCanReceiveTracking_FN(PurchaseHeader: Record "Purchase Header"): Boolean
    begin
        exit(
          (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Quote) and
          (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::"Blanket Order"));
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRetrieveCancellingProperties(var ToSalesHeader: Record "Sales Header"; var CorrLocation: Code[10]; var ReturnReason: Code[10]; var IsHandled: Boolean)
    begin
    end;
}

