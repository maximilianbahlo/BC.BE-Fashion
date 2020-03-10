codeunit 5079439 "TransferCustomer-Post"
{
    // Buchungsfunktion Umlagerungsdebitor
    // 
    // beterna SKe 17.04.2019 - erstellt.

    TableNo = "Sales Header";

    trigger OnRun()
    begin
        Code(Rec);
    end;

    var
        DummyTrackingSpecification: Record "Tracking Specification";
        SalesSetup: Record "Sales & Receivables Setup";
        SalesShptHeader: Record "Sales Shipment Header";
        ReturnRcptHeader: Record "Return Receipt Header";
        WhseShptHeader: Record "Warehouse Shipment Header";
        PostAsInvoiceSalesHeader_GT: Record "Sales Header";
        PostAsInvoiceSalesLine_GT: Record "Sales Line";
        PostAsInvoicePurchHeader_GT: Record "Purchase Header";
        PostAsInvoicePurchLine_GT: Record "Purchase Line";
        RemQtyToBeInvoiced: Decimal;
        RemQtyToBeInvoicedBase: Decimal;
        ItemJnlRollRndg: Boolean;
        HideDialog_G: Boolean;
        HeaderCreated_G: Boolean;
        RemAmt: Decimal;
        RemDiscAmt: Decimal;
        SrcCode: Code[10];
        InvoiceLineNo_G: Integer;
        PostingDateNotAllowedErr: Label 'is not within your range of allowed posting dates';
        NothingToPostErr: Label 'There is nothing to post.';

    local procedure "Code"(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        SourceCodeSetup: Record "Source Code Setup";
        Location_LT: Record Location;
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        ArchiveManagement_LC: Codeunit ArchiveManagement;
        ApprovalsMgmt_LC: Codeunit "Approvals Mgmt.";
        EverythingInvoiced_L: Boolean;
        CostBaseAmount_L: Decimal;
        LineTypeNotPossibleWithTransferCustomersErr: Label 'Line type %1 %2 %3 is not possible with transfer customers.', Comment = '%1 %2 %3';
    begin
        // beterna SKe 17.04.2019
        // Buchungsfunktion Umlagerungsdebitor
        Location_LT.Get(SalesHeader_PT."Transfer Cust. Location Code");
        if Location_LT."Transfer with Invoice/Cr. Memo" then begin
            Location_LT.TestField("Buy-from Vendor No.");
            Location_LT.TestField("Sell-to Customer No.");
            Clear(PostAsInvoiceSalesHeader_GT);
            Clear(PostAsInvoicePurchHeader_GT);
            Clear(InvoiceLineNo_G);
            HeaderCreated_G := false;
        end;

        SalesHeader_PT.Ship := true;
        SalesHeader_PT.Invoice := true;

        SalesHeader_PT.LockTable();
        SalesSetup.Get();

        SourceCodeSetup.Get();
        SrcCode := SourceCodeSetup.Sales;

        SetPostingFlags(SalesHeader_PT);

        // Sales Header
        CheckSalesHeader(SalesHeader_PT);
        CheckAndUpdate(SalesHeader_PT);

        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then
            InsertShipmentHeader(SalesHeader_PT, SalesShptHeader);
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order") then
            InsertReturnReceiptHeader(SalesHeader_PT, ReturnRcptHeader);

        // PostSalesLines
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then
            SalesLine_LT.SetFilter("Qty. to Ship", '>%1', 0)
        else
            SalesLine_LT.SetFilter(SalesLine_LT."Return Qty. to Receive", '>%1', 0);
        if SalesLine_LT.FindSet(true, false) then begin
            DialogMgt_LC.OpenDialog(SalesLine_LT.Count(), SalesLine_LT.TableCaption());
            repeat
                // PostSalesLine
                if not (SalesLine_LT.Type in [SalesLine_LT.Type::" ", SalesLine_LT.Type::Item]) then
                    Error(LineTypeNotPossibleWithTransferCustomersErr, SalesLine_LT.Type, SalesLine_LT.FieldCaption("Line No."), SalesLine_LT."Line No.");

                if SalesLine_LT.Type = SalesLine_LT.Type::Item then
                    CostBaseAmount_L := SalesLine_LT."Line Amount";

                TestSalesLine(SalesHeader_PT, SalesLine_LT);

                UpdateSalesLineBeforePost(SalesHeader_PT, SalesLine_LT, EverythingInvoiced_L);

                if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then begin
                    RemQtyToBeInvoiced := -SalesLine_LT."Qty. to Invoice";
                    RemQtyToBeInvoicedBase := -SalesLine_LT."Qty. to Invoice (Base)";
                end;
                if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order") then begin
                    RemQtyToBeInvoiced := SalesLine_LT."Qty. to Invoice";
                    RemQtyToBeInvoicedBase := SalesLine_LT."Qty. to Invoice (Base)";
                end;

                PostItemLine(SalesHeader_PT, SalesLine_LT);

                // Shipment Lines
                if (SalesShptHeader."No." <> '') and (SalesLine_LT."Shipment No." = '') and not SalesLine_LT."Prepayment Line"
                then
                    InsertShipmentLine(SalesHeader_PT, SalesShptHeader, SalesLine_LT, CostBaseAmount_L);

                // Receipt Lines
                if (ReturnRcptHeader."No." <> '') and (SalesLine_LT."Return Receipt No." = '')
                then
                    InsertReturnReceiptLine(ReturnRcptHeader, SalesLine_LT, CostBaseAmount_L);

                DialogMgt_LC.UpdateDialog(0);
            until SalesLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end else
            Error(NothingToPostErr);

        UpdateLastPostingNos(SalesHeader_PT);
        SalesHeader_PT.Modify();
        // FinalizePosting
        PostUpdateOrderLine(SalesHeader_PT);
        ArchiveManagement_LC.AutoArchiveSalesDocument(SalesHeader_PT);
        ApprovalsMgmt_LC.DeleteApprovalEntries(SalesHeader_PT.RecordId());

        if Location_LT."Transfer with Invoice/Cr. Memo" and HeaderCreated_G then
            PostICDocuments();

        // ToDo Refactoren.. wird auch in CU80 aufgerufen und muss ausgelagert werden
        // IF SalesHeader_PT."Document Type" IN [SalesHeader_PT."Document Type"::Order] THEN BEGIN
        //  IF SalesHeader_PT.Ship AND NOT SalesHeader_PT.WhseShip THEN
        //    ICPostingMgt_LC.CreateSalesShpmtTrans(SalesShptHeader);
        //  IF Invoice THEN
        //    ICPostingMgt_LC.CreateSalesInvoiceTrans(SalesInvHeader);
        // END;
    end;

    local procedure CheckSalesHeader(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 17.04.2019
        // Sales Header prüfen
        with SalesHeader_PT do begin
            SalesHeader_PT.TestField("Transfer Customer");
            SalesHeader_PT.TestField("Transfer Cust. Location Code");
            //  Location_LT.GET("Transfer Cust. Location Code");
            //  PostAsInvoice_G := Location_LT."Transfer with Invoice/Cr. Memo" AND IsTransferCustomer_G;
            //  IF PostAsInvoice_G THEN BEGIN
            //    Location_LT.TESTFIELD("Buy-from Vendor No.");
            //    Location_LT.TESTFIELD("Sell-to Customer No.");
            //    CLEAR(PostAsInvoiceSalesHeader_GT);
            //    CLEAR(PostAsInvoicePurchHeader_GT);
            //    CLEAR(InvoiceLineNo_G);
            //    HeaderCreated_G := FALSE;
            //  END;
        end;
    end;

    local procedure CheckAndUpdate(var SalesHeader: Record "Sales Header")
    var
        GenJnlCheckLine: Codeunit "Gen. Jnl.-Check Line";
        SalesPost_LC: Codeunit "Sales-Post";
        ModifyHeader: Boolean;
    begin
        // beterna SKe 17.04.2019
        // Check
        with SalesHeader do begin
            CheckMandatoryHeaderFields(SalesHeader);
            if GenJnlCheckLine.DateNotAllowed("Posting Date") then
                FieldError("Posting Date", PostingDateNotAllowedErr);

            // CheckDim(SalesHeader);
            // CheckPostRestrictions(SalesHeader);

            // Update
            ModifyHeader := UpdatePostingNos(SalesHeader);
            if ModifyHeader then
                SalesHeader.Modify();

            // CalcInvDiscount(SalesHeader);
            ReleaseSalesDocument(SalesHeader);

            if Ship or Receive then
                SalesPost_LC.ArchiveUnpostedOrder(SalesHeader);

            // CheckICPartnerBlocked(SalesHeader);

        end;
    end;

    local procedure SetPostingFlags(var SalesHeader: Record "Sales Header")
    var
        TransferCustomerOnlyForOrderAndReturnOrderErr: Label 'Transfer customer only for Order and Return Order.';
    begin
        // beterna SKe 17.04.2019
        // Posting Flags setzen. Ausgelagert aus CU 80.
        with SalesHeader do
            case "Document Type" of
                "Document Type"::Order:
                    begin
                        Receive := false;
                        Ship := true;
                        Invoice := true;
                    end;
                "Document Type"::"Return Order":
                    begin
                        Receive := true;
                        Ship := false;
                        Invoice := true;
                    end;
                else
                    Error(TransferCustomerOnlyForOrderAndReturnOrderErr);
            end;
    end;

    local procedure InsertShipmentHeader(SalesHeader: Record "Sales Header"; var SalesShptHeader: Record "Sales Shipment Header")
    var
        SalesCommentLine: Record "Sales Comment Line";
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShptHeader_LT: Record "Posted Whse. Shipment Header";
        RecordLinkManagement: Codeunit "Record Link Management";
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WhsePostShpt_LC: Codeunit "Whse.-Post Shipment";
        WhseShip: Boolean;
    begin
        // beterna SKe 17.04.2019
        // Verkaufslieferung erstellen. Analog lokaler Funktion in CU 80 InsertShipmentHeader().
        with SalesHeader do begin
            SalesShptHeader.Init();
            CalcFields("Work Description");
            SalesShptHeader.TransferFields(SalesHeader);

            SalesShptHeader."No." := "Shipping No.";
            if "Document Type" = "Document Type"::Order then begin
                SalesShptHeader."Order No. Series" := "No. Series";
                SalesShptHeader."Order No." := "No.";
                if SalesSetup."Ext. Doc. No. Mandatory" then
                    TestField("External Document No.");
            end;
            SalesShptHeader."Source Code" := SrcCode;
            SalesShptHeader."User ID" := UserId();
            SalesShptHeader."No. Printed" := 0;

            // CU 80 Event - Entwicklung analog halten ...
            // OnBeforeSalesShptHeaderInsert(SalesShptHeader,SalesHeader,SuppressCommit);
            // Fashion Felder auf Verkauslieferkopf füllen
            SalesPostFunctions_LC.BeforeInsertShptHeaderFromSalesHeader_FN(SalesShptHeader, SalesHeader);
            // ... CU 80 Event

            SalesShptHeader.Insert(true);
            // CU 80 Event - Entwicklung analog halten ...
            // OnAfterSalesShptHeaderInsert(SalesShptHeader,SalesHeader,SuppressCommit);
            // ... CU 80 Event

            ApprovalsMgmt.PostApprovalEntries(RecordId(), SalesShptHeader.RecordId(), SalesShptHeader."No.");

            WhseShip := WhseShptHeader."No." <> '';
            if WhseShip then begin
                WhseShptHeader_LT.Get(WhseShptHeader."No.");
                WhsePostShpt_LC.CreatePostedShptHeader(PostedWhseShptHeader_LT, WhseShptHeader_LT, "Shipping No.", "Posting Date");
            end;

            if SalesSetup."Copy Comments Order to Shpt." then begin
                SalesCommentLine.CopyComments(
                  "Document Type", SalesCommentLine."Document Type"::Shipment, "No.", SalesShptHeader."No.");
                RecordLinkManagement.CopyLinks(SalesHeader, SalesShptHeader);
            end;
        end;
    end;

    procedure SetWhseShptHeader(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    begin
        WhseShptHeader := WhseShptHeader_PT;
    end;

    local procedure InsertShipmentLine(SalesHeader: Record "Sales Header"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CostBaseAmount: Decimal)
    var
        SalesShptLine: Record "Sales Shipment Line";
        xSalesLine: Record "Sales Line";
    begin
        // beterna SKe 17.04.2019
        // Verkaufslieferung erstellen. Analog lokaler Funktion in CU 80 InsertShipmentLine().
        xSalesLine := SalesLine;

        SalesShptLine.InitFromSalesLine(SalesShptHeader, xSalesLine);
        SalesShptLine."Quantity Invoiced" := -RemQtyToBeInvoiced;
        SalesShptLine."Qty. Invoiced (Base)" := -RemQtyToBeInvoicedBase;
        SalesShptLine."Qty. Shipped Not Invoiced" := SalesShptLine.Quantity - SalesShptLine."Quantity Invoiced";

        if (SalesLine.Type = SalesLine.Type::Item) and (SalesLine."Qty. to Ship" <> 0) then

            // SalesShptLine."Item Shpt. Entry No." :=
            //  InsertShptEntryRelation(SalesShptLine); // ItemLedgShptEntryNo
            SalesShptLine."Item Charge Base Amount" :=
              Round(CostBaseAmount / SalesLine.Quantity * SalesShptLine.Quantity);

        // // ToDo SKe: gehört in CU 80 komplett in OnBeforeSalesShptLineInsert
        // SalesShptLine."Currency Code Normal" := SalesShptHeader."Currency Code";
        // SalesShptLine."Amount (LCY)" := CalcAmountLCYSalesShptLine_FN(SalesLine,SalesShptLine);
        // SalesShptLine.Amount := CalcAmountSalesShptLine_FN(SaveSalesLine_GTT,SalesShptLine);  // BEDAV SF 22.02.16
        //
        // // BEDAV LT 09.07.15 bei WA mit mehreren Auftr"gen ab 2.Lieferung geb. WA nicht mehr gef?llt...
        // {
        // SalesShptLine."Posted Whs. Shipm. No." := WhseShptHeader."Shipping No.";
        // SalesShptLine."Posted Whs. Shipm. Line No." := WhseShptLine."Line No.";
        // }
        // SalesShptLine."Posted Whs. Shipm. No." := PostedWhseShptLine."No.";
        // SalesShptLine."Posted Whs. Shipm. Line No." := PostedWhseShptLine."Line No.";
        // // ...BEDAV LT 09.07.15

        // CU 80 Event - Entwicklung analog halten ...
        // OnBeforeSalesShptLineInsert(SalesShptLine,SalesShptHeader,SalesLine,SuppressCommit);
        // ... CU 80 Event

        SalesShptLine.Insert(true);

        // CU 80 Event - Entwicklung analog halten ...
        // OnAfterSalesShptLineInsert(SalesShptLine,SalesLine,ItemLedgShptEntryNo,WhseShip,WhseReceive,SuppressCommit);
        // ... CU 80 Event

        // CheckCertificateOfSupplyStatus(SalesShptHeader,SalesShptLine);

        // CU 80 Event - Entwicklung analog halten ...
        // OnInvoiceSalesShptLine(SalesShptLine,SalesInvHeader."No.",xSalesLine."Line No.",xSalesLine."Qty. to Invoice",SuppressCommit);
        // ... CU 80 Event
    end;

    local procedure InsertReturnReceiptHeader(SalesHeader: Record "Sales Header"; var ReturnRcptHeader: Record "Return Receipt Header")
    var
        SalesCommentLine: Record "Sales Comment Line";
        RecordLinkManagement: Codeunit "Record Link Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        IsHandled: Boolean;
    begin
        // OnBeforeInsertReturnReceiptHeader(SalesHeader,ReturnRcptHeader,IsHandled,SuppressCommit); // CU 80 Event
        with SalesHeader do
            if not IsHandled then begin
                ReturnRcptHeader.Init();
                ReturnRcptHeader.TransferFields(SalesHeader);
                ReturnRcptHeader."No." := "Return Receipt No.";
                if "Document Type" = "Document Type"::"Return Order" then begin
                    ReturnRcptHeader."Return Order No. Series" := "No. Series";
                    ReturnRcptHeader."Return Order No." := "No.";
                    if SalesSetup."Ext. Doc. No. Mandatory" then
                        TestField("External Document No.");
                end;
                ReturnRcptHeader."No. Series" := "Return Receipt No. Series";
                ReturnRcptHeader."Source Code" := SrcCode;
                ReturnRcptHeader."User ID" := UserId();
                ReturnRcptHeader."No. Printed" := 0;
                //OnBeforeReturnRcptHeaderInsert(ReturnRcptHeader,SalesHeader,SuppressCommit);
                ReturnRcptHeader.Insert(true);
                //OnAfterReturnRcptHeaderInsert(ReturnRcptHeader,SalesHeader,SuppressCommit);

                ApprovalsMgmt.PostApprovalEntries(RecordId(), ReturnRcptHeader.RecordId(), ReturnRcptHeader."No.");

                if SalesSetup."Copy Cmts Ret.Ord. to Ret.Rcpt" then begin
                    SalesCommentLine.CopyComments(
                      "Document Type", SalesCommentLine."Document Type"::"Posted Return Receipt", "No.", ReturnRcptHeader."No.");
                    RecordLinkManagement.CopyLinks(SalesHeader, ReturnRcptHeader);
                end;
            end;
    end;

    local procedure InsertReturnReceiptLine(ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line"; CostBaseAmount: Decimal)
    var
        ReturnRcptLine: Record "Return Receipt Line";
        xSalesLine: Record "Sales Line";
    begin
        xSalesLine := SalesLine;
        ReturnRcptLine.InitFromSalesLine(ReturnRcptHeader, xSalesLine);
        ReturnRcptLine."Quantity Invoiced" := RemQtyToBeInvoiced;
        ReturnRcptLine."Qty. Invoiced (Base)" := RemQtyToBeInvoicedBase;
        ReturnRcptLine."Return Qty. Rcd. Not Invd." := ReturnRcptLine.Quantity - ReturnRcptLine."Quantity Invoiced";

        if (SalesLine.Type = SalesLine.Type::Item) and (SalesLine."Return Qty. to Receive" <> 0) then
            //
            //  ReturnRcptLine."Item Rcpt. Entry No." :=
            //    InsertReturnEntryRelation(ReturnRcptLine); // ItemLedgShptEntryNo;
            ReturnRcptLine."Item Charge Base Amount" :=
              Round(CostBaseAmount / SalesLine.Quantity * ReturnRcptLine.Quantity);
        
        ReturnRcptLine."Currency Code Normal" := ReturnRcptHeader."Currency Code";  // Fashion ToDo in Event CU80!
        // OnBeforeReturnRcptLineInsert(ReturnRcptLine,ReturnRcptHeader,SalesLine,SuppressCommit);
        ReturnRcptLine.Insert(true);
        // OnAfterReturnRcptLineInsert(ReturnRcptLine,ReturnRcptHeader,SalesLine,ItemLedgShptEntryNo,WhseShip,WhseReceive,SuppressCommit);
    end;

    local procedure TestSalesLine(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    begin
        // beterna SKe 17.04.2019
        // Analog lokaler Funktion in CU 80 TestSalesLine().

        // CU 80 Event - Entwicklung analog halten ...
        // OnBeforeTestSalesLine(SalesHeader,SalesLine,SuppressCommit);
        // ... CU 80 Event

        with SalesHeader do begin
            case "Document Type" of
                "Document Type"::Order:
                    begin
                        SalesLine.TestField("Return Qty. to Receive", 0);
                        SalesLine.TestField(SalesLine."Quantity Shipped", SalesLine."Quantity Invoiced");
                    end;
                "Document Type"::Invoice:
                    begin
                        if SalesLine."Shipment No." = '' then
                            SalesLine.TestField("Qty. to Ship", SalesLine.Quantity);
                        SalesLine.TestField("Return Qty. to Receive", 0);
                        SalesLine.TestField("Qty. to Invoice", SalesLine.Quantity);
                        SalesLine.TestField(SalesLine."Quantity Shipped", SalesLine."Quantity Invoiced");
                    end;
                "Document Type"::"Return Order":
                    begin
                        SalesLine.TestField("Qty. to Ship", 0);
                        SalesLine.TestField(SalesLine."Return Qty. Received", SalesLine."Quantity Invoiced");
                    end;
                "Document Type"::"Credit Memo":
                    begin
                        if SalesLine."Return Receipt No." = '' then
                            SalesLine.TestField("Return Qty. to Receive", SalesLine.Quantity);
                        SalesLine.TestField("Qty. to Ship", 0);
                        SalesLine.TestField("Qty. to Invoice", SalesLine.Quantity);
                        SalesLine.TestField(SalesLine."Return Qty. Received", SalesLine."Quantity Invoiced");
                    end;
            end;
            if not ("Document Type" in ["Document Type"::Invoice, "Document Type"::"Credit Memo"]) then
                SalesLine.TestField("Job No.", '');

            // CU 80 Event - Entwicklung analog halten ...
            // OnAfterTestSalesLine(SalesHeader,SalesLine,WhseShip,WhseReceive,SuppressCommit);
            // ... CU 80 Event
        end;
    end;

    local procedure UpdateSalesLineBeforePost(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var EverythingInvoiced: Boolean)
    begin
        // beterna SKe 17.04.2019
        // Analog lokaler Funktion in CU 80 UpdateSalesLineBeforePost().

        with SalesLine do begin
            if not (SalesHeader.Receive) then begin
                "Return Qty. to Receive" := 0;
                "Return Qty. to Receive (Base)" := 0;
            end;

            if (SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice) and ("Shipment No." <> '') then begin
                "Quantity Shipped" := Quantity;
                "Qty. Shipped (Base)" := "Quantity (Base)";
                "Qty. to Ship" := 0;
                "Qty. to Ship (Base)" := 0;
            end;

            if (SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo") and ("Return Receipt No." <> '') then begin
                "Return Qty. Received" := Quantity;
                "Return Qty. Received (Base)" := "Quantity (Base)";
                "Return Qty. to Receive" := 0;
                "Return Qty. to Receive (Base)" := 0;
            end;

            case "Document Type" of
                "Document Type"::Order:
                    begin
                        "Qty. to Invoice" := "Qty. to Ship";
                        "Qty. to Invoice (Base)" := "Qty. to Ship (Base)";
                        if "Qty. to Ship" + "Quantity Shipped" <> Quantity then
                            EverythingInvoiced := false;
                    end;
                "Document Type"::"Return Order":
                    begin
                        "Qty. to Invoice" := "Return Qty. to Receive";
                        "Qty. to Invoice (Base)" := "Return Qty. to Receive (Base)";
                        if "Return Qty. to Receive" + "Return Qty. Received" <> Quantity then
                            EverythingInvoiced := false;
                    end;
            end;
        end;
    end;

    local procedure PostItemLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    var
        SalesLineToShip: Record "Sales Line";
        QtyToInvoice: Decimal;
        QtyToInvoiceBase: Integer;
    begin
        // beterna SKe 17.04.2019
        // Analog lokaler Funktion in CU 80 PostItemLine().
        QtyToInvoice := RemQtyToBeInvoiced;
        QtyToInvoiceBase := RemQtyToBeInvoicedBase;

        with SalesHeader do begin
            if QtyToInvoice <> 0 then
                PostItemJnlLineTransfer_FN(
                  SalesLine,
                  RemQtyToBeInvoiced, RemQtyToBeInvoicedBase,
                  RemQtyToBeInvoiced, RemQtyToBeInvoicedBase,
                  0, '', DummyTrackingSpecification, SalesHeader);

            // Invoice discount amount is also included in expected sales amount posted for shipment or return receipt.
            // MakeSalesLineToShip(SalesLineToShip,SalesLine);
            SalesLineToShip := SalesLine;
            if Abs(SalesLineToShip."Qty. to Ship") > Abs(QtyToInvoice) then
                PostItemJnlLineTransfer_FN(
                  SalesLine,
                  SalesLine."Qty. to Ship" - QtyToInvoice,
                  SalesLine."Qty. to Ship (Base)" - RemQtyToBeInvoicedBase,
                  0, 0, 0, '', DummyTrackingSpecification, SalesHeader);
            
        end;
    end;

    local procedure CheckMandatoryHeaderFields(var SalesHeader: Record "Sales Header")
    begin
        SalesHeader.TestField("Document Type");
        SalesHeader.TestField("Sell-to Customer No.");
        SalesHeader.TestField("Bill-to Customer No.");
        SalesHeader.TestField("Posting Date");
        SalesHeader.TestField("Document Date");
    end;

    local procedure UpdatePostingNos(var SalesHeader: Record "Sales Header") ModifyHeader: Boolean
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        // beterna SKe 17.04.2019
        // Analog lokaler Funktion in CU 80 UpdatePostingNos().
        with SalesHeader do begin
            if Ship and ("Shipping No." = '') then
                if ("Document Type" = "Document Type"::Order) or
                   (("Document Type" = "Document Type"::Invoice) and SalesSetup."Shipment on Invoice")
                then begin
                    TestField("Shipping No. Series");
                    "Shipping No." := NoSeriesMgt.GetNextNo("Shipping No. Series", "Posting Date", true);
                    ModifyHeader := true;
                end;

            if Receive and ("Return Receipt No." = '') then
                if ("Document Type" = "Document Type"::"Return Order")
                then begin
                    TestField("Return Receipt No. Series");
                    "Return Receipt No." := NoSeriesMgt.GetNextNo("Return Receipt No. Series", "Posting Date", true);
                    ModifyHeader := true;
                end;
        end;

        // CU 80 Event - Entwicklung analog halten ...
        // OnAfterUpdatePostingNos(SalesHeader,NoSeriesMgt,SuppressCommit);
        // ... CU 80 Event
    end;

    local procedure ReleaseSalesDocument(var SalesHeader: Record "Sales Header")
    var
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
    begin
        with SalesHeader do begin
            if not (Status = Status::Open) or (Status = Status::"Pending Prepayment") then
                exit;
            // OnBeforeReleaseSalesDoc(SalesHeader); // CU 80 Event
            ReleaseSalesDocument_LC.ReleaseSalesHeader(SalesHeader, false);

            // OnAfterReleaseSalesDoc(SalesHeader); // CU 80 Event
            Modify();
            Status := Status::Released;
        end;
    end;

    local procedure UpdateLastPostingNos(var SalesHeader: Record "Sales Header")
    begin
        // beterna SKe 17.04.2019
        with SalesHeader do begin
            if Ship then begin
                "Last Shipping No." := "Shipping No.";
                "Shipping No." := '';
            end;
            if Invoice then begin
                "Last Posting No." := "Posting No.";
                "Posting No." := '';
            end;
            if Receive then begin
                "Last Return Receipt No." := "Return Receipt No.";
                "Return Receipt No." := '';
            end;
        end;
    end;

    local procedure PostUpdateOrderLine(SalesHeader: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 17.04.2019
        // OnBeforePostUpdateOrderLine(SalesHeader,TempSalesLineGlobal,SuppressCommit); // CU 80 Event
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader."No.");
        with SalesLine_LT do begin
            SetFilter(Quantity, '<>0');
            if FindSet(true, false) then
                repeat
                    // OnPostUpdateOrderLineOnBeforeInitTempSalesLineQuantities(SalesHeader,TempSalesLine); CU 80 Event
                    if SalesHeader.Ship then begin
                        "Quantity Shipped" += "Qty. to Ship";
                        "Quantity Invoiced" := "Quantity Shipped";
                        "Qty. Shipped (Base)" += "Qty. to Ship (Base)";
                        "Qty. Invoiced (Base)" := "Qty. Shipped (Base)";

                    end;
                    if SalesHeader.Receive then begin
                        "Return Qty. Received" += "Return Qty. to Receive";
                        "Quantity Invoiced" := "Return Qty. Received";
                        "Return Qty. Received (Base)" += "Return Qty. to Receive (Base)";
                        "Qty. Invoiced (Base)" := "Return Qty. Received (Base)";
                    end;

                    InitOutstanding();
                    if (SalesSetup."Default Quantity to Ship" = SalesSetup."Default Quantity to Ship"::Blank)
                    then begin
                        if "Document Type" = "Document Type"::"Return Order" then begin
                            "Return Qty. to Receive" := 0;
                            "Return Qty. to Receive (Base)" := 0;
                        end else begin
                            "Qty. to Ship" := 0;
                            "Qty. to Ship (Base)" := 0;
                        end;
                        InitQtyToInvoice();
                    end else
                        if "Document Type" = "Document Type"::"Return Order" then
                            InitQtyToReceive()
                        else
                            InitQtyToShip2();

                    SetDefaultQuantity();

                    SalesLine_LT.Modify();

                // OnAfterPostUpdateOrderLineModifyTempLine(TempSalesLine,WhseShip,WhseReceive,SuppressCommit); // CU 80 Event
                until Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure ThrowErrorOnPostingWithSalesPost(var SalesHeader_PT: Record "Sales Header")
    var
        MustBePostedAsTransferErr: Label '%1 %2 %3 must be posted as transfer.', Comment = '%1 %2 %3';
    begin
        // beterna SKe 17.04.2019
        // Verkaufsaufträge für Umlagerungsdebitoren dürfen nicht mit CU 80 gebucht werden. CU "TransferCustomer-Post" verwenden.
        if SalesHeader_PT."Transfer Customer" then
            Error(MustBePostedAsTransferErr, SalesHeader_PT.TableCaption(), Format(SalesHeader_PT."Document Type"), SalesHeader_PT."No.");
    end;

    [Scope('OnPrem')]
    procedure PostItemJnlLineTransfer_FN(var TransLine3: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; ItemLedgShptEntryNo: Integer; ItemChargeNo: Code[20]; TrackingSpecification: Record "Tracking Specification"; var SalesHeader: Record "Sales Header"): Integer
    var
        FashionItem_LT: Record Item;
        Item_LT: Record Item;
        ValueEntry_LT: Record "Value Entry";
        NewLocation_LT: Record Location;
        Location_LT: Record Location;
        ItemJnlLine_LT: Record "Item Journal Line";
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        DecimalBuffer_L: Decimal;
        PostTransfer_L: Boolean;
        QuantityInvalidErr: Label 'Quantity invalid.';
    begin
        // beterna SKe 17.04.2019 aus CU 80
        // Transfer
        Location_LT.Get(SalesHeader."Transfer Cust. Location Code");
        if not Location_LT."Transfer with Invoice/Cr. Memo" then begin
            DecimalBuffer_L := 0;
            PostTransfer_L := true;
            if TransLine3."Document Type" = TransLine3."Document Type"::"Return Order" then begin
                if (QtyToBeShipped <> QtyToBeShippedBase) or (QtyToBeShipped = 0) or (QtyToBeInvoiced <> QtyToBeInvoicedBase) or
                   (QtyToBeInvoiced <> QtyToBeShipped)
                then
                    Error(QuantityInvalidErr);

                Item_LT.Reset();
                Item_LT.Get(TransLine3."No.");

                ValueEntry_LT.Reset();
                ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", Colour, "Size Run", Size, "Item Ledger Entry Type",
                                            "Location Code", "Entry Type", "Posting Date");
                ValueEntry_LT.SetRange("Item No.", TransLine3."No.");
                ValueEntry_LT.SetRange("Variant Code", TransLine3."Variant Code");
                ValueEntry_LT.SetRange("Location Code", SalesHeader."Transfer Cust. Location Code");
                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");

                if ValueEntry_LT."Item Ledger Entry Quantity" > 0 then
                    DecimalBuffer_L := QtyToBeShipped - ValueEntry_LT."Item Ledger Entry Quantity"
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

            if TransLine3."Job No." <> '' then
                exit(0);
            if not ItemJnlRollRndg then begin
                RemAmt := 0;
                RemDiscAmt := 0;
            end;

            with TransLine3 do begin
                ItemJnlLine_LT.Init();
                ItemJnlLine_LT."Posting Date" := SalesHeader."Posting Date";
                ;
                ItemJnlLine_LT."Document Date" := SalesHeader."Document Date";

                ItemJnlLine_LT."Order Type" := ItemJnlLine_LT."Order Type"::Transfer;
                ItemJnlLine_LT."Order No." := SalesHeader."No.";

                ItemJnlLine_LT."External Document No." := SalesHeader."External Document No.";
                ItemJnlLine_LT."Entry Type" := ItemJnlLine_LT."Entry Type"::Transfer;

                ItemJnlLine_LT.Validate("Item No.", "No.");
                ItemJnlLine_LT.Validate("Variant Code", "Variant Code");

                ItemJnlLine_LT.Description := Description;
                case SalesHeader."Document Type" of
                    SalesHeader."Document Type"::Order:
                        begin
                            ItemJnlLine_LT."Document No." := SalesShptHeader."No.";
                            ItemJnlLine_LT."Location Code" := "Location Code";
                            ItemJnlLine_LT."New Location Code" := SalesHeader."Transfer Cust. Location Code";
                        end;
                    SalesHeader."Document Type"::"Return Order":
                        begin
                            ItemJnlLine_LT."Document No." := ReturnRcptHeader."No.";
                            ItemJnlLine_LT."Location Code" := SalesHeader."Transfer Cust. Location Code";
                            ItemJnlLine_LT."New Location Code" := "Location Code";
                        end;
                end;

                // ist unwarscheinlich, dennoch
                ItemJnlLine_LT."Is IC Sale" := SalesHeader."Sell-to IC Partner Code" <> '';    // Fashion FL 15.10.14

                ItemJnlLine_LT."Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
                ItemJnlLine_LT."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
                ItemJnlLine_LT."Dimension Set ID" := "Dimension Set ID";
                ItemJnlLine_LT."New Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
                ItemJnlLine_LT."New Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
                ItemJnlLine_LT."New Dimension Set ID" := "Dimension Set ID";
                // BEDAV HW 29.10.15...
                case SalesHeader."Document Type" of
                    SalesHeader."Document Type"::Order:
                        begin
                            NewLocation_LT.Get(ItemJnlLine_LT."New Location Code");
                            if (NewLocation_LT."Global Dimension 1 Code" <> ItemJnlLine_LT."New Shortcut Dimension 1 Code") or
                              (NewLocation_LT."Global Dimension 2 Code" <> ItemJnlLine_LT."New Shortcut Dimension 2 Code") then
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
                            if (Location_LT."Global Dimension 1 Code" <> ItemJnlLine_LT."Shortcut Dimension 1 Code") or
                              (Location_LT."Global Dimension 2 Code" <> ItemJnlLine_LT."Shortcut Dimension 2 Code") then
                                CreateNewTransferDim_FN(
                                  ItemJnlLine_LT,
                                  false,
                                  Database::Location, ItemJnlLine_LT."Location Code",
                                  Database::Item, ItemJnlLine_LT."Item No.",
                                  Database::"Salesperson/Purchaser", ItemJnlLine_LT."Salespers./Purch. Code",
                                  Database::"Work Center", ItemJnlLine_LT."Work Center No.");
                        end;
                end;
                // ... BEDAV HW 29.10.15
                ItemJnlLine_LT."Source Code" := SrcCode;
                ItemJnlLine_LT."Gen. Prod. Posting Group" := "Gen. Prod. Posting Group";
                ItemJnlLine_LT."Inventory Posting Group" := "Posting Group";
                ItemJnlLine_LT."Gen. Bus. Posting Group" := "Gen. Bus. Posting Group";  // beterna USC 20.04.17 (#899)
                ItemJnlLine_LT."Unit of Measure Code" := "Unit of Measure Code";
                ItemJnlLine_LT."Qty. per Unit of Measure" := "Qty. per Unit of Measure";
                ItemJnlLine_LT."Bin Code" := "Bin Code";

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

                FashionItem_LT.Get("No.");
                ItemJnlLine_LT."Label Type" := FashionItem_LT."Label Type";
                ItemJnlLine_LT."Vendor No." := FashionItem_LT."Vendor No.";
                ItemJnlLine_LT."Vendor Item No." := FashionItem_LT."Vendor Item No.";
                ItemJnlLine_LT."Item Category Code" := "Item Category Code";
                //ItemJnlLine_LT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018

                ItemJnlLine_LT.Season := FashionItem_LT.Season;
                ItemJnlLine_LT.Colour := Colour;
                ItemJnlLine_LT."Size Run" := "Size Run";
                ItemJnlLine_LT.Size := Size;
                ItemJnlLine_LT."Ident Numbers Type" := "Ident Numbers Type";
                ItemJnlLine_LT."EAN-Code" := "EAN-Code";
                ItemJnlLine_LT."Agent No." := SalesHeader."Agent No.";
                ItemJnlLine_LT."Country/Region Code" := SalesHeader."Sell-to Country/Region Code";
                ItemJnlLine_LT."Order Type (fix)" := SalesHeader."Order Type (fix)";
                ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";
                ItemJnlLine_LT."Order Season" := "Order Season";
                ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
                ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";

                ItemJnlLine_LT."Statistic Colour Code" := "Statistic Colour Code";  // BEDAV USC 16.10.15
                ItemJnlLine_LT.Brand := Brand;
                ItemJnlLine_LT.Division := FashionItem_LT.Division;
                ItemJnlLine_LT."Main Waregroup" := FashionItem_LT."Main Waregroup";
                ItemJnlLine_LT."Order Type (fix)" := "Order Type (fix)";
                ItemJnlLine_LT."Planned Delivery Date" := "Planned Delivery Date";
                ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";

                ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
                ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";
                ItemJnlLine_LT.FDim1 := FDim1;
                ItemJnlLine_LT.FDim2 := FDim2;
                ItemJnlLine_LT.FDim3 := FDim3;
                ItemJnlLine_LT.FDim4 := FDim4;
                ItemJnlLine_LT.FDim5 := FDim5;
                ItemJnlLine_LT.FDim6 := FDim6;
                ItemJnlLine_LT.FDim7 := FDim7;
                ItemJnlLine_LT.FDim8 := FDim8;
                ItemJnlLine_LT.FDim9 := FDim9;
                ItemJnlLine_LT.FDim10 := FDim10;
                ItemJnlLine_LT."Gross Sales Price (LCY)" := "Gross Sales Price (LCY)";
                ItemJnlLine_LT."Valuation Price" := ItemJnlLine_LT."Gross Sales Price (LCY)";

                if ItemJnlLine_LT."Location Code" <> ItemJnlLine_LT."New Location Code" then begin
                    Location_LT.Get(ItemJnlLine_LT."Location Code");
                    NewLocation_LT.Get(ItemJnlLine_LT."New Location Code");
                    if Location_LT."Location Price Group" <> NewLocation_LT."Location Price Group" then begin
                        ItemJnlLine_LT."New Gross Sales Price (LCY)" := SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(2,
                                                                                                                           ItemJnlLine_LT."Item No.",
                                                                                                                           ItemJnlLine_LT."Variant Code",
                                                                                                                           ItemJnlLine_LT."New Location Code",
                                                                                                                           ItemJnlLine_LT."Posting Date");
                        ItemJnlLine_LT."New Valuation Price" := ItemJnlLine_LT."New Gross Sales Price (LCY)";
                    end;
                end;

                if PostTransfer_L then //begin

                    ItemJnlPostLine_LC.RunWithCheck(ItemJnlLine_LT);

                    // WHS PSB... ToDo muss anders behandelt werden
                    // FashionWhsePosting_FN(WhseJournalLine_GTT,SalesHeader,FALSE);
                    // ...WHS PSB

                //end;

                if DecimalBuffer_L > 0 then begin  //BEDAV HW nur im Falle einer Return Order kann der DecimalBuffer_L > 0 sein
                    PostNegPosAdjustment_FN(TransLine3, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, TrackingSpecification, 1, SalesHeader);  // Abgang
                    PostNegPosAdjustment_FN(TransLine3, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, DecimalBuffer_L, TrackingSpecification, 0, SalesHeader);  // Zugang
                end;
            end;
            //Fashion BEDAV TJ 13.02.17...
        end else
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromSalesDocument(SalesHeader,
                                                                             TransLine3,
                                                                             QtyToBeShipped,
                                                                             QtyToBeShippedBase,
                                                                             QtyToBeInvoiced,
                                                                             QtyToBeInvoicedBase,
                                                                             HeaderCreated_G,
                                                                             InvoiceLineNo_G,
                                                                             PostAsInvoiceSalesHeader_GT,
                                                                             PostAsInvoiceSalesLine_GT,
                                                                             PostAsInvoicePurchHeader_GT,
                                                                             PostAsInvoicePurchLine_GT);

        //...Fashion BEDAV TJ 13.02.17
    end;

    local procedure CreateNewTransferDim_FN(var ItemJournalLine_PT: Record "Item Journal Line"; ForNewLocation_P: Boolean; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20])
    var
        DimMgt: Codeunit DimensionManagement;
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        // beterna SKe 17.04.2019 aus CU 80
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

        TableID[1] := Type1;
        No[1] := No1;
        TableID[2] := Type2;
        No[2] := No2;
        TableID[3] := Type3;
        No[3] := No3;

        // Für DIM vom Lagerort
        TableID[4] := Type4;
        No[4] := No4;

        if ForNewLocation_P then
            ItemJournalLine_PT."New Dimension Set ID" :=
              DimMgt.GetDefaultDimID(
                TableID, No, ItemJournalLine_PT."Source Code",
                ItemJournalLine_PT."New Shortcut Dimension 1 Code", ItemJournalLine_PT."New Shortcut Dimension 2 Code", 0, 0)
        else
            ItemJournalLine_PT."Dimension Set ID" :=
              DimMgt.GetDefaultDimID(
                TableID, No, ItemJournalLine_PT."Source Code",
                ItemJournalLine_PT."Shortcut Dimension 1 Code", ItemJournalLine_PT."Shortcut Dimension 2 Code", 0, 0);
    end;

    [Scope('OnPrem')]
    procedure PostNegPosAdjustment_FN(var TransLine3: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; TrackingSpecification: Record "Tracking Specification"; EntryType_P: Option PosAdj,NegAdj; SalesHeader: Record "Sales Header"): Integer
    var
        FashionItem_LT: Record Item;
        Location_LT: Record Location;
        ItemJnlLine_LT: Record "Item Journal Line";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
    begin
        // Transfer
        with TransLine3 do begin
            if "Job No." <> '' then
                exit(0);
            if not ItemJnlRollRndg then begin
                RemAmt := 0;
                RemDiscAmt := 0;
            end;

            ItemJnlLine_LT.Init();
            ItemJnlLine_LT."Posting Date" := SalesHeader."Posting Date";
            ;
            ItemJnlLine_LT."Document Date" := SalesHeader."Document Date";

            ItemJnlLine_LT."Order Type" := ItemJnlLine_LT."Order Type"::Transfer;
            ItemJnlLine_LT."Order No." := SalesHeader."No.";
            ItemJnlLine_LT."External Document No." := SalesHeader."External Document No.";

            case EntryType_P of
                EntryType_P::NegAdj:
                    ItemJnlLine_LT."Entry Type" := ItemJnlLine_LT."Entry Type"::"Negative Adjmt.";
                EntryType_P::PosAdj:
                    ItemJnlLine_LT."Entry Type" := ItemJnlLine_LT."Entry Type"::"Positive Adjmt.";
            end;

            ItemJnlLine_LT.Validate("Item No.", "No.");
            ItemJnlLine_LT.Validate("Variant Code", "Variant Code");

            ItemJnlLine_LT.Description := Description;
            ItemJnlLine_LT."Document No." := ReturnRcptHeader."No.";

            ItemJnlLine_LT."Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
            ItemJnlLine_LT."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
            ItemJnlLine_LT."Dimension Set ID" := "Dimension Set ID";

            case EntryType_P of
                EntryType_P::NegAdj:
                    begin
                        ItemJnlLine_LT."Location Code" := SalesHeader."Transfer Cust. Location Code";
                        //BEDAV HW 29.10.15...
                        Location_LT.Get(ItemJnlLine_LT."Location Code");
                        if (Location_LT."Global Dimension 1 Code" <> ItemJnlLine_LT."Shortcut Dimension 1 Code") or
                          (Location_LT."Global Dimension 2 Code" <> ItemJnlLine_LT."Shortcut Dimension 2 Code") then
                            CreateNewTransferDim_FN(
                              ItemJnlLine_LT,
                              false,
                              Database::Location, ItemJnlLine_LT."Location Code",
                              Database::Item, ItemJnlLine_LT."Item No.",
                              Database::"Salesperson/Purchaser", ItemJnlLine_LT."Salespers./Purch. Code",
                              Database::"Work Center", ItemJnlLine_LT."Work Center No.");
                        //...BEDAV HW 29.10.15
                    end;
                EntryType_P::PosAdj:
                    ItemJnlLine_LT."Location Code" := "Location Code";
            end;

            //HB HW 29.10.15  ItemJnlLine_LT."New Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
            //HB HW 29.10.15  ItemJnlLine_LT."New Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
            //HB HW 29.10.15  ItemJnlLine_LT."New Dimension Set ID" := "Dimension Set ID"; //Fashion HW 29.10.15 statt: // ?? USC ItemJnlLine_LT."New Dimension Set ID" := "New Dimension Set ID";

            ItemJnlLine_LT."Source Code" := SrcCode;
            ItemJnlLine_LT."Gen. Prod. Posting Group" := "Gen. Prod. Posting Group";
            ItemJnlLine_LT."Inventory Posting Group" := "Posting Group";
            ItemJnlLine_LT."Gen. Bus. Posting Group" := "Gen. Bus. Posting Group";  // beterna USC 20.04.17 (#899)
            ItemJnlLine_LT."Unit of Measure Code" := "Unit of Measure Code";
            ItemJnlLine_LT."Qty. per Unit of Measure" := "Qty. per Unit of Measure";
            ItemJnlLine_LT."Bin Code" := "Bin Code";

            ItemJnlLine_LT.Quantity := QtyToBeShipped;
            ItemJnlLine_LT."Invoiced Quantity" := QtyToBeInvoiced;
            ItemJnlLine_LT."Quantity (Base)" := QtyToBeShippedBase;
            ItemJnlLine_LT."Invoiced Qty. (Base)" := QtyToBeInvoicedBase;

            ItemJnlLine_LT.Validate(Quantity);

            FashionItem_LT.Get("No.");
            ItemJnlLine_LT."Label Type" := FashionItem_LT."Label Type";
            ItemJnlLine_LT."Vendor No." := FashionItem_LT."Vendor No.";
            ItemJnlLine_LT."Vendor Item No." := FashionItem_LT."Vendor Item No.";
            ItemJnlLine_LT."Item Category Code" := "Item Category Code";
            //ItemJnlLine_LT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
            ItemJnlLine_LT.Season := FashionItem_LT.Season;
            ItemJnlLine_LT.Colour := Colour;
            ItemJnlLine_LT."Size Run" := "Size Run";
            ItemJnlLine_LT.Size := Size;
            ItemJnlLine_LT."Ident Numbers Type" := "Ident Numbers Type";
            ItemJnlLine_LT."EAN-Code" := "EAN-Code";
            ItemJnlLine_LT."Agent No." := SalesHeader."Agent No.";
            ItemJnlLine_LT."Country/Region Code" := SalesHeader."Sell-to Country/Region Code";
            ItemJnlLine_LT."Order Type (fix)" := SalesHeader."Order Type (fix)";
            ItemJnlLine_LT."Planned Delivery Date" := "Planned Delivery Date";
            ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";
            ItemJnlLine_LT."Order Season" := "Order Season";
            ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
            ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";
            ItemJnlLine_LT."Statistic Colour Code" := "Statistic Colour Code";  // BEDAV USC 16.10.15
            ItemJnlLine_LT.Brand := Brand;
            ItemJnlLine_LT.Division := FashionItem_LT.Division;
            ItemJnlLine_LT."Main Waregroup" := FashionItem_LT."Main Waregroup";
            ItemJnlLine_LT."Order Type (fix)" := "Order Type (fix)";
            ItemJnlLine_LT."Planned Delivery Date" := "Planned Delivery Date";
            ItemJnlLine_LT."Order Date" := SalesHeader."Order Date";
            ItemJnlLine_LT."Serial No." := TrackingSpecification."Serial No.";
            ItemJnlLine_LT."Lot No." := TrackingSpecification."Lot No.";
            ItemJnlLine_LT.FDim1 := FDim1;
            ItemJnlLine_LT.FDim2 := FDim2;
            ItemJnlLine_LT.FDim3 := FDim3;
            ItemJnlLine_LT.FDim4 := FDim4;
            ItemJnlLine_LT.FDim5 := FDim5;
            ItemJnlLine_LT.FDim6 := FDim6;
            ItemJnlLine_LT.FDim7 := FDim7;
            ItemJnlLine_LT.FDim8 := FDim8;
            ItemJnlLine_LT.FDim9 := FDim9;
            ItemJnlLine_LT.FDim10 := FDim10;
            ItemJnlLine_LT."Gross Sales Price (LCY)" := "Gross Sales Price (LCY)";
            ItemJnlLine_LT."Valuation Price" := ItemJnlLine_LT."Gross Sales Price (LCY)";
            ItemJnlLine_LT."Salespers./Purch. Code" := SalesHeader."Salesperson Code";

            ItemJnlPostLine_LC.RunWithCheck(ItemJnlLine_LT);

            //  // WHS PSB... // ToDo muss anders behandelt werden
            //  FashionWhsePosting_FN(WhseJournalLine_GTT,SalesHeader_GT,FALSE);
            //  // ...WHS PSB
        end;
    end;

    [Scope('OnPrem')]
    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    local procedure PostICDocuments()
    var
        SalesPost_LC: Codeunit "Sales-Post";
        PurchPost_LC: Codeunit "Purch.-Post";
    begin
        // beterna SKe 18.04.2019
        // IC Verkaufsrechnung und Einkaufsrechnung buchen
        Clear(SalesPost_LC);
        SalesPost_LC.Run(PostAsInvoiceSalesHeader_GT);
        Clear(PurchPost_LC);
        PurchPost_LC.Run(PostAsInvoicePurchHeader_GT);
    end;
}

