/// <summary>
/// [whse-receipt-matrix]
/// Modules: 
/// </summary>
codeunit 5079205 "BET FN Whse Rcpt Ln Mtx Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Warehouse Rcpt Ln Mtx" = rimd,
                      tabledata "Field" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = ri,
                      tabledata "Warehouse Receipt Header" = rm,
                      tabledata "Warehouse Receipt Line" = rmid,
                      tabledata "Warehouse Request" = r;

    var
        AcceptSurplusInReceiptQst: Label 'There are surpluses in receipt. Accept them?';
        NoLineWithReceiptQuantitiesFoundErr: Label 'No Line with Receipt Quantities found.';
        NoVariantsFoundForItemErr: Label 'No Variants found to Item %1 Colour %2, Size Run %3, Size %4.', Comment = '%1 %2 %3 %4';
        ProcessingCancelledMsg: Label 'Processing was canceled.';

    procedure GetSizesAndOrders(WhseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine2_LT: Record "Purchase Line";
        PurchaseLine_LT: Record "Purchase Line";
        WhseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseRequest_LT: Record "Warehouse Request";
        RR_L: RecordRef;
        RRReceipt_L: RecordRef;
        RRSize_L: RecordRef;
        FR_L: FieldRef;
        FRReceipt_L: FieldRef;
        FRSize_L: FieldRef;
        DecTemp_L: Decimal;
        Counter: Integer;
        LineNo_L: Integer;
    begin
        Clear(LineNo_L);
        WhseReceiptLineMatrix_LT.Reset();
        // Purchase Lines filtern
        PurchaseLine2_LT.Reset();
        PurchaseLine2_LT.SetCurrentKey("Document No.", "BET FN Status", "Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Outstanding Quantity");
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "BET FN Status", "Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Outstanding Quantity");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", WhseReceiptLine_PT."Item No.");
        PurchaseLine_LT.SetRange("BET FN Size Run", WhseReceiptLine_PT."BET FN Size Run");
        PurchaseLine_LT.SetRange("BET FN Colour", WhseReceiptLine_PT."BET FN Colour");
        PurchaseLine_LT.SetRange("Location Code", WhseReceiptLine_PT."Location Code");
        PurchaseLine_LT.SetRange("Buy-from Vendor No.", WhseReceiptLine_PT."BET FN Vendor No");
        PurchaseLine_LT.SetRange("BET FN Status", PurchaseLine_LT."BET FN Status"::Released);
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        if not PurchaseLine_LT.Find('-') then
            exit;
        // Receipt Lines filtern
        WhseReceiptLine_LT.Reset();
        WhseReceiptLine_LT.SetCurrentKey("No.", "Source Type", "Source Subtype", "Source No.");
        WhseReceiptLine_LT.SetRange("No.", WhseReceiptLine_PT."No.");
        WhseReceiptLine_LT.SetRange("Source Type", Database::"Purchase Line");
        WhseReceiptLine_LT.SetRange("Source Subtype", PurchaseLine_LT."Document Type"::Order);
        WhseReceiptLine_LT.SetRange("Item No.", WhseReceiptLine_PT."Item No.");
        WhseReceiptLine_LT.SetRange("BET FN Size Run", WhseReceiptLine_PT."BET FN Size Run");
        WhseReceiptLine_LT.SetRange("BET FN Colour", WhseReceiptLine_PT."BET FN Colour");
        WhseReceiptLine_LT.SetRange("Location Code", WhseReceiptLine_PT."Location Code");
        // Size Runs Assigned filtern
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", WhseReceiptLine_PT."Item No.");
        SizeRunsAssigned_LT.SetRange("Size Run", WhseReceiptLine_PT."BET FN Size Run");
        if not SizeRunsAssigned_LT.IsEmpty() then begin
            SizesAssigned_LT.SetCurrentKey("Size Run", SizesAssigned_LT.Sequence, SizesAssigned_LT.Size);
            SizesAssigned_LT.SetRange("Size Run", WhseReceiptLine_PT."BET FN Size Run");

            Clear(Counter);
            if SizesAssigned_LT.Find('-') then begin
                // Matrix Size Line erzeugen
                CreateMatrixLine(WhseReceiptLineMatrix_LT, WhseReceiptLine_PT, '', '', WhseReceiptLineMatrix_LT."Line Type"::Size, 0D, LineNo_L);
                RRSize_L.GetTable(WhseReceiptLineMatrix_LT);
                Clear(Counter);
                repeat
                    Counter := Counter + 1;
                    FRSize_L := RRSize_L.Field(199 + Counter);
                    FRSize_L.Value := Format(SizesAssigned_LT.Size);
                until SizesAssigned_LT.Next() = 0;

                RRSize_L.Modify();
            end else
                exit;
        end else
            exit;
        // Matrix Receipt Line erzeugen
        CreateMatrixLine(WhseReceiptLineMatrix_LT, WhseReceiptLine_PT, '', '', WhseReceiptLineMatrix_LT."Line Type"::Receipt, 0D, LineNo_L);
        RRReceipt_L.GetTable(WhseReceiptLineMatrix_LT);

        repeat
            // Schleife über Purchase Lines
            if WarehouseRequest_LT.Get(WarehouseRequest_LT.Type::Inbound,
                                       PurchaseLine_LT."Location Code", 39, 1, PurchaseLine_LT."Document No.")
            then begin
                PurchaseHeader_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.");
                WhseReceiptLine_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
                WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLine_PT."No.");
                WhseReceiptLineMatrix_LT.SetRange("Document Type", PurchaseLine_LT."Document Type");
                WhseReceiptLineMatrix_LT.SetRange("Document No.", PurchaseLine_LT."Document No.");
                WhseReceiptLineMatrix_LT.SetRange("Item No.", PurchaseLine_LT."No.");
                WhseReceiptLineMatrix_LT.SetRange("Size Run", PurchaseLine_LT."BET FN Size Run");
                WhseReceiptLineMatrix_LT.SetRange(Colour, PurchaseLine_LT."BET FN Colour");
                WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Ordered);
                if not WhseReceiptLineMatrix_LT.Find('+') then begin
                    WhseReceiptLineMatrix_LT.Reset();
                    // Matrix Order Line erzeugen
                    CreateMatrixLine(WhseReceiptLineMatrix_LT,
                                     WhseReceiptLine_PT,
                                     PurchaseLine_LT."Document No.",
                                     PurchaseLine_LT."Location Code",
                                     WhseReceiptLineMatrix_LT."Line Type"::Ordered,
                                     PurchaseHeader_LT."Expected Receipt Date",
                                     LineNo_L);

                    RR_L.GetTable(WhseReceiptLineMatrix_LT);
                    PurchaseLine2_LT.CopyFilters(PurchaseLine_LT);
                    PurchaseLine2_LT.SetRange("Document No.", PurchaseLine_LT."Document No.");

                    SizesAssigned_LT.Find('-');

                    Clear(Counter);
                    repeat
                        Counter := Counter + 1;
                        FRSize_L := RRSize_L.Field(199 + Counter);

                        PurchaseLine2_LT.SetRange("BET FN Size", Format(FRSize_L.Value()));
                        PurchaseLine2_LT.CalcSums("Outstanding Quantity");

                        FR_L := RR_L.Field(199 + Counter);

                        if PurchaseLine2_LT."Outstanding Quantity" <> 0 then
                            FR_L.Value := Format(PurchaseLine2_LT."Outstanding Quantity")
                        else
                            FR_L.Value := '';
                    until SizesAssigned_LT.Next() = 0;

                    RR_L.Modify();
                    // Matrix "To Receive" Line erzeugen
                    CreateMatrixLine(WhseReceiptLineMatrix_LT,
                                     WhseReceiptLine_PT,
                                     PurchaseLine_LT."Document No.",
                                     PurchaseLine_LT."Location Code",
                                     WhseReceiptLineMatrix_LT."Line Type"::"To Receive",
                                     PurchaseHeader_LT."Expected Receipt Date",
                                     LineNo_L);

                    RR_L.GetTable(WhseReceiptLineMatrix_LT);

                    SizesAssigned_LT.Find('-');

                    Clear(Counter);
                    repeat
                        Counter := Counter + 1;
                        FRSize_L := RRSize_L.Field(199 + Counter);

                        WhseReceiptLine_LT.SetRange("BET FN Size", Format(FRSize_L.Value()));
                        WhseReceiptLine_LT.CalcSums("Qty. to Receive");

                        FR_L := RR_L.Field(199 + Counter);
                        FRReceipt_L := RRReceipt_L.Field(199 + Counter);

                        if WhseReceiptLine_LT."Qty. to Receive" <> 0 then
                            FR_L.Value := Format(WhseReceiptLine_LT."Qty. to Receive")
                        else
                            FR_L.Value := '';
                        // Increment Matrix Receipt Line
                        if not Evaluate(DecTemp_L, Format(FRReceipt_L.Value())) then
                            DecTemp_L := 0;
                        if (DecTemp_L + WhseReceiptLine_LT."Qty. to Receive") <> 0 then
                            FRReceipt_L.Value := Format(DecTemp_L + WhseReceiptLine_LT."Qty. to Receive")
                        else
                            FRReceipt_L.Value := '';
                    until SizesAssigned_LT.Next() = 0;

                    RR_L.Modify();
                end;
            end;
        until PurchaseLine_LT.Next() = 0;

        RRReceipt_L.Modify();
        RRReceipt_L.Close();
        RR_L.Close();
        RRSize_L.Close();
        PurchaseLine_LT.Reset();
        // Matrix Outstanding Line erzeugen
        CreateMatrixLine(WhseReceiptLineMatrix_LT, WhseReceiptLine_PT, '', '',
                         WhseReceiptLineMatrix_LT."Line Type"::Outstanding, 0D, LineNo_L);

        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLine_PT."No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLine_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLine_PT."BET FN Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLine_PT."BET FN Colour");
        WhseReceiptLineMatrix_LT.SetFilter("Line Type", '%1|%2',
                                           WhseReceiptLineMatrix_LT."Line Type"::"To Receive",
                                           WhseReceiptLineMatrix_LT."Line Type"::Receipt);
        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                WhseReceiptLineMatrix_LT."Total Quantity" := CalculateSum(WhseReceiptLineMatrix_LT);
                WhseReceiptLineMatrix_LT.Modify();
            until WhseReceiptLineMatrix_LT.Next() = 0;

    end;

    procedure CreateMatrixLine(var WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; WhseReceiptLine_PT: Record "Warehouse Receipt Line"; DocumentNo_L: Code[20]; LocationCode_L: Code[20]; TypeOfLine: Integer; LineDate_L: Date; var LineNo_L: Integer)
    begin
        LineNo_L := LineNo_L + 10000;

        WhseReceiptLineMatrix_PT.Init();
        WhseReceiptLineMatrix_PT."Warehouse Receipt No." := WhseReceiptLine_PT."No.";
        WhseReceiptLineMatrix_PT."Assigned Receipt Line No." := WhseReceiptLine_PT."Line No.";
        WhseReceiptLineMatrix_PT."Line No." := LineNo_L;
        WhseReceiptLineMatrix_PT."Item No." := WhseReceiptLine_PT."Item No.";
        WhseReceiptLineMatrix_PT."Size Run" := WhseReceiptLine_PT."BET FN Size Run";
        WhseReceiptLineMatrix_PT.Colour := WhseReceiptLine_PT."BET FN Colour";
        WhseReceiptLineMatrix_PT."Colour Description" := WhseReceiptLine_PT."BET FN Colour Description";
        WhseReceiptLineMatrix_PT."Vendor Colour Code" := WhseReceiptLine_PT."BET FN Vendor Colour Code";
        WhseReceiptLineMatrix_PT."Vendor Colour Description" := WhseReceiptLine_PT."BET FN Vendor Colour Desc";

        WhseReceiptLineMatrix_PT."Line Type" := TypeOfLine;
        WhseReceiptLineMatrix_PT."Document Type" := WhseReceiptLineMatrix_PT."Document Type"::"1";
        WhseReceiptLineMatrix_PT."Document No." := DocumentNo_L;
        WhseReceiptLineMatrix_PT."Location Code" := CopyStr(LocationCode_L, 1, MaxStrLen(WhseReceiptLineMatrix_PT."Location Code"));
        WhseReceiptLineMatrix_PT.Date := LineDate_L;
        WhseReceiptLineMatrix_PT."Document Class" := WhseReceiptLineMatrix_PT."Document Class"::Inbound;
        WhseReceiptLineMatrix_PT.Insert();
    end;

    procedure CalculateSum(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"): Decimal
    var
        FieldTab_R_L: Record "Field";
        RR_L: RecordRef;
        FR_L: FieldRef;
        Decimal_L: Decimal;
        Total_L: Decimal;
    begin
        // Berechnet Zeilensummen
        Clear(Total_L);

        if WhseReceiptLineMatrix_PT."Line Type" > 0 then begin
            RR_L.GetTable(WhseReceiptLineMatrix_PT);

            FieldTab_R_L.Reset();
            FieldTab_R_L.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
            FieldTab_R_L.SetFilter(FieldName, 'Field*');

            if FieldTab_R_L.Find('-') then
                repeat
                    // Schleife über Größen bzw. Mengenfelder
                    FR_L := RR_L.Field(FieldTab_R_L."No.");

                    if Evaluate(Decimal_L, Format(FR_L.Value())) then
                        Total_L := Total_L + Decimal_L;
                until FieldTab_R_L.Next() = 0;
        end;

        exit(Total_L);
    end;

    procedure CalculateOutstanding(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; var CodeQty_L: Code[10]; FieldNo_L: Integer)
    var
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        RR_L: RecordRef;
        FR_L: FieldRef;
        DecQty_L: Decimal;
        DecTemp_L: Decimal;
    begin
        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLineMatrix_LT.SetFilter("Line No.", '<>%1', WhseReceiptLineMatrix_PT."Line No.");

        case WhseReceiptLineMatrix_PT."Line Type" of
            WhseReceiptLineMatrix_PT."Line Type"::Receipt:
                if not Evaluate(DecQty_L, CodeQty_L) then
                    DecQty_L := 0;
            WhseReceiptLineMatrix_PT."Line Type"::"To Receive":
                begin
                    // Ermittle Wareneingangsmenge
                    if not Evaluate(DecQty_L, CodeQty_L) then
                        DecQty_L := 0;

                    WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Receipt);
                    if not WhseReceiptLineMatrix_LT.Find('-') then
                        Error(NoLineWithReceiptQuantitiesFoundErr);

                    RR_L.GetTable(WhseReceiptLineMatrix_LT);
                    FR_L := RR_L.Field(FieldNo_L);

                    if not Evaluate(DecTemp_L, Format(FR_L.Value())) then
                        DecTemp_L := 0;

                    DecTemp_L := DecTemp_L - DecQty_L;
                    DecQty_L := DecTemp_L;
                end;
            else
                exit;
        end;

        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::"To Receive");
        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                // Ermittle "To Receipt" Quantities
                RR_L.GetTable(WhseReceiptLineMatrix_LT);
                FR_L := RR_L.Field(FieldNo_L);

                if not Evaluate(DecTemp_L, Format(FR_L.Value())) then
                    DecTemp_L := 0;

                DecQty_L := DecQty_L - DecTemp_L;
            until WhseReceiptLineMatrix_LT.Next() = 0;

        // Übertrage "Minus"-Restmengen in Wareneingangsmenge
        if DecQty_L < 0 then begin

            case WhseReceiptLineMatrix_PT."Line Type" of

                WhseReceiptLineMatrix_PT."Line Type"::Receipt:
                    begin
                        if not Evaluate(DecTemp_L, CodeQty_L) then
                            DecTemp_L := 0;

                        DecTemp_L := DecTemp_L - DecQty_L;
                        CodeQty_L := Format(DecTemp_L);
                    end;

                WhseReceiptLineMatrix_PT."Line Type"::"To Receive":
                    begin
                        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Receipt);
                        if not WhseReceiptLineMatrix_LT.Find('-') then
                            Error(NoLineWithReceiptQuantitiesFoundErr);

                        RR_L.GetTable(WhseReceiptLineMatrix_LT);
                        FR_L := RR_L.Field(FieldNo_L);

                        if not Evaluate(DecTemp_L, Format(FR_L.Value())) then
                            DecTemp_L := 0;

                        DecTemp_L := DecTemp_L - DecQty_L;

                        if DecTemp_L <> 0 then
                            FR_L.Value := Format(DecTemp_L)
                        else
                            FR_L.Value := '';

                        RR_L.Modify();

                        // Berechne Summe
                        WhseReceiptLineMatrix_LT.Find('-');
                        WhseReceiptLineMatrix_LT."Total Quantity" := CalculateSum(WhseReceiptLineMatrix_LT);
                        WhseReceiptLineMatrix_LT.Modify();
                    end;
                else
                    exit;
            end;

            DecQty_L := 0;
        end;

        // Schreibe Restmenge
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Outstanding);
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;

        RR_L.GetTable(WhseReceiptLineMatrix_LT);
        FR_L := RR_L.Field(FieldNo_L);

        if DecQty_L <> 0 then
            FR_L.Value := Format(DecQty_L)
        else
            FR_L.Value := '';

        RR_L.Modify();
        RR_L.Close();

        // Berechne Summen
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Outstanding);
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;

        WhseReceiptLineMatrix_LT."Total Quantity" := CalculateSum(WhseReceiptLineMatrix_LT);
        WhseReceiptLineMatrix_LT.Modify();
    end;

    procedure SetShipToZero(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx")
    var
        WhseReceiptLineMatrix2_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        FieldTab_R_L: Record "Field";
        RR_L: RecordRef;
        FR_L: FieldRef;
        Temp_L: Integer;
    begin
        // Setzt bereits verteilte Mengen zurück
        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::"To Receive");
        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                RR_L.GetTable(WhseReceiptLineMatrix_LT);

                FieldTab_R_L.Reset();
                FieldTab_R_L.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
                FieldTab_R_L.SetFilter(FieldName, 'Field*');

                if FieldTab_R_L.Find('-') then
                    repeat
                        // Schleife über Größenfelder
                        FR_L := RR_L.Field(FieldTab_R_L."No.");
                        FR_L.Value := Format('');
                    until FieldTab_R_L.Next() = 0;

                FieldTab_R_L.SetFilter(FieldName, 'Total*');

                if FieldTab_R_L.Find('-') then
                    repeat
                        // Schleife über Summenfelder
                        FR_L := RR_L.Field(FieldTab_R_L."No.");
                        FR_L.Value := 0;
                    until FieldTab_R_L.Next() = 0;

                RR_L.Modify();
                RR_L.Close();

            until WhseReceiptLineMatrix_LT.Next() = 0;

        // Reset Restmengensatz
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Receipt);
        WhseReceiptLineMatrix_LT.Find('-');

        WhseReceiptLineMatrix2_LT.Reset();
        WhseReceiptLineMatrix2_LT.CopyFilters(WhseReceiptLineMatrix_LT);
        WhseReceiptLineMatrix2_LT.SetRange("Line Type", WhseReceiptLineMatrix2_LT."Line Type"::Outstanding);
        WhseReceiptLineMatrix2_LT.Find('-');

        Temp_L := WhseReceiptLineMatrix2_LT."Line No.";
        WhseReceiptLineMatrix2_LT := WhseReceiptLineMatrix_LT;
        WhseReceiptLineMatrix2_LT."Line No." := Temp_L;
        WhseReceiptLineMatrix2_LT."Line Type" := WhseReceiptLineMatrix2_LT."Line Type"::Outstanding;
        WhseReceiptLineMatrix2_LT.Modify();
    end;

    procedure SetShipToFirstDate(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx")
    var
        FieldTab_R_L: Record "Field";
        RROrder_L: RecordRef;
        RROut_L: RecordRef;
        RRToReceive_L: RecordRef;
        FROrder_L: FieldRef;
        FROut_L: FieldRef;
        FRToReceive_L: FieldRef;
        DecOrder_L: Decimal;
        DecOut_L: Decimal;
        DecRest_L: Decimal;
        DecToReceive_L: Decimal;
    begin
        // Übernimmt alle Liefermengen soweit möglich in die erste Order
        WhseReceiptLineMatrix_PT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_PT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_PT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_PT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLineMatrix_PT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Outstanding);

        if not WhseReceiptLineMatrix_PT.Find('-') then
            exit;

        RROut_L.GetTable(WhseReceiptLineMatrix_PT);
        // Recordref Restmengen

        WhseReceiptLineMatrix_PT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::"To Receive");

        if not WhseReceiptLineMatrix_PT.Find('-') then
            exit;

        RRToReceive_L.GetTable(WhseReceiptLineMatrix_PT);
        // Recordref "To Receive"-Mengen

        WhseReceiptLineMatrix_PT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Ordered);

        if not WhseReceiptLineMatrix_PT.Find('-') then
            exit;

        RROrder_L.GetTable(WhseReceiptLineMatrix_PT);
        // Recordref Restbestellungsmengen

        FieldTab_R_L.Reset();
        FieldTab_R_L.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
        FieldTab_R_L.SetFilter(FieldName, 'Field*');

        if FieldTab_R_L.Find('-') then
            repeat
                // Schleife über Größen bzw. Mengenfelder
                FROut_L := RROut_L.Field(FieldTab_R_L."No.");
                FRToReceive_L := RRToReceive_L.Field(FieldTab_R_L."No.");
                FROrder_L := RROrder_L.Field(FieldTab_R_L."No.");

                if not Evaluate(DecOut_L, Format(FROut_L.Value())) then
                    DecOut_L := 0;

                if not Evaluate(DecToReceive_L, Format(FRToReceive_L.Value())) then
                    DecToReceive_L := 0;

                if not Evaluate(DecOrder_L, Format(FROrder_L.Value())) then
                    DecOrder_L := 0;

                // Berechnung Mengen
                if (DecToReceive_L <> DecOrder_L) and (DecOut_L <> 0) then begin
                    DecRest_L := DecOrder_L - DecToReceive_L;
                    if DecOut_L >= DecRest_L then begin
                        DecToReceive_L := DecToReceive_L + DecRest_L;
                        DecOut_L := DecOut_L - DecRest_L;
                    end else begin
                        DecToReceive_L := DecToReceive_L + DecOut_L;
                        DecOut_L := 0;
                    end;
                end;

                // Speicherung Mengen
                if DecOut_L <> 0 then
                    FROut_L.Value := Format(DecOut_L)
                else
                    FROut_L.Value := '';

                if DecToReceive_L <> 0 then
                    FRToReceive_L.Value := Format(DecToReceive_L)
                else
                    FRToReceive_L.Value := '';

            until FieldTab_R_L.Next() = 0;

        // Speicherung Records
        RROut_L.Modify();
        RRToReceive_L.Modify();

        RROut_L.Close();
        RRToReceive_L.Close();

        // Neuberechnung Summen
        WhseReceiptLineMatrix_PT.SetFilter("Line Type", '%1|%2',
                                           WhseReceiptLineMatrix_PT."Line Type"::"To Receive",
                                           WhseReceiptLineMatrix_PT."Line Type"::Outstanding);

        if WhseReceiptLineMatrix_PT.Find('-') then
            repeat
                WhseReceiptLineMatrix_PT."Total Quantity" := CalculateSum(WhseReceiptLineMatrix_PT);
                WhseReceiptLineMatrix_PT.Modify();
            until WhseReceiptLineMatrix_PT.Next() = 0;
    end;

    [Obsolete('#32269 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure SetShipToAllQuantities(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; LocationFilter_P: Text[1024]; DocumentNoFilter_P: Text[1024]; DateFilter_P: Text[1024])
    var
        WhseReceiptLineMatrix2_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        FieldTab_LT: Record "Field";
        RROrder_L: RecordRef;
        RROut_L: RecordRef;
        RRToReceive_L: RecordRef;
        FROrder_L: FieldRef;
        FROut_L: FieldRef;
        FRToReceive_L: FieldRef;
        DecOrder_L: Decimal;
        DecOut_L: Decimal;
        DecRest_L: Decimal;
        DecToReceive_L: Decimal;
    begin
        // Übernimmt alle Liefermengen soweit möglich in alle Orders
        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.CopyFilters(WhseReceiptLineMatrix_PT);
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Outstanding);
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;

        // Recordref WE-Restmengen
        RROut_L.GetTable(WhseReceiptLineMatrix_LT);

        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix2_LT."Line Type"::"To Receive");
        WhseReceiptLineMatrix_LT.SetFilter("Location Code", LocationFilter_P);
        WhseReceiptLineMatrix_LT.SetFilter(Date, DateFilter_P);
        WhseReceiptLineMatrix_LT.SetFilter("Document No.", DocumentNoFilter_P);

        WhseReceiptLineMatrix2_LT.Reset();
        WhseReceiptLineMatrix2_LT.CopyFilters(WhseReceiptLineMatrix_LT);

        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                // Recordref "To Receive"-Mengen
                RRToReceive_L.GetTable(WhseReceiptLineMatrix_LT);

                WhseReceiptLineMatrix2_LT.SetRange("Document No.", WhseReceiptLineMatrix_LT."Document No.");
                WhseReceiptLineMatrix2_LT.SetRange("Document Type", WhseReceiptLineMatrix_LT."Document Type");
                WhseReceiptLineMatrix2_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Ordered);

                if WhseReceiptLineMatrix2_LT.Find('-') then begin
                    // Recordref Restbestellungsmengen
                    RROrder_L.GetTable(WhseReceiptLineMatrix2_LT);

                    FieldTab_LT.Reset();
                    FieldTab_LT.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
                    FieldTab_LT.SetFilter(FieldName, 'Field*');

                    if FieldTab_LT.Find('-') then
                        repeat
                            // Schleife über Größen bzw. Mengenfelder
                            FROut_L := RROut_L.Field(FieldTab_LT."No.");
                            FRToReceive_L := RRToReceive_L.Field(FieldTab_LT."No.");
                            FROrder_L := RROrder_L.Field(FieldTab_LT."No.");

                            if not Evaluate(DecOut_L, Format(FROut_L.Value())) then
                                DecOut_L := 0;

                            if not Evaluate(DecToReceive_L, Format(FRToReceive_L.Value())) then
                                DecToReceive_L := 0;

                            if not Evaluate(DecOrder_L, Format(FROrder_L.Value())) then
                                DecOrder_L := 0;

                            // Berechnung Mengen
                            if (DecToReceive_L <> DecOrder_L) and (DecOut_L <> 0) then begin
                                DecRest_L := DecOrder_L - DecToReceive_L;
                                if DecOut_L >= DecRest_L then begin
                                    DecToReceive_L := DecToReceive_L + DecRest_L;
                                    DecOut_L := DecOut_L - DecRest_L;
                                end else begin
                                    DecToReceive_L := DecToReceive_L + DecOut_L;
                                    DecOut_L := 0;
                                end;
                            end;

                            // Speicherung Mengen
                            if DecOut_L <> 0 then
                                FROut_L.Value := Format(DecOut_L)
                            else
                                FROut_L.Value := '';

                            if DecToReceive_L <> 0 then
                                FRToReceive_L.Value := Format(DecToReceive_L)
                            else
                                FRToReceive_L.Value := '';

                        until FieldTab_LT.Next() = 0;

                    // Speicherung Records
                    RROut_L.Modify();
                    RRToReceive_L.Modify();
                    RRToReceive_L.Close();
                end;

            until WhseReceiptLineMatrix_LT.Next() = 0;

        RROut_L.Close();

        // Neuberechnung Summen
        WhseReceiptLineMatrix_LT.SetRange("Location Code");
        WhseReceiptLineMatrix_LT.SetRange(Date);
        WhseReceiptLineMatrix_LT.SetRange("Document No.");
        WhseReceiptLineMatrix_LT.SetFilter("Line Type", '%1|%2',
                                           WhseReceiptLineMatrix_LT."Line Type"::"To Receive",
                                           WhseReceiptLineMatrix_LT."Line Type"::Outstanding);
        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                WhseReceiptLineMatrix_LT."Total Quantity" := CalculateSum(WhseReceiptLineMatrix_LT);
                WhseReceiptLineMatrix_LT.Modify();
            until WhseReceiptLineMatrix_LT.Next() = 0;
    end;

    procedure SetShipToAllQuantitiesNew(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; LocationFilter_P: Text; DocumentNoFilter_P: Text; DateFilter_P: Text)
    var
        WhseReceiptLineMatrix2_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        FieldTab_LT: Record "Field";
        RROrder_L: RecordRef;
        RROut_L: RecordRef;
        RRToReceive_L: RecordRef;
        FROrder_L: FieldRef;
        FROut_L: FieldRef;
        FRToReceive_L: FieldRef;
        DecOrder_L: Decimal;
        DecOut_L: Decimal;
        DecRest_L: Decimal;
        DecToReceive_L: Decimal;
    begin
        // Übernimmt alle Liefermengen soweit möglich in alle Orders
        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.CopyFilters(WhseReceiptLineMatrix_PT);
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Outstanding);
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;

        // Recordref WE-Restmengen
        RROut_L.GetTable(WhseReceiptLineMatrix_LT);

        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix2_LT."Line Type"::"To Receive");
        WhseReceiptLineMatrix_LT.SetFilter("Location Code", LocationFilter_P);
        WhseReceiptLineMatrix_LT.SetFilter(Date, DateFilter_P);
        WhseReceiptLineMatrix_LT.SetFilter("Document No.", DocumentNoFilter_P);

        WhseReceiptLineMatrix2_LT.Reset();
        WhseReceiptLineMatrix2_LT.CopyFilters(WhseReceiptLineMatrix_LT);

        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                // Recordref "To Receive"-Mengen
                RRToReceive_L.GetTable(WhseReceiptLineMatrix_LT);

                WhseReceiptLineMatrix2_LT.SetRange("Document No.", WhseReceiptLineMatrix_LT."Document No.");
                WhseReceiptLineMatrix2_LT.SetRange("Document Type", WhseReceiptLineMatrix_LT."Document Type");
                WhseReceiptLineMatrix2_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Ordered);

                if WhseReceiptLineMatrix2_LT.Find('-') then begin
                    // Recordref Restbestellungsmengen
                    RROrder_L.GetTable(WhseReceiptLineMatrix2_LT);

                    FieldTab_LT.Reset();
                    FieldTab_LT.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
                    FieldTab_LT.SetFilter(FieldName, 'Field*');

                    if FieldTab_LT.Find('-') then
                        repeat
                            // Schleife über Größen bzw. Mengenfelder
                            FROut_L := RROut_L.Field(FieldTab_LT."No.");
                            FRToReceive_L := RRToReceive_L.Field(FieldTab_LT."No.");
                            FROrder_L := RROrder_L.Field(FieldTab_LT."No.");

                            if not Evaluate(DecOut_L, Format(FROut_L.Value())) then
                                DecOut_L := 0;

                            if not Evaluate(DecToReceive_L, Format(FRToReceive_L.Value())) then
                                DecToReceive_L := 0;

                            if not Evaluate(DecOrder_L, Format(FROrder_L.Value())) then
                                DecOrder_L := 0;

                            // Berechnung Mengen
                            if (DecToReceive_L <> DecOrder_L) and (DecOut_L <> 0) then begin
                                DecRest_L := DecOrder_L - DecToReceive_L;
                                if DecOut_L >= DecRest_L then begin
                                    DecToReceive_L := DecToReceive_L + DecRest_L;
                                    DecOut_L := DecOut_L - DecRest_L;
                                end else begin
                                    DecToReceive_L := DecToReceive_L + DecOut_L;
                                    DecOut_L := 0;
                                end;
                            end;

                            // Speicherung Mengen
                            if DecOut_L <> 0 then
                                FROut_L.Value := Format(DecOut_L)
                            else
                                FROut_L.Value := '';

                            if DecToReceive_L <> 0 then
                                FRToReceive_L.Value := Format(DecToReceive_L)
                            else
                                FRToReceive_L.Value := '';

                        until FieldTab_LT.Next() = 0;

                    // Speicherung Records
                    RROut_L.Modify();
                    RRToReceive_L.Modify();
                    RRToReceive_L.Close();
                end;

            until WhseReceiptLineMatrix_LT.Next() = 0;

        RROut_L.Close();

        // Neuberechnung Summen
        WhseReceiptLineMatrix_LT.SetRange("Location Code");
        WhseReceiptLineMatrix_LT.SetRange(Date);
        WhseReceiptLineMatrix_LT.SetRange("Document No.");
        WhseReceiptLineMatrix_LT.SetFilter("Line Type", '%1|%2',
                                           WhseReceiptLineMatrix_LT."Line Type"::"To Receive",
                                           WhseReceiptLineMatrix_LT."Line Type"::Outstanding);
        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                WhseReceiptLineMatrix_LT."Total Quantity" := CalculateSum(WhseReceiptLineMatrix_LT);
                WhseReceiptLineMatrix_LT.Modify();
            until WhseReceiptLineMatrix_LT.Next() = 0;
    end;


    procedure SetShipToOrderQuantities(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; LocationFilter_P: Text; DocumentNoFilter_P: Text; DateFilter_P: Text)
    var
        WhseReceiptLineMatrix2_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        FieldTab_LT: Record "Field";
        RROrder_L: RecordRef;
        RROut_L: RecordRef;
        RRToReceive_L: RecordRef;
        FROrder_L: FieldRef;
        FROut_L: FieldRef;
        FRToReceive_L: FieldRef;
        DecOrder_L: Decimal;
        DecOut_L: Decimal;
    begin
        // Übernimmt Bestellmengen in Wareneingangsmenge
        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.CopyFilters(WhseReceiptLineMatrix_PT);
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Outstanding);
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;

        // Recordref WE-Restmengen
        RROut_L.GetTable(WhseReceiptLineMatrix_LT);

        // Setze WE-Mengen auf 0
        FieldTab_LT.Reset();
        FieldTab_LT.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
        FieldTab_LT.SetFilter(FieldName, 'Field*');

        if FieldTab_LT.Find('-') then
            repeat
                FROut_L := RROut_L.Field(FieldTab_LT."No.");
                FROut_L.Value := Format('');
                RROut_L.Modify();
            until FieldTab_LT.Next() = 0;

        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_LT."Line Type"::Receipt);

        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;

        // Recordref WE-Menge
        RROut_L.GetTable(WhseReceiptLineMatrix_LT);

        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix2_LT."Line Type"::"To Receive");
        WhseReceiptLineMatrix_LT.SetFilter("Location Code", LocationFilter_P);
        WhseReceiptLineMatrix_LT.SetFilter(Date, DateFilter_P);
        WhseReceiptLineMatrix_LT.SetFilter("Document No.", DocumentNoFilter_P);

        WhseReceiptLineMatrix2_LT.Reset();
        WhseReceiptLineMatrix2_LT.CopyFilters(WhseReceiptLineMatrix_LT);

        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                // Recordref "To Receive"-Mengen
                RRToReceive_L.GetTable(WhseReceiptLineMatrix_LT);

                WhseReceiptLineMatrix2_LT.SetRange("Document No.", WhseReceiptLineMatrix_LT."Document No.");
                WhseReceiptLineMatrix2_LT.SetRange("Document Type", WhseReceiptLineMatrix_LT."Document Type");
                WhseReceiptLineMatrix2_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Ordered);

                if WhseReceiptLineMatrix2_LT.Find('-') then begin
                    // Recordref Restbestellungsmengen
                    RROrder_L.GetTable(WhseReceiptLineMatrix2_LT);

                    FieldTab_LT.Reset();
                    FieldTab_LT.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
                    FieldTab_LT.SetFilter(FieldName, 'Field*');

                    if FieldTab_LT.Find('-') then
                        repeat
                            // Schleife über Größen bzw. Mengenfelder
                            FROut_L := RROut_L.Field(FieldTab_LT."No.");
                            FRToReceive_L := RRToReceive_L.Field(FieldTab_LT."No.");
                            FROrder_L := RROrder_L.Field(FieldTab_LT."No.");
                            if not Evaluate(DecOut_L, Format(FROut_L.Value())) then
                                DecOut_L := 0;
                            if not Evaluate(DecOrder_L, Format(FROrder_L.Value())) then
                                DecOrder_L := 0;
                            // Speicherung Mengen
                            DecOut_L := DecOut_L + DecOrder_L;
                            if DecOut_L <> 0 then
                                FROut_L.Value := Format(DecOut_L)
                            else
                                FROut_L.Value := '';
                            if DecOrder_L <> 0 then
                                FRToReceive_L.Value := Format(DecOrder_L)
                            else
                                FRToReceive_L.Value := '';
                        until FieldTab_LT.Next() = 0;

                    // Speicherung Records
                    RROut_L.Modify();
                    RRToReceive_L.Modify();
                    RRToReceive_L.Close();
                end;

            until WhseReceiptLineMatrix_LT.Next() = 0;

        RROut_L.Close();

        // Neuberechnung Summen
        WhseReceiptLineMatrix_LT.SetRange("Location Code");
        WhseReceiptLineMatrix_LT.SetRange(Date);
        WhseReceiptLineMatrix_LT.SetRange("Document No.");
        WhseReceiptLineMatrix_LT.SetFilter("Line Type", '%1|%2',
                                           WhseReceiptLineMatrix_LT."Line Type"::"To Receive",
                                           WhseReceiptLineMatrix_LT."Line Type"::Outstanding);

        if WhseReceiptLineMatrix_LT.Find('-') then
            repeat
                WhseReceiptLineMatrix_LT."Total Quantity" := CalculateSum(WhseReceiptLineMatrix_LT);
                WhseReceiptLineMatrix_LT.Modify();
            until WhseReceiptLineMatrix_LT.Next() = 0;
    end;

    procedure CheckSurplus(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; FieldNo_LT: Integer; TempText_L: Text[30]): Boolean
    var
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        RR_L: RecordRef;
        FR_L: FieldRef;
        QtyOrder_L: Decimal;
        QtyReceive_L: Decimal;
    begin
        // Ermittle Überlieferung
        if WhseReceiptLineMatrix_PT."Line Type" <> WhseReceiptLineMatrix_PT."Line Type"::"To Receive" then
            exit(false);
        if FieldNo_LT = 0 then
            exit(false);

        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Ordered);
        WhseReceiptLineMatrix_LT.SetRange("Document Type", WhseReceiptLineMatrix_PT."Document Type");
        WhseReceiptLineMatrix_LT.SetRange("Document No.", WhseReceiptLineMatrix_PT."Document No.");
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit(false);

        RR_L.GetTable(WhseReceiptLineMatrix_LT);
        FR_L := RR_L.Field(FieldNo_LT);

        if not Evaluate(QtyOrder_L, Format(FR_L.Value())) then
            QtyOrder_L := 0;

        if not Evaluate(QtyReceive_L, TempText_L) then
            exit(false);

        exit(QtyReceive_L > QtyOrder_L);
    end;

    procedure DisbandReceiptLineMatrix(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; WhseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        WhseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WhseReceiptLine2_LT: Record "Warehouse Receipt Line";
        WhseReceiptLine_LT: Record "Warehouse Receipt Line";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleasePurchaseDoc_LC: Codeunit "Release Purchase Document";
        RR_L: RecordRef;
        RRSize_L: RecordRef;
        FR_L: FieldRef;
        FRSize_L: FieldRef;
        AcceptSurplus_L: Boolean;
        CreateOrderLine_L: Boolean;
        DecQty_L: Decimal;
        DecTemp_L: Decimal;
        i: Integer;
        LineNo_L: Integer;
        QuantitiesCouldNotBeSplittedErr: Label 'Quantities could not be splitted correctly.';
        RemainingQuantityMustBeZeroErr: Label 'Remaining quantity must be 0.';
    begin
        // Löst Matrix auf - Übertragung der Mengen in Wareneingang
        AcceptSurplus_L := false;

        WhseReceiptLineMatrix_LT.Reset();
        WhseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLineMatrix_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLineMatrix_LT.SetRange("Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLineMatrix_LT.SetRange(Colour, WhseReceiptLineMatrix_PT.Colour);

        // Error, wenn Restmengen übrig
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Outstanding);
        if (WhseReceiptLineMatrix_LT.Find('-')) and (WhseReceiptLineMatrix_LT."Total Quantity" <> 0) then
            Error(RemainingQuantityMustBeZeroErr);

        // Initialisiere Size-RecRef, wenn keine Sizeline gefunden, dann Exit
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::Size);
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;

        RRSize_L.GetTable(WhseReceiptLineMatrix_LT);

        // Exit wenn keine "To Receive" Zeile gefunden
        WhseReceiptLineMatrix_LT.SetRange("Line Type", WhseReceiptLineMatrix_PT."Line Type"::"To Receive");
        if not WhseReceiptLineMatrix_LT.Find('-') then
            exit;
        WarehouseReceiptHeader_LT.Get(WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        if WarehouseReceiptHeader_LT."BET FN Source Type" = 0 then begin
            WarehouseReceiptHeader_LT."BET FN Source Type" := Database::"Purchase Line";
            WarehouseReceiptHeader_LT.Modify();
        end else
            WarehouseReceiptHeader_LT.TestField("BET FN Source Type", Database::"Purchase Line");

        // Wareneingangsmenge auf 0 setzen in Receiptlines die bereits für diese Artikelvariante angelegt wurden
        WhseReceiptLine_LT.Reset();
        WhseReceiptLine_LT.SetRange("No.", WhseReceiptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLine_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLine_LT.SetRange("BET FN Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLine_LT.SetRange("BET FN Colour", WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLine_LT.ModifyAll("Qty. to Receive", 0, true);

        // Orderzeile(n) holen
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "BET FN Status", "Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Outstanding Quantity");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", WhseReceiptLineMatrix_PT."Item No.");
        PurchaseLine_LT.SetRange("BET FN Size Run", WhseReceiptLineMatrix_PT."Size Run");
        PurchaseLine_LT.SetRange("BET FN Colour", WhseReceiptLineMatrix_PT.Colour);
        PurchaseLine_LT.SetRange("BET FN Status", PurchaseLine_LT."BET FN Status"::Released);
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        PurchaseLine_LT.Ascending(false);

        // letzte Receiptline LineNo holen
        WhseReceiptLine_LT.Reset();
        WhseReceiptLine_LT.SetRange("No.", WhseReceiptLine_PT."No.");
        WhseReceiptLine_LT.ReadIsolation := WhseReceiptLine_PT.ReadIsolation::UpdLock;

        if WhseReceiptLine_LT.FindLast() then
            LineNo_L := WhseReceiptLine_LT."Line No."
        else
            LineNo_L := 0;

        repeat
            PurchaseLine_LT.SetRange("Document No.", WhseReceiptLineMatrix_LT."Document No.");
            RR_L.GetTable(WhseReceiptLineMatrix_LT);
            for i := WhseReceiptLineMatrix_LT.FieldNo("Field 1") to WhseReceiptLineMatrix_LT.FieldNo("Field 40") do begin
                //for i := WhseReceiptLineMatrix_LT.FieldNo("Field 1") to WhseReceiptLineMatrix_LT.FieldNo("Field 20") do begin
                FRSize_L := RRSize_L.Field(i);
                FR_L := RR_L.Field(i);

                if (Evaluate(DecQty_L, Format(FR_L.Value()))) and (DecQty_L > 0) then begin
                    // Orderzeile(n) holen
                    CreateOrderLine_L := false;

                    PurchaseLine_LT.SetRange("BET FN Size", Format(FRSize_L.Value()));
                    if PurchaseLine_LT.Find('-') then
                        repeat
                            // Create Receipt Lines
                            if DecQty_L > PurchaseLine_LT."Outstanding Quantity" then
                                DecTemp_L := PurchaseLine_LT."Outstanding Quantity"
                            else
                                DecTemp_L := DecQty_L;
                            CreateReceiptLine(WhseReceiptLineMatrix_PT, PurchaseLine_LT, DecTemp_L, LineNo_L, false);
                            DecQty_L := DecQty_L - DecTemp_L;
                        until (PurchaseLine_LT.Next() = 0) or (DecQty_L = 0)
                    else
                        CreateOrderLine_L := true;

                    if DecQty_L > 0 then begin
                        if not AcceptSurplus_L then
                            if not ConfirmManagement.GetResponse(AcceptSurplusInReceiptQst, false) then
                                Error(ProcessingCancelledMsg)
                            else
                                AcceptSurplus_L := true;

                        if not CreateOrderLine_L then
                            // Überlieferung auf letzte Zeile übertragen
                            CreateReceiptLine(WhseReceiptLineMatrix_PT, PurchaseLine_LT, DecQty_L, LineNo_L, true)
                        else begin
                            // Komplettüberlieferung auf neue EK-Zeile
                            // Reopen Purchase Header
                            PurchaseHeader_LT.Get(WhseReceiptLineMatrix_LT."Document Type", WhseReceiptLineMatrix_LT."Document No.");
                            ReleasePurchaseDoc_LC.Reopen(PurchaseHeader_LT);
                            if not CreateOrderLine(PurchaseHeader_LT, WhseReceiptLineMatrix_PT, Format(FRSize_L.Value()), DecQty_L, PurchaseLine_LT) then
                                Error(QuantitiesCouldNotBeSplittedErr);

                            // Release Purchase Header
                            ReleasePurchaseDoc_LC.Run(PurchaseHeader_LT);
                            // Überlieferung in WE übernehmen
                            CreateReceiptLine(WhseReceiptLineMatrix_PT, PurchaseLine_LT, DecQty_L, LineNo_L, true);
                            DecQty_L := 0;
                        end;
                    end;
                end;
            end;

        until WhseReceiptLineMatrix_LT.Next() = 0;

        // Lösche Receiptlines mit leerer Wareneingangsmenge
        WhseReceiptLine2_LT.Reset();
        WhseReceiptLine2_LT.SetRange("No.", WhseReceiptLine_PT."No.");
        WhseReceiptLine2_LT.SetRange("Item No.", WhseReceiptLineMatrix_PT."Item No.");
        WhseReceiptLine2_LT.SetRange("BET FN Size Run", WhseReceiptLineMatrix_PT."Size Run");
        WhseReceiptLine2_LT.SetRange("BET FN Colour", WhseReceiptLineMatrix_PT.Colour);
        WhseReceiptLine2_LT.SetRange("Qty. to Receive", 0);
        WhseReceiptLine2_LT.DeleteAll(true);

        // Lösche Matrixzeilen
        WhseReceiptLineMatrix_LT.SetRange("Line Type");
        WhseReceiptLineMatrix_LT.DeleteAll();
    end;

    procedure CreateReceiptLine(WhseRecieptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; PurchaseLine_PT: Record "Purchase Line"; DecQty_L: Decimal; var LineNo_L: Integer; Surplus_L: Boolean)
    var
        WhseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WhseReceiptLine_LT: Record "Warehouse Receipt Line";
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
        OldQtyDec_L: Decimal;
    begin
        // Prüfe, ob Receiptline bereits existiert
        WhseReceiptLine_LT.Reset();
        WhseReceiptLine_LT.SetRange(WhseReceiptLine_LT."No.", WhseRecieptLineMatrix_PT."Warehouse Receipt No.");
        WhseReceiptLine_LT.SetRange(WhseReceiptLine_LT."Item No.", PurchaseLine_PT."No.");
        WhseReceiptLine_LT.SetRange(WhseReceiptLine_LT."Variant Code", PurchaseLine_PT."Variant Code");
        WhseReceiptLine_LT.SetRange(WhseReceiptLine_LT."Source No.", PurchaseLine_PT."Document No.");
        WhseReceiptLine_LT.SetRange(WhseReceiptLine_LT."Source Line No.", PurchaseLine_PT."Line No.");
        if WhseReceiptLine_LT.Find('-') then begin
            // Trage Wareneingangsmenge neu ein
            OldQtyDec_L := WhseReceiptLine_LT."Qty. to Receive";
            WhseReceiptLine_LT.Validate(WhseReceiptLine_LT.Quantity, PurchaseLine_PT."Outstanding Quantity");
            if Surplus_L then begin
                // WhseReceiptLine_LT.AllowingOverShip_FN(true);
                WhseReceiptHeader_LT.Get(WhseReceiptLine_LT."No.");
                WhseReceiptHeader_LT."BET FN Allowance Overship" := true;
                WhseReceiptHeader_LT.Modify();
                WhseReceiptLine_LT.Validate(WhseReceiptLine_LT."Qty. to Receive", OldQtyDec_L + DecQty_L);
            end else
                WhseReceiptLine_LT.Validate(WhseReceiptLine_LT."Qty. to Receive", DecQty_L);

            WhseReceiptLine_LT."Starting Date" := WorkDate();
            WhseReceiptLine_LT.Status := WhseReceiptLine_LT.GetLineStatus();
            WhseRcptLineFunctions_LC.FillWhseRcptLineFields_FN(WhseReceiptLine_LT, PurchaseLine_PT);
            WhseReceiptLine_LT.Modify();
        end else begin
            // Füge neue Receiptline ein
            LineNo_L := LineNo_L + 10000;
            WhseReceiptLine_LT.Init();
            WhseReceiptLine_LT."No." := WhseRecieptLineMatrix_PT."Warehouse Receipt No.";
            WhseReceiptLine_LT."Line No." := LineNo_L;
            WhseReceiptLine_LT."BET FN Vendor No" := PurchaseLine_PT."Buy-from Vendor No.";
            WhseReceiptLine_LT.Validate(WhseReceiptLine_LT."Item No.", PurchaseLine_PT."No.");
            WhseReceiptLine_LT.Validate(WhseReceiptLine_LT."Variant Code", PurchaseLine_PT."Variant Code");
            WhseReceiptLine_LT."Source Document" := WhseReceiptLine_LT."Source Document"::"Purchase Order";
            WhseReceiptLine_LT."Source Type" := Database::"Purchase Line";
            WhseReceiptLine_LT."Source No." := PurchaseLine_PT."Document No.";
            WhseReceiptLine_LT."Source Line No." := PurchaseLine_PT."Line No.";
            WhseReceiptLine_LT."Source Subtype" := 1;
            WhseReceiptLine_LT."Unit of Measure Code" := PurchaseLine_PT."Unit of Measure Code";
            WhseReceiptLine_LT."Qty. per Unit of Measure" := PurchaseLine_PT."Qty. per Unit of Measure";
            WhseReceiptLine_LT.Description := PurchaseLine_PT.Description;
            WhseReceiptLine_LT."Description 2" := PurchaseLine_PT."Description 2";
            WhseReceiptLine_LT."Location Code" := PurchaseLine_PT."Location Code";
            WhseReceiptLine_LT.Validate(WhseReceiptLine_LT.Quantity, PurchaseLine_PT."Outstanding Quantity");
            WhseReceiptLine_LT.Validate(WhseReceiptLine_LT."Qty. to Receive", DecQty_L);
            WhseReceiptLine_LT."Starting Date" := WorkDate();
            WhseReceiptLine_LT.Status := WhseReceiptLine_LT.GetLineStatus();

            WhseReceiptHeader_LT.Reset();
            if WhseReceiptHeader_LT.Get(WhseReceiptLine_LT."No.") then
                UpdateReceiptLine(WhseReceiptLine_LT, WhseReceiptHeader_LT);

            WhseRcptLineFunctions_LC.FillWhseRcptLineFields_FN(WhseReceiptLine_LT, PurchaseLine_PT);
            WhseReceiptLine_LT.Insert(true);
        end;

    end;

    procedure CreateOrderLine(var PurchaseHeader_PT: Record "Purchase Header"; WarehouseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; Size_P: Code[10]; DecQty_P: Decimal; var PurchaseLine_PT: Record "Purchase Line"): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
        LastNo_L: Integer;
    begin
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", WarehouseReceiptLineMatrix_PT."Item No.");
        ItemVariant_LT.SetRange("BET FN Size Run", WarehouseReceiptLineMatrix_PT."Size Run");
        ItemVariant_LT.SetRange("BET FN Size", Size_P);
        ItemVariant_LT.SetRange("BET FN Colour", WarehouseReceiptLineMatrix_PT.Colour);
        if not ItemVariant_LT.FindFirst() then
            Error(NoVariantsFoundForItemErr, WarehouseReceiptLineMatrix_PT."Item No.", WarehouseReceiptLineMatrix_PT."Size Run", Size_P,
                   WarehouseReceiptLineMatrix_PT.Colour);
        // Prüfe, ob Purchase Line bereits existiert
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange(PurchaseLine_LT."Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange(PurchaseLine_LT."Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.ReadIsolation := PurchaseLine_LT.ReadIsolation::UpdLock;

        if PurchaseLine_LT.FindLast() then
            LastNo_L := PurchaseLine_LT."Line No."
        else
            LastNo_L := 0;

        PurchaseLine_LT.SetCurrentKey(PurchaseLine_LT.Type, PurchaseLine_LT."No.", PurchaseLine_LT."Variant Code");
        PurchaseLine_LT.SetRange(PurchaseLine_LT.Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange(PurchaseLine_LT."No.", ItemVariant_LT."Item No.");
        PurchaseLine_LT.SetRange(PurchaseLine_LT."Variant Code", ItemVariant_LT.Code);
        if not PurchaseLine_LT.FindFirst() then begin
            // WareHouseAllowOvership_FN(true);
            // PurchaseHeader_PT."Whse. Allow Overship" := true;
            // PurchaseHeader_PT.Modify();
            PurchaseLineFlags_LC.SetWhseAllowOvership(true);
            LastNo_L := LastNo_L + 10000;
            PurchaseLine_LT.Init();
            PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
            PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";
            PurchaseLine_LT."Line No." := LastNo_L;
            PurchaseLine_LT.Validate(PurchaseLine_LT."Buy-from Vendor No.", PurchaseHeader_PT."Buy-from Vendor No.");
            PurchaseLine_LT.Validate(PurchaseLine_LT.Type, PurchaseLine_LT.Type::Item);
            PurchaseLine_LT.Validate(PurchaseLine_LT."Location Code", PurchaseHeader_PT."Location Code");
            PurchaseLine_LT.Validate(PurchaseLine_LT."No.", WarehouseReceiptLineMatrix_PT."Item No.");
            PurchaseLine_LT.Validate(PurchaseLine_LT."Variant Code", ItemVariant_LT.Code);
            PurchaseLine_LT.Validate(PurchaseLine_LT.Quantity, 0);
            PurchaseLine_LT.Validate(PurchaseLine_LT."Qty. to Receive", DecQty_P);
            PurchaseLine_LT.Insert(true);

            PurchaseLineFlags_LC.SetWhseAllowOvership(false);

            PurchaseLine_PT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.");
            exit(true);
        end else
            exit(false);

    end;

    local procedure UpdateReceiptLine(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        if WhseReceiptHeader."Zone Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Zone Code", WhseReceiptHeader."Zone Code");
        if WhseReceiptHeader."Bin Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Bin Code", WhseReceiptHeader."Bin Code");
        if WhseReceiptHeader."Cross-Dock Zone Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Cross-Dock Zone Code", WhseReceiptHeader."Cross-Dock Zone Code");
        if WhseReceiptHeader."Cross-Dock Bin Code" <> '' then
            WhseReceiptLine.Validate(WhseReceiptLine."Cross-Dock Bin Code", WhseReceiptHeader."Cross-Dock Bin Code");

    end;
}

