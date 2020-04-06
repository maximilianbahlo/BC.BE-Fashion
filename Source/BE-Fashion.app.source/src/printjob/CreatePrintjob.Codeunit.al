codeunit 5079245 "Create Printjob"
{
    // BEDAV USC 03.03.14 Fehler in Fkt. PrintjobFromPurchOrder korrigiert
    // BEDAV LT 11.08.15 PrintjobFromWhsReceipt Beachtung Avis
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 19.02.16 new fkt PrintjobFromSalesOrder
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // BEDAV TK 08.04.2016 Ticket 655 EAN Check
    // BEDAV FD 12.04.16 - Funktionen "ResetLine" und "PrintjobFormOrder" entfernt, da nicht mehr verwendet
    //                   - Umstellung OnRun Posten auf Bestand
    // BEDAV TK 19.04.2016 Erzeuge Barcode in Blob Feld Ticket 669
    // BEDAV DAN 07.10.16 Anpassung für Identnummern
    // beterna USC 30.06.2017 Aktualisierung Controlladdin FocusHandler (#950)
    // beterna USC 13.07.17 Paraeter Barcode_P in ERROR ergänzt (#935)
    // beterna DAN 23.10.17 Anpassung für Identnummern
    // beterna MTH 15.02.17 - Größensequenz auf Posten
    //                      - div. Anpassungen Identnummer
    // beterna PhK 15.03.18 #1099 PrintjobFromPriceManagement, PrintjobFromPostedPriceManagement, PrintjobFromPostedPriceManagementDetailLine
    // beterna KWE 08.05.19 - Code-Isolierung: Barcode-Generierung umgestellt

    TableNo = Printjob;

    trigger OnRun()
    var
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        SalesLine_LTT: Record "Sales Line" temporary;
        EAN_LT: Record EAN;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        Inventory_L: Decimal;
    begin
        // Drucken auf Basis "Bestand" oder mit Filterung des Lieferscheins
        TestField(Status, Status::Open);
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Retail Price Group");

        TestField("From Item");
        TestField("To Item");

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", "From Item", "To Item");
        if ItemVariant_LT.FindSet() then
            repeat
                Item_LT.Get(ItemVariant_LT."Item No.");
                Clear(Inventory_L);

                case Item_LT."Ident Numbers Type" of
                    Item_LT."Ident Numbers Type"::EAN:
                        begin
                            EAN_LT.Reset();
                            EAN_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
                            EAN_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                            EAN_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                            if EAN_LT.FindFirst() then begin
                                EAN_LT.CalcFields(Inventory);
                                Inventory_L := EAN_LT.Inventory;
                            end;

                            if Inventory_L = 0 then
                                Inventory_L := 1;

                            SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LTT,
                                                                  '',
                                                                  EAN_LT."Item No.",
                                                                  ItemVariant_LT,
                                                                  '',
                                                                  EAN_LT.Season,
                                                                  FashionSetup_GT."Retail Price Group",
                                                                  WorkDate());

                            CreatePrintjobItem(Rec, EAN_LT."Item No.");

                            CreatePrintjobEntries(Rec,
                                                  EAN_LT."Item No.",
                                                  EAN_LT."Variant Code",
                                                  EAN_LT.GetFilter("Location Filter"),
                                                  Inventory_L,
                                                  SalesLine_LTT."Unit Price",
                                                  EAN_LT.Code,
                                                  EAN_LT."Lot Code",
                                                  "Label Type",
                                                  Item_LT."Vendor No.",
                                                  3,
                                                  '',
                                                  EAN_LT."Posting Date",
                                                  0,
                                                   0,
                                                  '');
                        end;
                    //BEDAV DAN 07.10.16 komplett angepasst für Einzel- und Gruppenident
                    Item_LT."Ident Numbers Type"::"Single Ident", Item_LT."Ident Numbers Type"::"Group Ident":
                        begin
                            ItemLedgerEntry_LT.Reset();
                            ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", "Location Code", "Item Tracking", "Lot No.", "Serial No.");
                            ItemLedgerEntry_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                            ItemLedgerEntry_LT.SetRange(Open, true);
                            ItemLedgerEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                            if ItemLedgerEntry_LT.FindSet(false, false) then
                                repeat
                                    if ItemLedgerEntry_LT."Remaining Quantity" > 0 then begin
                                        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LTT,
                                                                              '',
                                                                              ItemVariant_LT."Item No.",
                                                                              ItemVariant_LT,
                                                                              '',
                                                                              ItemLedgerEntry_LT.Season,
                                                                              FashionSetup_GT."Retail Price Group",
                                                                              WorkDate());

                                        CreatePrintjobItem(Rec, ItemVariant_LT."Item No.");

                                        CreatePrintjobEntries(Rec,
                                                              ItemVariant_LT."Item No.",
                                                              ItemVariant_LT.Code,
                                                              '',
                                                              ItemLedgerEntry_LT."Remaining Quantity",
                                                              SalesLine_LTT."Unit Price",
                                                              '',
                                                              ItemLedgerEntry_LT."Lot No.",
                                                              "Label Type",
                                                              Item_LT."Vendor No.",
                                                              ItemLedgerEntry_LT."Ident Numbers Type",
                                                              ItemLedgerEntry_LT."Serial No.",
                                                              ItemLedgerEntry_LT."Posting Date",
                                                              0,
                                                              0,
                                                              '');
                                    end;
                                until ItemLedgerEntry_LT.Next() = 0;
                        end;
                end;
            until ItemVariant_LT.Next() = 0;

        Status := Status::Prepared;
        Modify();
    end;

    var
        FashionSetup_GT: Record "Fashion Setup";
        EANChecked_G: Boolean;

    [Scope('OnPrem')]
    procedure CreatePrintjob(var Printjob_PT: Record Printjob; DocType_P: Option " ","Purchase Order","Warehouse Receipt"; DocNo_P: Code[20])
    begin
        Printjob_PT.Reset();
        Printjob_PT.Init();
        Printjob_PT."No." := '';
        Printjob_PT.Insert(true);
        Printjob_PT.Status := Printjob_PT.Status::Open;
        Printjob_PT."Document Type" := DocType_P;
        Printjob_PT."Source Document No." := DocNo_P;
        Printjob_PT."Document Date" := WorkDate();
        Printjob_PT."Only Store Place" := '';
        Printjob_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreatePrintjobItem(PrintJob_PT: Record Printjob; ItemNo_P: Code[20])
    var
        PrintJobItem_LT: Record "Printjob Item";
        Item_LT: Record Item;
    begin
        if not PrintJobItem_LT.Get(PrintJob_PT."No.", ItemNo_P) then begin
            PrintJobItem_LT.Init();
            PrintJobItem_LT."Document No." := PrintJob_PT."No.";
            PrintJobItem_LT."Item No." := ItemNo_P;
            Item_LT.Get(ItemNo_P);
            PrintJobItem_LT.Description := Item_LT.Description;
            PrintJobItem_LT."Vendor Item No." := Item_LT."Vendor Item No.";
            PrintJobItem_LT.Date := WorkDate();
            PrintJobItem_LT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreatePrintjobEntries(Printjob_PT: Record Printjob; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; Quantity_P: Decimal; LabelPrice_P: Decimal; EAN_P: Code[20]; Lot_P: Code[20]; LabelType_P: Code[10]; Supplier_P: Code[20]; IdentNoType_P: Option Default,"Single Ident","Group Ident",EAN; SerialNo_P: Code[20]; PostingDate_P: Date; ReservEntryNo_P: Integer; SourceLineNo_P: Integer; CurrencyCode_P: Code[10])
    var
        PrintjobEntry_LT: Record "Printjob Entry";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "Colours Assigned";
        SizesAssigned_LT: Record "Sizes Assigned";
        NextEntryNo_L: Integer;
        MaxIteration_L: Integer;
        Index_L: Integer;
        PreparePrintjobQst: Label 'There are lines without EAN. Preparing print job?';
        ProcessingCancelledErr: Label 'Processing canceled.';
    begin
        PrintjobEntry_LT.Reset();
        PrintjobEntry_LT.SetRange("Document No.", Printjob_PT."No.");
        if PrintjobEntry_LT.FindLast() then
            NextEntryNo_L := PrintjobEntry_LT."Entry No." + 10000
        else
            NextEntryNo_L := 10000;

        if Printjob_PT."One Piece One Line" then
            MaxIteration_L := Round(Quantity_P, 1)
        else
            MaxIteration_L := 1;

        //BEDAV TK 08.04.2016 Ticket 655
        //beterna DAN 23.10.17 IdentNoType ergänzt
        if (EAN_P = '') and (IdentNoType_P = IdentNoType_P::EAN) and
           (not EANChecked_G) then begin
            EANChecked_G := true;
            if not Confirm(PreparePrintjobQst) then
                Error(ProcessingCancelledErr);
        end;
        //Ende

        for Index_L := 1 to MaxIteration_L do begin
            PrintjobEntry_LT.Init();
            PrintjobEntry_LT."Document No." := Printjob_PT."No.";
            PrintjobEntry_LT."Entry No." := NextEntryNo_L;
            PrintjobEntry_LT.Insert();
            NextEntryNo_L := NextEntryNo_L + 10000;

            PrintjobEntry_LT."Item No." := ItemNo_P;
            PrintjobEntry_LT."Posting Date" := PostingDate_P;
            PrintjobEntry_LT."Source Document No." := Printjob_PT."Source Document No.";
            PrintjobEntry_LT."Source Document Line No." := SourceLineNo_P;

            PrintjobEntry_LT."Location Code" := LocationCode_P;

            if Printjob_PT."One Piece One Line" then
                PrintjobEntry_LT.Quantity := 1
            else
                PrintjobEntry_LT.Quantity := Quantity_P;

            PrintjobEntry_LT."Variant Code" := VariantCode_P;
            ItemVariant_LT.Get(ItemNo_P, VariantCode_P);
            PrintjobEntry_LT.Colour := ItemVariant_LT.Colour;
            PrintjobEntry_LT."Size Run" := ItemVariant_LT."Size Run";
            PrintjobEntry_LT.Size := ItemVariant_LT.Size;
            Item_LT.Get(ItemNo_P);
            PrintjobEntry_LT."Item Category Code" := Item_LT."Item Category Code";
            PrintjobEntry_LT.Season := Item_LT.Season;

            PrintjobEntry_LT."Label Type" := LabelType_P;
            PrintjobEntry_LT.Supplier := Supplier_P;
            PrintjobEntry_LT."Ident Numbers Type" := IdentNoType_P;
            PrintjobEntry_LT."Lot No." := Lot_P;
            PrintjobEntry_LT."EAN-Code" := EAN_P;
            PrintjobEntry_LT."Serial No." := SerialNo_P;

            PrintjobEntry_LT."Label Price" := LabelPrice_P;

            ColoursAssigned_LT.Get(ItemNo_P, ItemVariant_LT.Colour);

            // beterna MTH 15.02.17...
            SizesAssigned_LT.Get(ItemVariant_LT."Size Run", ItemVariant_LT.Size);
            PrintjobEntry_LT."Size Sequence" := SizesAssigned_LT.Sequence;
            // ...beterna MTH 15.02.17

            PrintjobEntry_LT."Reservation Entry No." := ReservEntryNo_P;
            PrintjobEntry_LT."Currency Code" := CurrencyCode_P;
            GenerateAndInsertEANBarcodeFromStringToBarcodeMedia(PrintjobEntry_LT, false); //BEDAV TK 19.04.2016
            PrintjobEntry_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure PrintjobFromPurchOrder(PrintJob_PT: Record Printjob; PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
        ReservationEntry_LT: Record "Reservation Entry";
        NoIdentNosCreatedErr: Label 'There are no ident nos. created for purchase order "%1".', Comment = '%1';
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetFilter("No.", '<>%1', '');
        //PurchLine_LT.SETFILTER("Outstanding Quantity",'<>%1',0);  // beterna MTH 15.02.17
        if PurchLine_LT.Find('-') then begin
            if PrintJob_PT."No." = '' then
                CreatePrintjob(PrintJob_PT, 1, PurchHeader_PT."No.");  // BEDAV USC 03.03.14 Parameter von 1 auf 2 korrigiert

            repeat
                CreatePrintjobItem(PrintJob_PT, PurchLine_LT."No.");
                case true of
                    PurchLine_LT."Ident Numbers Type" in [PurchLine_LT."Ident Numbers Type"::"Single Ident",
                      PurchLine_LT."Ident Numbers Type"::"Group Ident"]:
                        begin
                            ReservationEntry_LT.Reset();
                            ReservationEntry_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code",
                              "Source Type", "Source Subtype", "Reservation Status", "Expected Receipt Date");
                            ReservationEntry_LT.SetRange("Source Type", Database::"Purchase Line");
                            ReservationEntry_LT.SetRange("Source ID", PurchHeader_PT."No.");
                            ReservationEntry_LT.SetRange("Source Ref. No.", PurchLine_LT."Line No.");  //beterna DAN 23.10.2017
                            ReservationEntry_LT.SetRange("Item No.", PurchLine_LT."No.");
                            ReservationEntry_LT.SetRange("Variant Code", PurchLine_LT."Variant Code");
                            ReservationEntry_LT.SetRange("Location Code", PurchLine_LT."Location Code");
                            ReservationEntry_LT.SetRange(Positive, true);
                            // beterna MTH 15.02.17...
                            //ReservationEntry_LT.SETRANGE(Printed,0);
                            if ReservationEntry_LT.IsEmpty() then
                                Error(NoIdentNosCreatedErr, PurchHeader_PT."No.");

                            ReservationEntry_LT.SetRange(Printed, 0);
                            // ...beterna MTH 15.02.17
                            if ReservationEntry_LT.FindSet(true, false) then
                                repeat
                                    CreatePrintjobEntries(PrintJob_PT,
                                                          PurchLine_LT."No.",
                                                          PurchLine_LT."Variant Code",
                                                          PurchLine_LT."Location Code",
                                                          ReservationEntry_LT.Quantity,
                                                          PurchLine_LT."Label Price (LCY)",
                                                          PurchLine_LT."EAN-Code",
                                                          ReservationEntry_LT."Lot No.",
                                                          PurchLine_LT."Label Type",
                                                          PurchLine_LT."Buy-from Vendor No.",
                                                          PurchLine_LT."Ident Numbers Type",
                                                          ReservationEntry_LT."Serial No.",
                                                          PurchHeader_PT."Posting Date",
                                                          ReservationEntry_LT."Entry No.",
                                                          PurchLine_LT."Line No.",
                                                          PurchHeader_PT."Currency Code");

                                    ReservationEntry_LT.Printed := ReservationEntry_LT.Printed + 1;
                                    ReservationEntry_LT.Modify();
                                until ReservationEntry_LT.Next() = 0;
                        end;
                    PurchLine_LT."Ident Numbers Type" = PurchLine_LT."Ident Numbers Type"::EAN:
                        CreatePrintjobEntries(PrintJob_PT,
                                                PurchLine_LT."No.",
                                                PurchLine_LT."Variant Code",
                                                PurchLine_LT."Location Code",
                                                PurchLine_LT."Outstanding Quantity",
                                                PurchLine_LT."Label Price (LCY)",
                                                PurchLine_LT."EAN-Code",
                                                '',
                                                PurchLine_LT."Label Type",
                                                PurchLine_LT."Buy-from Vendor No.",
                                                PurchLine_LT."Ident Numbers Type",
                                                '',
                                                PurchHeader_PT."Posting Date",
                                                0,
                                                PurchLine_LT."Line No.", PurchHeader_PT."Currency Code");
                end;
            until PurchLine_LT.Next() = 0;
            PrintJob_PT.Status := PrintJob_PT.Status::Prepared;
            PrintJob_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure PrintjobFromWhsReceipt(var PrintJob_PT: Record Printjob; WhsReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        Item_LT: Record Item;
        AdviceLine_LT: Record "Advice Line";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        EAN_LT: Record EAN;
        ReservationEntry_LT: Record "Reservation Entry";
        ItemVariant_LT: Record "Item Variant";
        LabelPrice_L: Decimal;
        Dialog_L: Dialog;
        Index_L: Integer;
        Count_L: Integer;
        CreatePrintjobTxt: Label 'Create Printjob @1@@@@@@@@@@@@@@@@@@@@@';
        NoSalesPriceErr: Label 'No sales price for item %1, colour %2, size run %3, size %4.', Comment = '%1 %2 %3 %4';
    begin
        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsReceiptHeader_PT."No.");
        WhsRecLine_LT.SetFilter("Qty. to Receive", '<>%1', 0);
        if WhsRecLine_LT.Find('-') then begin
            Dialog_L.Open(CreatePrintjobTxt);
            Count_L := WhsRecLine_LT.Count();

            if PrintJob_PT."No." = '' then
                CreatePrintjob(PrintJob_PT, 2, WhsReceiptHeader_PT."No.");

            repeat
                Index_L := Index_L + 1;
                Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                Item_LT.Reset();
                Item_LT.Get(WhsRecLine_LT."Item No.");

                if Item_LT."Ident Numbers Type" = Item_LT."Ident Numbers Type"::EAN then  //beterna DAN 23.10.17
                    if WhsRecLine_LT."EAN-Code" = '' then

                        //BEDAV SF 22.02.16...
                        if EAN_LT.GetEAN_FN(WhsRecLine_LT."Item No.", WhsRecLine_LT."Variant Code", EAN_LT) then begin
                            WhsRecLine_LT."EAN-Code" := EAN_LT.Code;
                            WhsRecLine_LT.Modify();
                        end;
                //...BEDAV SF 22.02.16
                //STATT:
                /*
                EAN_LT.RESET;
                EAN_LT.SETCURRENTKEY("Item No.","Variant Code");
                EAN_LT.SETRANGE("Item No.",WhsRecLine_LT."Item No.");
                EAN_LT.SETRANGE("Variant Code",WhsRecLine_LT."Variant Code");
                IF EAN_LT.FINDFIRST THEN BEGIN
                  WhsRecLine_LT."EAN-Code" := EAN_LT.Code;
                  WhsRecLine_LT.MODIFY;
                END;
                */
                WhsRecLine_LT.TestField("EAN-Code");

                CreatePrintjobItem(PrintJob_PT, WhsRecLine_LT."Item No.");

                //BEDAV LT 11.08.15
                /*
                PurchLine_LT.RESET;
                PurchLine_LT.GET(PurchLine_LT."Document Type"::Order,WhsRecLine_LT."Source No.",WhsRecLine_LT."Source Line No.");
                */

                case WhsRecLine_LT."Source Type" of
                    Database::"Advice Line":
                        begin
                            AdviceLine_LT.Get(WhsRecLine_LT."Source No.", WhsRecLine_LT."Source Line No.");
                            PurchLine_LT.Get(PurchLine_LT."Document Type"::Order, AdviceLine_LT."Source No.", AdviceLine_LT."Source Line No.");
                        end;
                    Database::"Purchase Line":
                        PurchLine_LT.Get(PurchLine_LT."Document Type"::Order, WhsRecLine_LT."Source No.", WhsRecLine_LT."Source Line No.");
                end;
                //...BEDAV LT 11.08.15

                ItemVariant_LT.Reset();
                ItemVariant_LT.Get(WhsRecLine_LT."Item No.", WhsRecLine_LT."Variant Code");
                LabelPrice_L := PurchLine_LT."Gross Sales Price (LCY)";

                if LabelPrice_L = 0 then
                    Error(NoSalesPriceErr, WhsRecLine_LT."Item No.",
                                    WhsRecLine_LT.Colour,
                                    WhsRecLine_LT."Size Run",
                                    WhsRecLine_LT.Size);

                // beterna DAN 23.10.17..
                case Item_LT."Ident Numbers Type" of
                    Item_LT."Ident Numbers Type"::"Single Ident", Item_LT."Ident Numbers Type"::"Group Ident":
                        begin
                            PurchHeader_LT.Get(PurchLine_LT."Document Type", PurchLine_LT."Document No.");
                            ReservationEntry_LT.Reset();
                            ReservationEntry_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code",
                              "Source Type", "Source Subtype", "Reservation Status", "Expected Receipt Date");
                            ReservationEntry_LT.SetRange("Source Type", Database::"Purchase Line");
                            ReservationEntry_LT.SetRange("Source ID", PurchLine_LT."Document No.");
                            ReservationEntry_LT.SetRange("Source Ref. No.", PurchLine_LT."Line No.");  //beterna DAN 23.10.2017
                            ReservationEntry_LT.SetRange("Item No.", PurchLine_LT."No.");
                            ReservationEntry_LT.SetRange("Variant Code", PurchLine_LT."Variant Code");
                            ReservationEntry_LT.SetRange("Location Code", PurchLine_LT."Location Code");
                            ReservationEntry_LT.SetRange(Positive, true);
                            ReservationEntry_LT.SetRange(Printed, 0);
                            if ReservationEntry_LT.FindSet(true, false) then
                                repeat
                                    CreatePrintjobEntries(PrintJob_PT,
                                                          PurchLine_LT."No.",
                                                          PurchLine_LT."Variant Code",
                                                          PurchLine_LT."Location Code",
                                                          ReservationEntry_LT.Quantity,
                                                          PurchLine_LT."Label Price (LCY)",
                                                          PurchLine_LT."EAN-Code",
                                                          ReservationEntry_LT."Lot No.",
                                                          PurchLine_LT."Label Type",
                                                          PurchLine_LT."Buy-from Vendor No.",
                                                          PurchLine_LT."Ident Numbers Type",
                                                          ReservationEntry_LT."Serial No.",
                                                          WhsReceiptHeader_PT."Posting Date",
                                                          ReservationEntry_LT."Entry No.",
                                                          PurchLine_LT."Line No.",
                                                          PurchHeader_LT."Currency Code");

                                    ReservationEntry_LT.Printed := ReservationEntry_LT.Printed + 1;
                                    ReservationEntry_LT.Modify();
                                until ReservationEntry_LT.Next() = 0;
                        end;
                    Item_LT."Ident Numbers Type"::EAN:
                        // ..beterna DAN 23.10.17
                        CreatePrintjobEntries(PrintJob_PT,
                                                WhsRecLine_LT."Item No.",
                                                WhsRecLine_LT."Variant Code",
                                                WhsRecLine_LT."Location Code",
                                                WhsRecLine_LT."Qty. to Receive",
                                                LabelPrice_L,
                                                WhsRecLine_LT."EAN-Code",
                                                '',
                                                Item_LT."Label Type",
                                                Item_LT."Vendor No.",
                                                Item_LT."Ident Numbers Type",
                                                '',
                                                WhsReceiptHeader_PT."Posting Date",
                                                0,
                                                WhsRecLine_LT."Line No.",
                                                WhsRecLine_LT."Currency Code");
                // beterna DAN 23.10.17..
                end;
            until WhsRecLine_LT.Next() = 0;
            Dialog_L.Close();
        end;

    end;

    [Scope('OnPrem')]
    procedure PrintjobFromWhsShipment(var PrintJob_PT: Record Printjob; WhsShipmHeader_PT: Record "Warehouse Shipment Header")
    var
        WhsShipmLine_LT: Record "Warehouse Shipment Line";
        EAN_LT: Record EAN;
        SalesLine_LT: Record "Sales Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        LabelPrice_L: Decimal;
        Dialog_L: Dialog;
        Index_L: Integer;
        Count_L: Integer;
        NoSalesPriceErr: Label 'No sales price for item %1, colour %2, size run %3, size %4.', Comment = '%1 %2 %3 %4';
        CreatePrintjobLbl: Label 'Create Printjob @1@@@@@@@@@@@@@@@@@@@@@';
        EanMissingForItemVariantErr: Label 'EAN is missing for Item Variant ( %1 / %2).', Comment = '%1 %2';
    begin
        WhsShipmLine_LT.Reset();
        WhsShipmLine_LT.SetRange("No.", WhsShipmHeader_PT."No.");
        WhsShipmLine_LT.SetFilter("Qty. to Ship", '<>%1', 0);
        if WhsShipmLine_LT.Find('-') then begin
            Dialog_L.Open(CreatePrintjobLbl);
            Count_L := WhsShipmLine_LT.Count();

            if PrintJob_PT."No." = '' then
                CreatePrintjob(PrintJob_PT, 3, WhsShipmHeader_PT."No.");

            repeat
                Index_L := Index_L + 1;
                Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                WhsShipmLine_LT.TestField("Source Type", 37);
                WhsShipmLine_LT.TestField("Source Subtype", 1);
                SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, WhsShipmLine_LT."Source No.", WhsShipmLine_LT."Source Line No.");

                Item_LT.Reset();
                Item_LT.Get(WhsShipmLine_LT."Item No.");

                if WhsShipmLine_LT."EAN-Code" = '' then begin

                    //BEDAV SF 22.02.16...
                    if not EAN_LT.GetEAN_FN(WhsShipmLine_LT."Item No.", WhsShipmLine_LT."Variant Code", EAN_LT) then
                        Error(EanMissingForItemVariantErr, WhsShipmLine_LT."Item No.", WhsShipmLine_LT."Variant Code");

                    WhsShipmLine_LT."EAN-Code" := EAN_LT.Code;
                    WhsShipmLine_LT.Modify();

                    //...BEDAV SF 22.02.16
                    //STATT:
                    /*
                    EAN_LT.RESET;
                    EAN_LT.SETCURRENTKEY("Item No.","Variant Code");
                    EAN_LT.SETRANGE("Item No.",WhsShipmLine_LT."Item No.");
                    EAN_LT.SETRANGE("Variant Code",WhsShipmLine_LT."Variant Code");
                    EAN_LT.FINDFIRST;
                    WhsShipmLine_LT."EAN-Code" := EAN_LT.Code;
                    WhsShipmLine_LT.MODIFY;
                    */
                end;

                CreatePrintjobItem(PrintJob_PT, WhsShipmLine_LT."Item No.");

                ItemVariant_LT.Reset();
                ItemVariant_LT.Get(WhsShipmLine_LT."Item No.", WhsShipmLine_LT."Variant Code");

                LabelPrice_L := 0;
                LabelPrice_L := SalesLine_LT."Suggested Retail Price";

                if LabelPrice_L = 0 then
                    Error(NoSalesPriceErr, SalesLine_LT."No.",
                                    SalesLine_LT.Colour,
                                    SalesLine_LT."Size Run",
                                    SalesLine_LT.Size);

                CreatePrintjobEntries(PrintJob_PT,
                                      WhsShipmLine_LT."Item No.",
                                      WhsShipmLine_LT."Variant Code",
                                      WhsShipmLine_LT."Location Code",
                                      WhsShipmLine_LT."Qty. to Ship",
                                      LabelPrice_L,
                                      WhsShipmLine_LT."EAN-Code",
                                      '',
                                      Item_LT."Label Type",
                                      Item_LT."Vendor No.",
                                      Item_LT."Ident Numbers Type",
                                      '',
                                      WhsShipmHeader_PT."Posting Date",
                                      0,
                                      WhsShipmLine_LT."Line No.",
                                      WhsShipmLine_LT."Currency Code");

            until WhsShipmLine_LT.Next() = 0;
            Dialog_L.Close();
        end;

    end;

    [Scope('OnPrem')]
    procedure PrintjobFromBarcode(var PrintJob_PT: Record Printjob; Barcode_P: Code[20]; Qty_P: Integer)
    var
        EAN_LT: Record EAN;
        IdentCard_LT: Record "Ident Card";
        Item_LT: Record Item;
        SalesLine_LTT: Record "Sales Line" temporary;
        ItemVariant_LT: Record "Item Variant";
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        LabelPrice_L: Decimal;
        EAN_L: Code[20];
        SerialNo_L: Code[20];
        LotNo_L: Code[20];
        NoPriceFoundForBarcodeErr: Label 'No price found for barcode %1.', Comment = '%1';
        BarcodeNotFoundErr: Label 'Barcode %1 not found.', Comment = '%1';
    begin
        FashionSetup_GT.Get();
        if EAN_LT.Get(Barcode_P) then begin
            Item_LT.Get(EAN_LT."Item No.");
            ItemVariant_LT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
            EAN_L := Barcode_P;
        end else begin
            if not IdentCard_LT.Get(Barcode_P) then
                Error(BarcodeNotFoundErr, Barcode_P);  // beterna USC 13.07.17 #935 Barcode_P ergänzt
            Item_LT.Get(IdentCard_LT."Item No.");
            ItemVariant_LT.Get(IdentCard_LT."Item No.", EAN_LT."Variant Code");
            if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident" then begin
                SerialNo_L := IdentCard_LT."No.";
                LotNo_L := IdentCard_LT."Main Ident No.";
            end else
                LotNo_L := IdentCard_LT."No."
        end;

        CreatePrintjobItem(PrintJob_PT, Item_LT."No.");

        Clear(SalesPriceCalcFunctions_LC);
        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LTT,
                                              '',
                                              Item_LT."No.",
                                              ItemVariant_LT,
                                              PrintJob_PT."Currency Code",
                                              '',
                                              PrintJob_PT."Sales Code",
                                              PrintJob_PT."Price Startdate");

        LabelPrice_L := 0;
        LabelPrice_L := SalesLine_LTT."Suggested Retail Price";

        // Notlösung für Retail:
        if LabelPrice_L = 0 then
            if Item_LT."Price Includes VAT" then
                if Item_LT."Label Price (LCY)" <> 0 then
                    LabelPrice_L := Item_LT."Label Price (LCY)"
                else
                    LabelPrice_L := Item_LT."Unit Price";

        if LabelPrice_L = 0 then
            Error(NoPriceFoundForBarcodeErr, Barcode_P);

        CreatePrintjobEntries(PrintJob_PT,
                              ItemVariant_LT."Item No.",
                              ItemVariant_LT.Code,
                              '',
                              Qty_P,
                              LabelPrice_L,
                              EAN_L,
                              LotNo_L,
                              Item_LT."Label Type",
                              Item_LT."Vendor No.",
                              Item_LT."Ident Numbers Type",
                              SerialNo_L,
                              WorkDate(),
                              0,
                              0,
                              PrintJob_PT."Currency Code");
    end;

    [Scope('OnPrem')]
    procedure PrintjobFromSalesOrder(PrintJob_PT: Record Printjob; SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        ReservationEntry_LT: Record "Reservation Entry";
    begin
        //BEDAV SF 19.02.16
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("No.", '<>%1', '');
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        if SalesLine_LT.Find('-') then begin
            if PrintJob_PT."No." = '' then
                CreatePrintjob(PrintJob_PT, 5, SalesHeader_PT."No.");

            repeat
                CreatePrintjobItem(PrintJob_PT, SalesLine_LT."No.");
                case true of
                    SalesLine_LT."Ident Numbers Type" in [SalesLine_LT."Ident Numbers Type"::"Single Ident",
                      SalesLine_LT."Ident Numbers Type"::"Group Ident"]:
                        begin
                            ReservationEntry_LT.Reset();
                            ReservationEntry_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code",
                              "Source Type", "Source Subtype", "Reservation Status", "Expected Receipt Date");
                            ReservationEntry_LT.SetRange("Source Type", Database::"Sales Line");
                            ReservationEntry_LT.SetRange("Source ID", SalesHeader_PT."No.");
                            ReservationEntry_LT.SetRange("Item No.", SalesLine_LT."No.");
                            ReservationEntry_LT.SetRange("Variant Code", SalesLine_LT."Variant Code");
                            ReservationEntry_LT.SetRange("Location Code", SalesLine_LT."Location Code");
                            ReservationEntry_LT.SetRange(Positive, true);
                            ReservationEntry_LT.SetRange(Printed, 0);
                            if ReservationEntry_LT.FindSet(true, false) then
                                repeat
                                    CreatePrintjobEntries(PrintJob_PT,
                                                          SalesLine_LT."No.",
                                                          SalesLine_LT."Variant Code",
                                                          SalesLine_LT."Location Code",
                                                          ReservationEntry_LT.Quantity,
                                                          SalesLine_LT."Label Price (LCY)",
                                                          SalesLine_LT."EAN-Code",
                                                          ReservationEntry_LT."Lot No.",
                                                          /*//TODOSalesLine_LT."Label Type"*/'',
                                                          SalesLine_LT."Sell-to Customer No.",
                                                          SalesLine_LT."Ident Numbers Type",
                                                          ReservationEntry_LT."Serial No.",
                                                          SalesHeader_PT."Posting Date",
                                                          ReservationEntry_LT."Entry No.",
                                                          SalesLine_LT."Line No.",
                                                          SalesHeader_PT."Currency Code");

                                    ReservationEntry_LT.Printed := ReservationEntry_LT.Printed + 1;
                                    ReservationEntry_LT.Modify();
                                until ReservationEntry_LT.Next() = 0;
                        end;
                    SalesLine_LT."Ident Numbers Type" = SalesLine_LT."Ident Numbers Type"::EAN:
                        CreatePrintjobEntries(PrintJob_PT,
                                                SalesLine_LT."No.",
                                                SalesLine_LT."Variant Code",
                                                SalesLine_LT."Location Code",
                                                SalesLine_LT."Outstanding Quantity",
                                                SalesLine_LT."Label Price (LCY)",
                                                SalesLine_LT."EAN-Code",
                                                '',
                                                /*TODOSalesLine_LT."Label Type"*/'',
                                                SalesLine_LT."Sell-to Customer No.",
                                                SalesLine_LT."Ident Numbers Type",
                                                '',
                                                SalesHeader_PT."Posting Date",
                                                0,
                                                SalesLine_LT."Line No.", SalesHeader_PT."Currency Code");
                end;
            until SalesLine_LT.Next() = 0;
            PrintJob_PT.Status := PrintJob_PT.Status::Prepared;
            PrintJob_PT.Modify();
        end;

    end;

    [Scope('OnPrem')]
    procedure PrintjobFromPriceManagement(Printjob_PT: Record Printjob; PriceManagement_PT: Record "Price Management")
    var
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        PostedPriceManagementDetailLine_LTT: Record "Pstd. Price Mgt. Detail Line" temporary;
    begin
        // beterna PhK 15.03.18 #1099
        Clear(PostedPriceManagementDetailLine_LTT);
        PostedPriceManagementDetailLine_LTT.DeleteAll();

        PriceManagementDetailLine_LT.Reset();
        PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        if PriceManagementDetailLine_LT.FindSet(false, false) then begin
            if Printjob_PT."No." = '' then
                CreatePrintjob(Printjob_PT, 4, PriceManagement_PT."No.");
            repeat
                PostedPriceManagementDetailLine_LTT.Init();
                PostedPriceManagementDetailLine_LTT.TransferFields(PriceManagementDetailLine_LT);
                PostedPriceManagementDetailLine_LTT."Posting Date" := WorkDate();
                PostedPriceManagementDetailLine_LTT.Insert();
            until PriceManagementDetailLine_LT.Next() = 0;
            PrintjobFromPostedPriceManagementDetailLine(Printjob_PT, PostedPriceManagementDetailLine_LTT);
        end;
    end;

    [Scope('OnPrem')]
    procedure PrintjobFromPostedPriceManagement(Printjob_PT: Record Printjob; PostedPriceManagement_PT: Record "Posted Price Management")
    var
        PostedPriceManagementDetailLine_LT: Record "Pstd. Price Mgt. Detail Line";
    begin
        // beterna PhK 15.03.18 #1099
        PostedPriceManagementDetailLine_LT.Reset();
        PostedPriceManagementDetailLine_LT.SetRange("Document No.", PostedPriceManagement_PT."No.");
        if not PostedPriceManagementDetailLine_LT.IsEmpty() then begin
            if Printjob_PT."No." = '' then
                CreatePrintjob(Printjob_PT, 4, PostedPriceManagement_PT."No.");
            PrintjobFromPostedPriceManagementDetailLine(Printjob_PT, PostedPriceManagementDetailLine_LT);
        end;
    end;

    local procedure PrintjobFromPostedPriceManagementDetailLine(Printjob_PT: Record Printjob; var PostedPriceManagementDetailLine_PT: Record "Pstd. Price Mgt. Detail Line")
    var
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        IdentCard_LT: Record "Ident Card";
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        CreatePrintjobsLbl: Label 'Create Printjobs';
    begin
        // beterna PhK 15.03.18 #1099
        if PostedPriceManagementDetailLine_PT.FindSet(false, false) then begin
            DialogMgt_LC.OpenDialog(PostedPriceManagementDetailLine_PT.Count(), CreatePrintjobsLbl);
            repeat
                Item_LT.Get(PostedPriceManagementDetailLine_PT."Item No.");
                DialogMgt_LC.UpdateDialog(0);
                CreatePrintjobItem(Printjob_PT, PostedPriceManagementDetailLine_PT."Item No.");
                Location_LT.Reset();
                Location_LT.SetRange(Active, true);
                Location_LT.SetRange("Location Price Group", PostedPriceManagementDetailLine_PT."Customer Price Group");
                if Location_LT.FindSet(false, false) then
                    repeat
                        ValueEntry_LT.Reset();
                        ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code");
                        ValueEntry_LT.SetRange("Item No.", PostedPriceManagementDetailLine_PT."Item No.");
                        ValueEntry_LT.SetRange("Variant Code", PostedPriceManagementDetailLine_PT."Variant Code");
                        ValueEntry_LT.SetRange("Location Code", Location_LT.Code);
                        case true of
                            Item_LT."Ident Numbers Type" in [Item_LT."Ident Numbers Type"::"Group Ident", Item_LT."Ident Numbers Type"::"Single Ident"]:
                                begin
                                    IdentCard_LT.Reset();
                                    IdentCard_LT.SetRange("Item No.", PostedPriceManagementDetailLine_PT."Item No.");
                                    IdentCard_LT.SetRange("Variant Code", PostedPriceManagementDetailLine_PT."Variant Code");
                                    if IdentCard_LT.FindSet(false, false) then
                                        repeat
                                            case true of
                                                IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident":
                                                    ValueEntry_LT.SetRange("Serial No.", IdentCard_LT."No.");
                                                IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Group Ident":
                                                    ValueEntry_LT.SetRange("Lot No.", IdentCard_LT."Main Ident No.");
                                            end;
                                        until IdentCard_LT.Next() = 0;

                                end;
                            Item_LT."Ident Numbers Type" = Item_LT."Ident Numbers Type"::EAN:
                                ValueEntry_LT.SetRange("Variant Code", PostedPriceManagementDetailLine_PT."Variant Code");
                        end;

                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        if ValueEntry_LT."Item Ledger Entry Quantity" > 0 then
                            case true of
                                Item_LT."Ident Numbers Type" in [Item_LT."Ident Numbers Type"::"Group Ident", Item_LT."Ident Numbers Type"::"Single Ident"]:
                                    CreatePrintjobEntries(Printjob_PT,
                                                            PostedPriceManagementDetailLine_PT."Item No.",
                                                            PostedPriceManagementDetailLine_PT."Variant Code",
                                                            Location_LT.Code,
                                                            ValueEntry_LT."Item Ledger Entry Quantity",
                                                            PostedPriceManagementDetailLine_PT."New Label Price (LCY)",
                                                            PostedPriceManagementDetailLine_PT."EAN-Code",
                                                            PostedPriceManagementDetailLine_PT."Lot No.",
                                                            Item_LT."Label Type",
                                                            Item_LT."Vendor No.",
                                                            PostedPriceManagementDetailLine_PT."Ident Numbers Type",
                                                            IdentCard_LT."No.",
                                                            PostedPriceManagementDetailLine_PT."Posting Date",
                                                            0,
                                                            0,
                                                            '');

                                Item_LT."Ident Numbers Type" = Item_LT."Ident Numbers Type"::EAN:
                                    CreatePrintjobEntries(Printjob_PT,
                                                            PostedPriceManagementDetailLine_PT."Item No.",
                                                            PostedPriceManagementDetailLine_PT."Variant Code",
                                                            Location_LT.Code,
                                                            ValueEntry_LT."Item Ledger Entry Quantity",
                                                            PostedPriceManagementDetailLine_PT."New Label Price (LCY)",
                                                            PostedPriceManagementDetailLine_PT."EAN-Code",
                                                            PostedPriceManagementDetailLine_PT."Lot No.",
                                                            Item_LT."Label Type",
                                                            Item_LT."Vendor No.",
                                                            PostedPriceManagementDetailLine_PT."Ident Numbers Type",
                                                            '',
                                                            PostedPriceManagementDetailLine_PT."Posting Date",
                                                            0,
                                                            0,
                                                            '');

                            end;
                    until Location_LT.Next() = 0;
            until PostedPriceManagementDetailLine_PT.Next() = 0;
            Printjob_PT.Status := Printjob_PT.Status::Prepared;
            Printjob_PT.Modify();
            DialogMgt_LC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertItemToPrintjob(PrintJob_PT: Record Printjob; ItemNo_P: Code[20]; Location_P: Code[10]; ColourFilter_P: Code[50]; SizeRunFilter_P: Code[10]; SizeFilter_P: Code[10]; QtyOption_P: Option Bestand,Vorgabemenge; DefaultQty_P: Integer)
    var
        Item_LT: Record Item;
        IdentCard_LT: Record "Ident Card";
        Location_LT: Record Location;
        EAN_LT: Record EAN;
        ValueEntry_LT: Record "Value Entry";
        ItemVariant_LT: Record "Item Variant";
        Dialog_L: Dialog;
        I_L: Integer;
        Ges_L: Integer;
        CalculateInventoryForBarcodesLbl: Label 'Calculate Inventory for Barcodes @1@@@@@@@@@@@@@@@@@@@@@';
        InsertDefaultQuantityErr: Label 'Please insert a default quantity.';
    begin
        if (QtyOption_P = QtyOption_P::Vorgabemenge) and (DefaultQty_P <= 0) then
            Error(InsertDefaultQuantityErr);

        Item_LT.Get(ItemNo_P);

        case QtyOption_P of
            QtyOption_P::Bestand:
                begin
                    Location_LT.Get(Location_P);
                    ValueEntry_LT.Reset();
                    ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code");
                    ValueEntry_LT.SetRange("Item No.", ItemNo_P);
                    ValueEntry_LT.SetRange("Location Code", Location_P);
                end;
        end;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
        if ColourFilter_P <> '' then
            ItemVariant_LT.SetFilter(Colour, ColourFilter_P);
        if SizeRunFilter_P <> '' then
            ItemVariant_LT.SetFilter("Size Run", SizeRunFilter_P);
        if SizeFilter_P <> '' then
            ItemVariant_LT.SetFilter(Size, SizeFilter_P);

        if ItemVariant_LT.Find('-') then begin
            Dialog_L.Open(CalculateInventoryForBarcodesLbl);
            Ges_L := ItemVariant_LT.Count();
            repeat
                I_L := I_L + 1;
                Dialog_L.Update(1, Round(I_L / Ges_L * 10000, 1));

                // beterna MTH 15.02.17...
                case true of
                    Item_LT."Ident Numbers Type" in [Item_LT."Ident Numbers Type"::"Group Ident", Item_LT."Ident Numbers Type"::"Single Ident"]:
                        begin
                            IdentCard_LT.Reset();
                            IdentCard_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                            IdentCard_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                            if IdentCard_LT.FindSet() then
                                repeat
                                    case QtyOption_P of
                                        QtyOption_P::Bestand:
                                            begin
                                                ValueEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                                if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident" then
                                                    ValueEntry_LT.SetRange("Serial No.", IdentCard_LT."No.");
                                                if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Group Ident" then
                                                    ValueEntry_LT.SetRange("Lot No.", IdentCard_LT."Main Ident No.");
                                                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                                                if ValueEntry_LT."Item Ledger Entry Quantity" > 0 then
                                                    PrintjobFromBarcode(PrintJob_PT, IdentCard_LT."No.", ValueEntry_LT."Item Ledger Entry Quantity");
                                            end;
                                        QtyOption_P::Vorgabemenge:
                                            begin
                                                if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident" then
                                                    PrintjobFromBarcode(PrintJob_PT, IdentCard_LT."No.", DefaultQty_P);
                                                if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Group Ident" then
                                                    PrintjobFromBarcode(PrintJob_PT, IdentCard_LT."Main Ident No.", DefaultQty_P);
                                            end;
                                    end;
                                until IdentCard_LT.Next() = 0;
                        end;
                    Item_LT."Ident Numbers Type" = Item_LT."Ident Numbers Type"::EAN:
                        // ...beterna MTH 15.02.17
                        //BEDAV SF 22.02.16...
                        if EAN_LT.GetEAN_FN(ItemVariant_LT."Item No.", ItemVariant_LT.Code, EAN_LT) then
                            //...BEDAV SF 22.02.16
                            //STATT:
                            /*

                            EAN_LT.RESET;
                            EAN_LT.SETCURRENTKEY("Item No.","Variant Code");
                            EAN_LT.SETRANGE("Item No.",ItemVariant_LT."Item No.");
                            EAN_LT.SETRANGE("Variant Code",ItemVariant_LT.Code);
                            IF EAN_LT.FINDFIRST THEN BEGIN
                            */
                            case QtyOption_P of
                                QtyOption_P::Bestand:
                                    begin
                                        ValueEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                                        if ValueEntry_LT."Item Ledger Entry Quantity" > 0 then
                                            PrintjobFromBarcode(PrintJob_PT, EAN_LT.Code, ValueEntry_LT."Item Ledger Entry Quantity");
                                    end;
                                QtyOption_P::Vorgabemenge:
                                    PrintjobFromBarcode(PrintJob_PT, EAN_LT.Code, DefaultQty_P);
                            end;
                // beterna MTH 15.02.17...
                end;
            until ItemVariant_LT.Next() = 0;
            Dialog_L.Close();
        end;

    end;

    [Scope('OnPrem')]
    procedure CheckPrintJobWhsShipment(WhsShipHeader_PT: Record "Warehouse Shipment Header")
    var
        Location_LT: Record Location;
        Printjob_LT: Record Printjob;
        NoPrintjobCreatedPostAnywayQst: Label 'No printjob created. Post anyway?';
        CancelledErr: Label 'Cancelled.';
    begin
        Location_LT.Reset();
        Location_LT.Get(WhsShipHeader_PT."Location Code");
        if not Location_LT."Check Printjob Exists Whs.Shp." then
            exit;

        Printjob_LT.Reset();
        Printjob_LT.SetCurrentKey("Document Type", "Source Document No.");
        Printjob_LT.SetRange("Document Type", Printjob_LT."Document Type"::"Whs. Shipment");
        Printjob_LT.SetRange("Source Document No.", WhsShipHeader_PT."No.");
        if Printjob_LT.IsEmpty() then
            if not Confirm(NoPrintjobCreatedPostAnywayQst, false) then
                Error(CancelledErr);
    end;

    [Scope('OnPrem')]
    procedure CheckPrintJobWhsReceipt(WhsReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        Location_LT: Record Location;
        Printjob_LT: Record Printjob;
        NoPrintjobCreatedPostAnywayQst: Label 'No printjob created. Post anyway?';
        CancelledErr: Label 'Cancelled.';
    begin
        Location_LT.Reset();
        Location_LT.Get(WhsReceiptHeader_PT."Location Code");
        if not Location_LT."Check Printjob Exists Whs.Rec." then
            exit;

        Printjob_LT.Reset();
        Printjob_LT.SetCurrentKey("Document Type", "Source Document No.");
        Printjob_LT.SetRange("Document Type", Printjob_LT."Document Type"::"Whs. Receipt");
        Printjob_LT.SetRange("Source Document No.", WhsReceiptHeader_PT."No.");
        if Printjob_LT.IsEmpty() then
            if not Confirm(NoPrintjobCreatedPostAnywayQst, false) then
                Error(CancelledErr);
    end;

    [Scope('OnPrem')]
    procedure GenerateAndInsertEANBarcodeFromStringToBarcodeMedia(var PrintjobEntry_PT: Record "Printjob Entry"; IncludeLabel_P: Boolean)
    var
        TempBlob_LC: Codeunit "Temp Blob";
        BarcodeManagement_LC: Codeunit "Barcode Management";
        InStream_L: InStream;
        OutStream_L: OutStream;
        Barcode_L: Text;
    begin
        //BEDAV TK 19.04.2016 Ticket 669
        case PrintjobEntry_PT."Ident Numbers Type" of
            PrintjobEntry_PT."Ident Numbers Type"::EAN:
                if PrintjobEntry_PT."EAN-Code" <> '' then begin
                    BarcodeManagement_LC.EncodeEAN13(PrintjobEntry_PT."EAN-Code", IncludeLabel_P, 5, TempBlob_LC);
                    PrintjobEntry_PT."Barcode Picture".CreateOutStream(OutStream_L);
                    TempBlob_LC.CreateInStream(InStream_L);
                    CopyStream(OutStream_L, InStream_L);
                end;
            PrintjobEntry_PT."Ident Numbers Type"::"Group Ident":
                if PrintjobEntry_PT."Lot No." <> '' then begin

                    Barcode_L := PrintjobEntry_PT."Lot No.";
                    while StrLen(Barcode_L) < 9 do
                        Barcode_L := '0' + Barcode_L;

                    BarcodeManagement_LC.EncodeCode128(Barcode_L, IncludeLabel_P, 5, TempBlob_LC);
                    PrintjobEntry_PT."Barcode Picture".CreateOutStream(OutStream_L);
                    TempBlob_LC.CreateInStream(InStream_L);
                    CopyStream(OutStream_L, InStream_L);
                end;
            PrintjobEntry_PT."Ident Numbers Type"::"Single Ident":
                if PrintjobEntry_PT."Lot No." <> '' then begin

                    Barcode_L := PrintjobEntry_PT."Serial No.";
                    while StrLen(Barcode_L) < 9 do
                        Barcode_L := '0' + Barcode_L;

                    BarcodeManagement_LC.EncodeCode128(Barcode_L, IncludeLabel_P, 5, TempBlob_LC);
                    PrintjobEntry_PT."Barcode Picture".CreateOutStream(OutStream_L);
                    TempBlob_LC.CreateInStream(InStream_L);
                    CopyStream(OutStream_L, InStream_L);
                end;
        end;
    end;
}

