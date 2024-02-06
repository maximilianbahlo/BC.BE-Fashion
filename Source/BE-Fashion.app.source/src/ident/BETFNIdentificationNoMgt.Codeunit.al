/// <summary>
/// [ident]
/// Modules: 
/// </summary>
codeunit 5079473 "BET FN Identification No Mgt"
{
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";


    procedure InsertReservationEntry(Variant_PV: Variant; IdentCard_PT: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        TransferLine_LT: Record "Transfer Line";
        RecordRef_LRR: RecordRef;
        TableHasToBeImplementedErr: Label 'Table %1 has to be implemented.', Comment = '%1';
        YouCanOnlyUseTablesForInputErr: Label 'You can only use tables for input.';
    begin
        if Quantity_P = 0 then
            exit;

        if IdentCard_PT."No." = '' then
            exit;

        if not Variant_PV.IsRecord() then
            Error(YouCanOnlyUseTablesForInputErr);

        RecordRef_LRR.GetTable(Variant_PV);

        case RecordRef_LRR.Number() of
            Database::"Purchase Line":
                begin
                    RecordRef_LRR.SetTable(PurchaseLine_LT);
                    CreateEntryFromPurchase(PurchaseLine_LT, IdentCard_PT, Quantity_P);
                end;

            Database::"Sales Line":
                begin
                    RecordRef_LRR.SetTable(SalesLine_LT);
                    CreateEntryFromSale(SalesLine_LT, IdentCard_PT, Quantity_P);
                end;

            Database::"Transfer Line":
                begin
                    RecordRef_LRR.SetTable(TransferLine_LT);

                    CreateEntryFromTransfer(TransferLine_LT, IdentCard_PT, Quantity_P, 1); //Outbound
                    CreateEntryFromTransfer(TransferLine_LT, IdentCard_PT, Quantity_P, 0); //Inbound
                end;

            Database::"Item Journal Line":
                begin
                    RecordRef_LRR.SetTable(ItemJournalLine_LT);

                    CreateEntryFromItemJrl(ItemJournalLine_LT, IdentCard_PT, Quantity_P);
                end;

            else
                Error(TableHasToBeImplementedErr, Format(RecordRef_LRR.Number()));
        end;
    end;

    local procedure CreateEntryFromPurchase(PurchaseLine_PT: Record "Purchase Line"; IdentCard_PT: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        ReservationEntry_LT: Record "Reservation Entry";
        ReservQuantity_L: Decimal;
        LastEntry_L: Integer;
        Multiply_L: Integer;
        SerialNoAlreadyScannedErr: Label 'Serial No. %1 already scanned.', Comment = '%1';
    begin
        if PurchaseLine_PT."Document Type" in [PurchaseLine_PT."Document Type"::"Return Order", PurchaseLine_PT."Document Type"::"Credit Memo"] then
            Multiply_L := -1
        else
            Multiply_L := 1;
        ReservQuantity_L := Quantity_P * Multiply_L;

        if IdentCard_PT."Ident Numbers Type" = IdentCard_PT."Ident Numbers Type"::"Single Ident" then begin
            //Prüfe, ob bereits eingefügt bei Seriennummer
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Purchase Line");
            ReservationEntry_LT.SetRange("Source Subtype", PurchaseLine_PT."Document Type");
            ReservationEntry_LT.SetRange("Source ID", PurchaseLine_PT."Document No.");
            ReservationEntry_LT.SetRange("Source Ref. No.", PurchaseLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            if not ReservationEntry_LT.IsEmpty() then
                Error(SerialNoAlreadyScannedErr, IdentCard_PT."No.");
        end else begin
            //Prüfe und ergänze vorhandene Zeile bei Chargennummer
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Purchase Line");
            ReservationEntry_LT.SetRange("Source Subtype", PurchaseLine_PT."Document Type");
            ReservationEntry_LT.SetRange("Source ID", PurchaseLine_PT."Document No.");
            ReservationEntry_LT.SetRange("Source Ref. No.", PurchaseLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
            if ReservationEntry_LT.Find('-') then begin
                ReservationEntry_LT."Quantity (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Quantity += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Handle (Base)" += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Invoice (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Modify();
                exit;
            end;
        end;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.LockTable();
        if ReservationEntry_LT.FindLast() then
            LastEntry_L := ReservationEntry_LT."Entry No." + 1
        else
            LastEntry_L := 1;

        ReservationEntry_LT.Init();
        ReservationEntry_LT."Entry No." := LastEntry_L;

        case PurchaseLine_PT."Document Type" of
            PurchaseLine_PT."Document Type"::Order:
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
            PurchaseLine_PT."Document Type"::"Return Order":
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
            PurchaseLine_PT."Document Type"::"Credit Memo":
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
            PurchaseLine_PT."Document Type"::Invoice:
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
        end;

        case PurchaseLine_PT."BET FN Identification Nos Type" of
            PurchaseLine_PT."BET FN Identification Nos Type"::"Group Ident":
                begin
                    ReservationEntry_LT."Quantity (Base)" := ReservQuantity_L;
                    ReservationEntry_LT.Quantity := ReservQuantity_L;
                    ReservationEntry_LT."Qty. to Handle (Base)" := ReservQuantity_L;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := ReservQuantity_L;
                    ReservationEntry_LT."Lot No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot No.";
                end;
            PurchaseLine_PT."BET FN Identification Nos Type"::"Single Ident":
                begin
                    ReservationEntry_LT."Quantity (Base)" := Multiply_L;
                    ReservationEntry_LT.Quantity := Multiply_L;
                    ReservationEntry_LT."Qty. to Handle (Base)" := Multiply_L;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := Multiply_L;
                    ReservationEntry_LT."Serial No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Lot No." := IdentCard_PT."Main Ident No.";
                    if (ReservationEntry_LT."Lot No." <> '') and (ReservationEntry_LT."Serial No." <> '') then
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot and Serial No."
                    else
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Serial No.";
                end;
        end;

        ReservationEntry_LT."Quantity Invoiced (Base)" := 0;
        ReservationEntry_LT."Creation Date" := WorkDate();
        ReservationEntry_LT."Created By" := BETFNHelpersGeneral.ReturnUserId();
        ReservationEntry_LT."Source Subtype" := PurchaseLine_PT."Document Type".AsInteger();
        ReservationEntry_LT."Source ID" := PurchaseLine_PT."Document No.";
        ReservationEntry_LT.Description := PurchaseLine_PT.Description;
        //ReservationEntry_LT.Positive := ReservationEntry_LT."Quantity (Base)" < 0;
        ReservationEntry_LT.Positive := ReservationEntry_LT."Quantity (Base)" > 0;

        ReservationEntry_LT."Item No." := PurchaseLine_PT."No.";
        ReservationEntry_LT."Location Code" := PurchaseLine_PT."Location Code";
        ReservationEntry_LT."Qty. per Unit of Measure" := PurchaseLine_PT."Qty. per Unit of Measure";
        ReservationEntry_LT."Source Type" := Database::"Purchase Line";
        ReservationEntry_LT."Source Ref. No." := PurchaseLine_PT."Line No.";
        ReservationEntry_LT."Variant Code" := PurchaseLine_PT."Variant Code";

        ReservationEntry_LT."BET FN Size Run" := PurchaseLine_PT."BET FN Size Run";
        ReservationEntry_LT."BET FN Size" := PurchaseLine_PT."BET FN Size";
        ReservationEntry_LT."BET FN Colour" := PurchaseLine_PT."BET FN Colour";

        if PurchaseLine_PT."Document Type" in [PurchaseLine_PT."Document Type"::"Return Order", PurchaseLine_PT."Document Type"::"Credit Memo"] then
            ReservationEntry_LT."Shipment Date" := PurchaseLine_PT."Expected Receipt Date"
        else
            ReservationEntry_LT."Expected Receipt Date" := PurchaseLine_PT."Expected Receipt Date";
        ReservationEntry_LT.Insert();
    end;

    local procedure CreateEntryFromSale(SalesLine_PT: Record "Sales Line"; IdentCard_PT: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        ReservationEntry_LT: Record "Reservation Entry";
        ReservQuantity_L: Decimal;
        LastEntry_L: Integer;
        Multiply_L: Integer;
        SerialNoAlreadyScannedErr: Label 'Serial No. %1 already scanned.', Comment = '%1';
    begin
        if SalesLine_PT."Document Type" in [SalesLine_PT."Document Type"::"Return Order", SalesLine_PT."Document Type"::"Credit Memo"] then
            Multiply_L := 1
        else
            Multiply_L := -1;
        ReservQuantity_L := Quantity_P * Multiply_L;

        //Prüfe, ob bereits eingefügt bei Seriennummer
        if IdentCard_PT."Ident Numbers Type" = IdentCard_PT."Ident Numbers Type"::"Single Ident" then begin
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Sales Line");
            ReservationEntry_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
            ReservationEntry_LT.SetRange("Source ID", SalesLine_PT."Document No.");
            ReservationEntry_LT.SetRange("Source Ref. No.", SalesLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            if not ReservationEntry_LT.IsEmpty() then
                Error(SerialNoAlreadyScannedErr, IdentCard_PT."No.");
        end else begin
            //Prüfe und ergänze vorhandene Zeile bei Chargennummer
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Sales Line");
            ReservationEntry_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
            ReservationEntry_LT.SetRange("Source ID", SalesLine_PT."Document No.");
            ReservationEntry_LT.SetRange("Source Ref. No.", SalesLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
            if ReservationEntry_LT.Find('-') then begin
                ReservationEntry_LT."Quantity (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Quantity += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Handle (Base)" += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Invoice (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Modify();
                exit;
            end;
        end;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.LockTable();
        if ReservationEntry_LT.FindLast() then
            LastEntry_L := ReservationEntry_LT."Entry No." + 1
        else
            LastEntry_L := 1;

        ReservationEntry_LT.Init();
        ReservationEntry_LT."Entry No." := LastEntry_L;
        ReservationEntry_LT.Positive := Multiply_L = 1;

        case SalesLine_PT."Document Type" of
            SalesLine_PT."Document Type"::Order:
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
            SalesLine_PT."Document Type"::"Return Order":
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
            SalesLine_PT."Document Type"::"Credit Memo":
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
            SalesLine_PT."Document Type"::Invoice:
                ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
        end;

        case SalesLine_PT."BET FN Identification Nos Type" of
            SalesLine_PT."BET FN Identification Nos Type"::"Group Ident":
                begin
                    ReservationEntry_LT."Quantity (Base)" := ReservQuantity_L;
                    ReservationEntry_LT.Quantity := ReservQuantity_L;
                    ReservationEntry_LT."Qty. to Handle (Base)" := ReservQuantity_L;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := ReservQuantity_L;
                    ReservationEntry_LT."Lot No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot No.";
                end;
            SalesLine_PT."BET FN Identification Nos Type"::"Single Ident":
                begin
                    ReservationEntry_LT."Quantity (Base)" := Multiply_L;
                    ReservationEntry_LT.Quantity := Multiply_L;
                    ReservationEntry_LT."Qty. to Handle (Base)" := Multiply_L;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := Multiply_L;
                    ReservationEntry_LT."Serial No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Lot No." := IdentCard_PT."Main Ident No.";
                    if (ReservationEntry_LT."Lot No." <> '') and (ReservationEntry_LT."Serial No." <> '') then
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot and Serial No."
                    else
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Serial No.";
                end;
        end;

        ReservationEntry_LT."Quantity Invoiced (Base)" := 0;
        ReservationEntry_LT."Creation Date" := WorkDate();
        ReservationEntry_LT."Created By" := BETFNHelpersGeneral.ReturnUserId();
        ReservationEntry_LT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
        ReservationEntry_LT."Source ID" := SalesLine_PT."Document No.";
        ReservationEntry_LT.Description := SalesLine_PT.Description;
        ReservationEntry_LT.Positive := ReservationEntry_LT."Quantity (Base)" > 0;

        ReservationEntry_LT."Item No." := SalesLine_PT."No.";
        ReservationEntry_LT."Location Code" := SalesLine_PT."Location Code";
        ReservationEntry_LT."Qty. per Unit of Measure" := SalesLine_PT."Qty. per Unit of Measure";
        ReservationEntry_LT."Source Type" := Database::"Sales Line";
        ReservationEntry_LT."Source Ref. No." := SalesLine_PT."Line No.";
        ReservationEntry_LT."Variant Code" := SalesLine_PT."Variant Code";

        ReservationEntry_LT."BET FN Size Run" := SalesLine_PT."BET FN Size Run";
        ReservationEntry_LT."BET FN Size" := SalesLine_PT."BET FN Size";
        ReservationEntry_LT."BET FN Colour" := SalesLine_PT."BET FN Colour";

        if SalesLine_PT."Document Type" in [SalesLine_PT."Document Type"::"Return Order", SalesLine_PT."Document Type"::"Credit Memo"] then
            ReservationEntry_LT."Expected Receipt Date" := SalesLine_PT."Shipment Date"
        else
            ReservationEntry_LT."Shipment Date" := SalesLine_PT."Shipment Date";
        ReservationEntry_LT.Insert();
    end;

    local procedure CreateEntryFromTransfer(TransferLine_PT: Record "Transfer Line"; IdentCard_PT: Record "BET FN Identification Card"; Quantity_P: Decimal; InOutbound_P: Option Inbound,Outbound)
    var
        ReservationEntry_LT: Record "Reservation Entry";
        ReservQuantity_L: Decimal;
        LastEntry_L: Integer;
        Multiply_L: Integer;
        SerialNoAlreadyScannedErr: Label 'Serial No. %1 already scanned.', Comment = '%1';
    begin
        if InOutbound_P = InOutbound_P::Outbound then
            Multiply_L := -1
        else
            Multiply_L := 1;
        ReservQuantity_L := Quantity_P * Multiply_L;

        //Prüfe, ob bereits eingefügt bei Seriennummer
        if IdentCard_PT."Ident Numbers Type" = IdentCard_PT."Ident Numbers Type"::"Single Ident" then begin
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Transfer Line");
            if InOutbound_P = InOutbound_P::Outbound then
                ReservationEntry_LT.SetRange("Source Subtype", 0)
            else
                ReservationEntry_LT.SetRange("Source Subtype", 1);
            ReservationEntry_LT.SetRange("Source ID", TransferLine_PT."Document No.");
            ReservationEntry_LT.SetRange("Source Ref. No.", TransferLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            if not ReservationEntry_LT.IsEmpty() then
                Error(SerialNoAlreadyScannedErr, IdentCard_PT."No.");
        end else begin
            //Prüfe und ergänze vorhandene Zeile bei Chargennummer
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Transfer Line");
            if InOutbound_P = InOutbound_P::Outbound then
                ReservationEntry_LT.SetRange("Source Subtype", 0)
            else
                ReservationEntry_LT.SetRange("Source Subtype", 1);
            ReservationEntry_LT.SetRange("Source ID", TransferLine_PT."Document No.");
            ReservationEntry_LT.SetRange("Source Ref. No.", TransferLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
            if ReservationEntry_LT.Find('-') then begin
                ReservationEntry_LT."Quantity (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Quantity += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Handle (Base)" += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Invoice (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Modify();
                exit;
            end;
        end;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.LockTable();
        if ReservationEntry_LT.FindLast() then
            LastEntry_L := ReservationEntry_LT."Entry No." + 1
        else
            LastEntry_L := 1;

        ReservationEntry_LT.Init();
        ReservationEntry_LT."Entry No." := LastEntry_L;
        ReservationEntry_LT."Item No." := TransferLine_PT."Item No.";
        ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
        ReservationEntry_LT."Creation Date" := WorkDate();
        ReservationEntry_LT."Created By" := BETFNHelpersGeneral.ReturnUserId();
        ReservationEntry_LT."Qty. per Unit of Measure" := TransferLine_PT."Qty. per Unit of Measure";
        ReservationEntry_LT."Variant Code" := TransferLine_PT."Variant Code";
        ReservationEntry_LT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        ReservationEntry_LT."BET FN Size" := TransferLine_PT."BET FN Size";
        ReservationEntry_LT."BET FN Colour" := TransferLine_PT."BET FN Colour";

        ReservationEntry_LT."Source Type" := Database::"Transfer Line";
        ReservationEntry_LT."Source ID" := TransferLine_PT."Document No.";
        ReservationEntry_LT."Source Ref. No." := TransferLine_PT."Line No.";

        case InOutbound_P of
            InOutbound_P::Outbound:
                begin
                    Multiply_L := -1;
                    ReservationEntry_LT."Location Code" := TransferLine_PT."Transfer-from Code";
                    ReservationEntry_LT."Source Subtype" := 0;
                    ReservationEntry_LT."Shipment Date" := TransferLine_PT."Shipment Date";
                end;
            InOutbound_P::Inbound:
                begin
                    Multiply_L := 1;
                    ReservationEntry_LT."Location Code" := TransferLine_PT."Transfer-to Code";
                    ReservationEntry_LT."Source Subtype" := 1;
                    ReservationEntry_LT."Expected Receipt Date" := TransferLine_PT."Receipt Date";
                end;
        end;

        case TransferLine_PT."BET FN Identification Nos Type" of
            TransferLine_PT."BET FN Identification Nos Type"::"Group Ident":
                begin
                    ReservationEntry_LT."Quantity (Base)" := ReservQuantity_L;
                    ReservationEntry_LT.Quantity := ReservQuantity_L;
                    ReservationEntry_LT."Qty. to Handle (Base)" := ReservQuantity_L;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := ReservQuantity_L;
                    ReservationEntry_LT."Lot No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot No.";
                end;

            TransferLine_PT."BET FN Identification Nos Type"::"Single Ident":
                begin
                    ReservationEntry_LT."Quantity (Base)" := Multiply_L;
                    ReservationEntry_LT.Quantity := Multiply_L;
                    ReservationEntry_LT."Qty. to Handle (Base)" := Multiply_L;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := Multiply_L;
                    ReservationEntry_LT."Serial No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Lot No." := IdentCard_PT."Main Ident No.";
                    if (ReservationEntry_LT."Lot No." <> '') and (ReservationEntry_LT."Serial No." <> '') then
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot and Serial No."
                    else
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Serial No.";
                end;
        end;

        ReservationEntry_LT."Quantity Invoiced (Base)" := 0;
        ReservationEntry_LT.Positive := ReservationEntry_LT."Quantity (Base)" > 0;
        ReservationEntry_LT.Insert();
    end;

    local procedure CreateEntryFromItemJrl_OLD(ItemJournalLine_PT: Record "Item Journal Line"; IdentCard_PT: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        ReservationEntry_LT: Record "Reservation Entry";
        ReservQuantity_L: Decimal;
        LastEntry_L: Integer;
        Multiply_L: Integer;
        SerialNoAlreadyScannedErr: Label 'Serial No. %1 already scanned.', Comment = '%1';
    begin
        case ItemJournalLine_PT."Entry Type" of
            ItemJournalLine_PT."Entry Type"::Sale, ItemJournalLine_PT."Entry Type"::"Negative Adjmt.":
                Multiply_L := -1;
            ItemJournalLine_PT."Entry Type"::Purchase, ItemJournalLine_PT."Entry Type"::"Positive Adjmt.":
                Multiply_L := 1;
            else
                Multiply_L := 1;
        end;
        ReservQuantity_L := Quantity_P * Multiply_L;

        //Prüfe, ob bereits eingefügt bei Seriennummer
        if IdentCard_PT."Ident Numbers Type" = IdentCard_PT."Ident Numbers Type"::"Single Ident" then begin
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Item Journal Line");
            ReservationEntry_LT.SetRange("Source Subtype", ItemJournalLine_PT."Entry Type");
            ReservationEntry_LT.SetRange("Source ID", ItemJournalLine_PT."Journal Template Name");
            ReservationEntry_LT.SetRange("Source Ref. No.", ItemJournalLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Source Batch Name", ItemJournalLine_PT."Journal Batch Name");
            ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            if not ReservationEntry_LT.IsEmpty() then
                Error(SerialNoAlreadyScannedErr, IdentCard_PT."No.");
        end else begin
            //Prüfe und ergänze vorhandene Zeile bei Chargennummer
            ReservationEntry_LT.Reset();
            ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.");
            ReservationEntry_LT.SetRange("Source Type", Database::"Item Journal Line");
            ReservationEntry_LT.SetRange("Source Subtype", ItemJournalLine_PT."Entry Type");
            ReservationEntry_LT.SetRange("Source ID", ItemJournalLine_PT."Journal Template Name");
            ReservationEntry_LT.SetRange("Source Ref. No.", ItemJournalLine_PT."Line No.");
            ReservationEntry_LT.SetRange("Source Batch Name", ItemJournalLine_PT."Journal Batch Name");
            ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
            if ReservationEntry_LT.Find('-') then begin
                ReservationEntry_LT."Quantity (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Quantity += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Handle (Base)" += ReservQuantity_L;
                ReservationEntry_LT."Qty. to Invoice (Base)" += ReservQuantity_L;
                ReservationEntry_LT.Modify();
                exit;
            end;
        end;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.LockTable();
        if ReservationEntry_LT.FindLast() then
            LastEntry_L := ReservationEntry_LT."Entry No." + 1
        else
            LastEntry_L := 1;

        ReservationEntry_LT.Init();
        ReservationEntry_LT."Entry No." := LastEntry_L;
        ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus;
        ReservationEntry_LT."Quantity (Base)" := ReservQuantity_L;
        ReservationEntry_LT.Quantity := ReservQuantity_L;
        ReservationEntry_LT."Qty. to Handle (Base)" := ReservQuantity_L;
        ReservationEntry_LT."Qty. to Invoice (Base)" := ReservQuantity_L;

        case ItemJournalLine_PT."BET FN Identification Nos Type" of
            ItemJournalLine_PT."BET FN Identification Nos Type"::"Group Ident":
                begin
                    ReservationEntry_LT."Lot No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot No.";
                end;
            ItemJournalLine_PT."BET FN Identification Nos Type"::"Single Ident":
                begin
                    ReservationEntry_LT."Serial No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Lot No." := IdentCard_PT."Main Ident No.";
                    if (ReservationEntry_LT."Lot No." <> '') and (ReservationEntry_LT."Serial No." <> '') then
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot and Serial No."
                    else
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Serial No.";
                end;
        end;

        ReservationEntry_LT."Quantity Invoiced (Base)" := 0;
        ReservationEntry_LT."Creation Date" := WorkDate();
        ReservationEntry_LT."Created By" := BETFNHelpersGeneral.ReturnUserId();
        ReservationEntry_LT."Source Subtype" := ItemJournalLine_PT."Entry Type".AsInteger();
        ReservationEntry_LT."Source ID" := ItemJournalLine_PT."Journal Template Name";
        ReservationEntry_LT."Source Type" := Database::"Item Journal Line";
        ReservationEntry_LT."Source Ref. No." := ItemJournalLine_PT."Line No.";
        ReservationEntry_LT."Source Batch Name" := ItemJournalLine_PT."Journal Batch Name";
        ReservationEntry_LT.Description := ItemJournalLine_PT.Description;
        ReservationEntry_LT.Positive := ItemJournalLine_PT."Quantity (Base)" < 0;
        ReservationEntry_LT."Item No." := ItemJournalLine_PT."Item No.";
        ReservationEntry_LT."Location Code" := ItemJournalLine_PT."Location Code";
        ReservationEntry_LT."Qty. per Unit of Measure" := ItemJournalLine_PT."Qty. per Unit of Measure";
        ReservationEntry_LT."Variant Code" := ItemJournalLine_PT."Variant Code";
        ReservationEntry_LT."BET FN Size Run" := ItemJournalLine_PT."BET FN Size Run";
        ReservationEntry_LT."BET FN Size" := ItemJournalLine_PT."BET FN Size";
        ReservationEntry_LT."BET FN Colour" := ItemJournalLine_PT."BET FN Colour";

        if ReservationEntry_LT."Quantity (Base)" > 0 then
            ReservationEntry_LT."Shipment Date" := ItemJournalLine_PT."Posting Date"
        else
            ReservationEntry_LT."Expected Receipt Date" := ItemJournalLine_PT."Posting Date";

        ReservationEntry_LT.Insert();
    end;

    local procedure CreateEntryFromItemJrl(ItemJournalLine_PT: Record "Item Journal Line"; IdentCard_PT: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        ReservationEntry_LT: Record "Reservation Entry";
        CreateReservEntry_LC: Codeunit "Create Reserv. Entry";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        ReservQuantity_L: Decimal;
        LastEntry_L: Integer;
        Multiply_L: Integer;
    begin
        if ItemJournalLine_PT."Item No." = '' then
            exit;
        if Quantity_P = 0 then
            exit;
        if ItemJournalLine_PT."Line No." = 0 then
            exit;
        if ItemJournalLine_PT."Location Code" = '' then
            exit;
        if ItemJournalLine_PT."Variant Code" = '' then
            exit;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Lot No.", "Serial No.", "Source ID", "Source Ref. No.", "Source Type", "Source Subtype",
                                          "Source Batch Name", "Reservation Status", "Source Prod. Order Line");
        case IdentCard_PT."Ident Numbers Type" of
            IdentCard_PT."Ident Numbers Type"::"Single Ident":
                begin
                    ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
                    ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."Main Ident No.");
                end;
            IdentCard_PT."Ident Numbers Type"::"Group Ident":
                ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
        end;
        ReservationEntry_LT.SetRange("Source Subtype", ItemJournalLine_PT."Entry Type");
        ReservationEntry_LT.SetRange("Source ID", ItemJournalLine_PT."Journal Template Name");
        ReservationEntry_LT.SetRange("Source Type", Database::"Item Journal Line");
        ReservationEntry_LT.SetRange("Source Ref. No.", ItemJournalLine_PT."Line No.");
        ReservationEntry_LT.SetRange("Source Batch Name", ItemJournalLine_PT."Journal Batch Name");
        if not ReservationEntry_LT.IsEmpty() then
            exit;

        ReservationEntry_LT.Reset();
        ReservationEntry_LT.LockTable();
        if ReservationEntry_LT.FindLast() then
            LastEntry_L := ReservationEntry_LT."Entry No." + 1
        else
            LastEntry_L := 1;

        ReservationEntry_LT.Init();
        ReservationEntry_LT."Entry No." := LastEntry_L;
        ReservationEntry_LT."Source Type" := Database::"Item Journal Line";
        ReservationEntry_LT."Source Subtype" := ItemJournalLine_PT."Entry Type".AsInteger();
        Multiply_L := CreateReservEntry_LC.SignFactor(ReservationEntry_LT);
        ReservQuantity_L := Quantity_P * Multiply_L;

        if ItemTrackingMgt_LC.IsOrderNetworkEntity(83, ItemJournalLine_PT."Entry Type".AsInteger()) then
            ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Surplus
        else
            ReservationEntry_LT."Reservation Status" := ReservationEntry_LT."Reservation Status"::Prospect;

        ReservationEntry_LT."Quantity (Base)" := ReservQuantity_L;
        ReservationEntry_LT.Quantity := ReservQuantity_L;
        ReservationEntry_LT."Qty. to Handle (Base)" := ReservQuantity_L;
        ReservationEntry_LT."Qty. to Invoice (Base)" := ReservQuantity_L;

        case ItemJournalLine_PT."BET FN Identification Nos Type" of
            ItemJournalLine_PT."BET FN Identification Nos Type"::"Group Ident":
                begin
                    ReservationEntry_LT."Lot No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot No.";
                end;
            ItemJournalLine_PT."BET FN Identification Nos Type"::"Single Ident":
                begin
                    ReservationEntry_LT."Serial No." := IdentCard_PT."No.";
                    ReservationEntry_LT."Lot No." := IdentCard_PT."Main Ident No.";
                    if (ReservationEntry_LT."Lot No." <> '') and (ReservationEntry_LT."Serial No." <> '') then
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Lot and Serial No."
                    else
                        ReservationEntry_LT."Item Tracking" := ReservationEntry_LT."Item Tracking"::"Serial No.";
                end;
        end;

        ReservationEntry_LT."Quantity Invoiced (Base)" := 0;
        ReservationEntry_LT."Creation Date" := WorkDate();
        ReservationEntry_LT."Created By" := BETFNHelpersGeneral.ReturnUserId();
        ReservationEntry_LT."Source Subtype" := ItemJournalLine_PT."Entry Type".AsInteger();
        ReservationEntry_LT."Source ID" := ItemJournalLine_PT."Journal Template Name";
        ReservationEntry_LT."Source Type" := Database::"Item Journal Line";
        ReservationEntry_LT."Source Ref. No." := ItemJournalLine_PT."Line No.";
        ReservationEntry_LT."Source Batch Name" := ItemJournalLine_PT."Journal Batch Name";
        ReservationEntry_LT.Description := ItemJournalLine_PT.Description;
        ReservationEntry_LT.Positive := not (ItemJournalLine_PT."Quantity (Base)" > 0);
        ReservationEntry_LT."Item No." := ItemJournalLine_PT."Item No.";
        ReservationEntry_LT."Location Code" := ItemJournalLine_PT."Location Code";
        ReservationEntry_LT."Qty. per Unit of Measure" := ItemJournalLine_PT."Qty. per Unit of Measure";
        ReservationEntry_LT."Variant Code" := ItemJournalLine_PT."Variant Code";
        ReservationEntry_LT."BET FN Size Run" := ItemJournalLine_PT."BET FN Size Run";
        ReservationEntry_LT."BET FN Size" := ItemJournalLine_PT."BET FN Size";
        ReservationEntry_LT."BET FN Colour" := ItemJournalLine_PT."BET FN Colour";

        if ReservationEntry_LT."Quantity (Base)" > 0 then
            ReservationEntry_LT."Shipment Date" := ItemJournalLine_PT."Posting Date"
        else
            ReservationEntry_LT."Expected Receipt Date" := ItemJournalLine_PT."Posting Date";

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer then begin // Transfer/Reclass
            ReservationEntry_LT."New Serial No." := ReservationEntry_LT."Serial No.";
            ReservationEntry_LT."New Lot No." := ReservationEntry_LT."Lot No.";
        end;

        ReservationEntry_LT.Insert();
    end;

    procedure ReduceReservationEntry(Variant_PV: Variant; IdentCard_PT: Record "BET FN Identification Card")
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        TransferLine_LT: Record "Transfer Line";
        RecordRef_LRR: RecordRef;
        TableHasToBeImplementedErr: Label 'Table %1 has to be implemented.', Comment = '%1';
        YouCanOnlyUseTablesErr: Label 'You can only use tables for input.';
    begin
        if IdentCard_PT."No." = '' then
            exit;

        if not Variant_PV.IsRecord() then
            Error(YouCanOnlyUseTablesErr);

        RecordRef_LRR.GetTable(Variant_PV);

        case RecordRef_LRR.Number() of
            Database::"Purchase Line":
                begin
                    RecordRef_LRR.SetTable(PurchaseLine_LT);

                    ReduceEntryFromPurchase(PurchaseLine_LT, IdentCard_PT);
                end;

            Database::"Sales Line":
                begin
                    RecordRef_LRR.SetTable(SalesLine_LT);

                    ReduceEntryFromSale(SalesLine_LT, IdentCard_PT);
                end;

            Database::"Transfer Line":
                begin
                    RecordRef_LRR.SetTable(TransferLine_LT);

                    ReduceEntryFromTransfer(TransferLine_LT, IdentCard_PT, 1); //Outbound
                    ReduceEntryFromTransfer(TransferLine_LT, IdentCard_PT, 0); //Inbound
                end;

            Database::"Item Journal Line":
                begin
                    RecordRef_LRR.SetTable(ItemJournalLine_LT);

                    ReduceEntryFromItemJrl(ItemJournalLine_LT, IdentCard_PT);
                end;
            else
                Error(TableHasToBeImplementedErr, Format(RecordRef_LRR.Number()));
        end;
    end;

    local procedure ReduceEntryFromPurchase(PurchaseLine_PT: Record "Purchase Line"; IdentCard_PT: Record "BET FN Identification Card")
    var
        ReservationEntry_LT: Record "Reservation Entry";
        Qty_L: Decimal;
    begin
        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID");
        ReservationEntry_LT.SetRange("Source Type", Database::"Purchase Line");
        ReservationEntry_LT.SetRange("Source Subtype", PurchaseLine_PT."Document Type");
        ReservationEntry_LT.SetRange("Source ID", PurchaseLine_PT."Document No.");
        ReservationEntry_LT.SetRange("Source Ref. No.", PurchaseLine_PT."Line No.");
        case IdentCard_PT."Ident Numbers Type" of
            IdentCard_PT."Ident Numbers Type"::"Single Ident":
                ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            IdentCard_PT."Ident Numbers Type"::"Group Ident":
                ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
        end;

        ReservationEntry_LT.FindFirst();
        if PurchaseLine_PT."Document Type" in [PurchaseLine_PT."Document Type"::"Return Order", PurchaseLine_PT."Document Type"::"Credit Memo"] then
            Qty_L := 1
        else
            Qty_L := -1;
        ReservationEntry_LT."Quantity (Base)" := ReservationEntry_LT."Quantity (Base)" + Qty_L;
        ReservationEntry_LT.Quantity := ReservationEntry_LT.Quantity + Qty_L;
        ReservationEntry_LT."Qty. to Handle (Base)" := ReservationEntry_LT."Qty. to Handle (Base)" + Qty_L;
        ReservationEntry_LT."Qty. to Invoice (Base)" := ReservationEntry_LT."Qty. to Invoice (Base)" + Qty_L;
        ReservationEntry_LT.Modify();

        if ReservationEntry_LT.Quantity = 0 then
            ReservationEntry_LT.Delete(true);
    end;

    local procedure ReduceEntryFromSale(SalesLine_PT: Record "Sales Line"; IdentCard_PT: Record "BET FN Identification Card")
    var
        ReservationEntry_LT: Record "Reservation Entry";
        Qty_L: Decimal;
    begin
        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID");
        ReservationEntry_LT.SetRange("Source Type", Database::"Sales Line");
        ReservationEntry_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        ReservationEntry_LT.SetRange("Source ID", SalesLine_PT."Document No.");
        ReservationEntry_LT.SetRange("Source Ref. No.", SalesLine_PT."Line No.");
        case IdentCard_PT."Ident Numbers Type" of
            IdentCard_PT."Ident Numbers Type"::"Single Ident":
                ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            IdentCard_PT."Ident Numbers Type"::"Group Ident":
                ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
        end;

        ReservationEntry_LT.FindFirst();
        if SalesLine_PT."Document Type" in [SalesLine_PT."Document Type"::"Return Order", SalesLine_PT."Document Type"::"Credit Memo"] then
            Qty_L := 1
        else
            Qty_L := -1;
        ReservationEntry_LT."Quantity (Base)" := ReservationEntry_LT."Quantity (Base)" - Qty_L;
        ReservationEntry_LT.Quantity := ReservationEntry_LT.Quantity - Qty_L;
        ReservationEntry_LT."Qty. to Handle (Base)" := ReservationEntry_LT."Qty. to Handle (Base)" - Qty_L;
        ReservationEntry_LT."Qty. to Invoice (Base)" := ReservationEntry_LT."Qty. to Invoice (Base)" - Qty_L;
        ReservationEntry_LT.Modify();

        if ReservationEntry_LT.Quantity = 0 then
            ReservationEntry_LT.Delete(true);
    end;

    local procedure ReduceEntryFromTransfer(TransferLine_PT: Record "Transfer Line"; IdentCard_PT: Record "BET FN Identification Card"; InOutbound_P: Option Inbound,Outbound)
    var
        ReservationEntry_LT: Record "Reservation Entry";
    begin
        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID");
        ReservationEntry_LT.SetRange("Source Type", Database::"Transfer Line");
        case InOutbound_P of
            InOutbound_P::Inbound:
                ReservationEntry_LT.SetRange("Source Subtype", 1);
            InOutbound_P::Outbound:
                ReservationEntry_LT.SetRange("Source Subtype", 0);
        end;

        ReservationEntry_LT.SetRange("Source ID", TransferLine_PT."Document No.");
        ReservationEntry_LT.SetRange("Source Ref. No.", TransferLine_PT."Line No.");

        case IdentCard_PT."Ident Numbers Type" of
            IdentCard_PT."Ident Numbers Type"::"Single Ident":
                ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            IdentCard_PT."Ident Numbers Type"::"Group Ident":
                ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
        end;

        ReservationEntry_LT.FindFirst();

        case InOutbound_P of
            InOutbound_P::Inbound:
                begin
                    ReservationEntry_LT."Quantity (Base)" := ReservationEntry_LT."Quantity (Base)" - 1;
                    ReservationEntry_LT.Quantity := ReservationEntry_LT.Quantity - 1;
                    ReservationEntry_LT."Qty. to Handle (Base)" := ReservationEntry_LT."Qty. to Handle (Base)" - 1;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := ReservationEntry_LT."Qty. to Invoice (Base)" - 1;
                end;
            InOutbound_P::Outbound:
                begin
                    ReservationEntry_LT."Quantity (Base)" := ReservationEntry_LT."Quantity (Base)" + 1;
                    ReservationEntry_LT.Quantity := ReservationEntry_LT.Quantity + 1;
                    ReservationEntry_LT."Qty. to Handle (Base)" := ReservationEntry_LT."Qty. to Handle (Base)" + 1;
                    ReservationEntry_LT."Qty. to Invoice (Base)" := ReservationEntry_LT."Qty. to Invoice (Base)" + 1;
                end;
        end;
        ReservationEntry_LT.Modify();

        if ReservationEntry_LT.Quantity = 0 then
            ReservationEntry_LT.Delete(true);
    end;

    local procedure ReduceEntryFromItemJrl(ItemJournalLine_PT: Record "Item Journal Line"; IdentCard_PT: Record "BET FN Identification Card")
    var
        ReservationEntry_LT: Record "Reservation Entry";
        Multiply_L: Integer;
    begin
        ReservationEntry_LT.Reset();
        ReservationEntry_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID");
        ReservationEntry_LT.SetRange("Source Type", Database::"Item Journal Line");
        ReservationEntry_LT.SetRange("Source Subtype", ItemJournalLine_PT."Entry Type");
        ReservationEntry_LT.SetRange("Source ID", ItemJournalLine_PT."Journal Template Name");
        ReservationEntry_LT.SetRange("Source Ref. No.", ItemJournalLine_PT."Line No.");
        ReservationEntry_LT.SetRange("Source Batch Name", ItemJournalLine_PT."Journal Batch Name");
        case IdentCard_PT."Ident Numbers Type" of
            IdentCard_PT."Ident Numbers Type"::"Single Ident":
                ReservationEntry_LT.SetRange("Serial No.", IdentCard_PT."No.");
            IdentCard_PT."Ident Numbers Type"::"Group Ident":
                ReservationEntry_LT.SetRange("Lot No.", IdentCard_PT."No.");
        end;

        ReservationEntry_LT.FindFirst();

        case ItemJournalLine_PT."Entry Type" of
            ItemJournalLine_PT."Entry Type"::Sale, ItemJournalLine_PT."Entry Type"::"Negative Adjmt.":
                Multiply_L := -1;
            ItemJournalLine_PT."Entry Type"::Purchase, ItemJournalLine_PT."Entry Type"::"Positive Adjmt.":
                Multiply_L := 1;
            else
                Multiply_L := 1;
        end;

        ReservationEntry_LT."Quantity (Base)" := ReservationEntry_LT."Quantity (Base)" - Multiply_L;
        ReservationEntry_LT.Quantity := ReservationEntry_LT.Quantity - Multiply_L;
        ReservationEntry_LT."Qty. to Handle (Base)" := ReservationEntry_LT."Qty. to Handle (Base)" - Multiply_L;
        ReservationEntry_LT."Qty. to Invoice (Base)" := ReservationEntry_LT."Qty. to Invoice (Base)" - Multiply_L;
        ReservationEntry_LT.Modify();

        if ReservationEntry_LT.Quantity = 0 then
            ReservationEntry_LT.Delete(true);
    end;

    local procedure CreateIdentCard(ItemJournalLine_PT: Record "Item Journal Line")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        IdentNo_L: Code[20];
        MainIdentNo_L: Code[20];
    begin
        if ItemJournalLine_PT."Serial No." <> '' then begin
            IdentNo_L := ItemJournalLine_PT."Serial No.";
            MainIdentNo_L := ItemJournalLine_PT."Lot No.";
        end else begin
            IdentNo_L := ItemJournalLine_PT."Lot No.";
            MainIdentNo_L := ItemJournalLine_PT."Lot No.";
        end;

        if IdentNo_L = '' then
            exit;

        if IdentCard_LT.Get(IdentNo_L) then
            exit;

        IdentCard_LT.Init();
        IdentCard_LT."No." := IdentNo_L;
        IdentCard_LT."Item No." := ItemJournalLine_PT."Item No.";
        IdentCard_LT.Description := ItemJournalLine_PT.Description;

        IdentCard_LT."Variant Code" := ItemJournalLine_PT."Variant Code";
        IdentCard_LT."Main Ident No." := MainIdentNo_L;
        IdentCard_LT."Size Run" := ItemJournalLine_PT."BET FN Size Run";
        IdentCard_LT.Size := ItemJournalLine_PT."BET FN Size";
        IdentCard_LT.Colour := ItemJournalLine_PT."BET FN Colour";

        IdentCard_LT."Document No." := ItemJournalLine_PT."Document No.";
        IdentCard_LT."Posting Date" := WorkDate();
        IdentCard_LT."Vendor No." := ItemJournalLine_PT."BET FN Vendor No";
#pragma warning disable AL0432
        IdentCard_LT."Vendor Item No." := ItemJournalLine_PT."BET FN Vendor Item No";
#pragma warning restore AL0432
        IdentCard_LT."Vendor Item No. 50" := ItemJournalLine_PT."BET FN Vendor Item No 50";

        IdentCard_LT."Unit Cost (LCY)" := ItemJournalLine_PT."Unit Cost";
        IdentCard_LT."Gross Sales Price (LCY)" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
        if ItemJournalLine_PT."BET FN Label Price LCY" = 0 then
            IdentCard_LT."Label Price (LCY)" := ItemJournalLine_PT."BET FN Gross Sales Price LCY"
        else
            IdentCard_LT."Label Price (LCY)" := ItemJournalLine_PT."BET FN Label Price LCY";
        IdentCard_LT."Item Category Code" := ItemJournalLine_PT."Item Category Code";
        //IdentCard_LT."Product Group Code" := ItemJournalLine_PT."Product Group Code";  // beterna CLI 09.12.2018

        IdentCard_LT."Inventory Posting Group" := ItemJournalLine_PT."Inventory Posting Group";
        IdentCard_LT."Label Type" := ItemJournalLine_PT."BET FN Label Type";
        IdentCard_LT."Ident Numbers Type" := ItemJournalLine_PT."BET FN Identification Nos Type";
        IdentCard_LT.Season := ItemJournalLine_PT."BET FN Season";
        //IdentCard_LT."Season Type" := FashionJrnlLine."Season Type";
        IdentCard_LT.Brand := ItemJournalLine_PT."BET FN Brand";
        IdentCard_LT.Division := ItemJournalLine_PT."BET FN Division";
        IdentCard_LT."Main Waregroup" := ItemJournalLine_PT."BET FN Main Waregroup";
        IdentCard_LT."Campaign No." := ItemJournalLine_PT."BET FN Campaign No";

        IdentCard_LT.FDim1 := ItemJournalLine_PT."BET FN FDim1";
        IdentCard_LT.FDim2 := ItemJournalLine_PT."BET FN FDim2";
        IdentCard_LT.FDim3 := ItemJournalLine_PT."BET FN FDim3";
        IdentCard_LT.FDim4 := ItemJournalLine_PT."BET FN FDim4";
        IdentCard_LT.FDim5 := ItemJournalLine_PT."BET FN FDim5";
        IdentCard_LT.FDim6 := ItemJournalLine_PT."BET FN FDim6";
        IdentCard_LT.FDim7 := ItemJournalLine_PT."BET FN FDim7";
        IdentCard_LT.FDim8 := ItemJournalLine_PT."BET FN FDim8";
        IdentCard_LT.FDim9 := ItemJournalLine_PT."BET FN FDim9";
        IdentCard_LT.FDim10 := ItemJournalLine_PT."BET FN FDim10";

        IdentCard_LT."Label Type" := ItemJournalLine_PT."BET FN Label Type";

        IdentCard_LT.Insert(true);
    end;

    procedure CreateIdentCardFromResEntry(ReservationEntry_PT: Record "Reservation Entry")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        Item_LT: Record Item;
        ItemJournalLine_LT: Record "Item Journal Line";
        PurchaseLine_LT: Record "Purchase Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        IdentNo_L: Code[20];
        MainIdentNo_L: Code[20];
    begin
        if (ReservationEntry_PT."Serial No." = '') and (ReservationEntry_PT."Lot No." = '') then
            exit;
        BETFNFashionSetup.Get();
        if ReservationEntry_PT."Serial No." <> '' then begin
            if IdentCard_LT.Get(ReservationEntry_PT."Serial No.") then begin
                if BETFNFashionSetup."Check Identcard existing" then
                    CheckExistingIdentCard(ReservationEntry_PT, IdentCard_LT);
                if IdentCard_LT."Main Ident No." <> ReservationEntry_PT."Lot No." then begin
                    //TODO Check Posted
                    IdentCard_LT."Main Ident No." := ReservationEntry_PT."Lot No.";
                    IdentCard_LT.Modify(true);
                    exit;
                end else
                    exit;
            end;
            IdentNo_L := ReservationEntry_PT."Serial No.";
            MainIdentNo_L := ReservationEntry_PT."Lot No.";
        end else begin
            if IdentCard_LT.Get(ReservationEntry_PT."Lot No.") then begin
                //TODO if (ReservationEntry_PT."Item No." <> IdentCard_LT."Item No.") OR (ReservationEntry_PT."Variant Code" <> IdentCard_LT."Variant Code") then
                if BETFNFashionSetup."Check Identcard existing" then
                    CheckExistingIdentCard(ReservationEntry_PT, IdentCard_LT);
                exit;
            end;
            IdentNo_L := ReservationEntry_PT."Lot No.";
            MainIdentNo_L := ReservationEntry_PT."Lot No.";
        end;

        IdentCard_LT.Init();
        IdentCard_LT."No." := IdentNo_L;
        IdentCard_LT."Main Ident No." := MainIdentNo_L;
        Item_LT.Get(ReservationEntry_PT."Item No.");
        IdentCard_LT."Inventory Posting Group" := Item_LT."Inventory Posting Group";
        case ReservationEntry_PT."Source Type" of
            //37:
            39:
                begin
                    PurchaseLine_LT.Get(ReservationEntry_PT."Source Subtype", ReservationEntry_PT."Source ID", ReservationEntry_PT."Source Ref. No.");
                    AddIdentCardFieldsFromPurchLine(IdentCard_LT, PurchaseLine_LT);
                end;
            83:
                begin
                    ItemJournalLine_LT.Get(ReservationEntry_PT."Source ID", ReservationEntry_PT."Source Batch Name", ReservationEntry_PT."Source Ref. No.");
                    AddIdentCardFieldsFromItemJrnlLine(IdentCard_LT, ItemJournalLine_LT);
                end;
        end;
        IdentCard_LT.Insert(true);

    end;

    local procedure AddIdentCardFieldsFromPurchLine(var IdentCard_PT: Record "BET FN Identification Card"; PurchaseLine_PT: Record "Purchase Line")
    begin
        IdentCard_PT."Item No." := PurchaseLine_PT."No.";
        IdentCard_PT.Description := PurchaseLine_PT.Description;

        IdentCard_PT."Variant Code" := PurchaseLine_PT."Variant Code";
        IdentCard_PT."Size Run" := PurchaseLine_PT."BET FN Size Run";
        IdentCard_PT.Size := PurchaseLine_PT."BET FN Size";
        IdentCard_PT.Colour := PurchaseLine_PT."BET FN Colour";

        IdentCard_PT."Document No." := PurchaseLine_PT."Document No.";
        IdentCard_PT."Posting Date" := WorkDate();
        IdentCard_PT."Vendor No." := PurchaseLine_PT."Buy-from Vendor No.";
#pragma warning disable AL0432
        IdentCard_PT."Vendor Item No." := CopyStr(PurchaseLine_PT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
        IdentCard_PT."Vendor Item No. 50" := PurchaseLine_PT."Vendor Item No.";

        IdentCard_PT."Unit Cost (LCY)" := PurchaseLine_PT."Unit Cost";
        IdentCard_PT."Gross Sales Price (LCY)" := PurchaseLine_PT."BET FN Gross Sales Price LCY";
        if PurchaseLine_PT."BET FN Label Price LCY" = 0 then
            IdentCard_PT."Label Price (LCY)" := PurchaseLine_PT."BET FN Gross Sales Price LCY"
        else
            IdentCard_PT."Label Price (LCY)" := PurchaseLine_PT."BET FN Label Price LCY";
        IdentCard_PT."Item Category Code" := PurchaseLine_PT."Item Category Code";
        //IdentCard_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        IdentCard_PT."Label Type" := PurchaseLine_PT."BET FN Label Type";
        IdentCard_PT."Ident Numbers Type" := PurchaseLine_PT."BET FN Identification Nos Type";
        IdentCard_PT.Season := PurchaseLine_PT."BET FN Season";
        //IdentCard_PT."Season Type" := FashionJrnlLine."Season Type";
        IdentCard_PT.Brand := PurchaseLine_PT."BET FN Brand";
        IdentCard_PT.Division := PurchaseLine_PT."BET FN Division";
        IdentCard_PT."Main Waregroup" := PurchaseLine_PT."BET FN Main Waregroup";
        IdentCard_PT."Campaign No." := PurchaseLine_PT."BET FN Campaign No";

        IdentCard_PT.FDim1 := PurchaseLine_PT."BET FN FDim1";
        IdentCard_PT.FDim2 := PurchaseLine_PT."BET FN FDim2";
        IdentCard_PT.FDim3 := PurchaseLine_PT."BET FN FDim3";
        IdentCard_PT.FDim4 := PurchaseLine_PT."BET FN FDim4";
        IdentCard_PT.FDim5 := PurchaseLine_PT."BET FN FDim5";
        IdentCard_PT.FDim6 := PurchaseLine_PT."BET FN FDim6";
        IdentCard_PT.FDim7 := PurchaseLine_PT."BET FN FDim7";
        IdentCard_PT.FDim8 := PurchaseLine_PT."BET FN FDim8";
        IdentCard_PT.FDim9 := PurchaseLine_PT."BET FN FDim9";
        IdentCard_PT.FDim10 := PurchaseLine_PT."BET FN FDim10";

        IdentCard_PT."Label Type" := PurchaseLine_PT."BET FN Label Type";

    end;

    local procedure AddIdentCardFieldsFromItemJrnlLine(var IdentCard_PT: Record "BET FN Identification Card"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
        IdentCard_PT."Item No." := ItemJournalLine_PT."Item No.";
        IdentCard_PT.Description := ItemJournalLine_PT.Description;

        IdentCard_PT."Variant Code" := ItemJournalLine_PT."Variant Code";
        IdentCard_PT."Size Run" := ItemJournalLine_PT."BET FN Size Run";
        IdentCard_PT.Size := ItemJournalLine_PT."BET FN Size";
        IdentCard_PT.Colour := ItemJournalLine_PT."BET FN Colour";

        IdentCard_PT."Document No." := ItemJournalLine_PT."Document No.";
        IdentCard_PT."Posting Date" := WorkDate();
        IdentCard_PT."Vendor No." := ItemJournalLine_PT."BET FN Vendor No";
#pragma warning disable AL0432
        IdentCard_PT."Vendor Item No." := CopyStr(ItemJournalLine_PT."BET FN Vendor Item No", 1, 35);
#pragma warning restore AL0432
        IdentCard_PT."Vendor Item No. 50" := ItemJournalLine_PT."BET FN Vendor Item No 50";

        IdentCard_PT."Unit Cost (LCY)" := ItemJournalLine_PT."Unit Cost";
        IdentCard_PT."Gross Sales Price (LCY)" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
        if ItemJournalLine_PT."BET FN Label Price LCY" = 0 then
            IdentCard_PT."Label Price (LCY)" := ItemJournalLine_PT."BET FN Gross Sales Price LCY"
        else
            IdentCard_PT."Label Price (LCY)" := ItemJournalLine_PT."BET FN Label Price LCY";
        IdentCard_PT."Item Category Code" := ItemJournalLine_PT."Item Category Code";
        //IdentCard_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        IdentCard_PT."Label Type" := ItemJournalLine_PT."BET FN Label Type";
        IdentCard_PT."Ident Numbers Type" := ItemJournalLine_PT."BET FN Identification Nos Type";
        IdentCard_PT.Season := ItemJournalLine_PT."BET FN Season";
        //IdentCard_PT."Season Type" := FashionJrnlLine."Season Type";
        IdentCard_PT.Brand := ItemJournalLine_PT."BET FN Brand";
        IdentCard_PT.Division := ItemJournalLine_PT."BET FN Division";
        IdentCard_PT."Main Waregroup" := ItemJournalLine_PT."BET FN Main Waregroup";
        IdentCard_PT."Campaign No." := ItemJournalLine_PT."BET FN Campaign No";

        IdentCard_PT.FDim1 := ItemJournalLine_PT."BET FN FDim1";
        IdentCard_PT.FDim2 := ItemJournalLine_PT."BET FN FDim2";
        IdentCard_PT.FDim3 := ItemJournalLine_PT."BET FN FDim3";
        IdentCard_PT.FDim4 := ItemJournalLine_PT."BET FN FDim4";
        IdentCard_PT.FDim5 := ItemJournalLine_PT."BET FN FDim5";
        IdentCard_PT.FDim6 := ItemJournalLine_PT."BET FN FDim6";
        IdentCard_PT.FDim7 := ItemJournalLine_PT."BET FN FDim7";
        IdentCard_PT.FDim8 := ItemJournalLine_PT."BET FN FDim8";
        IdentCard_PT.FDim9 := ItemJournalLine_PT."BET FN FDim9";
        IdentCard_PT.FDim10 := ItemJournalLine_PT."BET FN FDim10";

        IdentCard_PT."Label Type" := ItemJournalLine_PT."BET FN Label Type";

    end;

    local procedure CheckExistingIdentCard(ReservationEntry_PT: Record "Reservation Entry"; IdentCard_PT: Record "BET FN Identification Card")
    var
        AlreadyExistsForItemErr: Label '%1 %2 already exists for item %3.', Comment = '%1 %2 %3';
        AlreadyExistsForItemVariantErr: Label '%1 %2 already exists for item variant %3.', Comment = '%1 %2 %3';
    begin
        if IdentCard_PT."Item No." <> ReservationEntry_PT."Item No." then
            Error(AlreadyExistsForItemErr, IdentCard_PT.TableCaption(), IdentCard_PT."No.", IdentCard_PT."Item No.");
        if IdentCard_PT."Variant Code" <> ReservationEntry_PT."Variant Code" then
            Error(AlreadyExistsForItemVariantErr, IdentCard_PT.TableCaption(), IdentCard_PT."No.", IdentCard_PT."Variant Code");

    end;

    procedure AddFNFieldsResEntry(var ReservationEntry_PT: Record "Reservation Entry")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        if ReservationEntry_PT.Description = '' then
            if Item_LT.Get(ReservationEntry_PT."Item No.") then
                ReservationEntry_PT.Description := Item_LT.Description;
        if ItemVariant_LT.Get(ReservationEntry_PT."Item No.", ReservationEntry_PT."Variant Code") then begin
            ReservationEntry_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
            ReservationEntry_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
            ReservationEntry_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
        end;
        ReservationEntry_PT.Modify();

    end;

    procedure CreateIdentNoFromWHReceipt(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        Item_LT: Record Item;
        PurchaseLine_LT: Record "Purchase Line";
        ReservationEntry_LT: Record "Reservation Entry";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        QtyAssigned_L: Decimal;
        QtyToAssign_L: Decimal;
    begin
        //nur Zeilen aus Einkaufsbestellung, nur für Liefermengen
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_PT."No.");
        WarehouseReceiptLine_LT.SetFilter("Qty. to Receive", '<>%1', 0);
        WarehouseReceiptLine_LT.SetRange("Source Type", Database::"Purchase Line");
        WarehouseReceiptLine_LT.SetRange("Source Subtype", 1);
        if WarehouseReceiptLine_LT.FindSet() then
            repeat
                Item_LT.Get(WarehouseReceiptLine_LT."Item No.");
                if Item_LT."BET FN Identification Nos Type" in [Item_LT."BET FN Identification Nos Type"::"Single Ident", Item_LT."BET FN Identification Nos Type"::"Group Ident"] then begin
                    //Teste bereits erstellte Reservierung
                    ReservationEntry_LT.Reset();
                    ReservationEntry_LT.SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line", "Reservation Status", "Shipment Date", "Expected Receipt Date");
                    ReservationEntry_LT.SetRange("Source Type", Database::"Purchase Line");
                    ReservationEntry_LT.SetRange("Source Subtype", WarehouseReceiptLine_LT."Source Subtype");
                    ReservationEntry_LT.SetRange("Source ID", WarehouseReceiptLine_LT."Source No.");
                    ReservationEntry_LT.SetRange("Source Ref. No.", WarehouseReceiptLine_LT."Source Line No.");
                    QtyAssigned_L := 0;
                    if not ReservationEntry_LT.IsEmpty() then begin
                        ReservationEntry_LT.CalcSums(Quantity);
                        QtyAssigned_L := ReservationEntry_LT.Quantity;
                        ReservationEntry_LT.FindFirst();    //beterna MTH 28.11.17
                    end;
                    if WarehouseReceiptLine_LT."Qty. to Receive" > QtyAssigned_L then begin
                        QtyToAssign_L := WarehouseReceiptLine_LT."Qty. to Receive" - QtyAssigned_L;
                        PurchaseLine_LT.Get(WarehouseReceiptLine_LT."Source Subtype", WarehouseReceiptLine_LT."Source No.", WarehouseReceiptLine_LT."Source Line No.");
                        //beterna MTH 28.11.17...
                        if PurchaseLine_LT."BET FN Identification Nos Type" = PurchaseLine_LT."BET FN Identification Nos Type"::"Group Ident" then begin
                            if QtyAssigned_L <> 0 then begin
                                IdentCard_LT.Get(ReservationEntry_LT."Lot No.");
                                CreateEntryFromPurchase(PurchaseLine_LT, IdentCard_LT, QtyToAssign_L);
                            end else
                                CreateIdentNoForPurchLine(PurchaseLine_LT, QtyToAssign_L);
                        end else
                            //...beterna MTH 28.11.17
                            CreateIdentNoForPurchLine(PurchaseLine_LT, QtyToAssign_L);
                    end;
                end;
            until WarehouseReceiptLine_LT.Next() = 0;
    end;

    procedure CreateIdentNoFromPurchOrder(PurchaseHeader_PT: Record "Purchase Header")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        Item_LT: Record Item;
        PurchaseLine_LT: Record "Purchase Line";
        ReservationEntry_LT: Record "Reservation Entry";
        QtyAssigned_L: Decimal;
        QtyToAssign_L: Decimal;
    begin
        PurchaseHeader_PT.TestField("Document Type", PurchaseHeader_PT."Document Type"::Order);

        //Zeilen aus Einkaufsbestellung
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);   //beterna SM MTH 17.01.18
        if PurchaseLine_LT.FindSet(false) then
            repeat
                Item_LT.Get(PurchaseLine_LT."No.");
                if Item_LT."BET FN Identification Nos Type" in [Item_LT."BET FN Identification Nos Type"::"Single Ident", Item_LT."BET FN Identification Nos Type"::"Group Ident"] then begin
                    //Teste bereits erstellte Reservierung
                    ReservationEntry_LT.Reset();
                    ReservationEntry_LT.SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line", "Reservation Status", "Shipment Date", "Expected Receipt Date");
                    ReservationEntry_LT.SetRange("Source Type", Database::"Purchase Line");
                    ReservationEntry_LT.SetRange("Source Subtype", PurchaseLine_LT."Document Type");
                    ReservationEntry_LT.SetRange("Source ID", PurchaseLine_LT."Document No.");
                    ReservationEntry_LT.SetRange("Source Ref. No.", PurchaseLine_LT."Line No.");
                    QtyAssigned_L := 0;
                    if not ReservationEntry_LT.IsEmpty() then begin
                        ReservationEntry_LT.CalcSums(Quantity);
                        QtyAssigned_L := ReservationEntry_LT.Quantity;
                        ReservationEntry_LT.FindFirst();    //beterna MTH 28.11.17
                    end;
                    if PurchaseLine_LT.Quantity > QtyAssigned_L then begin
                        QtyToAssign_L := PurchaseLine_LT.Quantity - QtyAssigned_L;
                        //beterna MTH 28.11.17...
                        if PurchaseLine_LT."BET FN Identification Nos Type" = PurchaseLine_LT."BET FN Identification Nos Type"::"Group Ident" then begin
                            if QtyAssigned_L <> 0 then begin
                                IdentCard_LT.Get(ReservationEntry_LT."Lot No.");
                                CreateEntryFromPurchase(PurchaseLine_LT, IdentCard_LT, QtyToAssign_L);
                            end else
                                CreateIdentNoForPurchLine(PurchaseLine_LT, QtyToAssign_L);
                        end else
                            //...beterna MTH 28.11.17
                            CreateIdentNoForPurchLine(PurchaseLine_LT, QtyToAssign_L);
                    end;
                end;
            until PurchaseLine_LT.Next() = 0;
    end;

    local procedure CreateIdentNoForPurchLine(PurchaseLine_PT: Record "Purchase Line"; QtyToCreate_P: Decimal)
    var
        IdentCard_LT: Record "BET FN Identification Card";
        Item_LT: Record Item;
        ItemTrackingCode_LT: Record "Item Tracking Code";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        CreateLotNo_L: Boolean;
        LotNo_L: Code[20];
    begin
        Item_LT.Get(PurchaseLine_PT."No.");
        if PurchaseLine_PT."BET FN Identification Nos Type" = PurchaseLine_PT."BET FN Identification Nos Type"::"Single Ident" then begin
            Item_LT.TestField("Serial Nos.");
            ItemTrackingCode_LT.Get(Item_LT."Item Tracking Code");
            CreateLotNo_L := ItemTrackingCode_LT."Lot Specific Tracking";
            if CreateLotNo_L then begin
                Item_LT.TestField("Lot Nos.");
                LotNo_L := NoSeriesManagement_LC.GetNextNo(Item_LT."Lot Nos.", WorkDate(), true);
            end;
            while QtyToCreate_P > 0 do begin
                IdentCard_LT.Init();
                IdentCard_LT."No." := NoSeriesManagement_LC.GetNextNo(Item_LT."Serial Nos.", WorkDate(), true);
                IdentCard_LT."Main Ident No." := LotNo_L;
                IdentCard_LT."Inventory Posting Group" := Item_LT."Inventory Posting Group";
                AddIdentCardFieldsFromPurchLine(IdentCard_LT, PurchaseLine_PT);
                IdentCard_LT.Insert(true);
                CreateEntryFromPurchase(PurchaseLine_PT, IdentCard_LT, 1);
                QtyToCreate_P := QtyToCreate_P - 1;
            end;
        end else begin
            Item_LT.TestField("Lot Nos.");
            IdentCard_LT.Init();
            IdentCard_LT."No." := NoSeriesManagement_LC.GetNextNo(Item_LT."Lot Nos.", WorkDate(), true);
            IdentCard_LT."Main Ident No." := IdentCard_LT."No.";
            IdentCard_LT."Inventory Posting Group" := Item_LT."Inventory Posting Group";
            AddIdentCardFieldsFromPurchLine(IdentCard_LT, PurchaseLine_PT);
            IdentCard_LT.Insert(true);
            CreateEntryFromPurchase(PurchaseLine_PT, IdentCard_LT, QtyToCreate_P);
        end;
    end;
}

