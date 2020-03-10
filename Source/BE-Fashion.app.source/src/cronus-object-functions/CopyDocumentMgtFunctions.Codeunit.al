codeunit 5138687 "Copy Document Mgt. Functions"
{
    // Fashion BC,IC,PROV
    // 
    // BEDAV SF 20.03.15 CopyTransferDocument_FN, InsertTransferLines_FN
    // BEDAV SF 17.04.15 BC
    // BEDAV SF 18.02.16 new fkt. CopySalesHeaderComment,CopySalesLineComment
    // BEDAV SF 19.02.16 fkt. ClearPurchLineFashionFields_FN eingebunden
    // BEDAV CZ 24.05.15 Fkt. ClearSalesEDIFields_FN,ClearPurchEDIFields_FN gel÷scht
    // beterna BL 16.05.2017 : Fkt. ClearSalesLineFashionFields_FN ang. (#915)
    // beterna MTH 25.07.18 KBS
    // beterna CLI 18.07.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD6620 ausgelagert
    // beterna CLI 22.07.19 Code-Isolierung: FN-Code aus COD6620 ausgelagert
    // beterna CLI 23.07.19 Code-Isolierung: FN-Code aus COD6620 ausgelagert


    trigger OnRun()
    begin
    end;

    var
        TransferOldExtLines: Codeunit "Transfer Old Ext. Text Lines";
        CreateToHeader: Boolean;
        IncludeHeader: Boolean;
        SelectPostedShipmentQst: Label 'The posted sales invoice %1 covers more than one shipment of linked assembly orders that potentially have different assembly components. Select Posted Shipment as document type, and then select a specific shipment of assembled items.', Comment = '%1';
        EnterDocNoTxt: Label 'Please enter a Document No.';

    [Scope('OnPrem')]
    procedure OnAfterInitSalesLineFields_FN(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 18.07.19 aus COD6620 Fkt. InitSalesLineFields
        SalesLine_PT."Prepmt. Amt. Incl. VAT" := 0;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeCopySalesInvLinesToBuffer_FN(var FromSalesLine_PT: Record "Sales Line"; var FromSalesInvLine_PT: Record "Sales Invoice Line")
    begin
        // beterna CLI 18.07.19 aus COD6620 Fkt. CopySalesInvLinesToDoc
        // Fashion BEDAV BC SF 17.04.15
        FromSalesLine_PT."Returned Sales Order No." := FromSalesInvLine_PT."Order No.";
        FromSalesLine_PT."Returned Sales Order Line No." := FromSalesInvLine_PT."Order Line No.";
    end;

    [Scope('OnPrem')]
    procedure OnBeforeCopySalesShptLinesToBuffer_FN(var FromSalesLine: Record "Sales Line"; var FromSalesShptLine: Record "Sales Shipment Line")
    begin
        // beterna CLI 18.07.19 aus COD6620 Fkt. CopySalesShptLinesToDoc
        // Fashion BC SF 17.04.15
        FromSalesLine."Returned Sales Order No." := FromSalesShptLine."Order No.";
        FromSalesLine."Returned Sales Order Line No." := FromSalesShptLine."Order Line No.";
    end;

    [Scope('OnPrem')]
    procedure OnUpdateSalesLineOnAfterSetDefaultValuesToSalesLine_FN(var ToSalesLine_PT: Record "Sales Line"; var FromSalesLine_PT: Record "Sales Line"; FromSalesDocType_P: Option)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. UpdateSalesLine
        // Fashion PROV
        Clear(CommissionMgt_LC);
        CommissionMgt_LC.CopySalesDocCommToDocComm(FromSalesLine_PT, ToSalesLine_PT);
        CopySalesLineComment_FN(FromSalesLine_PT."Document No.", FromSalesLine_PT."Line No.", FromSalesDocType_P, ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");   // Fashion BEDAV SF 18.02.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyFieldsFromOldSalesHeaderOnBeforeUpdateCustLedgerEntry_FN(var ToSalesHeader_PT: Record "Sales Header"; FromDocNo_P: Code[20]; FromDocType_P: Option)
    var
        CopyDocumentMgt_LC: Codeunit "Copy Document Mgt.";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesDoc
        ClearSalesHeadFashionFields_FN(ToSalesHeader_PT);
        CopySalesHeaderComment_FN(FromDocNo_P, CopyDocumentMgt_LC.DeferralTypeForSalesDoc(FromDocType_P), ToSalesHeader_PT."No.", ToSalesHeader_PT."Document Type");  // BEDAV SF 18.02.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyFieldsFromOldPurchHeaderOnBeforeUpdateCustLedgerEntry_FN(var ToPurchHeader_PT: Record "Purchase Header")
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopyPurchDoc
        ClearPurchHeadFashionFields_FN(ToPurchHeader_PT);
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyPurchLines_FN(var FromPurchLine_PT: Record "Purchase Line"; var ToPurchLine_PT: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. UpdatePurchLine
        // Fashion PROV
        CommissionMgt_LC.CopyPurchDocCommToDocComm(FromPurchLine_PT, ToPurchLine_PT);
    end;

    [Scope('OnPrem')]
    procedure OnAfterRecalculateSalesLine_FN(var ToSalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. RecalculateSalesLine
        // Fashion PROV
        ToSalesLine_PT.Validate("Agent No.");
    end;

    [Scope('OnPrem')]
    procedure OnAfterRecalculatePurchLine_FN(var ToPurchLine_PT: Record "Purchase Line")
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. RecalculatePurchLine
        // Fashion PROV
        ToPurchLine_PT.Validate("Agent No.");
    end;

    [Scope('OnPrem')]
    procedure OnCopySalesShptLinesToBuffer_FN(var FromSalesShptLine_PT: Record "Sales Shipment Line"; var ToSalesLine_PT: Record "Sales Line"; RecalculateLines_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesShptLinesToDoc
        // Fashion PROV
        if not RecalculateLines_P then begin
            Clear(CommissionMgt_LC);
            CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromSalesShptLine_PT."Document No.", FromSalesShptLine_PT."Line No.", ToSalesLine_PT);
        end;
        CopySalesLineComment_FN(FromSalesShptLine_PT."Document No.", FromSalesShptLine_PT."Line No.", 6, ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");  // Fashion BEDAV SF 18.02.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopySalesLineFromSalesLineBuffer_FN(var ToSalesLine_PT: Record "Sales Line"; FromSalesInvLine_PT: Record "Sales Invoice Line"; RecalculateLines_P: Boolean; ToSalesHeader_PT: Record "Sales Header"; FromSalesLineBuf_PT: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesInvLinesToDoc
        // Fashion PROV 
        with FromSalesLineBuf_PT do
            if (Type = Type::Item) and (Quantity <> 0) and SalesDocCanReceiveTracking_FN(ToSalesHeader_PT) then begin
                if not RecalculateLines_P then begin
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromSalesInvLine_PT."Document No.", FromSalesInvLine_PT."Line No.", ToSalesLine_PT);
                end;
                CopySalesLineComment_FN(FromSalesInvLine_PT."Document No.", FromSalesInvLine_PT."Line No.", 7, ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");  // Fashion BEDAV SF 18.02.16
            end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopySalesLineFromSalesCrMemoLineBuffer_FN(var ToSalesLine_PT: Record "Sales Line"; FromSalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; RecalculateLines_P: Boolean; ToSalesHeader_PT: Record "Sales Header"; FromSalesLineBuf_PT: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 22.07.19 aus COD6620 Fkt. CopySalesCrMemoLinesToDoc
        // Fashion PROV
        with FromSalesLineBuf_PT do
            if (Type = Type::Item) and (Quantity <> 0) then begin
                if not RecalculateLines_P then begin
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromSalesCrMemoLine_PT."Document No.", FromSalesCrMemoLine_PT."Line No.", ToSalesLine_PT);
                end;
                CopySalesLineComment_FN(FromSalesCrMemoLine_PT."Document No.", FromSalesCrMemoLine_PT."Line No.", 8, ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");  // Fashion BEDAV SF 18.02.16
            end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopySalesLineFromReturnRcptLineBuffer_FN(var ToSalesLine_PT: Record "Sales Line"; FromReturnRcptLine_PT: Record "Return Receipt Line"; RecalculateLines_P: Boolean; ToSalesHeader_PT: Record "Sales Header"; CopyItemTrkg_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopySalesReturnRcptLinesToDoc
        // Fashion PROV
        if CopyItemTrkg_P then begin
            if not RecalculateLines_P then begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CopySalesPstdDocCommToDocComm(FromReturnRcptLine_PT."Document No.", FromReturnRcptLine_PT."Line No.", ToSalesLine_PT);
            end;
            CopySalesLineComment_FN(FromReturnRcptLine_PT."Document No.", FromReturnRcptLine_PT."Line No.", 9, ToSalesLine_PT."Document No.", ToSalesLine_PT."Line No.", ToSalesLine_PT."Document Type");  // Fashion BEDAV SF 18.02.16
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyPurchLineFromPurchRcptLineBuffer_FN(var ToPurchLine_PT: Record "Purchase Line"; FromPurchRcptLine_PT: Record "Purch. Rcpt. Line"; RecalculateLines_P: Boolean; CopyItemTrkg_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchRcptLinesToDoc
        // Fashion PROV
        if CopyItemTrkg_P then
            if not RecalculateLines_P then begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromPurchRcptLine_PT."Document No.", FromPurchRcptLine_PT."Line No.", ToPurchLine_PT);
            end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyPurchLineFromPurchLineBuffer_FN(var ToPurchLine: Record "Purchase Line"; FromPurchInvLine: Record "Purch. Inv. Line"; RecalculateLines: Boolean; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchInvLinesToDoc
        // Fashion PROV
        with FromPurchLineBuf do
            if (Type = Type::Item) and (Quantity <> 0) and ("Prod. Order No." = '') and
              PurchaseDocCanReceiveTracking_FN(ToPurchHeader)
            then
                if not RecalculateLines then begin
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromPurchInvLine."Document No.", FromPurchInvLine."Line No.", ToPurchLine);
                end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyPurchLineFromPurchCrMemoLineBuffer_FN(var ToPurchLine: Record "Purchase Line"; FromPurchCrMemoLine: Record "Purch. Cr. Memo Line"; RecalculateLines: Boolean; FromPurchLineBuf: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchCrMemoLinesToDoc
        // Fashion PROV
        with FromPurchLineBuf do
            if (Type = Type::Item) and (Quantity <> 0) and ("Prod. Order No." = '') then
                if not RecalculateLines then begin
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromPurchCrMemoLine."Document No.", FromPurchCrMemoLine."Line No.", ToPurchLine);
                end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyPurchLineFromReturnShptLineBuffer_FN(var ToPurchLine: Record "Purchase Line"; FromReturnShptLine: Record "Return Shipment Line"; RecalculateLines: Boolean; CopyItemTrkg_P: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna CLI 23.07.19 aus COD6620 Fkt. CopyPurchReturnShptLinesToDoc
        // Fashion PROV
        if CopyItemTrkg_P then
            if not RecalculateLines then begin
                Clear(CommissionMgt_LC);
                CommissionMgt_LC.CopyPurchPstdDocCommToDocComm(FromReturnShptLine."Document No.", FromReturnShptLine."Line No.", ToPurchLine);
            end;
    end;

    [Scope('OnPrem')]
    procedure SetCopyOnlyHeader_FN(CopyOnlyHeader_P: Boolean)
    begin
        // beterna CLI 18.07.19 aus COD6620
        //CopyOnlyHeader_G := CopyOnlyHeader_P;
    end;

    [Scope('OnPrem')]
    procedure ClearPurchLineFashionFields_FN(var PurchLine_PT: Record "Purchase Line")
    begin
        // beterna CLI 18.07.19 aus COD6620
        PurchLine_PT."Qty. to overship" := 0;
        PurchLine_PT."Qty. overshipped" := 0;
        PurchLine_PT."Attached to Order No." := '';
        PurchLine_PT."Order Season" := '';
        PurchLine_PT."Cancel Posting" := false;
        PurchLine_PT.Canceled := false;
        PurchLine_PT."Cancel Date" := 0D;
        PurchLine_PT."Canceled Quantity" := 0;
        PurchLine_PT."Cancel User" := '';
        //PurchLine_PT."Agent No." := '';     // Fashion PROV
        PurchLine_PT."Commission Code" := '';     // Fashion PROV
        PurchLine_PT."Vendor Order No." := '';
        PurchLine_PT."Order Type (variable)" := '';
        PurchLine_PT."Campaign No." := '';
        PurchLine_PT."Assigned Order Line No." := 0;
        PurchLine_PT."Attached to Item Line" := 0;
        PurchLine_PT."Order Type (fix)" := 0;
        PurchLine_PT."Order Proposal No." := '';
        PurchLine_PT."No. of Order" := 0;
        PurchLine_PT."Net Outstanding Amount" := 0;
        PurchLine_PT."Net Outstanding Amount (LCY)" := 0;
        PurchLine_PT."Gross Sales Profit %" := 0;
        PurchLine_PT."Outstanding Gross Sales Amount" := 0;
        PurchLine_PT."Outst. Gross Sales Amt. (LCY)" := 0;
        PurchLine_PT."Purchaser Code" := '';
        PurchLine_PT."Purchase Matrix" := false;
        PurchLine_PT."Due Date" := 0D;
        PurchLine_PT."Cancel Reason Code" := '';
        PurchLine_PT."Canceled Amount (LCY)" := 0;
        PurchLine_PT."Shipment Date Ex Work" := 0D;
        PurchLine_PT."Created From Advice Line No." := 0;
        PurchLine_PT."Created From Advice No." := '';
        PurchLine_PT."Sales Order No. Order Prop." := '';
        PurchLine_PT."Sales Order Line No. Ord. Prop" := 0;

        // beterna MTH 25.07.18...
        PurchLine_PT."Comp. Prov. Document No." := '';
        PurchLine_PT."Comp. Prov. Line No." := 0;
        PurchLine_PT."Component Price (LCY)" := 0;
        // ...beterna MTH 25.07.18

        // Fashion IC...
        PurchLine_PT."IC Destination Company" := '';
        PurchLine_PT."IC Destination Subtype" := PurchLine_PT."IC Destination Subtype"::"0";
        PurchLine_PT."IC Destination No." := '';
        PurchLine_PT."IC Destination Line No." := 0;
        PurchLine_PT."Posted Sales Doc. No." := '';
        PurchLine_PT."Posted Sales Doc. Line No." := 0;
        // ...Fashion IC
    end;

    [Scope('OnPrem')]
    procedure ClearPurchHeadFashionFields_FN(var PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna CLI 18.07.19 aus COD6620
        with PurchHeader_PT do begin
            "Whse. Receipt No." := '';
            "Attached to Order" := '';
            "Replenishment No." := '';
            "No. of Order" := 0;
            "Deleted manually" := false;
        end;

        // Fashion IC...
        PurchHeader_PT."IC Destination Company" := '';
        PurchHeader_PT."IC Destination Subtype" := PurchHeader_PT."IC Destination Subtype"::"0";
        PurchHeader_PT."IC Destination No." := '';
        PurchHeader_PT."Created from IC Inbox Trans." := false;
        PurchHeader_PT."IC Transaction No." := 0;
        // ...Fashion IC

        PurchHeader_PT."Comp. Prov. Document No." := '';    // beterna MTH 25.07.18
        PurchHeader_PT."Created from Commission" := false;    // Fashion PROV
    end;

    [Scope('OnPrem')]
    procedure ClearSalesHeadFashionFields_FN(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna CLI 18.07.19 aus COD6620
        with SalesHeader_PT do begin
            "Allocation Document No." := '';
            "Block Order" := false;
            "Attached to Block Order No." := '';
            "From Return Order No." := '';
            "Last Modification User ID" := '';
            "Last Modification Date" := 0D;
            "Last Modification Time" := 0T;
            "Deleted manually" := false;
        end;

        // Fashion IC...
        SalesHeader_PT."IC Source Company" := '';
        SalesHeader_PT."IC Source Subtype" := SalesHeader_PT."IC Source Subtype"::"0";
        SalesHeader_PT."IC Source No." := '';
        SalesHeader_PT."IC Transaction No." := 0;
        // ...Fashion IC

        SalesHeader_PT."Comp. Prov. Document No." := '';    // beterna MTH 25.07.18
        SalesHeader_PT."Created from Commission" := false;    // Fashion PROV
    end;

    [Scope('OnPrem')]
    procedure ClearSalesLineFashionFields_FN(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 18.07.19 aus COD6620
        with SalesLine_PT do begin
            "Amount (LCY)" := 0;
            //"Order Season" := ''; // beterna BL 16.05.2017
            //"Order Type (variable)" := ''; // beterna BL 16.05.2017
            "Attached to Item Line" := 0;
            //"Agent No." := '';     // Fashion PROV
            "Option Order" := false;
            "Option Order End Date" := 0D;
            //"Customer Type" := 0; // beterna BL 16.05.2017
            //"Commission Code" := '';     // Fashion PROV // beterna BL 16.05.2017
            //"Order Date" := 0D; // beterna BL 16.05.2017
            Canceled := false;
            "Cancel Date" := 0D;
            "Canceled Quantity" := 0;
            //"Due Date" := 0D; // beterna BL 16.05.2017
            "Qty. to Pack" := 0;
            "Qty. to Pack (Base)" := 0;
            "Block Order Quantity" := 0;
            "Attached to Block Order No." := '';
            "Attached to Block Order Line" := 0;
            "Cancel Reason Code" := '';
            "Canceled Amount (LCY)" := 0;
            "Substitute Order No." := '';
            "Substitute Order Line No." := 0;
            "From Return Order No." := '';
            "From Return Order Line No." := 0;
            "Last Modification User ID" := '';
            "Last Modification Date" := 0D;
            "Last Modification Time" := 0T;
            "Price from Sls. Inv. No." := '';
            "Price from Sls. Inv. Line No." := 0;
            "Net Outstanding Amount" := 0;
            "Net Outstanding Amount (LCY)" := 0;
            "Latest Shipment Date" := 0D;
            //"Block Order" := FALSE; // beterna BL 16.05.2017
            "Inv. Discount Amount (LCY)" := 0;
        end;

        // beterna MTH 25.07.18...
        SalesLine_PT."Comp. Prov. Document No." := '';
        SalesLine_PT."Comp. Prov. Line No." := 0;
        // ...beterna MTH 25.07.18

        // Fashion IC...
        SalesLine_PT."IC Source Company" := '';
        SalesLine_PT."IC Source Subtype" := SalesLine_PT."IC Source Subtype"::"0";
        SalesLine_PT."IC Source No." := '';
        SalesLine_PT."IC Source Line No." := 0;
        // ...Fashion IC
    end;

    [Scope('OnPrem')]
    procedure CopyTransferDocument_FN(FromDocNo: Code[20]; DocType_P: Option "Transfer Order","Transfer Shpt","Transfer Rcpt."; var ToTransferHeader_PT: Record "Transfer Header"; LinesWithoutQuantity_P: Boolean)
    var
        ToTransferLine_LT: Record "Transfer Line";
        FromTransferHeader_LT: Record "Transfer Header";
        FromTransferRcptHeader_LT: Record "Transfer Receipt Header";
        FromTransferShptHeader_LT: Record "Transfer Shipment Header";
        ReleaseDocument: Boolean;
        NextLineNo: Integer;
    begin
        // beterna CLI 18.07.19 aus COD6620
        with ToTransferHeader_PT do begin
            if not CreateToHeader then begin
                TestField(Status, Status::Open);
                if FromDocNo = '' then
                    Error(EnterDocNoTxt);
                Find();
            end;
            TransferOldExtLines.ClearLineNumbers();
            // FromTransferHeader_LT.GET(FromDocNo);

            ToTransferLine_LT.LockTable();
            ToTransferLine_LT.SetRange("Document No.", "No.");
            if IncludeHeader then
                if ToTransferLine_LT.Find('-') then begin
                    Commit();
                    if not
                       Confirm(SelectPostedShipmentQst, true, "No.")
                    then
                        exit;
                    ToTransferLine_LT.DeleteAll(true);
                end;

            if ToTransferLine_LT.Find('+') then
                NextLineNo := ToTransferLine_LT."Line No."
            else
                NextLineNo := 0;

            if not RecordLevelLocking() then
                LockTable(true, true);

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

                "Shipment Date" := WorkDate();
                "Receipt Date" := WorkDate();
                "Assigned User ID" := '';
                "Creation Date" := 0D;
                "Creation Time" := 0T;

                ToTransferHeader_PT.Modify();

                if Status = Status::Released then begin
                    Status := Status::Open;
                    ReleaseDocument := true;
                end;
            end;

            InsertTransferLines_FN(FromDocNo, DocType_P, ToTransferHeader_PT, LinesWithoutQuantity_P);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopySalesHeaderComment_FN(FromSalesDocNo_P: Code[20]; FromDocType_P: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo","Arch. Quote","Arch. Order","Arch. Blanket Order","Arch. Return Order"; ToSalesDocNo_P: Code[20]; ToDocType_P: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo","Arch. Quote","Arch. Order","Arch. Blanket Order","Arch. Return Order")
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
        CASE FromDocType_P OF
          FromDocType_P::Order:FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: Order);
          FromDocType_P::Invoice:FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: Invoice);
          FromDocType_P::"Credit Memo":FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: "Credit Memo");
          FromDocType_P::"Blanket Order":FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: "Blanket Order");
          FromDocType_P::"Return Order":FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: "Return Order");
          FromDocType_P::"Posted Shipment":FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: Shipment);
          FromDocType_P::"Posted Invoice":FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: "Posted Invoice");
          FromDocType_P::"Posted Credit Memo":FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: "Posted Credit Memo");
          FromDocType_P::"Posted Return Receipt":FromSalesCommentLine_LT.SETRANGE("Document Type",FromSalesCommentLine_LT."Document Type" :: "Posted Return Receipt");
        END;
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

    [Scope('OnPrem')]
    procedure CopySalesLineComment_FN(FromSalesDocNo_P: Code[20]; FromSalesDocLineNo_P: Integer; FromDocType_P: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo","Arch. Quote","Arch. Order","Arch. Blanket Order","Arch. Return Order"; ToSalesDocNo_P: Code[20]; ToSalesDocLineNo_P: Integer; ToDocType_P: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo","Arch. Quote","Arch. Order","Arch. Blanket Order","Arch. Return Order")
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

    [Scope('OnPrem')]
    procedure InsertTransferLines_FN(FromDocNo_P: Code[20]; DocType_P: Option "Transfer Order","Transfer Shpt","Transfer Rcpt"; var ToTransferHeader_PT: Record "Transfer Header"; LinesWithoutQuantity_P: Boolean)
    var
        FromTransferLine_LT: Record "Transfer Line";
        FromTransferShptLine_LT: Record "Transfer Shipment Line";
        FromTransferRcptLine_LT: Record "Transfer Receipt Line";
        ToTransferLine_LT: Record "Transfer Line";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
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

