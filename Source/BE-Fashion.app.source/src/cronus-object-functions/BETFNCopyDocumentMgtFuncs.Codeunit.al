/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138687 "BET FN Copy Document Mgt Funcs"
{


    var
        TransferOldExtLines: Codeunit "Transfer Old Ext. Text Lines";
        CreateToHeader: Boolean;
        IncludeHeader: Boolean;
        EnterDocNoTxt: Label 'Please enter a Document No.';
        SelectPostedShipmentQst: Label 'The posted sales invoice %1 covers more than one shipment of linked assembly orders that potentially have different assembly components. Select Posted Shipment as document type, and then select a specific shipment of assembled items.', Comment = '%1';

    /// <summary>
    /// FillFNFieldsOnAfterInitSalesLine.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure FillFNFieldsOnAfterInitSalesLine(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 18.07.19 aus COD6620 Fkt. InitSalesLineFields
        SalesLine_PT."Prepmt. Amt. Incl. VAT" := 0;
    end;

    /// <summary>
    /// ValidateAgentNoOnSalesLine.
    /// </summary>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    procedure ValidateAgentNoOnSalesLine(var ToSalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. RecalculateSalesLine
        // [commission]
        ToSalesLine_PT.Validate("BET FN Agent No");
    end;

    /// <summary>
    /// ValidateAgentNoOnPurchLine.
    /// </summary>
    /// <param name="ToPurchLine_PT">VAR Record "Purchase Line".</param>
    procedure ValidateAgentNoOnPurchLine(var ToPurchLine_PT: Record "Purchase Line")
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. RecalculatePurchLine
        // [commission]
        ToPurchLine_PT.Validate("BET FN Agent No");
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForBuffer.
    /// </summary>
    /// <param name="FromSalesShptLine_PT">VAR Record "Sales Shipment Line".</param>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="RecalculateLines_P">Boolean.</param>
    procedure CopySalesPstdDocCommToDocCommForBuffer(var FromSalesShptLine_PT: Record "Sales Shipment Line"; var ToSalesLine_PT: Record "Sales Line"; RecalculateLines_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesShptLinesToDoc
        // [commission]
        if not RecalculateLines_P then
            CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromSalesShptLine_PT."Document No.", FromSalesShptLine_PT."Line No.", ToSalesLine_PT);
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForSalesLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="FromSalesInvLine_PT">Record "Sales Invoice Line".</param>
    /// <param name="RecalculateLines_P">Boolean.</param>
    /// <param name="ToSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="FromSalesLineBuf_PT">Record "Sales Line".</param>
    procedure CopySalesPstdDocCommToDocCommForSalesLineBuffer(var ToSalesLine_PT: Record "Sales Line"; FromSalesInvLine_PT: Record "Sales Invoice Line"; RecalculateLines_P: Boolean; ToSalesHeader_PT: Record "Sales Header"; FromSalesLineBuf_PT: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesInvLinesToDoc
        // [commission] 
        if (FromSalesLineBuf_PT.Type = FromSalesLineBuf_PT.Type::Item) and (FromSalesLineBuf_PT.Quantity <> 0) and SalesDocCanReceiveTracking_FN(ToSalesHeader_PT) then
            if not RecalculateLines_P then begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromSalesInvLine_PT."Document No.", FromSalesInvLine_PT."Line No.", ToSalesLine_PT);
            end;
    end;

    /// <summary>
    /// CopySalesCommentLineForSalesLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="FromSalesInvLine_PT">Record "Sales Invoice Line".</param>
    /// <param name="RecalculateLines_P">Boolean.</param>
    /// <param name="ToSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="FromSalesLineBuf_PT">Record "Sales Line".</param>
    procedure CopySalesCommentLineForSalesLineBuffer(var ToSalesLine_PT: Record "Sales Line"; FromSalesInvLine_PT: Record "Sales Invoice Line"; RecalculateLines_P: Boolean; ToSalesHeader_PT: Record "Sales Header"; FromSalesLineBuf_PT: Record "Sales Line")
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesInvLinesToDoc
        // [commission] 
        if (FromSalesLineBuf_PT.Type = FromSalesLineBuf_PT.Type::Item) and (FromSalesLineBuf_PT.Quantity <> 0) and SalesDocCanReceiveTracking_FN(ToSalesHeader_PT) then
            CopySalesLineComment_FN(FromSalesInvLine_PT."Document No.", FromSalesInvLine_PT."Line No.", "Sales Comment Document Type"::"Posted Invoice", ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForSalesCrMemoLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="FromSalesCrMemoLine_PT">Record "Sales Cr.Memo Line".</param>
    /// <param name="RecalculateLines_P">Boolean.</param>
    /// <param name="ToSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="FromSalesLineBuf_PT">Record "Sales Line".</param>
    procedure CopySalesPstdDocCommToDocCommForSalesCrMemoLineBuffer(var ToSalesLine_PT: Record "Sales Line"; FromSalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; RecalculateLines_P: Boolean; ToSalesHeader_PT: Record "Sales Header"; FromSalesLineBuf_PT: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesCrMemoLinesToDoc
        // [commission]
        if (FromSalesLineBuf_PT.Type = FromSalesLineBuf_PT.Type::Item) and (FromSalesLineBuf_PT.Quantity <> 0) then
            if not RecalculateLines_P then begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromSalesCrMemoLine_PT."Document No.", FromSalesCrMemoLine_PT."Line No.", ToSalesLine_PT);
            end;
    end;

    /// <summary>
    /// CopySalesLineCommentForSalesCrMemoLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="FromSalesCrMemoLine_PT">Record "Sales Cr.Memo Line".</param>
    /// <param name="ToSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="FromSalesLineBuf_PT">Record "Sales Line".</param>
    procedure CopySalesLineCommentForSalesCrMemoLineBuffer(var ToSalesLine_PT: Record "Sales Line"; FromSalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; ToSalesHeader_PT: Record "Sales Header"; FromSalesLineBuf_PT: Record "Sales Line")
    begin
        if (FromSalesLineBuf_PT.Type = FromSalesLineBuf_PT.Type::Item) and (FromSalesLineBuf_PT.Quantity <> 0) then
            CopySalesLineComment_FN(FromSalesCrMemoLine_PT."Document No.", FromSalesCrMemoLine_PT."Line No.", "Sales Comment Document Type"::"Posted Credit Memo", ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocCommForReturnRcptLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="FromReturnRcptLine_PT">Record "Return Receipt Line".</param>
    /// <param name="RecalculateLines_P">Boolean.</param>
    /// <param name="ToSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="CopyItemTrkg_P">Boolean.</param>
    procedure CopySalesPstdDocCommToDocCommForReturnRcptLineBuffer(var ToSalesLine_PT: Record "Sales Line"; FromReturnRcptLine_PT: Record "Return Receipt Line"; RecalculateLines_P: Boolean; ToSalesHeader_PT: Record "Sales Header"; CopyItemTrkg_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopySalesReturnRcptLinesToDoc
        // [commission]
        if CopyItemTrkg_P then
            if not RecalculateLines_P then begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromReturnRcptLine_PT."Document No.", FromReturnRcptLine_PT."Line No.", ToSalesLine_PT);
            end;
    end;


    /// <summary>
    /// CopySalesLineCommentForReturnRcptLineBuffer.
    /// </summary>
    /// <param name="ToSalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="FromReturnRcptLine_PT">Record "Return Receipt Line".</param>
    /// <param name="ToSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="CopyItemTrkg_P">Boolean.</param>
    procedure CopySalesLineCommentForReturnRcptLineBuffer(var ToSalesLine_PT: Record "Sales Line"; FromReturnRcptLine_PT: Record "Return Receipt Line"; ToSalesHeader_PT: Record "Sales Header"; CopyItemTrkg_P: Boolean)
    begin
        if CopyItemTrkg_P then
            CopySalesLineComment_FN(FromReturnRcptLine_PT."Document No.", FromReturnRcptLine_PT."Line No.", "Sales Comment Document Type"::"Posted Return Receipt", ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");  // Fashion BEDAV SF 18.02.16
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromPurchRcptLineBuffer.
    /// </summary>
    /// <param name="ToPurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="FromPurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    /// <param name="RecalculateLines_P">Boolean.</param>
    /// <param name="CopyItemTrkg_P">Boolean.</param>
    procedure CopyPurchPstdDocCommToDocCommFromPurchRcptLineBuffer(var ToPurchLine_PT: Record "Purchase Line"; FromPurchRcptLine_PT: Record "Purch. Rcpt. Line"; RecalculateLines_P: Boolean; CopyItemTrkg_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchRcptLinesToDoc
        // [commission]
        if CopyItemTrkg_P then
            if not RecalculateLines_P then
                CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromPurchRcptLine_PT."Document No.", FromPurchRcptLine_PT."Line No.", ToPurchLine_PT);
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromPurchLineBuffer.
    /// </summary>
    /// <param name="ToPurchLine">VAR Record "Purchase Line".</param>
    /// <param name="FromPurchInvLine">Record "Purch. Inv. Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="ToPurchHeader">Record "Purchase Header".</param>
    /// <param name="FromPurchLineBuf">Record "Purchase Line".</param>
    procedure CopyPurchPstdDocCommToDocCommFromPurchLineBuffer(var ToPurchLine: Record "Purchase Line"; FromPurchInvLine: Record "Purch. Inv. Line"; RecalculateLines: Boolean; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchInvLinesToDoc
        // [commission]
        if (FromPurchLineBuf.Type = FromPurchLineBuf.Type::Item) and (FromPurchLineBuf.Quantity <> 0) and (FromPurchLineBuf."Prod. Order No." = '') and
              PurchaseDocCanReceiveTracking_FN(ToPurchHeader)
        then
            if not RecalculateLines then begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromPurchInvLine."Document No.", FromPurchInvLine."Line No.", ToPurchLine);
            end;
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromPurchCrMemoLineBuffer.
    /// </summary>
    /// <param name="ToPurchLine">VAR Record "Purchase Line".</param>
    /// <param name="FromPurchCrMemoLine">Record "Purch. Cr. Memo Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="FromPurchLineBuf">Record "Purchase Line".</param>
    procedure CopyPurchPstdDocCommToDocCommFromPurchCrMemoLineBuffer(var ToPurchLine: Record "Purchase Line"; FromPurchCrMemoLine: Record "Purch. Cr. Memo Line"; RecalculateLines: Boolean; FromPurchLineBuf: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchCrMemoLinesToDoc
        // [commission]
        if (FromPurchLineBuf.Type = FromPurchLineBuf.Type::Item) and (FromPurchLineBuf.Quantity <> 0) and (FromPurchLineBuf."Prod. Order No." = '') then
            if not RecalculateLines then
                CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromPurchCrMemoLine."Document No.", FromPurchCrMemoLine."Line No.", ToPurchLine);
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocCommFromReturnShptLineBuffer.
    /// </summary>
    /// <param name="ToPurchLine">VAR Record "Purchase Line".</param>
    /// <param name="FromReturnShptLine">Record "Return Shipment Line".</param>
    /// <param name="RecalculateLines">Boolean.</param>
    /// <param name="CopyItemTrkg_P">Boolean.</param>
    procedure CopyPurchPstdDocCommToDocCommFromReturnShptLineBuffer(var ToPurchLine: Record "Purchase Line"; FromReturnShptLine: Record "Return Shipment Line"; RecalculateLines: Boolean; CopyItemTrkg_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchReturnShptLinesToDoc
        // [commission]
        if CopyItemTrkg_P then
            if not RecalculateLines then
                CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromReturnShptLine."Document No.", FromReturnShptLine."Line No.", ToPurchLine);
    end;

    /// <summary>
    /// SetCopyOnlyHeader_FN.
    /// </summary>
    /// <param name="CopyOnlyHeader_P">Boolean.</param>
    procedure SetCopyOnlyHeader_FN(CopyOnlyHeader_P: Boolean)
    begin
        // beterna CLI 18.07.19 aus COD6620
        //CopyOnlyHeader_G := CopyOnlyHeader_P;
    end;

    /// <summary>
    /// ClearPurchLineFashionFields_FN.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    procedure ClearPurchLineFashionFields_FN(var PurchLine_PT: Record "Purchase Line")
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // beterna CLI 18.07.19 aus COD6620
        if BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then begin
            PurchLine_PT."Over-Receipt Code" := '';
            PurchLine_PT."Over-Receipt Quantity" := 0;
        end else begin
#pragma warning disable AL0432
            PurchLine_PT."BET FN Quantity To Overship" := 0;
            PurchLine_PT."BET FN Quantity Overshipped" := 0;
#pragma warning restore AL0432
        end;

        PurchLine_PT."BET FN Attached To Order No" := '';
        PurchLine_PT."BET FN Cancel Posting" := false;
        PurchLine_PT."BET FN Canceled" := false;
        PurchLine_PT."BET FN Cancel Date" := 0D;
        PurchLine_PT."BET FN Canceled Quantity" := 0;
        PurchLine_PT."BET FN Cancel User" := '';

        // [commission]
        //PurchLine_PT."Agent No." := '';
        PurchLine_PT."BET FN Commission Code" := '';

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
        PurchLine_PT."BET FN Cancel Reason Code" := '';
        PurchLine_PT."BET FN Canceled Amount LCY" := 0;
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
    end;

    /// <summary>
    /// ClearPurchHeadFashionFields_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">VAR Record "Purchase Header".</param>
    procedure ClearPurchHeadFashionFields_FN(var PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna CLI 18.07.19 aus COD6620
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
        PurchHeader_PT."BET FN Component Prov Doc No" := '';    // beterna MTH 25.07.18
        PurchHeader_PT."BET FN Created From Commission" := false;

        PurchHeader_PT."BET FN IC Drop Shipping" := false;
    end;

    /// <summary>
    /// ClearSalesHeadFashionFields_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure ClearSalesHeadFashionFields_FN(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna CLI 18.07.19 aus COD6620
        SalesHeader_PT."BET FN Allocation Document No" := '';

        // [distribution]
        SalesHeader_PT."BET FN Block Order" := false;
        SalesHeader_PT."BET FN Attached To Blk Ord No" := '';
        SalesHeader_PT."BET FN From Return Order No" := '';

        SalesHeader_PT."BET FN Deleted Manually" := false;

        if SalesHeader_PT."BET FN Intercompany Source No" <> '' then
            SalesHeader_PT."BET FN IC Drop Shipping" := false;
        SalesHeader_PT."BET FN ICDS Company Name" := '';
        SalesHeader_PT."BET FN ICDS Sales Doc. No." := '';
        SalesHeader_PT."BET FN Final Customer No." := '';

        // [intercompany]
        SalesHeader_PT."BET FN Intercompany Source Co" := '';
        SalesHeader_PT."BET FN Intercompany Src Subt" := 0;
        SalesHeader_PT."BET FN Intercompany Source No" := '';
        SalesHeader_PT."BET FN Intercompany Transac No" := 0;

        // [commission]
        SalesHeader_PT."BET FN Component Prov Doc No" := '';    // beterna MTH 25.07.18
        SalesHeader_PT."BET FN Created From Commission" := false;
    end;

    /// <summary>
    /// ClearSalesLineFashionFields_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure ClearSalesLineFashionFields_FN(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 18.07.19 aus COD6620
        SalesLine_PT."BET FN Amount LCY" := 0;
        //"Order Season" := ''; // beterna BL 16.05.2017
        //"Order Type (variable)" := ''; // beterna BL 16.05.2017
        SalesLine_PT."BET FN Attached To Item Line" := 0;
        //"Agent No." := '';     // [commission]
        SalesLine_PT."BET FN Option Order" := false;
        SalesLine_PT."BET FN Option Order End Date" := 0D;
        //"Customer Type" := 0; // beterna BL 16.05.2017
        //"Commission Code" := '';     // [commission] // beterna BL 16.05.2017
        //"Order Date" := 0D; // beterna BL 16.05.2017
        SalesLine_PT."BET FN Canceled" := false;
        SalesLine_PT."BET FN Cancel Date" := 0D;
        SalesLine_PT."BET FN Canceled Quantity" := 0;
        //"Due Date" := 0D; // beterna BL 16.05.2017
        SalesLine_PT."BET FN Quantity To Package" := 0;
        SalesLine_PT."BET FN Quantity To Pkg Base" := 0;

        // [distribution]
        SalesLine_PT."BET FN Block Order Quantity" := 0;
        SalesLine_PT."BET FN Attached To Blk Ord No" := '';
        SalesLine_PT."BET FN Attached To Blk Ord Ln" := 0;

        SalesLine_PT."BET FN Cancel Reason Code" := '';
        SalesLine_PT."BET FN Canceled Amount LCY" := 0;
        SalesLine_PT."BET FN Substitute Order No" := '';
        SalesLine_PT."BET FN Substitute Order Ln No" := 0;
        SalesLine_PT."BET FN From Return Order No" := '';
        SalesLine_PT."BET FN From Return Order Ln No" := 0;
        SalesLine_PT."BET FN Price From Sales Inv No" := '';
        SalesLine_PT."BET FN Pr Frm Sales Inv Ln No" := 0;
        SalesLine_PT."BET FN Net Outstanding Amount" := 0;
        SalesLine_PT."BET FN Net Outstanding Amt LCY" := 0;
        SalesLine_PT."BET FN Latest Shipment Date" := 0D;
        //"Block Order" := false; // beterna BL 16.05.2017
        SalesLine_PT."BET FN Invoice Disc Amt LCY" := 0;


        // beterna MTH 25.07.18...
        SalesLine_PT."BET FN Component Prov Doc No" := '';
        SalesLine_PT."BET FN Component Prov Line No" := 0;
        // ...beterna MTH 25.07.18

        // [intercompany]...
        SalesLine_PT."BET FN Intercompany Source Co" := '';
        SalesLine_PT."BET FN Intercompany Src Subt" := 0;
        SalesLine_PT."BET FN Intercompany Source No" := '';
        SalesLine_PT."BET FN Intercompany Src Ln No" := 0;
        // ...[intercompany]

        SalesLine_PT."BET FN ICDS Company Name" := '';
        SalesLine_PT."BET FN ICDS Sales Doc. No." := '';
        SalesLine_PT."BET FN ICDS Sales Doc. L. No." := 0;
    end;

    /// <summary>
    /// CopyTransferDocument_FN.
    /// </summary>
    /// <param name="FromDocNo">Code[20].</param>
    /// <param name="DocType_P">Option "Transfer Order","Transfer Shpt","Transfer Rcpt.".</param>
    /// <param name="ToTransferHeader_PT">VAR Record "Transfer Header".</param>
    /// <param name="LinesWithoutQuantity_P">Boolean.</param>
    procedure CopyTransferDocument_FN(FromDocNo: Code[20]; DocType_P: Option "Transfer Order","Transfer Shpt","Transfer Rcpt."; var ToTransferHeader_PT: Record "Transfer Header"; LinesWithoutQuantity_P: Boolean)
    var
        FromTransferHeader_LT: Record "Transfer Header";
        ToTransferLine_LT: Record "Transfer Line";
        FromTransferRcptHeader_LT: Record "Transfer Receipt Header";
        FromTransferShptHeader_LT: Record "Transfer Shipment Header";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        // beterna CLI 18.07.19 aus COD6620
        if not CreateToHeader then begin
            ToTransferHeader_PT.TestField(ToTransferHeader_PT.Status, ToTransferHeader_PT.Status::Open);
            if FromDocNo = '' then
                Error(EnterDocNoTxt);
            ToTransferHeader_PT.Find();
        end;
        TransferOldExtLines.ClearLineNumbers();
        // FromTransferHeader_LT.Get(FromDocNo);
        ToTransferLine_LT.LockTable();
        ToTransferLine_LT.SetRange("Document No.", ToTransferHeader_PT."No.");
        if IncludeHeader then
            if ToTransferLine_LT.Find('-') then begin
                Commit();
                if not
                   ConfirmManagement.GetResponse(StrSubstNo(SelectPostedShipmentQst, ToTransferHeader_PT."No."), true)
                then
                    exit;
                ToTransferLine_LT.DeleteAll(true);
            end;

        if not ToTransferHeader_PT.RecordLevelLocking() then
            ToTransferHeader_PT.LockTable(true, true);

        if IncludeHeader then begin

            case DocType_P of

                DocType_P::"Transfer Order":
                    begin
                        FromTransferHeader_LT.Get(FromDocNo);
                        ToTransferHeader_PT.Validate("Transfer-from Code", FromTransferHeader_LT."Transfer-from Code");
                        ToTransferHeader_PT.Validate("Transfer-to Code", FromTransferHeader_LT."Transfer-to Code");
                        ToTransferHeader_PT.Validate("In-Transit Code", FromTransferHeader_LT."In-Transit Code");
                    end;
                DocType_P::"Transfer Shpt":
                    begin
                        FromTransferShptHeader_LT.Get(FromDocNo);
                        ToTransferHeader_PT.Validate("Transfer-from Code", FromTransferShptHeader_LT."Transfer-from Code");
                        ToTransferHeader_PT.Validate("Transfer-to Code", FromTransferShptHeader_LT."Transfer-to Code");
                        ToTransferHeader_PT.Validate("In-Transit Code", FromTransferShptHeader_LT."In-Transit Code");
                    end;
                DocType_P::"Transfer Rcpt.":
                    begin
                        FromTransferRcptHeader_LT.Get(FromDocNo);
                        ToTransferHeader_PT.Validate("Transfer-from Code", FromTransferRcptHeader_LT."Transfer-from Code");
                        ToTransferHeader_PT.Validate("Transfer-to Code", FromTransferRcptHeader_LT."Transfer-to Code");
                        ToTransferHeader_PT.Validate("In-Transit Code", FromTransferRcptHeader_LT."In-Transit Code");
                    end;
            end;

            ToTransferHeader_PT."Shipment Date" := WorkDate();
            ToTransferHeader_PT."Receipt Date" := WorkDate();
            ToTransferHeader_PT."Assigned User ID" := '';
            ToTransferHeader_PT."BET FN Creation Date" := 0D;
            ToTransferHeader_PT."BET FN Creation Time" := 0T;

            ToTransferHeader_PT.Modify();

            if ToTransferHeader_PT.Status = ToTransferHeader_PT.Status::Released then
                ToTransferHeader_PT.Status := ToTransferHeader_PT.Status::Open;
        end;

        InsertTransferLines_FN(FromDocNo, DocType_P, ToTransferHeader_PT, LinesWithoutQuantity_P);

    end;

    /// <summary>
    /// CopySalesHeaderComment_FN.
    /// </summary>
    /// <param name="FromSalesDocNo_P">Code[20].</param>
    /// <param name="FromDocType_P">Enum "Sales Comment Document Type".</param>
    /// <param name="ToSalesDocNo_P">Code[20].</param>
    /// <param name="ToDocType_P">Enum "Sales Comment Document Type".</param>
    procedure CopySalesHeaderComment_FN(FromSalesDocNo_P: Code[20]; FromDocType_P: Enum "Sales Comment Document Type"; ToSalesDocNo_P: Code[20]; ToDocType_P: Enum "Sales Comment Document Type")
    var
        FromSalesCommentLine_LT: Record "Sales Comment Line";
        ToSalesCommentLine_LT: Record "Sales Comment Line";
        NextLineNo_L: Integer;
    begin
        // beterna CLI 18.07.19 aus COD6620
        // Fashion BEDAV SF 18.02.16...
        FromSalesCommentLine_LT.Reset();
        FromSalesCommentLine_LT.SetRange("Document Type", FromDocType_P);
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
        FromSalesCommentLine_LT.SetRange("No.", FromSalesDocNo_P);
        FromSalesCommentLine_LT.SetRange("Document Line No.", 0);
        if FromSalesCommentLine_LT.IsEmpty() then
            exit;

        ToSalesCommentLine_LT.Reset();
        ToSalesCommentLine_LT.SetRange("Document Type", ToDocType_P);
        ToSalesCommentLine_LT.SetRange("No.", ToSalesDocNo_P);
        ToSalesCommentLine_LT.SetRange("Document Line No.", 0);
        if ToSalesCommentLine_LT.FindLast() then
            NextLineNo_L := ToSalesCommentLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        FromSalesCommentLine_LT.FindSet();
        repeat
            ToSalesCommentLine_LT.Reset();
            ToSalesCommentLine_LT.Init();
            ToSalesCommentLine_LT.TransferFields(FromSalesCommentLine_LT);
            ToSalesCommentLine_LT."Document Type" := ToDocType_P;
            ToSalesCommentLine_LT."No." := ToSalesDocNo_P;
            ToSalesCommentLine_LT."Document Line No." := 0;
            ToSalesCommentLine_LT."Line No." := NextLineNo_L;
            ToSalesCommentLine_LT.Insert();

            NextLineNo_L += 10000;
        until FromSalesCommentLine_LT.Next() = 0;

    end;

    /// <summary>
    /// CopySalesLineComment_FN.
    /// </summary>
    /// <param name="FromSalesDocNo_P">Code[20].</param>
    /// <param name="FromSalesDocLineNo_P">Integer.</param>
    /// <param name="FromDocType_P">Enum "Sales Comment Document Type".</param>
    /// <param name="ToSalesDocNo_P">Code[20].</param>
    /// <param name="ToSalesDocLineNo_P">Integer.</param>
    /// <param name="ToDocType_P">Enum "Sales Comment Document Type".</param>
    procedure CopySalesLineComment_FN(FromSalesDocNo_P: Code[20]; FromSalesDocLineNo_P: Integer; FromDocType_P: Enum "Sales Comment Document Type"; ToSalesDocNo_P: Code[20]; ToSalesDocLineNo_P: Integer; ToDocType_P: Enum "Sales Comment Document Type")
    var
        FromSalesCommentLine_LT: Record "Sales Comment Line";
        ToSalesCommentLine_LT: Record "Sales Comment Line";
        NextLineNo_L: Integer;
    begin
        // beterna CLI 18.07.19 aus COD6620
        // Fashion BEDAV SF 18.02.16...
        FromSalesCommentLine_LT.Reset();

        // Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Shipment,Posted Invoice,Posted Credit Memo,Posted Return Receipt -->Comment Line
        FromSalesCommentLine_LT.SetRange("Document Type", FromDocType_P); //FromDocType_P --> wird in Document Typ umgewandelt mit der neuen fkt DeferralTypeForSalesDoc vom Standard (deswegen direkt FIltern)
        FromSalesCommentLine_LT.SetRange("No.", FromSalesDocNo_P);
        FromSalesCommentLine_LT.SetRange("Document Line No.", FromSalesDocLineNo_P);
        if FromSalesCommentLine_LT.IsEmpty() then
            exit;

        ToSalesCommentLine_LT.Reset();
        ToSalesCommentLine_LT.SetRange("Document Type", ToDocType_P);
        ToSalesCommentLine_LT.SetRange("No.", ToSalesDocNo_P);
        ToSalesCommentLine_LT.SetRange("Document Line No.", ToSalesDocLineNo_P);
        if ToSalesCommentLine_LT.FindLast() then
            NextLineNo_L := ToSalesCommentLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        FromSalesCommentLine_LT.FindSet();
        repeat
            ToSalesCommentLine_LT.Reset();
            ToSalesCommentLine_LT.Init();
            ToSalesCommentLine_LT.TransferFields(FromSalesCommentLine_LT);
            ToSalesCommentLine_LT."Document Type" := ToDocType_P;
            ToSalesCommentLine_LT."No." := ToSalesDocNo_P;
            ToSalesCommentLine_LT."Document Line No." := ToSalesDocLineNo_P;
            ToSalesCommentLine_LT."Line No." := NextLineNo_L;
            ToSalesCommentLine_LT.Insert();

            NextLineNo_L += 10000;
        until FromSalesCommentLine_LT.Next() = 0;
    end;

    /// <summary>
    /// InsertTransferLines_FN.
    /// </summary>
    /// <param name="FromDocNo_P">Code[20].</param>
    /// <param name="DocType_P">Option "Transfer Order","Transfer Shpt","Transfer Rcpt".</param>
    /// <param name="ToTransferHeader_PT">VAR Record "Transfer Header".</param>
    /// <param name="LinesWithoutQuantity_P">Boolean.</param>
    procedure InsertTransferLines_FN(FromDocNo_P: Code[20]; DocType_P: Option "Transfer Order","Transfer Shpt","Transfer Rcpt"; var ToTransferHeader_PT: Record "Transfer Header"; LinesWithoutQuantity_P: Boolean)
    var
        FromTransferLine_LT: Record "Transfer Line";
        ToTransferLine_LT: Record "Transfer Line";
        FromTransferRcptLine_LT: Record "Transfer Receipt Line";
        FromTransferShptLine_LT: Record "Transfer Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CopyTransferOrderTxt: Label 'Kopiere Umlagerungsauftrag';
    begin
        // beterna CLI 18.07.19 aus COD6620
        case DocType_P of
            DocType_P::"Transfer Order":
                begin
                    FromTransferLine_LT.Reset();
                    FromTransferLine_LT.SetRange("Document No.", FromDocNo_P);
                    FromTransferLine_LT.SetFilter("Transfer-from Code", '<>%1', '');
                    if FromTransferLine_LT.FindSet() then begin
                        Clear(DialogMgt_LC);
                        DialogMgt_LC.OpenDialog(FromTransferLine_LT.Count(), CopyTransferOrderTxt);
                        repeat
                            DialogMgt_LC.UpdateDialog(1);

                            ToTransferLine_LT.Init();
                            ToTransferLine_LT."Document No." := ToTransferHeader_PT."No.";
                            ToTransferLine_LT."Line No." := FromTransferLine_LT."Line No.";
                            ToTransferLine_LT.Validate("Item No.", FromTransferLine_LT."Item No.");
                            ToTransferLine_LT.Validate("Variant Code", FromTransferLine_LT."Variant Code");

                            if not LinesWithoutQuantity_P then
                                ToTransferLine_LT.Validate(ToTransferLine_LT.Quantity, 0)
                            else
                                ToTransferLine_LT.Validate(Quantity, FromTransferLine_LT.Quantity);

                            ToTransferLine_LT.Insert(true);
                        until FromTransferLine_LT.Next() = 0;
                        DialogMgt_LC.CloseDialog();
                    end;
                end;

            DocType_P::"Transfer Shpt":
                begin
                    FromTransferShptLine_LT.Reset();
                    FromTransferShptLine_LT.SetRange("Document No.", FromDocNo_P);
                    FromTransferLine_LT.SetFilter("Transfer-from Code", '<>%1', '');
                    if FromTransferShptLine_LT.FindSet() then begin
                        Clear(DialogMgt_LC);
                        DialogMgt_LC.OpenDialog(FromTransferShptLine_LT.Count(), CopyTransferOrderTxt);
                        repeat
                            DialogMgt_LC.UpdateDialog(1);

                            ToTransferLine_LT.Init();
                            ToTransferLine_LT."Document No." := ToTransferHeader_PT."No.";
                            ToTransferLine_LT."Line No." := FromTransferShptLine_LT."Line No.";
                            ToTransferLine_LT.Validate("Item No.", FromTransferShptLine_LT."Item No.");
                            ToTransferLine_LT.Validate("Variant Code", FromTransferShptLine_LT."Variant Code");

                            if not LinesWithoutQuantity_P then
                                ToTransferLine_LT.Validate(ToTransferLine_LT.Quantity, 0)
                            else
                                ToTransferLine_LT.Validate(Quantity, FromTransferShptLine_LT.Quantity);

                            ToTransferLine_LT.Insert(true);
                        until FromTransferShptLine_LT.Next() = 0;
                        DialogMgt_LC.CloseDialog();
                    end;
                end;

            DocType_P::"Transfer Rcpt":
                begin
                    FromTransferRcptLine_LT.Reset();
                    FromTransferRcptLine_LT.SetRange("Document No.", FromDocNo_P);
                    FromTransferLine_LT.SetFilter("Transfer-from Code", '<>%1', '');
                    if FromTransferRcptLine_LT.FindSet() then begin
                        Clear(DialogMgt_LC);
                        DialogMgt_LC.OpenDialog(FromTransferRcptLine_LT.Count(), CopyTransferOrderTxt);
                        repeat
                            DialogMgt_LC.UpdateDialog(1);

                            ToTransferLine_LT.Init();
                            ToTransferLine_LT."Document No." := ToTransferHeader_PT."No.";
                            ToTransferLine_LT."Line No." := FromTransferRcptLine_LT."Line No.";
                            ToTransferLine_LT.Validate("Item No.", FromTransferRcptLine_LT."Item No.");
                            ToTransferLine_LT.Validate("Variant Code", FromTransferRcptLine_LT."Variant Code");

                            if not LinesWithoutQuantity_P then
                                ToTransferLine_LT.Validate(ToTransferLine_LT.Quantity, 0)
                            else
                                ToTransferLine_LT.Validate(Quantity, FromTransferRcptLine_LT.Quantity);

                            ToTransferLine_LT.Insert(true);
                        until FromTransferRcptLine_LT.Next() = 0;
                        DialogMgt_LC.CloseDialog();
                    end;
                end;
        end;

        ToTransferLine_LT.Reset();
        ToTransferLine_LT.SetRange("Document No.", ToTransferHeader_PT."No.");
        ToTransferLine_LT.SetRange("Item No.", '');
        ToTransferLine_LT.DeleteAll(true);
    end;

    local procedure SalesDocCanReceiveTracking_FN(SalesHeader_PT: Record "Sales Header"): Boolean
    begin
        // beterna CLI 22.07.19 aus COD6620
        exit(
          (SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Quote) and
          (SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::"Blanket Order"));
    end;

    local procedure PurchaseDocCanReceiveTracking_FN(PurchaseHeader_PT: Record "Purchase Header"): Boolean
    begin
        // beterna CLI 23.07.19 aus COD6620
        exit(
          (PurchaseHeader_PT."Document Type" <> PurchaseHeader_PT."Document Type"::Quote) and
          (PurchaseHeader_PT."Document Type" <> PurchaseHeader_PT."Document Type"::"Blanket Order"));
    end;
}

