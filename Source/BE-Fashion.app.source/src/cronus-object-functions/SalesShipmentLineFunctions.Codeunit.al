codeunit 5232561 "Sales Shipment Line Functions"
{
    // beterna KWE 20.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure PostedWhseShpmtShown_FN(PostedWhseShpmtLine_PT: Record "Posted Whse. Shipment Line"; SalesLine_PT: Record "Sales Line"): Boolean
    var
        PostedWhseShpmtLine_LT: Record "Posted Whse. Shipment Line";
        SalesLine_LT: Record "Sales Line";
        LastDocNo_L: Code[20];
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB111
        PostedWhseShpmtLine_LT.Reset();
        PostedWhseShpmtLine_LT.SetRange("No.", PostedWhseShpmtLine_PT."No.");
        PostedWhseShpmtLine_LT.SetRange("Posted Source Document", PostedWhseShpmtLine_PT."Posted Source Document");
        if not PostedWhseShpmtLine_LT.IsEmpty() then begin
            PostedWhseShpmtLine_LT.SetFilter("Posted Source No.", '<>%1', PostedWhseShpmtLine_PT."Posted Source No.");
            if not PostedWhseShpmtLine_LT.IsEmpty() then begin
                PostedWhseShpmtLine_LT.SetRange("Posted Source No.");
                PostedWhseShpmtLine_LT.FindFirst();
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                SalesLine_LT.SetRange("Shipment No.", PostedWhseShpmtLine_LT."Posted Source No.");
                if not SalesLine_LT.IsEmpty() then
                    exit(true);
            end else begin
                PostedWhseShpmtLine_LT.SetRange("Posted Source No.");
                PostedWhseShpmtLine_LT.Find('-');
                repeat
                    if LastDocNo_L <> PostedWhseShpmtLine_LT."Posted Source No." then begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                        SalesLine_LT.SetRange("Shipment No.", PostedWhseShpmtLine_LT."Posted Source No.");
                        if not SalesLine_LT.IsEmpty() then
                            exit(true);
                        LastDocNo_L := PostedWhseShpmtLine_LT."Posted Source No.";
                    end;
                until PostedWhseShpmtLine_LT.Next() = 0;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterInitFromSalesLine(var SalesShipmentLine_PT: Record "Sales Shipment Line"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna KWE 05.08.2019
        // Bei direkter Rechnungsbuchung ohne Lieferbezug auch Quantity in Invoice füllen
        // Übernommen aus TAB111 InitFromSalesLine() BEDAV SF 26.07.16
        with SalesShipmentLine_PT do
            case SalesLine_PT."Document Type" of
                SalesLine_PT."Document Type"::Invoice:
                    begin
                        "Quantity in Invoice" := "Quantity Invoiced";
                        "Complete in Invoice" := "Quantity in Invoice" = Quantity;
                    end;
            end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterInsertInvLineFromShptLine_FN(var SalesLine_PT: Record "Sales Line"; SalesOrderLine_PT: Record "Sales Line"; NextLineNo_P: Integer; SalesShipmentLine_PT: Record "Sales Shipment Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        SalesCommentLineFunctions_LC: Codeunit "Sales Comment Line Functions";
    begin
        // beterna KWE 20.08.2019
        // [PROV]
        // Übernommen aus TAB111 "Sales Shipment Line" - InsertInvLineFromShptLine().
        with SalesShipmentLine_PT do begin
            CommissionMgt_LC.CopySalesDocCommToDocComm(SalesOrderLine_PT, SalesLine_PT);
            // ...PROV
            SalesCommentLineFunctions_LC.CopyExtCommentLines_FN(SalesCommentLine_LT."Document Type"::Order, SalesLine_PT."Document Type", "Order No.",
                                                    SalesLine_PT."Document No.", "Order Line No.", SalesLine_PT."Line No.");
        end;
    end;

    [Scope('OnPrem')]
    procedure BeforeInsertInvLineFromShptLine_FN(SalesShipmentLine_PT: Record "Sales Shipment Line"; var SalesLine_PT: Record "Sales Line"; SalesOrderLine_PT: Record "Sales Line")
    var
        SalesInvHeader: Record "Sales Header";
    begin
        // beterna USC 01.02.2018
        SalesLine_PT."Posted Whse. Shipment No." := SalesShipmentLine_PT."Posted Whs. Shipm. No.";  // BEDAV SF 26.02.16
        SalesLine_PT."Posted Whs. Shipm. No." := SalesShipmentLine_PT."Posted Whs. Shipm. No.";  // BEDAV FD 31.01.17
        SalesLine_PT."Posted Whs. Shipm. Line No." := SalesShipmentLine_PT."Posted Whs. Shipm. Line No.";  // BEDAV FD 31.01.17

        SalesInvHeader.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        SalesLine_PT.Status := SalesInvHeader.Status;
    end;

    [Scope('OnPrem')]
    procedure InsertDescriptionLineWithShipmentNo(var SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: integer)
    var
        PostedWhseShpmtLine_LT: Record "Posted Whse. Shipment Line";
        SalesShipmentLineFunctions_LC: Codeunit "Sales Shipment Line Functions";
        TranslationHelper: Codeunit "Translation Helper";
        ShipmentNoTxt: Label 'Shipment No. %1 (%2):', Comment = '%1, %2';
    begin
        // beterna SKe 03.01.2020
        // Insert Description Line With Shipment No./ Whse. Shipment No. to invoice.
        with SalesShipmentLine do begin
            PostedWhseShpmtLine_LT.Reset();
            PostedWhseShpmtLine_LT.SetCurrentKey("Posted Source No.", "Posting Date");
            PostedWhseShpmtLine_LT.SetRange("Posted Source No.", "Document No.");
            PostedWhseShpmtLine_LT.SetRange("Posted Source Document", PostedWhseShpmtLine_LT."Posted Source Document"::"Posted Shipment");
            if PostedWhseShpmtLine_LT.FindFirst() then
                if not SalesShipmentLineFunctions_LC.PostedWhseShpmtShown_FN(PostedWhseShpmtLine_LT, TempSalesLine) then begin
                    SalesLine.Init();
                    SalesLine."Line No." := NextLineNo;
                    SalesLine."Document Type" := TempSalesLine."Document Type";
                    SalesLine."Document No." := TempSalesLine."Document No.";
                    TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");

                    // BEDAV USC 16.02.2017...
                    SalesLine.Description := StrSubstNo(ShipmentNoTxt, PostedWhseShpmtLine_LT."No.", PostedWhseShpmtLine_LT."Posting Date");
                    TranslationHelper.RestoreGlobalLanguage();
                    // ...BEDAV USC 16.02.2017

                    SalesLine.Insert();
                    NextLineNo := NextLineNo + 10000;
                end
            else begin
                SalesLine.Init();
                SalesLine."Line No." := NextLineNo;
                SalesLine."Document Type" := TempSalesLine."Document Type";
                SalesLine."Document No." := TempSalesLine."Document No.";

                // BEDAV USC 16.02.2017...
                TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
                SalesLine.Description := StrSubstNo(ShipmentNoTxt, "Document No.", "Posting Date");
                TranslationHelper.RestoreGlobalLanguage();
                // ...BEDAV USC 16.02.2017

                SalesLine.Insert();
                NextLineNo := NextLineNo + 10000;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertDescriptionLineWithExternalDocNo(var SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: integer)
    var
        SalesHeaderOrder_LT: Record "Sales Header";
        TranslationHelper: Codeunit "Translation Helper";
        ExternalDocNoTxt: Label 'External Doc.No. %1.', Comment = '%1';
    begin
        // beterna SKe 03.01.2020
        // Insert Description line With External Document No. from Sales Order
        with SalesShipmentLine do
            // BEDAV SF 20.04.15...
            if SalesHeaderOrder_LT.Get(SalesHeaderOrder_LT."Document Type"::Order, "Order No.") and
               (SalesHeaderOrder_LT."External Document No." <> '')
            then begin
                SalesLine.Init();
                SalesLine."Line No." := NextLineNo;
                SalesLine."Document Type" := TempSalesLine."Document Type";
                SalesLine."Document No." := TempSalesLine."Document No.";

                // BEDAV USC 16.02.2017...
                TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
                SalesLine.Description := CopyStr(StrSubstNo(ExternalDocNoTxt, SalesHeaderOrder_LT."External Document No."), 1, MaxStrLen(SalesLine.Description));
                TranslationHelper.RestoreGlobalLanguage();
                // ...BEDAV USC 16.02.2017

                SalesLine.Insert();
                NextLineNo := NextLineNo + 10000;
            end;
            // ...BEDAV SF 20.04.15
    end;

    [Scope('OnPrem')]
    procedure InsertDescriptionLineWithShipToAddr(var SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: integer)
    var
        SalesShpmtHeader_LT: Record "Sales Shipment Header";
        TranslationHelper: Codeunit "Translation Helper";
        ShippedToTxt: Label 'Shipped to';
    begin
        // beterna SKe 03.01.2020
        // Insert Description line with Ship-to infos
        with SalesShipmentLine do begin
            SalesShpmtHeader_LT.Get("Document No.");
            if (SalesShpmtHeader_LT."Ship-to Name" <> SalesInvHeader."Ship-to Name") or
               (SalesShpmtHeader_LT."Ship-to Name 2" <> SalesInvHeader."Ship-to Name 2") or
               (SalesShpmtHeader_LT."Ship-to Address" <> SalesInvHeader."Ship-to Address") or
               (SalesShpmtHeader_LT."Ship-to Address 2" <> SalesInvHeader."Ship-to Address 2") or
               (SalesShpmtHeader_LT."Ship-to City" <> SalesInvHeader."Ship-to City") or
               (SalesShpmtHeader_LT."Ship-to Post Code" <> SalesInvHeader."Ship-to Post Code") or
               (SalesShpmtHeader_LT."Ship-to County" <> SalesInvHeader."Ship-to County") or
               (SalesShpmtHeader_LT."Ship-to Country/Region Code" <> SalesInvHeader."Ship-to Country/Region Code")
            then begin
                SalesLine.Init();
                SalesLine."Line No." := NextLineNo;
                SalesLine."Document Type" := TempSalesLine."Document Type";
                SalesLine."Document No." := TempSalesLine."Document No.";

                // BEDAV USC 16.02.2017...
                TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
                SalesLine.Description := ShippedToTxt;
                TranslationHelper.RestoreGlobalLanguage();
                // ...BEDAV USC 16.02.2017

                SalesLine.Insert();
                NextLineNo := NextLineNo + 10000;

                SalesLine.Init();
                SalesLine."Line No." := NextLineNo;
                SalesLine."Document Type" := TempSalesLine."Document Type";
                SalesLine."Document No." := TempSalesLine."Document No.";
                SalesLine.Description := CopyStr(SalesShpmtHeader_LT."Ship-to Name", 1, MaxStrLen(SalesLine.Description));
                SalesLine.Insert();
                NextLineNo := NextLineNo + 10000;

                SalesLine.Init();
                SalesLine."Line No." := NextLineNo;
                SalesLine."Document Type" := TempSalesLine."Document Type";
                SalesLine."Document No." := TempSalesLine."Document No.";
                SalesLine.Description := CopyStr(SalesShpmtHeader_LT."Ship-to Address", 1, MaxStrLen(SalesLine.Description));
                SalesLine.Insert();
                NextLineNo := NextLineNo + 10000;

                SalesLine.Init();
                SalesLine."Line No." := NextLineNo;
                SalesLine."Document Type" := TempSalesLine."Document Type";
                SalesLine."Document No." := TempSalesLine."Document No.";
                SalesLine.Description := CopyStr(SalesShpmtHeader_LT."Ship-to Post Code" +
                  '  ' + SalesShpmtHeader_LT."Ship-to City", 1, MaxStrLen(SalesLine.Description));
                SalesLine.Insert();
                NextLineNo := NextLineNo + 10000;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetQuantityOnSalesLine(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        // beterna SKe 03.01.2020
        // Only add quantity to invoice that is not already in another invoice
        IsHandled := true;
        with SalesShipmentLine do
            if (Abs(Quantity) - Abs("Quantity in Invoice")) > 0 then
                SalesLine.Validate(Quantity, Quantity - "Quantity in Invoice");
    end;

    [Scope('OnPrem')]
    procedure CheckIfInsertSalesLine(var SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        // beterna SKe 03.01.2020
        // Only add sales line if rem. quantity to invoice is enough        
        with SalesShipmentLine do
            if (Abs(Quantity) - Abs("Quantity in Invoice")) > 0 then
                IsHandled := false
            else
                IsHandled := true; // skip line
    end;
}

