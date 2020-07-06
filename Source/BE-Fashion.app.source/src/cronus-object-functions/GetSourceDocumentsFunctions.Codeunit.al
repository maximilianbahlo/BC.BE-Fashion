codeunit 5232563 "Get Source Documents Functions"
{
    // beterna CLI 05.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktionen aus REP5753 "Get Source Documents" ausgelagert

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnSalesLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        // beterna CLI 25.10.19
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("Source Type", Database::"Sales Line")
        else begin
            WarehouseReceiptHeader_PT."Source Type" := Database::"Sales Line";
            AddWhsReceiptHeaderFields_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnSalesLineOnAfterGetRecordOnAfterCreateShptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; WhseHeaderCreated_P: Boolean)
    begin
        // beterna CLI 25.10.19
        if WhseHeaderCreated_P and (WarehouseRequest_PT."Destination No." <> '') then begin
            WarehouseShipmentHeader_PT."Destination Type" := WarehouseRequest_PT."Destination Type";
            WarehouseShipmentHeader_PT."Destination No." := WarehouseRequest_PT."Destination No.";
            WarehouseShipmentHeader_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterProcessDocumentLine_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; RequestType_P: Option Ship,Receive)
    begin
        // beterna CLI 25.10.19
        case RequestType_P of
            RequestType_P::Ship:
                WarehouseShipmentHeader_PT.SortWhseDoc();
            RequestType_P::Receive:
                WarehouseShipmentHeader_PT.SortWhseDoc();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnPurchaseLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        // beterna CLI 25.10.19
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("Source Type", Database::"Purchase Line")
        else begin
            WarehouseReceiptHeader_PT."Source Type" := Database::"Purchase Line";
            AddWhsReceiptHeaderFields_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnTransferLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        // beterna CLI 25.10.19
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("Source Type", Database::"Transfer Line")
        else begin
            WarehouseReceiptHeader_PT."Source Type" := Database::"Transfer Line";
            AddWhsReceiptHeaderFields_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAdviceLineOnAfterGetRecord_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var AdviceLine_PT: Record "Advice Line"; var WhseHeaderCreated_P: Boolean; var OneHeaderCreated_P: Boolean; var LineCreated_P: Boolean)
    var
        GetSourceDocuments_LR: Report "Get Source Documents";
    begin
        if CheckIfAdviceLine2RecptLine_FN(AdviceLine_PT) then begin
            if not OneHeaderCreated_P and not WhseHeaderCreated_P then begin
                // use cronus function to create warehouse receipt header
                GetSourceDocuments_LR.SetSuppressCommit(true);
                GetSourceDocuments_LR.CreateReceiptHeader();
                GetSourceDocuments_LR.GetLastReceiptHeader(WarehouseReceiptHeader_PT);
            end;

            if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
                WarehouseReceiptHeader_PT.TestField("Source Type", Database::"Advice Line")
            else begin
                WarehouseReceiptHeader_PT."Source Type" := Database::"Advice Line";
                AddWhsReceiptHeaderFields_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
                WarehouseReceiptHeader_PT.Modify();
            end;

            AdviceLine2ReceiptLine_FN(WarehouseReceiptHeader_PT, AdviceLine_PT);
            LineCreated_P := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfWhseRcptLinesExist_FN(WhseReceiptHeader_PT: Record "Warehouse Receipt Header"): Boolean
    var
        WhseReceiptLine_LT: Record "Warehouse Receipt Line";
    begin
        // beterna CLI 25.10.19
        WhseReceiptLine_LT.Reset();
        WhseReceiptLine_LT.SetRange("No.", WhseReceiptHeader_PT."No.");
        exit(not WhseReceiptLine_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    local procedure AddWhsReceiptHeaderFields_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        PurchHeader_LT: Record "Purchase Header";
        AdviceHeader_LT: Record "Advice Header";
        SalesHeader_LT: Record "Sales Header";
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna CLI 25.10.19
        // Fashion BEDAV FD 15.03.16...
        case WarehouseRequest_PT."Source Type" of
            Database::"Purchase Line":
                if WarehouseRequest_PT."Source Subtype" = 1 then begin  // BEDAV FD 21.03.16 "Source SubType" statt "Source Type"
                    PurchHeader_LT.Get(WarehouseRequest_PT."Source Subtype",
                                        WarehouseRequest_PT."Source No.");
                    WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Vendor;
                    WarehouseReceiptHeader_PT.Validate("Destination No.", PurchHeader_LT."Buy-from Vendor No.");
                    WarehouseReceiptHeader_PT."Currency Code" := PurchHeader_LT."Currency Code";
                    WarehouseReceiptHeader_PT."Transport Method" := PurchHeader_LT."Transport Method";
                end;
            Database::"Advice Line":
                begin
                    AdviceHeader_LT.Get(WarehouseRequest_PT."Source No.");
                    WarehouseReceiptHeader_PT.Validate("Vendor No.", AdviceHeader_LT."Buy-from Vendor No.");
                    WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Vendor;
                    WarehouseReceiptHeader_PT.Validate("Destination No.", AdviceHeader_LT."Buy-from Vendor No.");
                    WarehouseReceiptHeader_PT."Currency Code" := AdviceHeader_LT."Currency Code";
                    WarehouseReceiptHeader_PT."Vendor Invoice No." := AdviceHeader_LT."Vendor Invoice No.";
                    WarehouseReceiptHeader_PT."Vendor Shipment No." := AdviceHeader_LT."Vendor Shipment No.";

                    WarehouseReceiptHeader_PT."Transport Method" := AdviceHeader_LT."Transport Method";
                    WarehouseReceiptHeader_PT."Transport Reference" := AdviceHeader_LT."Transport Reference";
                    WarehouseReceiptHeader_PT."Est. Time of Departure ETD" := AdviceHeader_LT."Est. Time of Departure ETD";
                    WarehouseReceiptHeader_PT."Port of Departure" := AdviceHeader_LT."Port of Departure";
                    WarehouseReceiptHeader_PT."Port of Arrival" := AdviceHeader_LT."Port of Arrival";
                    WarehouseReceiptHeader_PT."Estimated Time of Arrival ETA" := AdviceHeader_LT."Estimated Time of Arrival ETA";
                    WarehouseReceiptHeader_PT."Bill of Lading No." := AdviceHeader_LT."Bill of Lading No.";
                    WarehouseReceiptHeader_PT."Container Type" := AdviceHeader_LT."Container Type";
                    WarehouseReceiptHeader_PT."Container No." := AdviceHeader_LT."Container No.";
                    WarehouseReceiptHeader_PT."No. of Boxes" := AdviceHeader_LT."No. of Boxes";
                    WarehouseReceiptHeader_PT."Type of shipment" := AdviceHeader_LT."Type of shipment";
                    WarehouseReceiptHeader_PT."Unit Volume" := AdviceHeader_LT."Unit Volume";
                    WarehouseReceiptHeader_PT.Weight := AdviceHeader_LT.Weight;
                    WarehouseReceiptHeader_PT."Customs Registration No." := AdviceHeader_LT."Customs Registration No.";
                    WarehouseReceiptHeader_PT."Transport Method" := AdviceHeader_LT."Transport Method";
                end;
            Database::"Sales Line":
                begin
                    SalesHeader_LT.Get(WarehouseRequest_PT."Source Subtype", WarehouseRequest_PT."Source No.");
                    WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Customer;
                    WarehouseReceiptHeader_PT.Validate("Destination No.", SalesHeader_LT."Sell-to Customer No.");
                    WarehouseReceiptHeader_PT."Currency Code" := SalesHeader_LT."Currency Code";
                    WarehouseReceiptHeader_PT."Vendor Shipment No." := SalesHeader_LT."External Document No.";
                    WarehouseReceiptHeader_PT."Vendor Invoice No." := SalesHeader_LT."External Document No.";
                end;
            Database::"Transfer Line":
                begin
                    TransferHeader_LT.Get(WarehouseRequest_PT."Source No.");
                    WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Location;
                    WarehouseReceiptHeader_PT."Destination No." := TransferHeader_LT."Transfer-to Code";
                    WarehouseReceiptHeader_PT."Shipping Agent Code" := TransferHeader_LT."Shipping Agent Code";
                    WarehouseReceiptHeader_PT."Expected Receipt Date" := TransferHeader_LT."Receipt Date";
                end;
        end;
        // ...Fashion BEDAV FD 15.03.16
    end;

    [Scope('OnPrem')]
    procedure CheckIfAdviceLine2RecptLine_FN(AdviceLine: Record "Advice Line"): Boolean
    begin
        AdviceLine.CalcFields("Whse. Outstanding Qty. (Base)");
        if Abs(AdviceLine."Outstanding Quantity") <= Abs(AdviceLine."Whse. Outstanding Qty. (Base)") then
            exit;
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure AdviceLine2ReceiptLine_FN(WhseReceiptHeader: Record "Warehouse Receipt Header"; AdviceLine: Record "Advice Line")
    var
        WhseReceiptLine: Record "Warehouse Receipt Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchLineBuffer_LT: Record "Purchase Line";
        WhseMgt_LC: Codeunit "Whse. Management";
        WhseRcptLineFunctions_LC: Codeunit "Whse. Rcpt. Line Functions";
    begin
        with WhseReceiptLine do begin
            Reset();
            "No." := WhseReceiptHeader."No.";
            SetRange("No.", "No.");
            LockTable();
            if Find('+') then;

            Init();
            "Line No." := "Line No." + 10000;
            "Source Type" := Database::"Advice Line";
            "Source Subtype" := 0;
            "Source No." := AdviceLine."Document No.";
            "Source Line No." := AdviceLine."Line No.";
            // "Source Document" := WhseMgt_LC.GetSourceDocument("Source Type", "Source Subtype");  // BEDAV FD 17.12.2015
            "Source Document FN" := "Source Document FN"::Advice;
            "Location Code" := AdviceLine."Location Code";
            Validate("Item No.", AdviceLine."Item No.");
            Validate("Variant Code", AdviceLine."Variant Code");
            "EAN-Code" := AdviceLine."EAN-Code";

            PostedWhseReceiptLine_LT.Get(AdviceLine."Posted Whse. Receipt No.", AdviceLine."Posted Whse. Receipt Line No.");
            "Unit of Measure Code" := PostedWhseReceiptLine_LT."Unit of Measure Code";
            "Qty. per Unit of Measure" := PostedWhseReceiptLine_LT."Qty. per Unit of Measure";
            Description := PostedWhseReceiptLine_LT.Description;
            "Description 2" := PostedWhseReceiptLine_LT."Description 2";
            Validate("Qty. Received", Abs(AdviceLine."Quantity Received Total"));
            "Due Date" := AdviceLine."Expected Receipt Date";
            Validate(Quantity, Abs(AdviceLine.Quantity));
            "Starting Date" := AdviceLine."Expected Receipt Date";
            "Bin Code" := PostedWhseReceiptLine_LT."Bin Code";

            SetQtysOnRcptLine(WhseReceiptLine, Abs(AdviceLine.Quantity), Abs(AdviceLine.Quantity));  // BEDAV TK 30.06.2015 Ticket 458 Avis nicht mehrfach in WE holen

            PurchLineBuffer_LT."Direct Unit Cost" := PostedWhseReceiptLine_LT."Direct Unit Cost";
            PurchLineBuffer_LT."Line Discount %" := PostedWhseReceiptLine_LT."Line Discount %";
            PurchLineBuffer_LT.Quantity := AdviceLine.Quantity;
            PurchLineBuffer_LT.Amount := PostedWhseReceiptLine_LT.Amount;
            PurchLineBuffer_LT."Amount (LCY)" := PostedWhseReceiptLine_LT."Amount (LCY)";
            PurchLineBuffer_LT."Currency Code" := PostedWhseReceiptLine_LT."Currency Code";

            WhseRcptLineFunctions_LC.FillWhseRcptLineFields_FN(WhseReceiptLine, PurchLineBuffer_LT);  // beterna CLI 30.07.19

            "Order No." := AdviceLine."Source No.";
            "Order Line No." := AdviceLine."Source Line No.";

            UpdateReceiptLine(WhseReceiptLine, WhseReceiptHeader);
            CreateReceiptLine(WhseReceiptLine);
        end;
    end;

    local procedure CreateReceiptLine(var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        Item: Record Item;
    begin
        // beterna SKe 07.02.2020
        // analog codeunit 5750 "Whse.-Create Source Document"
        with WhseReceiptLine do begin
            Item."No." := "Item No.";
            Item.ItemSKUGet(Item, "Location Code", "Variant Code");
            "Shelf No." := Item."Shelf No.";
            Status := GetLineStatus();
            Insert();
        end;
    end;

    local procedure UpdateReceiptLine(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        // beterna SKe 07.02.2020
        // analog codeunit 5750 "Whse.-Create Source Document"
        with WhseReceiptLine do begin
            if WhseReceiptHeader."Zone Code" <> '' then
                Validate("Zone Code", WhseReceiptHeader."Zone Code");
            if WhseReceiptHeader."Bin Code" <> '' then
                Validate("Bin Code", WhseReceiptHeader."Bin Code");
            if WhseReceiptHeader."Cross-Dock Zone Code" <> '' then
                Validate("Cross-Dock Zone Code", WhseReceiptHeader."Cross-Dock Zone Code");
            if WhseReceiptHeader."Cross-Dock Bin Code" <> '' then
                Validate("Cross-Dock Bin Code", WhseReceiptHeader."Cross-Dock Bin Code");
        end;
    end;

    local procedure SetQtysOnRcptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; Qty: Decimal; QtyBase: Decimal)
    begin
        // beterna SKe 07.02.2020
        // analog codeunit 5750 "Whse.-Create Source Document"
        with WarehouseReceiptLine do begin
            Quantity := Qty;
            "Qty. (Base)" := QtyBase;
            InitOutstandingQtys();
        end;
    end;
}
