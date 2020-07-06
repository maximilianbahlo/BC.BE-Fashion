codeunit 5138666 "Whse.-Post Receipt FN"
{
    // Fashion EDI,IC
    // Fashion WHS PSB - Warehouse Entries im Stapel buchen
    // 
    // BEDAV LT 26.03.15 InitSourceDocumentHeader Buchungsdatum im Ursprungsbeleg wenn ungleich WE-Buchungsdatum
    // BEDAV TK 09.07.2015 Ticket 469 Kred.-Liefernummer nur bei WE auf Order prüfen
    // BEDAV CZ 17.02.16 IN DESADV archivieren, wenn es nicht noch weitere ungebuchte WE-Köpfe gibt
    // BEDAV SF 09.03.16 Avis automatisch abschließen
    // BEDAV FD 15.03.16 Anpassung Transfer2Quality_FN für Avise und Bestellungen (bisher nur Bestellungen)
    // BEDAV FD 21.03.16 Prüfung, ob Avis noch vorhanden ist, da ggf. automtatisch abgeschlossen
    // BEDAV THK 04.04.16 Kein hartes GET auf Aviszeile, da diese bereits gebucht ist
    // BEDAV SF 18.05.16 geb. Herkunfsnr. um AVIS ergänzt
    // BEDAV BL 27.05.2016 Anpassung an neue Herkunftsfelder statt "Created From IN DESADV"
    // BEDAV SF 27.05.16 new fkt. CreateQSDocument_FN QS
    // BEDAV FD 07.07.16 Text001_L in CheckQty2Quality_FN() an neue Feldbezeichnung angepasst (nicht mehr 2. Wahl, jetzt QS)
    // BEDAV DAN 22.11.16 Parameter für FinishAdvice ergänzt
    // beterna MTH 31.05.18 Fashion wieder auskommentiert -> wenn man die Standard-Einlagerungen verwenden will hat das nichts mit dem Buchen der Lagerplatzposten zu tun
    // 
    // beterna SKe 20.05.2019 - FN Business Central: eigene Buchungsfunktion für Wareneingänge. Ersetzt CU 5760.
    // beterna CLI 02.07.2019 - setzen von SuppressCommit in COD5705 TransferOrder-Post Receipt
    // beterna CLI 30.07.19 Code-Isolierung: Funktionsaufruf in Fkt. "PostUpdateWhseDocuments" angepasst

    Permissions = TableData "Whse. Item Entry Relation" = i,
                  TableData "Posted Whse. Receipt Header" = i,
                  TableData "Posted Whse. Receipt Line" = i;
    TableNo = "Warehouse Receipt Line";

    trigger OnRun()
    begin
        OnBeforeRun(Rec);

        WhseRcptLine.Copy(Rec);
        Code();
        Rec := WhseRcptLine;

        OnAfterRun(Rec);
    end;

    var
        WhseRcptHeader: Record "Warehouse Receipt Header";
        WhseRcptLine: Record "Warehouse Receipt Line";
        WhseRcptLineBuf: Record "Warehouse Receipt Line" temporary;
        TransHeader: Record "Transfer Header";
        SalesHeader: Record "Sales Header";
        PurchHeader: Record "Purchase Header";
        TempWhseJnlLine: Record "Warehouse Journal Line" temporary;
        Location: Record Location;
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        WhseRqst: Record "Warehouse Request";
        TempWhseItemEntryRelation: Record "Whse. Item Entry Relation" temporary;
        AdviceHeader_GT: Record "Advice Header";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        WMSMgt: Codeunit "WMS Management";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        CreatePutAway: Codeunit "Create Put-away";
        PostingDate: Date;
        CounterSourceDocOK: Integer;
        CounterSourceDocTotal: Integer;
        CounterPutAways: Integer;
        PutAwayRequired: Boolean;
        HideValidationDialog: Boolean;
        ReceivingNo: Code[20];
        ItemEntryRelationCreated: Boolean;
        CreateInvoice_G: Boolean;
        SourceDocumentIsNotReleasedErr: Label 'The source document %1 %2 is not released.', Comment = '%1 %2';
        NothingToPostErr: Label 'There is nothing to post.';
        NumberOfSourceDocumentsPostedLbl: Label 'Number of source documents posted: %1 out of a total of %2.', Comment = '%1 %2';
        NumberOfPutawayActivitiesCreatedLbl: Label 'Number of put-away activities created: %3.', Comment = '%1 %2 %3';
        IsNotWithinYourRangeOfAllowedPostingDatesErr: Label 'is not within your range of allowed posting dates';

    local procedure "Code"()
    begin
        ClearWhseJnlBuffer_FN(); // Nachgelagerte Lagerplatzpostenbuchung
        with WhseRcptLine do begin
            SetCurrentKey("No.");
            SetRange("No.", "No.");
            SetFilter("Qty. to Receive", '>0');
            if Find('-') then
                repeat
                    TestField("Unit of Measure Code");
                    WhseRqst.Get(
                      WhseRqst.Type::Inbound, "Location Code", "Source Type", "Source Subtype", "Source No.");
                    if WhseRqst."Document Status" <> WhseRqst."Document Status"::Released then
                        Error(SourceDocumentIsNotReleasedErr, "Source Document", "Source No.");
                    OnAfterCheckWhseRcptLine(WhseRcptLine);
                until Next() = 0
            else
                Error(NothingToPostErr);

            CounterSourceDocOK := 0;
            CounterSourceDocTotal := 0;
            CounterPutAways := 0;
            Clear(CreatePutAway);

            WhseRcptHeader.Get("No.");
            WhseRcptHeader.TestField("Posting Date");

            FashionChecks_FN();

            OnAfterCheckWhseRcptLines(WhseRcptHeader, WhseRcptLine);
            if WhseRcptHeader."Receiving No." = '' then begin
                WhseRcptHeader.TestField("Receiving No. Series");
                WhseRcptHeader."Receiving No." :=
                  NoSeriesMgt.GetNextNo(
                    WhseRcptHeader."Receiving No. Series", WhseRcptHeader."Posting Date", true);
            end;
            WhseRcptHeader."Create Posted Header" := true;
            OnCodeOnBeforeWhseRcptHeaderModify(WhseRcptHeader, WhseRcptLine);
            WhseRcptHeader.Modify();
            // Fashion : COMMIT;

            SetCurrentKey("No.", "Source Type", "Source Subtype", "Source No.", "Source Line No.");
            FindSet(true, true);
            repeat
                SetSourceFilter("Source Type", "Source Subtype", "Source No.", -1, false);
                GetSourceDocument();
                MakePreliminaryChecks();
                // statt:
                // InitSourceDocumentLines(WhseRcptLine);
                // InitSourceDocumentHeader;
                InitSourceDocumentHeader();
                InitSourceDocumentLines(WhseRcptLine);

                // Fashion : COMMIT;

                CounterSourceDocTotal := CounterSourceDocTotal + 1;

                OnBeforePostSourceDocument(WhseRcptLine, PurchHeader, SalesHeader, TransHeader);
                PostSourceDocument(WhseRcptLine);

                if FindLast() then;
                SetRange("Source Type");
                SetRange("Source Subtype");
                SetRange("Source No.");
            until Next() = 0;

            GetLocation("Location Code");
            PutAwayRequired := Location.RequirePutaway("Location Code");
            if PutAwayRequired and not Location."Use Put-away Worksheet" then
                CreatePutAwayDoc(WhseRcptHeader);

            Clear(WMSMgt);
            Clear(WhseJnlRegisterLine);

            ProcessAfterPosting_FN();
        end;
    end;

    local procedure GetSourceDocument()
    begin
        with WhseRcptLine do
            case "Source Type" of
                Database::"Purchase Line":
                    begin
                        PurchHeader.LockTable();
                        PurchHeader.Get("Source Subtype", "Source No.");
                    end;
                Database::"Sales Line":
                    begin  // Return Order
                        SalesHeader.LockTable();
                        SalesHeader.Get("Source Subtype", "Source No.");
                    end;
                Database::"Transfer Line":
                    begin
                        TransHeader.LockTable();
                        TransHeader.Get("Source No.");
                    end;
                Database::"Advice Line":
                    begin
                        AdviceHeader_GT.LockTable();
                        AdviceHeader_GT.Get("Source No.");
                    end;
            end;
    end;

    local procedure MakePreliminaryChecks()
    var
        GenJnlCheckLine: Codeunit "Gen. Jnl.-Check Line";
    begin
        with WhseRcptHeader do
            if GenJnlCheckLine.DateNotAllowed("Posting Date") then
                FieldError("Posting Date", IsNotWithinYourRangeOfAllowedPostingDatesErr);
    end;

    local procedure InitSourceDocumentHeader()
    var
        SalesRelease: Codeunit "Release Sales Document";
        PurchRelease: Codeunit "Release Purchase Document";
        ModifyHeader: Boolean;
        ReRelease_L: Boolean;
    begin
        with WhseRcptLine do
            case "Source Type" of
                Database::"Purchase Line":
                    begin
                        if (PurchHeader."Posting Date" = 0D) or
                           (PurchHeader."Posting Date" <> WhseRcptHeader."Posting Date")
                        then begin
                            PurchRelease.Reopen(PurchHeader);
                            PurchRelease.SetSkipCheckReleaseRestrictions();
                            PurchHeader.SetHideValidationDialog(true);
                            PurchHeader.Validate("Posting Date", WhseRcptHeader."Posting Date");
                            // PurchRelease.RUN(PurchHeader);  <= Fashion
                            ReRelease_L := true;
                            ModifyHeader := true;
                        end;
                        if WhseRcptHeader."Vendor Shipment No." <> '' then begin
                            PurchHeader."Vendor Shipment No." := WhseRcptHeader."Vendor Shipment No.";
                            ModifyHeader := true;
                        end;
                        if ModifyHeader then begin
                            PurchHeader.Modify();
                            if ReRelease_L then
                                PurchRelease.Run(PurchHeader);
                        end;
                    end;
                Database::"Sales Line": // Return Order
                    begin
                        if (SalesHeader."Posting Date" = 0D) or
                           (SalesHeader."Posting Date" <> WhseRcptHeader."Posting Date")
                        then begin
                            SalesRelease.Reopen(SalesHeader);
                            SalesRelease.SetSkipCheckReleaseRestrictions();
                            SalesHeader.SetHideValidationDialog(true);
                            SalesHeader.Validate("Posting Date", WhseRcptHeader."Posting Date");
                            SalesRelease.Run(SalesHeader);
                            ModifyHeader := true;
                        end;
                        if ModifyHeader then
                            SalesHeader.Modify();
                    end;
                Database::"Transfer Line":
                    begin
                        if (TransHeader."Posting Date" = 0D) or
                           (TransHeader."Posting Date" <> WhseRcptHeader."Posting Date")
                        then begin
                            TransHeader.CalledFromWarehouse(true);
                            TransHeader.Validate("Posting Date", WhseRcptHeader."Posting Date");
                            ModifyHeader := true;
                        end;
                        if WhseRcptHeader."Vendor Shipment No." <> '' then begin
                            TransHeader."External Document No." := WhseRcptHeader."Vendor Shipment No.";
                            ModifyHeader := true;
                        end;
                        if ModifyHeader then
                            TransHeader.Modify();
                    end;
                else
                    OnInitSourceDocumentHeader(WhseRcptHeader, WhseRcptLine);
            end;
    end;

    local procedure InitSourceDocumentLines(var WhseRcptLine: Record "Warehouse Receipt Line")
    var
        WhseRcptLine2: Record "Warehouse Receipt Line";
        TransLine: Record "Transfer Line";
        SalesLine: Record "Sales Line";
        PurchLine: Record "Purchase Line";
        AdviceLine_LT: Record "Advice Line";
        ModifyLine: Boolean;
        MoreThanOneXForOneYFoundErr: Label 'More than one %1 for one %2 found.', Comment = '%1 %2';
    begin
        WhseRcptLine2.Copy(WhseRcptLine);
        with WhseRcptLine2 do begin
            case "Source Type" of
                Database::"Purchase Line":
                    begin
                        PurchLine.SetRange("Document Type", "Source Subtype");
                        PurchLine.SetRange("Document No.", "Source No.");
                        PurchLine.LockTable();
                        if PurchLine.Find('-') then
                            repeat
                                SetRange("Source Line No.", PurchLine."Line No.");
                                if Find('-') and (Next() = 1) then
                                    Error(MoreThanOneXForOneYFoundErr, WhseRcptLine.TableCaption(), PurchLine.TableCaption());
                                if FindFirst() then begin
                                    OnAfterFindWhseRcptLineForPurchLine(WhseRcptLine2, PurchLine);
                                    if "Source Document" = "Source Document"::"Purchase Order" then begin
                                        ModifyLine := PurchLine."Qty. to Receive" <> "Qty. to Receive";
                                        if ModifyLine then
                                            PurchLine.Validate("Qty. to Receive", "Qty. to Receive")
                                    end else begin
                                        ModifyLine := PurchLine."Return Qty. to Ship" <> -"Qty. to Receive";
                                        if ModifyLine then
                                            PurchLine.Validate("Return Qty. to Ship", -"Qty. to Receive");
                                    end;
                                    if PurchLine."Bin Code" <> "Bin Code" then begin
                                        PurchLine."Bin Code" := "Bin Code";
                                        ModifyLine := true;
                                    end;
                                end else
                                    if "Source Document" = "Source Document"::"Purchase Order" then begin
                                        ModifyLine := PurchLine."Qty. to Receive" <> 0;
                                        if ModifyLine then
                                            PurchLine.Validate("Qty. to Receive", 0);
                                    end else begin
                                        ModifyLine := PurchLine."Return Qty. to Ship" <> 0;
                                        if ModifyLine then
                                            PurchLine.Validate("Return Qty. to Ship", 0);
                                    end;
                                OnBeforePurchLineModify(PurchLine, WhseRcptLine2, ModifyLine);
                                if ModifyLine then
                                    PurchLine.Modify();
                            until PurchLine.Next() = 0;
                    end;
                Database::"Sales Line": // Return Order
                    begin
                        SalesLine.SetRange("Document Type", "Source Subtype");
                        SalesLine.SetRange("Document No.", "Source No.");
                        SalesLine.LockTable();
                        if SalesLine.Find('-') then
                            repeat
                                SetRange("Source Line No.", SalesLine."Line No.");
                                if FindFirst() then begin
                                    OnAfterFindWhseRcptLineForSalesLine(WhseRcptLine2, SalesLine);
                                    if "Source Document" = "Source Document"::"Sales Order" then begin
                                        ModifyLine := SalesLine."Qty. to Ship" <> -"Qty. to Receive";
                                        if ModifyLine then
                                            SalesLine.Validate("Qty. to Ship", -"Qty. to Receive");
                                    end else begin
                                        ModifyLine := SalesLine."Return Qty. to Receive" <> "Qty. to Receive";
                                        if ModifyLine then
                                            SalesLine.Validate("Return Qty. to Receive", "Qty. to Receive");
                                    end;
                                    if SalesLine."Bin Code" <> "Bin Code" then begin
                                        SalesLine."Bin Code" := "Bin Code";
                                        ModifyLine := true;
                                    end;
                                end else
                                    if "Source Document" = "Source Document"::"Sales Order" then begin
                                        ModifyLine := SalesLine."Qty. to Ship" <> 0;
                                        if ModifyLine then
                                            SalesLine.Validate("Qty. to Ship", 0);
                                    end else begin
                                        ModifyLine := SalesLine."Return Qty. to Receive" <> 0;
                                        if ModifyLine then
                                            SalesLine.Validate("Return Qty. to Receive", 0);
                                    end;
                                OnBeforeSalesLineModify(SalesLine, WhseRcptLine2, ModifyLine);
                                if ModifyLine then
                                    SalesLine.Modify();
                            until SalesLine.Next() = 0;
                    end;
                Database::"Transfer Line":
                    begin
                        TransLine.SetRange("Document No.", "Source No.");
                        TransLine.SetRange("Derived From Line No.", 0);
                        TransLine.LockTable();
                        if TransLine.Find('-') then
                            repeat
                                SetRange("Source Line No.", TransLine."Line No.");
                                if FindFirst() then begin
                                    OnAfterFindWhseRcptLineForTransLine(WhseRcptLine2, TransLine);
                                    ModifyLine := TransLine."Qty. to Receive" <> "Qty. to Receive";
                                    if ModifyLine then
                                        TransLine.Validate("Qty. to Receive", "Qty. to Receive");
                                    if TransLine."Transfer-To Bin Code" <> "Bin Code" then begin
                                        TransLine."Transfer-To Bin Code" := "Bin Code";
                                        ModifyLine := true;
                                    end;
                                end else begin
                                    ModifyLine := TransLine."Qty. to Receive" <> 0;
                                    if ModifyLine then
                                        TransLine.Validate("Qty. to Receive", 0);
                                end;
                                OnBeforeTransLineModify(TransLine, WhseRcptLine2, ModifyLine);
                                if ModifyLine then
                                    TransLine.Modify();
                            until TransLine.Next() = 0;
                    end;
                Database::"Advice Line":
                    begin
                        AdviceLine_LT.SetRange("Document No.", "Source No.");
                        AdviceLine_LT.LockTable();
                        if AdviceLine_LT.Find('-') then
                            repeat
                                SetRange("Source Line No.", AdviceLine_LT."Line No.");
                                if FindFirst() then begin
                                    if AdviceLine_LT."Qty. to Receive Total" <> "Qty. to Receive" then begin
                                        AdviceLine_LT.Validate("Qty. to Receive Total", "Qty. to Receive");
                                        ModifyLine := true;
                                    end;
                                    if AdviceLine_LT."Qty.to Receive Part QM" <> "Qty. to Receive Part QM" then begin
                                        AdviceLine_LT.Validate("Qty.to Receive Part QM", "Qty. to Receive Part QM");
                                        ModifyLine := true;
                                    end;
                                end else begin
                                    if AdviceLine_LT."Qty. to Receive Total" <> 0 then begin
                                        AdviceLine_LT.Validate("Qty. to Receive Total", 0);
                                        ModifyLine := true;
                                    end;
                                    if AdviceLine_LT."Qty.to Receive Part QM" <> 0 then begin
                                        AdviceLine_LT.Validate("Qty.to Receive Part QM", 0);
                                        ModifyLine := true;
                                    end;
                                end;
                                if ModifyLine then
                                    AdviceLine_LT.Modify();
                            until AdviceLine_LT.Next() = 0;
                    end;
                else
                    OnInitSourceDocumentLines(WhseRcptLine2);
            end;
            SetRange("Source Line No.");
        end;

        OnAfterInitSourceDocumentLines(WhseRcptLine2);
    end;

    local procedure PostSourceDocument(WhseRcptLine: Record "Warehouse Receipt Line")
    var
        WhseSetup: Record "Warehouse Setup";
        PurchPost: Codeunit "Purch.-Post";
        SalesPost: Codeunit "Sales-Post";
        TransferPostReceipt: Codeunit "TransferOrder-Post Receipt";
        AdviceMgt_LC: Codeunit "Advice Mgt.";
    begin
        WhseSetup.Get();
        with WhseRcptLine do begin
            WhseRcptHeader.Get("No.");
            case "Source Type" of
                Database::"Purchase Line":
                    begin
                        if "Source Document" = "Source Document"::"Purchase Order" then
                            PurchHeader.Receive := true
                        else
                            PurchHeader.Ship := true;
                        PurchHeader.Invoice := false;
                        PurchPost.SetWhseRcptHeader(WhseRcptHeader);
                        case WhseSetup."Receipt Posting Policy" of
                            WhseSetup."Receipt Posting Policy"::"Posting errors are not processed":
                                begin
                                    ShowErrorForWhseSetup_FN();
                                    if PurchPost.Run(PurchHeader) then
                                        CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                            WhseSetup."Receipt Posting Policy"::"Stop and show the first posting error":
                                begin
                                    PurchPost.SetSuppressCommit(true);
                                    PurchPost.Run(PurchHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                        end;
                        Clear(PurchPost);
                    end;
                Database::"Sales Line": // Return Order
                    begin
                        if "Source Document" = "Source Document"::"Sales Order" then
                            SalesHeader.Ship := true
                        else
                            SalesHeader.Receive := true;
                        SalesHeader.Invoice := false;
                        SalesPost.SetWhseRcptHeader(WhseRcptHeader);
                        case WhseSetup."Receipt Posting Policy" of
                            WhseSetup."Receipt Posting Policy"::"Posting errors are not processed":
                                begin
                                    ShowErrorForWhseSetup_FN();
                                    if SalesPost.Run(SalesHeader) then
                                        CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                            WhseSetup."Receipt Posting Policy"::"Stop and show the first posting error":
                                begin
                                    SalesPost.SetSuppressCommit(true);
                                    SalesPost.Run(SalesHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                        end;
                        Clear(SalesPost);
                    end;
                Database::"Transfer Line":
                    begin
                        TransHeader.DontPostFashWhsePostingInC80 := true; // Fashion WHS PSB // beterna SKe 14.06.2019 ToDo kann perspektivisch raus
                        if HideValidationDialog then
                            TransferPostReceipt.SetHideValidationDialog(HideValidationDialog);
                        TransferPostReceipt.SetWhseRcptHeader(WhseRcptHeader);
                        case WhseSetup."Receipt Posting Policy" of
                            WhseSetup."Receipt Posting Policy"::"Posting errors are not processed":
                                begin
                                    ShowErrorForWhseSetup_FN();
                                    TransferPostReceipt.SetSuppressCommit(true);  // beterna CLI 02.07.2019
                                    if TransferPostReceipt.Run(TransHeader) then
                                        CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                            WhseSetup."Receipt Posting Policy"::"Stop and show the first posting error":
                                begin
                                    TransferPostReceipt.SetSuppressCommit(true);  // beterna CLI 02.07.2019
                                    TransferPostReceipt.Run(TransHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                        end;
                        Clear(TransferPostReceipt);
                    end;
                Database::"Advice Line":
                    begin
                        AdviceMgt_LC.SetWhseReceiptHeader(WhseRcptHeader);
                        AdviceMgt_LC.PostReceiveTransfer(AdviceHeader_GT."No.");
                        if WhseRcptHeader."Finish Advice" then begin
                            AdviceHeader_GT.LockTable();
                            if AdviceHeader_GT.Get(AdviceHeader_GT."No.") then begin
                                Clear(AdviceMgt_LC);
                                AdviceMgt_LC.FinishAdvice(AdviceHeader_GT, false);
                            end;
                        end;
                        CounterSourceDocOK := CounterSourceDocOK + 1;
                        Clear(AdviceMgt_LC);
                    end;
                else
                    OnPostSourceDocument(WhseRcptHeader, WhseRcptLine);
            end;
        end;
    end;

    procedure GetResultMessage()
    var
        MessageText: Text[250];
    begin
        MessageText := NumberOfSourceDocumentsPostedLbl;
        if CounterPutAways > 0 then
            MessageText := MessageText + '\\' + NumberOfPutawayActivitiesCreatedLbl;
        Message(MessageText, CounterSourceDocOK, CounterSourceDocTotal, CounterPutAways);
    end;

    local procedure UpdateWhseRcptLineBuf(WhseRcptLine2: Record "Warehouse Receipt Line")
    begin
        with WhseRcptLine2 do begin
            WhseRcptLineBuf."No." := "No.";
            WhseRcptLineBuf."Line No." := "Line No.";
            if not WhseRcptLineBuf.Find() then begin
                WhseRcptLineBuf.Init();
                WhseRcptLineBuf := WhseRcptLine2;
                WhseRcptLineBuf.Insert();
            end;
        end;
    end;

    local procedure InsertWhseItemEntryRelation(var PostedWhseRcptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var TempWhseSplitSpecification: Record "Tracking Specification" temporary)
    var
        WhseItemEntryRelation: Record "Whse. Item Entry Relation";
    begin
        if ItemEntryRelationCreated then begin
            if TempWhseItemEntryRelation.Find('-') then begin
                repeat
                    WhseItemEntryRelation := TempWhseItemEntryRelation;
                    WhseItemEntryRelation.SetSource(
                      Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader."No.", PostedWhseRcptLine."Line No.");
                    WhseItemEntryRelation.Insert();
                until TempWhseItemEntryRelation.Next() = 0;
                ItemEntryRelationCreated := false;
            end;
            exit;
        end;
        TempWhseSplitSpecification.Reset();
        if TempWhseSplitSpecification.Find('-') then
            repeat
                WhseItemEntryRelation.InitFromTrackingSpec(TempWhseSplitSpecification);
                WhseItemEntryRelation.SetSource(
                  Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader."No.", PostedWhseRcptLine."Line No.");
                WhseItemEntryRelation.Insert();
            until TempWhseSplitSpecification.Next() = 0;
    end;

    procedure GetFirstPutAwayDocument(var WhseActivHeader: Record "Warehouse Activity Header"): Boolean
    begin
        exit(CreatePutAway.GetFirstPutAwayDocument(WhseActivHeader));
    end;

    procedure GetNextPutAwayDocument(var WhseActivHeader: Record "Warehouse Activity Header"): Boolean
    begin
        exit(CreatePutAway.GetNextPutAwayDocument(WhseActivHeader));
    end;

    local procedure CreatePutAwayDoc(WhseRcptHeader: Record "Warehouse Receipt Header")
    var
        WhseActivHeader: Record "Warehouse Activity Header";
        PostedWhseRcptLine: Record "Posted Whse. Receipt Line";
        TempPostedWhseRcptLine: Record "Posted Whse. Receipt Line" temporary;
        TempPostedWhseRcptLine2: Record "Posted Whse. Receipt Line" temporary;
        WhseWkshLine: Record "Whse. Worksheet Line";
        WhseSourceCreateDocument: Report "Whse.-Source - Create Document";
        WhseSNRequired: Boolean;
        WhseLNRequired: Boolean;
        RemQtyToHandleBase: Decimal;
    begin
        PostedWhseRcptLine.SetRange("No.", WhseRcptHeader."Receiving No.");
        if not PostedWhseRcptLine.Find('-') then
            exit;

        repeat
            RemQtyToHandleBase := PostedWhseRcptLine."Qty. (Base)";
            CreatePutAway.SetCrossDockValues(true);

            ItemTrackingMgt.CheckWhseItemTrkgSetup(PostedWhseRcptLine."Item No.", WhseSNRequired, WhseLNRequired, false);
            if WhseSNRequired or WhseLNRequired then
                ItemTrackingMgt.InitItemTrkgForTempWkshLine(
                  WhseWkshLine."Whse. Document Type"::Receipt,
                  PostedWhseRcptLine."No.",
                  PostedWhseRcptLine."Line No.",
                  PostedWhseRcptLine."Source Type",
                  PostedWhseRcptLine."Source Subtype",
                  PostedWhseRcptLine."Source No.",
                  PostedWhseRcptLine."Source Line No.",
                  0);

            ItemTrackingMgt.SplitPostedWhseRcptLine(PostedWhseRcptLine, TempPostedWhseRcptLine);

            TempPostedWhseRcptLine.Reset();
            if TempPostedWhseRcptLine.Find('-') then
                repeat
                    TempPostedWhseRcptLine2 := TempPostedWhseRcptLine;
                    TempPostedWhseRcptLine2."Line No." := PostedWhseRcptLine."Line No.";
                    WhseSourceCreateDocument.SetQuantity(TempPostedWhseRcptLine2, Database::"Posted Whse. Receipt Line", RemQtyToHandleBase);
                    CreatePutAway.Run(TempPostedWhseRcptLine2);
                until TempPostedWhseRcptLine.Next() = 0;
        until PostedWhseRcptLine.Next() = 0;

        if GetFirstPutAwayDocument(WhseActivHeader) then
            repeat
                CreatePutAway.DeleteBlankBinContent(WhseActivHeader);
                CounterPutAways := CounterPutAways + 1;
            until not GetNextPutAwayDocument(WhseActivHeader);
    end;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode <> Location.Code then
            if not Location.Get(LocationCode) then;
    end;

    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    begin
        HideValidationDialog := NewHideValidationDialog;
    end;

    local procedure GetItemUnitOfMeasure2(ItemNo: Code[20]; UOMCode: Code[10])
    begin
        if (ItemUnitOfMeasure."Item No." <> ItemNo) or
           (ItemUnitOfMeasure.Code <> UOMCode)
        then
            if not ItemUnitOfMeasure.Get(ItemNo, UOMCode) then
                ItemUnitOfMeasure.Init();
    end;

    procedure SetItemEntryRelation(PostedWhseRcptHeader: Record "Posted Whse. Receipt Header"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var ItemEntryRelation: Record "Item Entry Relation")
    begin
        if ItemEntryRelation.Find('-') then begin
            TempWhseItemEntryRelation.DeleteAll();
            repeat
                TempWhseItemEntryRelation.Init();
                TempWhseItemEntryRelation.TransferFields(ItemEntryRelation);
                TempWhseItemEntryRelation.SetSource(
                  Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader."No.", PostedWhseRcptLine."Line No.");
                TempWhseItemEntryRelation.Insert();
            until ItemEntryRelation.Next() = 0;
            ItemEntryRelationCreated := true;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRun(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRun(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseRcptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseRcptLineForPurchLine(var WhseRcptLine: Record "Warehouse Receipt Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseRcptLineForSalesLine(var WhseRcptLine: Record "Warehouse Receipt Line"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseRcptLineForTransLine(var WhseRcptLine: Record "Warehouse Receipt Line"; TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostWhseJnlLine(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseRcptLines(var WhseRcptHeader: Record "Warehouse Receipt Header"; var WhseRcptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchLineModify(var PurchaseLine: Record "Purchase Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesLineModify(var SalesLine: Record "Sales Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransLineModify(var TransferLine: Record "Transfer Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceDocument(var WhseRcptLine: Record "Warehouse Receipt Line"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnBeforeWhseRcptHeaderModify(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeader(var WhseReceiptHeader: Record "Warehouse Receipt Header"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocument(var WhseReceiptHeader: Record "Warehouse Receipt Header"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [Scope('OnPrem')]
    procedure SetCreateInvoice_FN(CreateInvoice_P: Boolean)
    begin
        CreateInvoice_G := CreateInvoice_P;
    end;

    [Scope('OnPrem')]
    procedure CreateInvoiceFromPstdWhseRcpt_FN(PostedWhseRcptHeader_PT: Record "Posted Whse. Receipt Header"; OpenForm_P: Boolean)
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
        SourcePurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeaderCreated_LTT: Record "Purchase Header" temporary;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchGetReceipt_LC: Codeunit "Purch.-Get Receipt";
        PurchaseInvoices_LP: Page "Purchase Invoices";
    begin
        // Einkaufsrechnung erstellen
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseRcptHeader_PT."No.");
        PostedWhseReceiptLine_LT.SetRange("Posted Source Document", PostedWhseReceiptLine_LT."Posted Source Document"::"Posted Receipt");
        if PostedWhseReceiptLine_LT.Find('-') then
            repeat
                if not TempPurchRcptHeader_LTT.Get(PostedWhseReceiptLine_LT."Posted Source No.") then begin
                    TempPurchRcptHeader_LTT.Init();
                    TempPurchRcptHeader_LTT."No." := PostedWhseReceiptLine_LT."Posted Source No.";
                    TempPurchRcptHeader_LTT.Insert();
                    // WE kann verschiedene Zahlung an Kreditoren haben
                    // WE kann unterschiedliche Zahlungbedingungen haben
                    SourcePurchaseHeader_LT.Get(SourcePurchaseHeader_LT."Document Type"::Order, PostedWhseReceiptLine_LT."Source No.");

                    PurchaseHeaderCreated_LTT.Reset();
                    PurchaseHeaderCreated_LTT.SetRange("Document Type", PurchaseHeaderCreated_LTT."Document Type"::Invoice);
                    PurchaseHeaderCreated_LTT.SetRange("Pay-to Vendor No.", SourcePurchaseHeader_LT."Pay-to Vendor No.");
                    PurchaseHeaderCreated_LTT.SetRange("Payment Terms Code", SourcePurchaseHeader_LT."Payment Terms Code");
                    PurchaseHeaderCreated_LTT.SetRange("Payment Method Code", SourcePurchaseHeader_LT."Payment Method Code");
                    if not PurchaseHeaderCreated_LTT.FindFirst() then begin
                        Clear(PurchaseHeader_LT);
                        PurchaseHeader_LT.Init();
                        PurchaseHeader_LT."No." := '';
                        PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::Invoice;
                        PurchaseHeader_LT.Insert(true);

                        PurchaseHeader_LT.TransferFields(SourcePurchaseHeader_LT, false);

                        PurchaseHeader_LT.Status := PurchaseHeader_LT.Status::Open;
                        PurchaseHeader_LT."Document Date" := WorkDate();
                        PurchaseHeader_LT."Posting Date" := WorkDate();
                        PurchaseHeader_LT.Validate("Buy-from Vendor No.", SourcePurchaseHeader_LT."Buy-from Vendor No.");

                        if PurchaseHeader_LT."Pay-to Vendor No." <> SourcePurchaseHeader_LT."Pay-to Vendor No." then
                            PurchaseHeader_LT.Validate("Pay-to Vendor No.", SourcePurchaseHeader_LT."Pay-to Vendor No.");

                        if PurchaseHeader_LT."Currency Code" <> SourcePurchaseHeader_LT."Currency Code" then
                            PurchaseHeader_LT.Validate("Currency Code", SourcePurchaseHeader_LT."Currency Code");

                        PurchaseHeader_LT.Validate("Payment Terms Code", SourcePurchaseHeader_LT."Payment Terms Code");
                        PurchaseHeader_LT.Validate("Payment Method Code", SourcePurchaseHeader_LT."Payment Method Code");

                        PurchaseHeader_LT."Ship-to Code" := SourcePurchaseHeader_LT."Ship-to Code";
                        PurchaseHeader_LT."Ship-to Name" := SourcePurchaseHeader_LT."Ship-to Name";
                        PurchaseHeader_LT."Ship-to Name 2" := SourcePurchaseHeader_LT."Ship-to Name 2";
                        PurchaseHeader_LT."Ship-to Address" := SourcePurchaseHeader_LT."Ship-to Address";
                        PurchaseHeader_LT."Ship-to Address 2" := SourcePurchaseHeader_LT."Ship-to Address 2";
                        PurchaseHeader_LT."Ship-to City" := SourcePurchaseHeader_LT."Ship-to City";
                        PurchaseHeader_LT."Ship-to Contact" := SourcePurchaseHeader_LT."Ship-to Contact";
                        PurchaseHeader_LT."Ship-to Post Code" := SourcePurchaseHeader_LT."Ship-to Post Code";
                        PurchaseHeader_LT."Ship-to County" := SourcePurchaseHeader_LT."Ship-to County";
                        PurchaseHeader_LT."Ship-to Country/Region Code" := SourcePurchaseHeader_LT."Ship-to Country/Region Code";
                        PurchaseHeader_LT."Sell-to Customer No." := SourcePurchaseHeader_LT."Sell-to Customer No.";

                        PurchaseHeader_LT."Pay-to Name" := SourcePurchaseHeader_LT."Pay-to Name";
                        PurchaseHeader_LT."Pay-to Name 2" := SourcePurchaseHeader_LT."Pay-to Name 2";
                        PurchaseHeader_LT."Pay-to Address" := SourcePurchaseHeader_LT."Pay-to Address";
                        PurchaseHeader_LT."Pay-to Address 2" := SourcePurchaseHeader_LT."Pay-to Address 2";
                        PurchaseHeader_LT."Pay-to City" := SourcePurchaseHeader_LT."Pay-to City";
                        PurchaseHeader_LT."Pay-to Contact" := SourcePurchaseHeader_LT."Pay-to Contact";
                        PurchaseHeader_LT."Pay-to Post Code" := SourcePurchaseHeader_LT."Pay-to Post Code";
                        PurchaseHeader_LT."Pay-to County" := SourcePurchaseHeader_LT."Pay-to County";
                        PurchaseHeader_LT."Pay-to Country/Region Code" := SourcePurchaseHeader_LT."Pay-to Country/Region Code";

                        PurchaseHeader_LT."Buy-from Vendor Name" := SourcePurchaseHeader_LT."Buy-from Vendor Name";
                        PurchaseHeader_LT."Buy-from Vendor Name 2" := SourcePurchaseHeader_LT."Buy-from Vendor Name 2";
                        PurchaseHeader_LT."Buy-from Address" := SourcePurchaseHeader_LT."Buy-from Address";
                        PurchaseHeader_LT."Buy-from Address 2" := SourcePurchaseHeader_LT."Buy-from Address 2";
                        PurchaseHeader_LT."Buy-from City" := SourcePurchaseHeader_LT."Buy-from City";
                        PurchaseHeader_LT."Buy-from Contact" := SourcePurchaseHeader_LT."Buy-from Contact";
                        PurchaseHeader_LT."Buy-from Post Code" := SourcePurchaseHeader_LT."Buy-from Post Code";
                        PurchaseHeader_LT."Buy-from County" := SourcePurchaseHeader_LT."Buy-from County";
                        PurchaseHeader_LT."Buy-from Country/Region Code" := SourcePurchaseHeader_LT."Buy-from Country/Region Code";

                        if SourcePurchaseHeader_LT."Valuta Days" <> 0 then
                            PurchaseHeader_LT.Validate("Valuta Days", SourcePurchaseHeader_LT."Valuta Days");

                        PurchaseHeader_LT."Shipping Agent Code" := SourcePurchaseHeader_LT."Shipping Agent Code";
                        PurchaseHeader_LT."Shipping Agent Service Code" := SourcePurchaseHeader_LT."Shipping Agent Service Code";
                        PurchaseHeader_LT."Shipment Method Code" := SourcePurchaseHeader_LT."Shipment Method Code";
                        PurchaseHeader_LT."Order Season" := SourcePurchaseHeader_LT."Order Season";
                        PurchaseHeader_LT."Order Type (variable)" := SourcePurchaseHeader_LT."Order Type (variable)";

                        PurchaseHeader_LT."Vendor Invoice No." := PostedWhseRcptHeader_PT."Vendor Invoice No.";
                        PurchaseHeader_LT."Whse. Receipt No." := PostedWhseRcptHeader_PT."Whse. Receipt No.";

                        PurchaseHeader_LT.Validate("Shortcut Dimension 1 Code", SourcePurchaseHeader_LT."Shortcut Dimension 1 Code");
                        PurchaseHeader_LT.Validate("Shortcut Dimension 2 Code", SourcePurchaseHeader_LT."Shortcut Dimension 2 Code");
                        PurchaseHeader_LT.Validate("Posting Date", WorkDate());

                        PurchaseHeader_LT.Modify();

                        PurchaseHeaderCreated_LTT.Init();
                        PurchaseHeaderCreated_LTT.TransferFields(PurchaseHeader_LT);
                        PurchaseHeaderCreated_LTT.Insert();
                    end else
                        PurchaseHeader_LT.Get(PurchaseHeaderCreated_LTT."Document Type", PurchaseHeaderCreated_LTT."No.");

                    PurchRcptLine_LT.Reset();
                    PurchRcptLine_LT.SetRange("Document No.", PostedWhseReceiptLine_LT."Posted Source No.");
                    PurchRcptLine_LT.SetRange("Pay-to Vendor No.", PurchaseHeader_LT."Pay-to Vendor No.");
                    PurchRcptLine_LT.SetRange("Complete in Invoice", false);
                    PurchRcptLine_LT.SetRange("Currency Code", PurchaseHeader_LT."Currency Code");
                    if not PurchRcptLine_LT.IsEmpty() then begin
                        PurchGetReceipt_LC.SetPurchHeader(PurchaseHeader_LT);
                        PurchGetReceipt_LC.CreateInvLines(PurchRcptLine_LT);
                    end;
                end;
            until PostedWhseReceiptLine_LT.Next() = 0;

        if OpenForm_P then begin
            Clear(PurchaseHeader_LT);
            PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Invoice);
            PurchaseHeader_LT.SetRange("Whse. Receipt No.", PostedWhseRcptHeader_PT."Whse. Receipt No.");
            PurchaseInvoices_LP.SetTableView(PurchaseHeader_LT);
            PurchaseInvoices_LP.Run();
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckQty2Quality_FN(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        MustBeZeroInAllLinesErr: Label '''%1'' must be 0 in all lines if an advice should be created.', Comment = '%1';
    begin
        // "Gezählte Menge Anteil QS" muss 0 sein, wenn Avis errichtet werden soll.
        if not WhsRecHeader_PT."Create Advice" then
            exit;

        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecHeader_PT."No.");
        WhsRecLine_LT.SetFilter("Qty. to Receive Part QM", '<>%1', 0);
        if not WhsRecLine_LT.IsEmpty() then
            Error(MustBeZeroInAllLinesErr, WhsRecLine_LT.FieldCaption("Qty. to Receive Part QM"));
    end;

    [Scope('OnPrem')]
    procedure Transfer2Quality_FN(PostedWhsRecNo_P: Code[20])
    var
        PostedWhsRecHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhsRecLine_LT: Record "Posted Whse. Receipt Line";
        ItemJnlLine_LT: Record "Item Journal Line";
        AdviceHeader_LTT: Record "Advice Header" temporary;
        AdviceLine_LTT: Record "Advice Line" temporary;
        AdviceLine_LT: Record "Advice Line";
        AdviceMgt_LC: Codeunit "Advice Mgt.";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        Dialog_L: Dialog;
        Index_L: Integer;
        Count_L: Integer;
        PostTransferQmLbl: Label 'Post transfer QM/2.Quality @1@@@@@@@@@@@@@';
    begin
        // Umlagerung QS für Bestellungen und Avise
        PostedWhsRecHeader_LT.Get(PostedWhsRecNo_P);
        if PostedWhsRecHeader_LT."Create Advice" then
            exit;

        PostedWhsRecLine_LT.Reset();
        PostedWhsRecLine_LT.SetRange("No.", PostedWhsRecHeader_LT."No.");
        PostedWhsRecLine_LT.SetFilter("Qty. to Receive Part QM", '>%1', 0);
        PostedWhsRecLine_LT.SetFilter("Source Type", '%1|%2', Database::"Purchase Line", Database::"Advice Line");
        if PostedWhsRecLine_LT.Find('-') then begin
            Dialog_L.Open(PostTransferQmLbl);
            Count_L := PostedWhsRecLine_LT.Count();
            repeat
                Index_L := Index_L + 1;
                Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));
                Clear(AdviceHeader_LTT);
                Clear(AdviceLine_LTT);

                AdviceHeader_LTT."Target Location Code" := PostedWhsRecLine_LT."Location Code";

                AdviceLine_LTT."Document No." := PostedWhsRecLine_LT."No.";
                AdviceLine_LTT."Item No." := PostedWhsRecLine_LT."Item No.";
                AdviceLine_LTT."Variant Code" := PostedWhsRecLine_LT."Variant Code";
                AdviceLine_LTT."Qty.to Receive Part QM" := PostedWhsRecLine_LT."Qty. to Receive Part QM";
                AdviceLine_LTT."Line No." := PostedWhsRecLine_LT."Line No.";
                AdviceLine_LTT."Origin Order No." := PostedWhsRecLine_LT."Order No.";

                Clear(AdviceMgt_LC);
                Clear(ItemJnlLine_LT);
                AdviceMgt_LC.CreateItemJnlLineTransferQM(AdviceHeader_LTT,
                                                            AdviceLine_LTT,
                                                            ItemJnlLine_LT,
                                                            AdviceLine_LTT."Document No.");
                Clear(ItemJnlPostLine_LC);
                ItemJnlPostLine_LC.Run(ItemJnlLine_LT);

                if PostedWhsRecLine_LT."Source Type" = Database::"Advice Line" then begin
                    AdviceLine_LT.LockTable();
                    if AdviceLine_LT.Get(PostedWhsRecLine_LT."Source No.", PostedWhsRecLine_LT."Source Line No.") then begin
                        AdviceLine_LT."Qty. Received Part QM" := AdviceLine_LT."Qty. Received Part QM" +
                                                                        PostedWhsRecLine_LT."Qty. to Receive Part QM";
                        AdviceLine_LT."Qty.to Receive Part QM" := 0;
                        AdviceLine_LT.Modify();
                    end;
                end;
            until PostedWhsRecLine_LT.Next() = 0;
            Dialog_L.Close();
        end;
    end;

    local procedure CreateQSDocument_FN(PostedWhsRecNo_P: Code[20])
    var
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        WhseReceiptQualityMgt_LC: Codeunit "Whse. Receipt Quality Mgt.";
    begin
        // BEDAV SF 27.05.16
        // QS-Beleg erstellen
        if not PostedWhseReceiptHeader_LT.Get(PostedWhsRecNo_P) then
            exit;

        Clear(WhseReceiptQualityMgt_LC);
        WhseReceiptQualityMgt_LC.CreateQualityCheckDocumentFromPostedWhseReceipt(PostedWhseReceiptHeader_LT);
    end;

    local procedure ShowErrorForWhseSetup_FN()
    var
        WarehouseSetup_LT: Record "Warehouse Setup";
        OptionNotSupportedErr: Label 'Option ''%1'' for ''%2'' in ''%3'' is not supported. Please change the setup to .%4''.', Comment = '%1 %2 %3 %4';
    begin
        // beterna SKe 14.06.2019
        // Option wird durch FN nicht unterstützt
        Error(OptionNotSupportedErr, Format(WarehouseSetup_LT."Receipt Posting Policy"::"Posting errors are not processed"),
                        WarehouseSetup_LT.FieldCaption("Receipt Posting Policy"),
                        WarehouseSetup_LT.TableCaption(),
                        Format(WarehouseSetup_LT."Receipt Posting Policy"::"Stop and show the first posting error"));
    end;

    local procedure FashionChecks_FN()
    var
        CannotBeErr: Label 'cannot be %1', Comment = '%1';
    begin
        // beterna SKe 14.06.2019
        // Fashion Prüfungen vor Buchung
        CheckQty2Quality_FN(WhseRcptHeader);

        if WhseRcptHeader."Source Type" = Database::"Purchase Line" then  // BEDAV TK 09.07.2015 Ticket 469
            WhseRcptHeader.TestField("Vendor Shipment No.");

        if WhseRcptHeader."Source Type" = Database::"Advice Line" then begin
            WhseRcptHeader.TestField("Create Advice", false);
            if CreateInvoice_G then
                WhseRcptHeader.FieldError("Source Type", StrSubstNo(CannotBeErr, Database::"Advice Line"));
        end else
            WhseRcptHeader.TestField("Finish Advice", false);

        if WhseRcptHeader."Create Advice" then
            WhseRcptHeader.TestField("Expected Receipt Date");

        if CreateInvoice_G then
            WhseRcptHeader.TestField("Vendor Invoice No.");

        CheckPrintJobWhsReceipt(WhseRcptHeader);
    end;

    local procedure ProcessAfterPosting_FN()
    var
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        AdviceMgt_LC: Codeunit "Advice Mgt.";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 14.06.2019
        // Fashion Funktionen nach Buchung

        // Nachgelagerte Lagerplatzpostenbuchung
        RegisterWhseJnlLines_FN();

        PostedWhseRcptHeader_LT.Get(WhseRcptHeader."Receiving No.");

        // Einkaufsrechnung erstellen
        if CreateInvoice_G then
            CreateInvoiceFromPstdWhseRcpt_FN(PostedWhseRcptHeader_LT, GuiAllowed());

        // Avis
        if WhseRcptHeader."Create Advice" then
            AdviceMgt_LC.CreateAdvDocFromPostedWhseRcpt(WhseRcptHeader."Receiving No.");

        // Umlagerung QS für Bestellungen und Avise
        Transfer2Quality_FN(WhseRcptHeader."Receiving No.");
        CreateQSDocument_FN(WhseRcptHeader."Receiving No.");//BEDAV SF 27.05.16

        // IC
        if WhseRcptHeader."Created from IC Inbox Trans." then
            ICPostingMgt_LC.CheckIfInvoicesToUnpark(PostedWhseRcptHeader_LT);

        // BEDAV SF 09.03.16 ..
        // Avis automatisch abschließen
        AdviceMgt_LC.FinishAdviceAfterPostingWhsReceipt(PostedWhseRcptHeader_LT);
        // .. BEDAV SF 09.03.16
    end;

    local procedure ClearWhseJnlBuffer_FN()
    var
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
    begin
        // beterna SKe 14.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung: Buffer leeren vor WA Buchung
        WarehouseJournalLineBuffer_LC.ClearBuffer();
    end;

    local procedure RegisterWhseJnlLines_FN()
    var
        WarehouseJournalLine_LTT: Record "Warehouse Journal Line" temporary;
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        // beterna SKe 14.06.2019
        // Nachgelagerte Lagerplatzpostenbuchung: Whse Jnl Line registrieren
        WarehouseJournalLineBuffer_LC.GetWhseJnlLinesFromBuffer_FN(WarehouseJournalLine_LTT);
        WarehouseJournalLine_LTT.Reset();
        if WarehouseJournalLine_LTT.FindSet() then begin
            repeat
                Clear(WhseJnlRegisterLine_LC);
                WhseJnlRegisterLine_LC.RegisterWhseJnlLine(WarehouseJournalLine_LTT);
            until WarehouseJournalLine_LTT.Next() = 0;
            WarehouseJournalLineBuffer_LC.ClearBuffer();
        end;
    end;

    procedure UpdateDESADV_FN(var WhseRcptHeader: Record "Warehouse Receipt Header")
    var
        INDESADVHeader_LT: Record "IN DESADV Header";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
    begin
        // beterna SKe 17.06.2019
        // Zugehörige DESADV aktualisieren
        if (WhseRcptHeader."Source Type" = Database::"IN DESADV Header") and (WhseRcptHeader."Source No." <> '') then begin
            INDESADVHeader_LT.LockTable();
            if INDESADVHeader_LT.Get(WhseRcptHeader."Source No.") then begin
                INDESADVHeader_LT."Posted Document No." := WhseRcptHeader."Last Receiving No.";
                INDESADVHeader_LT.Modify();

                WarehouseReceiptHeader_LT.Reset();
                WarehouseReceiptHeader_LT.SetFilter("No.", '<>%1', WhseRcptHeader."No.");
                WarehouseReceiptHeader_LT.SetRange("Source Type", Database::"IN DESADV Header");
                WarehouseReceiptHeader_LT.SetRange("Source No.", WhseRcptHeader."Source No.");
                if WarehouseReceiptHeader_LT.IsEmpty() then
                    INDESADVHeader_LT.Delete(true);

            end;
        end;
    end;

    procedure FillFNFieldsOnWarehouseJournalLine(var TempWarehouseJournalLine_PT: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    var
        Item_LT: Record Item;
    begin
        // beterna SKe 21.04.2020
        // Fill FN fields on warehouse journal line
        TempWarehouseJournalLine_PT.EAN := PostedWhseReceiptLine_PT."EAN-Code";
        TempWarehouseJournalLine_PT."Vendor Item No." := PostedWhseReceiptLine_PT."Vendor Item No.";
        TempWarehouseJournalLine_PT."Size Run" := PostedWhseReceiptLine_PT."Size Run";
        TempWarehouseJournalLine_PT.Size := PostedWhseReceiptLine_PT.Size;
        TempWarehouseJournalLine_PT.Colour := PostedWhseReceiptLine_PT.Colour;
        if Item_LT.Get(PostedWhseReceiptLine_PT."Item No.") then begin
            TempWarehouseJournalLine_PT."Item Category Code" := Item_LT."Item Category Code";
            TempWarehouseJournalLine_PT."Item No. 2" := Item_LT."No. 2";
        end;
    end;

    procedure SetDeleteWhseRcptLine(var DeleteWhseRcptLine_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 22.04.2020
        // Set DeleteWhseRcptLine
        FashionSetup_LT.Get();
        DeleteWhseRcptLine_P := FashionSetup_LT."Complete Whse. Receipts";
    end;

    procedure DeleteWhseRcptLines(var WhseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        WhseRcptLineDelete_LT: Record "Warehouse Receipt Line";
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 22.04.2020
        // Delete warehouse shipment lines (optional keine WE-Teillieferungen)
        FashionSetup_LT.Get();
        WhseRcptLineDelete_LT.Reset();
        WhseRcptLineDelete_LT.SetRange("No.", WhseReceiptHeader_PT."No.");
        WhseRcptLineDelete_LT.SetRange("Source No.", '');
        if not WhseRcptLineDelete_LT.IsEmpty() then
            WhseRcptLineDelete_LT.DeleteAll();

        if FashionSetup_LT."Complete Whse. Receipts" then begin
            WhseRcptLineDelete_LT.SetRange("Source No.");
            WhseRcptLineDelete_LT.SetRange("Qty. to Receive", 0);
            if not WhseRcptLineDelete_LT.IsEmpty() then
                WhseRcptLineDelete_LT.DeleteAll();
        end;
    end;

    procedure FillFNFieldsInPostedWhseRcptLine(var PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    begin
        // beterna SKe 08.05.2020
        // Fill fn fields in COD5760 CreatePostedRcptLine()
        if WarehouseReceiptLine_PT."Source Document FN" = WarehouseReceiptLine_PT."Source Document FN"::Advice then
            PostedWhseReceiptLine_PT."Posted Source Document FN" := PostedWhseReceiptLine_PT."Posted Source Document FN"::"Posted Advice";

        PostedWhseReceiptLine_PT.Amount := WarehouseReceiptLine_PT."Amount Qty. to Receive";
        PostedWhseReceiptLine_PT."Amount (LCY)" := WarehouseReceiptLine_PT."Amount (LCY) Qty. to Receive";
    end;

    procedure CheckPrintJobWhsReceipt(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
        Location_LT: Record Location;
        Text001_L: Label 'No label print job found for warehouse receipt %1. Should the warehouse receipt be posted?';
        Text002_L: Label 'No label print job found for warehouse receipt %1.';
    begin
        Location_LT.Reset();
        Location_LT.Get(WarehouseReceiptHeader_PT."Location Code");
        if not Location_LT."Check Printjob Exists Whs.Rec." then
            exit;

        if not LabelPrintJobMgt_LC.CheckIfPrintJobExists(Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader_PT."No.") then
            if not Confirm(Text001_L, false, WarehouseReceiptHeader_PT."No.") then
                Error(Text002_L, WarehouseReceiptHeader_PT."No.");
    end;
}

