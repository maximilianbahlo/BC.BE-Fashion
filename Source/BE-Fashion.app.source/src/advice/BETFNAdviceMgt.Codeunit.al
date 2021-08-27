/// <summary>
/// [advice]
/// Modules: 
/// </summary>
codeunit 5079203 "BET FN Advice Mgt"
{
    // Fashion LDIFF
    // 
    // USC 01.07.2015 - in Fkt. CreateAdvDocFromPostedWhseRcpt nicht notwendiger Code entfernt, da je Wareneingang je ein Avis erstellt werden muss.
    // SF  22.02.2016 - Zentrale EAN FKT.
    // SF  09.03.2016 - Umbau Avise.
    // FD  15.03.2016 - Ergänzung Avisinformationen WE.
    //                - Umlagerung 2. Wahl zentral in "Whse.-Post Receipt" ausgelagert.
    //                - GetUnitCostLCY über Variante statt FN-Attribute.
    // FD  21.03.2016 - Prüfung, ob Avis noch vorhanden (Teilbuchung).
    // TK  07.04.2016 - sonst rekursive Fehlermeldung.
    // SF  18.05.2016 - geb. Herkunfsnr. füllen.
    // DAN 22.11.2016 - Löschen Avis in Finish Funktion verschoben, Erstellung gebuchter Beleg - Sicherstellung Schreiben der Liefermengen bei gleichzeitigem Abschluss des Avis.
    // FD  01.02.2017 - Korrektur Basismengen aus CM.
    // USC 06.04.2017 - in Fkt. UpdateOrderTypeAdvHeader Verhinderung eines Typüberlaufs (#895).
    // MTH 31.05.2018 - Anp. Fehlertext in GetUnitCostLCY.
    // CLI 25.10.2018 - #1191 - Anpassung Menge Basis in Fkt. CreatePostedDocument.
    // CLI 25.07.2019 - Code-Isolierung: Code aus COD5751 in COD5138703 ausgelagert, Funktionsaufruf angepasst.
    // KWE 09.12.2019 - Fashion Publisher angelegt.
    // SKe 27.08.2021 - #15221 Bugfix abweichende Unit of Measure in Einkaufsbestellung.

    trigger OnRun()
    begin
    end;

    var
        WhseReceiptHeader_GT: Record "Warehouse Receipt Header";
        IsCalledFromWhseRcptPosting_G: Boolean;

    // Start Avis erstellen

    procedure CreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo_P: Code[20])
    var
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        AdviceHeader_LT: Record "BET FN Advice Header";
        AdviceLine_LT: Record "BET FN Advice Line";
        Location_LT: Record Location;
        Index_L: Integer;
        Count_L: Integer;
        Window_L: Dialog;
        LocationCodeEqualErr: Label 'Location Code and Advice Default Target Location Code are equal.';
    begin
        OnBeforeCreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo_P);
        PostedWhseReceiptHeader_LT.Get(PostedWhseRcptNo_P);
        PostedWhseReceiptHeader_LT.TestField("BET FN Advice Created", false);

        PostedWhseReceiptHeader_LT.TestField("BET FN Source Type", Database::"Purchase Line");

        Location_LT.Get(PostedWhseReceiptHeader_LT."Location Code");
        Location_LT.TestField("BET FN Advice Def Target Loc");
        if Location_LT."BET FN Advice Def Target Loc" = PostedWhseReceiptHeader_LT."Location Code" then
            Error(LocationCodeEqualErr);

        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseRcptNo_P);
        if PostedWhseReceiptLine_LT.Find('-') then begin
            Window_L.Open('@1@@@@@@@@@@@@@@@@@@@@');
            Count_L := PostedWhseReceiptLine_LT.Count();
            repeat
                CreateOrFindAdviceHeader(AdviceHeader_LT, AdviceLine_LT, PostedWhseReceiptHeader_LT, PostedWhseReceiptLine_LT);
                CreateAdvLine(AdviceHeader_LT, PostedWhseReceiptLine_LT, AdviceLine_LT);
                UpdateOrderTypeAdvHeader(AdviceHeader_LT);
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until PostedWhseReceiptLine_LT.Next() = 0;
        end;

        PostedWhseReceiptHeader_LT."BET FN Advice Created" := true;
        PostedWhseReceiptHeader_LT."BET FN Advice Created From" := UserId();
        PostedWhseReceiptHeader_LT."BET FN Advice Created Date" := WorkDate();
        PostedWhseReceiptHeader_LT."BET FN Advice Created Time" := Time();
        PostedWhseReceiptHeader_LT."BET FN Advice No" := AdviceHeader_LT."No.";

        OnBeforeModifyPostedWhseReceiptHeader(PostedWhseReceiptHeader_LT, AdviceHeader_LT);
        PostedWhseReceiptHeader_LT.Modify();
        OnAfterCreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo_P);
    end;

    local procedure CreateOrFindAdviceHeader(var AdviceHeader_PT: Record "BET FN Advice Header"; var AdviceLine_PT: Record "BET FN Advice Line"; PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    var
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
    begin
        PostedWhseReceiptLine_PT.TestField("BET FN Order No");

        Location_LT.Get(PostedWhseReceiptHeader_PT."Location Code");
        Location_LT.TestField("BET FN Advice Def Target Loc");

        AdviceHeader_PT.Reset();
        //AdviceHeader_PT.SetCurrentKey("Vendor Shipment No.");
        AdviceHeader_PT.SetCurrentKey("Posted Whs. Receipt No."); //BEDAV FD 15.03.16
        AdviceHeader_PT.SetRange("Posted Whs. Receipt No.", PostedWhseReceiptHeader_PT."No.");
        if not AdviceHeader_PT.FindFirst() then begin

            //AdviceHeader_PT.Reset();  //BEDAV FD 15.03.16
            //AdviceHeader_PT.SetCurrentKey("Vendor Shipment No."); //BEDAV FD 15.03.16

            AdviceHeader_PT.Init();
            AdviceHeader_PT."No." := '';
            AdviceHeader_PT.Insert(true);

            AdviceHeader_PT."Creation Date" := WorkDate();
            AdviceHeader_PT."Created by User" := UserId();
            AdviceHeader_PT."Location Code" := PostedWhseReceiptHeader_PT."Location Code";
            AdviceHeader_PT."Vendor Shipment No." := PostedWhseReceiptHeader_PT."Vendor Shipment No.";
            AdviceHeader_PT."Vendor Invoice No." := PostedWhseReceiptHeader_PT."BET FN Vendor Invoice No";
            AdviceHeader_PT."First Order No." := PostedWhseReceiptLine_PT."BET FN Order No";
            if PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, AdviceHeader_PT."First Order No.") then
                AdviceHeader_PT."Purchaser Code" := PurchaseHeader_LT."Purchaser Code";

            AdviceHeader_PT."Whse. Receipt No." := PostedWhseReceiptHeader_PT."Whse. Receipt No.";
            AdviceHeader_PT."Posted Whs. Receipt No." := PostedWhseReceiptHeader_PT."No.";

            PostedWhseReceiptHeader_PT.CalcFields("BET FN Name");
            AdviceHeader_PT."Buy-from Vendor No." := PostedWhseReceiptHeader_PT."BET FN Vendor No";
            AdviceHeader_PT."Buy-from Vendor Name" := PostedWhseReceiptHeader_PT."BET FN Name";

            AdviceHeader_PT."Posting Date" := WorkDate();
            AdviceHeader_PT."Expected Receipt Date" := PostedWhseReceiptHeader_PT."BET FN Expected Receipt Date";
            AdviceHeader_PT."Automatically created" := true;
            AdviceHeader_PT."Target Location Code" := Location_LT."BET FN Advice Def Target Loc";
            AdviceHeader_PT."Currency Code" := PostedWhseReceiptHeader_PT."BET FN Currency Code";

            AdviceHeader_PT."Transport Reference" := PostedWhseReceiptHeader_PT."BET FN Transport Reference";
            AdviceHeader_PT."Est. Time of Departure ETD" := PostedWhseReceiptHeader_PT."BET FN Estimated Time Of Dep";
            AdviceHeader_PT."Port of Departure" := PostedWhseReceiptHeader_PT."BET FN Port Of Departure";
            AdviceHeader_PT."Port of Arrival" := PostedWhseReceiptHeader_PT."BET FN Port Of Arrival";
            AdviceHeader_PT."Estimated Time of Arrival ETA" := PostedWhseReceiptHeader_PT."BET FN Estimated Time Of Arriv";
            AdviceHeader_PT."Bill of Lading No." := PostedWhseReceiptHeader_PT."BET FN Bill Of Freight No";
            AdviceHeader_PT."Container No." := PostedWhseReceiptHeader_PT."BET FN Container No";
            AdviceHeader_PT."No. of Boxes" := PostedWhseReceiptHeader_PT."BET FN No Of Boxes";
            AdviceHeader_PT."Type of shipment" := PostedWhseReceiptHeader_PT."BET FN Type Of Shipment";
            AdviceHeader_PT."Unit Volume" := PostedWhseReceiptHeader_PT."BET FN Unit Volume";
            AdviceHeader_PT.Weight := PostedWhseReceiptHeader_PT."BET FN Weight";
            AdviceHeader_PT."Customs Registration No." := PostedWhseReceiptHeader_PT."BET FN Customers Regn No";
            AdviceHeader_PT."Container Type" := PostedWhseReceiptHeader_PT."BET FN Container Type"; //BEDAV FD 15.03.16
            AdviceHeader_PT."Transport Method" := PostedWhseReceiptHeader_PT."BET FN Transport Method"; //BEDAV FD 15.03.16

            OnBeforeAdviceHeaderModify(AdviceHeader_PT, PostedWhseReceiptHeader_PT);
            AdviceHeader_PT.Modify();

            //Ext.Dokumente kopieren
            Clear(FashionDocumentMgt_LC);
            FashionDocumentMgt_LC.CopyFashionDocuments(Database::"Posted Whse. Receipt Header",
                                                       PostedWhseReceiptHeader_PT."No.",
                                                       '',
                                                       '',
                                                       '',
                                                       Database::"BET FN Advice Header",
                                                       AdviceHeader_PT."No.",
                                                       '',
                                                       '',
                                                       '',
                                                       false,  //Delete
                                                       true);  //Overwrite
        end else begin
            AdviceLine_PT.Reset();
            AdviceLine_PT.SetRange("Document No.", AdviceHeader_PT."No.");
            AdviceLine_PT.FindLast();
        end;

        CreateWhseRequest(AdviceHeader_PT, false);
        OnAfterCreateOrFindAdviceHeader(AdviceHeader_PT);
    end;

    local procedure CreateAdvLine(AdviceHeader_PT: Record "BET FN Advice Header"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; var AdviceLine_PT: Record "BET FN Advice Line")
    var
        EAN_LT: Record "BET FN EAN";
        Item_LT: Record Item;
        PurchLine_LT: Record "Purchase Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NextLineNo_L: Integer;
    begin
        NextLineNo_L := AdviceLine_PT."Line No.";

        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Dif. AdviceGenB. Posting Group");
        FashionSetup_LT.TestField("Dif. Advice Reason Code");

        AdviceLine_PT.Init();
        AdviceLine_PT."Document No." := AdviceHeader_PT."No.";
        AdviceLine_PT."Line No." := NextLineNo_L + 10000;

        AdviceLine_PT.Insert();

        AdviceLine_PT."Item No." := PostedWhseReceiptLine_PT."Item No.";
        Item_LT.Get(AdviceLine_PT."Item No.");
        AdviceLine_PT."Item No. 2" := Item_LT."No. 2";

        AdviceLine_PT."Variant Code" := PostedWhseReceiptLine_PT."Variant Code";
        AdviceLine_PT.Description := PostedWhseReceiptLine_PT.Description;

        AdviceLine_PT."Unit of Measure Code" := PostedWhseReceiptLine_PT."Unit of Measure Code";
        AdviceLine_PT."Qty. per Unit of Measure" := PostedWhseReceiptLine_PT."Qty. per Unit of Measure";

        AdviceLine_PT.Validate(Quantity, PostedWhseReceiptLine_PT.Quantity); //BEDAV SF 09.06.16
        AdviceLine_PT."EAN-Code" := PostedWhseReceiptLine_PT."BET FN EAN Code";
        AdviceLine_PT."Posted Whse. Receipt No." := PostedWhseReceiptLine_PT."No.";
        AdviceLine_PT."Posted Whse. Receipt Line No." := PostedWhseReceiptLine_PT."Line No.";

        AdviceLine_PT."Source No." := PostedWhseReceiptLine_PT."Source No.";
        AdviceLine_PT."Source Line No." := PostedWhseReceiptLine_PT."Source Line No.";

        AdviceLine_PT."Location Code" := PostedWhseReceiptLine_PT."Location Code";
        AdviceLine_PT."Target Location Code" := AdviceHeader_PT."Target Location Code";
        //BEDAV FD 01.02.17...
        //wird in Validierung der Menge oben gefüllt
        //AdviceLine_PT."Outstanding Quantity" := PostedWhseReceiptLine_PT.Quantity;
        //...BEDAV FD 01.02.17
        AdviceLine_PT."Posting Date" := AdviceHeader_PT."Posting Date";
        AdviceLine_PT."Expected Receipt Date" := AdviceHeader_PT."Expected Receipt Date";
        AdviceLine_PT.Colour := PostedWhseReceiptLine_PT."BET FN Colour";
        AdviceLine_PT."Size Run" := PostedWhseReceiptLine_PT."BET FN Size Run";
        AdviceLine_PT.Size := PostedWhseReceiptLine_PT."BET FN Size";

        PurchLine_LT.Get(PostedWhseReceiptLine_PT."Source Subtype", PostedWhseReceiptLine_PT."Source No.",
                         PostedWhseReceiptLine_PT."Source Line No.");

        AdviceLine_PT."Dimension Set ID" := PurchLine_LT."Dimension Set ID";
        AdviceLine_PT."Shortcut Dimension 1 Code" := PurchLine_LT."Shortcut Dimension 1 Code";
        AdviceLine_PT."Shortcut Dimension 2 Code" := PurchLine_LT."Shortcut Dimension 2 Code";

        AdviceLine_PT."Order Type (variable)" := PurchLine_LT."BET FN Order Type Variable";

        if PostedWhseReceiptLine_PT."Source Type" = 39 then
            AdviceLine_PT."Origin Order No." := PostedWhseReceiptLine_PT."Source No.";

        //BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(PostedWhseReceiptLine_PT."Item No.", PostedWhseReceiptLine_PT."Variant Code", EAN_LT) then
            AdviceLine_PT."EAN-Code" := EAN_LT.Code;
        //...BEDAV SF 22.02.16
        //STATT:
        /*
        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.","Variant Code");
        EAN_LT.SetRange("Item No.",PostedWhseReceiptLine_PT."Item No.");
        EAN_LT.SetRange("Variant Code",PostedWhseReceiptLine_PT."Variant Code");
        if EAN_LT.FindFirst() then
          AdviceLine_PT."EAN-Code" := EAN_LT.Code;
        */

        if not AdviceHeader_PT."Automatically created" then begin
            //BEDAV FD 01.02.17...
            AdviceLine_PT.Validate("Quantity Received Total", AdviceLine_PT.Quantity);
            //statt:
            //AdviceLine_PT."Quantity Received Total" := AdviceLine_PT.Quantity;
            //AdviceLine_PT."Outstanding Quantity" := 0;
            //...BEDAV FD 01.02.17
        end;

        AdviceLine_PT."Gen. Bus. Posting Group" := FashionSetup_LT."Dif. AdviceGenB. Posting Group";
        AdviceLine_PT."Reason Code" := FashionSetup_LT."Dif. Advice Reason Code";

        OnBeforeAdviceLineModify(AdviceLine_PT, AdviceHeader_PT, PostedWhseReceiptLine_PT, FashionSetup_LT);
        AdviceLine_PT.Modify();

    end;

    procedure CreateWhseRequest(AdviceHeader_PT: Record "BET FN Advice Header"; Manuelle_P: Boolean)
    var
        WhseRequest_LT: Record "Warehouse Request";
        WasCreatedMsg: Label '%1 was created.', Comment = '%1';
    begin
        if not WhseRequest_LT.Get(WhseRequest_LT.Type::Inbound,
                                  AdviceHeader_PT."Target Location Code",
                                  Database::"BET FN Advice Line",
                                  0,
                                   AdviceHeader_PT."No.")
        then begin

            WhseRequest_LT.Init();
            WhseRequest_LT.Type := WhseRequest_LT.Type::Inbound;
            WhseRequest_LT."Source Type" := Database::"BET FN Advice Line";
            WhseRequest_LT."Source Subtype" := 0;
            WhseRequest_LT."Source No." := AdviceHeader_PT."No.";
            WhseRequest_LT."Source Document" := WhseRequest_LT."Source Document"::Advice;
            WhseRequest_LT."Shipment Method Code" := '';
            WhseRequest_LT."Document Status" := WhseRequest_LT."Document Status"::Released;
            WhseRequest_LT."Location Code" := AdviceHeader_PT."Target Location Code";
            WhseRequest_LT."Destination Type" := WhseRequest_LT."Destination Type"::Vendor;
            WhseRequest_LT."Destination No." := AdviceHeader_PT."Buy-from Vendor No.";
            WhseRequest_LT."External Document No." := AdviceHeader_PT."Vendor Shipment No.";
            WhseRequest_LT."BET FN Currency Code" := AdviceHeader_PT."Currency Code";
            WhseRequest_LT."Expected Receipt Date" := AdviceHeader_PT."Expected Receipt Date";
            WhseRequest_LT."Completely Handled" := false;
            WhseRequest_LT.Insert();
            if Manuelle_P then
                Message(WasCreatedMsg, WhseRequest_LT.TableCaption());
        end;
    end;


    // Ende Avis erstellen
    // Start Avis buchen (UA)

    procedure PostReceiveTransfer(AdviceHeaderNo_P: Code[20])
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        AdviceLine_LT: Record "BET FN Advice Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemJournalLine_LT: Record "Item Journal Line";
        WhseReceiptLine_LT: Record "Warehouse Receipt Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TempTrackingSpecificationTemp_LTT: Record "Tracking Specification" temporary;
        WhseReceiptHeader_LT: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        CheckAdviceLineOverShip_LT: Record "BET FN Advice Line";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        WhsePostReceipt_LC: Codeunit "Whse.-Post Receipt";
        WHSPostMgt_LC: Codeunit "BET FN Whse Posting Mgt";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        Index_L: Integer;
        Count_L: Integer;
        Window_L: Dialog;
        DateBuffer_L: Date;
        CodeBuffer_L: Code[20];
        QtyPosAdj_L: Decimal;
        UnitCostLCY_L: Decimal;
        FinishAdviceAfterTransfer_L: Boolean;
        NoQtyToShipInsertedErr: Label 'No quantity to ship inserted.';
        PostToTargetLocationTxt: Label 'Post to target location @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
    begin
        // - Menge die auf Schwimmende Ware gebucht wurde MUSS auf Bestand sein sonst Fehler
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Posted Advice Nos.");

        AdviceHeader_LT.Get(AdviceHeaderNo_P);
        AdviceHeader_LT.TestField("Target Location Code");
        AdviceHeader_LT.TestField(Status, AdviceHeader_LT.Status::Created);
        AdviceHeader_LT.TestField("Automatically created", true);
        AdviceHeader_LT.TestField(Canceled, false); //BEDAV FD 15.03.16

        WHSPostMgt_LC.AdvicePostingPreparePosting(AdviceHeader_LT);

        AdviceHeader_LT."Shipping No. Series" := FashionSetup_LT."Posted Advice Nos.";
        AdviceHeader_LT."Shipping No." := NoSeriesManagement_LC.GetNextNo(AdviceHeader_LT."Shipping No. Series", WorkDate(), true);

        if IsCalledFromWhseRcptPosting_G then begin
            CodeBuffer_L := AdviceHeader_LT."Shipping No.";  // BEDAV SF 18.05.16 Damit auf geb. WE Zeile auch geb. Herkunftsnr. gefüllt
            DateBuffer_L := WorkDate();
            WhseReceiptHeader_LT.Get(WhseReceiptHeader_GT."No.");
            FinishAdviceAfterTransfer_L := WhseReceiptHeader_LT."BET FN Finish Advice";
            WhsePostReceipt_LC.CreatePostedRcptHeader(PostedWhseReceiptHeader_LT, WhseReceiptHeader_LT, CodeBuffer_L, DateBuffer_L);
            WhsePostReceipt_LC.PostUpdateWhseDocuments(WhseReceiptHeader_LT);
        end;

        if not FinishAdviceAfterTransfer_L then
            CreatePostedDocument(AdviceHeader_LT, false);

        //Überlieferung  Zugang buchen
        CheckAdviceLineOverShip_LT.Reset();
        CheckAdviceLineOverShip_LT.SetRange("Document No.", AdviceHeader_LT."No.");
        CheckAdviceLineOverShip_LT.SetFilter("Qty. to Receive Total", '<>%1', 0);
        CheckAdviceLineOverShip_LT.LockTable();
        if CheckAdviceLineOverShip_LT.Find('-') then begin
            repeat
                QtyPosAdj_L := 0;
                if not CheckAdviceLineOverShip_LT."Not orderd" then begin
                    if (CheckAdviceLineOverShip_LT."Qty. to Receive Total" <=
                      (CheckAdviceLineOverShip_LT.Quantity - CheckAdviceLineOverShip_LT."Quantity Received Total"))
                    then begin
                        // Keine Überlieferung
                    end else begin
                        if CheckAdviceLineOverShip_LT."Quantity Received Total" >= CheckAdviceLineOverShip_LT.Quantity then begin
                            QtyPosAdj_L := CheckAdviceLineOverShip_LT."Qty. to Receive Total"
                        end else begin
                            QtyPosAdj_L := CheckAdviceLineOverShip_LT."Qty. to Receive Total" -
                                                     (CheckAdviceLineOverShip_LT.Quantity - CheckAdviceLineOverShip_LT."Quantity Received Total");
                        end;
                    end;
                end else begin
                    QtyPosAdj_L := CheckAdviceLineOverShip_LT."Qty. to Receive Total";
                end;

                if QtyPosAdj_L > 0 then begin
                    CheckAdviceLineOverShip_LT.TestField("Gen. Bus. Posting Group");
                    CheckAdviceLineOverShip_LT.TestField("Reason Code");
                    Clear(UnitCostLCY_L);
                    UnitCostLCY_L := GetUnitCostLCY(CheckAdviceLineOverShip_LT."Origin Order No.",
                                                    CheckAdviceLineOverShip_LT."Item No.",
                                                    CheckAdviceLineOverShip_LT."Variant Code");
                    Clear(ItemJournalLine_LT);
                    CreateItemJnlLinePosAdj(CheckAdviceLineOverShip_LT,
                                            ItemJournalLine_LT,
                                            CheckAdviceLineOverShip_LT."Reason Code",
                                            UnitCostLCY_L,
                                            QtyPosAdj_L,
                                            CheckAdviceLineOverShip_LT."Gen. Bus. Posting Group",
                                            AdviceHeader_LT."Shipping No.");

                    Clear(ItemJnlPostLine_LC);
                    ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
                end;
            until CheckAdviceLineOverShip_LT.Next() = 0;
        end;

        // Umlagerung von Schwimmend auf Hauptlager
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", AdviceHeader_LT."No.");
        AdviceLine_LT.SetFilter("Qty. to Receive Total", '<>%1', 0);
        AdviceLine_LT.LockTable();
        if AdviceLine_LT.FindSet(true, false) then begin
            Window_L.Open(PostToTargetLocationTxt);
            Count_L := AdviceLine_LT.Count();
            repeat
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
                if not AdviceLine_LT."Not orderd" then begin
                    // Teilmenge/komplette Menge
                    if AdviceLine_LT."Qty. to Receive Total" <= (AdviceLine_LT.Quantity - AdviceLine_LT."Quantity Received Total") then begin
                        CreateItemJnlLineTransfer(AdviceHeader_LT, AdviceLine_LT, ItemJournalLine_LT, AdviceHeader_LT."Shipping No.");
                        Clear(ItemJnlPostLine_LC);
                        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
                    end else begin
                        // Überlieferung bestellter Position -->Zugang Schw. Ware über Retoure (siehe oben) -->Umlagerung
                        CreateItemJnlLineTransfer(AdviceHeader_LT, AdviceLine_LT, ItemJournalLine_LT, AdviceHeader_LT."Shipping No.");
                        Clear(ItemJnlPostLine_LC);
                        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
                    end;
                end else begin
                    // Überlieferung NICHT bestellter Position -->Zugang Schw. Ware über Retoure (siehe oben)  -->Umlagerung
                    CreateItemJnlLineTransfer(AdviceHeader_LT, AdviceLine_LT, ItemJournalLine_LT, AdviceHeader_LT."Shipping No.");
                    Clear(ItemJnlPostLine_LC);
                    ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
                end;

                //BEDAV FD 01.02.17...
                AdviceLine_LT.Validate("Quantity Received Total", AdviceLine_LT."Quantity Received Total" + AdviceLine_LT."Qty. to Receive Total");
                if AdviceLine_LT."Outstanding Quantity" < 0 then
                    AdviceLine_LT.Validate("Outstanding Quantity", 0)
                else begin
                    if not FinishAdviceAfterTransfer_L then
                        AdviceLine_LT.Validate("Qty. to Receive Total", 0);
                end;
                //statt:
                //AdviceLine_LT."Quantity Received Total" := AdviceLine_LT."Quantity Received Total" + AdviceLine_LT."Qty. to Receive Total";
                //AdviceLine_LT."Outstanding Quantity" := AdviceLine_LT."Outstanding Quantity" - AdviceLine_LT."Qty. to Receive Total";
                //if AdviceLine_LT."Outstanding Quantity" < 0 then
                //  AdviceLine_LT."Outstanding Quantity" := 0;
                //
                //if not FinishAdviceAfterTransfer_L then  //BEDAV DAN 22.11.16 Nur zurücksetzen wenn Avis nicht abgeschlossen wird, sonst sind im geb. Avis keine Liefermengen
                //  AdviceLine_LT."Qty. to Receive Total" := 0;
                //...BEDAV FD 01.02.17
                AdviceLine_LT.Modify();

                if IsCalledFromWhseRcptPosting_G then begin
                    WhseReceiptLine_LT.Reset();
                    WhseReceiptLine_LT.SetCurrentKey("No.", "Source Type", "Source Subtype", "Source No.", "Source Line No.");
                    WhseReceiptLine_LT.SetRange("No.", WhseReceiptHeader_GT."No.");
                    WhseReceiptLine_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                    WhseReceiptLine_LT.SetRange("Source Subtype", 0);
                    WhseReceiptLine_LT.SetRange("Source No.", AdviceLine_LT."Document No.");
                    WhseReceiptLine_LT.SetRange("Source Line No.", AdviceLine_LT."Line No.");
                    WhseReceiptLine_LT.FindFirst();

                    WhsePostReceipt_LC.CreatePostedRcptLine(WhseReceiptLine_LT, PostedWhseReceiptHeader_LT, PostedWhseReceiptLine_LT,
                      TempTrackingSpecificationTemp_LTT);
                end;

            until AdviceLine_LT.Next() = 0;
            Window_L.Close();
            AdviceHeader_LT."Transf. posted to targ. loc." := true;
            AdviceHeader_LT.Modify();
        end else
            Error(NoQtyToShipInsertedErr);

        if IsCalledFromWhseRcptPosting_G then
            WhsePostReceipt_LC.PostUpdateWhseDocuments(WhseReceiptHeader_LT);

        if FinishAdviceAfterTransfer_L then
            FinishAdvice(AdviceHeader_LT, true);   //BEDAV DAN 22.11.16 2. Parameter ergänzt wg. Erstellung geb. Beleg inkl. der letzten Liefermenge

        AdviceHeader_LT.LockTable(); //BEDAV FD 21.03.16
        if AdviceHeader_LT.Get(AdviceHeader_LT."No.") then begin//BEDAV FD 21.03.16
            if AdviceHeader_LT."No." <> '' then begin
                AdviceHeader_LT."Shipping No. Series" := '';
                AdviceHeader_LT."Shipping No." := '';
                AdviceHeader_LT.Modify();
            end;
        end; //BEDAV FD 21.03.16
    end;

    procedure CreateItemJnlLineTransfer(AdviceHeader_PT: Record "BET FN Advice Header"; AdviceLine_PT: Record "BET FN Advice Line"; var ItemJnlIne_PT: Record "Item Journal Line"; DocumentNo_P: Code[20])
    var
        Location_LT: Record Location;
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        Clear(ItemJnlIne_PT);
        ItemJnlIne_PT.Reset();

        ItemJnlIne_PT.Init();
        ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::Transfer);

        if IsCalledFromWhseRcptPosting_G then
            ItemJnlIne_PT.Validate("Posting Date", WhseReceiptHeader_GT."Posting Date")
        else
            ItemJnlIne_PT.Validate("Posting Date", WorkDate());

        ItemJnlIne_PT.Validate("Document No.", DocumentNo_P);
        ItemJnlIne_PT.Validate("Item No.", AdviceLine_PT."Item No.");
        ItemJnlIne_PT.Validate("Unit of Measure Code", AdviceLine_PT."Unit of Measure Code");

        ItemJnlIne_PT.Validate("Location Code", AdviceLine_PT."Location Code");
        ItemJnlIne_PT.Validate("New Location Code", AdviceHeader_PT."Target Location Code");

        // Buchung des Lagerplatzpostens erfolgt durch WE-Buchung und nicht durch COD22
        Location_LT.Get(ItemJnlIne_PT."New Location Code");
        if Location_LT."Bin Mandatory" then begin
            Location_LT.TestField("Receipt Bin Code");
            ItemJnlIne_PT.Validate("New Bin Code", Location_LT."Receipt Bin Code");
        end;

        ItemJnlIne_PT.Validate("Variant Code", AdviceLine_PT."Variant Code");
        ItemJnlIne_PT.Validate(Quantity, AdviceLine_PT."Qty. to Receive Total");

        ItemJnlIne_PT."Document Line No." := AdviceLine_PT."Line No.";

        ItemJnlIne_PT.TestField("Location Code");
        ItemJnlIne_PT.TestField("New Location Code");

        FashionSetup_LT.Get();
        ItemJnlIne_PT."Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Group Tr.";

        if AdviceLine_PT."Dimension Set ID" <> 0 then begin
            ItemJnlIne_PT."Dimension Set ID" := AdviceLine_PT."Dimension Set ID";
            ItemJnlIne_PT."Shortcut Dimension 1 Code" := AdviceLine_PT."Shortcut Dimension 1 Code";
            ItemJnlIne_PT."Shortcut Dimension 2 Code" := AdviceLine_PT."Shortcut Dimension 2 Code";
        end;

        OnAfterCreateItemJnlLineTransfer(ItemJnlIne_PT, AdviceLine_PT);
    end;

    procedure CreateItemJnlLineTransferQM(AdviceHeader_PT: Record "BET FN Advice Header"; AdviceLine_PT: Record "BET FN Advice Line"; var ItemJnlIne_PT: Record "Item Journal Line"; DocumentNo_P: Code[20])
    var
        Location_LT: Record Location;
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        AdviceHeader_PT.TestField("Target Location Code");
        Location_LT.Get(AdviceHeader_PT."Target Location Code");
        Location_LT.TestField("BET FN Advice Location QM");

        Clear(ItemJnlIne_PT);
        ItemJnlIne_PT.Reset();

        ItemJnlIne_PT.Init();
        ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::Transfer);
        if IsCalledFromWhseRcptPosting_G then
            ItemJnlIne_PT.Validate("Posting Date", WhseReceiptHeader_GT."Posting Date")
        else
            ItemJnlIne_PT.Validate("Posting Date", WorkDate());
        ItemJnlIne_PT.Validate("Document No.", DocumentNo_P);
        ItemJnlIne_PT.Validate("Item No.", AdviceLine_PT."Item No.");

        ItemJnlIne_PT.Validate("Location Code", AdviceHeader_PT."Target Location Code");

        // Buchung des Lagerplatzpostens erfolgt durch WE-Buchung und nicht durch COD22
        Location_LT.Get(ItemJnlIne_PT."Location Code");
        if Location_LT."Bin Mandatory" then begin
            Location_LT.TestField("Receipt Bin Code");
            ItemJnlIne_PT.Validate("Bin Code", Location_LT."Receipt Bin Code");
        end;

        ItemJnlIne_PT.Validate("New Location Code", Location_LT."BET FN Advice Location QM");

        // Buchung des Lagerplatzpostens erfolgt durch WE-Buchung und nicht durch COD22
        Location_LT.Get(ItemJnlIne_PT."New Location Code");
        if Location_LT."Bin Mandatory" then begin
            Location_LT.TestField("Receipt Bin Code");
            ItemJnlIne_PT.Validate("New Bin Code", Location_LT."Receipt Bin Code");
        end;

        ItemJnlIne_PT.Validate("Variant Code", AdviceLine_PT."Variant Code");
        ItemJnlIne_PT.Validate(Quantity, AdviceLine_PT."Qty.to Receive Part QM");

        ItemJnlIne_PT."Document Line No." := AdviceLine_PT."Line No.";

        FashionSetup_LT.Get();
        ItemJnlIne_PT."Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Group Tr.";

        ItemJnlIne_PT.TestField("Location Code");
        ItemJnlIne_PT.TestField("New Location Code");

        if AdviceLine_PT."Dimension Set ID" <> 0 then begin
            ItemJnlIne_PT."Dimension Set ID" := AdviceLine_PT."Dimension Set ID";
            ItemJnlIne_PT."Shortcut Dimension 1 Code" := AdviceLine_PT."Shortcut Dimension 1 Code";
            ItemJnlIne_PT."Shortcut Dimension 2 Code" := AdviceLine_PT."Shortcut Dimension 2 Code";
        end;

        OnAfterCreateItemJnlLineTransferQM(ItemJnlIne_PT, AdviceLine_PT);
    end;

    // Ende Avis buchen (UA)
    // Start Avis buchen (Differenzen)

    procedure PostNegAdj(AdviceHeader_PT: Record "BET FN Advice Header"; SkipCheckQtyToReceive_P: Boolean)
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        ItemJnlLine_LT: Record "Item Journal Line";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        QtyToReduce_L: Decimal;
        CheckMissingQtyOrdersInTransitTxt: Label 'Check missing qty. orders in transit';
        QtyToShipNotZeroErr: Label 'Advice not complete posted. Quantity to ship is not zero.';
    begin
        // -->Fehlmengen als Abgang buchen

        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", AdviceHeader_PT."No.");
        AdviceLine_LT.SetFilter("Qty. to Receive Total", '<>%1', 0);
        //BEDAV DAN 22.11.16 wenn Finish-Haken gesetzt ist, muss keine Prüfung auf Qty. to Receive Total erfolgen
        //Feld wird wg. passender Werte im gebuchten Beleg bei Abschluss nicht zurückgesetzt
        if not AdviceLine_LT.IsEmpty() and not SkipCheckQtyToReceive_P then
            //if not AdviceLine_LT.IsEmpty() then
            Error(QtyToShipNotZeroErr);

        AdviceLine_LT.SetRange("Qty. to Receive Total");
        AdviceLine_LT.LockTable();
        if AdviceLine_LT.Find('-') then begin
            Dialog_LC.OpenDialog(AdviceLine_LT.Count(), CheckMissingQtyOrdersInTransitTxt);
            repeat
                Dialog_LC.UpdateDialog(10);
                QtyToReduce_L := AdviceLine_LT.Quantity - AdviceLine_LT."Quantity Received Total";

                //Abgang der Fehlmengen buchen
                if QtyToReduce_L > 0 then begin
                    AdviceLine_LT."Missing Qty. in Adv.Finished" := QtyToReduce_L;
                    AdviceLine_LT.Modify();

                    AdviceLine_LT.TestField("Gen. Bus. Posting Group");
                    AdviceLine_LT.TestField("Reason Code");
                    Clear(ItemJnlLine_LT);
                    CreateItemJnlLineNegAdj(AdviceLine_LT,
                                            ItemJnlLine_LT,
                                            AdviceLine_LT."Reason Code",
                                            QtyToReduce_L,
                                            AdviceLine_LT."Gen. Bus. Posting Group",
                                            AdviceHeader_PT."Shipping No.");


                    Clear(ItemJnlPostLine_LC);
                    ItemJnlPostLine_LC.Run(ItemJnlLine_LT);
                end;
            until AdviceLine_LT.Next() = 0;
            Dialog_LC.CloseDialog();
        end;
    end;

    procedure CreateItemJnlLinePosAdj(AdviceLine_PT: Record "BET FN Advice Line"; var ItemJnlIne_PT: Record "Item Journal Line"; ReasonCode_P: Code[10]; UnitCostLCY_P: Decimal; Quantity_P: Decimal; GenBusPostingGroup_P: Code[20]; DocumentNo_P: Code[20])
    var
        GLSetup_LT: Record "General Ledger Setup";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        QuantityNegativeErr: Label 'Quantity is negative.';
    begin
        FashionSetup_LT.Get();

        Clear(ItemJnlIne_PT);
        ItemJnlIne_PT.Reset();

        ItemJnlIne_PT.Init();

        case FashionSetup_LT."Advice Qty.Diff.Type" of
            FashionSetup_LT."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::"Positive Adjmt.");
            FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::Purchase);
        end;

        if IsCalledFromWhseRcptPosting_G then
            ItemJnlIne_PT.Validate("Posting Date", WhseReceiptHeader_GT."Posting Date")
        else
            ItemJnlIne_PT.Validate("Posting Date", WorkDate());

        ItemJnlIne_PT.Validate("Document No.", DocumentNo_P);
        ItemJnlIne_PT.Validate("Item No.", AdviceLine_PT."Item No.");
        ItemJnlIne_PT.Validate("Unit of Measure Code", AdviceLine_PT."Unit of Measure Code");

        if GenBusPostingGroup_P <> '' then
            ItemJnlIne_PT.Validate("Gen. Bus. Posting Group", GenBusPostingGroup_P);

        ItemJnlIne_PT.Validate("Location Code", AdviceLine_PT."Location Code");
        ItemJnlIne_PT.Validate("Variant Code", AdviceLine_PT."Variant Code");
        ItemJnlIne_PT.Validate("Unit Cost", UnitCostLCY_P);
        ItemJnlIne_PT.Validate(Quantity, Quantity_P);

        case FashionSetup_LT."Advice Qty.Diff.Type" of
            //Analog Buchblatt (im Buchblatt wird mit Curr
            FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                begin
                    GLSetup_LT.Get();
                    ItemJnlIne_PT."Unit Amount" :=
                      Round(
                        (ItemJnlIne_PT."Unit Cost" - ItemJnlIne_PT."Overhead Rate" * ItemJnlIne_PT."Qty. per Unit of Measure") / (1 + ItemJnlIne_PT."Indirect Cost %" / 100),
                        GLSetup_LT."Unit-Amount Rounding Precision");

                    ItemJnlIne_PT.Amount := Round(ItemJnlIne_PT.Quantity * ItemJnlIne_PT."Unit Amount");
                    //STATT ItemJnlIne_PT.RecalculateUnitAmount;
                end;
        end;

        ItemJnlIne_PT."Reason Code" := ReasonCode_P;
        ItemJnlIne_PT."Document Line No." := AdviceLine_PT."Line No.";
        ItemJnlIne_PT."BET FN EAN Code" := AdviceLine_PT."EAN-Code";
        ItemJnlIne_PT."BET FN Receipt Correction" := true;
        ItemJnlIne_PT."BET FN Origin Purchase Ord No" := AdviceLine_PT."Origin Order No.";
        ItemJnlIne_PT.TestField("Location Code");

        if AdviceLine_PT."Dimension Set ID" <> 0 then begin
            ItemJnlIne_PT."Dimension Set ID" := AdviceLine_PT."Dimension Set ID";
            ItemJnlIne_PT."Shortcut Dimension 1 Code" := AdviceLine_PT."Shortcut Dimension 1 Code";
            ItemJnlIne_PT."Shortcut Dimension 2 Code" := AdviceLine_PT."Shortcut Dimension 2 Code";
        end;

        if ItemJnlIne_PT.Quantity < 0 then
            Error(QuantityNegativeErr);

        OnAfterCreateItemJnlLinePosAdj(ItemJnlIne_PT, AdviceLine_PT);
    end;

    procedure CreateItemJnlLineNegAdj(AdviceLine_PT: Record "BET FN Advice Line"; var ItemJnlIne_PT: Record "Item Journal Line"; ReasonCode_P: Code[10]; Quantity_P: Decimal; GenBusPostingGroup_P: Code[20]; DocumentNo_P: Code[20])
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        QuantityPositiveErr: Label 'Quantity is positive.';
        QuantityNegativeErr: Label 'Quantity is negative.';
    begin
        FashionSetup_LT.Get();

        Clear(ItemJnlIne_PT);
        ItemJnlIne_PT.Reset();

        ItemJnlIne_PT.Init();

        case FashionSetup_LT."Advice Qty.Diff.Type" of
            FashionSetup_LT."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::"Negative Adjmt.");
            FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::Purchase);
        end;

        if IsCalledFromWhseRcptPosting_G then
            ItemJnlIne_PT.Validate("Posting Date", WhseReceiptHeader_GT."Posting Date")
        else
            ItemJnlIne_PT.Validate("Posting Date", WorkDate());

        ItemJnlIne_PT.Validate("Document No.", DocumentNo_P);
        ItemJnlIne_PT.Validate("Item No.", AdviceLine_PT."Item No.");
        ItemJnlIne_PT.Validate("Unit of Measure Code", AdviceLine_PT."Unit of Measure Code");

        if GenBusPostingGroup_P <> '' then
            ItemJnlIne_PT.Validate("Gen. Bus. Posting Group", GenBusPostingGroup_P);

        ItemJnlIne_PT.Validate("Location Code", AdviceLine_PT."Location Code");
        ItemJnlIne_PT.Validate("Variant Code", AdviceLine_PT."Variant Code");

        case FashionSetup_LT."Advice Qty.Diff.Type" of
            FashionSetup_LT."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                ItemJnlIne_PT.Validate(Quantity, Quantity_P);
            FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                ItemJnlIne_PT.Validate(Quantity, Quantity_P * -1);
        end;

        ItemJnlIne_PT."Reason Code" := ReasonCode_P;
        ItemJnlIne_PT."Document Line No." := AdviceLine_PT."Line No.";
        ItemJnlIne_PT."BET FN EAN Code" := AdviceLine_PT."EAN-Code";

        if AdviceLine_PT."Dimension Set ID" <> 0 then begin
            ItemJnlIne_PT."Dimension Set ID" := AdviceLine_PT."Dimension Set ID";
            ItemJnlIne_PT."Shortcut Dimension 1 Code" := AdviceLine_PT."Shortcut Dimension 1 Code";
            ItemJnlIne_PT."Shortcut Dimension 2 Code" := AdviceLine_PT."Shortcut Dimension 2 Code";
        end;


        ItemJnlIne_PT."BET FN Receipt Correction" := true;
        ItemJnlIne_PT."BET FN Origin Purchase Ord No" := AdviceLine_PT."Origin Order No.";
        ItemJnlIne_PT.TestField("Location Code");

        case FashionSetup_LT."Advice Qty.Diff.Type" of
            FashionSetup_LT."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                begin
                    if ItemJnlIne_PT.Quantity < 0 then
                        Error(QuantityNegativeErr);
                end;
            FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                begin
                    if ItemJnlIne_PT.Quantity > 0 then
                        Error(QuantityPositiveErr);
                end;
        end;

        OnAfterCreateItemJnlLineNegAdj(ItemJnlIne_PT, AdviceLine_PT);
    end;

    // Ende Avis buchen (Differenzen)
    // Start Storno Lieferung

    procedure UndoReceiptFromAdvice(AdviceHeader_PT: Record "BET FN Advice Header")
    var
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
        IsHandled: Boolean;
        CancelAdviceQst: Label 'Would you like to cancel the completed Advice\Continue?';
        CancelledByUserErr: Label 'Cancelled by User.';
    begin
        IsHandled := false;
        OnBeforeUndoReceiptFromAdvice(AdviceHeader_PT, IsHandled);
        if IsHandled then
            exit;

        //Storno Avis nur über AVIS
        if not Confirm(CancelAdviceQst) then
            Error(CancelledByUserErr);

        TempPurchRcptHeader_LTT.Reset();
        TempPurchRcptHeader_LTT.DeleteAll();

        //Geb. WE sammeln, welche betroffen sind.
        PostedWhseReceiptHeader_LT.Reset();
        PostedWhseReceiptHeader_LT.SetRange("BET FN Advice Created", true);
        PostedWhseReceiptHeader_LT.SetRange("BET FN Advice No", AdviceHeader_PT."No.");
        PostedWhseReceiptHeader_LT.FindSet(true, false);
        repeat
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_LT."No.");
            PostedWhseReceiptLine_LT.FindSet();
            repeat
                if not TempPurchRcptHeader_LTT.Get(PostedWhseReceiptLine_LT."Posted Source No.") then begin
                    TempPurchRcptHeader_LTT.Init();
                    TempPurchRcptHeader_LTT."No." := PostedWhseReceiptLine_LT."Posted Source No.";
                    TempPurchRcptHeader_LTT.Insert();
                end;
            until PostedWhseReceiptLine_LT.Next() = 0;
            PostedWhseReceiptHeader_LT."BET FN Canceled" := true;
            PostedWhseReceiptHeader_LT.Modify();                                                //Geb. WE als storniert kennzeichnen
        until PostedWhseReceiptHeader_LT.Next() = 0;

        CancelAdvice(AdviceHeader_PT."No.");

        //Lieferung stornieren
        TempPurchRcptHeader_LTT.Reset();
        TempPurchRcptHeader_LTT.FindSet();
        repeat
            PurchRcptHeader_LT.Get(TempPurchRcptHeader_LTT."No.");
            UndoCompleteReceipt(PurchRcptHeader_LT);
        until TempPurchRcptHeader_LTT.Next() = 0;

        OnAfterUndoReceiptFromAdvice(AdviceHeader_PT);
    end;

    local procedure UndoCompleteReceipt(var PurchRcptHeader_PT: Record "Purch. Rcpt. Header")
    var
        UserSetup_LT: Record "User Setup";
        PurchRcptLine2_LT: Record "Purch. Rcpt. Line";
        UndoPurchaseReceiptLine_LC: Codeunit "Undo Purchase Receipt Line";
        NothingToUndoMsg: Label 'Es gibt nichts zu stornieren.';
    begin
        UserSetup_LT.Reset();
        UserSetup_LT.Get(UserId());

        PurchRcptLine2_LT.Reset();
        PurchRcptLine2_LT.SetRange("Document No.", PurchRcptHeader_PT."No.");
        PurchRcptLine2_LT.SetRange(Correction, false);
        PurchRcptLine2_LT.SetFilter(Quantity, '<>%1', 0);
        if not PurchRcptLine2_LT.IsEmpty() then begin
            UndoPurchaseReceiptLine_LC.Run(PurchRcptLine2_LT);
        end else
            Message(NothingToUndoMsg);
    end;

    procedure CancelAdvice(AdviceNo_P: Code[20])
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        AdviceLine_LT: Record "BET FN Advice Line";
    begin
        if AdviceHeader_LT.Get(AdviceNo_P) then begin
            AdviceHeader_LT.TestField(Status, AdviceHeader_LT.Status::Created);

            if not AdviceHeader_LT.Canceled then begin
                AdviceHeader_LT.Canceled := true;
                AdviceHeader_LT."Cancel Date" := WorkDate();
                AdviceHeader_LT."Canceled by" := UserId();
                AdviceHeader_LT.Modify();

                DeleteWhseRequest(AdviceHeader_LT);

                AdviceLine_LT.Reset();
                AdviceLine_LT.SetRange("Document No.", AdviceHeader_LT."No.");
                if AdviceLine_LT.FindSet(true, false) then begin
                    repeat
                        AdviceLine_LT.Canceled := true;
                        AdviceLine_LT."Canceled Qty." := AdviceLine_LT.Quantity;
                        AdviceLine_LT.Quantity := 0;
                        AdviceLine_LT."Outstanding Quantity" := 0;
                        //BEDAV FD 01.02.17...
                        AdviceLine_LT."Quantity (Base)" := 0;
                        AdviceLine_LT."Outstanding Quantity (Base)" := 0;
                        //...BEDAV FD 01.02.17

                        OnBeforeModifyAdviceLine(AdviceLine_LT);
                        AdviceLine_LT.Modify();
                    until AdviceLine_LT.Next() = 0;
                end;
            end;
        end;

        OnAfterCancelAdvice(AdviceLine_LT);
    end;

    procedure DeleteWhseRequest(AdviceHeader_PT: Record "BET FN Advice Header")
    var
        WhseRequest_LT: Record "Warehouse Request";
    begin
        WhseRequest_LT.Reset();
        if WhseRequest_LT.Get(WhseRequest_LT.Type::Inbound,
                              AdviceHeader_PT."Target Location Code",
                              Database::"BET FN Advice Line",
                              0,
                              AdviceHeader_PT."No.")
        then
            WhseRequest_LT.Delete(true);
    end;

    // Ende Storno Lieferung

    procedure CreatePostedDocument(AdviceHeader_PT: Record "BET FN Advice Header"; Finish_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PostedAdviceHeader_LT: Record "BET FN Posted Advice Header";
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
        AdviceLine_LT: Record "BET FN Advice Line";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Posted Advice Nos.");

        PostedAdviceHeader_LT.Init();
        PostedAdviceHeader_LT.TransferFields(AdviceHeader_PT);
        PostedAdviceHeader_LT."No. Series" := AdviceHeader_PT."Shipping No. Series";
        PostedAdviceHeader_LT.TestField("No. Series");

        PostedAdviceHeader_LT."No." := AdviceHeader_PT."Shipping No.";
        PostedAdviceHeader_LT.TestField("No.");

        PostedAdviceHeader_LT."Source Advice No." := AdviceHeader_PT."No.";
        PostedAdviceHeader_LT."Creation Date" := WorkDate();
        PostedAdviceHeader_LT."Created by User" := UserId();
        PostedAdviceHeader_LT.Insert();

        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", AdviceHeader_PT."No.");
        if AdviceLine_LT.Find('-') then begin
            repeat
                PostedAdviceLine_LT.Init();
                PostedAdviceLine_LT.TransferFields(AdviceLine_LT);
                PostedAdviceLine_LT."Document No." := PostedAdviceHeader_LT."No.";

                //BEDAV DAN 22.11.16 Immer die Liefermenge schreiben, damit auch bei Buchen + Abschließen die Liefermengen im geb. Beleg vorhanden sind
                PostedAdviceLine_LT."Quantity Received" := AdviceLine_LT."Qty. to Receive Total";
                PostedAdviceLine_LT."Quantity (Base)" := AdviceLine_LT."Qty. to Receive (Base)";  // beterna CLI 25.10.2018 - Ticket #1191
                PostedAdviceLine_LT.Finished := Finish_P;
                PostedAdviceLine_LT.Insert();
            until AdviceLine_LT.Next() = 0;
        end;

        if Finish_P then begin
            PostedAdviceHeader_LT.Finished := Finish_P;
            PostedAdviceHeader_LT."Finished from User" := UserId();
            PostedAdviceHeader_LT."Finished at Date" := WorkDate();
            PostedAdviceHeader_LT."Finished at Time" := Time();
            PostedAdviceHeader_LT."Posting Date" := PostedAdviceHeader_LT."Finished at Date"; //Für NAVIGATE
            PostedAdviceHeader_LT.Modify();

            //BEDAV DAN 22.11.16 Verschoben in FinishAdvice
            /*
              AdviceLine_LT.DeleteAll();
              AdviceHeader_PT.Delete();
            */
        end;

        //Ext.Dokumente kopieren
        Clear(FashionDocumentMgt_LC);
        FashionDocumentMgt_LC.CopyFashionDocuments(Database::"BET FN Advice Header",
                                                   AdviceHeader_PT."No.",
                                                   '',
                                                   '',
                                                   '',
                                                   Database::"BET FN Posted Advice Header",
                                                   PostedAdviceHeader_LT."No.",
                                                   '',
                                                   '',
                                                   '',
                                                   false,
                                                   true);

    end;

    procedure FinishAdvice(var AdviceHeader_PT: Record "BET FN Advice Header"; SkipCheckQtyToReceive_P: Boolean)
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        UserSetup_LT: Record "User Setup";
        WhseRequest_LT: Record "Warehouse Request";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        RecordRef_LRR: RecordRef;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeFinishAdvice(AdviceHeader_PT, SkipCheckQtyToReceive_P, IsHandled);
        if IsHandled then
            exit;

        //Avis abschließen -->Fehlmengen werden als Abgang mit Ursachencode gebucht
        //Avis in Geb. Avis schreiben

        UserSetup_LT.Reset();
        UserSetup_LT.Get(UserId());

        AdviceHeader_PT.CalcFields("Qty. Outstanding");
        if AdviceHeader_PT."Qty. Outstanding" <> 0 then
            UserSetup_LT.TestField("BET FN Finish Advice", true);

        AdviceHeader_PT.Finished := true;

        if AdviceHeader_PT."Shipping No." = '' then begin
            FashionSetup_LT.Get();
            FashionSetup_LT.TestField("Posted Advice Nos.");
            AdviceHeader_PT."Shipping No. Series" := FashionSetup_LT."Posted Advice Nos.";
            AdviceHeader_PT."Shipping No." := NoSeriesManagement_LC.GetNextNo(AdviceHeader_PT."Shipping No. Series", WorkDate(), true);
        end;

        AdviceHeader_PT.Modify();

        if WhseRequest_LT.Get(WhseRequest_LT.Type::Inbound, AdviceHeader_PT."Target Location Code", Database::"BET FN Advice Line", 0,
           AdviceHeader_PT."No.") then begin
            WhseRequest_LT."Completely Handled" := true;
            WhseRequest_LT.Modify();
        end;

        PostNegAdj(AdviceHeader_PT, SkipCheckQtyToReceive_P);   //2. Parameter ergänzt
        CreatePostedDocument(AdviceHeader_PT, true);

        //BEDAV DAN 22.11.16 Verschoben aus CreatePostedDocument + Ext. Dokumente löschen zugefügt
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", AdviceHeader_PT."No.");
        if not AdviceLine_LT.IsEmpty() then
            AdviceLine_LT.DeleteAll();
        RecordRef_LRR.GetTable(AdviceHeader_PT);
        FashionDocumentMgt_LC.RemoveDocumentsforRec(RecordRef_LRR, false);
        AdviceHeader_PT.Delete();

        OnAfterFinishAdvice(AdviceHeader_PT);
    end;

    procedure CreateWhsReceiptFromAdviceOrder(AdviceHeader_PT: Record "BET FN Advice Header"; AskConfirm_P: Boolean)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WhseRqst_LT: Record "Warehouse Request";
        GetSourceAdvices_LR: Report "BET FN Get Source Advices";
        WhseReceiptCreated_L: Boolean;
        CreateWhseRecQst: Label 'Would you like to create a whs. receipt for advice %1?', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by user.';
    begin
        if AskConfirm_P then begin
            if not Confirm(StrSubstNo(CreateWhseRecQst, AdviceHeader_PT."No.")) then
                Error(CancelledByUserErr);
        end;

        FindWarehouseRequestForAdvice_FN(WhseRqst_LT, AdviceHeader_PT);

        if WhseRqst_LT.IsEmpty() then
            WhseReceiptCreated_L := false;

        Clear(GetSourceAdvices_LR);
        GetSourceAdvices_LR.UseRequestPage(false);
        GetSourceAdvices_LR.SetTableView(WhseRqst_LT);
        GetSourceAdvices_LR.SetHideDialog(true);
        GetSourceAdvices_LR.RunModal();
        WhseReceiptCreated_L := true;

        if AskConfirm_P then begin
            GetSourceAdvices_LR.ShowReceiptDialog();
            if WhseReceiptCreated_L then begin
                GetSourceAdvices_LR.GetLastReceiptHeader(WarehouseReceiptHeader_LT);
                Page.Run(Page::"Warehouse Receipt", WarehouseReceiptHeader_LT);
            end;
        end;
    end;

    procedure GetUnitCostLCY(Orderno_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Decimal
    var
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        ValueEntry_LT: Record "Value Entry";
        ItemVariant_LT: Record "Item Variant";
        UnitCostLCY_L: Decimal;
        NoPurchasePriceFoundErr: Label 'No purchase price found for item %1, colour %2, size run %3, size %4 order %5 %6.', Comment = '%1, %2, %3, %4, %5, %6';
    begin
        //BEDAV FD 15.03.16 Umstellung von Einzelattributen auf Variante
        ItemVariant_LT.Get(ItemNo_P, VariantCode_P); //BEDAV FD 15.03.16

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", Type, "No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Document No.", Orderno_P);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", ItemNo_P);
        PurchaseLine_LT.SetRange("Variant Code", VariantCode_P);
        PurchaseLine_LT.SetFilter("Quantity Received", '>%1', 0);
        if PurchaseLine_LT.Find('-') then begin
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetCurrentKey("Order No.", "Order Line No.");
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.SetFilter(Quantity, '>%1', 0);// beterna SFI 21.08.18
            if PurchRcptLine_LT.FindFirst() then begin
                ValueEntry_LT.Reset();
                ValueEntry_LT.SetCurrentKey("Item Ledger Entry No.", "Entry Type");
                ValueEntry_LT.SetRange("Item Ledger Entry No.", PurchRcptLine_LT."Item Rcpt. Entry No.");
                ValueEntry_LT.SetRange("Entry Type", ValueEntry_LT."Entry Type"::"Direct Cost");  //keine zusätzlichen Kosten etc.!
                ValueEntry_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)");
                UnitCostLCY_L := ((ValueEntry_LT."Cost Amount (Actual)" + ValueEntry_LT."Cost Amount (Expected)") / PurchRcptLine_LT.Quantity);
                if UnitCostLCY_L = 0 then
                    Error(NoPurchasePriceFoundErr, ItemNo_P, ItemVariant_LT."BET FN Colour", ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size", ItemVariant_LT.Code, Orderno_P);
            end else begin
                UnitCostLCY_L := PurchaseLine_LT."BET FN Amount LCY" / PurchaseLine_LT.Quantity;
            end;

            exit(UnitCostLCY_L);
        end else begin
            Error(NoPurchasePriceFoundErr, ItemNo_P, ItemVariant_LT."BET FN Colour", ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size", ItemVariant_LT.Code, Orderno_P);
        end;
        exit(UnitCostLCY_L);
    end;

    procedure FinishAdviceAfterPostingWhsReceipt(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        AdviceHeader_LT: Record "BET FN Advice Header";
        PostedAdvPerPostedWhsRecNo_LQ: Query "BET FN Pstd Advc Whse Rcpt No";
    begin
        if PostedWhseReceiptHeader_PT."BET FN Create Advice" then
            exit;

        FashionSetup_LT.Get();
        if not FashionSetup_LT."Finish Advice automatically" then
            exit;

        Clear(PostedAdvPerPostedWhsRecNo_LQ);
        PostedAdvPerPostedWhsRecNo_LQ.SetFilter(PostedWhsRecNo_Filter, PostedWhseReceiptHeader_PT."No.");
        PostedAdvPerPostedWhsRecNo_LQ.SetFilter(PostedWhsRecSourceType_Filter, Format(Database::"BET FN Advice Line"));
        PostedAdvPerPostedWhsRecNo_LQ.Open();
        while PostedAdvPerPostedWhsRecNo_LQ.Read() do begin
            if AdviceHeader_LT.Get(PostedAdvPerPostedWhsRecNo_LQ.Source_No) then begin
                AdviceHeader_LT.CalcFields("Qty. Outstanding");
                if AdviceHeader_LT."Qty. Outstanding" = 0 then
                    FinishAdvice(AdviceHeader_LT, false);    //BEDAV DAN 22.11.16 2. Parameter ergänzt
            end;
        end;
        PostedAdvPerPostedWhsRecNo_LQ.Close();
    end;

    procedure UpdateOrderTypeAdvHeader(var AdvHeader_PT: Record "BET FN Advice Header")
    var
        AdvLine_LT: Record "BET FN Advice Line";
        TempOrderType_LTT: Record "BET FN Order Type" temporary;
    begin
        AdvHeader_PT."Order Type (variable)" := '';

        AdvLine_LT.Reset();
        AdvLine_LT.SetRange("Document No.", AdvHeader_PT."No.");
        if AdvLine_LT.Find('-') then begin
            repeat
                if not TempOrderType_LTT.Get(TempOrderType_LTT.Type::Purchase, AdvLine_LT."Order Type (variable)") then begin
                    TempOrderType_LTT.Init();
                    TempOrderType_LTT.Type := TempOrderType_LTT.Type::Purchase;
                    TempOrderType_LTT.Code := AdvLine_LT."Order Type (variable)";
                    TempOrderType_LTT.Insert();

                    if AdvHeader_PT."Order Type (variable)" = '' then
                        AdvHeader_PT."Order Type (variable)" := AdvLine_LT."Order Type (variable)"
                    else
                        // beterna USC 06.04.2017 (#895)..
                        if StrLen(AdvHeader_PT."Order Type (variable)" + ' ; ' + AdvLine_LT."Order Type (variable)")
                          <= MaxStrLen(AdvHeader_PT."Order Type (variable)")
                        then
                            // ..beterna USC 06.04.2017 (#895)
                            AdvHeader_PT."Order Type (variable)" := AdvHeader_PT."Order Type (variable)" +
                                                        ' ; ' + AdvLine_LT."Order Type (variable)";

                end;
            until AdvLine_LT.Next() = 0;
        end;
        AdvHeader_PT.Modify();
    end;

    procedure Navigate(PostingDate_P: Date; DocumentNo_P: Code[20])
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc(PostingDate_P, DocumentNo_P);
        NavigateForm.Run();
    end;

    procedure CheckIfDeleteOrderLine(PurchLine_PT: Record "Purchase Line")
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        AdviceLineExistsErr: Label 'Min. one adviceline existing (advice: %1 Adviceline: %2)', Comment = '%1, %2';
    begin
        // Check if advice line exists
        if PurchLine_PT."Document Type" <> PurchLine_PT."Document Type"::Order then
            exit;

        if PurchLine_PT.Type <> PurchLine_PT.Type::Item then
            exit;

        AdviceLine_LT.Reset();
        AdviceLine_LT.SetCurrentKey("Source No.", "Source Line No.");
        AdviceLine_LT.SetRange("Source No.", PurchLine_PT."Document No.");
        AdviceLine_LT.SetRange("Source Line No.", PurchLine_PT."Line No.");
        if AdviceLine_LT.FindFirst() then
            Error(AdviceLineExistsErr, AdviceLine_LT."Document No.", AdviceLine_LT."Line No.");
    end;

    procedure SetWhseReceiptHeader(WhseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        WhseReceiptHeader_GT := WhseReceiptHeader_PT;
        IsCalledFromWhseRcptPosting_G := true;
    end;

    procedure UpdateStatisticTables(ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        ReceiptDifferences_LT: Record "BET FN Receipt Difference";
    begin
        if ItemLedgerEntry_PT."BET FN Receipt Correction" then begin
            ItemLedgerEntry_PT.TestField("BET FN Origin Purchase Ord No");

            ReceiptDifferences_LT.Reset();
            ReceiptDifferences_LT.Init();
            ReceiptDifferences_LT."Entry No." := 0; //Increment OnInsert
            ReceiptDifferences_LT."Posting Date" := ItemLedgerEntry_PT."Posting Date";
            ReceiptDifferences_LT.Validate("Order No.", ItemLedgerEntry_PT."BET FN Origin Purchase Ord No");
            ReceiptDifferences_LT."Item No." := ItemLedgerEntry_PT."Item No.";
            ReceiptDifferences_LT."Variant Code" := ItemLedgerEntry_PT."Variant Code";
            ReceiptDifferences_LT."Correction Quantity" := ItemLedgerEntry_PT.Quantity;
            ReceiptDifferences_LT."Entry Type" := ItemLedgerEntry_PT."Entry Type";
            ReceiptDifferences_LT."Source Item Ledg. Entry No." := ItemLedgerEntry_PT."Entry No.";

            OnBeforeInsertReceiptDifferences(ReceiptDifferences_LT, ItemLedgerEntry_PT);
            ReceiptDifferences_LT.Insert(true);
        end;
    end;

    procedure CheckIfUncanceledAdviceExists(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; var PostedWhseRcptLineFound_P: Boolean; DocLineNo_P: Integer)
    var
        ReceiptBelongsToAdviceErr: Label 'For Receipt %1 belongs to an Advice. Please use the Cancel function at Advice.', Comment = '%1';
    begin
        // Prüfen, ob nicht stornierte Avise existieren
        if PostedWhseRcptLineFound_P then
            if CheckUncanceledAdviceExists(PostedWhseReceiptLine_PT) then
                Error(ReceiptBelongsToAdviceErr, PurchRcptLine_PT."Document No.");
    end;

    local procedure CheckUncanceledAdviceExists(PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"): Boolean
    var
        AdviceLine_LT: Record "BET FN Advice Line";
    begin
        // Prüfen, ob unstornierte Aviszeile existiert
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Posted Whse. Receipt No.", PostedWhseReceiptLine_PT."No.");
        if not AdviceLine_LT.FindFirst() then
            exit(false);

        if not AdviceLine_LT.Canceled then
            exit(true);

        exit(false);
    end;

    procedure RunAdviceLinesLookup(SourceType_P: Integer; SourceSubType_P: Option; SourceNo_P: Code[20]; SourceLineNo_P: Integer; SourceSubLineNo_P: Integer)
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        AdviceLinesLookup_LP: Page "BET FN Advice Lines";
    begin
        case SourceType_P of
            Database::"BET FN Advice Line":
                begin
                    AdviceLine_LT.Reset();
                    AdviceLine_LT.SetRange("Document No.", SourceNo_P);
                    AdviceLine_LT.SetRange("Line No.", SourceLineNo_P);
                    AdviceLinesLookup_LP.SetTableView(AdviceLine_LT);
                    AdviceLinesLookup_LP.RunModal();
                end;
        end;
    end;

    /// <summary>
    /// Sets the "Create Advice" flag after location code validation on a warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseReceiptHeader_PT">The record that will be modified</param>
    procedure SetCreateAdviceFlagOnValidate(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var xWarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        if (WarehouseReceiptHeader."Location Code" <> xWarehouseReceiptHeader."Location Code")
            and (WarehouseReceiptHeader."Location Code" <> '') then
            SetCreateAdviceFlag(WarehouseReceiptHeader);
    end;

    /// <summary>
    /// Sets the "Create Advice" flag on a warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseReceiptHeader_PT">The record that will be modified</param>
    procedure SetCreateAdviceFlag(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        Location: Record Location;
    begin
        if WarehouseReceiptHeader."Location Code" = '' then
            exit;

        Location.Get(WarehouseReceiptHeader."Location Code");

        if Location."BET FN Advice Def Target Loc" = '' then
            WarehouseReceiptHeader."BET FN Create Advice" := false
        else
            WarehouseReceiptHeader."BET FN Create Advice" := true
    end;

    /// <summary>
    /// Creates a notification if the location is an advice location.
    /// </summary>
    /// <param name="WarehouseReceiptHeader_PT">The record that will be modified</param>
    procedure CreateNotificationIfAdviceLocAssigned(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        MyNotification: Notification;
        Location: Record Location;
        AdviceLocationMsg: Label 'A target advice location %1 is assigned to the location %2.', Comment = '%1 %2';
    begin
        if WarehouseReceiptHeader."BET FN Create Advice" = false then begin
            Location.Get(WarehouseReceiptHeader."Location Code");
            if Location."BET FN Advice Def Target Loc" <> '' then begin
                MyNotification.Message := StrSubstNo(AdviceLocationMsg, Location."BET FN Advice Def Target Loc", WarehouseReceiptHeader."Location Code");
                MyNotification.Send();
            end;
        end;
    end;

    local procedure FindWarehouseRequestForAdvice_FN(var WhseRqst_PT: Record "Warehouse Request"; AdviceHeader_PT: Record "BET FN Advice Header")
    begin
        AdviceHeader_PT.TestField(AdviceHeader_PT.Status, AdviceHeader_PT.Status::Created);
        WhseRqst_PT.SetRange(Type, WhseRqst_PT.Type::Inbound);
        WhseRqst_PT.SetRange("Source Type", Database::"BET FN Advice Line");
        WhseRqst_PT.SetRange("Source Subtype", 0);
        WhseRqst_PT.SetRange("Source No.", AdviceHeader_PT."No.");
        WhseRqst_PT.SetRange("Document Status", WhseRqst_PT."Document Status"::Released);
        GetRequireReceiveRqst_FN(WhseRqst_PT);

    end;

    local procedure GetRequireReceiveRqst_FN(var WhseRqst_PT: Record "Warehouse Request")
    var
        Location_LT: Record Location;
        LocationCode_L: Text;
    begin
        // beterna CLI 25.07.19 aus COD5751
        if WhseRqst_PT.FindSet() then begin
            repeat
                if Location_LT.RequireReceive(WhseRqst_PT."Location Code") then
                    LocationCode_L += WhseRqst_PT."Location Code" + '|';
            until WhseRqst_PT.Next() = 0;
            if LocationCode_L <> '' then begin
                LocationCode_L := CopyStr(LocationCode_L, 1, StrLen(LocationCode_L) - 1);
                if LocationCode_L[1] = '|' then
                    LocationCode_L := '''''' + LocationCode_L;
            end;
            WhseRqst_PT.SetFilter("Location Code", LocationCode_L);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPostedWhseReceiptHeader(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; AdviceHeader: Record "BET FN Advice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAdviceHeaderModify(var AdviceHeader: Record "BET FN Advice Header"; PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOrFindAdviceHeader(AdviceHeader: Record "BET FN Advice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAdviceLineModify(var AdviceLine: Record "BET FN Advice Line"; AdviceHeader: Record "BET FN Advice Header"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; FashionSetup: Record "BET FN Fashion Setup")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJnlLineTransfer(var ItemJnlLine: Record "Item Journal Line"; AdviceLine: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJnlLineTransferQM(var ItemJnlLine: Record "Item Journal Line"; AdviceLine: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJnlLineNegAdj(var ItemJnlLine: Record "Item Journal Line"; AdviceLine: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJnlLinePosAdj(var ItemJnlLine: Record "Item Journal Line"; AdviceLine: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUndoReceiptFromAdvice(AdviceHeader: Record "BET FN Advice Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUndoReceiptFromAdvice(AdviceHeader: Record "BET FN Advice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyAdviceLine(var AdviceLine: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCancelAdvice(AdviceLine: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishAdvice(AdviceHeader: Record "BET FN Advice Header"; SkipCheckQtyToReceive_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFinishAdvice(AdviceHeader: Record "BET FN Advice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertReceiptDifferences(var ReceiptDifferences: Record "BET FN Receipt Difference"; ItemLedgerEntry: Record "Item Ledger Entry")
    begin
    end;
}

