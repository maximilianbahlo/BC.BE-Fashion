codeunit 5079345 "TransferOrder-Without Transfer"
{
    // Fashion NOS: alte Funktion (UpdateReplacement) gelöscht
    // Fashion WHS PSB - Warehouse Entries im Stapel buchen
    // 
    // BEDAV MTH 26.04.13 Keine akt. Artikelposten, wenn Umlagerung aus Sollbestandsnachsortierung
    // BEDAV USC 11.10.13 in Funktion PostItemJnlLine auch Feld "Dimension Set ID" füllen
    // Fashion DIM FL 29.09.14 DIM vom Lagerort
    // Fashion FL 29.09.14 Brutto VK-Preis
    // BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe mit durchbuchen
    // BEDAV TK 30.06.2015 Ticket 459 Sourcefelder durchbuchen
    // BEDAV TK 08.07.2015 Ticket 459 Sourcefelder durchbuchen
    // BEDAV SF 30.05.16 Source Felder auf Köpfe
    // Fashion BEDAV TJ 08.02.17 Innercompany Umlagerungen, die über VK- und EK-Rechnung gehen müssen
    // beterna DAN 08.11.17 Artikelpostenverbindung für Umlagerungseingang schreiben und Reservierungsposten löschen nach Buchung
    // beterna USC 21.03.18 notwendige Anpassungen nach Upgrade auf NAV 2018
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert
    // beterna CLI 04.07.2019 Code-Isolierung: FN-Code auskommentiert

    Permissions = TableData "Item Entry Relation" = i;
    TableNo = "Transfer Header";

    trigger OnRun()
    var
        InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
        Inbound_L: Boolean;
    begin
        //Fashion BEDAV TJ 08.02.17...
        PostAsSales_G := InnercompanyPostingMgt_LC.IsSalesNeeded(Rec, Inbound_L, 2); //2 = Without Transit

        if PostAsSales_G then
            //Innercompany Umlagerungen, die über VK- und EK-Rechnung gehen müssen --> Location mit Umlagerung über Rechnung
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(Rec, Inbound_L, 2);    //2 = Without Transit
        //...Fashion BEDAV TJ 08.02.17

        FashionPostShipment(Rec);
    end;

    var
        InvtSetup_GT: Record "Inventory Setup";
        InventoryPostingSetup_GT: Record "Inventory Posting Setup";
        TransShptHeader_GT: Record "Transfer Shipment Header";
        TransShptLine_GT: Record "Transfer Shipment Line";
        TransHeader_GT: Record "Transfer Header";
        TransLine_GT: Record "Transfer Line";
        TransLine2_GT: Record "Transfer Line";
        Location_GT: Record Location;
        ItemJnlLine_GT: Record "Item Journal Line";
        TempWhseSplitSpecification_GT: Record "Tracking Specification" temporary;
        TempHandlingSpecification_GT: Record "Tracking Specification" temporary;
        WhseRqst_GT: Record "Warehouse Request";
        WhseShptHeader_GT: Record "Warehouse Shipment Header";
        TempWhseShptHeader_GT: Record "Warehouse Shipment Header" temporary;
        WhseShptLine_GT: Record "Warehouse Shipment Line";
        PostedWhseShptHeader_GT: Record "Posted Whse. Shipment Header";
        PostedWhseShptLine_GT: Record "Posted Whse. Shipment Line";
        NoSeriesLine_GT: Record "No. Series Line";
        GLEntry_GT: Record "G/L Entry";
        TransRcptHeader_GT: Record "Transfer Receipt Header";
        TransRcptLine_GT: Record "Transfer Receipt Line";
        TransferHeader_GT: Record "Transfer Header";
        WhseJournalLine_GTT: Record "Warehouse Journal Line" temporary;
        ItemEntryRelation_GTT: Record "Item Entry Relation" temporary;
        ItemJnlPostLine_GC: Codeunit "Item Jnl.-Post Line";
        ReserveTransLine_GC: Codeunit "Transfer Line-Reserve";
        WhsePostShpt_GC: Codeunit "Whse.-Post Shipment";
        WhseTransferRelease_GC: Codeunit "Whse.-Transfer Release";
        InvtAdjmt_GC: Codeunit "Inventory Adjustment";
        SourceCode_G: Code[10];
        HideValidationDialog_G: Boolean;
        OriginalQuantity_G: Decimal;
        OriginalQuantityBase_G: Decimal;
        Window_G: Dialog;
        WhseShip_G: Boolean;
        WhsePosting_G: Boolean;
        InvtPickPutaway_G: Boolean;
        WhseReference_G: Integer;
        PostAsSales_G: Boolean;
        OrderMustBeCompleteShipmentErr: Label 'This order must be a complete shipment.';
        NothingToPostErr: Label 'There is nothing to post.';
        WhseHandlingRequiredForTransferOrderErr: Label 'Warehouse handling is required for Transfer order = %1, %2 = %3.', Comment = '%1 %2 %3';
        PostingTransferLinesLbl: Label 'Posting transfer lines     #2######';
        TransferOrderLbl: Label 'Transfer Order %1', Comment = '%1';

    [Scope('OnPrem')]
    procedure FashionPostShipment(var Rec_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
        SourceCodeSetup_LT: Record "Source Code Setup";
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        UpdateAnalysisView_LC: Codeunit "Update Analysis View";
        UpdateItemAnalysisView_LC: Codeunit "Update Item Analysis View";
        WHSPostWhseJnlLineBatch_LC: Codeunit "WHS Post Mgt.";
        LineCount_L: Integer;
        NextLineNo_L: Integer;
    begin
        if Rec_PT.Status = Rec_PT.Status::Open then begin
            Codeunit.Run(Codeunit::"Release Transfer Document", Rec_PT);
            Rec_PT.Status := Rec_PT.Status::Open;
            Rec_PT.Modify();
            Rec_PT.Status := Rec_PT.Status::Released;
        end;

        // Fashion WHS PSB...
        WhseJournalLine_GTT.DeleteAll();
        TransferHeader_GT := Rec_PT;
        // ...Fashion WHS PSB

        ItemEntryRelation_GTT.DeleteAll();  // beterna DAN 08.11.17

        TransHeader_GT := Rec_PT;
        TransHeader_GT.SetHideValidationDialog(HideValidationDialog_G);

        with TransHeader_GT do begin
            TestField("Transfer-from Code");
            TestField("Transfer-to Code");

            // Fashion WHS PSB...
            // IF ("Transfer-from Code" <> '') AND
            // ("Transfer-from Code" = "Transfer-to Code")
            // THEN
            // ERROR
            // (Text000_G,
            // "No.",FIELDCAPTION("Transfer-from Code"),FIELDCAPTION("Transfer-to Code"));
            // ...Fashion WHS PSB

            TestField("In-Transit Code", '');
            TestField(Status, Status::Released);

            // Fashion WHS PSB...
            WHSPostWhseJnlLineBatch_LC.TransOrderPostWithoutTransPreparePosting(TransHeader_GT);
            // ...Fashion WHS PSB

            TestField("Posting Date");

            // PostWhs...
            WhseReference_G := "Posting from Whse. Ref.";
            "Posting from Whse. Ref." := 0;
            // ...PostWhs

            if ("Shipping Advice" = "Shipping Advice"::Complete) then
                if not GetShippingAdvice() then
                    Error(OrderMustBeCompleteShipmentErr);

            TransLine_GT.Reset();
            TransLine_GT.SetRange("Document No.", "No.");
            TransLine_GT.SetRange("Derived From Line No.", 0);
            TransLine_GT.SetFilter(Quantity, '<>0');
            TransLine_GT.SetFilter("Qty. to Ship", '<>0');
            if not TransLine_GT.Find('-') then
                Error(NothingToPostErr);

            // PostWhs...
            WhseShip_G := TempWhseShptHeader_GT.Find('-');
            InvtPickPutaway_G := WhseReference_G <> 0;

            // Fashion WHS PSB...
            // IF NOT (WhseShip_G OR InvtPickPutaway_G) THEN
            // CheckWarehouse(TransLine_GT);
            // ...Fashion WHS PSB

            // ...PostWhs

            GetLocation("Transfer-from Code");

            // PostWhs...
            if Location_GT."Bin Mandatory" and not (WhseShip_G or InvtPickPutaway_G) then
                WhsePosting_G := true;
            // ...PostWhs

            Window_G.Open(
              '#1#################################\\' +
              PostingTransferLinesLbl);

            Window_G.Update(1, StrSubstNo(TransferOrderLbl, "No."));

            SourceCodeSetup_LT.Get();
            SourceCode_G := SourceCodeSetup_LT.Transfer;
            InvtSetup_GT.Get();
            InvtSetup_GT.TestField("Posted Transfer Shpt. Nos.");
            InventoryPostingSetup_GT.SetRange("Location Code", "Transfer-from Code");
            InventoryPostingSetup_GT.Find('-');
            InventoryPostingSetup_GT.SetRange("Location Code", "Transfer-to Code");
            InventoryPostingSetup_GT.Find('-');

            if RecordLevelLocking() then begin
                NoSeriesLine_GT.LockTable();
                if NoSeriesLine_GT.Find('+') then;
                if InvtSetup_GT."Automatic Cost Posting" then begin
                    GLEntry_GT.LockTable();
                    if GLEntry_GT.Find('+') then;
                end;
            end;

            // Insert shipment header
            PostedWhseShptHeader_GT.LockTable();     // PostWhs
            TransShptHeader_GT.LockTable();
            TransShptHeader_GT.Init();
            TransShptHeader_GT."Transfer-from Code" := "Transfer-from Code";
            TransShptHeader_GT."Transfer-from Name" := "Transfer-from Name";
            TransShptHeader_GT."Transfer-from Name 2" := "Transfer-from Name 2";
            TransShptHeader_GT."Transfer-from Address" := "Transfer-from Address";
            TransShptHeader_GT."Transfer-from Address 2" := "Transfer-from Address 2";
            TransShptHeader_GT."Transfer-from Post Code" := "Transfer-from Post Code";
            TransShptHeader_GT."Transfer-from City" := "Transfer-from City";
            TransShptHeader_GT."Transfer-from County" := "Transfer-from County";
            TransShptHeader_GT."Trsf.-from Country/Region Code" := "Trsf.-from Country/Region Code";
            TransShptHeader_GT."Transfer-from Contact" := "Transfer-from Contact";
            TransShptHeader_GT."Transfer-to Code" := "Transfer-to Code";
            TransShptHeader_GT."Transfer-to Name" := "Transfer-to Name";
            TransShptHeader_GT."Transfer-to Name 2" := "Transfer-to Name 2";
            TransShptHeader_GT."Transfer-to Address" := "Transfer-to Address";
            TransShptHeader_GT."Transfer-to Address 2" := "Transfer-to Address 2";
            TransShptHeader_GT."Transfer-to Post Code" := "Transfer-to Post Code";
            TransShptHeader_GT."Transfer-to City" := "Transfer-to City";
            TransShptHeader_GT."Transfer-to County" := "Transfer-to County";
            TransShptHeader_GT."Trsf.-to Country/Region Code" := "Trsf.-to Country/Region Code";
            TransShptHeader_GT."Transfer-to Contact" := "Transfer-to Contact";
            TransShptHeader_GT."Transfer Order Date" := "Posting Date";
            TransShptHeader_GT."Posting Date" := "Posting Date";
            TransShptHeader_GT."Shipment Date" := "Shipment Date";
            TransShptHeader_GT."Receipt Date" := "Receipt Date";
            TransShptHeader_GT."Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
            TransShptHeader_GT."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
            TransShptHeader_GT."Dimension Set ID" := "Dimension Set ID";
            TransShptHeader_GT."Transfer Order No." := "No.";
            TransShptHeader_GT."External Document No." := "External Document No.";
            TransShptHeader_GT."In-Transit Code" := "In-Transit Code";    // hier leer
            TransShptHeader_GT."Shipping Agent Code" := "Shipping Agent Code";
            TransShptHeader_GT."Shipping Agent Service Code" := "Shipping Agent Service Code";
            TransShptHeader_GT."Shipment Method Code" := "Shipment Method Code";
            TransShptHeader_GT."Transaction Type" := "Transaction Type";
            TransShptHeader_GT."Transport Method" := "Transport Method";
            TransShptHeader_GT."Entry/Exit Point" := "Entry/Exit Point";
            TransShptHeader_GT.Area := Area;
            TransShptHeader_GT."Transaction Specification" := "Transaction Specification";
            TransShptHeader_GT."No. Series" := InvtSetup_GT."Posted Transfer Shpt. Nos.";

            //BEDAV SF 30.05.16 ...
            TransShptHeader_GT."Source Type" := "Source Type";
            TransShptHeader_GT."Source Subtype" := "Source Subtype";
            TransShptHeader_GT."Source No." := "Source No.";
            //...BEDAV SF 30.05.16

            // Fashion WHS PSB...
            TransShptHeader_GT."Creation Date" := "Creation Date";
            TransShptHeader_GT."Creation Time" := "Creation Time";

            if ("Shipping No." <> '') then
                TransShptHeader_GT."No." := "Shipping No."
            else
                // ...Fashion WHS PSB

                TransShptHeader_GT."No." :=
            NoSeriesMgt_LC.GetNextNo(
              InvtSetup_GT."Posted Transfer Shpt. Nos.", "Posting Date", true);

            // Fashion WHS PSB...
            TransShptHeader_GT."Creation From User" := "Creation From User";
            TransShptHeader_GT."Creation Date" := "Creation Date";

            TransShptHeader_GT."Transfer-from Zone Code" := "Transfer-from Zone Code";
            TransShptHeader_GT."Transfer-to Zone Code" := "Transfer-to Zone Code";
            // ...Fashion WHS PSB

            TransShptHeader_GT."Gen. Bus. Posting Group" := "Gen. Bus. Posting Group";  // BEDAV CZ 22.04.15



            TransShptHeader_GT.Insert();

            if InvtSetup_GT."Copy Comments Order to Shpt." then
                CopyCommentLines(1, 2, "No.", TransShptHeader_GT."No.");

            // PostWhs...
            if WhseShip_G then begin
                WhseShptHeader_GT.Get(TempWhseShptHeader_GT."No.");
                WhsePostShpt_GC.CreatePostedShptHeader(PostedWhseShptHeader_GT, WhseShptHeader_GT, TransShptHeader_GT."No.", "Posting Date");
            end;
            // ...PostWhs

            // Insert shipment lines
            LineCount_L := 0;
            // PostWhs...
            if WhseShip_G then
                PostedWhseShptLine_GT.LockTable();
            if InvtPickPutaway_G then
                WhseRqst_GT.LockTable();
            // ...PostWhs

            TransShptLine_GT.LockTable();
            TransLine_GT.SetRange(Quantity);
            TransLine_GT.SetRange("Qty. to Ship");
            if TransLine_GT.Find('-') then
                repeat
                    LineCount_L := LineCount_L + 1;
                    Window_G.Update(2, LineCount_L);

                    if TransLine_GT."Item No." <> '' then begin
                        Item_LT.Get(TransLine_GT."Item No.");
                        Item_LT.TestField(Blocked, false);
                    end;

                    TransShptLine_GT.Init();
                    TransShptLine_GT."Document No." := TransShptHeader_GT."No.";
                    TransShptLine_GT."Line No." := TransLine_GT."Line No.";
                    TransShptLine_GT."Item No." := TransLine_GT."Item No.";
                    TransShptLine_GT.Description := TransLine_GT.Description;
                    TransShptLine_GT.Quantity := TransLine_GT."Qty. to Ship";
                    TransShptLine_GT."Unit of Measure" := TransLine_GT."Unit of Measure";
                    TransShptLine_GT."Shortcut Dimension 1 Code" := TransLine_GT."Shortcut Dimension 1 Code";
                    TransShptLine_GT."Shortcut Dimension 2 Code" := TransLine_GT."Shortcut Dimension 2 Code";
                    TransShptLine_GT."Dimension Set ID" := TransLine_GT."Dimension Set ID";

                    // Fahion DIM FL 29.09.14...
                    TransShptLine_GT."New Shortcut Dimension 1 Code" := TransLine_GT."New Shortcut Dimension 1 Code";
                    TransShptLine_GT."New Shortcut Dimension 2 Code" := TransLine_GT."New Shortcut Dimension 2 Code";
                    TransShptLine_GT."Transit Shortcut Dim. 1 Code" := TransLine_GT."Transit Shortcut Dim. 1 Code";
                    TransShptLine_GT."Transit Shortcut Dim. 2 Code" := TransLine_GT."Transit Shortcut Dim. 2 Code";
                    TransShptLine_GT."New Dimension Set ID" := TransLine_GT."New Dimension Set ID";
                    TransShptLine_GT."Transit Dimension Set ID" := TransLine_GT."Transit Dimension Set ID";
                    // ...Fahion DIM FL 29.09.14

                    TransShptLine_GT."Gen. Prod. Posting Group" := TransLine_GT."Gen. Prod. Posting Group";
                    TransShptLine_GT."Inventory Posting Group" := TransLine_GT."Inventory Posting Group";
                    TransShptLine_GT."Quantity (Base)" := TransLine_GT."Qty. to Ship (Base)";
                    TransShptLine_GT."Qty. per Unit of Measure" := TransLine_GT."Qty. per Unit of Measure";
                    TransShptLine_GT."Unit of Measure Code" := TransLine_GT."Unit of Measure Code";
                    TransShptLine_GT."Gross Weight" := TransLine_GT."Gross Weight";
                    TransShptLine_GT."Net Weight" := TransLine_GT."Net Weight";
                    TransShptLine_GT."Unit Volume" := TransLine_GT."Unit Volume";
                    TransShptLine_GT."Variant Code" := TransLine_GT."Variant Code";
                    TransShptLine_GT."Units per Parcel" := TransLine_GT."Units per Parcel";
                    TransShptLine_GT."Description 2" := TransLine_GT."Description 2";
                    TransShptLine_GT."Transfer Order No." := TransLine_GT."Document No.";
                    TransShptLine_GT."Shipment Date" := TransLine_GT."Shipment Date";
                    TransShptLine_GT."Shipping Agent Code" := TransLine_GT."Shipping Agent Code";
                    TransShptLine_GT."Shipping Agent Service Code" := TransLine_GT."Shipping Agent Service Code";
                    TransShptLine_GT."In-Transit Code" := TransLine_GT."In-Transit Code";
                    TransShptLine_GT."Transfer-from Code" := TransLine_GT."Transfer-from Code";
                    TransShptLine_GT."Transfer-to Code" := TransLine_GT."Transfer-to Code";
                    TransShptLine_GT."Transfer-from Bin Code" := TransLine_GT."Transfer-from Bin Code";
                    TransShptLine_GT."Shipping Time" := TransLine_GT."Shipping Time";
                    TransShptLine_GT."Item Category Code" := TransLine_GT."Item Category Code";
                    //TransShptLine_GT."Product Group Code" := TransLine_GT."Product Group Code";  // beterna CLI 09.12.2018
                    TransShptLine_GT."Ident Numbers Type" := TransLine_GT."Ident Numbers Type";
                    TransShptLine_GT."Size Run" := TransLine_GT."Size Run";
                    TransShptLine_GT.Size := TransLine_GT.Size;
                    TransShptLine_GT.Colour := TransLine_GT.Colour;
                    TransShptLine_GT."EAN-Code" := TransLine_GT."EAN-Code";

                    // Fashion WHS PSB...
                    TransShptLine_GT."Item No. 2" := TransLine_GT."Item No. 2";
                    // ...Fashion WHS PSB

                    TransShptLine_GT."Gen. Bus. Posting Group" := TransLine_GT."Gen. Bus. Posting Group";     // BEDAV CZ 22.04.15

                    //BEDAV TK 30.06.2015 Ticket 459 Sourcefelder durchbuchen
                    TransShptLine_GT."Source Type" := TransLine_GT."Source Type";
                    TransShptLine_GT."Source Subtype" := TransLine_GT."Source Subtype";
                    TransShptLine_GT."Source No." := TransLine_GT."Source No.";
                    TransShptLine_GT."Source Line No." := TransLine_GT."Source Line No.";
                    TransShptLine_GT."Source Subline No." := TransLine_GT."Source Subline No.";
                    //ENDE 459


                    TransShptLine_GT."VAT Bus. Posting Gr. (Price)" := TransLine_GT."VAT Bus. Posting Gr. (Price)";
                    TransShptLine_GT."VAT Prod. Posting Group" := TransLine_GT."VAT Prod. Posting Group";

                    TransShptLine_GT."Retail Consigment Type" := TransLine_GT."Retail Consigment Type";   // BEDAV CZ 12.02.16

                    if TransLine_GT."Qty. to Ship" > 0 then begin
                        OriginalQuantity_G := TransLine_GT."Qty. to Ship";
                        OriginalQuantityBase_G := TransLine_GT."Qty. to Ship (Base)";

                        if not PostAsSales_G then  //Fashion BEDAV TJ 08.02.17
                            PostItemJnlLine(TransLine_GT, TransShptHeader_GT, TransShptLine_GT);

                        TransShptLine_GT."Item Shpt. Entry No." := InsertShptEntryRelation(TransShptLine_GT);
                        // PostWhs...
                        if WhseShip_G then begin
                            WhseShptLine_GT.SetCurrentKey(
                              "No.", "Source Type", "Source Subtype", "Source No.", "Source Line No.");
                            WhseShptLine_GT.SetRange("No.", WhseShptHeader_GT."No.");
                            WhseShptLine_GT.SetRange("Source Type", Database::"Transfer Line");
                            WhseShptLine_GT.SetRange("Source No.", TransLine_GT."Document No.");
                            WhseShptLine_GT.SetRange("Source Line No.", TransLine_GT."Line No.");
                            WhseShptLine_GT.Find('-');
                            WhseShptLine_GT.TestField("Qty. to Ship", TransShptLine_GT.Quantity);
                            WhsePostShpt_GC.CreatePostedShptLine(
                              WhseShptLine_GT, PostedWhseShptHeader_GT, PostedWhseShptLine_GT, TempWhseSplitSpecification_GT);
                        end;

                        // Fashion WHS PSB...
                        BEWarehouseSetup_LT.Get();
                        if not BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then
                            if WhsePosting_G then
                                PostWhseJnlLine(ItemJnlLine_GT, OriginalQuantity_G, OriginalQuantityBase_G);
                        // ...Fashion WHS PSB

                        // ...PostWhs
                    end;
                    TransShptLine_GT.Insert();

                until TransLine_GT.Next() = 0;

            InvtSetup_GT.Get();
            if InvtSetup_GT."Automatic Cost Adjustment" <>
               InvtSetup_GT."Automatic Cost Adjustment"::Never
            then begin
                InvtAdjmt_GC.SetProperties(true, InvtSetup_GT."Automatic Cost Posting");
                InvtAdjmt_GC.MakeMultiLevelAdjmt();
            end;

            // PostWhs...
            if WhseShip_G then
                WhseShptLine_GT.LockTable();
            // ...PostWhs
            TransLine_GT.LockTable();
            TransLine_GT.SetFilter(Quantity, '<>0');
            TransLine_GT.SetFilter("Qty. to Ship", '<>0');
            if TransLine_GT.Find('-') then begin
                NextLineNo_L := AssignLineNo(TransLine_GT."Document No.");
                repeat
                    if TransLine_GT."In-Transit Code" <> '' then begin
                        TransLine2_GT.Init();
                        TransLine2_GT := TransLine_GT;
                        TransLine2_GT."Transfer-from Code" := TransLine_GT."In-Transit Code";
                        TransLine2_GT."In-Transit Code" := '';
                        TransLine2_GT."Derived From Line No." := TransLine_GT."Line No.";
                        TransLine2_GT."Line No." := NextLineNo_L;
                        NextLineNo_L := NextLineNo_L + 10000;
                        TransLine2_GT.Quantity := TransLine_GT."Qty. to Ship";
                        TransLine2_GT."Quantity (Base)" := TransLine_GT."Qty. to Ship (Base)";
                        TransLine2_GT."Qty. to Ship" := TransLine2_GT.Quantity;
                        TransLine2_GT."Qty. to Ship (Base)" := TransLine2_GT."Quantity (Base)";
                        TransLine2_GT."Qty. to Receive" := TransLine2_GT.Quantity;
                        TransLine2_GT."Qty. to Receive (Base)" := TransLine2_GT."Quantity (Base)";
                        TransLine2_GT."Quantity Shipped" := 0;
                        TransLine2_GT."Qty. Shipped (Base)" := 0;
                        TransLine2_GT."Quantity Received" := 0;
                        TransLine2_GT."Qty. Received (Base)" := 0;
                        TransLine2_GT."Qty. in Transit" := 0;
                        TransLine2_GT."Qty. in Transit (Base)" := 0;
                        TransLine2_GT."Outstanding Quantity" := TransLine2_GT.Quantity;
                        TransLine2_GT."Outstanding Qty. (Base)" := TransLine2_GT."Quantity (Base)";
                        TransLine2_GT.Insert();

                        TransferTracking(TransLine_GT, TransLine2_GT, TransLine_GT."Qty. to Ship (Base)");
                    end;

                    TransLine_GT.Validate("Quantity Shipped", TransLine_GT."Quantity Shipped" + TransLine_GT."Qty. to Ship");

                    TransLine_GT.Modify();
                until TransLine_GT.Next() = 0;
            end;

            // PostWhs...
            if WhseShip_G then
                WhseShptLine_GT.LockTable();
            // ...PostWhs

            LockTable();
            // PostWhs...
            if WhseShip_G then begin
                WhsePostShpt_GC.PostUpdateWhseDocuments(WhseShptHeader_GT);
                TempWhseShptHeader_GT.Delete();
            end;
            // ...PostWhs
            "Last Shipment No." := TransShptHeader_GT."No.";
            FashionPostReceipt(TransHeader_GT);   // Fashion without Transit
            Modify();

            TransLine_GT.SetRange(Quantity);
            TransLine_GT.SetRange("Qty. to Ship");
            // beterna USC 21.03.18 notwendige Anpassungen nach Upgrade auf NAV 2018...
            if ShouldDeleteOneTransferOrder(TransLine_GT) then begin
                DeleteOneTransferOrder(TransHeader_GT, TransLine_GT);
                ProcessReceiptReservationEntry(TransHeader_GT);  // beterna DAN 08.11.17
            end else begin
                WhseTransferRelease_GC.Release(TransHeader_GT);   // PostWhs
                ReserveTransLine_GC.UpdateItemTrackingAfterPosting(TransHeader_GT, 0);
            end;
            // ...beterna USC 21.03.208
            Clear(WhsePostShpt_GC);           // PostWhs
            Clear(InvtAdjmt_GC);

            Window_G.Close();
        end;
        UpdateAnalysisView_LC.UpdateAll(0, true);
        UpdateItemAnalysisView_LC.UpdateAll(0, true);
        Rec_PT := TransHeader_GT;

        // Fashion WHS PSB...
        FashionWhsePosting(WhseJournalLine_GTT, TransferHeader_GT, true);
        // ...Fashion WHS PSB
    end;

    [Scope('OnPrem')]
    procedure FashionPostReceipt(var TransHeader_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        LineCount_L: Integer;
    begin
        with TransHeader_PT do begin
            TransLine_GT.Reset();
            TransLine_GT.SetRange("Document No.", "No.");
            TransLine_GT.SetRange("Derived From Line No.", 0);
            TransLine_GT.SetFilter(Quantity, '<>0');
            TransLine_GT.SetFilter("Qty. to Receive", '<>0');
            if not TransLine_GT.Find('-') then
                Error(NothingToPostErr);

            GetLocation("Transfer-to Code");

            // Insert receipt header
            TransRcptHeader_GT.LockTable();
            TransRcptHeader_GT.Init();
            TransRcptHeader_GT."Transfer-from Code" := "Transfer-from Code";
            TransRcptHeader_GT."Transfer-from Name" := "Transfer-from Name";
            TransRcptHeader_GT."Transfer-from Name 2" := "Transfer-from Name 2";
            TransRcptHeader_GT."Transfer-from Address" := "Transfer-from Address";
            TransRcptHeader_GT."Transfer-from Address 2" := "Transfer-from Address 2";
            TransRcptHeader_GT."Transfer-from Post Code" := "Transfer-from Post Code";
            TransRcptHeader_GT."Transfer-from City" := "Transfer-from City";
            TransRcptHeader_GT."Transfer-from County" := "Transfer-from County";
            TransRcptHeader_GT."Trsf.-from Country/Region Code" := "Trsf.-from Country/Region Code";
            TransRcptHeader_GT."Transfer-from Contact" := "Transfer-from Contact";
            TransRcptHeader_GT."Transfer-to Code" := "Transfer-to Code";
            TransRcptHeader_GT."Transfer-to Name" := "Transfer-to Name";
            TransRcptHeader_GT."Transfer-to Name 2" := "Transfer-to Name 2";
            TransRcptHeader_GT."Transfer-to Address" := "Transfer-to Address";
            TransRcptHeader_GT."Transfer-to Address 2" := "Transfer-to Address 2";
            TransRcptHeader_GT."Transfer-to Post Code" := "Transfer-to Post Code";
            TransRcptHeader_GT."Transfer-to City" := "Transfer-to City";
            TransRcptHeader_GT."Transfer-to County" := "Transfer-to County";
            TransRcptHeader_GT."Trsf.-to Country/Region Code" := "Trsf.-to Country/Region Code";
            TransRcptHeader_GT."Transfer-to Contact" := "Transfer-to Contact";
            TransRcptHeader_GT."Transfer Order Date" := "Posting Date";
            TransRcptHeader_GT."Posting Date" := "Posting Date";
            TransRcptHeader_GT."Shipment Date" := "Shipment Date";
            TransRcptHeader_GT."Receipt Date" := "Receipt Date";
            TransRcptHeader_GT."Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
            TransRcptHeader_GT."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
            TransRcptHeader_GT."Dimension Set ID" := "Dimension Set ID";
            TransRcptHeader_GT."Transfer Order No." := "No.";
            TransRcptHeader_GT."External Document No." := "External Document No.";
            TransRcptHeader_GT."In-Transit Code" := "In-Transit Code";
            TransRcptHeader_GT."Shipping Agent Code" := "Shipping Agent Code";
            TransRcptHeader_GT."Shipping Agent Service Code" := "Shipping Agent Service Code";
            TransRcptHeader_GT."Shipment Method Code" := "Shipment Method Code";
            TransRcptHeader_GT."Transaction Type" := "Transaction Type";
            TransRcptHeader_GT."Transport Method" := "Transport Method";
            TransRcptHeader_GT."Entry/Exit Point" := "Entry/Exit Point";
            TransRcptHeader_GT.Area := Area;
            TransRcptHeader_GT."Transaction Specification" := "Transaction Specification";
            TransRcptHeader_GT."No. Series" := InvtSetup_GT."Posted Transfer Rcpt. Nos.";

            //BEDAV SF 30.05.16...
            TransRcptHeader_GT."Source Type" := "Source Type";
            TransRcptHeader_GT."Source Subtype" := "Source Subtype";
            TransRcptHeader_GT."Source No." := "Source No.";
            //...BEDAV SF 30.05.16

            // Fashion WHS PSB...
            if ("Receiving No." <> '') then
                TransRcptHeader_GT."No." := "Receiving No."
            else
                // ...Fashion WHS PSB

                TransRcptHeader_GT."No." :=
            NoSeriesMgt_LC.GetNextNo(
              InvtSetup_GT."Posted Transfer Rcpt. Nos.", "Posting Date", true);

            // Fashion WHS PSB...
            TransRcptHeader_GT."Creation From User" := "Creation From User";
            TransRcptHeader_GT."Creation Date" := "Creation Date";

            TransRcptHeader_GT."Creation Time" := "Creation Time";

            TransRcptHeader_GT."Transfer-from Zone Code" := "Transfer-from Zone Code";
            TransRcptHeader_GT."Transfer-to Zone Code" := "Transfer-to Zone Code";
            // ...Fashion WHS PSB

            TransRcptHeader_GT."Gen. Bus. Posting Group" := "Gen. Bus. Posting Group";      // BEDAV CZ 22.04.15

            TransRcptHeader_GT.Insert();

            if InvtSetup_GT."Copy Comments Order to Rcpt." then
                RCopyCommentLines(1, 3, "No.", TransRcptHeader_GT."No.");

            // Insert receipt lines
            LineCount_L := 0;
            TransRcptLine_GT.LockTable();
            TransLine_GT.SetRange(Quantity);
            TransLine_GT.SetRange("Qty. to Receive");
            if TransLine_GT.Find('-') then
                repeat
                    LineCount_L := LineCount_L + 1;
                    Window_G.Update(2, LineCount_L);

                    if TransLine_GT."Item No." <> '' then begin
                        Item_LT.Get(TransLine_GT."Item No.");
                        Item_LT.TestField(Blocked, false);
                    end;

                    TransRcptLine_GT.Init();
                    TransRcptLine_GT."Document No." := TransRcptHeader_GT."No.";
                    TransRcptLine_GT."Line No." := TransLine_GT."Line No.";
                    TransRcptLine_GT."Item No." := TransLine_GT."Item No.";
                    TransRcptLine_GT.Description := TransLine_GT.Description;
                    TransRcptLine_GT.Quantity := TransLine_GT."Qty. to Receive";
                    TransRcptLine_GT."Unit of Measure" := TransLine_GT."Unit of Measure";
                    TransRcptLine_GT."Shortcut Dimension 1 Code" := TransLine_GT."Shortcut Dimension 1 Code";
                    TransRcptLine_GT."Shortcut Dimension 2 Code" := TransLine_GT."Shortcut Dimension 2 Code";
                    TransRcptLine_GT."Dimension Set ID" := TransLine_GT."Dimension Set ID";

                    // Fashion DIM FL 29.09.14...
                    TransRcptLine_GT."New Shortcut Dimension 1 Code" := TransLine_GT."New Shortcut Dimension 1 Code";
                    TransRcptLine_GT."New Shortcut Dimension 2 Code" := TransLine_GT."New Shortcut Dimension 2 Code";
                    TransRcptLine_GT."Transit Shortcut Dim. 1 Code" := TransLine_GT."Transit Shortcut Dim. 1 Code";
                    TransRcptLine_GT."Transit Shortcut Dim. 2 Code" := TransLine_GT."Transit Shortcut Dim. 2 Code";
                    TransRcptLine_GT."New Dimension Set ID" := TransLine_GT."New Dimension Set ID";
                    TransRcptLine_GT."Transit Dimension Set ID" := TransLine_GT."Transit Dimension Set ID";
                    // ...Fashion DIM FL 29.09.14

                    TransRcptLine_GT."Gen. Prod. Posting Group" := TransLine_GT."Gen. Prod. Posting Group";
                    TransRcptLine_GT."Inventory Posting Group" := TransLine_GT."Inventory Posting Group";
                    TransRcptLine_GT."Quantity (Base)" := TransLine_GT."Qty. to Receive (Base)";
                    TransRcptLine_GT."Qty. per Unit of Measure" := TransLine_GT."Qty. per Unit of Measure";
                    TransRcptLine_GT."Unit of Measure Code" := TransLine_GT."Unit of Measure Code";
                    TransRcptLine_GT."Gross Weight" := TransLine_GT."Gross Weight";
                    TransRcptLine_GT."Net Weight" := TransLine_GT."Net Weight";
                    TransRcptLine_GT."Unit Volume" := TransLine_GT."Unit Volume";
                    TransRcptLine_GT."Variant Code" := TransLine_GT."Variant Code";
                    TransRcptLine_GT."Units per Parcel" := TransLine_GT."Units per Parcel";
                    TransRcptLine_GT."Description 2" := TransLine_GT."Description 2";
                    TransRcptLine_GT."Transfer Order No." := TransLine_GT."Document No.";
                    TransRcptLine_GT."Receipt Date" := TransLine_GT."Receipt Date";
                    TransRcptLine_GT."Shipping Agent Code" := TransLine_GT."Shipping Agent Code";
                    TransRcptLine_GT."Shipping Agent Service Code" := TransLine_GT."Shipping Agent Service Code";
                    TransRcptLine_GT."In-Transit Code" := TransLine_GT."In-Transit Code";
                    TransRcptLine_GT."Transfer-from Code" := TransLine_GT."Transfer-from Code";
                    TransRcptLine_GT."Transfer-to Code" := TransLine_GT."Transfer-to Code";
                    TransRcptLine_GT."Transfer-To Bin Code" := TransLine_GT."Transfer-To Bin Code";
                    TransRcptLine_GT."Shipping Time" := TransLine_GT."Shipping Time";
                    TransRcptLine_GT."Item Category Code" := TransLine_GT."Item Category Code";
                    //TransRcptLine_GT."Product Group Code" := TransLine_GT."Product Group Code";  // beterna CLI 09.12.2018
                    TransRcptLine_GT."Ident Numbers Type" := TransLine_GT."Ident Numbers Type";
                    TransRcptLine_GT."Size Run" := TransLine_GT."Size Run";
                    TransRcptLine_GT.Size := TransLine_GT.Size;
                    TransRcptLine_GT.Colour := TransLine_GT.Colour;
                    TransRcptLine_GT."EAN-Code" := TransLine_GT."EAN-Code";

                    // Fashion WHS PSB...
                    TransRcptLine_GT."Item No. 2" := TransLine_GT."Item No. 2";
                    // ...Fashion WHS PSB

                    TransRcptLine_GT."VAT Bus. Posting Gr. (Price)" := TransLine_GT."VAT Bus. Posting Gr. (Price)";
                    TransRcptLine_GT."VAT Prod. Posting Group" := TransLine_GT."VAT Prod. Posting Group";

                    TransRcptLine_GT."Gen. Bus. Posting Group" := TransLine_GT."Gen. Bus. Posting Group";       // BEDAV CZ 22.04.15

                    //BEDAV TK 30.06.2015 Ticket 459 Sourcefelder durchbuchen
                    TransRcptLine_GT."Source Type" := TransLine_GT."Source Type";
                    TransRcptLine_GT."Source Subtype" := TransLine_GT."Source Subtype";
                    TransRcptLine_GT."Source No." := TransLine_GT."Source No.";
                    TransRcptLine_GT."Source Line No." := TransLine_GT."Source Line No.";
                    TransRcptLine_GT."Source Subline No." := TransLine_GT."Source Subline No.";
                    //ENDE 459

                    TransRcptLine_GT."Retail Consigment Type" := TransLine_GT."Retail Consigment Type";         // BEDAV CZ 12.02.16

                    TransRcptLine_GT.Insert();

                    TransLine_GT.Validate("Quantity Received", TransLine_GT."Quantity Shipped");
                    TransLine_GT.Modify();
                until TransLine_GT.Next() = 0;
            
            "Last Receipt No." := TransRcptHeader_GT."No.";

            // Fashion WHS PSB...
            "Receiving No." := '';
            // ...Fashion WHS PSB

        end;
    end;

    local procedure PostItemJnlLine(var TransLine3_PT: Record "Transfer Line"; TransShptHeader2_PT: Record "Transfer Shipment Header"; TransShptLine2_PT: Record "Transfer Shipment Line")
    var
        Item_LT: Record Item;
    begin
        ItemJnlLine_GT.Init();
        ItemJnlLine_GT."Posting Date" := TransShptHeader2_PT."Posting Date";
        ItemJnlLine_GT."Document Date" := TransShptHeader2_PT."Posting Date";
        ItemJnlLine_GT."Document No." := TransShptHeader2_PT."No.";
        ItemJnlLine_GT."Order Type" := ItemJnlLine_GT."Order Type"::Transfer;
        ItemJnlLine_GT."Order No." := TransShptHeader2_PT."Transfer Order No.";
        ItemJnlLine_GT."External Document No." := TransShptHeader2_PT."External Document No.";
        ItemJnlLine_GT."Entry Type" := ItemJnlLine_GT."Entry Type"::Transfer;
        ItemJnlLine_GT."Item No." := TransShptLine2_PT."Item No.";
        ItemJnlLine_GT.Description := TransShptLine2_PT.Description;
        ItemJnlLine_GT."Shortcut Dimension 1 Code" := TransShptLine2_PT."Shortcut Dimension 1 Code";
        ItemJnlLine_GT."New Shortcut Dimension 1 Code" := TransShptLine2_PT."Shortcut Dimension 1 Code";
        ItemJnlLine_GT."Shortcut Dimension 2 Code" := TransShptLine2_PT."Shortcut Dimension 2 Code";
        ItemJnlLine_GT."New Shortcut Dimension 2 Code" := TransShptLine2_PT."Shortcut Dimension 2 Code";
        ItemJnlLine_GT."New Shortcut Dimension 1 Code" := ItemJnlLine_GT."Shortcut Dimension 1 Code";
        ItemJnlLine_GT."New Shortcut Dimension 2 Code" := ItemJnlLine_GT."Shortcut Dimension 2 Code";
        ItemJnlLine_GT."Dimension Set ID" := TransShptLine2_PT."Dimension Set ID";  // BEDAV USC 11.10.13
        ItemJnlLine_GT."New Dimension Set ID" := ItemJnlLine_GT."Dimension Set ID";

        // DIM FL 29.09.14...
        ItemJnlLine_GT."New Shortcut Dimension 1 Code" := TransShptLine2_PT."New Shortcut Dimension 1 Code";
        ItemJnlLine_GT."New Shortcut Dimension 2 Code" := TransShptLine2_PT."New Shortcut Dimension 2 Code";
        ItemJnlLine_GT."New Dimension Set ID" := TransShptLine2_PT."New Dimension Set ID";
        // ...DIM FL 29.09.14
        // FL 29.09.14...
        ItemJnlLine_GT."New Gross Sales Price (LCY)" := TransLine3_PT."New Gross Sales Price (LCY)";
        ItemJnlLine_GT."New Valuation Price" := ItemJnlLine_GT."New Gross Sales Price (LCY)";
        // ...FL 29.09.14

        ItemJnlLine_GT."Location Code" := TransShptHeader2_PT."Transfer-from Code";
        ItemJnlLine_GT."New Location Code" := TransHeader_GT."Transfer-to Code";
        ItemJnlLine_GT.Quantity := TransShptLine2_PT.Quantity;
        ItemJnlLine_GT."Invoiced Quantity" := TransShptLine2_PT.Quantity;
        ItemJnlLine_GT."Quantity (Base)" := TransShptLine2_PT."Quantity (Base)";
        ItemJnlLine_GT."Invoiced Qty. (Base)" := TransShptLine2_PT."Quantity (Base)";
        ItemJnlLine_GT."Source Code" := SourceCode_G;
        ItemJnlLine_GT."Gen. Prod. Posting Group" := TransShptLine2_PT."Gen. Prod. Posting Group";
        ItemJnlLine_GT."Inventory Posting Group" := TransShptLine2_PT."Inventory Posting Group";
        ItemJnlLine_GT."Unit of Measure Code" := TransShptLine2_PT."Unit of Measure Code";
        ItemJnlLine_GT."Qty. per Unit of Measure" := TransShptLine2_PT."Qty. per Unit of Measure";
        ItemJnlLine_GT."Variant Code" := TransShptLine2_PT."Variant Code";
        ItemJnlLine_GT."Bin Code" := TransLine_GT."Transfer-from Bin Code";

        // Fashion WHS PSB...
        ItemJnlLine_GT."New Bin Code" := TransLine_GT."Transfer-To Bin Code";
        // ...Fashion WHS PSB

        ItemJnlLine_GT."Country/Region Code" := TransShptHeader2_PT."Trsf.-from Country/Region Code";
        ItemJnlLine_GT."Transaction Type" := TransShptHeader2_PT."Transaction Type";
        ItemJnlLine_GT."Transport Method" := TransShptHeader2_PT."Transport Method";
        ItemJnlLine_GT."Entry/Exit Point" := TransShptHeader2_PT."Entry/Exit Point";
        ItemJnlLine_GT.Area := TransShptHeader2_PT.Area;
        ItemJnlLine_GT."Transaction Specification" := TransShptHeader2_PT."Transaction Specification";
        //ItemJnlLine_GT."Product Group Code" := TransLine_GT."Product Group Code";  // beterna CLI 09.12.2018
        ItemJnlLine_GT."Item Category Code" := TransLine_GT."Item Category Code";

        ReserveTransLine_GC.TransferTransferToItemJnlLine(TransLine3_PT,
          ItemJnlLine_GT, ItemJnlLine_GT."Quantity (Base)", 0);

        ItemJnlLine_GT.Colour := TransLine_GT.Colour;
        ItemJnlLine_GT."Size Run" := TransLine_GT."Size Run";
        ItemJnlLine_GT.Size := TransLine_GT.Size;

        ItemJnlLine_GT."EAN-Code" := TransLine_GT."EAN-Code";

        Item_LT.Reset();
        Item_LT.Get(ItemJnlLine_GT."Item No.");
        ItemJnlLine_GT."Ident Numbers Type" := Item_LT."Ident Numbers Type";
        ItemJnlLine_GT."Item Category Code" := Item_LT."Item Category Code";
        //ItemJnlLine_GT."Product Group Code" := Item_LT."Product Group Code";  // beterna CLI 09.12.2018
        ItemJnlLine_GT.Season := Item_LT.Season;
        ItemJnlLine_GT."Vendor No." := Item_LT."Vendor No.";
        ItemJnlLine_GT."Label Price (LCY)" := Item_LT."Label Price (LCY)";
        ItemJnlLine_GT.Division := Item_LT.Division;
        ItemJnlLine_GT."Main Waregroup" := Item_LT."Main Waregroup";
        ItemJnlLine_GT.Brand := Item_LT.Brand;

        // Fashion WHS PSB...
        ItemJnlLine_GT."Item No. 2" := TransShptLine2_PT."Item No. 2";
        // ...Fashion WHS PSB

        ItemJnlLine_GT."Gen. Bus. Posting Group" := TransLine3_PT."Gen. Bus. Posting Group";      // BEDAV CZ 22.04.15

        ItemJnlLine_GT."VAT Bus. Posting Gr. (Price)" := TransLine_GT."VAT Bus. Posting Gr. (Price)";
        ItemJnlLine_GT."VAT Prod. Posting Group" := TransLine_GT."VAT Prod. Posting Group";

        ItemJnlLine_GT."Retail Consigment Type" := TransLine_GT."Retail Consigment Type";     // BEDAV CZ 12.02.16

        // beterna CLI 04.07.2019...
        // // Fashion WHS PSB...
        // ItemJnlPostLine_GC.DontPostFashWhsePostingInC22_FN(TRUE);
        // // ...Fashion WHS PSB
        // ...beterna CLI 04.07.2019

        ItemJnlPostLine_GC.RunWithCheck(ItemJnlLine_GT);

        // beterna CLI 04.07.2019...
        // // Fashion WHS PSB...
        // FashionWhsePosting(WhseJournalLine_GTT,TransferHeader_GT,FALSE);
        // // ...Fashion WHS PSB
        // ...beterna CLI 04.07.2019
    end;

    local procedure CopyCommentLines(FromDocumentType_P: Integer; ToDocumentType_P: Integer; FromNumber_P: Code[20]; ToNumber_P: Code[20])
    var
        InvtCommentLine_LT: Record "Inventory Comment Line";
        InvtCommentLine2_LT: Record "Inventory Comment Line";
    begin
        InvtCommentLine_LT.SetRange("Document Type", FromDocumentType_P);
        InvtCommentLine_LT.SetRange("No.", FromNumber_P);
        if InvtCommentLine_LT.Find('-') then
            repeat
                InvtCommentLine2_LT := InvtCommentLine_LT;
                InvtCommentLine2_LT."Document Type" := ToDocumentType_P;
                InvtCommentLine2_LT."No." := ToNumber_P;
                InvtCommentLine2_LT.Insert();
            until InvtCommentLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetHideValidationDialog(NewHideValidationDialog_P: Boolean)
    begin
        HideValidationDialog_G := NewHideValidationDialog_P;
    end;

    local procedure AssignLineNo(FromDocNo_P: Code[20]): Integer
    var
        TransLine3_LT: Record "Transfer Line";
    begin
        TransLine3_LT.SetRange("Document No.", FromDocNo_P);
        if TransLine3_LT.Find('+') then
            exit(TransLine3_LT."Line No." + 10000);
    end;

    local procedure InsertShptEntryRelation(var TransShptLine_PT: Record "Transfer Shipment Line"): Integer
    var
        TempHandlingSpecification2_LT: Record "Tracking Specification" temporary;
        ItemEntryRelation_LT: Record "Item Entry Relation";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WhseSNRequired_L: Boolean;
        WhseLNRequired_L: Boolean;
    begin
        // PostWhs...
        if WhsePosting_G then begin
            TempWhseSplitSpecification_GT.Reset();
            TempWhseSplitSpecification_GT.DeleteAll();
        end;
        // ...PostWhs

        TempHandlingSpecification2_LT.Reset();
        if ItemJnlPostLine_GC.CollectTrackingSpecification(TempHandlingSpecification2_LT) then begin
            TempHandlingSpecification2_LT.SetRange("Buffer Status", 0);
            if TempHandlingSpecification2_LT.Find('-') then begin
                repeat
                    // PostWhs...
                    if WhsePosting_G or WhseShip_G or InvtPickPutaway_G then begin
                        ItemTrackingMgt_LC.CheckWhseItemTrkgSetup(
                          TransShptLine_PT."Item No.", WhseSNRequired_L, WhseLNRequired_L, false);
                        if WhseSNRequired_L or WhseLNRequired_L then begin
                            TempWhseSplitSpecification_GT := TempHandlingSpecification2_LT;
                            TempWhseSplitSpecification_GT."Source Type" := Database::"Transfer Line";
                            TempWhseSplitSpecification_GT."Source ID" := TransLine_GT."Document No.";
                            TempWhseSplitSpecification_GT."Source Ref. No." := TransLine_GT."Line No.";
                            TempWhseSplitSpecification_GT.Insert();
                        end;
                    end;
                    // ...PostWhs
                    ItemEntryRelation_LT.Init();
                    ItemEntryRelation_LT."Item Entry No." := TempHandlingSpecification2_LT."Entry No.";
                    ItemEntryRelation_LT."Serial No." := TempHandlingSpecification2_LT."Serial No.";
                    ItemEntryRelation_LT."Lot No." := TempHandlingSpecification2_LT."Lot No.";
                    ItemEntryRelation_LT.TransferFieldsTransShptLine(TransShptLine_PT);
                    ItemEntryRelation_LT.Insert();

                    // beterna DAN 08.11.17..
                    ItemEntryRelation_GTT := ItemEntryRelation_LT;
                    ItemEntryRelation_GTT.Insert();
                    // ..beterna DAN 08.11.17

                    TempHandlingSpecification_GT := TempHandlingSpecification2_LT;
                    TempHandlingSpecification_GT."Source Prod. Order Line" := TransShptLine_PT."Line No.";
                    TempHandlingSpecification_GT."Buffer Status" := TempHandlingSpecification_GT."Buffer Status"::MODIFY;
                    TempHandlingSpecification_GT.Insert();
                until TempHandlingSpecification2_LT.Next() = 0;
                exit(0);
            end;
        end else
            exit(ItemJnlLine_GT."Item Shpt. Entry No.");
    end;

    [Scope('OnPrem')]
    procedure TransferTracking(var FromTransLine_PT: Record "Transfer Line"; var ToTransLine_PT: Record "Transfer Line"; TransferQty_P: Decimal)
    var
        DummySpecification_LT: Record "Tracking Specification";
    begin
        TempHandlingSpecification_GT.Reset();
        TempHandlingSpecification_GT.SetRange("Source Prod. Order Line", ToTransLine_PT."Derived From Line No.");
        if TempHandlingSpecification_GT.Find('-') then begin
            repeat
                ReserveTransLine_GC.TransferTransferToTransfer(
                  FromTransLine_PT, ToTransLine_PT, -TempHandlingSpecification_GT."Quantity (Base)", 1, TempHandlingSpecification_GT);
                TransferQty_P += TempHandlingSpecification_GT."Quantity (Base)";
            until TempHandlingSpecification_GT.Next() = 0;
            TempHandlingSpecification_GT.DeleteAll();
        end;

        if TransferQty_P > 0 then
            ReserveTransLine_GC.TransferTransferToTransfer(
              FromTransLine_PT, ToTransLine_PT, TransferQty_P, 1, DummySpecification_LT);
    end;

    local procedure CheckWarehouse(var TransLine_PT: Record "Transfer Line")
    var
        TransLine2_LT: Record "Transfer Line";
        WhseValidateSourceLine_LC: Codeunit "Whse. Validate Source Line";
        ShowError_L: Boolean;
    begin
        TransLine2_LT.Copy(TransLine_PT);
        if TransLine2_LT.Find('-') then
            repeat
                GetLocation(TransLine2_LT."Transfer-from Code");
                if Location_GT."Require Pick" or Location_GT."Require Shipment" then begin
                    if Location_GT."Bin Mandatory" then
                        ShowError_L := true
                    else
                        if WhseValidateSourceLine_LC.WhseLinesExist(
                             Database::"Transfer Line",
                             0, // Out
                             TransLine2_LT."Document No.",
                             TransLine2_LT."Line No.",
                             0,
                             TransLine2_LT.Quantity)
                        then
                            ShowError_L := true;

                    if ShowError_L then
                        Error(
                          WhseHandlingRequiredForTransferOrderErr,
                          TransLine2_LT."Document No.",
                          TransLine2_LT.FieldCaption("Line No."),
                          TransLine2_LT."Line No.");
                end;
            until TransLine2_LT.Next() = 0;
    end;

    local procedure GetLocation(LocationCode_P: Code[10])
    begin
        if LocationCode_P = '' then
            Location_GT.GetLocationSetup(LocationCode_P, Location_GT)
        else
            if Location_GT.Code <> LocationCode_P then
                Location_GT.Get(LocationCode_P);
    end;

    local procedure RCopyCommentLines(FromDocumentType_P: Integer; ToDocumentType_P: Integer; FromNumber_P: Code[20]; ToNumber_P: Code[20])
    var
        InvtCommentLine_LT: Record "Inventory Comment Line";
        InvtCommentLine2_LT: Record "Inventory Comment Line";
    begin
        InvtCommentLine_LT.SetRange("Document Type", FromDocumentType_P);
        InvtCommentLine_LT.SetRange("No.", FromNumber_P);
        if InvtCommentLine_LT.Find('-') then
            repeat
                InvtCommentLine2_LT := InvtCommentLine_LT;
                InvtCommentLine2_LT."Document Type" := ToDocumentType_P;
                InvtCommentLine2_LT."No." := ToNumber_P;
                InvtCommentLine2_LT.Insert();
            until InvtCommentLine_LT.Next() = 0;
    end;

    local procedure PostWhseJnlLine(ItemJnlLine_PT: Record "Item Journal Line"; OriginalQuantity_P: Decimal; OriginalQuantityBase_P: Decimal)
    var
        WhseJnlLine_LT: Record "Warehouse Journal Line";
        TempWhseJnlLine2_LT: Record "Warehouse Journal Line" temporary;
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WMSMgmt_LC: Codeunit "WMS Management";
        WhseJnlPostLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        with ItemJnlLine_PT do begin
            Quantity := OriginalQuantity_P;
            "Quantity (Base)" := OriginalQuantityBase_P;
            GetLocation("Location Code");
            if Location_GT."Bin Mandatory" then
                if WMSMgmt_LC.CreateWhseJnlLine(ItemJnlLine_PT, 1, WhseJnlLine_LT, false) then begin
                    WMSMgmt_LC.SetTransferLine(TransLine_GT, WhseJnlLine_LT, 0, TransShptHeader_GT."No.");

                    // Fashion WHS...
                    if "Location Code" = "New Location Code" then begin
                        TestField("New Bin Code");
                        WhseJnlLine_LT.Validate("To Bin Code", "New Bin Code");
                        WhseJnlLine_LT."Entry Type" := WhseJnlLine_LT."Entry Type"::Movement;
                    end;
                    //... Fashion WHS

                    ItemTrackingMgt_LC.SplitWhseJnlLine(
                      WhseJnlLine_LT, TempWhseJnlLine2_LT, TempWhseSplitSpecification_GT, true);
                    if TempWhseJnlLine2_LT.Find('-') then
                        repeat
                            WMSMgmt_LC.CheckWhseJnlLine(TempWhseJnlLine2_LT, 1, 0, true);
                            WhseJnlPostLine_LC.Run(TempWhseJnlLine2_LT);
                        until TempWhseJnlLine2_LT.Next() = 0;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetWhseShptHeader(var WhseShptHeader2_PT: Record "Warehouse Shipment Header")
    begin
        WhseShptHeader_GT := WhseShptHeader2_PT;
        TempWhseShptHeader_GT := WhseShptHeader_GT;
        TempWhseShptHeader_GT.Insert();
    end;

    local procedure GetShippingAdvice(): Boolean
    var
        TransLine_LT: Record "Transfer Line";
    begin
        TransLine_LT.SetRange("Document No.", TransHeader_GT."No.");
        if TransLine_LT.Find('-') then
            repeat
                if TransLine_LT."Quantity (Base)" <>
                   TransLine_LT."Qty. to Ship (Base)" + TransLine_LT."Qty. Shipped (Base)"
                then
                    exit(false);
            until TransLine_LT.Next() = 0;
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure FashionWhsePosting(var WhseJournalLine_PT: Record "Warehouse Journal Line"; TransferHeader_PT: Record "Transfer Header"; PostBatch_P: Boolean)
    // var
    //     WhseJournalLine_LTT: Record "Warehouse Journal Line" temporary;
    //     BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    //     WhseJnlRegLine_LC: Codeunit "Whse. Jnl.-Register Line";
    //     NextCounter_L: Integer;
    begin
        // beterna CLI 04.07.2019...
        // // Fashion WHS PSB...
        // BEWarehouseSetup_LT.GET;
        // IF BEWarehouseSetup_LT."Fashion Whse. Entry Posting" THEN BEGIN
        //  IF PostBatch_P THEN BEGIN
        //    IF NOT TransferHeader_PT.DontPostFashWhsePostingInC80 THEN BEGIN
        //      IF WhseJournalLine_PT.FIND('-') THEN
        //        REPEAT
        //          CLEAR(WhseJnlRegLine_LC);
        //          WhseJnlRegLine_LC.RUN(WhseJournalLine_PT);
        //        UNTIL WhseJournalLine_PT.Next() = 0;
        //      WhseJournalLine_PT.DELETEALL;
        //    END;
        //  END ELSE BEGIN
        //    ItemJnlPostLine_GC.FashionGetWhseJnlLine_FN(WhseJournalLine_LTT);
        //    IF WhseJournalLine_GTT.FindLast() THEN
        //      NextCounter_L := WhseJournalLine_GTT."Line No." + 10000
        //    ELSE
        //      NextCounter_L := 10000;
        //    IF WhseJournalLine_LTT.FIND('-') THEN
        //      REPEAT
        //        WhseJournalLine_GTT := WhseJournalLine_LTT;
        //        WhseJournalLine_GTT."Line No." := NextCounter_L;
        //        NextCounter_L += 1;
        //        WhseJournalLine_GTT.INSERT;
        //      UNTIL WhseJournalLine_LTT.Next() = 0;
        //  END;
        // END;
        // // ...Fashion WHS PSB
        // ...beterna CLI 04.07.2019
    end;

    [Scope('OnPrem')]
    procedure FashionGetWhseJnlLine(var WhseJournalLine_PT: Record "Warehouse Journal Line")
    begin
        // beterna CLI 04.07.2019...
        // // Fashion WHS PSB...
        // IF WhseJournalLine_GTT.FIND('-') THEN
        //  REPEAT
        //    WhseJournalLine_PT := WhseJournalLine_GTT;
        //    WhseJournalLine_PT.INSERT;
        //  UNTIL WhseJournalLine_GTT.Next() = 0;
        // // ...Fashion WHS PSB
        // ...beterna CLI 04.07.2019
    end;

    local procedure ProcessReceiptReservationEntry(TransferHeader_PT: Record "Transfer Header")
    var
        ShipItemLedgerEntry_LT: Record "Item Ledger Entry";
        ReceiptItemLedgerEntry_LTT: Record "Item Ledger Entry" temporary;
        ItemEntryRelation_LT: Record "Item Entry Relation";
        ReservationEntry_LT: Record "Reservation Entry";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
    begin
        // beterna DAN 08.11.17 erstellt
        ItemEntryRelation_GTT.Reset();
        if ItemEntryRelation_GTT.FindSet() then
            repeat
                ShipItemLedgerEntry_LT.Get(ItemEntryRelation_GTT."Item Entry No.");
                FindAppliedEntries(ShipItemLedgerEntry_LT, ReceiptItemLedgerEntry_LTT);
                ReceiptItemLedgerEntry_LTT.Reset();
                ReceiptItemLedgerEntry_LTT.FindSet();
                repeat
                    ItemEntryRelation_LT := ItemEntryRelation_GTT;
                    ItemEntryRelation_LT."Item Entry No." := ReceiptItemLedgerEntry_LTT."Entry No.";
                    TransferReceiptLine_LT.Get(TransRcptHeader_GT."No.", ItemEntryRelation_LT."Source Ref. No.");
                    ItemEntryRelation_LT.TransferFieldsTransRcptLine(TransferReceiptLine_LT);
                    ItemEntryRelation_LT.Insert();
                until ReceiptItemLedgerEntry_LTT.Next() = 0;
            until ItemEntryRelation_GTT.Next() = 0;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line", "Reservation Status", "Shipment Date", "Expected Receipt Date");
        ReservationEntry_LT.SetRange("Source Type", 5741);
        ReservationEntry_LT.SetRange("Source Subtype", 1);
        ReservationEntry_LT.SetRange("Source ID", TransferHeader_PT."No.");
        if not ReservationEntry_LT.IsEmpty() then
            ReservationEntry_LT.DeleteAll();
    end;

    local procedure FindAppliedEntries(ShipItemLedgerEntry_PT: Record "Item Ledger Entry"; var ReceiptItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        ItemApplicationEntry_LT: Record "Item Application Entry";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // Holt Artikelausgleichsposten für die Umlagerung
        if not ReceiptItemLedgerEntry_PT.IsTemporary() then
            exit;

        ReceiptItemLedgerEntry_PT.Reset();
        ReceiptItemLedgerEntry_PT.DeleteAll();

        ItemApplicationEntry_LT.Reset();
        with ShipItemLedgerEntry_PT do begin
            ItemApplicationEntry_LT.Reset();
            ItemApplicationEntry_LT.SetCurrentKey("Outbound Item Entry No.", "Item Ledger Entry No.", "Cost Application");
            ItemApplicationEntry_LT.SetRange("Outbound Item Entry No.", "Entry No.");
            ItemApplicationEntry_LT.SetFilter("Item Ledger Entry No.", '<>%1', "Entry No.");
            ItemApplicationEntry_LT.SetFilter("Inbound Item Entry No.", '<>%1', 0);
            if ItemApplicationEntry_LT.FindSet() then
                repeat
                    ItemLedgerEntry_LT.Get(ItemApplicationEntry_LT."Inbound Item Entry No.");
                    ReceiptItemLedgerEntry_PT := ItemLedgerEntry_LT;
                    ReceiptItemLedgerEntry_PT.Insert();
                until ItemApplicationEntry_LT.Next() = 0;
        end;
    end;
}

