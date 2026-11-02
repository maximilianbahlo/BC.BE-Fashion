/// <summary>
/// [advice]
/// Modules: 
/// </summary>
codeunit 5079203 "BET FN Advice Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Header" = rmid,
        tabledata "BET FN Advice Line" = rmid,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Posted Advice Header" = im,
        tabledata "BET FN Posted Advice Line" = i,
        tabledata "BET FN Receipt Difference" = i,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Posted Whse. Receipt Header" = rm,
        tabledata "Posted Whse. Receipt Line" = r,
        tabledata "Purch. Rcpt. Header" = r,
        tabledata "Purch. Rcpt. Line" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r,
        tabledata "User Setup" = r,
        tabledata "Warehouse Receipt Header" = r,
        tabledata "Warehouse Receipt Line" = r,
        tabledata "Warehouse Request" = rmid;

    var
        WarehouseReceiptHeaderGlobal: Record "Warehouse Receipt Header";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        IsCalledFromWhseRcptPosting: Boolean;

    /// <summary>
    /// Create Advice from Posted Whse. Receipt
    /// </summary>
    /// <param name="PostedWhseRcptNo">Code[20].</param>
    procedure CreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo: Code[20])
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        BETFNAdviceLine: Record "BET FN Advice Line";
        Location: Record Location;
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        SkipDefaultFnTestFields: Boolean;
        LocationCodeEqualErr: Label 'Location Code and Advice Default Target Location Code are equal.';
    begin
        OnBeforeCreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo);
        PostedWhseReceiptHeader.Get(PostedWhseRcptNo);

        SkipDefaultFnTestFields := false;
        OnCreateAdvDocFromPostedWhseRcptTestfields(PostedWhseReceiptHeader, Location, SkipDefaultFnTestFields);
        if not SkipDefaultFnTestFields then begin
            PostedWhseReceiptHeader.TestField("BET FN Advice Created", false);
            PostedWhseReceiptHeader.TestField("BET FN Source Type", Database::"Purchase Line");

            Location.Get(PostedWhseReceiptHeader."Location Code");
            Location.TestField("BET FN Advice Def Target Loc");
            if Location."BET FN Advice Def Target Loc" = PostedWhseReceiptHeader."Location Code" then
                Error(LocationCodeEqualErr);
        end;

        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseRcptNo);
        if PostedWhseReceiptLine.Find('-') then begin
            Window_L.Open('@1@@@@@@@@@@@@@@@@@@@@');
            Count_L := PostedWhseReceiptLine.Count();
            repeat
                CreateOrFindAdviceHeader(BETFNAdviceHeader, BETFNAdviceLine, PostedWhseReceiptHeader, PostedWhseReceiptLine);
                CreateAdvLine(BETFNAdviceHeader, PostedWhseReceiptLine, BETFNAdviceLine);
                UpdateOrderTypeAdvHeader(BETFNAdviceHeader);
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until PostedWhseReceiptLine.Next() = 0;
        end;

        PostedWhseReceiptHeader."BET FN Advice Created" := true;
        PostedWhseReceiptHeader."BET FN Advice Created From" := BETFNHelpersGeneral.ReturnUserId();
        PostedWhseReceiptHeader."BET FN Advice Created Date" := WorkDate();
        PostedWhseReceiptHeader."BET FN Advice Created Time" := Time();
        PostedWhseReceiptHeader."BET FN Advice No" := BETFNAdviceHeader."No.";

        OnBeforeModifyPostedWhseReceiptHeader(PostedWhseReceiptHeader, BETFNAdviceHeader);
        PostedWhseReceiptHeader.Modify();
        OnAfterCreateAdvDocFromPostedWhseRcpt(PostedWhseRcptNo);
    end;

    /// <summary>
    /// Create or Find Advice Header
    /// </summary>
    /// <param name="BETFNAdviceHeader"></param>
    /// <param name="BETFNAdviceLine"></param>
    /// <param name="PostedWhseReceiptHeader"></param>
    /// <param name="PostedWhseReceiptLine"></param>
    local procedure CreateOrFindAdviceHeader(var BETFNAdviceHeader: Record "BET FN Advice Header"; var BETFNAdviceLine: Record "BET FN Advice Line"; PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        SkipDefaultFnTestFields: Boolean;
    begin
        PostedWhseReceiptLine.TestField("BET FN Order No");

        Location.Get(PostedWhseReceiptHeader."Location Code");
        SkipDefaultFnTestFields := false;
        OnCreateOrFindAdvHdrBeforeTestfields(PostedWhseReceiptHeader, PostedWhseReceiptLine, Location, SkipDefaultFnTestFields);
        if not SkipDefaultFnTestFields then
            Location.TestField("BET FN Advice Def Target Loc");

        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetCurrentKey("Posted Whs. Receipt No.");
        BETFNAdviceHeader.SetRange("Posted Whs. Receipt No.", PostedWhseReceiptHeader."No.");

        OnCreateAdviceHeaderOnBeforeFindAdvice(PostedWhseReceiptHeader, PostedWhseReceiptLine, BETFNAdviceHeader);

        if not BETFNAdviceHeader.FindFirst() then begin
            BETFNAdviceHeader.Init();
            BETFNAdviceHeader."No." := '';
            BETFNAdviceHeader.Insert(true);

            BETFNAdviceHeader."Location Code" := PostedWhseReceiptHeader."Location Code";
            BETFNAdviceHeader."Vendor Shipment No." := PostedWhseReceiptHeader."Vendor Shipment No.";
            BETFNAdviceHeader."Vendor Invoice No." := PostedWhseReceiptHeader."BET FN Vendor Invoice No";
            BETFNAdviceHeader."First Order No." := PostedWhseReceiptLine."BET FN Order No";
            if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, BETFNAdviceHeader."First Order No.") then
                BETFNAdviceHeader."Purchaser Code" := PurchaseHeader."Purchaser Code";

            BETFNAdviceHeader."Whse. Receipt No." := PostedWhseReceiptHeader."Whse. Receipt No.";
            BETFNAdviceHeader."Posted Whs. Receipt No." := PostedWhseReceiptHeader."No.";

            PostedWhseReceiptHeader.CalcFields("BET FN Name");
            BETFNAdviceHeader."Buy-from Vendor No." := PostedWhseReceiptHeader."BET FN Vendor No";
            BETFNAdviceHeader."Buy-from Vend. Name" := PostedWhseReceiptHeader."BET FN Name";

            BETFNAdviceHeader."Posting Date" := WorkDate();
            BETFNAdviceHeader."Expected Receipt Date" := PostedWhseReceiptHeader."BET FN Expected Receipt Date";
            BETFNAdviceHeader."Automatically created" := true;
            BETFNAdviceHeader."Target Location Code" := Location."BET FN Advice Def Target Loc";
            BETFNAdviceHeader."Currency Code" := PostedWhseReceiptHeader."BET FN Currency Code";

            BETFNAdviceHeader."Transport Reference" := PostedWhseReceiptHeader."BET FN Transport Reference";
            BETFNAdviceHeader."Est. Time of Departure ETD" := PostedWhseReceiptHeader."BET FN Estimated Time Of Dep";
            BETFNAdviceHeader."Port of Departure" := PostedWhseReceiptHeader."BET FN Port Of Departure";
            BETFNAdviceHeader."Port of Arrival" := PostedWhseReceiptHeader."BET FN Port Of Arrival";
            BETFNAdviceHeader."Estimated Time of Arrival ETA" := PostedWhseReceiptHeader."BET FN Estimated Time Of Arriv";
            BETFNAdviceHeader."Bill of Lading Number" := PostedWhseReceiptHeader."BET FN Bill of Lading No.";
            BETFNAdviceHeader."Container No." := PostedWhseReceiptHeader."BET FN Container No";
            BETFNAdviceHeader."No. of Boxes" := PostedWhseReceiptHeader."BET FN No Of Boxes";
            BETFNAdviceHeader."Type of shipment" := PostedWhseReceiptHeader."BET FN Type Of Shipment";
            BETFNAdviceHeader."Unit Volume" := PostedWhseReceiptHeader."BET FN Unit Volume";
            BETFNAdviceHeader.Weight := PostedWhseReceiptHeader."BET FN Weight";
            BETFNAdviceHeader."Customs Registration No." := PostedWhseReceiptHeader."BET FN Customers Regn No";
            BETFNAdviceHeader."Container Type 2" := PostedWhseReceiptHeader."BET FN Container Type 2";
            BETFNAdviceHeader."Transport Method" := PostedWhseReceiptHeader."BET FN Transport Method";

            OnBeforeAdviceHeaderModify(BETFNAdviceHeader, PostedWhseReceiptHeader);
            BETFNAdviceHeader.Modify();

            //Ext.Dokumente kopieren
            Clear(BETFNFashionDocumentMgt);
            BETFNFashionDocumentMgt.CopyDocumentsEx(Database::"Posted Whse. Receipt Header",
                PostedWhseReceiptHeader.SystemId,
                Database::"BET FN Advice Header",
                BETFNAdviceHeader.SystemId,
                false
            );
        end else begin
            BETFNAdviceLine.Reset();
            BETFNAdviceLine.SetRange("Document No.", BETFNAdviceHeader."No.");
            BETFNAdviceLine.FindLast();
        end;

        CreateWhseRequest(BETFNAdviceHeader, false);
        OnAfterCreateOrFindAdviceHeader(BETFNAdviceHeader);
    end;

    /// <summary>
    /// Create Advice Line
    /// </summary>
    /// <param name="BETFNAdviceHeader"></param>
    /// <param name="PostedWhseReceiptLine"></param>
    /// <param name="BETFNAdviceLine"></param>
    local procedure CreateAdvLine(BETFNAdviceHeader: Record "BET FN Advice Header"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var BETFNAdviceLine: Record "BET FN Advice Line")
    var
        ItemReference: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Item: Record Item;
        PurchaseLine: Record "Purchase Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NextLineNo: Integer;
    begin
        NextLineNo := BETFNAdviceLine."Line No.";

        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Dif. AdviceGenB. Posting Group" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Dif. AdviceGenB. Posting Group"));
        if BETFNFashionSetup."Dif. Advice Reason Code" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Dif. Advice Reason Code"));

        BETFNAdviceLine.Init();
        BETFNAdviceLine."Document No." := BETFNAdviceHeader."No.";
        BETFNAdviceLine."Line No." := NextLineNo + 10000;

        BETFNAdviceLine.Insert();

        BETFNAdviceLine."Item No." := PostedWhseReceiptLine."Item No.";

        Item.Get(BETFNAdviceLine."Item No.");
        BETFNAdviceLine."Item No. 2" := Item."No. 2";

        BETFNAdviceLine."Variant Code" := PostedWhseReceiptLine."Variant Code";
        BETFNAdviceLine.Description := PostedWhseReceiptLine.Description;
        BETFNAdviceLine."Unit of Measure Code" := PostedWhseReceiptLine."Unit of Measure Code";
        BETFNAdviceLine."Qty. per Unit of Measure" := PostedWhseReceiptLine."Qty. per Unit of Measure";
        BETFNAdviceLine.Validate(Quantity, PostedWhseReceiptLine.Quantity);
        BETFNAdviceLine."GTIN Code" := PostedWhseReceiptLine."BET FN GTIN Code";
        BETFNAdviceLine."Posted Whse. Receipt No." := PostedWhseReceiptLine."No.";
        BETFNAdviceLine."Posted Whse. Receipt Line No." := PostedWhseReceiptLine."Line No.";
        BETFNAdviceLine."Source No." := PostedWhseReceiptLine."Source No.";
        BETFNAdviceLine."Source Line No." := PostedWhseReceiptLine."Source Line No.";
        BETFNAdviceLine."Location Code" := PostedWhseReceiptLine."Location Code";
        BETFNAdviceLine."Target Location Code" := BETFNAdviceHeader."Target Location Code";
        BETFNAdviceLine."Posting Date" := BETFNAdviceHeader."Posting Date";
        BETFNAdviceLine."Expected Receipt Date" := BETFNAdviceHeader."Expected Receipt Date";
        BETFNAdviceLine.Colour := PostedWhseReceiptLine."BET FN Colour";
        BETFNAdviceLine."Size Run" := PostedWhseReceiptLine."BET FN Size Run";
        BETFNAdviceLine.Size := PostedWhseReceiptLine."BET FN Size";

        PurchaseLine.Get(PostedWhseReceiptLine."Source Subtype", PostedWhseReceiptLine."Source No.",
                         PostedWhseReceiptLine."Source Line No.");

        BETFNAdviceLine."Dimension Set ID" := PurchaseLine."Dimension Set ID";
        BETFNAdviceLine."Shortcut Dimension 1 Code" := PurchaseLine."Shortcut Dimension 1 Code";
        BETFNAdviceLine."Shortcut Dimension 2 Code" := PurchaseLine."Shortcut Dimension 2 Code";
        BETFNAdviceLine."Order Type (variable)" := PurchaseLine."BET FN Order Type Variable";

        if PostedWhseReceiptLine."Source Type" = Database::"Purchase Line" then
            BETFNAdviceLine."Origin Order No." := PostedWhseReceiptLine."Source No.";

        if ItemReference.BETFNGetGTIN(PostedWhseReceiptLine."Item No.", PostedWhseReceiptLine."Variant Code", ItemReference) then
            BETFNAdviceLine."GTIN Code" := ItemReference."Reference No.";

        if not BETFNAdviceHeader."Automatically created" then
            BETFNAdviceLine.Validate("Quantity Received Total", BETFNAdviceLine.Quantity);

        BETFNAdviceLine."Gen. Bus. Posting Group" := BETFNFashionSetup."Dif. AdviceGenB. Posting Group";
        BETFNAdviceLine."Reason Code" := BETFNFashionSetup."Dif. Advice Reason Code";

        OnBeforeAdviceLineModify(BETFNAdviceLine, BETFNAdviceHeader, PostedWhseReceiptLine, BETFNFashionSetup);
        BETFNAdviceLine.Modify();

    end;

    /// <summary>
    /// Create a not ordered advice line based on an existing advice line.
    /// </summary>
    /// <param name="AdviceLine">Source advice line.</param>
    /// <param name="NewPurchaseLine">Purchase line containing the new item variant.</param>
    /// <param name="Quantity">Quantity for the new line.</param>
    /// <param name="NewAdviceLine">Created advice line.</param>
    procedure CreateNotOrderedLine(AdviceLine: Record "BET FN Advice Line"; NewPurchaseLine: Record "Purchase Line"; Quantity: Decimal; var NewAdviceLine: Record "BET FN Advice Line")
    var
        Item: Record Item;
        NextLineNo: Integer;
        QuantityMustBePositiveErr: Label 'Quantity must be greater than zero.';
    begin
        if Quantity <= 0 then
            Error(QuantityMustBePositiveErr);

        NewAdviceLine.ReadIsolation(NewAdviceLine.ReadIsolation::UpdLock);
        NewAdviceLine.Reset();
        NewAdviceLine.SetRange("Document No.", AdviceLine."Document No.");
        if NewAdviceLine.FindLast() then
            NextLineNo := NewAdviceLine."Line No.";

        NewAdviceLine.Init();
        NewAdviceLine.TransferFields(AdviceLine);
        NewAdviceLine."Line No." := NextLineNo + 10000;
        NewAdviceLine."Posted Whse. Receipt No." := '';
        NewAdviceLine."Posted Whse. Receipt Line No." := 0;
        NewAdviceLine."Source No." := '';
        NewAdviceLine."Source Line No." := 0;
        NewAdviceLine."Item No." := NewPurchaseLine."No.";
        Item.Get(NewPurchaseLine."No.");
        NewAdviceLine."Item No. 2" := Item."No. 2";
        NewAdviceLine."Variant Code" := NewPurchaseLine."Variant Code";
        NewAdviceLine.Colour := NewPurchaseLine."BET FN Colour";
        NewAdviceLine."Size Run" := NewPurchaseLine."BET FN Size Run";
        NewAdviceLine.Size := NewPurchaseLine."BET FN Size";
        NewAdviceLine."GTIN Code" := NewPurchaseLine."BET FN GTIN Code";
        NewAdviceLine."Not orderd" := true;
        NewAdviceLine."Quantity Received Total" := 0;
        NewAdviceLine."Qty. Received (Base)" := 0;
        NewAdviceLine."Qty.to Receive Part QM" := 0;
        NewAdviceLine."Qty.to Receive Part QM (Base)" := 0;
        NewAdviceLine."Qty. Received Part QM" := 0;
        NewAdviceLine."Qty. Received Part QM (Base)" := 0;
        NewAdviceLine.Canceled := false;
        NewAdviceLine."Canceled Qty." := 0;
        NewAdviceLine."Canceled Qty. (Base)" := 0;
        NewAdviceLine."Missing Qty. in Adv.Finished" := 0;
        NewAdviceLine."Miss. Qty. in Adv. Fin. (Base)" := 0;
        NewAdviceLine."Planned Quality Quantity TMP" := 0;
        NewAdviceLine.Validate(Quantity, Quantity);
        NewAdviceLine.Validate("Qty. to Receive Total", Quantity);
        NewAdviceLine.Insert();
    end;

    /// <summary>
    /// Insert Warehouse Request
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    /// <param name="Manually">Boolean.</param>
    procedure CreateWhseRequest(BETFNAdviceHeader: Record "BET FN Advice Header"; Manually: Boolean)
    var
        WarehouseRequest: Record "Warehouse Request";
        WasCreatedMsg: Label '%1 was created.', Comment = '%1';
    begin
        if not WarehouseRequest.Get(WarehouseRequest.Type::Inbound,
                                    BETFNAdviceHeader."Target Location Code",
                                    Database::"BET FN Advice Line",
                                    0,
                                    BETFNAdviceHeader."No.")
        then begin
            WarehouseRequest.Init();
            WarehouseRequest.Type := WarehouseRequest.Type::Inbound;
            WarehouseRequest."Source Type" := Database::"BET FN Advice Line";
            WarehouseRequest."Source Subtype" := 0;
            WarehouseRequest."Source No." := BETFNAdviceHeader."No.";
            WarehouseRequest."Source Document" := WarehouseRequest."Source Document"::"BET FN Advice";
            WarehouseRequest."Shipment Method Code" := '';
            WarehouseRequest."Document Status" := WarehouseRequest."Document Status"::Released;
            WarehouseRequest."Location Code" := BETFNAdviceHeader."Target Location Code";
            WarehouseRequest."Destination Type" := WarehouseRequest."Destination Type"::Vendor;
            WarehouseRequest."Destination No." := BETFNAdviceHeader."Buy-from Vendor No.";
            WarehouseRequest."External Document No." := BETFNAdviceHeader."Vendor Shipment No.";
            WarehouseRequest."BET FN Currency Code" := BETFNAdviceHeader."Currency Code";
            WarehouseRequest."Expected Receipt Date" := BETFNAdviceHeader."Expected Receipt Date";
            WarehouseRequest."Completely Handled" := false;
            WarehouseRequest.Insert();
            if Manually then
                Message(WasCreatedMsg, WarehouseRequest.TableCaption());
        end;
    end;

    /// <summary>
    /// Posting Advice with Transfer
    /// </summary>
    /// <param name="AdviceHeaderNo">Code[20].</param>
    procedure PostReceiveTransfer(AdviceHeaderNo: Code[20])
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        BETFNAdviceLine: Record "BET FN Advice Line";
        BETFNAdviceLine2: Record "BET FN Advice Line";
        BETFNAdviceLineCheckOverShip: Record "BET FN Advice Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemJournalLine: Record "Item Journal Line";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        TempTrackingSpecification: Record "Tracking Specification" temporary;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNWhsePostingMgt: Codeunit "BET FN Whse Posting Mgt";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        NoSeries: Codeunit "No. Series";
        WhsePostReceipt: Codeunit "Whse.-Post Receipt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        FinishAdviceAfterTransfer: Boolean;
        CodeBuffer: Code[20];
        DateBuffer: Date;
        QtyPosAdj: Decimal;
        UnitCostLCY: Decimal;
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        NoQtyToShipInsertedErr: Label 'No quantity to ship inserted.';
        PostToTargetLocationTxt: Label 'Post to target location @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
    begin
        // - Menge die auf Schwimmende Ware gebucht wurde MUSS auf Bestand sein sonst Fehler
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Posted Advice Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Posted Advice Nos."));

        BETFNAdviceHeader.ReadIsolation(BETFNAdviceHeader.ReadIsolation::UpdLock);
        BETFNAdviceHeader.Get(AdviceHeaderNo);
        BETFNAdviceHeader.TestField("Target Location Code");
        BETFNAdviceHeader.TestField(Status, BETFNAdviceHeader.Status::Created);
        BETFNAdviceHeader.TestField("Automatically created", true);
        BETFNAdviceHeader.TestField(Canceled, false);

        BETFNWhsePostingMgt.AdvicePostingPreparePosting(BETFNAdviceHeader);

        BETFNAdviceHeader."Shipping No. Series" := BETFNFashionSetup."Posted Advice Nos.";
        BETFNAdviceHeader."Shipping No." := NoSeries.GetNextNo(BETFNAdviceHeader."Shipping No. Series", WorkDate(), true);

        if IsCalledFromWhseRcptPosting then begin
            CodeBuffer := BETFNAdviceHeader."Shipping No.";
            DateBuffer := WorkDate();
            WarehouseReceiptHeader.Get(WarehouseReceiptHeaderGlobal."No.");
            FinishAdviceAfterTransfer := WarehouseReceiptHeader."BET FN Finish Advice";
            WhsePostReceipt.CreatePostedRcptHeader(PostedWhseReceiptHeader, WarehouseReceiptHeader, CodeBuffer, DateBuffer);
            WhsePostReceipt.PostUpdateWhseDocuments(WarehouseReceiptHeader);
        end;

        if not FinishAdviceAfterTransfer then
            CreatePostedDocument(BETFNAdviceHeader, false);

        //Überlieferung Zugang buchen
        BETFNAdviceLineCheckOverShip.Reset();
        BETFNAdviceLineCheckOverShip.SetCurrentKey("Document No.");
        BETFNAdviceLineCheckOverShip.SetRange("Document No.", BETFNAdviceHeader."No.");
        BETFNAdviceLineCheckOverShip.SetFilter("Qty. to Receive Total", '<>%1', 0);

        if BETFNAdviceLineCheckOverShip.FindSet(true) then
            repeat
                QtyPosAdj := 0;
                if not BETFNAdviceLineCheckOverShip."Not orderd" then begin
                    if not (BETFNAdviceLineCheckOverShip."Qty. to Receive Total" <=
                      (BETFNAdviceLineCheckOverShip.Quantity - BETFNAdviceLineCheckOverShip."Quantity Received Total"))
                    then
                        if BETFNAdviceLineCheckOverShip."Quantity Received Total" >= BETFNAdviceLineCheckOverShip.Quantity then
                            QtyPosAdj := BETFNAdviceLineCheckOverShip."Qty. to Receive Total"
                        else
                            QtyPosAdj := BETFNAdviceLineCheckOverShip."Qty. to Receive Total" -
                                         (BETFNAdviceLineCheckOverShip.Quantity - BETFNAdviceLineCheckOverShip."Quantity Received Total");
                end else
                    QtyPosAdj := BETFNAdviceLineCheckOverShip."Qty. to Receive Total";

                if QtyPosAdj > 0 then begin
                    BETFNAdviceLineCheckOverShip.TestField("Gen. Bus. Posting Group");
                    BETFNAdviceLineCheckOverShip.TestField("Reason Code");
                    Clear(UnitCostLCY);
                    UnitCostLCY := GetUnitCostLCY(BETFNAdviceLineCheckOverShip."Origin Order No.",
                                                    BETFNAdviceLineCheckOverShip."Item No.",
                                                    BETFNAdviceLineCheckOverShip."Variant Code");
                    Clear(ItemJournalLine);
                    CreateItemJnlLinePosAdj(BETFNAdviceLineCheckOverShip,
                                            ItemJournalLine,
                                            BETFNAdviceLineCheckOverShip."Reason Code",
                                            UnitCostLCY,
                                            QtyPosAdj,
                                            BETFNAdviceLineCheckOverShip."Gen. Bus. Posting Group",
                                            BETFNAdviceHeader."Shipping No.");

                    Clear(ItemJnlPostLine);
                    ItemJnlPostLine.Run(ItemJournalLine);
                end;
            until BETFNAdviceLineCheckOverShip.Next() = 0;

        // Umlagerung von Schwimmend auf Hauptlager
        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetCurrentKey("Document No.");
        BETFNAdviceLine.SetRange("Document No.", BETFNAdviceHeader."No.");
        BETFNAdviceLine.SetFilter("Qty. to Receive Total", '<>%1', 0);

        Count_L := BETFNAdviceLine.Count();

        if BETFNAdviceLine.FindSet(true) then begin
            Window_L.Open(PostToTargetLocationTxt);

            repeat
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                BETFNAdviceLine2 := BETFNAdviceLine;

                if not BETFNAdviceLine2."Not orderd" then begin
                    // Teilmenge/komplette Menge
                    if BETFNAdviceLine2."Qty. to Receive Total" <= (BETFNAdviceLine2.Quantity - BETFNAdviceLine2."Quantity Received Total") then begin
                        CreateItemJnlLineTransfer(BETFNAdviceHeader, BETFNAdviceLine2, ItemJournalLine, BETFNAdviceHeader."Shipping No.");
                        Clear(ItemJnlPostLine);
                        ItemJnlPostLine.Run(ItemJournalLine);
                    end else begin
                        // Überlieferung bestellter Position -->Zugang Schw. Ware über Retoure (siehe oben) -->Umlagerung
                        CreateItemJnlLineTransfer(BETFNAdviceHeader, BETFNAdviceLine2, ItemJournalLine, BETFNAdviceHeader."Shipping No.");
                        Clear(ItemJnlPostLine);
                        ItemJnlPostLine.Run(ItemJournalLine);
                    end;
                end else begin
                    // Überlieferung NICHT bestellter Position -->Zugang Schw. Ware über Retoure (siehe oben)  -->Umlagerung
                    CreateItemJnlLineTransfer(BETFNAdviceHeader, BETFNAdviceLine2, ItemJournalLine, BETFNAdviceHeader."Shipping No.");
                    Clear(ItemJnlPostLine);
                    ItemJnlPostLine.Run(ItemJournalLine);
                end;

                BETFNAdviceLine2.Validate("Quantity Received Total", BETFNAdviceLine2."Quantity Received Total" + BETFNAdviceLine2."Qty. to Receive Total");
                if BETFNAdviceLine2."Outstanding Quantity" < 0 then begin
                    BETFNAdviceLine2."Outstanding Quantity" := 0;
                    BETFNAdviceLine2."Outstanding Quantity (Base)" := 0;
                    BETFNAdviceLine2."Qty. to Receive Total" := 0;
                    BETFNAdviceLine2."Qty. to Receive (Base)" := 0;
                    OnPostReceiveTransferAdvLineNegativeOutstQty(BETFNAdviceHeader, BETFNAdviceLine2);
                end else
                    if not FinishAdviceAfterTransfer then begin
                        BETFNAdviceLine2."Qty. to Receive Total" := 0;
                        BETFNAdviceLine2."Qty. to Receive (Base)" := 0;
                        OnPostReceiveTransferAdvLinePositiveOutstQty(BETFNAdviceHeader, BETFNAdviceLine2);
                    end;

                BETFNAdviceLine2.Modify();

                if IsCalledFromWhseRcptPosting then begin
                    WarehouseReceiptLine.Reset();
                    WarehouseReceiptLine.SetCurrentKey("No.", "Source Type", "Source Subtype", "Source No.", "Source Line No.");
                    WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeaderGlobal."No.");
                    WarehouseReceiptLine.SetRange("Source Type", Database::"BET FN Advice Line");
                    WarehouseReceiptLine.SetRange("Source Subtype", 0);
                    WarehouseReceiptLine.SetRange("Source No.", BETFNAdviceLine2."Document No.");
                    WarehouseReceiptLine.SetRange("Source Line No.", BETFNAdviceLine2."Line No.");
                    WarehouseReceiptLine.FindFirst();

                    WhsePostReceipt.CreatePostedRcptLine(WarehouseReceiptLine, PostedWhseReceiptHeader, PostedWhseReceiptLine, TempTrackingSpecification);
                end;
            until BETFNAdviceLine.Next() = 0;

            Window_L.Close();

            BETFNAdviceHeader."Transf. posted to targ. loc." := true;
            BETFNAdviceHeader.Modify();
        end else
            Error(NoQtyToShipInsertedErr);

        if IsCalledFromWhseRcptPosting then
            WhsePostReceipt.PostUpdateWhseDocuments(WarehouseReceiptHeader);

        if FinishAdviceAfterTransfer then
            FinishAdvice(BETFNAdviceHeader, true);

        BETFNAdviceHeader.ReadIsolation(BETFNAdviceHeader.ReadIsolation::UpdLock);

        if BETFNAdviceHeader.Get(BETFNAdviceHeader."No.") then
            if BETFNAdviceHeader."No." <> '' then begin
                BETFNAdviceHeader."Shipping No. Series" := '';
                BETFNAdviceHeader."Shipping No." := '';
                BETFNAdviceHeader.Modify();
            end;
    end;

    /// <summary>
    /// Create Item Journal Line for Transfer
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    /// <param name="BETFNAdviceLine">Record "BET FN Advice Line".</param>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="DocumentNo">Code[20].</param>
    procedure CreateItemJnlLineTransfer(BETFNAdviceHeader: Record "BET FN Advice Header"; BETFNAdviceLine: Record "BET FN Advice Line"; var ItemJournalLine: Record "Item Journal Line"; DocumentNo: Code[20])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
    begin
        Clear(ItemJournalLine);
        ItemJournalLine.Reset();

        ItemJournalLine.Init();
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Transfer);

        if IsCalledFromWhseRcptPosting then
            ItemJournalLine.Validate("Posting Date", WarehouseReceiptHeaderGlobal."Posting Date")
        else
            ItemJournalLine.Validate("Posting Date", WorkDate());

        ItemJournalLine.Validate("Document No.", DocumentNo);
        ItemJournalLine.Validate("Item No.", BETFNAdviceLine."Item No.");
        ItemJournalLine.Validate("Unit of Measure Code", BETFNAdviceLine."Unit of Measure Code");

        ItemJournalLine.Validate("Location Code", BETFNAdviceLine."Location Code");
        ItemJournalLine.Validate("New Location Code", BETFNAdviceLine."Target Location Code");

        // Buchung des Lagerplatzpostens erfolgt durch WE-Buchung und nicht durch COD22
        Location.Get(ItemJournalLine."New Location Code");
        if Location."Bin Mandatory" then begin
            Location.TestField("Receipt Bin Code");
            ItemJournalLine.Validate("New Bin Code", Location."Receipt Bin Code");
        end;

        ItemJournalLine.Validate("Variant Code", BETFNAdviceLine."Variant Code");
        ItemJournalLine.Validate(Quantity, BETFNAdviceLine."Qty. to Receive Total");

        ItemJournalLine."Document Line No." := BETFNAdviceLine."Line No.";

        ItemJournalLine.TestField("Location Code");
        ItemJournalLine.TestField("New Location Code");

        BETFNFashionSetup.Get();
        ItemJournalLine."Gen. Bus. Posting Group" := BETFNFashionSetup."Gen. Bus. Posting Group Tr.";

        if BETFNAdviceLine."Dimension Set ID" <> 0 then begin
            ItemJournalLine."Dimension Set ID" := BETFNAdviceLine."Dimension Set ID";
            ItemJournalLine."Shortcut Dimension 1 Code" := BETFNAdviceLine."Shortcut Dimension 1 Code";
            ItemJournalLine."Shortcut Dimension 2 Code" := BETFNAdviceLine."Shortcut Dimension 2 Code";
            if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Transfer then begin
                ItemJournalLine."New Dimension Set ID" := ItemJournalLine."Dimension Set ID";
                ItemJournalLine."New Shortcut Dimension 1 Code" := ItemJournalLine."Shortcut Dimension 1 Code";
                ItemJournalLine."New Shortcut Dimension 2 Code" := ItemJournalLine."Shortcut Dimension 2 Code";
            end;
        end;

        OnAfterCreateItemJnlLineTransfer(ItemJournalLine, BETFNAdviceLine);
    end;

    /// <summary>
    /// Create Item Journal Line QM for Transfer
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    /// <param name="BETFNAdviceLine">Record "BET FN Advice Line".</param>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="DocumentNo">Code[20].</param>
    procedure CreateItemJnlLineTransferQM(BETFNAdviceHeader: Record "BET FN Advice Header"; BETFNAdviceLine: Record "BET FN Advice Line"; var ItemJournalLine: Record "Item Journal Line"; DocumentNo: Code[20])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
    begin
        BETFNAdviceHeader.TestField("Target Location Code");
        Location.Get(BETFNAdviceHeader."Target Location Code");
        Location.TestField("BET FN Advice Location QM");

        Clear(ItemJournalLine);
        ItemJournalLine.Reset();

        ItemJournalLine.Init();
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Transfer);
        if IsCalledFromWhseRcptPosting then
            ItemJournalLine.Validate("Posting Date", WarehouseReceiptHeaderGlobal."Posting Date")
        else
            ItemJournalLine.Validate("Posting Date", WorkDate());
        ItemJournalLine.Validate("Document No.", DocumentNo);
        ItemJournalLine.Validate("Item No.", BETFNAdviceLine."Item No.");

        ItemJournalLine.Validate("Location Code", BETFNAdviceHeader."Target Location Code");

        // Buchung des Lagerplatzpostens erfolgt durch WE-Buchung und nicht durch COD22
        Location.Get(ItemJournalLine."Location Code");
        if Location."Bin Mandatory" then begin
            Location.TestField("Receipt Bin Code");
            ItemJournalLine.Validate("Bin Code", Location."Receipt Bin Code");
        end;

        ItemJournalLine.Validate("New Location Code", Location."BET FN Advice Location QM");

        // Buchung des Lagerplatzpostens erfolgt durch WE-Buchung und nicht durch COD22
        Location.Get(ItemJournalLine."New Location Code");
        if Location."Bin Mandatory" then begin
            Location.TestField("Receipt Bin Code");
            ItemJournalLine.Validate("New Bin Code", Location."Receipt Bin Code");
        end;

        ItemJournalLine.Validate("Variant Code", BETFNAdviceLine."Variant Code");
        ItemJournalLine.Validate(Quantity, BETFNAdviceLine."Qty.to Receive Part QM");

        ItemJournalLine."Document Line No." := BETFNAdviceLine."Line No.";

        BETFNFashionSetup.Get();
        ItemJournalLine."Gen. Bus. Posting Group" := BETFNFashionSetup."Gen. Bus. Posting Group Tr.";

        ItemJournalLine.TestField("Location Code");
        ItemJournalLine.TestField("New Location Code");

        if BETFNAdviceLine."Dimension Set ID" <> 0 then begin
            ItemJournalLine."Dimension Set ID" := BETFNAdviceLine."Dimension Set ID";
            ItemJournalLine."Shortcut Dimension 1 Code" := BETFNAdviceLine."Shortcut Dimension 1 Code";
            ItemJournalLine."Shortcut Dimension 2 Code" := BETFNAdviceLine."Shortcut Dimension 2 Code";
            //analog bc standard
            if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Transfer then begin
                ItemJournalLine."New Dimension Set ID" := ItemJournalLine."Dimension Set ID";
                ItemJournalLine."New Shortcut Dimension 1 Code" := ItemJournalLine."Shortcut Dimension 1 Code";
                ItemJournalLine."New Shortcut Dimension 2 Code" := ItemJournalLine."Shortcut Dimension 2 Code";
            end;
        end;

        OnAfterCreateItemJnlLineTransferQM(ItemJournalLine, BETFNAdviceLine);
    end;

    /// <summary>
    /// Posting Advice (Receipt Differences)
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    /// <param name="SkipCheckQtyToReceive">Boolean.</param>
    procedure PostNegAdj(BETFNAdviceHeader: Record "BET FN Advice Header"; SkipCheckQtyToReceive: Boolean)
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        ItemJournalLine: Record "Item Journal Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        MissingQty: Decimal;
        RecordCount: Integer;
        CheckMissingQtyOrdersInTransitTxt: Label 'Check missing qty. orders in transit';
        QtyToShipNotZeroErr: Label 'Advice not complete posted. Quantity to ship is not zero.';
    begin
        // -->Fehlmengen als Abgang buchen

        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetCurrentKey("Document No.");
        BETFNAdviceLine.SetRange("Document No.", BETFNAdviceHeader."No.");
        BETFNAdviceLine.SetFilter("Qty. to Receive Total", '<>%1', 0);

        if not BETFNAdviceLine.IsEmpty() and not SkipCheckQtyToReceive then
            Error(QtyToShipNotZeroErr);

        BETFNAdviceLine.SetRange("Qty. to Receive Total");

        RecordCount := BETFNAdviceLine.Count();

        if BETFNAdviceLine.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(RecordCount, CheckMissingQtyOrdersInTransitTxt);

            repeat
                BETFNDialogMgt.UpdateDialog(10);

                MissingQty := BETFNAdviceLine.Quantity - BETFNAdviceLine."Quantity Received Total";

                //Abgang der Fehlmengen buchen
                if MissingQty > 0 then begin
                    BETFNAdviceLine.Validate("Missing Qty. in Adv.Finished", MissingQty);
                    BETFNAdviceLine.Modify();

                    BETFNAdviceLine.TestField("Gen. Bus. Posting Group");
                    BETFNAdviceLine.TestField("Reason Code");
                    Clear(ItemJournalLine);
                    CreateItemJnlLineNegAdj(BETFNAdviceLine,
                                            ItemJournalLine,
                                            BETFNAdviceLine."Reason Code",
                                            MissingQty,
                                            BETFNAdviceLine."Gen. Bus. Posting Group",
                                            BETFNAdviceHeader."Shipping No.");


                    Clear(ItemJnlPostLine);
                    ItemJnlPostLine.Run(ItemJournalLine);
                end;
            until BETFNAdviceLine.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    /// <summary>
    /// Create Item Journal Line for Positive Adjustment
    /// </summary>
    /// <param name="BETFNAdviceLine">Record "BET FN Advice Line".</param>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="ReasonCode">Code[10].</param>
    /// <param name="UnitCostLCY">Decimal.</param>
    /// <param name="Quantity">Decimal.</param>
    /// <param name="GenBusPostingGroup">Code[20].</param>
    /// <param name="DocumentNo">Code[20].</param>
    procedure CreateItemJnlLinePosAdj(BETFNAdviceLine: Record "BET FN Advice Line"; var ItemJournalLine: Record "Item Journal Line"; ReasonCode: Code[10]; UnitCostLCY: Decimal; Quantity: Decimal; GenBusPostingGroup: Code[20]; DocumentNo: Code[20])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        QuantityNegativeErr: Label 'Quantity is negative.';
    begin
        BETFNFashionSetup.Get();

        Clear(ItemJournalLine);
        ItemJournalLine.Reset();

        ItemJournalLine.Init();

        case BETFNFashionSetup."Advice Qty.Diff.Type" of
            BETFNFashionSetup."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
            BETFNFashionSetup."Advice Qty.Diff.Type"::Purchase:
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Purchase);
        end;

        if IsCalledFromWhseRcptPosting then
            ItemJournalLine.Validate("Posting Date", WarehouseReceiptHeaderGlobal."Posting Date")
        else
            ItemJournalLine.Validate("Posting Date", WorkDate());

        ItemJournalLine.Validate("Document No.", DocumentNo);
        ItemJournalLine.Validate("Item No.", BETFNAdviceLine."Item No.");
        ItemJournalLine.Validate("Unit of Measure Code", BETFNAdviceLine."Unit of Measure Code");

        if GenBusPostingGroup <> '' then
            ItemJournalLine.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);

        ItemJournalLine.Validate("Location Code", BETFNAdviceLine."Location Code");
        ItemJournalLine.Validate("Variant Code", BETFNAdviceLine."Variant Code");
        ItemJournalLine.Validate("Unit Cost", UnitCostLCY);
        ItemJournalLine.Validate(Quantity, Quantity);

        case BETFNFashionSetup."Advice Qty.Diff.Type" of
            BETFNFashionSetup."Advice Qty.Diff.Type"::Purchase:
                begin
                    GeneralLedgerSetup.Get();
                    ItemJournalLine."Unit Amount" :=
                      Round(
                        (ItemJournalLine."Unit Cost" - ItemJournalLine."Overhead Rate" * ItemJournalLine."Qty. per Unit of Measure") / (1 + ItemJournalLine."Indirect Cost %" / 100),
                        GeneralLedgerSetup."Unit-Amount Rounding Precision");

                    ItemJournalLine.Amount := Round(ItemJournalLine.Quantity * ItemJournalLine."Unit Amount");
                end;
        end;

        ItemJournalLine."Reason Code" := ReasonCode;
        ItemJournalLine."Document Line No." := BETFNAdviceLine."Line No.";
        ItemJournalLine."BET FN GTIN Code" := BETFNAdviceLine."GTIN Code";
        ItemJournalLine."BET FN Receipt Correction" := true;
        ItemJournalLine."BET FN Origin Purchase Ord No" := BETFNAdviceLine."Origin Order No.";
        ItemJournalLine.TestField("Location Code");

        if BETFNAdviceLine."Dimension Set ID" <> 0 then begin
            ItemJournalLine."Dimension Set ID" := BETFNAdviceLine."Dimension Set ID";
            ItemJournalLine."Shortcut Dimension 1 Code" := BETFNAdviceLine."Shortcut Dimension 1 Code";
            ItemJournalLine."Shortcut Dimension 2 Code" := BETFNAdviceLine."Shortcut Dimension 2 Code";
        end;

        if ItemJournalLine.Quantity < 0 then
            Error(QuantityNegativeErr);

        OnAfterCreateItemJnlLinePosAdj(ItemJournalLine, BETFNAdviceLine);
    end;

    /// <summary>
    /// Create Item Journal Line for Negative Adjustment
    /// </summary>
    /// <param name="BETFNAdviceLine">Record "BET FN Advice Line".</param>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="ReasonCode">Code[10].</param>
    /// <param name="Quantity">Decimal.</param>
    /// <param name="GenBusPostingGroup">Code[20].</param>
    /// <param name="DocumentNo">Code[20].</param>
    procedure CreateItemJnlLineNegAdj(BETFNAdviceLine: Record "BET FN Advice Line"; var ItemJournalLine: Record "Item Journal Line"; ReasonCode: Code[10]; Quantity: Decimal; GenBusPostingGroup: Code[20]; DocumentNo: Code[20])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        QuantityNegativeErr: Label 'Quantity is negative.';
        QuantityPositiveErr: Label 'Quantity is positive.';
    begin
        BETFNFashionSetup.Get();

        Clear(ItemJournalLine);
        ItemJournalLine.Reset();

        ItemJournalLine.Init();

        case BETFNFashionSetup."Advice Qty.Diff.Type" of
            BETFNFashionSetup."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");
            BETFNFashionSetup."Advice Qty.Diff.Type"::Purchase:
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Purchase);
        end;

        if IsCalledFromWhseRcptPosting then
            ItemJournalLine.Validate("Posting Date", WarehouseReceiptHeaderGlobal."Posting Date")
        else
            ItemJournalLine.Validate("Posting Date", WorkDate());

        ItemJournalLine.Validate("Document No.", DocumentNo);
        ItemJournalLine.Validate("Item No.", BETFNAdviceLine."Item No.");
        ItemJournalLine.Validate("Unit of Measure Code", BETFNAdviceLine."Unit of Measure Code");

        if GenBusPostingGroup <> '' then
            ItemJournalLine.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);

        ItemJournalLine.Validate("Location Code", BETFNAdviceLine."Location Code");
        ItemJournalLine.Validate("Variant Code", BETFNAdviceLine."Variant Code");

        case BETFNFashionSetup."Advice Qty.Diff.Type" of
            BETFNFashionSetup."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                ItemJournalLine.Validate(Quantity, Quantity);
            BETFNFashionSetup."Advice Qty.Diff.Type"::Purchase:
                ItemJournalLine.Validate(Quantity, Quantity * -1);
        end;

        ItemJournalLine."Reason Code" := ReasonCode;
        ItemJournalLine."Document Line No." := BETFNAdviceLine."Line No.";
        ItemJournalLine."BET FN GTIN Code" := BETFNAdviceLine."GTIN Code";

        if BETFNAdviceLine."Dimension Set ID" <> 0 then begin
            ItemJournalLine."Dimension Set ID" := BETFNAdviceLine."Dimension Set ID";
            ItemJournalLine."Shortcut Dimension 1 Code" := BETFNAdviceLine."Shortcut Dimension 1 Code";
            ItemJournalLine."Shortcut Dimension 2 Code" := BETFNAdviceLine."Shortcut Dimension 2 Code";
        end;


        ItemJournalLine."BET FN Receipt Correction" := true;
        ItemJournalLine."BET FN Origin Purchase Ord No" := BETFNAdviceLine."Origin Order No.";
        ItemJournalLine.TestField("Location Code");

        case BETFNFashionSetup."Advice Qty.Diff.Type" of
            BETFNFashionSetup."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":

                if ItemJournalLine.Quantity < 0 then
                    Error(QuantityNegativeErr);
            BETFNFashionSetup."Advice Qty.Diff.Type"::Purchase:

                if ItemJournalLine.Quantity > 0 then
                    Error(QuantityPositiveErr);
        end;

        OnAfterCreateItemJnlLineNegAdj(ItemJournalLine, BETFNAdviceLine);
    end;

    /// <summary>
    /// Cancel Receipt from Advice
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    procedure UndoReceiptFromAdvice(BETFNAdviceHeader: Record "BET FN Advice Header")
    var
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        TempPurchRcptHeader: Record "Purch. Rcpt. Header" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        CancelAdviceQst: Label 'Would you like to cancel the completed Advice\Continue?';
        CancelledByUserErr: Label 'Cancelled by User.';
    begin
        IsHandled := false;
        OnBeforeUndoReceiptFromAdvice(BETFNAdviceHeader, IsHandled);
        if IsHandled then
            exit;

        //Storno Avis nur über AVIS
        if not ConfirmManagement.GetResponse(CancelAdviceQst, false) then
            Error(CancelledByUserErr);

        TempPurchRcptHeader.Reset();
        TempPurchRcptHeader.DeleteAll();

        //Geb. WE sammeln, welche betroffen sind.
        PostedWhseReceiptHeader.Reset();
        PostedWhseReceiptHeader.SetRange("BET FN Advice Created", true);
        PostedWhseReceiptHeader.SetRange("BET FN Advice No", BETFNAdviceHeader."No.");
        PostedWhseReceiptHeader.FindSet(true);
        repeat
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");
            PostedWhseReceiptLine.FindSet();
            repeat
                if not TempPurchRcptHeader.Get(PostedWhseReceiptLine."Posted Source No.") then begin
                    TempPurchRcptHeader.Init();
                    TempPurchRcptHeader."No." := PostedWhseReceiptLine."Posted Source No.";
                    TempPurchRcptHeader.Insert();
                end;
            until PostedWhseReceiptLine.Next() = 0;
            PostedWhseReceiptHeader."BET FN Canceled" := true; //Geb. WE als storniert kennzeichnen
            PostedWhseReceiptHeader.Modify();
        until PostedWhseReceiptHeader.Next() = 0;

        CancelAdvice(BETFNAdviceHeader."No.");

        //Lieferung stornieren
        TempPurchRcptHeader.Reset();
        TempPurchRcptHeader.FindSet();
        repeat
            PurchRcptHeader.Get(TempPurchRcptHeader."No.");
            UndoCompleteReceipt(PurchRcptHeader);
        until TempPurchRcptHeader.Next() = 0;

        OnAfterUndoReceiptFromAdvice(BETFNAdviceHeader);
    end;

    /// <summary>
    /// Undo Complete Receipt
    /// </summary>
    /// <param name="PurchRcptHeader"></param>
    local procedure UndoCompleteReceipt(var PurchRcptHeader: Record "Purch. Rcpt. Header")
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        UserSetup: Record "User Setup";
        UndoPurchaseReceiptLine: Codeunit "Undo Purchase Receipt Line";
        NothingToUndoMsg: Label 'Es gibt nichts zu stornieren.';
    begin
        UserSetup.Reset();
        UserSetup.Get(UserId());

        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PurchRcptHeader."No.");
        PurchRcptLine.SetRange(Correction, false);
        PurchRcptLine.SetFilter(Quantity, '<>%1', 0);
        if not PurchRcptLine.IsEmpty() then
            UndoPurchaseReceiptLine.Run(PurchRcptLine)
        else
            Message(NothingToUndoMsg);
    end;

    /// <summary>
    /// Cancel Advice
    /// </summary>
    /// <param name="AdviceNo">Code[20].</param>
    procedure CancelAdvice(AdviceNo: Code[20])
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        BETFNAdviceLine: Record "BET FN Advice Line";
    begin
        if BETFNAdviceHeader.Get(AdviceNo) then begin
            BETFNAdviceHeader.TestField(Status, BETFNAdviceHeader.Status::Created);

            if not BETFNAdviceHeader.Canceled then begin
                BETFNAdviceHeader.Canceled := true;
                BETFNAdviceHeader."Cancel Date" := WorkDate();
                BETFNAdviceHeader."Canceled by" := BETFNHelpersGeneral.ReturnUserId();
                BETFNAdviceHeader.Modify();

                DeleteWhseRequest(BETFNAdviceHeader);

                BETFNAdviceLine.Reset();
                BETFNAdviceLine.SetRange("Document No.", BETFNAdviceHeader."No.");
                if BETFNAdviceLine.FindSet(true) then
                    repeat
                        BETFNAdviceLine.Canceled := true;
                        BETFNAdviceLine.Validate("Canceled Qty.", BETFNAdviceLine.Quantity);
                        BETFNAdviceLine.Quantity := 0;
                        BETFNAdviceLine."Outstanding Quantity" := 0;
                        BETFNAdviceLine."Quantity (Base)" := 0;
                        BETFNAdviceLine."Outstanding Quantity (Base)" := 0;

                        OnBeforeModifyAdviceLine(BETFNAdviceLine);
                        BETFNAdviceLine.Modify();
                    until BETFNAdviceLine.Next() = 0;
            end;
        end;

        OnAfterCancelAdvice(BETFNAdviceLine);
    end;

    /// <summary>
    /// Delete Warehouse Request
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    procedure DeleteWhseRequest(BETFNAdviceHeader: Record "BET FN Advice Header")
    var
        WarehouseRequest: Record "Warehouse Request";
    begin
        WarehouseRequest.Reset();
        if WarehouseRequest.Get(WarehouseRequest.Type::Inbound,
                                BETFNAdviceHeader."Target Location Code",
                                Database::"BET FN Advice Line",
                                0,
                                BETFNAdviceHeader."No.")
        then
            WarehouseRequest.Delete(true);
    end;

    /// <summary>
    /// Create Posted Advice
    /// </summary>
    /// <param name="AdviceHeader">Record "BET FN Advice Header".</param>
    /// <param name="Finish">Boolean.</param>
    procedure CreatePostedDocument(AdviceHeader: Record "BET FN Advice Header"; Finish: Boolean)
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNPostedAdviceHeader: Record "BET FN Posted Advice Header";
        BETFNPostedAdviceLine: Record "BET FN Posted Advice Line";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        MissingQty: Decimal;
        MissingQtyBase: Decimal;
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup.TestField("Posted Advice Nos.");

        BETFNPostedAdviceHeader.Init();
        BETFNPostedAdviceHeader.TransferFields(AdviceHeader);
        BETFNPostedAdviceHeader."No. Series" := AdviceHeader."Shipping No. Series";
        BETFNPostedAdviceHeader.TestField("No. Series");

        BETFNPostedAdviceHeader."No." := AdviceHeader."Shipping No.";
        BETFNPostedAdviceHeader.TestField("No.");

        BETFNPostedAdviceHeader."Source Advice No." := AdviceHeader."No.";
        BETFNPostedAdviceHeader.Insert();

        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetRange("Document No.", AdviceHeader."No.");
        if BETFNAdviceLine.Find('-') then
            repeat
                BETFNPostedAdviceLine.Init();
                BETFNPostedAdviceLine.TransferFields(BETFNAdviceLine);
                BETFNPostedAdviceLine."Document No." := BETFNPostedAdviceHeader."No.";

                // Immer die Liefermenge schreiben, damit auch bei Buchen + Abschließen die Liefermengen im geb. Beleg vorhanden sind
                BETFNPostedAdviceLine."Quantity Received" := BETFNAdviceLine."Quantity Received Total";
                BETFNPostedAdviceLine."Quantity (Base)" := BETFNAdviceLine."Qty. Received (Base)";
                if Finish then begin
                    MissingQty := BETFNAdviceLine.Quantity - BETFNAdviceLine."Quantity Received Total";
                    MissingQtyBase := BETFNAdviceLine."Quantity (Base)" - BETFNAdviceLine."Qty. Received (Base)";
                    //Abgang der Fehlmengen
                    if (MissingQty > 0) then begin
                        BETFNPostedAdviceLine."Missing Qty. in Adv.Finished" := MissingQty;
                        BETFNPostedAdviceLine."Miss. Qty. in Adv. Fin. (Base)" := MissingQtyBase;
                    end;
                end;

                BETFNPostedAdviceLine.Finished := Finish;
                BETFNPostedAdviceLine.Insert();
            until BETFNAdviceLine.Next() = 0;

        if Finish then begin
            BETFNPostedAdviceHeader.Finished := Finish;
            BETFNPostedAdviceHeader."Finished from User" := BETFNHelpersGeneral.ReturnUserId();
            BETFNPostedAdviceHeader."Finished at Date" := WorkDate();
            BETFNPostedAdviceHeader."Finished at Time" := Time();
            BETFNPostedAdviceHeader."Posting Date" := BETFNPostedAdviceHeader."Finished at Date";
            BETFNPostedAdviceHeader.Modify();
        end;

        //Ext.Dokumente kopieren
        Clear(BETFNFashionDocumentMgt);
        BETFNFashionDocumentMgt.CopyDocumentsEx(Database::"BET FN Advice Header",
            AdviceHeader.SystemId,
            Database::"BET FN Posted Advice Header",
            BETFNPostedAdviceHeader.SystemId,
            false
        );

        OnAfterCreatePostedDocument(BETFNPostedAdviceHeader, AdviceHeader, Finish);
    end;

    /// <summary>
    /// Finish Advice
    /// </summary>
    /// <param name="BETFNAdviceHeader">VAR Record "BET FN Advice Header".</param>
    /// <param name="SkipCheckQtyToReceive">Boolean.</param>
    procedure FinishAdvice(var BETFNAdviceHeader: Record "BET FN Advice Header"; SkipCheckQtyToReceive: Boolean)
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UserSetup: Record "User Setup";
        WarehouseRequest: Record "Warehouse Request";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        AdviceHeaderRecordRef: RecordRef;
        IsHandled: Boolean;
        CreatedPostedDocumentBeforePost: Boolean;
    begin
        IsHandled := false;
        OnBeforeFinishAdvice(BETFNAdviceHeader, SkipCheckQtyToReceive, IsHandled);
        if IsHandled then
            exit;

        //Avis abschließen -->Fehlmengen werden als Abgang mit Ursachencode gebucht
        //Avis in Geb. Avis schreiben

        UserSetup.Reset();
        UserSetup.Get(UserId());

        BETFNAdviceHeader.CalcFields("Qty. Outstanding");
        if BETFNAdviceHeader."Qty. Outstanding" <> 0 then
            UserSetup.TestField("BET FN Finish Advice", true);

        BETFNAdviceHeader.Finished := true;

        if BETFNAdviceHeader."Shipping No." = '' then begin
            BETFNFashionSetup.Get();
            if BETFNFashionSetup."Posted Advice Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Posted Advice Nos."));
            BETFNAdviceHeader."Shipping No. Series" := BETFNFashionSetup."Posted Advice Nos.";
            BETFNAdviceHeader."Shipping No." := NoSeries.GetNextNo(BETFNAdviceHeader."Shipping No. Series", WorkDate(), true);
        end;

        BETFNAdviceHeader.Modify();

        if WarehouseRequest.Get(WarehouseRequest.Type::Inbound, BETFNAdviceHeader."Target Location Code", Database::"BET FN Advice Line", 0,
           BETFNAdviceHeader."No.") then begin
            WarehouseRequest."Completely Handled" := true;
            WarehouseRequest.Modify();
        end;

        OnBeforeCreatedPostedDocumentBeforePost(CreatedPostedDocumentBeforePost);
        if CreatedPostedDocumentBeforePost then
            CreatePostedDocument(BETFNAdviceHeader, true);

        PostNegAdj(BETFNAdviceHeader, SkipCheckQtyToReceive);

        if not CreatedPostedDocumentBeforePost then
            CreatePostedDocument(BETFNAdviceHeader, true);

        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetRange("Document No.", BETFNAdviceHeader."No.");
        if not BETFNAdviceLine.IsEmpty() then
            BETFNAdviceLine.DeleteAll();
        AdviceHeaderRecordRef.GetTable(BETFNAdviceHeader);
        BETFNFashionDocumentMgt.RemoveDocumentsEx(AdviceHeaderRecordRef, false);
        BETFNAdviceHeader.Delete();

        OnAfterFinishAdvice(BETFNAdviceHeader);
    end;

    /// <summary>
    /// Create Warehouse Receipt from Advice
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    /// <param name="AskConfirm">Boolean.</param>
    procedure CreateWhsReceiptFromAdviceOrder(BETFNAdviceHeader: Record "BET FN Advice Header"; AskConfirm: Boolean)
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseRequest: Record "Warehouse Request";
        BETFNGetSourceAdvices: Report "BET FN Get Source Advices";
        ConfirmManagement: Codeunit "Confirm Management";
        WhseReceiptCreated: Boolean;
        CancelledByUserErr: Label 'Canceled by user.';
        CreateWhseRecQst: Label 'Would you like to create a whs. receipt for advice %1?', Comment = '%1';
    begin
        if AskConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateWhseRecQst, BETFNAdviceHeader."No."), false) then
                Error(CancelledByUserErr);

        FindWarehouseRequestForAdvice_FN(WarehouseRequest, BETFNAdviceHeader);

        if WarehouseRequest.IsEmpty() then
            WhseReceiptCreated := false;

        Clear(BETFNGetSourceAdvices);
        BETFNGetSourceAdvices.UseRequestPage(false);
        BETFNGetSourceAdvices.SetTableView(WarehouseRequest);
        BETFNGetSourceAdvices.SetHideDialog(true);
        BETFNGetSourceAdvices.RunModal();
        WhseReceiptCreated := true;

        if AskConfirm then begin
            BETFNGetSourceAdvices.ShowReceiptDialog();
            if WhseReceiptCreated then begin
                BETFNGetSourceAdvices.GetLastReceiptHeader(WarehouseReceiptHeader);
                Page.Run(Page::"Warehouse Receipt", WarehouseReceiptHeader);
            end;
        end;
    end;

    /// <summary>
    /// Get Unit Cost (LCY)
    /// </summary>
    /// <param name="Orderno">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="VariantCode">Code[10].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetUnitCostLCY(Orderno: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]): Decimal
    var
        ItemVariant: Record "Item Variant";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseLine: Record "Purchase Line";
        ValueEntry: Record "Value Entry";
        UnitCostLCY: Decimal;
        IsHandled: Boolean;
        NoPurchaseLineFoundErr: Label 'No purchase line found for item %1, colour %2, size run %3, size %4 order %5 %6.', Comment = '%1: item, %2: colour, %3: size run, %4: size, %5: order, %6: order';
    begin
        OnBeforeGetUnitCostLCY(Orderno, ItemNo, VariantCode, UnitCostLCY, IsHandled);
        if IsHandled then
            exit(UnitCostLCY);

        ItemVariant.Get(ItemNo, VariantCode);

        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", Type, "No.");
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", Orderno);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", ItemNo);
        PurchaseLine.SetRange("Variant Code", VariantCode);
        PurchaseLine.SetFilter("Quantity Received", '>%1', 0);
        if PurchaseLine.FindFirst() then begin
            PurchRcptLine.Reset();
            PurchRcptLine.SetCurrentKey("Order No.", "Order Line No.");
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.SetFilter(Quantity, '>%1', 0);
            if PurchRcptLine.FindFirst() then begin
                ValueEntry.Reset();
                ValueEntry.SetCurrentKey("Item Ledger Entry No.", "Entry Type");
                ValueEntry.SetRange("Item Ledger Entry No.", PurchRcptLine."Item Rcpt. Entry No.");
                ValueEntry.SetRange("Entry Type", ValueEntry."Entry Type"::"Direct Cost");  //keine zusätzlichen Kosten etc.!
                ValueEntry.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)");
                UnitCostLCY := ((ValueEntry."Cost Amount (Actual)" + ValueEntry."Cost Amount (Expected)") / PurchRcptLine.Quantity);
            end else
                UnitCostLCY := PurchaseLine."BET FN Amount LCY" / PurchaseLine.Quantity;

            exit(UnitCostLCY);
        end else
            Error(NoPurchaseLineFoundErr, ItemNo, ItemVariant."BET FN Colour", ItemVariant."BET FN Size Run", ItemVariant."BET FN Size", ItemVariant.Code, Orderno);
        exit(UnitCostLCY);
    end;

    /// <summary>
    /// Finish Advice after Posting Warehouse Receipt
    /// </summary>
    /// <param name="PostedWhseReceiptHeader">Record "Posted Whse. Receipt Header".</param>
    procedure FinishAdviceAfterPostingWhsReceipt(PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header")
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNPstdAdvcWhseRcptNo: Query "BET FN Pstd Advc Whse Rcpt No";
    begin
        if PostedWhseReceiptHeader."BET FN Create Advice" then
            exit;

        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Finish Advice automatically" then
            exit;

        Clear(BETFNPstdAdvcWhseRcptNo);
        BETFNPstdAdvcWhseRcptNo.SetFilter(PostedWhsRecNo_Filter, PostedWhseReceiptHeader."No.");
        BETFNPstdAdvcWhseRcptNo.SetFilter(PostedWhsRecSourceType_Filter, Format(Database::"BET FN Advice Line"));
        BETFNPstdAdvcWhseRcptNo.Open();
        while BETFNPstdAdvcWhseRcptNo.Read() do
            if BETFNAdviceHeader.Get(BETFNPstdAdvcWhseRcptNo.Source_No) then begin
                BETFNAdviceHeader.CalcFields("Qty. Outstanding");
                if BETFNAdviceHeader."Qty. Outstanding" = 0 then
                    FinishAdvice(BETFNAdviceHeader, false);
            end;
        BETFNPstdAdvcWhseRcptNo.Close();
    end;

    /// <summary>
    /// Update Order Type in Advice
    /// </summary>
    /// <param name="BETFNAdviceHeader">VAR Record "BET FN Advice Header".</param>
    procedure UpdateOrderTypeAdvHeader(var BETFNAdviceHeader: Record "BET FN Advice Header")
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        TempBETFNOrderType: Record "BET FN Order Type" temporary;
    begin
        BETFNAdviceHeader."Order Type (variable)" := '';

        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetRange("Document No.", BETFNAdviceHeader."No.");
        if BETFNAdviceLine.Find('-') then
            repeat
                if not TempBETFNOrderType.Get(TempBETFNOrderType.Type::Purchase, BETFNAdviceLine."Order Type (variable)") then begin
                    TempBETFNOrderType.Init();
                    TempBETFNOrderType.Type := TempBETFNOrderType.Type::Purchase;
                    TempBETFNOrderType.Code := BETFNAdviceLine."Order Type (variable)";
                    TempBETFNOrderType.Insert();

                    if BETFNAdviceHeader."Order Type (variable)" = '' then
                        BETFNAdviceHeader."Order Type (variable)" := BETFNAdviceLine."Order Type (variable)"
                    else
                        if StrLen(BETFNAdviceHeader."Order Type (variable)" + ' ; ' + BETFNAdviceLine."Order Type (variable)")
                          <= MaxStrLen(BETFNAdviceHeader."Order Type (variable)")
                        then
                            BETFNAdviceHeader."Order Type (variable)" := CopyStr(BETFNAdviceHeader."Order Type (variable)" +
                                                        ' ; ' + BETFNAdviceLine."Order Type (variable)", 1, MaxStrLen(BETFNAdviceHeader."Order Type (variable)"));
                end;
            until BETFNAdviceLine.Next() = 0;
        BETFNAdviceHeader.Modify();
    end;

    /// <summary>
    /// Navigate
    /// </summary>
    /// <param name="PostingDate">Date.</param>
    /// <param name="DocumentNo">Code[20].</param>
    procedure Navigate(PostingDate: Date; DocumentNo: Code[20])
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc(PostingDate, DocumentNo);
        NavigateForm.Run();
    end;

    /// <summary>
    /// Check existing Advice Line by delete Purchase Line
    /// </summary>
    /// <param name="PurchaseLine">Record "Purchase Line".</param>
    procedure CheckIfDeleteOrderLine(PurchaseLine: Record "Purchase Line")
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        AdviceLineExistsErr: Label 'Min. one adviceline existing (advice: %1 Adviceline: %2)', Comment = '%1, %2';
    begin
        // Check if advice line exists
        if PurchaseLine."Document Type" <> PurchaseLine."Document Type"::Order then
            exit;

        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetCurrentKey("Source No.", "Source Line No.");
        BETFNAdviceLine.SetRange("Source No.", PurchaseLine."Document No.");
        BETFNAdviceLine.SetRange("Source Line No.", PurchaseLine."Line No.");
        if BETFNAdviceLine.FindFirst() then
            Error(AdviceLineExistsErr, BETFNAdviceLine."Document No.", BETFNAdviceLine."Line No.");
    end;

    /// <summary>
    /// Set Global Warehouse Receipt Header
    /// </summary>
    /// <param name="WarehouseReceiptHeader">Record "Warehouse Receipt Header".</param>
    procedure SetWhseReceiptHeader(WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        WarehouseReceiptHeaderGlobal := WarehouseReceiptHeader;
        IsCalledFromWhseRcptPosting := true;
    end;

    /// <summary>
    /// Update Statistic Tables
    /// </summary>
    /// <param name="ItemLedgerEntry">Record "Item Ledger Entry".</param>
    procedure UpdateStatisticTables(ItemLedgerEntry: Record "Item Ledger Entry")
    var
        BETFNReceiptDifference: Record "BET FN Receipt Difference";
    begin
        if ItemLedgerEntry."BET FN Receipt Correction" then begin
            ItemLedgerEntry.TestField("BET FN Origin Purchase Ord No");

            BETFNReceiptDifference.Reset();
            BETFNReceiptDifference.Init();
            BETFNReceiptDifference."Entry No." := 0; //Increment OnInsert
            BETFNReceiptDifference."Posting Date" := ItemLedgerEntry."Posting Date";
            BETFNReceiptDifference.Validate("Order No.", ItemLedgerEntry."BET FN Origin Purchase Ord No");
            BETFNReceiptDifference."Item No." := ItemLedgerEntry."Item No.";
            BETFNReceiptDifference."Variant Code" := ItemLedgerEntry."Variant Code";
            BETFNReceiptDifference."Correction Quantity" := ItemLedgerEntry.Quantity;
            BETFNReceiptDifference."Entry Type" := ItemLedgerEntry."Entry Type";
            BETFNReceiptDifference."Source Item Ledg. Entry No." := ItemLedgerEntry."Entry No.";

            OnBeforeInsertReceiptDifferences(BETFNReceiptDifference, ItemLedgerEntry);
            BETFNReceiptDifference.Insert(true);
        end;
    end;

    /// <summary>
    /// Check Uncanceled Advice exists
    /// </summary>
    /// <param name="PurchRcptLine">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="PostedWhseReceiptLine">Record "Posted Whse. Receipt Line".</param>
    /// <param name="PostedWhseRcptLineFound">Boolean.</param>
    /// <param name="DocLineNo">Integer.</param>
    procedure CheckForUncanceledAdvice(var PurchRcptLine: Record "Purch. Rcpt. Line"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; PostedWhseRcptLineFound: Boolean; DocLineNo: Integer)
    var
        ReceiptBelongsToAdviceErr: Label 'For Receipt %1 belongs to an Advice. Please use the Cancel function at Advice.', Comment = '%1';
    begin
        // Prüfen, ob nicht stornierte Avise existieren
        if PostedWhseRcptLineFound then
            if CheckUncanceledAdviceExists(PostedWhseReceiptLine) then
                Error(ReceiptBelongsToAdviceErr, PurchRcptLine."Document No.");
    end;

    /// <summary>
    /// Check if uncanceled Advice exists
    /// </summary>
    /// <param name="PostedWhseReceiptLine"></param>
    /// <returns></returns>
    local procedure CheckUncanceledAdviceExists(PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"): Boolean
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
    begin
        // Prüfen, ob unstornierte Aviszeile existiert
        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetRange("Posted Whse. Receipt No.", PostedWhseReceiptLine."No.");
        if not BETFNAdviceLine.FindFirst() then
            exit(false);

        if not BETFNAdviceLine.Canceled then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Show Advice Lines
    /// </summary>
    /// <param name="SourceType">Integer.</param>
    /// <param name="SourceSubType">Option.</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="SourceLineNo">Integer.</param>
    /// <param name="SourceSubLineNo">Integer.</param>
    procedure RunAdviceLinesLookup(SourceType: Integer; SourceSubType: Option; SourceNo: Code[20]; SourceLineNo: Integer; SourceSubLineNo: Integer)
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        BETFNAdviceLines: Page "BET FN Advice Lines";
    begin
        case SourceType of
            Database::"BET FN Advice Line":
                begin
                    BETFNAdviceLine.Reset();
                    BETFNAdviceLine.SetRange("Document No.", SourceNo);
                    BETFNAdviceLine.SetRange("Line No.", SourceLineNo);
                    BETFNAdviceLines.SetTableView(BETFNAdviceLine);
                    BETFNAdviceLines.RunModal();
                end;
        end;
    end;

    /// <summary>
    /// Sets the "Create Advice" flag after location code validation on a warehouse receipt header
    /// </summary>
    /// <param name="WarehouseReceiptHeader">VAR Record "Warehouse Receipt Header".</param>
    /// <param name="xWarehouseReceiptHeader">VAR Record "Warehouse Receipt Header".</param>
    procedure SetCreateAdviceFlagOnValidate(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var xWarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        if (WarehouseReceiptHeader."Location Code" <> xWarehouseReceiptHeader."Location Code")
            and (WarehouseReceiptHeader."Location Code" <> '') then
            SetCreateAdviceFlag(WarehouseReceiptHeader);
    end;

    /// <summary>
    /// Sets the "Create Advice" flag on a warehouse receipt header
    /// </summary>
    /// <param name="WarehouseReceiptHeader">VAR Record "Warehouse Receipt Header".</param>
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
    /// <param name="WarehouseReceiptHeader">VAR Record "Warehouse Receipt Header".</param>
    procedure CreateNotificationIfAdviceLocAssigned(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        Location: Record Location;
        MyNotification: Notification;
        AdviceLocationMsg: Label 'A target advice location %1 is assigned to the location %2.', Comment = '%1 %2';
    begin
        if WarehouseReceiptHeader."BET FN Create Advice" = false then begin
            Location.Get(WarehouseReceiptHeader."Location Code");
            if Location."BET FN Advice Def Target Loc" <> '' then begin
                MyNotification.Message(StrSubstNo(AdviceLocationMsg, Location."BET FN Advice Def Target Loc", WarehouseReceiptHeader."Location Code"));
                MyNotification.Send();
            end;
        end;
    end;

    /// <summary>
    /// Find Warehouse Request for Advice
    /// </summary>
    /// <param name="WarehouseRequest"></param>
    /// <param name="BETFNAdviceHeader"></param>
    local procedure FindWarehouseRequestForAdvice_FN(var WarehouseRequest: Record "Warehouse Request"; BETFNAdviceHeader: Record "BET FN Advice Header")
    begin
        BETFNAdviceHeader.TestField(BETFNAdviceHeader.Status, BETFNAdviceHeader.Status::Created);
        WarehouseRequest.SetRange(Type, WarehouseRequest.Type::Inbound);
        WarehouseRequest.SetRange("Source Type", Database::"BET FN Advice Line");
        WarehouseRequest.SetRange("Source Subtype", 0);
        WarehouseRequest.SetRange("Source No.", BETFNAdviceHeader."No.");
        WarehouseRequest.SetRange("Document Status", WarehouseRequest."Document Status"::Released);
        GetRequireReceiveRqst_FN(WarehouseRequest);

    end;

    /// <summary>
    /// Get Require Receive Request
    /// </summary>
    /// <param name="WarehouseRequest"></param>
    local procedure GetRequireReceiveRqst_FN(var WarehouseRequest: Record "Warehouse Request")
    var
        Location: Record Location;
        LocationCode: Text;
    begin
        if WarehouseRequest.FindSet() then begin
            repeat
                if Location.RequireReceive(WarehouseRequest."Location Code") then
                    LocationCode += WarehouseRequest."Location Code" + '|';
            until WarehouseRequest.Next() = 0;
            if LocationCode <> '' then begin
                LocationCode := CopyStr(LocationCode, 1, StrLen(LocationCode) - 1);
                if LocationCode[1] = '|' then
                    LocationCode := '''''' + LocationCode;
            end;
            WarehouseRequest.SetFilter("Location Code", LocationCode);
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetUnitCostLCY(OrderNo: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; var UnitCostLCY: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatedPostedDocumentBeforePost(var CreatedPostedDocumentBeforePost: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateAdvDocFromPostedWhseRcptTestfields(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var Location: Record Location; var SkipDefaultFnTestFields: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateOrFindAdvHdrBeforeTestfields(PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; Location: Record Location; var SkipDefaultFnTestFields: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostReceiveTransferAdvLineNegativeOutstQty(BETFNAdviceHeader: Record "BET FN Advice Header"; var BETFNAdviceLine2: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostReceiveTransferAdvLinePositiveOutstQty(BETFNAdviceHeader: Record "BET FN Advice Header"; var BETFNAdviceLine2: Record "BET FN Advice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateAdviceHeaderOnBeforeFindAdvice(PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var BETFNAdviceHeader: Record "BET FN Advice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePostedDocument(BETFNPostedAdviceHeader: Record "BET FN Posted Advice Header"; AdviceHeader: Record "BET FN Advice Header"; Finish: Boolean)
    begin
    end;
}

