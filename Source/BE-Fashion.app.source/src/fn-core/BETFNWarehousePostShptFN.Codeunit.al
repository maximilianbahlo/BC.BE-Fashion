/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5138662 "BET FN Warehouse Post Shpt FN"
{
    // [be-commerce],[edi],FK,IC
    // Fashion WHS PSB - Warehouse Entries im Stapel buchen
    // 
    // BEDAV FL 13.05.14 Fkt. PreparePosting inkl Einbindung in den Buchungsprozess
    // BEDAV USC 19.09.14 - "Ship-to Code" an Posted Warehouse Shipment Header übertragen
    // BEDAV LT 30.10.14 Lieferadressfelder an Posted Warehouse Shipment Header übertragen
    // BEDAV LT 30.10.14 Paket geb. WA Nr. füllen
    // BEDAV LT 20.04.15 CreateInvoiceFromPstdWhseSh_FN Kriterien Rechnungstrennung müssen identisch zu C64 "Lieferzeilen holen" sein
    // BEDAV TK 09.07.15 IC nicht bei WA aus Umlagerungsauftrag
    // BEDAV CLI 05.10.15 Ticket #544: IC nur bei WA aus VK-Auftrag
    // BEDAV TK 16.10.2016 Ticket 559
    // BEDAV SF 18.02.16 Upd. WA Zeilen für Destination Typ Kunde
    // BEDAV SF 23.02.16 Umstellung Funktion zum Erstellen der VK-Rechnungen, damit dies mit C64 bei Sammelrechnung einheitlich ist
    // BEDAV SF 26.02.16 alte Frachtberechnung gelöscht fkt. WriteForwardingExpences_FN und Code in HandleSalesLine
    // BEDAV SF 26.02.16 CreatePostedWhseShipFreightCost
    // BEDAV SF 01.03.16 Frachtberechnung
    // BEDAV SF 15.03.16 Vorauszahlung
    // BEDAV SF 29.03.16 CHECKDESADV auskommentiert, wird durch AxS bearbeitet und einkommentiert - 11.04.2016 BL erledigt
    // BEDAV SF 29.03.16 SetPostSalesInvoice, PostSalesInvoice
    // BEDAV BL 11.04.2016 Anpassung CheckDESADV_FN - OUTPRICAT Erstellung auf neue EDI Routine angepasst
    // BEDAV CZ 12.04.16 Ausführung CheckDESADV_FN erst nach Paketarchiv
    // BEDAV CZ 24.05.16 alter Quellcode für Erstellung OUT DESADV entfernt, da Felder nicht mehr vorhanden
    // BEDAV FD 26.01.17 [IntegrationEvent] OnBeforePostWhseShpt_FN(VAR WhseShptHeader_PT : Record "Warehouse Shipment Header")
    // beterna MTH 14.09.18 #1207
    // beterna SKe 10.04.2019 - CheckSalesHeaderInFieldsWithSalesShpHeader_FN(), FillSalesHeaderInvFieldsFromSaleShpHeader_FN() nun aus "Sales-Get Shipment Functions" (#11601).
    // 
    // beterna SKe 20.05.2019 - FN Business Central: eigene Buchungsfunktion für Warenausgänge. Ersetzt CU 5763.
    // beterna KWE 26.07.2019 - PostSalesInvoice_FN() SalesHeaderFunctions_LC verwendet
    // beterna CLI 30.07.2019 - Funktionsaufruf für Funktion FillWhseShpmtLineFields_FN angepasst

    Permissions = TableData "Whse. Item Tracking Line" = r,
                  TableData "Posted Whse. Shipment Header" = im,
                  TableData "Posted Whse. Shipment Line" = i;
    TableNo = "Warehouse Shipment Line";

    trigger OnRun()
    begin
        OnBeforeRun(Rec);

        WhseShptLine.Copy(Rec);

        Code();
        Rec := WhseShptLine;

        OnAfterRun(Rec);
    end;

    var
        WhseRqst: Record "Warehouse Request";
        WhseShptHeader: Record "Warehouse Shipment Header";
        WhseShptLine: Record "Warehouse Shipment Line";
        SalesHeader: Record "Sales Header";
        PurchHeader: Record "Purchase Header";
        TransHeader: Record "Transfer Header";
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        SalesInvHeader: Record "Sales Invoice Header";
        ReturnShptHeader: Record "Return Shipment Header";
        PurchCrMemHeader: Record "Purch. Cr. Memo Hdr.";
        TransShptHeader: Record "Transfer Shipment Header";
        Location: Record Location;
        ServiceHeader: Record "Service Header";
        ServiceShptHeader: Record "Service Shipment Header";
        ServiceInvHeader: Record "Service Invoice Header";
        TempPostWhsShipHeader_GTT: Record "Posted Whse. Shipment Header" temporary;
        TempSalesInvoiceHeader_GTT: Record "Sales Invoice Header" temporary;
        TempSalesInvoicesToPost_GTT: Record "Sales Header" temporary;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        WMSMgt: Codeunit "WMS Management";
        LastShptNo: Code[20];
        PostingDate: Date;
        CounterSourceDocOK: Integer;
        CounterSourceDocTotal: Integer;
        Print: Boolean;
        Invoice: Boolean;
        InvoiceService: Boolean;
        CreateInvoice_G: Boolean;
        SourceDocumentIsNotReleasedErr: Label 'The source document %1 %2 is not released.', Comment = '%1 %2';
        NothingToPostErr: Label 'There is nothing to post.';
        NumberOfSourceDocumentsPostedLbl: Label 'Number of source documents posted: %1 out of a total of %2.', Comment = '%1 %2';
        ShipLinesHaveBeenPostedMsg: Label 'Ship lines have been posted.';
        SomeShipLinesRemainErr: Label 'Some ship lines remain.';
        YouCannotShipMoreThanHaveBeenPickedErr: Label '%1, %2 %3: you cannot ship more than have been picked for the item tracking lines.', Comment = '%1 %2 %3';
        IsNotWithinRangeOfAllowedPostingDatesErr: Label 'is not within your range of allowed posting dates';
        FullATONotPostedErr: Label 'Warehouse shipment %1, Line No. %2 cannot be posted, because the full assemble-to-order quantity on the source document line must be shipped first.', Comment = '%1 %2';

    local procedure "Code"()
    begin
        ClearWhseJnlBuffer_FN();
        // Fashion: Nachgelagerte Lagerplatzpostenbuchung
        WhseShptLine.SetCurrentKey(WhseShptLine."No.");
        WhseShptLine.SetRange(WhseShptLine."No.", WhseShptLine."No.");
        OnBeforeCheckWhseShptLines(WhseShptLine);
        WhseShptLine.SetFilter(WhseShptLine."Qty. to Ship", '>0');
        if WhseShptLine.Find('-') then
            repeat
                WhseShptLine.TestField(WhseShptLine."Unit of Measure Code");
                if WhseShptLine."Shipping Advice" = WhseShptLine."Shipping Advice"::Complete then
                    WhseShptLine.TestField(WhseShptLine."Qty. (Base)", WhseShptLine."Qty. to Ship (Base)" + WhseShptLine."Qty. Shipped (Base)");
                WhseRqst.Get(
                  WhseRqst.Type::Outbound, WhseShptLine."Location Code", WhseShptLine."Source Type", WhseShptLine."Source Subtype", WhseShptLine."Source No.");
                if WhseRqst."Document Status" <> WhseRqst."Document Status"::Released then
                    Error(SourceDocumentIsNotReleasedErr, WhseShptLine."Source Document", WhseShptLine."Source No.");
                GetLocation(WhseShptLine."Location Code");
                if Location."Require Pick" and (WhseShptLine."Shipping Advice" = WhseShptLine."Shipping Advice"::Complete) then
                    CheckItemTrkgPicked(WhseShptLine);
                if Location."Bin Mandatory" then
                    WhseShptLine.TestField(WhseShptLine."Bin Code");
                if not WhseShptLine."Assemble to Order" then
                    if not WhseShptLine.FullATOPosted() then
                        Error(FullATONotPostedErr, WhseShptLine."No.", WhseShptLine."Line No.");

                OnAfterCheckWhseShptLine(WhseShptLine);
            until WhseShptLine.Next() = 0
        else
            Error(NothingToPostErr);

        CounterSourceDocOK := 0;
        CounterSourceDocTotal := 0;

        GetLocation(WhseShptLine."Location Code");
        WhseShptHeader.Get(WhseShptLine."No.");
        WhseShptHeader.TestField("Posting Date");
        OnAfterCheckWhseShptLines(WhseShptHeader, WhseShptLine);
        if WhseShptHeader."Shipping No." = '' then begin
            WhseShptHeader.TestField("Shipping No. Series");
            WhseShptHeader."Shipping No." :=
              NoSeriesMgt.GetNextNo(
                WhseShptHeader."Shipping No. Series", WhseShptHeader."Posting Date", true);
        end;
        // Commit();
        WhseShptHeader."Create Posted Header" := true;
        WhseShptHeader.Modify();

        WhseShptLine.SetCurrentKey(WhseShptLine."No.", WhseShptLine."Source Type", WhseShptLine."Source Subtype", WhseShptLine."Source No.", WhseShptLine."Source Line No.");
        WhseShptLine.FindSet(true, true);

        DeleteGlobalBuffers_FN();

        repeat
            WhseShptLine.SetSourceFilter(WhseShptLine."Source Type", WhseShptLine."Source Subtype", WhseShptLine."Source No.", -1, false);
            GetSourceDocument();
            MakePreliminaryChecks();
            // statt (CRONUS):
            // InitSourceDocumentLines(WhseShptLine);
            // InitSourceDocumentHeader;
            InitSourceDocumentHeader();
            InitSourceDocumentLines(WhseShptLine);
            // Commit();
            CounterSourceDocTotal := CounterSourceDocTotal + 1;

            OnBeforePostSourceDocument(WhseShptLine, PurchHeader, SalesHeader, TransHeader);
            PostSourceDocument(WhseShptLine);

            if WhseShptLine.FindLast() then;
            WhseShptLine.SetRange(WhseShptLine."Source Type");
            WhseShptLine.SetRange(WhseShptLine."Source Subtype");
            WhseShptLine.SetRange(WhseShptLine."Source No.");
        until WhseShptLine.Next() = 0;

        // Fashion ..
        OnAfterPostWhseShipmentOnBeforeCreateInvoice_FN(WhseShptHeader);
        CreateAndPostSalesInvoice_FN(WhseShptHeader."Shipping No.");
        // .. Fashion

        OnAfterPostWhseShipment(WhseShptHeader);

        // Fashion ..
        RegisterWhseJnlLines_FN; // Nachgelagerte Lagerplatzpostenbuchung
        PrintDocuments_FN(WhseShptHeader."Shipping No."); // Geb. WA drucken
        PostSalesInvoice_FN(TempSalesInvoicesToPost_GTT); // VK-Rechnung buchen
        // .. Fashion

        Clear(WMSMgt);
        Clear(WhseJnlRegisterLine);

        WhseShptLine.Reset();
    end;

    local procedure GetSourceDocument()
    begin
        case WhseShptLine."Source Type" of
            Database::"Sales Line":
                begin
                    SalesHeader.LockTable();
                    SalesHeader.Get(WhseShptLine."Source Subtype", WhseShptLine."Source No.");
                end;
            Database::"Purchase Line":
                begin
                    // Return Order
                    PurchHeader.LockTable();
                    PurchHeader.Get(WhseShptLine."Source Subtype", WhseShptLine."Source No.");
                end;
            Database::"Transfer Line":
                begin
                    TransHeader.LockTable();
                    TransHeader.Get(WhseShptLine."Source No.");
                end;
            Database::"Service Line":
                begin
                    ServiceHeader.LockTable();
                    ServiceHeader.Get(WhseShptLine."Source Subtype", WhseShptLine."Source No.");
                end;
        end;
    end;

    local procedure MakePreliminaryChecks()
    var
        GenJnlCheckLine: Codeunit "Gen. Jnl.-Check Line";
    begin
        if GenJnlCheckLine.DateNotAllowed(WhseShptHeader."Posting Date") then
            WhseShptHeader.FieldError(WhseShptHeader."Posting Date", IsNotWithinRangeOfAllowedPostingDatesErr);
    end;

    local procedure InitSourceDocumentHeader()
    var
        SalesRelease: Codeunit "Release Sales Document";
        PurchRelease: Codeunit "Release Purchase Document";
        ReleaseServiceDocument: Codeunit "Release Service Document";
        ModifyHeader: Boolean;
        ReRelease_L: Boolean;
    begin
        OnBeforeInitSourceDocumentHeader(WhseShptLine);

        case WhseShptLine."Source Type" of
            Database::"Sales Line":
                begin
                    if (SalesHeader."Posting Date" = 0D) or
                       (SalesHeader."Posting Date" <> WhseShptHeader."Posting Date")
                    then begin
                        SalesRelease.Reopen(SalesHeader);
                        SalesRelease.SetSkipCheckReleaseRestrictions();
                        SalesHeader.SetHideValidationDialog(true);

                        SalesHeader.Validate("Posting Date", WhseShptHeader."Posting Date");
                        // SalesRelease.Run(SalesHeader);
                        ReRelease_L := true;
                        ModifyHeader := true;
                    end;
                    // IF (WhseShptHeader."Shipment Date" <> 0D) AND
                    // (WhseShptHeader."Shipment Date" <> SalesHeader."Shipment Date")
                    // then begin
                    // SalesHeader."Shipment Date" := WhseShptHeader."Shipment Date";
                    // ModifyHeader := TRUE;
                    // end;
                    if (WhseShptHeader."External Document No." <> '') and
                       (WhseShptHeader."External Document No." <> SalesHeader."External Document No.")
                    then begin
                        SalesHeader."External Document No." := WhseShptHeader."External Document No.";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipping Agent Code" <> '') and
                       (WhseShptHeader."Shipping Agent Code" <> SalesHeader."Shipping Agent Code")
                    then begin
                        SalesHeader."Shipping Agent Code" := WhseShptHeader."Shipping Agent Code";
                        SalesHeader."Shipping Agent Service Code" := WhseShptHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipping Agent Service Code" <> '') and
                       (WhseShptHeader."Shipping Agent Service Code" <>
                        SalesHeader."Shipping Agent Service Code")
                    then begin
                        SalesHeader."Shipping Agent Service Code" :=
                          WhseShptHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipment Method Code" <> '') and
                       (WhseShptHeader."Shipment Method Code" <> SalesHeader."Shipment Method Code")
                    then begin
                        SalesHeader."Shipment Method Code" := WhseShptHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    if ModifyHeader then begin
                        SalesHeader.Modify();
                        if ReRelease_L then
                            SalesRelease.Run(SalesHeader);
                    end;
                end;
            Database::"Purchase Line":
                // Return Order
                begin
                    if (PurchHeader."Posting Date" = 0D) or
                       (PurchHeader."Posting Date" <> WhseShptHeader."Posting Date")
                    then begin
                        PurchRelease.Reopen(PurchHeader);
                        PurchRelease.SetSkipCheckReleaseRestrictions();
                        PurchHeader.SetHideValidationDialog(true);
                        PurchHeader.Validate("Posting Date", WhseShptHeader."Posting Date");
                        PurchRelease.Run(PurchHeader);
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipment Date" <> 0D) and
                       (WhseShptHeader."Shipment Date" <> PurchHeader."Expected Receipt Date")
                    then begin
                        PurchHeader."Expected Receipt Date" := WhseShptHeader."Shipment Date";
                        ModifyHeader := true;
                    end;
                    if WhseShptHeader."External Document No." <> '' then begin
                        PurchHeader."Vendor Authorization No." := WhseShptHeader."External Document No.";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipment Method Code" <> '') and
                       (WhseShptHeader."Shipment Method Code" <> PurchHeader."Shipment Method Code")
                    then begin
                        PurchHeader."Shipment Method Code" := WhseShptHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    if ModifyHeader then
                        PurchHeader.Modify();
                end;
            Database::"Transfer Line":
                begin
                    if (TransHeader."Posting Date" = 0D) or
                       (TransHeader."Posting Date" <> WhseShptHeader."Posting Date")
                    then begin
                        TransHeader.CalledFromWarehouse(true);
                        TransHeader.Validate("Posting Date", WhseShptHeader."Posting Date");
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipment Date" <> 0D) and
                       (TransHeader."Shipment Date" <> WhseShptHeader."Shipment Date")
                    then begin
                        TransHeader."Shipment Date" := WhseShptHeader."Shipment Date";
                        ModifyHeader := true;
                    end;
                    if WhseShptHeader."External Document No." <> '' then begin
                        TransHeader."External Document No." := WhseShptHeader."External Document No.";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipping Agent Code" <> '') and
                       (WhseShptHeader."Shipping Agent Code" <> TransHeader."Shipping Agent Code")
                    then begin
                        TransHeader."Shipping Agent Code" := WhseShptHeader."Shipping Agent Code";
                        TransHeader."Shipping Agent Service Code" := WhseShptHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipping Agent Service Code" <> '') and
                       (WhseShptHeader."Shipping Agent Service Code" <>
                        TransHeader."Shipping Agent Service Code")
                    then begin
                        TransHeader."Shipping Agent Service Code" :=
                          WhseShptHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipment Method Code" <> '') and
                       (WhseShptHeader."Shipment Method Code" <> TransHeader."Shipment Method Code")
                    then begin
                        TransHeader."Shipment Method Code" := WhseShptHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    if ModifyHeader then
                        TransHeader.Modify();
                end;
            Database::"Service Line":
                begin
                    if (ServiceHeader."Posting Date" = 0D) or (ServiceHeader."Posting Date" <> WhseShptHeader."Posting Date") then begin
                        ReleaseServiceDocument.Reopen(ServiceHeader);
                        ServiceHeader.SetHideValidationDialog(true);
                        ServiceHeader.Validate("Posting Date", WhseShptHeader."Posting Date");
                        ReleaseServiceDocument.Run(ServiceHeader);
                        ServiceHeader.Modify();
                    end;
                    if (WhseShptHeader."Shipping Agent Code" <> '') and
                       (WhseShptHeader."Shipping Agent Code" <> ServiceHeader."Shipping Agent Code")
                    then begin
                        ServiceHeader."Shipping Agent Code" := WhseShptHeader."Shipping Agent Code";
                        ServiceHeader."Shipping Agent Service Code" := WhseShptHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipping Agent Service Code" <> '') and
                       (WhseShptHeader."Shipping Agent Service Code" <> ServiceHeader."Shipping Agent Service Code")
                    then begin
                        ServiceHeader."Shipping Agent Service Code" := WhseShptHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WhseShptHeader."Shipment Method Code" <> '') and
                       (WhseShptHeader."Shipment Method Code" <> ServiceHeader."Shipment Method Code")
                    then begin
                        ServiceHeader."Shipment Method Code" := WhseShptHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    if ModifyHeader then
                        ServiceHeader.Modify();
                end;
            else
                OnInitSourceDocumentHeader(WhseShptHeader, WhseShptLine);
        end;

        OnAfterInitSourceDocumentHeader(WhseShptLine);
    end;

    local procedure InitSourceDocumentLines(var WhseShptLine: Record "Warehouse Shipment Line")
    var
        WhseShptLine2: Record "Warehouse Shipment Line";
    begin
        WhseShptLine2.Copy(WhseShptLine);
        case WhseShptLine2."Source Type" of
            Database::"Sales Line":
                HandleSalesLine(WhseShptLine2);
            Database::"Purchase Line": // Return Order
                HandlePurchaseLine(WhseShptLine2);
            Database::"Transfer Line":
                HandleTransferLine(WhseShptLine2);
            Database::"Service Line":
                HandleServiceLine(WhseShptLine2);
        end;
        WhseShptLine2.SetRange("Source Line No.");
    end;

    local procedure PostSourceDocument(WhseShptLine: Record "Warehouse Shipment Line")
    var
        WhseSetup: Record "Warehouse Setup";
        SalesPost: Codeunit "Sales-Post";
        PurchPost: Codeunit "Purch.-Post";
        TransferPostShipment: Codeunit "TransferOrder-Post Shipment";
        ServicePost: Codeunit "Service-Post";
        TransfePostWithoutTransfer_LC: Codeunit "BET FN TransfOrd Without Trans";
    begin
        WhseSetup.Get();
        WhseShptHeader.Get(WhseShptLine."No.");
        case WhseShptLine."Source Type" of
            Database::"Sales Line":
                begin
                    if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Sales Order" then
                        SalesHeader.Ship := true
                    else
                        SalesHeader.Receive := true;
                    SalesHeader.Invoice := Invoice;

                    SalesPost.SetWhseShptHeader(WhseShptHeader);

                    case WhseSetup."Shipment Posting Policy" of
                        WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                            begin
                                ShowErrorForWhseSetup_FN();
                                if SalesPost.Run(SalesHeader) then
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                        WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                            begin
                                SalesPost.SetSuppressCommit(true);
                                SalesPost.Run(SalesHeader);
                                CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                    end;

                    if Print then
                        if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Sales Order" then begin
                            // statt (CRONUS):
                            //SalesShptHeader."No." := SalesHeader."Last Shipping No.";
                            //SalesShptHeader.SETRECFILTER;
                            //SalesShptHeader.PrintRecords(false);
                            //IF Invoice then begin
                            //  SalesInvHeader."No." := SalesHeader."Last Posting No.";
                            //  SalesInvHeader.SETRECFILTER;
                            //  SalesInvHeader.PrintRecords(false);
                            //end;
                            if not TempPostWhsShipHeader_GTT.Get(WhseShptHeader."Shipping No.") then begin
                                TempPostWhsShipHeader_GTT."No." := WhseShptHeader."Shipping No.";
                                TempPostWhsShipHeader_GTT.Insert();
                            end;
                            if Invoice then
                                if not TempSalesInvoiceHeader_GTT.Get(SalesHeader."Last Posting No.") then begin
                                    TempSalesInvoiceHeader_GTT."No." := SalesHeader."Last Posting No.";
                                    TempSalesInvoiceHeader_GTT.Insert();
                                end;
                        end;
                    Clear(SalesPost);
                end;
            Database::"Purchase Line":
                // Return Order
                begin
                    if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Purchase Order" then
                        PurchHeader.Receive := true
                    else
                        PurchHeader.Ship := true;
                    PurchHeader.Invoice := Invoice;

                    PurchPost.SetWhseShptHeader(WhseShptHeader);
                    case WhseSetup."Shipment Posting Policy" of
                        WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                            begin
                                ShowErrorForWhseSetup_FN();
                                if PurchPost.Run(PurchHeader) then
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                        WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                            begin
                                PurchPost.SetSuppressCommit(true);
                                PurchPost.Run(PurchHeader);
                                CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                    end;

                    if Print then
                        if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Purchase Return Order" then begin
                            ReturnShptHeader."No." := PurchHeader."Last Return Shipment No.";
                            ReturnShptHeader.SetRecFilter();
                            ReturnShptHeader.PrintRecords(false);
                            if Invoice then begin
                                PurchCrMemHeader."No." := PurchHeader."Last Posting No.";
                                PurchCrMemHeader.SetRecFilter();
                                PurchCrMemHeader.PrintRecords(false);
                            end;
                        end;
                    Clear(PurchPost);
                end;
            Database::"Transfer Line":
                begin
                    // Umlagerung ohne Transitlager
                    if TransHeader."In-Transit Code" = '' then begin
                        TransfePostWithoutTransfer_LC.SetWhseShptHeader(WhseShptHeader);
                        case WhseSetup."Shipment Posting Policy" of
                            WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                                begin
                                    TransfePostWithoutTransfer_LC.Run(TransHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                            WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                                begin
                                    TransfePostWithoutTransfer_LC.Run(TransHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                        end;

                    end else begin
                        TransferPostShipment.SetWhseShptHeader(WhseShptHeader);
                        case WhseSetup."Shipment Posting Policy" of
                            WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                                begin
                                    TransferPostShipment.SetSuppressCommit(true);
                                    if TransferPostShipment.Run(TransHeader) then
                                        CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                            WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                                begin
                                    TransferPostShipment.SetSuppressCommit(true);
                                    TransferPostShipment.Run(TransHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                        end;

                    end;
                    if Print then begin
                        TransShptHeader."No." := TransHeader."Last Shipment No.";
                        TransShptHeader.SetRecFilter();
                        TransShptHeader.PrintRecords(false);
                    end;
                    Clear(TransferPostShipment);
                    Clear(TransfePostWithoutTransfer_LC);
                end;
            Database::"Service Line":
                begin
                    ServicePost.SetPostingOptions(true, false, InvoiceService);
                    case WhseSetup."Shipment Posting Policy" of
                        WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                            begin
                                ShowErrorForWhseSetup_FN();
                                if ServicePost.Run(ServiceHeader) then
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                        WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                            begin
                                ServicePost.Run(ServiceHeader);
                                CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                    end;
                    if Print then
                        if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Service Order" then begin
                            ServiceShptHeader."No." := ServiceHeader."Last Shipping No.";
                            ServiceShptHeader.SetRecFilter();
                            ServiceShptHeader.PrintRecords(false);
                            if Invoice then begin
                                ServiceInvHeader."No." := ServiceHeader."Last Posting No.";
                                ServiceInvHeader.SetRecFilter();
                                ServiceInvHeader.PrintRecords(false);
                            end;
                        end;
                    Clear(ServicePost);
                end;
            else
                OnPostSourceDocument(WhseShptHeader, WhseShptLine, CounterSourceDocOK);
        end;

    end;

    procedure SetPrint(Print2: Boolean)
    begin
        Print := Print2;
    end;

    procedure GetResultMessage()
    var
        MessageText: Text[250];
    begin
        MessageText := NumberOfSourceDocumentsPostedLbl;
        if CounterSourceDocOK > 0 then
            MessageText := MessageText + '\\' + ShipLinesHaveBeenPostedMsg;
        if CounterSourceDocOK < CounterSourceDocTotal then
            MessageText := MessageText + '\\' + SomeShipLinesRemainErr;
        Message(MessageText, CounterSourceDocOK, CounterSourceDocTotal);
    end;

    procedure SetPostingSettings(PostInvoice: Boolean)
    begin
        Invoice := PostInvoice;
        InvoiceService := PostInvoice;
    end;

    local procedure GetItemUnitOfMeasure2(ItemNo: Code[20]; UOMCode: Code[10])
    begin
        if (ItemUnitOfMeasure."Item No." <> ItemNo) or
           (ItemUnitOfMeasure.Code <> UOMCode)
        then
            if not ItemUnitOfMeasure.Get(ItemNo, UOMCode) then
                ItemUnitOfMeasure.Init();
    end;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode = '' then
            Location.Init()
        else
            if LocationCode <> Location.Code then
                Location.Get(LocationCode);
    end;

    local procedure CheckItemTrkgPicked(WhseShptLine: Record "Warehouse Shipment Line")
    var
        ReservationEntry: Record "Reservation Entry";
        WhseItemTrkgLine: Record "Whse. Item Tracking Line";
        QtyPickedBase: Decimal;
        WhseSNRequired: Boolean;
        WhseLNRequired: Boolean;
    begin
        if WhseShptLine."Assemble to Order" then
            exit;
        ItemTrackingMgt.CheckWhseItemTrkgSetup(WhseShptLine."Item No.", WhseSNRequired, WhseLNRequired, false);
        if not (WhseSNRequired or WhseLNRequired) then
            exit;

        ReservationEntry.SetSourceFilter(
          WhseShptLine."Source Type", WhseShptLine."Source Subtype", WhseShptLine."Source No.", WhseShptLine."Source Line No.", true);
        if ReservationEntry.Find('-') then
            repeat
                if ReservationEntry.TrackingExists() then begin
                    QtyPickedBase := 0;
                    WhseItemTrkgLine.SetCurrentKey("Serial No.", "Lot No.");
                    WhseItemTrkgLine.SetTrackingFilter(ReservationEntry."Serial No.", ReservationEntry."Lot No.");
                    WhseItemTrkgLine.SetSourceFilter(Database::"Warehouse Shipment Line", -1, WhseShptLine."No.", WhseShptLine."Line No.", false);
                    if WhseItemTrkgLine.Find('-') then
                        repeat
                            QtyPickedBase := QtyPickedBase + WhseItemTrkgLine."Qty. Registered (Base)";
                        until WhseItemTrkgLine.Next() = 0;
                    if QtyPickedBase < Abs(ReservationEntry."Qty. to Handle (Base)") then
                        Error(YouCannotShipMoreThanHaveBeenPickedErr,
                          WhseShptLine."No.", WhseShptLine.FieldCaption("Line No."), WhseShptLine."Line No.");
                end;
            until ReservationEntry.Next() = 0;
    end;

    local procedure HandleSalesLine(var WhseShptLine: Record "Warehouse Shipment Line")
    var
        SalesLine: Record "Sales Line";
        ATOWhseShptLine: Record "Warehouse Shipment Line";
        NonATOWhseShptLine: Record "Warehouse Shipment Line";
        ATOLink: Record "Assemble-to-Order Link";
        AsmHeader: Record "Assembly Header";
        ModifyLine: Boolean;
        ATOLineFound: Boolean;
        NonATOLineFound: Boolean;
        SumOfQtyToShip: Decimal;
        SumOfQtyToShipBase: Decimal;
        MoreThanOneXForOneYFoundErr: Label 'More than one %1 for one %2 found.', Comment = '%1 %2';
    begin
        SalesLine.SetRange("Document Type", WhseShptLine."Source Subtype");
        SalesLine.SetRange("Document No.", WhseShptLine."Source No.");
        SalesLine.LockTable();
        if SalesLine.Find('-') then
            repeat
                WhseShptLine.SetRange(WhseShptLine."Source Line No.", SalesLine."Line No.");

                if WhseShptLine.FindFirst() and (WhseShptLine.Next() = 1) then
                    Error(MoreThanOneXForOneYFoundErr, WhseShptLine.TableCaption(), SalesLine.TableCaption());
                if WhseShptLine.Find('-') then begin
                    OnAfterFindWhseShptLineForSalesLine(WhseShptLine, SalesLine);
                    if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Sales Order" then begin
                        SumOfQtyToShip := 0;
                        SumOfQtyToShipBase := 0;
                        WhseShptLine.GetATOAndNonATOLines(ATOWhseShptLine, NonATOWhseShptLine, ATOLineFound, NonATOLineFound);
                        if ATOLineFound then begin
                            SumOfQtyToShip += ATOWhseShptLine."Qty. to Ship";
                            SumOfQtyToShipBase += ATOWhseShptLine."Qty. to Ship (Base)";
                        end;
                        if NonATOLineFound then begin
                            SumOfQtyToShip += NonATOWhseShptLine."Qty. to Ship";
                            SumOfQtyToShipBase += NonATOWhseShptLine."Qty. to Ship (Base)";
                        end;

                        ModifyLine := (SalesLine."Qty. to Ship" <> SumOfQtyToShip) or ModifyLine;
                        // Fashion: OR ModifyLine added
                        if ModifyLine then begin
                            SalesLine.Validate("Qty. to Ship", SumOfQtyToShip);
                            SalesLine."Qty. to Ship (Base)" := SumOfQtyToShipBase;
                            if ATOLineFound then
                                ATOLink.UpdateQtyToAsmFromWhseShptLine(ATOWhseShptLine);
                            if Invoice then
                                SalesLine.Validate(
                                  "Qty. to Invoice",
                                  SalesLine."Qty. to Ship" + SalesLine."Quantity Shipped" - SalesLine."Quantity Invoiced");
                        end;
                    end else begin
                        ModifyLine := SalesLine."Return Qty. to Receive" <> -WhseShptLine."Qty. to Ship";
                        if ModifyLine then begin
                            SalesLine.Validate("Return Qty. to Receive", -WhseShptLine."Qty. to Ship");
                            if Invoice then
                                SalesLine.Validate(
                                  "Qty. to Invoice",
                                  -WhseShptLine."Qty. to Ship" + SalesLine."Return Qty. Received" - SalesLine."Quantity Invoiced");
                        end;
                    end;
                    if (WhseShptHeader."Shipment Date" <> 0D) and
                       (SalesLine."Shipment Date" <> WhseShptHeader."Shipment Date") and
                       (WhseShptLine."Qty. to Ship" = WhseShptLine."Qty. Outstanding")
                    then begin
                        SalesLine."Shipment Date" := WhseShptHeader."Shipment Date";
                        ModifyLine := true;
                        if ATOLineFound then
                            if AsmHeader.Get(ATOLink."Assembly Document Type", ATOLink."Assembly Document No.") then begin
                                AsmHeader."Due Date" := WhseShptHeader."Shipment Date";
                                AsmHeader.Modify(true);
                            end;
                    end;
                    if SalesLine."Bin Code" <> WhseShptLine."Bin Code" then begin
                        SalesLine."Bin Code" := WhseShptLine."Bin Code";
                        ModifyLine := true;
                        if ATOLineFound then
                            ATOLink.UpdateAsmBinCodeFromWhseShptLine(ATOWhseShptLine);
                    end;
                end else
                    if SalesLine.Type = SalesLine.Type::Item then begin

                        ModifyLine :=
                          ((SalesHeader."Shipping Advice" <> SalesHeader."Shipping Advice"::Complete) or
                           (SalesLine.Type = SalesLine.Type::Item)) and
                          ((SalesLine."Qty. to Ship" <> 0) or
                           (SalesLine."Return Qty. to Receive" <> 0) or
                           (SalesLine."Qty. to Invoice" <> 0));

                        if ModifyLine then begin
                            if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Sales Order" then
                                SalesLine.Validate("Qty. to Ship", 0)
                            else
                                SalesLine.Validate("Return Qty. to Receive", 0);
                            SalesLine.Validate("Qty. to Invoice", 0);
                        end;
                    end;
                OnBeforeSalesLineModify(SalesLine, WhseShptLine, ModifyLine);
                if ModifyLine then
                    SalesLine.Modify();
            until SalesLine.Next() = 0;

    end;

    local procedure HandlePurchaseLine(var WhseShptLine: Record "Warehouse Shipment Line")
    var
        PurchLine: Record "Purchase Line";
        ModifyLine: Boolean;
    begin
        PurchLine.SetRange("Document Type", WhseShptLine."Source Subtype");
        PurchLine.SetRange("Document No.", WhseShptLine."Source No.");
        PurchLine.LockTable();
        if PurchLine.Find('-') then
            repeat
                WhseShptLine.SetRange(WhseShptLine."Source Line No.", PurchLine."Line No.");
                if WhseShptLine.Find('-') then begin
                    OnAfterFindWhseShptLineForPurchLine(WhseShptLine, PurchLine);
                    if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Purchase Order" then begin
                        ModifyLine := PurchLine."Qty. to Receive" <> -WhseShptLine."Qty. to Ship";
                        if ModifyLine then begin
                            PurchLine.Validate("Qty. to Receive", -WhseShptLine."Qty. to Ship");
                            if Invoice then
                                PurchLine.Validate(
                                  "Qty. to Invoice",
                                  -WhseShptLine."Qty. to Ship" + PurchLine."Quantity Received" - PurchLine."Quantity Invoiced");
                        end;
                    end else begin
                        ModifyLine := PurchLine."Return Qty. to Ship" <> WhseShptLine."Qty. to Ship";
                        if ModifyLine then begin
                            PurchLine.Validate("Return Qty. to Ship", WhseShptLine."Qty. to Ship");
                            if Invoice then
                                PurchLine.Validate(
                                  "Qty. to Invoice",
                                  WhseShptLine."Qty. to Ship" + PurchLine."Return Qty. Shipped" - PurchLine."Quantity Invoiced");
                        end;
                    end;
                    if (WhseShptHeader."Shipment Date" <> 0D) and
                       (PurchLine."Expected Receipt Date" <> WhseShptHeader."Shipment Date") and
                       (WhseShptLine."Qty. to Ship" = WhseShptLine."Qty. Outstanding")
                    then begin
                        PurchLine."Expected Receipt Date" := WhseShptHeader."Shipment Date";
                        ModifyLine := true;
                    end;
                    if PurchLine."Bin Code" <> WhseShptLine."Bin Code" then begin
                        PurchLine."Bin Code" := WhseShptLine."Bin Code";
                        ModifyLine := true;
                    end;
                end else begin
                    ModifyLine :=
                      (PurchLine."Qty. to Receive" <> 0) or
                      (PurchLine."Return Qty. to Ship" <> 0) or
                      (PurchLine."Qty. to Invoice" <> 0);
                    if ModifyLine then begin
                        if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Purchase Order" then
                            PurchLine.Validate("Qty. to Receive", 0)
                        else
                            PurchLine.Validate("Return Qty. to Ship", 0);
                        PurchLine.Validate("Qty. to Invoice", 0);
                    end;
                end;
                OnBeforePurchLineModify(PurchLine, WhseShptLine, ModifyLine);
                if ModifyLine then
                    PurchLine.Modify();
            until PurchLine.Next() = 0;

    end;

    local procedure HandleTransferLine(var WhseShptLine: Record "Warehouse Shipment Line")
    var
        TransLine: Record "Transfer Line";
        ModifyLine: Boolean;
    begin
        TransLine.SetRange("Document No.", WhseShptLine."Source No.");
        TransLine.SetRange("Derived From Line No.", 0);
        TransLine.LockTable();
        if TransLine.Find('-') then
            repeat
                WhseShptLine.SetRange(WhseShptLine."Source Line No.", TransLine."Line No.");
                if WhseShptLine.Find('-') then begin
                    OnAfterFindWhseShptLineForTransLine(WhseShptLine, TransLine);
                    ModifyLine := TransLine."Qty. to Ship" <> WhseShptLine."Qty. to Ship";
                    if ModifyLine then
                        TransLine.Validate("Qty. to Ship", WhseShptLine."Qty. to Ship");
                    if (WhseShptHeader."Shipment Date" <> 0D) and
                       (TransLine."Shipment Date" <> WhseShptHeader."Shipment Date") and
                       (WhseShptLine."Qty. to Ship" = WhseShptLine."Qty. Outstanding")
                    then begin
                        TransLine."Shipment Date" := WhseShptHeader."Shipment Date";
                        ModifyLine := true;
                    end;
                    if TransLine."Transfer-from Bin Code" <> WhseShptLine."Bin Code" then begin
                        TransLine."Transfer-from Bin Code" := WhseShptLine."Bin Code";
                        ModifyLine := true;
                    end;
                end else begin
                    ModifyLine := TransLine."Qty. to Ship" <> 0;
                    if ModifyLine then begin
                        TransLine.Validate("Qty. to Ship", 0);
                        TransLine.Validate("Qty. to Receive", 0);
                    end;
                end;
                OnBeforeTransLineModify(TransLine, WhseShptLine, ModifyLine);
                if ModifyLine then
                    TransLine.Modify();
            until TransLine.Next() = 0;

    end;

    local procedure HandleServiceLine(var WhseShptLine: Record "Warehouse Shipment Line")
    var
        ServLine: Record "Service Line";
        ModifyLine: Boolean;
    begin
        ServLine.SetRange("Document Type", WhseShptLine."Source Subtype");
        ServLine.SetRange("Document No.", WhseShptLine."Source No.");
        ServLine.LockTable();
        if ServLine.Find('-') then
            repeat
                WhseShptLine.SetRange(WhseShptLine."Source Line No.", ServLine."Line No.");
                // Whse Shipment Line
                if WhseShptLine.Find('-') then begin
                    // Whse Shipment Line
                    if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Service Order" then begin
                        ModifyLine := ServLine."Qty. to Ship" <> WhseShptLine."Qty. to Ship";
                        if ModifyLine then begin
                            ServLine.Validate("Qty. to Ship", WhseShptLine."Qty. to Ship");
                            ServLine."Qty. to Ship (Base)" := WhseShptLine."Qty. to Ship (Base)";
                            if InvoiceService then begin
                                ServLine.Validate("Qty. to Consume", 0);
                                ServLine.Validate(
                                  "Qty. to Invoice",
                                  WhseShptLine."Qty. to Ship" + ServLine."Quantity Shipped" - ServLine."Quantity Invoiced" -
                                  ServLine."Quantity Consumed");
                            end;
                        end;
                    end;
                    if ServLine."Bin Code" <> WhseShptLine."Bin Code" then begin
                        ServLine."Bin Code" := WhseShptLine."Bin Code";
                        ModifyLine := true;
                    end;
                end else begin
                    ModifyLine :=
                      ((ServiceHeader."Shipping Advice" <> ServiceHeader."Shipping Advice"::Complete) or
                       (ServLine.Type = ServLine.Type::Item)) and
                      ((ServLine."Qty. to Ship" <> 0) or
                       (ServLine."Qty. to Consume" <> 0) or
                       (ServLine."Qty. to Invoice" <> 0));

                    if ModifyLine then begin
                        if WhseShptLine."Source Document" = WhseShptLine."Source Document"::"Service Order" then
                            ServLine.Validate("Qty. to Ship", 0);
                        ServLine.Validate("Qty. to Invoice", 0);
                        ServLine.Validate("Qty. to Consume", 0);
                    end;
                end;
                if ModifyLine then
                    ServLine.Modify();
            until ServLine.Next() = 0;

    end;

    procedure SetWhseJnlRegisterCU(var NewWhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line")
    begin
        WhseJnlRegisterLine := NewWhseJnlRegisterLine;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRun(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRun(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseShptLines(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseShptLineForSalesLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseShptLineForPurchLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseShptLineForTransLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitSourceDocumentHeader(var WhseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchLineModify(var PurchaseLine: Record "Purchase Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesLineModify(var SalesLine: Record "Sales Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransLineModify(var TransferLine: Record "Transfer Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeader(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocument(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line"; var CounterDocOK: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitSourceDocumentHeader(var WhseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhseShptLines(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceDocument(var WhseShptLine: Record "Warehouse Shipment Line"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostWhseShipmentOnBeforeCreateInvoice_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [Scope('OnPrem')]
    procedure SetCreateInvoice_FN(CreateInvoice_P: Boolean)
    begin
        CreateInvoice_G := CreateInvoice_P;
    end;

    [Scope('OnPrem')]
    procedure CreateInvoiceFromPstdWhseSh_FN(PostedWhseShpmtHeader_PT: Record "Posted Whse. Shipment Header")
    var
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeaderCreated_LTT: Record "Sales Header" temporary;
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
        GetPostedSourceDocument_LQ: Query "BET FN Get Posted Source Doc";
        HeaderInserted_L: Boolean;
    begin
        // BEDAV SF 23.02.16
        // Umstellung Funktion zum Erstellen der VK-Rechnungen, damit dies mit C64 bei Sammelrechnung einheitlich ist
        Clear(GetPostedSourceDocument_LQ);
        GetPostedSourceDocument_LQ.SetRange(NoFilter, PostedWhseShpmtHeader_PT."No.");
        GetPostedSourceDocument_LQ.SetRange(Destination_TypeFilter, Enum::"Warehouse Destination Type"::Customer);
        GetPostedSourceDocument_LQ.SetRange(Posted_Source_DocumentFilter, Enum::"Warehouse Shipment Posted Source Document"::"Posted Shipment");
        if GetPostedSourceDocument_LQ.Open() then
            while GetPostedSourceDocument_LQ.Read() do begin
                SalesShipmentHeader_LT.Get(GetPostedSourceDocument_LQ.Posted_Source_No);
                Clear(SalesGetShipmentFunctions_LC);
                if not SalesGetShipmentFunctions_LC.CheckSalesHeaderInFieldsWithSalesShpHeader_FN(0,
                                                                                      SalesHeader_LT,  //wird für Typ 0 nicht verwendet
                                                                                      SalesShipmentHeader_LT,
                                                                                      TempSalesHeaderCreated_LTT)
                then begin
                    Clear(SalesHeader_LT);
                    SalesHeader_LT.Init();
                    SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::Invoice;
                    SalesHeader_LT.Insert(true);

                    SalesHeader_LT."Document Date" := WorkDate();
                    SalesHeader_LT."Posting Date" := WorkDate();
                    SalesHeader_LT.Validate("Sell-to Customer No.", SalesShipmentHeader_LT."Sell-to Customer No.");

                    if SalesHeader_LT."Bill-to Customer No." <> SalesShipmentHeader_LT."Bill-to Customer No." then
                        SalesHeader_LT.Validate("Bill-to Customer No.", SalesShipmentHeader_LT."Bill-to Customer No.");

                    SalesHeader_LT.Modify();
                    SalesGetShipmentFunctions_LC.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(SalesHeader_LT, SalesShipmentHeader_LT);

                    HeaderInserted_L := true;
                    TempSalesHeaderCreated_LTT.Init();
                    TempSalesHeaderCreated_LTT.TransferFields(SalesHeader_LT);
                    TempSalesHeaderCreated_LTT.Insert();
                end else
                    SalesHeader_LT.Get(TempSalesHeaderCreated_LTT."Document Type", TempSalesHeaderCreated_LTT."No.");

                SalesShpmtLine_LT.Reset();
                SalesShpmtLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
                SalesShpmtLine_LT.SetRange("Bill-to Customer No.", SalesHeader_LT."Bill-to Customer No.");
                SalesShpmtLine_LT.SetRange("BET FN Complete In Invoice", false);
                SalesShpmtLine_LT.SetRange("Currency Code", SalesHeader_LT."Currency Code");
                if SalesShpmtLine_LT.FindFirst() then begin
                    if not HeaderInserted_L then begin
                        SalesHeader_LT.Insert(true);
                        SalesHeader_LT.Validate("Document Date");
                        SalesHeader_LT.Modify();
                        HeaderInserted_L := true;
                    end;
                    SalesGetShipment_LC.SetSalesHeader(SalesHeader_LT);
                    SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);
                end;
            end;

        if HeaderInserted_L then
            SetPostSalesInvoice_FN(TempSalesHeaderCreated_LTT, TempSalesInvoicesToPost_GTT);
    end;

    local procedure SetPostSalesInvoice_FN(var SalesHeaderCreated_PTT: Record "Sales Header" temporary; var SalesInvoicesToPost_PTT: Record "Sales Header" temporary)
    var
        EMailDocumentMgt_LC: Codeunit "BET FN Email Document Mgt";
    begin
        // BEDAV SF 29.03.16
        // Wenn Rechnung in Paket, dann Rechnung sofort Buchen
        SalesHeaderCreated_PTT.Reset();
        if SalesHeaderCreated_PTT.FindSet() then
            repeat
                if EMailDocumentMgt_LC.CheckDocumentInPackage(SalesHeaderCreated_PTT."Bill-to Customer No.", 0) then begin
                    SalesInvoicesToPost_PTT.Init();
                    SalesInvoicesToPost_PTT.TransferFields(SalesHeaderCreated_PTT);
                    SalesInvoicesToPost_PTT.Insert();
                end;
            until SalesHeaderCreated_PTT.Next() = 0;
    end;

    local procedure PostSalesInvoice_FN(var SalesInvoicesToPost_PTT: Record "Sales Header" temporary)
    var
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderToPost_LT: Record "Sales Header";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // BEDAV SF 29.03.16
        // Buchung Verkaufsrechnung
        SalesInvoicesToPost_PTT.Reset();
        if SalesInvoicesToPost_PTT.FindSet() then begin
            Commit();  // Vor Buchung der Rechnung Commit notwendig, da Lieferschein schon gedruckt (Lieferschein soll auch zuvor gedruckt werden!)
            repeat
                SalesHeader_LT.Get(SalesInvoicesToPost_PTT."Document Type", SalesInvoicesToPost_PTT."No.");
                if not SalesHeader_LT."BET FN Need Freight Cost Check" then begin  // Wenn Frachtkosten zu prüfen sind, dann nicht buchen!

                    Clear(SalesHeaderToPost_LT);
                    SalesHeaderToPost_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
                    SalesHeaderToPost_LT.SetRange("No.", SalesHeader_LT."No.");

                    SalesHeaderFunctions_LC.PostMarkedDocuments_FN(SalesHeaderToPost_LT,
                                                                true,                   //Print
                                                                false                  //askConfirm
                                                                );
                end;
            until SalesInvoicesToPost_PTT.Next() = 0;
        end;
    end;

    local procedure ClearWhseJnlBuffer_FN()
    var
        WarehouseJournalLineBuffer_LC: Codeunit "BET FN Warehouse Jnl Ln Buf";
    begin
        // beterna SKe 13.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung: Buffer leeren vor WA Buchung
        WarehouseJournalLineBuffer_LC.ClearBuffer();
    end;

    local procedure RegisterWhseJnlLines_FN()
    var
        TempWarehouseJournalLine_LTT: Record "Warehouse Journal Line" temporary;
        WarehouseJournalLineBuffer_LC: Codeunit "BET FN Warehouse Jnl Ln Buf";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        // beterna SKe 13.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung: Whse Jnl Line registrieren
        WarehouseJournalLineBuffer_LC.GetWhseJnlLinesFromBuffer_FN(TempWarehouseJournalLine_LTT);
        TempWarehouseJournalLine_LTT.Reset();
        if TempWarehouseJournalLine_LTT.FindSet() then begin
            repeat
                Clear(WhseJnlRegisterLine_LC);
                WhseJnlRegisterLine_LC.RegisterWhseJnlLine(TempWarehouseJournalLine_LTT);
            until TempWarehouseJournalLine_LTT.Next() = 0;
            WarehouseJournalLineBuffer_LC.ClearBuffer();
        end;
    end;

    local procedure DeleteGlobalBuffers_FN()
    begin
        // beterna SKe 14.06.2019
        // Globale Buffer löschen
        TempPostWhsShipHeader_GTT.DeleteAll();
        TempSalesInvoiceHeader_GTT.DeleteAll();
    end;

    local procedure CreateAndPostSalesInvoice_FN(ShippingNo_P: Code[10])
    var
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
    begin
        // beterna SKe 14.06.2019
        // Verkaufsrechnung erstellen/buchen
        if CreateInvoice_G then begin
            PostedWhseShpmtHeader_LT.Get(ShippingNo_P);
            CreateInvoiceFromPstdWhseSh_FN(PostedWhseShpmtHeader_LT);
        end;
    end;

    local procedure PrintDocuments_FN(ShippingNo_P: Code[10])
    var
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
    begin
        // beterna SKe 14.06.2019
        // Geb. Warenausgang & Geb. Verkaufsrechnung drucken
        if Print then begin
            Commit();

            if PostedWhseShpmtHeader_LT.Get(ShippingNo_P) then begin
                PostedWhseShpmtHeader_LT.SetRecFilter();
                Report.Run(Report::"BET FN Warehouse Pstd Shpt FN", false, false, PostedWhseShpmtHeader_LT);
            end;

            if TempSalesInvoiceHeader_GTT.Find('-') then
                repeat
                    SalesInvHeader."No." := TempSalesInvoiceHeader_GTT."No.";
                    SalesInvHeader.SetRecFilter();
                    SalesInvHeader.PrintRecords(false);
                until TempSalesInvoiceHeader_GTT.Next() = 0;
        end;
    end;

    local procedure ShowErrorForWhseSetup_FN()
    var
        WarehouseSetup_LT: Record "Warehouse Setup";
        OptionNotSupportedErr: Label 'Option ''%1'' for ''%2'' in ''%3'' is not supported. Please change the setup to .%4''.', Comment = '%1 %2 %3 %4';
    begin
        // beterna SKe 14.06.2019
        // Option wird durch FN nicht unterstützt
        Error(OptionNotSupportedErr, Format(WarehouseSetup_LT."Shipment Posting Policy"::"Posting errors are not processed"),
                        WarehouseSetup_LT.FieldCaption("Shipment Posting Policy"),
                        WarehouseSetup_LT.TableCaption(),
                        Format(WarehouseSetup_LT."Shipment Posting Policy"::"Stop and show the first posting error"));
    end;

    procedure FillFNFieldsOnWarehouseJournalLine(var WhseJnlLine: Record "Warehouse Journal Line"; PostedWhseShptLine: Record "Posted Whse. Shipment Line")
    var
        Item_LT: Record Item;
    begin
        // beterna SKe 14.06.2019
        // Fill FN fields on warehouse journal line
        WhseJnlLine."BET FN EAN" := PostedWhseShptLine."BET FN EAN Code";
        WhseJnlLine."BET FN Size Run" := PostedWhseShptLine."BET FN Size Run";
        WhseJnlLine."BET FN Size" := PostedWhseShptLine."BET FN Size";
        WhseJnlLine."BET FN Colour" := PostedWhseShptLine."BET FN Colour";
        WhseJnlLine."BET FN Item Category Code" := PostedWhseShptLine."BET FN Item Category Code";
        Item_LT.Get(PostedWhseShptLine."Item No.");
        WhseJnlLine."BET FN Vendor Item No" := Item_LT."Vendor Item No.";
        WhseJnlLine."BET FN Item No 2" := Item_LT."No. 2";

    end;

    procedure SetDeleteWhseShptLine(WhseShptLine_PT: Record "Warehouse Shipment Line"; var DeleteWhseShptLine_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 22.04.2020
        // Set DeleteWhseShptLine
        FashionSetup_LT.Get();
        DeleteWhseShptLine_P := (WhseShptLine_PT."Qty. Outstanding" = WhseShptLine_PT."Qty. to Ship") or (FashionSetup_LT."Complete Whse. Shipment");
    end;

    procedure FillWhseShpmtLineFields(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        SalesLine_LT: Record "Sales Line";
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // beterna SKe 11.05.2020
        if (WarehouseShipmentLine_PT."Destination Type" = WarehouseShipmentLine_PT."Destination Type"::Customer) then begin
            SalesLine_LT.Get(WarehouseShipmentLine_PT."Source Subtype", WarehouseShipmentLine_PT."Source No.", WarehouseShipmentLine_PT."Source Line No.");
            WhseShptLineFunctions_LC.FillWhseShpmtLineFields_FN(WarehouseShipmentLine_PT, SalesLine_LT);
        end;
    end;

    procedure DeleteWhseShptLines(var WhseShptHeaderParam_PT: Record "Warehouse Shipment Header")
    var
        WhsShpLineDelete_LT: Record "Warehouse Shipment Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 11.05.2020
        // Delete warehouse shipment lines (optional keine WA Teillieferung)
        FashionSetup_LT.Get();
        WhsShpLineDelete_LT.Reset();
        WhsShpLineDelete_LT.SetRange("No.", WhseShptHeaderParam_PT."No.");
        WhsShpLineDelete_LT.SetRange("Source No.", '');
        if not WhsShpLineDelete_LT.IsEmpty() then
            WhsShpLineDelete_LT.DeleteAll();
        if FashionSetup_LT."Complete Whse. Shipment" then begin
            WhsShpLineDelete_LT.SetRange("Source No.");
            WhsShpLineDelete_LT.SetRange("Qty. to Ship", 0);
            if not WhsShpLineDelete_LT.IsEmpty() then
                WhsShpLineDelete_LT.DeleteAll();
        end;
    end;

    procedure FillFNFieldsInPostedWhseShptLine(var PostedWhseShptLine_PT: Record "Posted Whse. Shipment Line"; WhseShptLine_PT: Record "Warehouse Shipment Line")
    begin
        // beterna SKe 12.05.2020
        PostedWhseShptLine_PT."BET FN Unit Price" := WhseShptLine_PT."BET FN Unit Price";
        PostedWhseShptLine_PT."BET FN Line Discount Pctg" := WhseShptLine_PT."BET FN Line Discount Pctg";
        PostedWhseShptLine_PT."BET FN Amount" := WhseShptLine_PT."BET FN Amount Quantity To Ship";
        PostedWhseShptLine_PT."BET FN Amount LCY" := WhseShptLine_PT."BET FN Amount LCY Qty To Shp";
    end;
}

