codeunit 5079421 "Release Purch. Document Fcts."
{
    // beterna SKe 17.06.2019 - erstellt.
    // beterna CLI 09.08.2019 - setzen "Do not open Item Charge Page" in Fkt. CreateFreightChargeLine_FN


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure UpdateInvoiceDifference(var PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 17.06.2019
        // BEDAV CZ 24.02.16 aus COD 415 Release Purchase Document
        PurchaseHeader_PT."Invoice Amount Difference" := 0;
        PurchaseHeader_PT."Released User" := '';
        PurchaseHeader_PT."Released Date" := 0D;
        PurchaseHeader_PT."Released Time" := 0T;
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) or
            (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo")
        then begin
            CalcInvoiceDifference_FN(PurchaseHeader_PT);
            PurchaseHeader_PT."Released User" := UserId();
            PurchaseHeader_PT."Released Date" := Today();
            PurchaseHeader_PT."Released Time" := Time();
        end;

    end;

    [Scope('OnPrem')]
    procedure CalcInvoiceDifference_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        ININVOICHeader_LT: Record "IN INVOIC Header";
        ININVOICMgt_LC: Codeunit "IN INVOIC Mgt.";
    begin
        // Fashion BEDAV CZ 24.02.16
        // Rechnungsbetrag Differenz berechnen und EDI IN INVOIC aktualisieren
        if PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type"::"Credit Memo"] then begin
            PurchaseHeader_PT.TestField(Status, PurchaseHeader_PT.Status::Released);
            PurchaseHeader_PT.CalcFields("Amount Including VAT");
            PurchaseHeader_PT."Invoice Amount Difference" := PurchaseHeader_PT."Check Total (Document)" - PurchaseHeader_PT."Amount Including VAT";

            if PurchaseHeader_PT."Source Type" in [Database::"IN INVOIC Header"] then begin
                ININVOICHeader_LT.LockTable();
                if ININVOICHeader_LT.Get(PurchaseHeader_PT."Source No.") then begin
                    Clear(ININVOICMgt_LC);
                    ININVOICMgt_LC.UpdateInInvoicAmount(PurchaseHeader_PT, ININVOICHeader_LT);
                    ININVOICHeader_LT.Modify();
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateFreightChargeLine_FN(var PurchaseHeader_PT: Record "Purchase Header"; ItemChargeAmount_P: Decimal; ChargeType_P: Option ,"&Zu gleichen Teilen","&Betrag")
    var
        PurchaseLine_LT: Record "Purchase Line";
        ItemChargeAssgntPurch_LC: Codeunit "Item Charge Assgnt. (Purch.)";
        NextCounter_L: Integer;
    begin
        // beterna SKe 17.06.2019
        // Frachtkostenzeile Artikelzuschlag erstellen.
        // Aus Purchase Header -  Fashion BEDAV CZ 24.02.16
        if not (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice]) then
            exit;

        // Div. Prüfungen...
        if ItemChargeAmount_P = 0 then
            exit;

        // Div. Prüfungen...
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        if PurchaseLine_LT.IsEmpty() then
            exit;

        // zuvor Frachtkosten löschen
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange("Freight Charge Line", true);
        PurchaseLine_LT.DeleteAll(true);

        // beterna CLI 08.11.2018 #1237...
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.FindLast();
        NextCounter_L := PurchaseLine_LT."Line No." + 10000;
        // ...beterna CLI 08.11.2018

        // neue Zeile anlegen.....
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";
        PurchaseLine_LT."Line No." := NextCounter_L;
        PurchaseLine_LT.Insert();
        PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::"Charge (Item)");
        PurchaseLine_LT.Validate("No.", PurchaseHeader_PT."Freight Charge Code");
        PurchaseLine_LT.Validate("Expected Receipt Date", PurchaseHeader_PT."Expected Receipt Date");
        PurchaseLine_LT.Validate(Quantity, 1);
        // Bei Freigabe des Beleges wird der Betrag der im Kopf eingegeben wird der "Rechnungsbetrag (Beleg)" im Kopf mit dem Bruttobetrag der Rechnung verglichen
        PurchaseLine_LT.Validate("Direct Unit Cost", ItemChargeAmount_P);
        PurchaseLine_LT."Freight Charge Line" := true;
        PurchaseLine_LT.Modify();

        // PurchaseLine_LT.DontOpenItemChargePage_FN(TRUE);
        PurchaseLine_LT.ShowItemChargeAssgnt();

        Clear(ItemChargeAssgntPurch_LC);
        ItemChargeAssgntPurch_LC.SuggestAssgnt2(PurchaseLine_LT,
                                                PurchaseLine_LT.Quantity,
                                                PurchaseLine_LT."Direct Unit Cost",
                                                ChargeType_P);
    end;

    [Scope('OnPrem')]
    procedure CheckICDoc_FN(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
        OnlyItemsCanBeTransferredIcErr: Label 'Only items can be transferred intercompany.';
        OnlyDocumentTypesCanBeTransferredIcErr: Label 'Only document types %1 or %2 can be transferred intercompany.', Comment = '%1 %2';
    begin
        // beterna SKe 01.07.2019
        // IC - Prüfungen. Aus COD 415 Release Purchase Document.
        if (PurchHeader_PT."Pay-to IC Partner Code" = '') or PurchHeader_PT."Created from IC Inbox Trans." then
            exit;

        if not (PurchHeader_PT."Document Type" in [PurchHeader_PT."Document Type"::Order,
                                                  PurchHeader_PT."Document Type"::"Return Order"])
           then
            Error(OnlyDocumentTypesCanBeTransferredIcErr, Format(PurchHeader_PT."Document Type"::Order), Format(PurchHeader_PT."Document Type"::"Return Order"));

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetFilter(Type, '<>%1', PurchLine_LT.Type::Item);
        if not PurchLine_LT.IsEmpty() then
            Error(OnlyItemsCanBeTransferredIcErr);
    end;

    [Scope('OnPrem')]
    procedure SetStatusOnPurchLinesOnReopen_FN(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 03.07.2019
        // Status auf Purchase Lines setzen (Reopen)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll(Status, PurchHeader_PT.Status);
    end;

    [Scope('OnPrem')]
    procedure SetStatusOnPurchLinesOnRelease_FN(PurchHeader_PT: Record "Purchase Header"; var LinesWereModified_P: Boolean)
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 03.07.2019
        // Status auf Purchase Lines setzen (Release)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll(Status, PurchHeader_PT.Status);
        LinesWereModified_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckOpenItemDistribution_FN(PurchHeader_PT: Record "Purchase Header")
    var
        DistributionHeaderPurchase_LT: Record "Distribution Header Purchase";
        PurchaseOrderCannotBeReopenedErr: Label 'Item Distribution existing for purchase order ''%1'' %2. Purchase order cannot be reopened.', Comment = '%1 %2';
    begin
        // Fashion BEDAV MTH 13.07.15
        // Prüfen, ob Einkaufsverteiler existiert bei Reopen
        if PurchHeader_PT."Document Type" <> PurchHeader_PT."Document Type"::Order then
            exit;

        DistributionHeaderPurchase_LT.Reset();
        DistributionHeaderPurchase_LT.SetRange("Allocation Type", DistributionHeaderPurchase_LT."Allocation Type"::Purchase);
        DistributionHeaderPurchase_LT.SetRange("Source Document No.", PurchHeader_PT."No.");
        if not DistributionHeaderPurchase_LT.IsEmpty() then
            Error(PurchaseOrderCannotBeReopenedErr, PurchHeader_PT."No.", DistributionHeaderPurchase_LT.TableCaption());
    end;

    [Scope('OnPrem')]
    procedure SendAsEDI(var PurchHeader_PT: Record "Purchase Header")
    var
        EDIExportHandler_LT: Record "EDI Export Handler";
        EDIPartnerOrderType_LT: Record "EDI Partner Order Type";
        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
    begin
        // beterna SKe 05.07.2019
        // Als EDI-Dokument versenden
        if PurchHeader_PT.Status <> PurchHeader_PT.Status::Released then
            // Event wird mehrfach aufgerufen in COD415 Release Purchase Document
            exit;

        if PurchHeader_PT."Send as EDI" then
            EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Purchase Header",
                                                        PurchHeader_PT."Document Type".AsInteger(),
                                                        PurchHeader_PT."No.",
                                                        EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS",
                                                        EDIExportHandler_LT,
                                                        EDIExportHandler_LT.Status::Create,
                                                        false,
                                                        // autom. Erstellung
                                                        EDIPartnerOrderType_LT."Create OUT ORDER"::"Purchase Order Release"); // OUT Order Erstellung bei Release
    end;
}

