/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
codeunit 5079320 "BET FN Item Distribution Mgt"
{


    procedure CreateDistribHeaderFromPurchOrder(PurchHead_PT: Record "Purchase Header")
    var
        DistribHead_LT: Record "BET FN Distribution Hdr Purch";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PurchLine_LT: Record "Purchase Line";
        NoSeries: Codeunit "No. Series";
        xLocation_L: Code[10];
        xSizeRun_L: Code[10];
        xNo_L: Code[20];
        xColour_L: Code[35];
    begin
        // BEDAV USC 03.11.15 xColour_L Code 10=>Code35
        PurchHead_PT.TestField("Document Type", PurchHead_PT."Document Type"::Order);    // BEDAV MTH 13.07.15
        PurchHead_PT.TestField(Status, PurchHead_PT.Status::Released);    // BEDAV MTH 13.07.15

        Clear(xNo_L);
        Clear(xLocation_L);
        Clear(xColour_L);
        Clear(xSizeRun_L);

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "Location Code", "BET FN Colour");
        PurchLine_LT.SetRange("Document Type", PurchHead_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHead_PT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetFilter("No.", '<>%1', '');

        //BEDAV FG 30.06.15...Verteilkopf je Artikel-Farbe-Größengang-Lagerort, deshalb hier entsprechend vorfiltern
        PurchLine_LT.SetFilter("BET FN Size Run", '<>%1', '');
        PurchLine_LT.SetFilter("BET FN Colour", '<>%1', '');
        PurchLine_LT.SetFilter("Location Code", '<>%1', '');
        //...BEDAV FG 30.06.15

        if PurchLine_LT.FindSet() then
            repeat
                if (xNo_L <> PurchLine_LT."No.") or
                  (xLocation_L <> PurchLine_LT."Location Code") or
                  (xColour_L <> PurchLine_LT."BET FN Colour") or
                  (xSizeRun_L <> PurchLine_LT."BET FN Size Run")
                then begin     // New Header
                    FashionSetup_LT.Get();
                    DistribHead_LT.SetRange("Allocation Type", DistribHead_LT."Allocation Type"::Purchase);
                    DistribHead_LT.SetRange("Source Document No.", PurchHead_PT."No.");
                    DistribHead_LT.SetRange("Item No.", PurchLine_LT."No.");
                    DistribHead_LT.SetRange("Size Run", PurchLine_LT."BET FN Size Run");
                    DistribHead_LT.SetRange(Colour, PurchLine_LT."BET FN Colour");
                    DistribHead_LT.SetRange("Distribute from Location Code", PurchLine_LT."Location Code");
                    if DistribHead_LT.IsEmpty() then begin
                        DistribHead_LT.Init();
                        DistribHead_LT."Allocation Type" := DistribHead_LT."Allocation Type"::Purchase;
                        DistribHead_LT."No." := NoSeries.GetNextNo(FashionSetup_LT.Distributions, WorkDate(), true);
                        DistribHead_LT."Source Document No." := PurchHead_PT."No.";

                        //BEDAV FG 30.06.15...Validierung der Felder, um Existenz der Daten zu sichern
                        DistribHead_LT.Validate("Item No.", PurchLine_LT."No.");
                        DistribHead_LT.Validate("Size Run", PurchLine_LT."BET FN Size Run");
                        DistribHead_LT.Validate(Colour, PurchLine_LT."BET FN Colour");
                        DistribHead_LT.Validate("Distribute from Location Code", PurchLine_LT."Location Code");
                        //DistribHead_LT."Item No." := PurchLine_LT."No.";
                        //DistribHead_LT."Size Run" := PurchLine_LT."Size Run";
                        //DistribHead_LT.Colour := PurchLine_LT.Colour;
                        //DistribHead_LT."Distribute from Location Code" := PurchLine_LT."Location Code";
                        //...BEDAV FG 30.06.15

                        DistribHead_LT.Description := PurchHead_PT."Posting Description";
                        DistribHead_LT."Purchaser Code" := PurchHead_PT."Purchaser Code";
                        DistribHead_LT.Insert();
                    end;
                end;

                xNo_L := PurchLine_LT."No.";
                xLocation_L := PurchLine_LT."Location Code";
                xColour_L := PurchLine_LT."BET FN Colour";
                xSizeRun_L := PurchLine_LT."BET FN Size Run";
            until PurchLine_LT.Next() = 0;

        OnAfterCreateDistribHeaderFromPurchOrder(PurchHead_PT)
    end;

    procedure CreateDistribHeaderFromPstdWhseReceipt(PstdWhseRcptHeader_PT: Record "Posted Whse. Receipt Header")
    var
        DistribHead_LT: Record "BET FN Distribution Hdr Purch";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PstdWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        NoSeries: Codeunit "No. Series";
        xLocation_L: Code[10];
        xSizeRun_L: Code[10];
        xNo_L: Code[20];
        xColour_L: Code[35];
    begin
        // BEDAV MTH 01.07.15
        // neu erstellt
        // BEDAV USC 03.11.15 xColour_L Code10=>Code35

        Clear(xNo_L);
        Clear(xLocation_L);
        Clear(xColour_L);
        Clear(xSizeRun_L);

        FashionSetup_LT.Get();

        PstdWhseRcptLine_LT.Reset();
        PstdWhseRcptLine_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code");
        PstdWhseRcptLine_LT.SetRange("No.", PstdWhseRcptHeader_PT."No.");
        PstdWhseRcptLine_LT.SetFilter("Item No.", '<>%1', '');
        PstdWhseRcptLine_LT.SetFilter("BET FN Size Run", '<>%1', '');
        PstdWhseRcptLine_LT.SetFilter("BET FN Colour", '<>%1', '');
        PstdWhseRcptLine_LT.SetFilter("Location Code", '<>%1', '');
        if PstdWhseRcptLine_LT.FindSet() then
            repeat
                if (xNo_L <> PstdWhseRcptLine_LT."No.") or
                  (xLocation_L <> PstdWhseRcptLine_LT."Location Code") or
                  (xColour_L <> PstdWhseRcptLine_LT."BET FN Colour") or
                  (xSizeRun_L <> PstdWhseRcptLine_LT."BET FN Size Run")
                then begin     // New Header
                    DistribHead_LT.SetRange("Allocation Type", DistribHead_LT."Allocation Type"::Receipt);
                    DistribHead_LT.SetRange("Source Document No.", PstdWhseRcptHeader_PT."No.");
                    DistribHead_LT.SetRange("Item No.", PstdWhseRcptLine_LT."Item No.");
                    DistribHead_LT.SetRange("Size Run", PstdWhseRcptLine_LT."BET FN Size Run");
                    DistribHead_LT.SetRange(Colour, PstdWhseRcptLine_LT."BET FN Colour");
                    DistribHead_LT.SetRange("Distribute from Location Code", PstdWhseRcptLine_LT."Location Code");
                    if DistribHead_LT.IsEmpty() then begin
                        DistribHead_LT.Init();
                        DistribHead_LT."Allocation Type" := DistribHead_LT."Allocation Type"::Receipt;
                        DistribHead_LT."No." := NoSeries.GetNextNo(FashionSetup_LT.Distributions, WorkDate(), true);
                        DistribHead_LT."Source Document No." := PstdWhseRcptHeader_PT."No.";

                        // Validierung der Felder, um Existenz der Daten zu sichern
                        DistribHead_LT.Validate("Item No.", PstdWhseRcptLine_LT."Item No.");
                        DistribHead_LT.Validate("Size Run", PstdWhseRcptLine_LT."BET FN Size Run");
                        DistribHead_LT.Validate(Colour, PstdWhseRcptLine_LT."BET FN Colour");
                        DistribHead_LT.Validate("Distribute from Location Code", PstdWhseRcptLine_LT."Location Code");
                        DistribHead_LT.Insert();
                    end;
                end;

                xNo_L := PstdWhseRcptLine_LT."Item No.";
                xLocation_L := PstdWhseRcptLine_LT."Location Code";
                xColour_L := PstdWhseRcptLine_LT."BET FN Colour";
                xSizeRun_L := PstdWhseRcptLine_LT."BET FN Size Run";
            until PstdWhseRcptLine_LT.Next() = 0;
    end;

    procedure CreateDistrLines(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        TEMPSizesAssigned_LTT: Record "BET FN Sizes Assigned" temporary;
        Item_LT: Record Item;
        TEMPLocation_LTT: Record Location temporary;
        PstdWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseLine_LT: Record "Purchase Line";
        BelongsTo_L: Integer;
        LineNo_L: Integer;
        LocationsInRankingAreNotActiveErr: Label '%2 Location(s) in Ranking %1 are not active.', Comment = '%1 %2';
        IsHandled: Boolean;
    begin
        // BEDAV MTH 01.07.15 Neu erstellt - Zusammenführung der einzelnen Alt-Funktionen
        // Altfunktionen: CreateOrderLines_OLD | CreateInventoryLine_OLD
        IsHandled := false;
        OnBeforeCreateDistrLines(DistributionHeader_PT, IsHandled);
        if IsHandled then
            exit;

        DistributionHeader_PT.TestField(Stored, false);
        DistributionHeader_PT.TestField("Item No.");
        DistributionHeader_PT.TestField(Colour);
        DistributionHeader_PT.TestField("Size Run");
        if DistributionHeader_PT."Purchasers Distribution Ranki." then
            DistributionHeader_PT.TestField("Distribution Key");

        Item_LT.Get(DistributionHeader_PT."Item No.");

        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistributionLine_LT.DeleteAll();

        Clear(BelongsTo_L);
        Clear(LineNo_L);

        TEMPLocation_LTT.Reset();
        TEMPLocation_LTT.DeleteAll();

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
        SizeRunsAssigned_LT.SetRange("Size Run", DistributionHeader_PT."Size Run");
        SizeRunsAssigned_LT.FindSet(false);   // Größengangschleife - falls Anpassung ein Verteiler für alle GG des Artikels
        repeat
            DistributionHeader_PT."Size Run" := SizeRunsAssigned_LT."Size Run";   // falls GG-Schleife

            TEMPSizesAssigned_LTT.Reset();
            TEMPSizesAssigned_LTT.DeleteAll();

            // zu behandelnde Größen finden
            case DistributionHeader_PT."Allocation Type" of
                DistributionHeader_PT."Allocation Type"::Purchase:
                    begin
                        PurchaseLine_LT.Reset();
                        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.");
                        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                        PurchaseLine_LT.SetRange("Document No.", DistributionHeader_PT."Source Document No.");
                        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                        PurchaseLine_LT.SetRange("No.", DistributionHeader_PT."Item No.");
                        PurchaseLine_LT.SetRange("Location Code", DistributionHeader_PT."Distribute from Location Code");
                        PurchaseLine_LT.SetRange("BET FN Colour", DistributionHeader_PT.Colour);
                        PurchaseLine_LT.SetRange("BET FN Size Run", SizeRunsAssigned_LT."Size Run");
                        PurchaseLine_LT.SetFilter("BET FN Size", '<>%1', '');
                        if PurchaseLine_LT.FindSet(true) then
                            repeat
                                if not TEMPSizesAssigned_LTT.Get(PurchaseLine_LT."BET FN Size Run", PurchaseLine_LT."BET FN Size") then begin
                                    SizesAssigned_LT.Get(PurchaseLine_LT."BET FN Size Run", PurchaseLine_LT."BET FN Size");

                                    TEMPSizesAssigned_LTT.Init();
                                    TEMPSizesAssigned_LTT := SizesAssigned_LT;
                                    TEMPSizesAssigned_LTT.Insert();
                                end;
                            until PurchaseLine_LT.Next() = 0;
                    end;
                DistributionHeader_PT."Allocation Type"::Inventory:
                    begin
                        SizesAssigned_LT.Reset();
                        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence);
                        SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        SizesAssigned_LT.FindSet(false);
                        repeat
                            TEMPSizesAssigned_LTT.Init();
                            TEMPSizesAssigned_LTT := SizesAssigned_LT;
                            TEMPSizesAssigned_LTT.Insert();
                        until SizesAssigned_LT.Next() = 0;
                    end;
                DistributionHeader_PT."Allocation Type"::Receipt:
                    begin
                        PstdWhseRcptLine_LT.Reset();
                        PstdWhseRcptLine_LT.SetRange("No.", DistributionHeader_PT."Source Document No.");
                        PstdWhseRcptLine_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
                        PstdWhseRcptLine_LT.SetRange("Location Code", DistributionHeader_PT."Distribute from Location Code");
                        PstdWhseRcptLine_LT.SetRange("BET FN Colour", DistributionHeader_PT.Colour);
                        PstdWhseRcptLine_LT.SetRange("BET FN Size Run", SizeRunsAssigned_LT."Size Run");
                        PstdWhseRcptLine_LT.SetFilter("BET FN Size", '<>%1', '');
                        if PstdWhseRcptLine_LT.FindSet(true) then
                            repeat
                                if not TEMPSizesAssigned_LTT.Get(PstdWhseRcptLine_LT."BET FN Size Run", PstdWhseRcptLine_LT."BET FN Size") then begin
                                    SizesAssigned_LT.Get(PstdWhseRcptLine_LT."BET FN Size Run", PstdWhseRcptLine_LT."BET FN Size");

                                    TEMPSizesAssigned_LTT.Init();
                                    TEMPSizesAssigned_LTT := SizesAssigned_LT;
                                    TEMPSizesAssigned_LTT.Insert();
                                end;
                            until PstdWhseRcptLine_LT.Next() = 0;
                    end;
            end;

            TEMPSizesAssigned_LTT.Reset();
            TEMPSizesAssigned_LTT.SetCurrentKey("Size Run", Sequence);
            TEMPSizesAssigned_LTT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
            if TEMPSizesAssigned_LTT.Find('-') then begin

                BelongsTo_L += 1;

                if BelongsTo_L <> 1 then
                    CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Blank, LineNo_L, BelongsTo_L);

                // Größen- und Bestandszeile
                CreateSizeInvLine(DistributionHeader_PT, TEMPSizesAssigned_LTT, LineNo_L, BelongsTo_L);

                // Verteilenzeile
                CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Distribute, LineNo_L, BelongsTo_L);

                // Packungseinheit
                if DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::"Packing Unit" then
                    CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Lot, LineNo_L, BelongsTo_L);

                // Zurückhalten
                CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Hold, LineNo_L, BelongsTo_L);

                // Restmenge
                CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Rest, LineNo_L, BelongsTo_L);

                // Mengenvorschlag
                if (DistributionHeader_PT."Qty. of Proposal Lines" > 0) and
                  (DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::Proposal)
                then
                    CreateProposalLine(DistributionHeader_PT, LineNo_L, BelongsTo_L);

                // Filiale
                CreateBranchLines(DistributionHeader_PT, LineNo_L, BelongsTo_L, TEMPLocation_LTT);

            end;
        until SizeRunsAssigned_LT.Next() = 0;

        CalculateRankingPercent(DistributionHeader_PT);
        CalculateDistribLinePercent(DistributionHeader_PT);
        CalculateRest(DistributionHeader_PT);

        TEMPLocation_LTT.Reset();
        if not TEMPLocation_LTT.IsEmpty() then begin
            Message(LocationsInRankingAreNotActiveErr, DistributionHeader_PT."Distribution Key", TEMPLocation_LTT.Count());
            Page.Run(0, TEMPLocation_LTT);
        end;
    end;

    local procedure CalculateDistribLinePercent(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistributedLine_LT: Record "BET FN Distribution Line Purch";
        HoldLine_LT: Record "BET FN Distribution Line Purch";
        InventoryLine_LT: Record "BET FN Distribution Line Purch";
        DistrRecordRef_LRR: RecordRef;
        HoldRecordRef_LRR: RecordRef;
        InvRecordRef_LRR: RecordRef;
        DistrFieldRef_LFR: FieldRef;
        HoldFieldRef_LFR: FieldRef;
        InvFieldRef_LFR: FieldRef;
        DistrQty_L: Decimal;
        InvQty_L: Decimal;
        HoldQty_L: Integer;
        i_L: Integer;
        TmpQty_L: Text;
    begin
        // BEDAV MTH 01.07.15 Re-Desin
        // Altfunktion -> CalculateDistribLine%_OLD

        if DistributionHeader_PT."Distribute %" = 0 then
            exit;

        InventoryLine_LT.Reset();
        InventoryLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        InventoryLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        InventoryLine_LT.SetRange("Line Type", InventoryLine_LT."Line Type"::Inventory);
        if InventoryLine_LT.Find('-') then
            repeat
                DistributedLine_LT.Reset();
                DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Distribute);
                DistributedLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                DistributedLine_LT.Find('-');

                HoldLine_LT.Reset();
                HoldLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                HoldLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                HoldLine_LT.SetRange("Line Type", HoldLine_LT."Line Type"::Hold);
                HoldLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                HoldLine_LT.Find('-');

                InvRecordRef_LRR.GetTable(InventoryLine_LT);
                HoldRecordRef_LRR.GetTable(HoldLine_LT);
                DistrRecordRef_LRR.GetTable(DistributedLine_LT);

                for i_L := InventoryLine_LT.FieldNo("Field 1") to InventoryLine_LT.FieldNo("Field 30") do begin

                    Clear(TmpQty_L);
                    Clear(InvQty_L);
                    Clear(DistrQty_L);
                    Clear(HoldQty_L);

                    InvFieldRef_LFR := InvRecordRef_LRR.Field(i_L);
                    HoldFieldRef_LFR := HoldRecordRef_LRR.Field(i_L);
                    DistrFieldRef_LFR := DistrRecordRef_LRR.Field(i_L);

                    TmpQty_L := InvFieldRef_LFR.Value();

                    if Evaluate(InvQty_L, TmpQty_L) then begin
                        DistrQty_L := Round(InvQty_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        HoldQty_L := InvQty_L - DistrQty_L;

                        DistrFieldRef_LFR.Value := Format(DistrQty_L);
                        HoldFieldRef_LFR.Value := Format(HoldQty_L);
                    end;
                end;

                HoldRecordRef_LRR.Modify();
                DistrRecordRef_LRR.Modify();

            until InventoryLine_LT.Next() = 0;
    end;

    procedure CalculateQtyProposal(var DistributionLine_PT: Record "BET FN Distribution Line Purch")
    var
        QtyPurposeLine_LT: Record "BET FN Distribution Line Purch";
        SizeLine_LT: Record "BET FN Distribution Line Purch";
        xLine_LT: Record "BET FN Distribution Line Purch";
        DistrRecordRef_LRR: RecordRef;
        PurpRecordRef_LRR: RecordRef;
        SizeRecordRef_LRR: RecordRef;
        DistrFieldRef_LFR: FieldRef;
        PurpFieldRef_LFR: FieldRef;
        SizeFieldRef_LFR: FieldRef;
        Qty_L: Decimal;
        i_L: Integer;
        QuantityZeroErr: Label 'Quantity must be >= 0.';
        QtyTxt_L: Text;
        Size_L: Text;
    begin
        // BEDAV MTH 01.07.15 Re-Desing
        // Altfunktion -> CalculateQtyProposal_OLD

        if DistributionLine_PT."Numbers Of Qty. Proposal" < 0 then
            Error(QuantityZeroErr);

        xLine_LT := DistributionLine_PT;

        SizeLine_LT.Reset();
        SizeLine_LT.SetRange("Allocation Type", DistributionLine_PT."Allocation Type");
        SizeLine_LT.SetRange("Distribution No.", DistributionLine_PT."Distribution No.");
        SizeLine_LT.SetRange("Line Type", SizeLine_LT."Line Type"::Size);
        SizeLine_LT.SetRange("Attached to", DistributionLine_PT."Attached to");
        SizeLine_LT.Find('-');

        if DistributionLine_PT."Qty. Proposal" = 0 then
            QtyPurposeLine_LT.Init()
        else begin
            QtyPurposeLine_LT.Reset();
            QtyPurposeLine_LT.SetRange("Allocation Type", DistributionLine_PT."Allocation Type");
            QtyPurposeLine_LT.SetRange("Distribution No.", DistributionLine_PT."Distribution No.");
            QtyPurposeLine_LT.SetRange("Line Type", QtyPurposeLine_LT."Line Type"::Proposal);
            QtyPurposeLine_LT.SetRange("Attached to", DistributionLine_PT."Attached to");
            QtyPurposeLine_LT.SetRange("Qty. Proposal", DistributionLine_PT."Qty. Proposal");
            QtyPurposeLine_LT.Find('-');
        end;

        SizeRecordRef_LRR.GetTable(SizeLine_LT);
        DistrRecordRef_LRR.GetTable(DistributionLine_PT);
        PurpRecordRef_LRR.GetTable(QtyPurposeLine_LT);

        for i_L := SizeLine_LT.FieldNo("Field 1") to SizeLine_LT.FieldNo("Field 30") do begin
            Clear(Size_L);
            Clear(QtyTxt_L);
            Clear(Qty_L);

            SizeFieldRef_LFR := SizeRecordRef_LRR.Field(i_L);
            DistrFieldRef_LFR := DistrRecordRef_LRR.Field(i_L);
            PurpFieldRef_LFR := PurpRecordRef_LRR.Field(i_L);

            Size_L := SizeFieldRef_LFR.Value();
            QtyTxt_L := PurpFieldRef_LFR.Value();

            if (Size_L <> '') and (Evaluate(Qty_L, QtyTxt_L)) then begin
                if (Qty_L * DistributionLine_PT."Numbers Of Qty. Proposal") <> 0 then
                    DistrFieldRef_LFR.Value := Format(Qty_L * DistributionLine_PT."Numbers Of Qty. Proposal")
                else
                    DistrFieldRef_LFR.Value := '';
            end else
                DistrFieldRef_LFR.Value := '';
        end;

        DistrRecordRef_LRR.Modify();
        DistrRecordRef_LRR.SetTable(DistributionLine_PT);

        CalculateRestLine(xLine_LT, DistributionLine_PT);
    end;

    local procedure CalculateRankingPercent(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistribLine1_LT: Record "BET FN Distribution Line Purch";
        DistribLine2_LT: Record "BET FN Distribution Line Purch";
        RankingSummary_L: Decimal;
        xBelongsTo_L: Integer;
    begin

        DistribLine1_LT.Reset();
        DistribLine1_LT.SetCurrentKey("Attached to");
        DistribLine1_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistribLine1_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistribLine1_LT.SetRange("Line Type", DistribLine1_LT."Line Type"::Branch);
        if DistribLine1_LT.Find('-') then begin
            xBelongsTo_L := DistribLine1_LT."Attached to";
            RankingSummary_L := 0;
            repeat
                if xBelongsTo_L <> DistribLine1_LT."Attached to" then begin   // Calculate distribution in percent

                    DistribLine2_LT.Reset();
                    DistribLine2_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    DistribLine2_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    DistribLine2_LT.SetRange("Line Type", DistribLine2_LT."Line Type"::Branch);
                    DistribLine2_LT.SetRange("Attached to", xBelongsTo_L);
                    DistribLine2_LT.Find('-');
                    repeat
                        DistribLine2_LT."Ranking %" := Round(DistribLine2_LT.Ranking * RankingSummary_L / 100, 0.01);
                        DistribLine2_LT.Modify();
                    until DistribLine2_LT.Next() = 0;

                    RankingSummary_L := 0;
                end;

                RankingSummary_L := RankingSummary_L + DistribLine1_LT.Ranking;
                xBelongsTo_L := DistribLine1_LT."Attached to";

            until DistribLine1_LT.Next() = 0;
        end;

        DistribLine2_LT.Reset();
        DistribLine2_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistribLine2_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistribLine2_LT.SetRange("Line Type", DistribLine2_LT."Line Type"::Branch);
        DistribLine2_LT.SetRange("Attached to", xBelongsTo_L);
        if DistribLine2_LT.Find('-') then
            repeat
                DistribLine2_LT."Ranking %" := Round(DistribLine2_LT.Ranking * RankingSummary_L / 100, 0.01);
                DistribLine2_LT.Modify();
            until DistribLine2_LT.Next() = 0;
    end;

    local procedure CalculateRest(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        BranchLine_LT: Record "BET FN Distribution Line Purch";
        HoldLine_LT: Record "BET FN Distribution Line Purch";
        InventorLine_LT: Record "BET FN Distribution Line Purch";
        LotLine_LT: Record "BET FN Distribution Line Purch";
        RestLine_LT: Record "BET FN Distribution Line Purch";
        ToDistributeLine_LT: Record "BET FN Distribution Line Purch";
        BranchRecordRef_LRR: RecordRef;
        HoldRecordRef_LRR: RecordRef;
        InvRecordRef_LRR: RecordRef;
        RestRecordRef_LRR: RecordRef;
        BranchFieldRef_LFR: FieldRef;
        HoldFieldRef_LFR: FieldRef;
        InvFieldRef_LFR: FieldRef;
        RestFieldRef_LFR: FieldRef;
        QtyHold_L: Decimal;
        QtyInventory_L: Decimal;
        Summary_L: array[30] of Decimal;
        Field_L: Integer;
        i: Integer;
        NotEnoughInventoryErr: Label 'Not enough inventory.';
        TempQtyTxt_L: Text;
    begin
        // BEDAV MTH 01.07.15 Re-Desing
        // Altfunktion -> CalculateRest_OLD

        RestLine_LT.Reset();
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                Clear(Summary_L);
                Clear(QtyHold_L);
                Clear(QtyInventory_L);

                InventorLine_LT.Reset();
                InventorLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                InventorLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                InventorLine_LT.SetRange("Line Type", InventorLine_LT."Line Type"::Inventory);
                InventorLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                InventorLine_LT.Find('-');
                InvRecordRef_LRR.GetTable(InventorLine_LT);

                HoldLine_LT.Reset();
                HoldLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                HoldLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                HoldLine_LT.SetRange("Line Type", HoldLine_LT."Line Type"::Hold);
                HoldLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                HoldLine_LT.Find('-');

                LotLine_LT.Reset();
                LotLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                LotLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                LotLine_LT.SetRange("Line Type", InventorLine_LT."Line Type"::Lot);
                LotLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                if LotLine_LT.Find('-') then begin
                    ToDistributeLine_LT.Reset();
                    ToDistributeLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    ToDistributeLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    ToDistributeLine_LT.SetRange("Line Type", ToDistributeLine_LT."Line Type"::Distribute);
                    ToDistributeLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                    ToDistributeLine_LT.Find('-');

                    HoldLine_LT."Packing Units" := LotLine_LT."Packing Units" - ToDistributeLine_LT."Packing Units";
                    HoldLine_LT.Modify();

                    RestLine_LT."Packing Units" := LotLine_LT."Packing Units" - HoldLine_LT."Packing Units";
                    RestLine_LT.Modify();
                end;
                HoldRecordRef_LRR.GetTable(HoldLine_LT);

                BranchLine_LT.Reset();
                BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                if BranchLine_LT.Find('-') then begin
                    repeat
                        RestLine_LT."Packing Units" := RestLine_LT."Packing Units" - BranchLine_LT."Packing Units";

                        BranchRecordRef_LRR.GetTable(BranchLine_LT);
                        for i := 1 to 30 do begin
                            Clear(TempQtyTxt_L);
                            Clear(QtyHold_L);

                            Field_L := i + 199;

                            BranchFieldRef_LFR := BranchRecordRef_LRR.Field(Field_L);
                            TempQtyTxt_L := BranchFieldRef_LFR.Value();

                            if Evaluate(QtyHold_L, TempQtyTxt_L) then
                                Summary_L[i] += QtyHold_L;
                        end;

                    until BranchLine_LT.Next() = 0;

                    RestLine_LT.Modify();

                    RestRecordRef_LRR.GetTable(RestLine_LT);

                    for i := 1 to 30 do begin
                        Clear(TempQtyTxt_L);
                        Clear(QtyInventory_L);
                        Clear(QtyHold_L);

                        Field_L := i + 199;

                        InvFieldRef_LFR := InvRecordRef_LRR.Field(Field_L);
                        RestFieldRef_LFR := RestRecordRef_LRR.Field(Field_L);
                        HoldFieldRef_LFR := HoldRecordRef_LRR.Field(Field_L);

                        TempQtyTxt_L := InvFieldRef_LFR.Value();

                        if Evaluate(QtyInventory_L, TempQtyTxt_L) then begin
                            Clear(TempQtyTxt_L);
                            TempQtyTxt_L := HoldFieldRef_LFR.Value();
                            if not Evaluate(QtyHold_L, TempQtyTxt_L) then
                                QtyHold_L := 0;

                            if (QtyInventory_L - QtyHold_L - Summary_L[i]) >= 0 then
                                RestFieldRef_LFR.Value := Format(QtyInventory_L - QtyHold_L - Summary_L[i])
                            else
                                if QtyInventory_L >= 0 then
                                    Error(NotEnoughInventoryErr);
                        end else
                            RestFieldRef_LFR.Value := '';

                    end;
                    RestRecordRef_LRR.Modify();
                end;
            until RestLine_LT.Next() = 0;
    end;

    procedure CalculateRestLine(OldLine_PT: Record "BET FN Distribution Line Purch"; NewLine_PT: Record "BET FN Distribution Line Purch")
    var
        DistribHead_LT: Record "BET FN Distribution Hdr Purch";
        RestLine_LT: Record "BET FN Distribution Line Purch";
        NewRecordRef_LRR: RecordRef;
        OldRecordRef_LRR: RecordRef;
        RestRecordRef_LRR: RecordRef;
        NewFieldRef_LFR: FieldRef;
        OldFieldRef_LFR: FieldRef;
        RestFieldRef_LFR: FieldRef;
        NewQuantity_L: Decimal;
        OldQuantity_L: Decimal;
        RestQuantity_L: Decimal;
        i: Integer;
        QuantityMustBeMoreThanZeroErr: Label 'Remaining Quantity must be >= 0.';
        TmpQty_L: Text;
    begin
        // BEDAV MTH 01.07.15 Re-Desing
        // Altfunktion -> CalculateRestLine_OLD

        DistribHead_LT.Get(OldLine_PT."Allocation Type", OldLine_PT."Distribution No.");

        RestLine_LT.Reset();
        RestLine_LT.SetRange("Allocation Type", NewLine_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", NewLine_PT."Distribution No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        RestLine_LT.SetRange("Attached to", NewLine_PT."Attached to");
        if RestLine_LT.Find('-') then begin

            RestLine_LT."Minus Qty." := false;
            RestLine_LT."Packing Units" := RestLine_LT."Packing Units" + OldLine_PT."Packing Units" - NewLine_PT."Packing Units";
            RestLine_LT.Modify();

            RestRecordRef_LRR.GetTable(RestLine_LT);
            NewRecordRef_LRR.GetTable(NewLine_PT);
            OldRecordRef_LRR.GetTable(OldLine_PT);

            for i := RestLine_LT.FieldNo("Field 1") to RestLine_LT.FieldNo("Field 30") do begin

                RestFieldRef_LFR := RestRecordRef_LRR.Field(i);
                NewFieldRef_LFR := NewRecordRef_LRR.Field(i);
                OldFieldRef_LFR := OldRecordRef_LRR.Field(i);

                Clear(TmpQty_L);
                TmpQty_L := NewFieldRef_LFR.Value();
                if not Evaluate(NewQuantity_L, TmpQty_L) then
                    NewQuantity_L := 0;

                Clear(TmpQty_L);
                TmpQty_L := OldFieldRef_LFR.Value();
                if not Evaluate(OldQuantity_L, TmpQty_L) then
                    OldQuantity_L := 0;

                Clear(TmpQty_L);
                TmpQty_L := RestFieldRef_LFR.Value();
                if not Evaluate(RestQuantity_L, TmpQty_L) then
                    RestQuantity_L := 0;

                if (RestQuantity_L + OldQuantity_L - NewQuantity_L) <> 0 then
                    RestFieldRef_LFR.Value := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L)
                else
                    RestFieldRef_LFR.Value := '';

                RestFieldRef_LFR := RestRecordRef_LRR.Field(RestLine_LT.FieldNo("Minus Qty."));

                if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                    if DistribHead_LT."Allocation Type" <> DistribHead_LT."Allocation Type"::Inventory then
                        RestFieldRef_LFR.Value := true
                    else
                        Error(QuantityMustBeMoreThanZeroErr);
            end;
            RestRecordRef_LRR.Modify();
        end;
    end;

    procedure DistributeQty(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        BranchLine_LT: Record "BET FN Distribution Line Purch";
        RestLine_LT: Record "BET FN Distribution Line Purch";
        BranchRecordRef_LRR: RecordRef;
        RestRecordRef_LRR: RecordRef;
        BranchFieldRef_LFR: FieldRef;
        RestFieldRef_LFR: FieldRef;
        First_L: Boolean;
        BranchQty_L: Decimal;
        "Ranking%_L": Decimal;
        RestQty_L: Decimal;
        WholeRestQty_L: array[30] of Decimal;
        Field_L: Integer;
        i: Integer;
        RestQtyTxt_L: Text;
    begin
        // BEDAV MTH 01.07.15 Neugestalltung -> Altfunktion: DistributeQty_OLD

        DistributionHeader_PT.TestField("Distribution Option", DistributionHeader_PT."Distribution Option"::Ranking);

        RestLine_LT.Reset();
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                BranchLine_LT.Reset();
                BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                BranchLine_LT.SetRange("Qty. (Distributed)", false);
                BranchLine_LT.SetRange("Packing Units", 0);  // distribute only quantities without lot
                if BranchLine_LT.Find('-') then begin

                    RestRecordRef_LRR.GetTable(RestLine_LT);

                    First_L := true;
                    Clear(WholeRestQty_L);

                    repeat
                        BranchLine_LT.CalcFields("Ranking Total");
                        if BranchLine_LT."Ranking Total" <> 0 then
                            "Ranking%_L" := Round((BranchLine_LT.Ranking / BranchLine_LT."Ranking Total") * 100, 0.01)
                        else
                            "Ranking%_L" := 0;

                        BranchRecordRef_LRR.GetTable(BranchLine_LT);

                        for i := 1 to 30 do begin
                            Clear(RestQtyTxt_L);
                            Clear(RestQty_L);
                            Clear(BranchQty_L);

                            Field_L := i + 199;

                            BranchFieldRef_LFR := BranchRecordRef_LRR.Field(Field_L);
                            RestFieldRef_LFR := RestRecordRef_LRR.Field(Field_L);
                            RestQtyTxt_L := RestFieldRef_LFR.Value();

                            if Evaluate(RestQty_L, RestQtyTxt_L) then begin
                                if First_L then
                                    WholeRestQty_L[i] := RestQty_L;

                                if WholeRestQty_L[i] > 0 then begin
                                    BranchQty_L := Round(WholeRestQty_L[i] * ("Ranking%_L" / 100), 1, '<');
                                    if BranchQty_L > 0 then
                                        BranchFieldRef_LFR.Value := Format(BranchQty_L);

                                    RestFieldRef_LFR.Value := Format(RestQty_L - BranchQty_L);
                                end;
                            end;
                        end;

                        First_L := false;

                        BranchFieldRef_LFR := BranchRecordRef_LRR.Field(BranchLine_LT.FieldNo("Qty. (Distributed)"));
                        BranchFieldRef_LFR.Value := true;

                        BranchRecordRef_LRR.Modify();
                        RestRecordRef_LRR.Modify();

                    until BranchLine_LT.Next() = 0;
                end;
            until RestLine_LT.Next() = 0;
    end;

    procedure AdjustOrderQuantity(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
        RestDistributionLine_LT: Record "BET FN Distribution Line Purch";
        Field_LT: Record "Field";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        DistrRecordRef_LRR: RecordRef;
        InvRecordRef_LRR: RecordRef;
        RestRecordRef_LRR: RecordRef;
        SizeRecordRef_LRR: RecordRef;
        DistrFieldRef_LFR: FieldRef;
        InvFieldRef_LFR: FieldRef;
        RestFieldRef_LFR: FieldRef;
        SizeFieldRef_LFR: FieldRef;
        DistrDec_L: Decimal;
        InvDec_L: Decimal;
        RestDec_L: Decimal;
        MoreThanOneOrderLineFoundMsg: Label 'More than one orderline found, only the first will be changed.';
        NoOrderLineFoundErr: Label 'No Orderline found.';
        NotAllowedDistributionValueErr: Label 'Not allowed distribution value %1.', Comment = '%1';
        NotAllowedInventoryValueErr: Label 'Not allowed Inventory Value %1.', Comment = '%1';
        RestValueNotAllowedErr: Label 'Not allowed rest value %1.', Comment = '%1';
        DistrText_L: Text[30];
        InvText_L: Text[30];
        RestText_L: Text[30];
        Size_L: Text[30];
    begin
        // BEDAV MTH 01.07.15 Re-Desing
        // Altfunktion -> AdjustOrderQuantity_OLD

        DistributionHeader_PT.TestField(Stored, false);
        DistributionHeader_PT.TestField("Allocation Type", DistributionHeader_PT."Allocation Type"::Purchase);

        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, DistributionHeader_PT."Source Document No.");

        Clear(ReleasePurchaseDocument_LC);
        ReleasePurchaseDocument_LC.Reopen(PurchaseHeader_LT);

        RestDistributionLine_LT.Reset();
        RestDistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestDistributionLine_LT.SetRange("Line Type", RestDistributionLine_LT."Line Type"::Rest);
        if RestDistributionLine_LT.Find('-') then
            repeat
                RestRecordRef_LRR.GetTable(RestDistributionLine_LT);

                DistributionLine_LT.Reset();
                DistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::Size);
                DistributionLine_LT.SetRange("Attached to", RestDistributionLine_LT."Attached to");
                DistributionLine_LT.Find('-');
                SizeRecordRef_LRR.GetTable(DistributionLine_LT);

                DistributionLine_LT.Reset();
                DistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::Inventory);
                DistributionLine_LT.SetRange("Attached to", RestDistributionLine_LT."Attached to");
                DistributionLine_LT.Find('-');
                InvRecordRef_LRR.GetTable(DistributionLine_LT);

                DistributionLine_LT.Reset();
                DistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::Distribute);
                DistributionLine_LT.SetRange("Attached to", RestDistributionLine_LT."Attached to");
                DistributionLine_LT.Find('-');
                DistrRecordRef_LRR.GetTable(DistributionLine_LT);

                PurchLine_LT.Reset();
                PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "Location Code");
                PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
                PurchLine_LT.SetRange("Document No.", DistributionHeader_PT."Source Document No.");
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetRange("No.", DistributionHeader_PT."Item No.");
                PurchLine_LT.SetRange("BET FN Size Run", DistributionLine_LT."Size Run");
                PurchLine_LT.SetRange("BET FN Colour", DistributionHeader_PT.Colour);
                PurchLine_LT.SetRange("Location Code", DistributionHeader_PT."Distribute from Location Code");

                Field_LT.Reset();
                Field_LT.SetRange(TableNo, Database::"BET FN Distribution Line Purch");
                Field_LT.SetRange("No.", 200, 299);
                if Field_LT.Find('-') then
                    repeat
                        Clear(RestText_L);
                        Clear(Size_L);
                        Clear(InvText_L);
                        Clear(DistrText_L);

                        Clear(RestDec_L);
                        Clear(InvDec_L);
                        Clear(DistrDec_L);

                        RestFieldRef_LFR := RestRecordRef_LRR.Field(Field_LT."No.");
                        RestText_L := RestFieldRef_LFR.Value();

                        SizeFieldRef_LFR := SizeRecordRef_LRR.Field(Field_LT."No.");
                        Size_L := SizeFieldRef_LFR.Value();

                        InvFieldRef_LFR := InvRecordRef_LRR.Field(Field_LT."No.");
                        InvText_L := InvFieldRef_LFR.Value();

                        DistrFieldRef_LFR := DistrRecordRef_LRR.Field(Field_LT."No.");
                        DistrText_L := DistrFieldRef_LFR.Value();

                        if Size_L <> '' then begin
                            PurchLine_LT.SetRange("BET FN Size", Size_L);
                            if not PurchLine_LT.Find('-') then
                                Error(NoOrderLineFoundErr);

                            if PurchLine_LT.Count() > 1 then
                                Message(MoreThanOneOrderLineFoundMsg);

                            if RestText_L <> '' then begin
                                if not Evaluate(RestDec_L, RestText_L) then
                                    Error(RestValueNotAllowedErr, RestText_L);

                                if InvText_L <> '' then
                                    if not Evaluate(InvDec_L, InvText_L) then
                                        Error(NotAllowedInventoryValueErr, InvText_L);

                                if DistrText_L <> '' then
                                    if not Evaluate(DistrDec_L, DistrText_L) then
                                        Error(NotAllowedDistributionValueErr, DistrText_L);

                                PurchLine_LT.Validate(Quantity, PurchLine_LT.Quantity - RestDec_L);
                                PurchLine_LT.Modify();

                                if PurchLine_LT.Quantity = 0 then
                                    PurchLine_LT.Delete(true);

                                RestFieldRef_LFR.Value('');
                                InvFieldRef_LFR.Value(Format(InvDec_L - RestDec_L));
                                DistrFieldRef_LFR.Value(Format(DistrDec_L - RestDec_L));

                            end;
                        end;
                    until Field_LT.Next() = 0;

                RestFieldRef_LFR := RestRecordRef_LRR.Field(23);
                RestFieldRef_LFR.Value(false);
                RestRecordRef_LRR.Modify();

                InvRecordRef_LRR.Modify();
                DistrRecordRef_LRR.Modify();
            until RestDistributionLine_LT.Next() = 0;

        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, DistributionHeader_PT."Source Document No.");

        Clear(ReleasePurchaseDocument_LC);
        ReleasePurchaseDocument_LC.Run(PurchaseHeader_LT);

        PurchaseHeader_LT."No. Printed" := 0;
        PurchaseHeader_LT.Modify();
    end;

    procedure CalcBranchLineShopClass(var ShopClassPropLine_PT: Record "BET FN Distribution Line Purch"; FieldNo_P: Integer)
    var
        DistributionLinePurchase_LT: Record "BET FN Distribution Line Purch";
        NEWRecordRef_LRR: RecordRef;
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        NEWFieldRef_LFR: FieldRef;
    begin
        // BEDAV MTH 01.07.15 Neu erstellt

        DistributionLinePurchase_LT.Reset();
        DistributionLinePurchase_LT.SetRange("Allocation Type", ShopClassPropLine_PT."Allocation Type");
        DistributionLinePurchase_LT.SetRange("Distribution No.", ShopClassPropLine_PT."Distribution No.");
        DistributionLinePurchase_LT.SetRange("Line Type", DistributionLinePurchase_LT."Line Type"::Branch);
        DistributionLinePurchase_LT.SetRange("Attached to", ShopClassPropLine_PT."Attached to");
        DistributionLinePurchase_LT.SetRange("Shop Class Code", ShopClassPropLine_PT."Shop Class Code");
        DistributionLinePurchase_LT.FindSet(true);

        RecordRef_LRR.GetTable(ShopClassPropLine_PT);
        FieldRef_LFR := RecordRef_LRR.Field(FieldNo_P);

        repeat
            NEWRecordRef_LRR.GetTable(DistributionLinePurchase_LT);
            NEWFieldRef_LFR := NEWRecordRef_LRR.Field(FieldNo_P);
            NEWFieldRef_LFR.Validate(FieldRef_LFR);
            NEWRecordRef_LRR.Modify();
        until DistributionLinePurchase_LT.Next() = 0;
    end;

    procedure CopyDistribution(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistributionHeaderEx_LT: Record "BET FN Distribution Hdr Purch";
        DistributionLineEx_LT: Record "BET FN Distribution Line Purch";
        DistributionLineNew_LT: Record "BET FN Distribution Line Purch";
        ConfirmManagement: Codeunit "Confirm Management";
        DeleteLinesQst: Label 'Lines existing. Delete them?';
        UserAbortErr: Label 'User abort.';
        YouCannotCopyDistributionIntoItselfErr: Label 'You cannot copy the distruibution into himself.';
    begin
        DistributionHeaderEx_LT.Reset();
        DistributionHeaderEx_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistributionHeaderEx_LT.SetFilter("No.", '<>%1', DistributionHeader_PT."No.");
        DistributionHeaderEx_LT.SetRange("Source Document No.", DistributionHeader_PT."Source Document No.");
        DistributionHeaderEx_LT.SetRange("Size Run", DistributionHeader_PT."Size Run");
        if Page.RunModal(Page::"BET FN Item Distribution List", DistributionHeaderEx_LT) = Action::LookupOK then begin
            DistributionHeaderEx_LT.TestField("Allocation Type", DistributionHeader_PT."Allocation Type");
            DistributionHeaderEx_LT.TestField("Source Document No.", DistributionHeader_PT."Source Document No.");
            DistributionHeaderEx_LT.TestField("Size Run", DistributionHeader_PT."Size Run");
            if DistributionHeaderEx_LT."No." = DistributionHeader_PT."No." then
                Error(YouCannotCopyDistributionIntoItselfErr);

            DistributionLineNew_LT.Reset();
            DistributionLineNew_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
            if DistributionLineNew_LT.Count() <> 0 then
                if ConfirmManagement.GetResponse(DeleteLinesQst, true) then
                    DistributionLineNew_LT.DeleteAll()
                else
                    Error(UserAbortErr);

            DistributionLineEx_LT.Reset();
            DistributionLineEx_LT.SetRange("Distribution No.", DistributionHeaderEx_LT."No.");
            if DistributionLineEx_LT.Find('-') then
                repeat
                    Clear(DistributionLineNew_LT);
                    DistributionLineNew_LT := DistributionLineEx_LT;
                    DistributionLineNew_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistributionLineNew_LT."Purchase Order Created" := false;
                    DistributionLineNew_LT."Document No." := '';
                    DistributionLineNew_LT.Stored := false;
                    DistributionLineNew_LT.Insert(true);
                until DistributionLineEx_LT.Next() = 0;
        end else
            Error(UserAbortErr);
    end;

    procedure SetDirectShipment(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
    begin

        DistributionHeader_PT.TestField("Allocation Type", DistributionHeader_PT."Allocation Type"::Purchase);

        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::Branch);
        DistributionLine_LT.SetFilter(Ranking, '<>%1', 0);
        if DistributionLine_LT.Find('-') then
            DistributionLine_LT.ModifyAll("Direct Shipment", not DistributionLine_LT."Direct Shipment");
    end;

    procedure ShowItemDistributionList(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header")
    var
        DistributionHeader_LT: Record "BET FN Distribution Hdr Purch";
    begin
        // beterna KWE 24.07.2019
        CreateDistribHeaderFromPstdWhseReceipt(PostedWhseReceiptHeader_PT);

        Commit();

        DistributionHeader_LT.Reset();
        DistributionHeader_LT.SetRange("Allocation Type", DistributionHeader_LT."Allocation Type"::Receipt);
        DistributionHeader_LT.SetRange("Source Document No.", PostedWhseReceiptHeader_PT."No.");
        Page.RunModal(Page::"BET FN Item Distribution List", DistributionHeader_LT);
    end;

    local procedure CreateLine(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch"; LineType_P: Integer; var LineNo_P: Integer; BelongsTo_P: Integer)
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
    begin

        LineNo_P += 100;
        DistributionLine_LT.Init();
        DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
        DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
        DistributionLine_LT."Line Type" := LineType_P;
        DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
        DistributionLine_LT."Line No." := LineNo_P;
        DistributionLine_LT."Attached to" := BelongsTo_P;
        DistributionLine_LT."Location Code" := '';
        DistributionLine_LT.Ranking := 0;
        DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
        DistributionLine_LT."Size Run" := DistributionHeader_PT."Size Run";
        DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
        DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
        DistributionLine_LT.Insert();
    end;

    local procedure CreateProposalLine(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch"; var LineNo_P: Integer; BelongsTo_P: Integer)
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
        i: Integer;
    begin

        // Blank Line
        CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Blank, LineNo_P, BelongsTo_P);

        for i := 1 to DistributionHeader_PT."Qty. of Proposal Lines" do begin
            CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Proposal, LineNo_P, BelongsTo_P);

            DistributionLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", DistributionLine_LT."Line Type"::Proposal, LineNo_P);
            DistributionLine_LT."Qty. Proposal" := i;
            DistributionLine_LT.Modify();
        end;
    end;

    local procedure CreateSizeInvLine(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch"; var SizesAssigned_PT: Record "BET FN Sizes Assigned"; var LineNo_P: Integer; BelongsTo_P: Integer)
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
        Field_LT: Record "Field";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ItemVariant_LT: Record "Item Variant";
        PstdWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseLine_LT: Record "Purchase Line";
        InvRecordRef_LRR: RecordRef;
        SizeRecordRef_LRR: RecordRef;
        InvFieldRef_LFR: FieldRef;
        SizeFieldRef_LFR: FieldRef;
        Size_L: Text;
    begin
        // Größen
        CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Size, LineNo_P, BelongsTo_P);
        DistributionLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", DistributionLine_LT."Line Type"::Size, LineNo_P);
        SizeRecordRef_LRR.GetTable(DistributionLine_LT);

        Field_LT.Reset();
        Field_LT.SetRange(TableNo, Database::"BET FN Distribution Line Purch");
        Field_LT.SetRange("No.", 200, 229);
        Field_LT.Find('-');
        repeat
            SizeFieldRef_LFR := SizeRecordRef_LRR.Field(Field_LT."No.");
            SizeFieldRef_LFR.Value(SizesAssigned_PT.Size);
        until (SizesAssigned_PT.Next() = 0) or (Field_LT.Next() = 0);

        SizeRecordRef_LRR.Modify();

        // Lot Größen
        CreateLotQtyLine(DistributionHeader_PT, '', LineNo_P, BelongsTo_P);

        // Bestand
        CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Inventory, LineNo_P, BelongsTo_P);
        DistributionLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", DistributionLine_LT."Line Type"::Inventory, LineNo_P);
        InvRecordRef_LRR.GetTable(DistributionLine_LT);

        Field_LT.Reset();
        Field_LT.SetRange(TableNo, Database::"BET FN Distribution Line Purch");
        Field_LT.SetRange("No.", 200, 229);
        Field_LT.Find('-');

        case DistributionHeader_PT."Allocation Type" of
            DistributionHeader_PT."Allocation Type"::Inventory:
                begin

                    ItemLedgerEntry_LT.Reset();
                    ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
                    ItemLedgerEntry_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
                    ItemLedgerEntry_LT.SetRange("Location Code", DistributionLine_LT."Distribute from Location Code");

                    repeat
                        Clear(Size_L);

                        SizeFieldRef_LFR := SizeRecordRef_LRR.Field(Field_LT."No.");
                        Size_L := SizeFieldRef_LFR.Value();
                        if Size_L <> '' then begin
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Size");
                            ItemVariant_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
                            ItemVariant_LT.SetRange("BET FN Colour", DistributionLine_LT.Colour);
                            ItemVariant_LT.SetRange("BET FN Size Run", DistributionLine_LT."Size Run");
                            ItemVariant_LT.SetRange("BET FN Size", Size_L);
                            if ItemVariant_LT.FindFirst() then begin
                                ItemLedgerEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                ItemLedgerEntry_LT.CalcSums(Quantity);

                                if ItemLedgerEntry_LT.Quantity <> 0 then begin
                                    InvFieldRef_LFR := InvRecordRef_LRR.Field(Field_LT."No.");
                                    InvFieldRef_LFR.Value(Format(ItemLedgerEntry_LT.Quantity));
                                end;
                            end;
                        end;
                    until Field_LT.Next() = 0;
                end;

            DistributionHeader_PT."Allocation Type"::Purchase:
                begin
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.");
                    PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                    PurchaseLine_LT.SetRange("Document No.", DistributionHeader_PT."Source Document No.");
                    PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                    PurchaseLine_LT.SetRange("No.", DistributionHeader_PT."Item No.");
                    PurchaseLine_LT.SetRange("Location Code", DistributionHeader_PT."Distribute from Location Code");
                    PurchaseLine_LT.SetRange("BET FN Colour", DistributionHeader_PT.Colour);
                    PurchaseLine_LT.SetRange("BET FN Size Run", DistributionHeader_PT."Size Run");

                    repeat
                        Clear(Size_L);

                        SizeFieldRef_LFR := SizeRecordRef_LRR.Field(Field_LT."No.");
                        Size_L := SizeFieldRef_LFR.Value();

                        PurchaseLine_LT.SetRange("BET FN Size", Size_L);
                        if PurchaseLine_LT.Find('-') then begin
                            PurchaseLine_LT.CalcSums(Quantity);
                            if PurchaseLine_LT.Quantity <> 0 then begin
                                InvFieldRef_LFR := InvRecordRef_LRR.Field(Field_LT."No.");
                                InvFieldRef_LFR.Value(Format(PurchaseLine_LT.Quantity));
                            end;
                        end;
                    until Field_LT.Next() = 0;
                end;

            DistributionHeader_PT."Allocation Type"::Receipt:  // beterna USC 19.04.2017
                begin
                    PstdWhseRcptLine_LT.Reset();
                    PstdWhseRcptLine_LT.SetRange("No.", DistributionHeader_PT."Source Document No.");
                    PstdWhseRcptLine_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
                    PstdWhseRcptLine_LT.SetRange("Location Code", DistributionHeader_PT."Distribute from Location Code");
                    PstdWhseRcptLine_LT.SetRange("BET FN Colour", DistributionHeader_PT.Colour);
                    PstdWhseRcptLine_LT.SetRange("BET FN Size Run", DistributionHeader_PT."Size Run");

                    repeat
                        Clear(Size_L);

                        SizeFieldRef_LFR := SizeRecordRef_LRR.Field(Field_LT."No.");
                        Size_L := SizeFieldRef_LFR.Value();

                        PstdWhseRcptLine_LT.SetRange("BET FN Size", Size_L);
                        if PstdWhseRcptLine_LT.Find('-') then begin
                            PstdWhseRcptLine_LT.CalcSums(Quantity);
                            if PstdWhseRcptLine_LT.Quantity <> 0 then begin
                                InvFieldRef_LFR := InvRecordRef_LRR.Field(Field_LT."No.");
                                InvFieldRef_LFR.Value(Format(PstdWhseRcptLine_LT.Quantity));
                            end;
                        end;
                    until Field_LT.Next() = 0;
                end;
        end;

        InvRecordRef_LRR.Modify();
    end;

    local procedure CreateBranchLines(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch"; var LineNo_P: Integer; BelongsTo_P: Integer; var TEMPLocation_PTT: Record Location temporary)
    var
        BranchRankLine_LT: Record "BET FN Branch Ranking Lines";
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
        ShopClassesAssigned_LT: Record "BET FN Shop Class Assgd";
        ShopClass_LT: Record "BET FN Shop Classification";
        TEMPShopClass_LTT: Record "BET FN Shop Classification" temporary;
        Item_LT: Record Item;
        Location_LT: Record Location;
    begin

        // Blank Line
        CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Blank, LineNo_P, BelongsTo_P);

        Item_LT.Get(DistributionHeader_PT."Item No.");

        case DistributionHeader_PT."Distribution Option" of
            // Filialklassen
            DistributionHeader_PT."Distribution Option"::"Shop Class":
                begin

                    Item_LT.TestField("Item Category Code");

                    TEMPShopClass_LTT.Reset();
                    TEMPShopClass_LTT.DeleteAll();

                    ShopClassesAssigned_LT.Reset();
                    ShopClassesAssigned_LT.SetRange("Item Category Code", Item_LT."Item Category Code");
                    if ShopClassesAssigned_LT.FindSet(false) then
                        repeat
                            Location_LT.Get(ShopClassesAssigned_LT."Location Code");
                            if Location_LT."BET FN Active" then begin
                                ShopClassesAssigned_LT.TestField("Shop Class Code");

                                ShopClass_LT.Get(ShopClassesAssigned_LT."Shop Class Code");
                                if not TEMPShopClass_LTT.Get(ShopClass_LT.Code) then begin
                                    TEMPShopClass_LTT.Init();
                                    TEMPShopClass_LTT := ShopClass_LT;
                                    TEMPShopClass_LTT.Insert();
                                end;
                            end;
                        until ShopClassesAssigned_LT.Next() = 0;


                    TEMPShopClass_LTT.Reset();
                    TEMPShopClass_LTT.SetCurrentKey(Sequence);
                    TEMPShopClass_LTT.FindSet(false);
                    repeat
                        // Filialklasse Vorschlag
                        CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::"Shop Class Proposal", LineNo_P, BelongsTo_P);

                        DistributionLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", DistributionLine_LT."Line Type"::"Shop Class Proposal", LineNo_P);
                        DistributionLine_LT."Shop Class Code" := TEMPShopClass_LTT.Code;
                        DistributionLine_LT.Modify();
                    until TEMPShopClass_LTT.Next() = 0;

                    // Blank Line
                    CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Blank, LineNo_P, BelongsTo_P);

                    TEMPShopClass_LTT.FindSet(false);
                    repeat
                        ShopClassesAssigned_LT.Reset();
                        ShopClassesAssigned_LT.SetRange("Item Category Code", Item_LT."Item Category Code");
                        ShopClassesAssigned_LT.SetRange("Shop Class Code", TEMPShopClass_LTT.Code);
                        if ShopClassesAssigned_LT.FindSet(false) then
                            repeat
                                Location_LT.Get(ShopClassesAssigned_LT."Location Code");
                                if not Location_LT."BET FN Active" then begin
                                    if not TEMPLocation_PTT.Get(Location_LT.Code) then begin
                                        TEMPLocation_PTT.Init();
                                        TEMPLocation_PTT := Location_LT;
                                        TEMPLocation_PTT.Insert();
                                    end;
                                end else begin
                                    // Filiale
                                    CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Branch, LineNo_P, BelongsTo_P);

                                    DistributionLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", DistributionLine_LT."Line Type"::Branch, LineNo_P);
                                    DistributionLine_LT."Direct Shipment" := (DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Purchase) and Location_LT."BET FN Direct Shipment";
                                    DistributionLine_LT."Location Code" := Location_LT.Code;
                                    DistributionLine_LT."Shop Class Code" := ShopClassesAssigned_LT."Shop Class Code";
                                    DistributionLine_LT.Ranking := 1;
                                    DistributionLine_LT.Modify();
                                end;
                            until ShopClassesAssigned_LT.Next() = 0;
                    until TEMPShopClass_LTT.Next() = 0;
                end;
            else
                if DistributionHeader_PT."Purchasers Distribution Ranki." then begin
                    BranchRankLine_LT.Reset();
                    BranchRankLine_LT.SetCurrentKey(Sequence);
                    BranchRankLine_LT.SetRange(Code, DistributionHeader_PT."Distribution Key");
                    BranchRankLine_LT.Ascending(false);
                    if BranchRankLine_LT.Find('-') then
                        repeat
                            Location_LT.Get(BranchRankLine_LT."Location Code");
                            if not Location_LT."BET FN Active" then begin
                                if not TEMPLocation_PTT.Get(Location_LT.Code) then begin
                                    TEMPLocation_PTT.Init();
                                    TEMPLocation_PTT := Location_LT;
                                    TEMPLocation_PTT.Insert();
                                end;
                            end else begin
                                // Filiale
                                CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Branch, LineNo_P, BelongsTo_P);

                                DistributionLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", DistributionLine_LT."Line Type"::Branch, LineNo_P);
                                DistributionLine_LT."Direct Shipment" := (DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Purchase) and BranchRankLine_LT."Direct Shipment";
                                DistributionLine_LT."Location Code" := BranchRankLine_LT."Location Code";
                                DistributionLine_LT.Ranking := BranchRankLine_LT.Ranking;
                                DistributionLine_LT.Category := BranchRankLine_LT.Category;
                                DistributionLine_LT.Modify();
                            end;
                        until BranchRankLine_LT.Next() = 0;
                end else begin
                    Location_LT.Reset();
                    Location_LT.SetCurrentKey("BET FN Ranking", "BET FN Sequence");
                    Location_LT.SetRange("BET FN Active", true);
                    Location_LT.Ascending(false);
                    Location_LT.SetFilter("BET FN Ranking", '>%1', 0);
                    if DistributionHeader_PT."Inventory Filter" <> '' then
                        Location_LT.SetFilter(Code, DistributionHeader_PT."Inventory Filter");
                    if Location_LT.Find('-') then
                        repeat
                            // Filiale
                            CreateLine(DistributionHeader_PT, DistributionLine_LT."Line Type"::Branch, LineNo_P, BelongsTo_P);

                            DistributionLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", DistributionLine_LT."Line Type"::Branch, LineNo_P);
                            DistributionLine_LT."Direct Shipment" := (DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Purchase) and Location_LT."BET FN Direct Shipment";
                            DistributionLine_LT."Location Code" := Location_LT.Code;
                            DistributionLine_LT.Ranking := Location_LT."BET FN Ranking";
                            DistributionLine_LT.Modify();
                        until Location_LT.Next() = 0;
                end;
        end;
    end;

    local procedure CreateLotQtyLine(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch"; LotCode_P: Code[10]; var LineNo_P: Integer; BelongsTo_P: Integer)
    var
        LotQtyLine_LT: Record "BET FN Distribution Line Purch";
        SizeLine_LT: Record "BET FN Distribution Line Purch";
        LotLineColour_LT: Record "BET FN Lot Line";
        LotLineSize_LT: Record "BET FN Lot Line";
        ColourLotRecordRef_LRR: RecordRef;
        LotQtyRecordRef_LRR: RecordRef;
        SizeLotRecordRef_LRR: RecordRef;
        SizeRecordRef_LRR: RecordRef;
        ColourLotFieldRef_LFR: FieldRef;
        LotQtyFieldRef_LFR: FieldRef;
        SizeFieldRef_LFR: FieldRef;
        SizeLotFieldRef_LFR: FieldRef;
        LotSizeFound_L: Boolean;
        Qty_L: Decimal;
        WholeQty_L: Decimal;
        i: Integer;
        j: Integer;
        NoLotLineForSizeFoundErr: Label 'No lotline found for size %1.', Comment = '%1';
        QtyTxt_L: Text;
        Size_L: Text;
        SizeLot_L: Text;
    begin
        // BEDAV MTH 01.07.15 Neu erstellt

        if LotCode_P = '' then
            exit;

        LotQtyLine_LT.Reset();
        LotQtyLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        LotQtyLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        LotQtyLine_LT.SetRange("Line Type", LotQtyLine_LT."Line Type"::"Lot Qty");
        LotQtyLine_LT.SetRange("Attached to", BelongsTo_P);
        LotQtyLine_LT.SetRange("Lot Code", LotCode_P);
        if not LotQtyLine_LT.IsEmpty() then
            exit;

        CreateLine(DistributionHeader_PT, LotQtyLine_LT."Line Type"::"Lot Qty", LineNo_P, BelongsTo_P);

        LotQtyLine_LT.Get(DistributionHeader_PT."Allocation Type", DistributionHeader_PT."No.", LotQtyLine_LT."Line Type"::"Lot Qty", LineNo_P);
        LotQtyLine_LT."Lot Code" := LotCode_P;
        LotQtyLine_LT.Modify();

        LotQtyRecordRef_LRR.GetTable(LotQtyLine_LT);

        SizeLine_LT.Reset();
        SizeLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        SizeLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        SizeLine_LT.SetRange("Line Type", SizeLine_LT."Line Type"::Size);
        SizeLine_LT.SetRange("Attached to", BelongsTo_P);
        SizeLine_LT.FindFirst();

        SizeRecordRef_LRR.GetTable(SizeLine_LT);

        Clear(WholeQty_L);

        for i := SizeLine_LT.FieldNo("Field 1") to SizeLine_LT.FieldNo("Field 30") do begin

            Clear(Size_L);

            SizeFieldRef_LFR := SizeRecordRef_LRR.Field(i);
            Size_L := SizeFieldRef_LFR.Value();

            if Size_L <> '' then begin

                LotLineSize_LT.Reset();
                LotLineSize_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
                LotLineSize_LT.SetRange("Lot Code", LotCode_P);
                LotLineSize_LT.SetRange("Line Type", LotLineSize_LT."Line Type"::Size);
                LotLineSize_LT.SetRange("Size Run", DistributionHeader_PT."Size Run");
                LotLineSize_LT.FindFirst();

                LotLineColour_LT.Reset();
                LotLineColour_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
                LotLineColour_LT.SetRange("Lot Code", LotCode_P);
                LotLineColour_LT.SetRange("Line Type", LotLineColour_LT."Line Type"::Colour);
                LotLineColour_LT.SetRange("Size Run", DistributionHeader_PT."Size Run");
                LotLineColour_LT.SetRange(Colour, DistributionHeader_PT.Colour);
                LotLineColour_LT.FindFirst();

                SizeLotRecordRef_LRR.GetTable(LotLineSize_LT);
                ColourLotRecordRef_LRR.GetTable(LotLineColour_LT);

                LotSizeFound_L := false;

                for j := LotLineSize_LT.FieldNo("Field 1") to LotLineSize_LT.FieldNo("Field 20") do begin

                    Clear(SizeLot_L);
                    SizeLotFieldRef_LFR := SizeLotRecordRef_LRR.Field(j);
                    ColourLotFieldRef_LFR := ColourLotRecordRef_LRR.Field(j);

                    SizeLot_L := SizeLotFieldRef_LFR.Value();
                    if SizeLot_L = Size_L then begin
                        LotSizeFound_L := true;

                        Clear(QtyTxt_L);
                        Clear(Qty_L);

                        QtyTxt_L := ColourLotFieldRef_LFR.Value();
                        if Evaluate(Qty_L, QtyTxt_L) then
                            if Qty_L <> 0 then begin

                                LotQtyFieldRef_LFR := LotQtyRecordRef_LRR.Field(i);
                                LotQtyFieldRef_LFR.Value := QtyTxt_L;

                                WholeQty_L := WholeQty_L + Qty_L;
                            end;
                    end;
                end;
                if not LotSizeFound_L then
                    Error(NoLotLineForSizeFoundErr, Size_L);

                LotQtyFieldRef_LFR := LotQtyRecordRef_LRR.Field(LotQtyLine_LT.FieldNo("Lot Quantity"));
                LotQtyFieldRef_LFR.Value := Format(WholeQty_L);

                LotQtyRecordRef_LRR.Modify();
            end;
        end;
    end;

    procedure DistributeRest(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    begin

        case DistributionHeader_PT."Distribution Option" of
            DistributionHeader_PT."Distribution Option"::Ranking,
            DistributionHeader_PT."Distribution Option"::"Shop Class":
                Distribute1PieceByRanking(DistributionHeader_PT);
            DistributionHeader_PT."Distribution Option"::"Packing Unit":
                Distribute1LotByRanking(DistributionHeader_PT);
        end;
    end;

    local procedure Distribute1PieceByRanking(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        BranchLine_LT: Record "BET FN Distribution Line Purch";
        RestLine_LT: Record "BET FN Distribution Line Purch";
        BranchRecordRef_LRR: RecordRef;
        RestRecordRef_LRR: RecordRef;
        BranchFieldRef_LFR: FieldRef;
        RestFieldRef_LFR: FieldRef;
        BranchQty_L: Decimal;
        RestQty_L: Decimal;
        i: Integer;
        BranchQtyTxt_L: Text;
        RestQtyTxt_L: Text;
    begin
        // BEDAV MTH 01.07.15 Re-Design
        // Altfunktion: Distribute1PieceByRanking_OLD

        if not (DistributionHeader_PT."Distribution Option" in [DistributionHeader_PT."Distribution Option"::Ranking,
                                                                DistributionHeader_PT."Distribution Option"::"Shop Class"])
        then
            DistributionHeader_PT.FieldError("Distribution Option");

        RestLine_LT.Reset();
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                BranchLine_LT.Reset();
                BranchLine_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", Ranking, Sorting, "Attached to");
                BranchLine_LT.Ascending(false);
                BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                BranchLine_LT.SetFilter(Ranking, ' <> %1', 0);
                BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                if BranchLine_LT.Find('-') then begin

                    RestRecordRef_LRR.GetTable(RestLine_LT);

                    repeat

                        BranchRecordRef_LRR.GetTable(BranchLine_LT);

                        for i := 200 to 229 do begin

                            Clear(RestQtyTxt_L);
                            Clear(BranchQtyTxt_L);
                            Clear(RestQty_L);
                            Clear(BranchQty_L);

                            RestFieldRef_LFR := RestRecordRef_LRR.Field(i);
                            BranchFieldRef_LFR := BranchRecordRef_LRR.Field(i);

                            RestQtyTxt_L := RestFieldRef_LFR.Value();
                            BranchQtyTxt_L := BranchFieldRef_LFR.Value();

                            if Evaluate(RestQty_L, RestQtyTxt_L) then
                                if RestQty_L > 0 then begin
                                    if not Evaluate(BranchQty_L, BranchQtyTxt_L) then
                                        BranchQty_L := 0;

                                    BranchFieldRef_LFR.Value := Format(BranchQty_L + 1);
                                    RestFieldRef_LFR.Value := Format(RestQty_L - 1);
                                end;
                        end;
                        RestRecordRef_LRR.Modify();
                        BranchRecordRef_LRR.Modify();
                    until BranchLine_LT.Next() = 0;
                end;
            until RestLine_LT.Next() = 0;
    end;

    local procedure Distribute1LotByRanking(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        BranchLine_LT: Record "BET FN Distribution Line Purch";
        RestLine_LT: Record "BET FN Distribution Line Purch";
    begin

        DistributionHeader_PT.TestField("Distribution Option", DistributionHeader_PT."Distribution Option"::"Packing Unit");

        RestLine_LT.Reset();
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                if RestLine_LT."Packing Units" > 0 then begin

                    BranchLine_LT.Reset();
                    BranchLine_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", Ranking, Sorting, "Attached to");
                    BranchLine_LT.Ascending(false);
                    BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                    BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                    BranchLine_LT.SetFilter(Ranking, ' <> %1', 0);
                    if BranchLine_LT.Find('-') then
                        repeat
                            BranchLine_LT."Packing Units" := BranchLine_LT."Packing Units" + 1;
                            BranchLine_LT.Modify();

                            CalculateBranchLineLotQty(BranchLine_LT);
                            // BEDAV MTH 01.07.15 ...
                            // ausk.
                            // BranchLine_LT := NewDistribLine_LT;
                            // BranchLine_LT.Modify();
                            // BEDAV MTH 01.07.15

                            RestLine_LT."Packing Units" := RestLine_LT."Packing Units" - 1;
                            RestLine_LT.Modify();
                        until (BranchLine_LT.Next() = 0) or (RestLine_LT."Packing Units" < 1);
                end;
            until RestLine_LT.Next() = 0;

        CalculateRest(DistributionHeader_PT);
    end;

    procedure DistributeLots(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        BranchLine_LT: Record "BET FN Distribution Line Purch";
        DistributedLine_LT: Record "BET FN Distribution Line Purch";
        InventoryLine_LT: Record "BET FN Distribution Line Purch";
        LotLine_LT: Record "BET FN Distribution Line Purch";
        RestLine_LT: Record "BET FN Distribution Line Purch";
        InvRecordRef_LRR: RecordRef;
        LotRecordRef_LRR: RecordRef;
        InvFieldRef_LFR: FieldRef;
        LotFieldRef_LFR: FieldRef;
        InvQty_L: Decimal;
        LotQty_L: Decimal;
        "Ranking%_L": Decimal;
        SmallPackUnit_L: Decimal;
        UQuantity_L: Decimal;
        VM_L: Decimal;
        i: Integer;
        InvQtyTxt_L: Text;
        LotQtyTxt_L: Text;
    begin
        DistributionHeader_PT.TestField("Distribution Option", DistributionHeader_PT."Distribution Option"::"Packing Unit");

        InventoryLine_LT.Reset();
        InventoryLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        InventoryLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        InventoryLine_LT.SetRange("Line Type", InventoryLine_LT."Line Type"::Inventory);
        if InventoryLine_LT.Find('-') then
            repeat

                Clear(LotQty_L);
                Clear(SmallPackUnit_L);
                Clear(InvQty_L);

                LotLine_LT.Reset();
                LotLine_LT.SetRange("Allocation Type", InventoryLine_LT."Allocation Type");
                LotLine_LT.SetRange("Distribution No.", InventoryLine_LT."Distribution No.");
                LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Lot);
                LotLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                if LotLine_LT.Find('-') then begin

                    InvRecordRef_LRR.GetTable(InventoryLine_LT);
                    LotRecordRef_LRR.GetTable(LotLine_LT);

                    for i := InventoryLine_LT.FieldNo("Field 1") to InventoryLine_LT.FieldNo("Field 30") do begin

                        Clear(LotQty_L);
                        Clear(InvQty_L);
                        Clear(InvQtyTxt_L);
                        Clear(LotQtyTxt_L);

                        InvFieldRef_LFR := InvRecordRef_LRR.Field(i);
                        LotFieldRef_LFR := LotRecordRef_LRR.Field(i);

                        InvQtyTxt_L := InvFieldRef_LFR.Value();
                        LotQtyTxt_L := LotFieldRef_LFR.Value();

                        if Evaluate(InvQty_L, InvQtyTxt_L) and Evaluate(LotQty_L, LotQtyTxt_L) then
                            if SmallPackUnit_L = 0 then
                                SmallPackUnit_L := Round(InvQty_L / LotQty_L, 1, '<')
                            else
                                if Round(InvQty_L / LotQty_L, 1, '<') < SmallPackUnit_L then
                                    SmallPackUnit_L := Round(InvQty_L / LotQty_L, 1, '<');
                    end;

                    if SmallPackUnit_L > 0 then begin

                        LotLine_LT."Packing Units" := SmallPackUnit_L;
                        LotLine_LT.Modify();

                        InventoryLine_LT."Packing Units" := SmallPackUnit_L;
                        InventoryLine_LT.Modify();

                        DistributedLine_LT.Reset();
                        DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                        DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                        DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Distribute);
                        DistributedLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                        DistributedLine_LT.Find('-');
                        DistributedLine_LT."Packing Units" := Round(LotLine_LT."Packing Units" * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        DistributedLine_LT.Modify();

                        DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Rest);
                        DistributedLine_LT.Find('-');
                        DistributedLine_LT."Packing Units" := Round(LotLine_LT."Packing Units" * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        DistributedLine_LT.Modify();
                    end;
                end;
            until InventoryLine_LT.Next() = 0;

        RestLine_LT.Reset();
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                UQuantity_L := RestLine_LT."Packing Units";
                if UQuantity_L > 0 then begin

                    BranchLine_LT.Reset();
                    BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                    BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                    BranchLine_LT.SetRange("Qty. (Distributed)", false);   // don't distribute Lot if the quantities are distributed
                    if BranchLine_LT.Find('-') then
                        repeat
                            BranchLine_LT.CalcFields("Ranking Total");
                            if BranchLine_LT."Ranking Total" <> 0 then
                                "Ranking%_L" := Round((BranchLine_LT.Ranking / BranchLine_LT."Ranking Total") * 100, 0.01)
                            else
                                "Ranking%_L" := 0;

                            VM_L := Round(UQuantity_L * ("Ranking%_L" / 100), 1, '<');
                            BranchLine_LT."Packing Units" := VM_L;
                            BranchLine_LT.Modify();

                            CalculateBranchLineLotQty(BranchLine_LT);

                            // BEDAV MTH 01.07.15 ...
                            // ausk.
                            // BranchLine_LT := NewDistribLine_LT;
                            // BranchLine_LT.Modify();
                            // ... BEDAV MTH 01.07.15

                            RestLine_LT."Packing Units" := RestLine_LT."Packing Units" - VM_L;
                            RestLine_LT.Modify();
                        until BranchLine_LT.Next() = 0;
                end;
            until RestLine_LT.Next() = 0;

        CalculateRest(DistributionHeader_PT);
    end;

    procedure CalculateBranchLineLotQty(var BranchLine_PT: Record "BET FN Distribution Line Purch")
    var
        LotLine_LT: Record "BET FN Distribution Line Purch";
        BranchRecordRef_LRR: RecordRef;
        LotRecordRef_LRR: RecordRef;
        BranchFieldRef_LFR: FieldRef;
        LotFieldRef_LFR: FieldRef;
        LotQty_L: Decimal;
        i: Integer;
        QtyTxt_L: Text;
    begin
        // BEDAV MTH 01.07.15 Re-Desin
        // ToChange_P entfernt
        // BranchLine_PT auf Var = true umgestellt -> NewDistribLine_LT nicht verwenden
        // Altfunktion -> CalculateBranchLineLotQty_OLD

        LotLine_LT.Reset();
        LotLine_LT.SetRange("Allocation Type", BranchLine_PT."Allocation Type");
        LotLine_LT.SetRange("Distribution No.", BranchLine_PT."Distribution No.");
        LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Lot);
        LotLine_LT.SetRange("Attached to", BranchLine_PT."Attached to");
        if not LotLine_LT.Find('-') then
            exit;

        LotRecordRef_LRR.GetTable(LotLine_LT);
        BranchRecordRef_LRR.GetTable(BranchLine_PT);

        for i := BranchLine_PT.FieldNo("Field 1") to BranchLine_PT.FieldNo("Field 30") do begin

            BranchFieldRef_LFR := BranchRecordRef_LRR.Field(i);

            Clear(QtyTxt_L);
            LotFieldRef_LFR := LotRecordRef_LRR.Field(i);
            QtyTxt_L := LotFieldRef_LFR.Value();

            if Evaluate(LotQty_L, QtyTxt_L) then
                if (LotQty_L * BranchLine_PT."Packing Units") <> 0 then
                    BranchFieldRef_LFR.Value := Format(LotQty_L * BranchLine_PT."Packing Units")
                else
                    BranchFieldRef_LFR.Value := ''
            else
                BranchFieldRef_LFR.Value := '';
        end;

        BranchRecordRef_LRR.Modify();
        BranchRecordRef_LRR.SetTable(BranchLine_PT);
    end;

    procedure StoreDistributionHeader(var DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    begin
        DistributionHeader_PT.TestField(Stored, false);

        case DistributionHeader_PT."Allocation Type" of
            DistributionHeader_PT."Allocation Type"::Purchase:
                StorePurchaseDistribution(DistributionHeader_PT);
            DistributionHeader_PT."Allocation Type"::Inventory,
          DistributionHeader_PT."Allocation Type"::Receipt:
                StoreInventoryDistribution(DistributionHeader_PT);
        end;
    end;

    local procedure StorePurchaseDistribution(var DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistribLinePurch_LT: Record "BET FN Distribution Line Purch";
        DistribLineSize_LT: Record "BET FN Distribution Line Purch";
        Field_LT: Record "Field";
        NEWPurchaseHeader_LT: Record "Purchase Header";
        SourcePurchHead_LT: Record "Purchase Header";
        SourceOrderLine_LT: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        BranchRecordRef_LRR: RecordRef;
        SizeRecordRef_LRR: RecordRef;
        BranchFieldRef_LFR: FieldRef;
        SizeFieldRef_LFR: FieldRef;
        Empty_L: Boolean;
        Size_L: Code[10];
        NewOrderNo_L: Code[20];
        QtyToDistribute_L: Decimal;
        i: Integer;
        DistributionTypeHasToBePurchaseErr: Label 'Distribution Typ have to be Purchase to create Direct Shipment Orders.';
        DistributionWasStoredMsg: Label 'Distribution was stored.';
        InputFinishedQst: Label 'Input finished ?';
        NegativeQuantitiesNotAllowedErr: Label 'Neative quantities not allowed in distribution.\Change order quantities in distribution %1.', Comment = '%1';
        NothingToPostErr: Label 'Nothing to post.';
        Qty_L: Text[30];
    begin
        // BEDAV MTH 01.07.15 Re-Desing
        // Altfunktion -> CreateSingleOrder_OLD

        // Speichern Verteilung

        // BEDAV MTH 01.07.15 ...
        // aus Page in Fkt. verschoben
        if not (DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Purchase) then
            Error(DistributionTypeHasToBePurchaseErr);

        DistributionHeader_PT.TestField(Stored, false);

        SourcePurchHead_LT.Get(SourcePurchHead_LT."Document Type"::Order, DistributionHeader_PT."Source Document No.");
        SourcePurchHead_LT.TestField(Status, SourcePurchHead_LT.Status::Released);

        DistribLinePurch_LT.Reset();
        DistribLinePurch_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistribLinePurch_LT.SetRange("Line Type", DistribLinePurch_LT."Line Type"::Rest);
        DistribLinePurch_LT.SetRange("Minus Qty.", true);
        if DistribLinePurch_LT.Find('-') then
            Error(NegativeQuantitiesNotAllowedErr, DistributionHeader_PT."No.");

        Empty_L := true;

        DistribLinePurch_LT.Reset();
        DistribLinePurch_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistribLinePurch_LT.SetRange("Line Type", DistribLinePurch_LT."Line Type"::Branch);
        DistribLinePurch_LT.SetRange(Stored, false);
        if DistribLinePurch_LT.Find('-') then
            repeat
                BranchRecordRef_LRR.GetTable(DistribLinePurch_LT);
                for i := 200 to 229 do begin

                    Clear(Qty_L);

                    BranchFieldRef_LFR := BranchRecordRef_LRR.Field(i);
                    Qty_L := BranchFieldRef_LFR.Value();
                    Empty_L := Qty_L in ['', '0'];

                    if not Empty_L then
                        i := 229;

                end;
            until (DistribLinePurch_LT.Next() = 0) or (not Empty_L);

        if Empty_L then
            Error(NothingToPostErr);

        if not ConfirmManagement.GetResponse(InputFinishedQst, false) then
            exit;
        // ... BEDAV MTH 01.07.15

        // EinzelOrder Errichten
        DistribLinePurch_LT.Reset();
        DistribLinePurch_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistribLinePurch_LT.SetRange("Line Type", DistribLinePurch_LT."Line Type"::Branch);
        DistribLinePurch_LT.SetRange("Direct Shipment", true);
        DistribLinePurch_LT.SetRange("Purchase Order Created", false);
        // DistribLinePurch Schleife
        if DistribLinePurch_LT.Find('-') then
            repeat
                NewOrderNo_L := '';

                // Größenzeile Finden
                DistribLineSize_LT.Reset();
                DistribLineSize_LT.SetRange("Allocation Type", DistribLinePurch_LT."Allocation Type");
                DistribLineSize_LT.SetRange("Distribution No.", DistribLinePurch_LT."Distribution No.");
                DistribLineSize_LT.SetRange("Line Type", DistribLineSize_LT."Line Type"::Size);
                DistribLineSize_LT.SetRange("Attached to", DistribLinePurch_LT."Attached to");
                DistribLineSize_LT.Find('-');
                // Ende Größenzeile

                BranchRecordRef_LRR.GetTable(DistribLinePurch_LT);
                SizeRecordRef_LRR.GetTable(DistribLineSize_LT);

                Field_LT.Reset();
                Field_LT.SetRange(TableNo, Database::"BET FN Distribution Line Purch");
                Field_LT.SetRange("No.", 200, 299);
                if Field_LT.Find('-') then
                    repeat
                        Clear(Size_L);
                        Clear(Qty_L);
                        Clear(QtyToDistribute_L);

                        BranchFieldRef_LFR := BranchRecordRef_LRR.Field(Field_LT."No.");
                        Qty_L := BranchFieldRef_LFR.Value();

                        SizeFieldRef_LFR := SizeRecordRef_LRR.Field(Field_LT."No.");
                        Size_L := SizeFieldRef_LFR.Value();

                        if Evaluate(QtyToDistribute_L, Qty_L) and
                          (QtyToDistribute_L > 0) and
                          (Size_L <> '')
                        then
                            NewOrderNo_L := CreatePurchaseOrder(Size_L, Qty_L, DistribLineSize_LT, SourcePurchHead_LT, DistribLinePurch_LT, DistributionHeader_PT);
                    until Field_LT.Next() = 0;

                if NewOrderNo_L <> '' then begin
                    DistribLinePurch_LT."Purchase Order Created" := true;
                    DistribLinePurch_LT."Document No." := NewOrderNo_L;

                    NEWPurchaseHeader_LT.Get(NEWPurchaseHeader_LT."Document Type"::Order, DistribLinePurch_LT."Document No.");
                    NEWPurchaseHeader_LT."No. Printed" := 0;
                    NEWPurchaseHeader_LT.Modify();

                    Clear(ReleasePurchaseDocument_LC);
                    ReleasePurchaseDocument_LC.Run(NEWPurchaseHeader_LT);

                end;

                DistribLinePurch_LT.Stored := true;
                DistribLinePurch_LT.Modify();
            until DistribLinePurch_LT.Next() = 0;


        SourcePurchHead_LT.LockTable();
        SourcePurchHead_LT.Get(SourcePurchHead_LT."Document Type", SourcePurchHead_LT."No.");
        SourcePurchHead_LT."BET FN Attached To Order" := SourcePurchHead_LT."No.";
        SourcePurchHead_LT.Modify();

        SourceOrderLine_LT.Reset();
        SourceOrderLine_LT.SetCurrentKey("Document Type", "Document No.", Type);
        SourceOrderLine_LT.SetRange("Document Type", SourcePurchHead_LT."Document Type");
        SourceOrderLine_LT.SetRange("Document No.", SourcePurchHead_LT."No.");
        if not SourceOrderLine_LT.IsEmpty() then begin
            SourceOrderLine_LT.FindSet(true);
            SourceOrderLine_LT.ModifyAll("BET FN Attached To Order No", SourcePurchHead_LT."No.");
        end;

        DistributionHeader_PT.Stored := true;
        DistributionHeader_PT.Modify();

        StoreDistributionEntry(DistributionHeader_PT);  //BEDAV DAN #786 14.12.16

        Message(DistributionWasStoredMsg);
    end;

    local procedure StoreInventoryDistribution(var DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
        SizeLine_LT: Record "BET FN Distribution Line Purch";
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        SizeArray_L: array[20] of Code[10];
        OrderNo_L: Code[20];
        Qty_L: Decimal;
        i: Integer;
        QtyTxt_L: Text;
        Size_L: Text;
    begin

        // BEDAV MTH 01.07.15 ...
        DistributionHeader_PT.TestField(Stored, false);
        if DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Purchase then
            DistributionHeader_PT.FieldError("Allocation Type");
        // ... BEDAV MTH 01.07.15

        Clear(SizeArray_L);

        SizeLine_LT.Reset();
        SizeLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        SizeLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        SizeLine_LT.SetRange("Line Type", SizeLine_LT."Line Type"::Size);
        SizeLine_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
        SizeLine_LT.SetRange("Size Run", DistributionHeader_PT."Size Run");
        SizeLine_LT.SetRange(Colour, DistributionHeader_PT.Colour);
        SizeLine_LT.Find('-');

        RecordRef_LRR.GetTable(SizeLine_LT);

        for i := 1 to 20 do begin
            Clear(Size_L);
            FieldRef_LFR := RecordRef_LRR.Field(i + 199);

            SizeArray_L[i] := FieldRef_LFR.Value();
        end;

        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::Branch);
        DistributionLine_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
        DistributionLine_LT.SetRange("Size Run", DistributionHeader_PT."Size Run");
        DistributionLine_LT.SetRange(Colour, DistributionHeader_PT.Colour);
        if DistributionLine_LT.Find('-') then
            repeat

                OrderNo_L := '';

                RecordRef_LRR.GetTable(DistributionLine_LT);

                for i := 1 to 20 do begin
                    Clear(QtyTxt_L);
                    Clear(Qty_L);

                    FieldRef_LFR := RecordRef_LRR.Field(i + 199);
                    QtyTxt_L := FieldRef_LFR.Value();

                    if Evaluate(Qty_L, QtyTxt_L) then
                        if Qty_L > 0 then
                            OrderNo_L := CreateTransferOrder(DistributionLine_LT, SizeArray_L[i], Qty_L);

                end;

                // BEDAV MTH 01.07.15 ...
                if OrderNo_L <> '' then begin
                    DistributionLine_LT."Transfer Order Created" := true;
                    DistributionLine_LT."Document No." := OrderNo_L;
                end;

                DistributionLine_LT.Stored := true;
                DistributionLine_LT.Modify();
            // ... BEDAV MTH 01.07.15

            until DistributionLine_LT.Next() = 0;

        // BEDAV MTH 01.07.15 ...
        DistributionHeader_PT.Stored := true;
        DistributionHeader_PT.Modify();
        // ... BEDAV MTH 01.07.15
    end;

    local procedure CreatePurchaseOrder(UsedSize_P: Code[10]; DistribQty_P: Code[10]; DistribLineSize_PT: Record "BET FN Distribution Line Purch"; SourcePurchHead_PT: Record "Purchase Header"; DistribLinePurch_PT: Record "BET FN Distribution Line Purch"; DistributionHeader_PT: Record "BET FN Distribution Hdr Purch"): Code[20]
    var
        Location_LT: Record Location;
        NEWPurchaseHeader_LT: Record "Purchase Header";
        NewOrderLine_LT: Record "Purchase Line";
        SourceOrderLine_LT: Record "Purchase Line";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        DistributedQty_L: Decimal;
        QtyToDistribute_L: Decimal;
        LineNo_L: Integer;
        IsHandled: Boolean;
    begin
        SourcePurchHead_PT.TestField(Status, SourcePurchHead_PT.Status::Released); //BEDAV TK 24.08.2015

        // Mengenzeilen einfügen
        Clear(QtyToDistribute_L);
        Clear(DistributedQty_L);

        Location_LT.Get(DistribLinePurch_PT."Location Code");

        if Evaluate(QtyToDistribute_L, DistribQty_P) and
          (QtyToDistribute_L > 0) and
          (UsedSize_P <> '')
        then begin
            // Kopf erzeugen
            NEWPurchaseHeader_LT.Reset();
            NEWPurchaseHeader_LT.SetCurrentKey("BET FN Attached To Order");
            NEWPurchaseHeader_LT.SetRange("BET FN Attached To Order", DistributionHeader_PT."Source Document No.");
            NEWPurchaseHeader_LT.SetRange("Location Code", DistribLinePurch_PT."Location Code");
            if not NEWPurchaseHeader_LT.Find('-') then begin
                NEWPurchaseHeader_LT.Init();
                NEWPurchaseHeader_LT := SourcePurchHead_PT;
                NEWPurchaseHeader_LT."No." := NEWPurchaseHeader_LT."No." + '-' + Location_LT.Code;
                NEWPurchaseHeader_LT.Status := NEWPurchaseHeader_LT.Status::Open;
                NEWPurchaseHeader_LT.Insert(true);

                NEWPurchaseHeader_LT.Validate("Location Code", DistribLinePurch_PT."Location Code");
                NEWPurchaseHeader_LT."BET FN Attached To Order" := SourcePurchHead_PT."No.";
                NEWPurchaseHeader_LT."BET FN Direct Order" := true;
                NEWPurchaseHeader_LT."Ship-to Name" := Location_LT.Name;
                NEWPurchaseHeader_LT."Ship-to Name 2" := Location_LT."Name 2";
                NEWPurchaseHeader_LT."Ship-to Address" := Location_LT.Address;
                NEWPurchaseHeader_LT."Ship-to City" := Location_LT.City;
                NEWPurchaseHeader_LT."Ship-to Post Code" := Location_LT."Post Code";
                NEWPurchaseHeader_LT.Modify();
            end else
                if NEWPurchaseHeader_LT.Status = NEWPurchaseHeader_LT.Status::Released then
                    ReleasePurchaseDocument_LC.Reopen(NEWPurchaseHeader_LT);

            NewOrderLine_LT.Reset();
            NewOrderLine_LT.SetRange("Document Type", NEWPurchaseHeader_LT."Document Type");
            NewOrderLine_LT.SetRange("Document No.", NEWPurchaseHeader_LT."No.");
            if NewOrderLine_LT.Find('+') then
                LineNo_L := NewOrderLine_LT."Line No."
            else
                Clear(LineNo_L);
            // Ende Kopf

            // Errichte OrderLinen
            SourcePurchHead_PT.LockTable();
            SourcePurchHead_PT.Get(SourcePurchHead_PT."Document Type", SourcePurchHead_PT."No.");
            ReleasePurchaseDocument_LC.Reopen(SourcePurchHead_PT);

            SourceOrderLine_LT.Reset();
            SourceOrderLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.");
            SourceOrderLine_LT.SetRange("Document Type", SourcePurchHead_PT."Document Type");
            SourceOrderLine_LT.SetRange("Document No.", SourcePurchHead_PT."No.");
            SourceOrderLine_LT.SetRange(Type, SourceOrderLine_LT.Type::Item);
            SourceOrderLine_LT.SetRange("BET FN Size", UsedSize_P);
            SourceOrderLine_LT.SetRange("No.", DistribLineSize_PT."Item No.");
            SourceOrderLine_LT.SetRange("BET FN Size Run", DistribLineSize_PT."Size Run");
            SourceOrderLine_LT.SetRange("BET FN Colour", DistribLineSize_PT.Colour);
            SourceOrderLine_LT.SetFilter(Quantity, '>%1', 0);
            SourceOrderLine_LT.LockTable();
            if SourceOrderLine_LT.Find('-') then begin
                repeat
                    SourceOrderLine_LT.TestField("Quantity Received", 0);
                    if QtyToDistribute_L > 0 then begin
                        LineNo_L += 10000;

                        NewOrderLine_LT.Init();
                        NewOrderLine_LT := SourceOrderLine_LT;
                        // NewOrderLine_LT.UpdateDirectOrdersNot_FN(true);
                        NewOrderLine_LT."Document No." := NEWPurchaseHeader_LT."No.";
                        NewOrderLine_LT."Location Code" := DistribLinePurch_PT."Location Code";
                        NewOrderLine_LT."Line No." := LineNo_L;
                        if SourceOrderLine_LT.Quantity >= QtyToDistribute_L then begin
                            NewOrderLine_LT."BET FN Attached To Order No" := SourcePurchHead_PT."No.";
                            NewOrderLine_LT.Validate(Quantity, QtyToDistribute_L);

                            SourceOrderLine_LT.Validate(Quantity, SourceOrderLine_LT.Quantity - QtyToDistribute_L);
                            SourceOrderLine_LT.Modify();

                            DistributedQty_L := QtyToDistribute_L;
                            QtyToDistribute_L := 0;
                        end else begin
                            NewOrderLine_LT."BET FN Attached To Order No" := SourcePurchHead_PT."No.";
                            NewOrderLine_LT.Validate(Quantity, SourceOrderLine_LT.Quantity);

                            SourceOrderLine_LT.Validate(Quantity, 0);
                            SourceOrderLine_LT.Modify();

                            QtyToDistribute_L := QtyToDistribute_L - NewOrderLine_LT.Quantity;
                            DistributedQty_L := DistributedQty_L + NewOrderLine_LT.Quantity;
                        end;
                        IsHandled := false;
                        OnBeforeInsertDestinationPurchaseLine(NewOrderLine_LT, SourceOrderLine_LT, NEWPurchaseHeader_LT, IsHandled);
                        if not IsHandled then begin
                            NewOrderLine_LT.Insert();
                            OnAfterInsertDestinationPurchaseLine(NewOrderLine_LT, SourceOrderLine_LT, NEWPurchaseHeader_LT);
                        end;
                    end;
                until SourceOrderLine_LT.Next() = 0;

                ReleasePurchaseDocument_LC.Run(NEWPurchaseHeader_LT);
            end;

            if LinesWithQuantitiesExist(SourcePurchHead_PT) then
                ReleasePurchaseDocument_LC.Run(SourcePurchHead_PT);
        end;

        exit(NEWPurchaseHeader_LT."No.");    // BEDAV MTH 01.07.15
    end;

    local procedure LinesWithQuantitiesExist(var PurchaseHeader: record "Purchase Header"): Boolean
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetFilter(Type, '>0');
        PurchaseLine.SetFilter(Quantity, '<>0');
        exit(not PurchaseLine.IsEmpty());
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDestinationPurchaseLine(var DstPurchaseLine: Record "Purchase Line"; var SrcPurchaseLine: Record "Purchase Line"; var DstPurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertDestinationPurchaseLine(var DstPurchaseLine: Record "Purchase Line"; var SrcPurchaseLine: Record "Purchase Line"; var DstPurchaseHeader: Record "Purchase Header")
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateDistribHeaderFromPurchOrder(var PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateDistrLines(var DistributionHeader: Record "BET FN Distribution Hdr Purch"; var IsHandled: Boolean)
    begin
    end;

    local procedure CreateTransferOrder(DistributionLine_PT: Record "BET FN Distribution Line Purch"; SizeCode_P: Code[10]; Qty_P: Decimal): Code[20]
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        LineNo_L: Integer;
    begin
        TransferHeader_LT.Reset();
        TransferHeader_LT.SetCurrentKey("Transfer-from Code", TransferHeader_LT."Transfer-to Code");
        TransferHeader_LT.SetRange("Transfer-from Code", DistributionLine_PT."Distribute from Location Code");
        TransferHeader_LT.SetRange("Transfer-to Code", DistributionLine_PT."Location Code");
        TransferHeader_LT.SetRange("BET FN Source Type", Database::"BET FN Item Request Header");
        TransferHeader_LT.SetRange("BET FN Source No", DistributionLine_PT."Document No.");

        if not TransferHeader_LT.Find('-') then begin
            TransferHeader_LT.Init();
            TransferHeader_LT."No." := '';
            TransferHeader_LT.Insert(true);
            TransferHeader_LT.Validate("Transfer-from Code", DistributionLine_PT."Distribute from Location Code");
            TransferHeader_LT.Validate("Transfer-to Code", DistributionLine_PT."Location Code");
            TransferHeader_LT."Shipment Date" := WorkDate();
            TransferHeader_LT."BET FN Source Type" := Database::"BET FN Item Request Header";
            TransferHeader_LT."BET FN Source No" := DistributionLine_PT."Document No.";
            TransferHeader_LT.Modify();
        end;

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.SetRange("Transfer-from Code", TransferHeader_LT."Transfer-from Code");
        TransferLine_LT.SetRange("Transfer-to Code", TransferHeader_LT."Transfer-to Code");
        if TransferLine_LT.Find('+') then
            LineNo_L := TransferLine_LT."Line No."
        else
            LineNo_L := 0;

        LineNo_L := LineNo_L + 10000;
        TransferLine_LT.Init();
        TransferLine_LT."Document No." := TransferHeader_LT."No.";
        TransferLine_LT."Line No." := LineNo_L;
        TransferLine_LT."Transfer-from Code" := TransferHeader_LT."Transfer-from Code";
        TransferLine_LT."Transfer-to Code" := TransferHeader_LT."Transfer-to Code";
        TransferLine_LT.Validate("Item No.", DistributionLine_PT."Item No.");
        TransferLine_LT.Validate("BET FN Colour", DistributionLine_PT.Colour);
        TransferLine_LT.Validate("BET FN Size Run", DistributionLine_PT."Size Run");
        TransferLine_LT.Validate("BET FN Size", SizeCode_P);
        TransferLine_LT.Validate(TransferLine_LT.Quantity, Qty_P);
        TransferLine_LT."Description 2" := DistributionLine_PT."Distribution No.";
        TransferLine_LT.Insert();

        exit(TransferHeader_LT."No.");    // BEDAV MTH 01.07.15
    end;

    local procedure StoreDistributionEntry(DistributionHeaderPurchase_PT: Record "BET FN Distribution Hdr Purch")
    var
        DistributionEntry_LT: Record "BET FN Distribution Entry";
        DistributionLinePurchase_LT: Record "BET FN Distribution Line Purch";
        DistributionLinePurchaseSize_LT: Record "BET FN Distribution Line Purch";
        DistributionLinePurchase_LRR: RecordRef;
        DistributionLinePurchaseSize_LRR: RecordRef;
        Size_L: Code[10];
        DistributionEntryNo_L: Integer;
        i_L: Integer;
    begin
        if not DistributionHeaderPurchase_PT.Stored then
            exit;

        DistributionEntry_LT.Reset();
        DistributionEntry_LT.SetCurrentKey("Distribution No.");
        DistributionEntry_LT.SetRange("Distribution No.", DistributionHeaderPurchase_PT."No.");
        DistributionEntry_LT.SetRange("Allocation Type", DistributionHeaderPurchase_PT."Allocation Type");
        if not DistributionEntry_LT.IsEmpty() then
            DistributionEntry_LT.DeleteAll();

        DistributionLinePurchaseSize_LT.Reset();
        DistributionLinePurchaseSize_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", Ranking, "Line No.", "Attached to");
        DistributionLinePurchaseSize_LT.SetRange("Allocation Type", DistributionHeaderPurchase_PT."Allocation Type");
        DistributionLinePurchaseSize_LT.SetRange("Distribution No.", DistributionHeaderPurchase_PT."No.");
        DistributionLinePurchaseSize_LT.SetRange("Line Type", DistributionLinePurchase_LT."Line Type"::Size);
        if DistributionLinePurchaseSize_LT.FindSet(false) then
            repeat
                DistributionLinePurchaseSize_LRR.GetTable(DistributionLinePurchaseSize_LT);

                DistributionLinePurchase_LT.Reset();
                DistributionLinePurchase_LT.SetRange("Allocation Type", DistributionHeaderPurchase_PT."Allocation Type");
                DistributionLinePurchase_LT.SetRange("Distribution No.", DistributionHeaderPurchase_PT."No.");
                DistributionLinePurchase_LT.SetFilter("Line Type", '%1|%2|%3', DistributionLinePurchase_LT."Line Type"::Branch,
                                                                            DistributionLinePurchase_LT."Line Type"::Hold,
                                                                            DistributionLinePurchase_LT."Line Type"::Rest);
                DistributionLinePurchase_LT.SetRange("Attached to", DistributionLinePurchaseSize_LT."Attached to");
                if DistributionLinePurchase_LT.FindSet(false) then
                    repeat
                        DistributionLinePurchase_LRR.GetTable(DistributionLinePurchase_LT);
                        for i_L := DistributionLinePurchaseSize_LT.FieldNo("Field 1") to DistributionLinePurchaseSize_LT.FieldNo("Field 30") do begin
                            Size_L := Format(DistributionLinePurchaseSize_LRR.Field(i_L));
                            if Size_L <> '' then
                                CreateDistributionEntry(DistributionLinePurchase_LT, DistributionHeaderPurchase_PT, Format(DistributionLinePurchase_LRR.Field(i_L)), Size_L, DistributionEntryNo_L)
                            else
                                i_L := DistributionLinePurchaseSize_LT.FieldNo("Field 30");
                        end;
                    until DistributionLinePurchase_LT.Next() = 0;
            until DistributionLinePurchaseSize_LT.Next() = 0;
    end;

    procedure CreateDistributionEntry(DistributionLinePurchase_PT: Record "BET FN Distribution Line Purch"; DistributionHeaderPurchase_PT: Record "BET FN Distribution Hdr Purch"; QtyToDistribute_P: Code[10]; SizeToDistribute_P: Code[10]; var DistributionEntryNo_P: Integer)
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        DistributionEntry_LT: Record "BET FN Distribution Entry";
        ItemVariant_LT: Record "Item Variant";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        InititalDistribution_L: Boolean;
        Qty_L: Decimal;
    begin
        //BEDAV DAN #786 14.12.16 Erstelle Verteilerposten
        if not Evaluate(Qty_L, QtyToDistribute_P) then
            Qty_L := 0;

        if (Qty_L > 0) and
           (SizeToDistribute_P <> '')
        then begin
            if DistributionEntryNo_P = 0 then begin
                DistributionEntry_LT.Reset();
                if DistributionEntry_LT.FindLast() then
                    DistributionEntryNo_P := DistributionEntry_LT."Entry No.";
            end;
            DistributionEntryNo_P += 1;

            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", DistributionLinePurchase_PT."Item No.");
            ItemVariant_LT.SetRange("BET FN Size Run", DistributionLinePurchase_PT."Size Run");
            ItemVariant_LT.SetRange("BET FN Size", SizeToDistribute_P);
            ItemVariant_LT.SetRange("BET FN Colour", DistributionLinePurchase_PT.Colour);
            ItemVariant_LT.FindFirst();

            //Initialverteilung
            DistributionEntry_LT.Reset();
            DistributionEntry_LT.SetCurrentKey("Item No.", "Variant Code", "Distribution No.");
            DistributionEntry_LT.SetRange("Item No.", DistributionLinePurchase_PT."Item No.");
            DistributionEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            DistributionEntry_LT.SetFilter("Distribution No.", '<>%1', DistributionLinePurchase_PT."Distribution No.");
            InititalDistribution_L := DistributionEntry_LT.IsEmpty();

            DistributionEntry_LT.Reset();
            DistributionEntry_LT.Init();
            DistributionEntry_LT."Entry No." := DistributionEntryNo_P;
            DistributionEntry_LT."Allocation Type" := DistributionLinePurchase_PT."Allocation Type";
            DistributionEntry_LT."Distribution No." := DistributionLinePurchase_PT."Distribution No.";
            DistributionEntry_LT."Distribution Line Type" := DistributionLinePurchase_PT."Line Type";
            DistributionEntry_LT."Distribution Line No." := DistributionLinePurchase_PT."Line No.";
            if DistributionLinePurchase_PT."Line Type" = DistributionLinePurchase_PT."Line Type"::Branch then
                DistributionEntry_LT."Location Code" := DistributionLinePurchase_PT."Location Code"
            else
                DistributionEntry_LT."Location Code" := DistributionLinePurchase_PT."Distribute from Location Code";
            DistributionEntry_LT."Distribute from Location Code" := DistributionLinePurchase_PT."Distribute from Location Code";
            DistributionEntry_LT."Item No." := DistributionLinePurchase_PT."Item No.";
            DistributionEntry_LT."Variant Code" := ItemVariant_LT.Code;
            DistributionEntry_LT.Colour := ItemVariant_LT."BET FN Colour";
            DistributionEntry_LT."Size Run" := ItemVariant_LT."BET FN Size Run";
            DistributionEntry_LT.Size := ItemVariant_LT."BET FN Size";
            DistributionEntry_LT.Quantity := Qty_L;

            DistributionEntry_LT.Ranking := DistributionLinePurchase_PT.Ranking;
            DistributionEntry_LT."Ranking %" := DistributionLinePurchase_PT."Ranking %";
            DistributionEntry_LT."Packing Units" := DistributionLinePurchase_PT."Packing Units";
            DistributionEntry_LT."Qty. (Distributed)" := DistributionLinePurchase_PT."Qty. (Distributed)";
            DistributionEntry_LT."Direct Shipment" := DistributionLinePurchase_PT."Direct Shipment";
            DistributionEntry_LT."Purchase Order Created" := DistributionLinePurchase_PT."Purchase Order Created";
            DistributionEntry_LT."Transfer Order Created" := DistributionLinePurchase_PT."Transfer Order Created";
            DistributionEntry_LT."Document No." := DistributionLinePurchase_PT."Document No.";
            DistributionEntry_LT.Stored := DistributionLinePurchase_PT.Stored;
            DistributionEntry_LT."Shop Class Code" := DistributionLinePurchase_PT."Shop Class Code";
            DistributionEntry_LT.Category := DistributionLinePurchase_PT.Category;
            DistributionEntry_LT."Initial Distribution" := InititalDistribution_L;

            case DistributionHeaderPurchase_PT."Allocation Type" of
                DistributionHeaderPurchase_PT."Allocation Type"::Purchase:
                    if PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, DistributionHeaderPurchase_PT."Source Document No.") then begin
                        DistributionEntry_LT."Source Type" := Database::"Purchase Line";
                        DistributionEntry_LT."Source Subtype" := PurchaseHeader_LT."Document Type";
                        DistributionEntry_LT."Source No." := PurchaseHeader_LT."No.";
                        DistributionEntry_LT."Origin Order No." := PurchaseHeader_LT."No.";

                        PurchaseLine_LT.Reset();
                        PurchaseLine_LT.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %");
                        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
                        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
                        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                        PurchaseLine_LT.SetRange("No.", DistributionEntry_LT."Item No.");
                        PurchaseLine_LT.SetRange("Variant Code", DistributionEntry_LT."Variant Code");
                        PurchaseLine_LT.FindFirst();

                        DistributionEntry_LT."Gross Sales Price (LCY)" := PurchaseLine_LT."BET FN Gross Sales Price LCY";
                        DistributionEntry_LT."Expected Receipt Date" := PurchaseLine_LT."Expected Receipt Date";
                        DistributionEntry_LT."Unit Cost (LCY)" := PurchaseLine_LT."Unit Cost (LCY)";
                    end;
                DistributionHeaderPurchase_PT."Allocation Type"::Receipt:
                    begin
                        WarehouseReceiptLine_LT.Reset();
                        WarehouseReceiptLine_LT.SetCurrentKey("No.", "Item No.");
                        WarehouseReceiptLine_LT.SetRange("No.", DistributionHeaderPurchase_PT."Source Document No.");
                        WarehouseReceiptLine_LT.SetRange("Item No.", DistributionEntry_LT."Item No.");
                        WarehouseReceiptLine_LT.SetRange("Variant Code", DistributionEntry_LT."Variant Code");
                        if WarehouseReceiptLine_LT.FindFirst() then begin
                            DistributionEntry_LT."Source Type" := Database::"Warehouse Receipt Line";
                            DistributionEntry_LT."Source No." := WarehouseReceiptLine_LT."No.";
                            DistributionEntry_LT."Origin Order No." := WarehouseReceiptLine_LT."BET FN Order No";

                            case WarehouseReceiptLine_LT."Source Type" of
                                Database::"Purchase Line":
                                    begin
                                        PurchaseLine_LT.Get(WarehouseReceiptLine_LT."Source Subtype", WarehouseReceiptLine_LT."Source No.", WarehouseReceiptLine_LT."Source Line No.");
                                        DistributionEntry_LT."Gross Sales Price (LCY)" := PurchaseLine_LT."BET FN Gross Sales Price LCY";
                                        DistributionEntry_LT."Unit Cost (LCY)" := PurchaseLine_LT."Unit Cost (LCY)";
                                        DistributionEntry_LT."Expected Receipt Date" := PurchaseLine_LT."Expected Receipt Date";
                                    end;
                                Database::"BET FN Advice Line":
                                    if AdviceLine_LT.Get(WarehouseReceiptLine_LT."Source No.",
                                                          WarehouseReceiptLine_LT."Source Line No.")
                                    then begin
                                        PurchaseLine_LT.Get(PurchaseLine_LT."Document Type"::Order, AdviceLine_LT."Source No.", AdviceLine_LT."Source Line No.");
                                        DistributionEntry_LT."Gross Sales Price (LCY)" := PurchaseLine_LT."BET FN Gross Sales Price LCY";
                                        DistributionEntry_LT."Unit Cost (LCY)" := PurchaseLine_LT."Unit Cost (LCY)";
                                        DistributionEntry_LT."Expected Receipt Date" := PurchaseLine_LT."Expected Receipt Date";
                                    end;
                            end;
                        end;
                    end;
            end;

            DistributionEntry_LT."Registering Date" := WorkDate();
            DistributionEntry_LT."Registering Time" := Time();
            DistributionEntry_LT.Insert();
        end;
    end;

    procedure CreateICSalesOrder(var DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    var
        BranchDistributionLine_LT: Record "BET FN Distribution Line Purch";
        SizeDistributionLine_LT: Record "BET FN Distribution Line Purch";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        BranchRecordRef_LRR: RecordRef;
        SizeRecordRef_LRR: RecordRef;
        BranchFieldRef_LFR: FieldRef;
        SizeFieldRef_LFR: FieldRef;
        Isempty_L: Boolean;
        Size_L: Code[10];
        Qty_L: Decimal;
        i: Integer;
        LineNo_L: Integer;
        CreateICSalesOrdersQst: Label 'Create IC-sales orders for distribution header %1?', Comment = '%1';
        QtyTxt_L: Text[30];
    begin
        // BEDAV MTH 01.07.15 neu erstellt

        DistributionHeader_PT.TestField(Stored, false);

        if not ConfirmManagement.GetResponse(StrSubstNo(CreateICSalesOrdersQst, DistributionHeader_PT."No."), true) then
            exit;

        BranchDistributionLine_LT.Reset();
        BranchDistributionLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        BranchDistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        BranchDistributionLine_LT.SetRange("Line Type", BranchDistributionLine_LT."Line Type"::Branch);
        BranchDistributionLine_LT.FindSet(true);
        repeat
            BranchRecordRef_LRR.GetTable(BranchDistributionLine_LT);

            Isempty_L := true;

            for i := 200 to 229 do begin
                Clear(Qty_L);
                Clear(QtyTxt_L);

                BranchFieldRef_LFR := BranchRecordRef_LRR.Field(i);
                QtyTxt_L := BranchFieldRef_LFR.Value();

                if Evaluate(Qty_L, QtyTxt_L) then
                    Isempty_L := Qty_L = 0;

                if not Isempty_L then
                    i := 229

            end;

            if not Isempty_L then begin

                SalesHeader_LT.Init();
                SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::Order;
                SalesHeader_LT."No." := '';
                SalesHeader_LT.Insert(true);

                // im Projekt zu klären - evtl. Standard erweitern
                // SalesHeader_LT.Validate("Sell-to Customer No.",);
                // SalesHeader_LT.Validate("Order Type (variable)",);

                // ...
                // evtl. andere IC-Felder
                // ...

                SalesHeader_LT.Validate("Location Code", DistributionHeader_PT."Distribute from Location Code");
                SalesHeader_LT.Validate("Shipment Date", WorkDate());
                SalesHeader_LT.Modify();

                LineNo_L := 0;

                SizeDistributionLine_LT.Reset();
                SizeDistributionLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                SizeDistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                SizeDistributionLine_LT.SetRange("Line Type", SizeDistributionLine_LT."Line Type"::Size);
                SizeDistributionLine_LT.SetRange("Attached to", BranchDistributionLine_LT."Attached to");
                SizeDistributionLine_LT.Find('-');

                SizeRecordRef_LRR.GetTable(SizeDistributionLine_LT);

                for i := 200 to 229 do begin
                    Clear(Size_L);
                    Clear(Qty_L);
                    Clear(QtyTxt_L);

                    BranchFieldRef_LFR := BranchRecordRef_LRR.Field(i);
                    QtyTxt_L := BranchFieldRef_LFR.Value();

                    SizeFieldRef_LFR := SizeRecordRef_LRR.Field(i);
                    Size_L := SizeFieldRef_LFR.Value();

                    if Evaluate(Qty_L, QtyTxt_L) and
                      (Qty_L <> 0) and
                      (Size_L <> '')
                    then begin

                        LineNo_L := LineNo_L + 10000;

                        SalesLine_LT.Init();
                        SalesLine_LT."Document Type" := SalesHeader_LT."Document Type";
                        SalesLine_LT."Document No." := SalesHeader_LT."No.";
                        SalesLine_LT."Line No." := LineNo_L;

                        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.Validate("No.", BranchDistributionLine_LT."Item No.");
                        SalesLine_LT.Validate("BET FN Colour", BranchDistributionLine_LT.Colour);
                        SalesLine_LT.Validate("BET FN Size Run", BranchDistributionLine_LT."Size Run");
                        SalesLine_LT.Validate("BET FN Size", Size_L);
                        SalesLine_LT.Validate(Quantity, Qty_L);
                        SalesLine_LT.Insert(true);
                    end;
                end;
                BranchDistributionLine_LT.Stored := true;
                BranchDistributionLine_LT.Modify();
            end;

        until BranchDistributionLine_LT.Next() = 0;

        DistributionHeader_PT.Stored := true;
        DistributionHeader_PT.Modify();
    end;


    procedure CheckOpenItemDistribution(PurchHeader_PT: Record "Purchase Header")
    var
        DistributionHeaderPurchase_LT: Record "BET FN Distribution Hdr Purch";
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

    local procedure CreateOrderLines_OLD(DistribHeadPurch_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     LocatioN_LT: Record Location;
    //     BranchRankLine_LT: Record "Branch Ranking Lines";
    //     SizeRunsAssi_LT: Record "Size Runs Assigned";
    //     SizesAssi_LT: Record "Sizes Assigned";
    //     DistribLinePurch_LT: Record "Distribution Line Purchase";
    //     Item_LT: Record Item;
    //     DistribLinePurch2_LT: Record "Distribution Line Purchase";
    //     OrderLine_LT: Record "Purchase Line";
    //     OrderLine2_LT: Record "Purchase Line";
    //     k_L: Integer;
    begin
        Error('Altfunktion zur Archivierung');

        /*
        DistributionHeader_PT.TestField(Stored,false);
        DistribLinePurch_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
        DistribLinePurch_LT.DeleteAll();
        Clear(BelongsTo_L);
        Clear(LineNo_L);
        OrderLine2_LT.SetCurrentKey("Document Type","Document No.",Type,"No.");
        OrderLine2_LT.SetRange("Document Type",OrderLine_LT."Document Type"::Order);
        OrderLine2_LT.SetRange("Document No.",DistributionHeader_PT."Source Document No.");
        OrderLine2_LT.SetRange(Type,OrderLine_LT.Type::Item);
        OrderLine2_LT.SetRange("No.",DistributionHeader_PT."Item No.");
        if OrderLine2_LT.Find('-') then repeat
          if not SizeRunsAssi_LT.Get(OrderLine2_LT."Size Run",OrderLine2_LT."No.") then begin
            SizeRunsAssi_LT."Size Run" := OrderLine2_LT."Size Run";
            SizeRunsAssi_LT."Item No." := OrderLine2_LT."No.";
            SizeRunsAssi_LT.Insert();
          end;
        until OrderLine2_LT.Next() = 0;
        RR1_GTR.Open(Database::"Distribution Line Purchase");
        RR2_GTR.Open(Database::"Distribution Line Purchase");
         Field_GT.Reset();
        Field_GT.SetRange(TableNo,Database::"Distribution Line Purchase");
        OrderLine2_LT.Reset();
        if (DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Purchase) AND
          (DistributionHeader_PT."Item No." <> '')
        then begin
          Item_LT.Get(DistributionHeader_PT."Item No.");
          SizeRunsAssi_LT.SetRange("Item No.",DistributionHeader_PT."Item No.");
          if DistributionHeader_PT."Size Run" <> '' then
            SizeRunsAssi_LT.SetRange("Size Run",DistributionHeader_PT."Size Run")
          else
            SizeRunsAssi_LT.SetFilter("Size Run",'<>%1','');
          if SizeRunsAssi_LT.Find('-') then repeat   // Größengangschleife
            BelongsTo_L += 1;
            LineNo_L += 100;
            OrderLine2_LT.SetCurrentKey("Document Type","Document No.",Type,"No.");
            OrderLine2_LT.SetRange("Document Type",OrderLine_LT."Document Type"::Order);
            OrderLine2_LT.SetRange("Document No.",DistributionHeader_PT."Source Document No.");
            OrderLine2_LT.SetRange(Type,OrderLine_LT.Type::Item);
            OrderLine2_LT.SetRange("No.",DistributionHeader_PT."Item No.");
            OrderLine2_LT.SetRange("Location Code",DistributionHeader_PT."Distribute from Location Code");
            OrderLine2_LT.SetRange(Colour,DistributionHeader_PT.Colour);
            OrderLine2_LT.SetRange("Size Run",SizeRunsAssi_LT."Size Run");
            if OrderLine2_LT.Find('-') then repeat
              if SizesAssi_LT.Get(OrderLine2_LT."Size Run",OrderLine2_LT.Size) then
                SizesAssi_LT.MARK(true);
            until OrderLine2_LT.Next() = 0;
            SizesAssi_LT.MarkedOnly(true);
            SizesAssi_LT.SetCurrentKey("Size Run",Sequence);
            SizesAssi_LT.SetRange("Size Run",SizeRunsAssi_LT."Size Run");
            if SizesAssi_LT.Find('-') then begin  // Größenschleife
              LineNo_L += 100;
              DistribLinePurch_LT.Init();
              DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
              DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
              DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Size;
              DistribLinePurch_LT."Line No." := LineNo_L;
              DistribLinePurch_LT."Attached to" := BelongsTo_L;
              DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
              DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
              DistribLinePurch_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
              DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
              DistribLinePurch_LT.Sorting := - DistribLinePurch_LT."Line No.";
              DistribLinePurch_LT.Insert();
              RR1_GTR.GetTable(DistribLinePurch_LT);
              Field_GT.SetRange("No.",200,299);
              Field_GT.Find('-');
              repeat
                FR1_G := RR1_GTR.Field(Field_GT."No.");
                FR1_G.Value(SizesAssi_LT.Size);
              until (SizesAssi_LT.Next() = 0) OR
                    (Field_GT.Next() = 0);
              RR1_GTR.Modify();
              SizesAssi_LT.ClearMarks();
        
              // Bestandzeile
              Item_LT.Reset();
              Item_LT.Get(DistributionHeader_PT."Item No.");
        
              // Bestand eintragen
              LineNo_L += 100;
              DistribLinePurch2_LT.Init();
              DistribLinePurch2_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistribLinePurch2_LT."Distribution No." := DistributionHeader_PT."No.";
              DistribLinePurch2_LT."Line Type" := DistribLinePurch_LT."Line Type"::Inventory;
              DistribLinePurch2_LT."Item No." := DistributionHeader_PT."Item No.";
              DistribLinePurch2_LT."Line No." := LineNo_L;
              DistribLinePurch2_LT."Attached to" := BelongsTo_L;
              DistribLinePurch2_LT.Colour := DistributionHeader_PT.Colour;
              DistribLinePurch2_LT."Size Run" := SizeRunsAssi_LT."Size Run";
              DistribLinePurch2_LT.Sorting := - DistribLinePurch_LT."Line No.";
              DistribLinePurch2_LT.Insert();
              OrderLine_LT.SetCurrentKey("Document Type","Document No.",Type,"No.");
              OrderLine_LT.SetRange("Document Type",OrderLine_LT."Document Type"::Order);
              OrderLine_LT.SetRange("Document No.",DistributionHeader_PT."Source Document No.");
              OrderLine_LT.SetRange(Type,OrderLine_LT.Type::Item);
              OrderLine_LT.SetRange("No.",DistributionHeader_PT."Item No.");
              OrderLine_LT.SetRange("Location Code",DistributionHeader_PT."Distribute from Location Code");
              OrderLine_LT.SetRange(Colour,DistributionHeader_PT.Colour);
              OrderLine_LT.SetRange("Size Run",SizeRunsAssi_LT."Size Run");
              RR2_GTR.GetTable(DistribLinePurch2_LT);
              if Field_GT.Find('-') then repeat
                FR1_G := RR1_GTR.Field(Field_GT."No.");
                Temp1_G := FR1_G.Value();
                OrderLine_LT.SetRange(Size,Temp1_L);
                if OrderLine_LT.Find('-') then begin
                  FR2_G := RR2_GTR.Field(Field_GT."No.");
                  OrderLine_LT.CalcSums(Quantity);
                  if OrderLine_LT.Quantity <> 0 then
                    FR2_G.Value(Format(OrderLine_LT.Quantity));
                end;
              until Field_GT.Next() = 0;
              RR2_GTR.Modify();
        
              // Verteilenzeile
              LineNo_L += 100;
              DistribLinePurch_LT.Init();
              DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
              DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Distribute;
              DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
              DistribLinePurch_LT."Line No." := LineNo_L;
              DistribLinePurch_LT."Attached to" := BelongsTo_L;
              DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
              DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
              DistribLinePurch_LT.Sorting := - DistribLinePurch_LT."Line No.";
              DistribLinePurch_LT.Insert();
        
              // Lotzeile
              if DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::"Packing Unit" then begin
                LineNo_L += 100;
                DistribLinePurch_LT.Init();
                DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
                DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Lot;
                DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
                DistribLinePurch_LT."Line No." := LineNo_L;
                DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
                DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
                DistribLinePurch_LT."Attached to" := BelongsTo_L;
                DistribLinePurch_LT.Sorting := - DistribLinePurch_LT."Line No.";
                DistribLinePurch_LT.Insert();
              end;
        
              // Zurückhalten
              LineNo_L += 100;
              DistribLinePurch_LT.Init();
              DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
              DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Hold;
              DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
              DistribLinePurch_LT."Line No." :=LineNo_L;
              DistribLinePurch_LT."Attached to" :=BelongsTo_L;
              DistribLinePurch_LT.Colour:= DistributionHeader_PT.Colour;
              DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
              DistribLinePurch_LT.Sorting:= - DistribLinePurch_LT."Line No.";
              DistribLinePurch_LT.Insert();
        
              // Restmenge
              LineNo_L += 100;
              DistribLinePurch_LT.Init();
              DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
              DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Rest;
              DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
              DistribLinePurch_LT."Line No." := LineNo_L;
              DistribLinePurch_LT."Attached to" := BelongsTo_L;
              DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
              DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
              DistribLinePurch_LT.Sorting := - DistribLinePurch_LT."Line No.";
              DistribLinePurch_LT.Insert();
        
              // Mengenvorschlag
              if (DistributionHeader_PT."Qty. of Proposal Lines" > 0) AND
                (DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::Proposal)
              then
                for k_L := 1 to DistributionHeader_PT."Qty. of Proposal Lines" do begin
                  LineNo_L+=100;
                  DistribLinePurch_LT.Init();
                  DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                  DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
                  DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Proposal;
                  DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
                  DistribLinePurch_LT."Line No." := LineNo_L;
                  DistribLinePurch_LT."Attached to" := BelongsTo_L;
                  DistribLinePurch_LT."Qty. Proposal" := k_L;
                  DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
                  DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
                  DistribLinePurch_LT.Sorting := - DistribLinePurch_LT."Line No.";
                  DistribLinePurch_LT.Insert();
                end;
        
              // Filiale
              if DistributionHeader_PT."Purchasers Distribution Ranki." then begin
                BranchRankLine_LT.Reset();
                BranchRankLine_LT.SetCurrentKey(Sequence);
                BranchRankLine_LT.ASCENDING(false);
                BranchRankLine_LT.SetRange(Code,DistributionHeader_PT."Distribution Key");
                if BranchRankLine_LT.Find('-') then repeat
                  Location_GT.Reset();
                  Location_GT.SetRange(Location_GT.Active,true);
                  if not Location_GT.Get(BranchRankLine_LT."Location Code") then
                    Error(Text5079206_G,BranchRankLine_LT.Code,BranchRankLine_LT."Location Code")
                  else begin
                    LineNo_L += 100;
                    DistribLinePurch_LT.Init();
                    DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                    DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Branch;
                    DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
                    DistribLinePurch_LT."Line No." := LineNo_L;
                    DistribLinePurch_LT."Attached to" := BelongsTo_L;
                    DistribLinePurch_LT."Location Code" := BranchRankLine_LT."Location Code";
                    DistribLinePurch_LT.Ranking := BranchRankLine_LT.Ranking;
                    DistribLinePurch_LT.Category := BranchRankLine_LT.Category;
                    DistribLinePurch_LT."Direct Shipment" := BranchRankLine_LT."Direct Shipment";
                    DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
                    DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
                    DistribLinePurch_LT.Sorting := - DistribLinePurch_LT."Line No.";
                    DistribLinePurch_LT."Direct Shipment" := BranchRankLine_LT."Direct Shipment";
                    DistribLinePurch_LT.Insert();
                  end;
                until BranchRankLine_LT.Next() = 0;
              end else begin
                LocatioN_LT.Reset();
                LocatioN_LT.SetCurrentKey(Ranking,"Sequence for distribution");
                LocatioN_LT.SetRange(LocatioN_LT.Active,true);
                LocatioN_LT.ASCENDING(false);
                LocatioN_LT.SetFilter("Sequence for distribution",'>%1',0);
                LocatioN_LT.SetRange(LocatioN_LT.Type,LocatioN_LT.Type::Retail);
                if LocatioN_LT.Find('-') then repeat
                  LineNo_L += 100;
                  DistribLinePurch_LT.Init();
                  DistribLinePurch_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                  DistribLinePurch_LT."Distribution No." := DistributionHeader_PT."No.";
                  DistribLinePurch_LT."Line Type" := DistribLinePurch_LT."Line Type"::Branch;
                  DistribLinePurch_LT."Item No." := DistributionHeader_PT."Item No.";
                  DistribLinePurch_LT."Line No." := LineNo_L;
                  DistribLinePurch_LT."Attached to" := BelongsTo_L;
                  DistribLinePurch_LT."Location Code" := LocatioN_LT.Code;
                  DistribLinePurch_LT.Ranking := LocatioN_LT.Ranking;
                  DistribLinePurch_LT."Direct Shipment" := LocatioN_LT."Direct Shipment";
                  DistribLinePurch_LT.Colour := DistributionHeader_PT.Colour;
                  DistribLinePurch_LT."Size Run" := SizeRunsAssi_LT."Size Run";
                  DistribLinePurch_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                  DistribLinePurch_LT.Sorting := - DistribLinePurch_LT."Line No.";
                  DistribLinePurch_LT."Direct Shipment" := LocatioN_LT."Direct Shipment";
                  DistribLinePurch_LT.Insert();
                until LocatioN_LT.Next() = 0;
              end;
            end;
          until SizeRunsAssi_LT.Next() = 0;
        end;
        RR1_GTR.Close();
        RR2_GTR.Close();
        
        CalculateRankingPercent(DistributionHeader_PT);
        "CalculateDistribLine%"(DistributionHeader_PT);
        CalculateRest(DistributionHeader_PT);
        */

    end;

    local procedure CreateInventoryLine_OLD(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     SizeRunsAssi_LT: Record "Size Runs Assigned";
    //     SizesAssi_LT: Record "Sizes Assigned";
    //     DistributionLine_LT: Record "Distribution Line Purchase";
    //     Item2_LT: Record Item;
    //     BranchRankLine_LT: Record "Branch Ranking Lines";
    //     DistribLine2_LT: Record "Distribution Line Purchase";
    //     i_L: Integer;
    begin
        Error('Altfunktion zur Archivierung');

        /*
        
        DistributionLine_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
        DistributionLine_LT.DeleteAll();
        Clear(BelongsTo_L);
        Clear(LineNo_L);
        if (DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Inventory)
          and (DistributionHeader_PT."Item No." <> '')
        then begin
          Item2_LT.Get(DistributionHeader_PT."Item No.");
        
          SizeRunsAssi_LT.SetRange("Item No.",DistributionHeader_PT."Item No.");
          if DistributionHeader_PT."Size Run" <> '' then
            SizeRunsAssi_LT.SetRange("Size Run",DistributionHeader_PT."Size Run")
          else
            SizeRunsAssi_LT.SetFilter("Size Run",' <> %1','');
          if SizeRunsAssi_LT.Find('-') then begin
            repeat  // Size Run Loop
              BelongsTo_L += 1;
              LineNo_L += 100;
              SizesAssi_LT.SetCurrentKey("Size Run",Sequence);
              SizesAssi_LT.SetRange("Size Run",SizeRunsAssi_LT."Size Run");
              if SizesAssi_LT.Find('-') then begin   // Size Loop
                LineNo_L += 100;
                DistributionLine_LT.Init();
                DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Size;
                DistributionLine_LT."Line No." := LineNo_L;
                DistributionLine_LT."Attached to" := BelongsTo_L;
                DistributionLine_LT."Size Run" := SizeRunsAssi_LT."Size Run";
                DistributionLine_LT."Field 1" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 2" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 3" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 4" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 5" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 6" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 7" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 8" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 9" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 10" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 11" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 12" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 13" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 14" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 15" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 16" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 17" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 18" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 19" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 20" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 21" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 22" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 23" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 24" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 25" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 26" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 27" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 28" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 29" := SizesAssi_LT.Size;
                if SizesAssi_LT.Next() <> 0 then
                  DistributionLine_LT."Field 30" := SizesAssi_LT.Size;
        
                DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                DistributionLine_LT.Insert();
              end;
              Item2_LT.Reset();
              Item2_LT.Get(DistributionHeader_PT."Item No.");
              DistribLine2_LT.Reset();
              DistribLine2_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
              DistribLine2_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
              DistribLine2_LT.SetRange("Line Type",DistribLine2_LT."Line Type"::Size);
              DistribLine2_LT.SetRange("Attached to",BelongsTo_L);
              DistribLine2_LT.Find('-');
              LineNo_L += 100;
              DistributionLine_LT.Init();
              DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
              DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Inventory;
              DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
              DistributionLine_LT."Line No." := LineNo_L;
              DistributionLine_LT."Attached to" := BelongsTo_L;
              Item2_LT.SetRange("Size Run Filter",DistribLine2_LT."Size Run");
              Item2_LT.SetRange("Colour Filter",DistributionHeader_PT.Colour);
              Item2_LT.SetRange("Location Filter",DistributionHeader_PT."Distribute from Location Code");
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 1");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 1" := Format(Item2_LT.Inventory);
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 2");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 2" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 3");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 3" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 4");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 4" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 5");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 5" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 6");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 6" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 7");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 7" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 8");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 8" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 9");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 9" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 10");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 10" := Format(Item2_LT.Inventory);
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 11");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 11" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 12");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 12" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 13");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 13" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 14");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 14" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 15");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 15" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 16");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 16" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 17");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 17" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 18");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 18" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 19");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 19" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 20");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 20" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 21");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 21" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 22");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 22" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 23");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 23" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 24");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 24" := Format(Item2_LT.Inventory);
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 25");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 25" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 26");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 26" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 27");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 27" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 28");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 28" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 29");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 29" := Format(Item2_LT.Inventory);
        
              Item2_LT.SetRange("Sizes Filter",DistribLine2_LT."Field 30");
              Item2_LT.CalcFields(Inventory);
              if Item2_LT.Inventory <> 0 then
                DistributionLine_LT."Field 30" := Format(Item2_LT.Inventory);
              DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
              DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
              DistributionLine_LT.Insert();
              LineNo_L += 100;
              DistributionLine_LT.Init();
              DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
              DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Distribute;
              DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
              DistributionLine_LT."Line No." := LineNo_L;
              DistributionLine_LT."Attached to" := BelongsTo_L;
              DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
              DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
              DistributionLine_LT.Insert();
        
              if DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::"Packing Unit" then begin
                LineNo_L += 100;
                DistributionLine_LT.Init();
                DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Lot;
                DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                DistributionLine_LT."Line No." := LineNo_L;
                DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                DistributionLine_LT."Attached to" := BelongsTo_L;
                DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                DistributionLine_LT.Insert();
              end;
        
              LineNo_L += 100;
              DistributionLine_LT.Init();
              DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
              DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Hold;
              DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
              DistributionLine_LT."Line No." := LineNo_L;
              DistributionLine_LT."Attached to" := BelongsTo_L;
              DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
              DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
              DistributionLine_LT.Insert();
              LineNo_L += 100;
              DistributionLine_LT.Init();
              DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
              DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
              DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Rest;
              DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
              DistributionLine_LT."Line No." := LineNo_L;
              DistributionLine_LT."Attached to" := BelongsTo_L;
              DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
              DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
              DistributionLine_LT.Insert();
        
              if (DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::Proposal) AND
                 (DistributionHeader_PT."Qty. of Proposal Lines" > 0)
              then begin
                for i_L := 1 to DistributionHeader_PT."Qty. of Proposal Lines" do begin
                  LineNo_L += 100;
                  DistributionLine_LT.Init();
                  DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                  DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                  DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Proposal;
                  DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                  DistributionLine_LT."Line No." := LineNo_L;
                  DistributionLine_LT."Attached to" := BelongsTo_L;
                  DistributionLine_LT."Qty. Proposal" := i_L;
                  DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                  DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                  DistributionLine_LT.Insert();
                end;
              end;
        
              // Filiale
              if DistributionHeader_PT."Purchasers Distribution Ranki." then begin
                BranchRankLine_LT.Reset();
                BranchRankLine_LT.SetCurrentKey(Sequence);
                BranchRankLine_LT.SetRange(Code,DistributionHeader_PT."Distribution Key");
                BranchRankLine_LT.ASCENDING(false);
                if BranchRankLine_LT.Find('-') then repeat
                  Location_GT.Reset();
                  Location_GT.SetRange(Active,true);
                  if not Location_GT.Get(BranchRankLine_LT."Location Code") then
                    Error(Text5079206_G,BranchRankLine_LT.Code,BranchRankLine_LT."Location Code")
                  else begin
                    LineNo_L += 100;;
                    DistributionLine_LT.Init();
                    DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                    DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Branch;
                    DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                    DistributionLine_LT."Line No." := LineNo_L;
                    DistributionLine_LT."Attached to" := BelongsTo_L;
                    DistributionLine_LT."Location Code" := BranchRankLine_LT."Location Code";
                    DistributionLine_LT.Ranking := BranchRankLine_LT.Ranking;
                    DistributionLine_LT.Category := BranchRankLine_LT.Category;
                    DistributionLine_LT."Direct Shipment" := BranchRankLine_LT."Direct Shipment";
                    DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                    DistributionLine_LT."Size Run" := DistributionHeader_PT."Size Run";
                    DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                    DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                    DistributionLine_LT.Insert();
                  end;
                until BranchRankLine_LT.Next() = 0;
              end else begin
                Location_GT.Reset();
                Location_GT.SetCurrentKey(Ranking,Sequence);
                Location_GT.SetRange(Location_GT.Active,true);
                Location_GT.ASCENDING(false);
                Location_GT.SetFilter(Ranking,'>%1',0);
                if DistributionHeader_PT."Inventory Filter" <> '' then
                  Location_GT.SetFilter(Code,DistributionHeader_PT."Inventory Filter");
                if Location_GT.Find('-') then begin
        
                  LineNo_L += 100;   // Blank Line
                  DistributionLine_LT.Init();
                  DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                  DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                  DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::bla;
                  DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                  DistributionLine_LT."Line No." := LineNo_L;
                  DistributionLine_LT."Attached to" := BelongsTo_L;
                  DistributionLine_LT."Location Code" := '';
                  DistributionLine_LT.Ranking := 0;
                  DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                  DistributionLine_LT."Size Run" := DistributionHeader_PT."Size Run";
                  DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                  DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                  DistributionLine_LT.Insert();
                  repeat
                    LineNo_L += 100;
                    DistributionLine_LT.Init();
                    DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                    DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Branch;
                    DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                    DistributionLine_LT."Line No." := LineNo_L;
                    DistributionLine_LT."Attached to" := BelongsTo_L;
                    DistributionLine_LT."Location Code" := Location_GT.Code;
                    DistributionLine_LT.Ranking := Location_GT.Ranking;
                    DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                    DistributionLine_LT."Size Run" := DistributionHeader_PT."Size Run";
                    DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                    DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                    DistributionLine_LT.Insert();
                  until Location_GT.Next() = 0;
                end;
              end;
        
            until SizeRunsAssi_LT.Next() = 0;
          end;
        end;
        
        CalculateRankingPercent(DistributionHeader_PT);
        "CalculateDistribLine%"(DistributionHeader_PT);
        CalculateRest(DistributionHeader_PT);
        */

    end;

    local procedure CalculateRestLine_OLD(OldLine_PT: Record "BET FN Distribution Line Purch"; NewLine_PT: Record "BET FN Distribution Line Purch")
    // var
    //     DistribHead_LT: Record "Distribution Header Purchase";
    //     RestLine_LT: Record "Distribution Line Purchase";
    //     OldQuantity_L: Decimal;
    //     NewQuantity_L: Decimal;
    //     RestQuantity_L: Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        /*
        // Zurück schreiben in die OrderLine ("Minusmenge")
        DistribHead_LT.Get(OldLine_PT."Allocation Type",OldLine_PT."Distribution No.");
        
        RestLine_LT.Reset();
        RestLine_LT.SetRange("Allocation Type",NewLine_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.",NewLine_PT."Distribution No.");
        RestLine_LT.SetRange("Line Type",RestLine_LT."Line Type"::Rest);
        RestLine_LT.SetRange("Attached to",NewLine_PT."Attached to");
        if RestLine_LT.Find('-') then begin
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 1") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 1") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 1") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 1" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 2") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 2") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 2") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 2" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 3") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 3") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 3") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 3" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 4") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 4") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 4") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 4" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 5") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 5") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 5") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 5" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 6") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 6") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 6") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 6" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 7") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 7") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 7") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 7" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 8") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 8") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 8") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 8" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 9") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 9") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 9") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 9" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 10") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 10") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 10") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 10" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 11") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 11") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 11") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 11" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 12") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 12") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 12") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 12" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 13") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 13") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 13") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 13" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 14") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 14") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 14") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 14" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 15") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 15") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 15") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 15" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 16") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 16") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 16") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 16" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 17") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 17") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 17") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 17" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 18") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 18") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 18") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 18" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 19") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 19") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 19") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 19" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 20") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 20") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 20") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 20" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 21") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 21") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 21") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 21" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 22") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 22") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 22") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 22" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 23") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 23") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 23") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 23" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 24") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 24") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 24") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 24" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 25") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 25") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 25") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 25" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 26") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 26") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 26") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 26" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 27") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 27") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 27") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 27" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 28") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 28") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 28") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 28" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 29") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 29") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 29") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 29" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
          if not Evaluate(NewQuantity_L,NewLine_PT."Field 30") then
            NewQuantity_L := 0;
          if not Evaluate(OldQuantity_L,OldLine_PT."Field 30") then
            OldQuantity_L := 0;
          if not Evaluate(RestQuantity_L,RestLine_LT."Field 30") then
            RestQuantity_L := 0;
          if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
            if DistribHead_LT."Allocation Type" = DistribHead_LT."Allocation Type"::Inventory then
              Error(Text5079203_L)
            else
              RestLine_LT."Minus Qty." := true;
          RestLine_LT."Field 30" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        
        end;
        
        if RestLine_LT."Field 1" = '0' then
          Clear(RestLine_LT."Field 1");
        if RestLine_LT."Field 2" = '0' then
          Clear(RestLine_LT."Field 2");
        if RestLine_LT."Field 3" = '0' then
          Clear(RestLine_LT."Field 3");
        if RestLine_LT."Field 4" = '0' then
          Clear(RestLine_LT."Field 4");
        if RestLine_LT."Field 5" = '0' then
          Clear(RestLine_LT."Field 5");
        if RestLine_LT."Field 6" = '0' then
          Clear(RestLine_LT."Field 6");
        if RestLine_LT."Field 7" = '0' then
          Clear(RestLine_LT."Field 7");
        if RestLine_LT."Field 8" = '0' then
          Clear(RestLine_LT."Field 8");
        if RestLine_LT."Field 9" = '0' then
          Clear(RestLine_LT."Field 9");
        if RestLine_LT."Field 10" = '0' then
          Clear(RestLine_LT."Field 10");
        if RestLine_LT."Field 11" = '0' then
          Clear(RestLine_LT."Field 11");
        if RestLine_LT."Field 12" = '0' then
          Clear(RestLine_LT."Field 12");
        if RestLine_LT."Field 13" = '0' then
          Clear(RestLine_LT."Field 13");
        if RestLine_LT."Field 14" = '0' then
          Clear(RestLine_LT."Field 14");
        if RestLine_LT."Field 15" = '0' then
          Clear(RestLine_LT."Field 15");
        if RestLine_LT."Field 16" = '0' then
          Clear(RestLine_LT."Field 16");
        if RestLine_LT."Field 17" = '0' then
          Clear(RestLine_LT."Field 17");
        if RestLine_LT."Field 18" = '0' then
          Clear(RestLine_LT."Field 18");
        if RestLine_LT."Field 19" = '0' then
          Clear(RestLine_LT."Field 19");
        if RestLine_LT."Field 20" = '0' then
          Clear(RestLine_LT."Field 20");
        if RestLine_LT."Field 21" = '0' then
          Clear(RestLine_LT."Field 21");
        if RestLine_LT."Field 22" = '0' then
          Clear(RestLine_LT."Field 22");
        if RestLine_LT."Field 23" = '0' then
          Clear(RestLine_LT."Field 23");
        if RestLine_LT."Field 24" = '0' then
          Clear(RestLine_LT."Field 24");
        if RestLine_LT."Field 25" = '0' then
          Clear(RestLine_LT."Field 25");
        if RestLine_LT."Field 26" = '0' then
          Clear(RestLine_LT."Field 26");
        if RestLine_LT."Field 27" = '0' then
          Clear(RestLine_LT."Field 27");
        if RestLine_LT."Field 28" = '0' then
          Clear(RestLine_LT."Field 28");
        if RestLine_LT."Field 29" = '0' then
          Clear(RestLine_LT."Field 29");
        if RestLine_LT."Field 30" = '0' then
          Clear(RestLine_LT."Field 30");
        
        RestLine_LT."Packing Units" := RestLine_LT."Packing Units" + OldLine_PT."Packing Units" - NewLine_PT."Packing Units";
        
        RestLine_LT.Modify();
        
        */

    end;

    local procedure CalculateBranchLineLotQty_OLD(BranchLine_PT: Record "BET FN Distribution Line Purch"; ToChange_P: Boolean)
    // var
    //     LotLine_LT: Record "Distribution Line Purchase";
    //     LM_L: Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        /*
        LotLine_LT.Reset();
        LotLine_LT.SetRange("Allocation Type",BranchLine_PT."Allocation Type");
        LotLine_LT.SetRange("Distribution No.",BranchLine_PT."Distribution No.");
        LotLine_LT.SetRange("Line Type",LotLine_LT."Line Type"::Lot);
        LotLine_LT.SetRange("Attached to",BranchLine_PT."Attached to");
        if LotLine_LT.Find('-') then begin
          if Evaluate(LM_L,LotLine_LT."Field 1") then begin
            BranchLine_PT."Field 1" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 1" := '';
          if Evaluate(LM_L,LotLine_LT."Field 2") then begin
            BranchLine_PT."Field 2" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 2" := '';
          if Evaluate(LM_L,LotLine_LT."Field 3") then begin
            BranchLine_PT."Field 3" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 3" := '';
          if Evaluate(LM_L,LotLine_LT."Field 4") then begin
            BranchLine_PT."Field 4" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 4" := '';
          if Evaluate(LM_L,LotLine_LT."Field 5") then begin
            BranchLine_PT."Field 5" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 5" := '';
          if Evaluate(LM_L,LotLine_LT."Field 6") then begin
            BranchLine_PT."Field 6" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 6" := '';
          if Evaluate(LM_L,LotLine_LT."Field 7") then begin
            BranchLine_PT."Field 7" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 7" := '';
          if Evaluate(LM_L,LotLine_LT."Field 8") then begin
            BranchLine_PT."Field 8" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 8" := '';
          if Evaluate(LM_L,LotLine_LT."Field 9") then begin
            BranchLine_PT."Field 9" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 9" := '';
          if Evaluate(LM_L,LotLine_LT."Field 10") then begin
            BranchLine_PT."Field 10" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 10" := '';
          if Evaluate(LM_L,LotLine_LT."Field 11") then begin
            BranchLine_PT."Field 11" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 11" := '';
          if Evaluate(LM_L,LotLine_LT."Field 12") then begin
            BranchLine_PT."Field 12" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 12" := '';
          if Evaluate(LM_L,LotLine_LT."Field 13") then begin
            BranchLine_PT."Field 13" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 13" := '';
          if Evaluate(LM_L,LotLine_LT."Field 14") then begin
            BranchLine_PT."Field 14" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 14" := '';
          if Evaluate(LM_L,LotLine_LT."Field 15") then begin
            BranchLine_PT."Field 15" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 15" := '';
          if Evaluate(LM_L,LotLine_LT."Field 16") then begin
            BranchLine_PT."Field 16" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 16" := '';
          if Evaluate(LM_L,LotLine_LT."Field 17") then begin
            BranchLine_PT."Field 17" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 17" := '';
          if Evaluate(LM_L,LotLine_LT."Field 18") then begin
            BranchLine_PT."Field 18" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 18" := '';
          if Evaluate(LM_L,LotLine_LT."Field 19") then begin
            BranchLine_PT."Field 19" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 19" := '';
          if Evaluate(LM_L,LotLine_LT."Field 20") then begin
            BranchLine_PT."Field 20" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 20" := '';
          if Evaluate(LM_L,LotLine_LT."Field 21") then begin
            BranchLine_PT."Field 21" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 21" := '';
          if Evaluate(LM_L,LotLine_LT."Field 22") then begin
            BranchLine_PT."Field 22" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 22" := '';
          if Evaluate(LM_L,LotLine_LT."Field 23") then begin
            BranchLine_PT."Field 23" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 23" := '';
          if Evaluate(LM_L,LotLine_LT."Field 24") then begin
            BranchLine_PT."Field 24" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 24" := '';
          if Evaluate(LM_L,LotLine_LT."Field 25") then begin
            BranchLine_PT."Field 25" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 25" := '';
          if Evaluate(LM_L,LotLine_LT."Field 26") then begin
            BranchLine_PT."Field 26" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 26" := '';
          if Evaluate(LM_L,LotLine_LT."Field 27") then begin
            BranchLine_PT."Field 27" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 27" := '';
          if Evaluate(LM_L,LotLine_LT."Field 28") then begin
            BranchLine_PT."Field 28" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 28" := '';
          if Evaluate(LM_L,LotLine_LT."Field 29") then begin
            BranchLine_PT."Field 29" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 29" := '';
          if Evaluate(LM_L,LotLine_LT."Field 30") then begin
            BranchLine_PT."Field 30" := Format(LM_L * BranchLine_PT."Packing Units");
          end else
            BranchLine_PT."Field 30" := '';
        
          if BranchLine_PT."Field 1" = '0' then
            BranchLine_PT."Field 1" := '';
          if BranchLine_PT."Field 2" = '0' then
            BranchLine_PT."Field 2" := '';
          if BranchLine_PT."Field 3" = '0' then
            BranchLine_PT."Field 3" := '';
          if BranchLine_PT."Field 4" = '0' then
            BranchLine_PT."Field 4" := '';
          if BranchLine_PT."Field 5" = '0' then
            BranchLine_PT."Field 5" := '';
          if BranchLine_PT."Field 6" = '0' then
            BranchLine_PT."Field 6" := '';
          if BranchLine_PT."Field 7" = '0' then
            BranchLine_PT."Field 7" := '';
          if BranchLine_PT."Field 8" = '0' then
            BranchLine_PT."Field 8" := '';
          if BranchLine_PT."Field 9" = '0' then
            BranchLine_PT."Field 9" := '';
          if BranchLine_PT."Field 10" = '0' then
            BranchLine_PT."Field 10" := '';
          if BranchLine_PT."Field 11" = '0' then
            BranchLine_PT."Field 11" := '';
          if BranchLine_PT."Field 12" = '0' then
            BranchLine_PT."Field 12" := '';
          if BranchLine_PT."Field 13" = '0' then
            BranchLine_PT."Field 13" := '';
          if BranchLine_PT."Field 14" = '0' then
            BranchLine_PT."Field 14" := '';
          if BranchLine_PT."Field 15" = '0' then
            BranchLine_PT."Field 15" := '';
          if BranchLine_PT."Field 16" = '0' then
            BranchLine_PT."Field 16" := '';
          if BranchLine_PT."Field 17" = '0' then
            BranchLine_PT."Field 17" := '';
          if BranchLine_PT."Field 18" = '0' then
            BranchLine_PT."Field 18" := '';
          if BranchLine_PT."Field 19" = '0' then
            BranchLine_PT."Field 19" := '';
          if BranchLine_PT."Field 20" = '0' then
            BranchLine_PT."Field 20" := '';
          if BranchLine_PT."Field 21" = '0' then
            BranchLine_PT."Field 21" := '';
          if BranchLine_PT."Field 22" = '0' then
            BranchLine_PT."Field 22" := '';
          if BranchLine_PT."Field 23" = '0' then
            BranchLine_PT."Field 23" := '';
          if BranchLine_PT."Field 24" = '0' then
            BranchLine_PT."Field 24" := '';
          if BranchLine_PT."Field 25" = '0' then
            BranchLine_PT."Field 25" := '';
          if BranchLine_PT."Field 26" = '0' then
            BranchLine_PT."Field 26" := '';
          if BranchLine_PT."Field 27" = '0' then
            BranchLine_PT."Field 27" := '';
          if BranchLine_PT."Field 28" = '0' then
            BranchLine_PT."Field 28" := '';
          if BranchLine_PT."Field 29" = '0' then
            BranchLine_PT."Field 29" := '';
          if BranchLine_PT."Field 30" = '0' then
            BranchLine_PT."Field 30" := '';
        
          if ToChange_P then
            BranchLine_PT.Modify();
        end;
        
        NewDistribLine_LT := BranchLine_PT;
        */

    end;

    local procedure "CalculateDistribLine%_OLD"(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     InventoryLine_LT: Record "Distribution Line Purchase";
    //     DistributedLine_LT: Record "Distribution Line Purchase";
    //     HoldLine_LT: Record "Distribution Line Purchase";
    //     b_L: Decimal;
    //     v_L: Decimal;
    //     z_L: Integer;
    begin
        Error('Altfunktion zur Archivierung');

        // if DistributionHeader_PT."Distribute %" <> 0 then begin
        //     InventoryLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        //     InventoryLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        //     InventoryLine_LT.SetRange("Line Type", InventoryLine_LT."Line Type"::Inventory);
        //     if InventoryLine_LT.Find('-') then begin
        //         repeat
        //             Clear(b_L);
        //             Clear(v_L);
        //             Clear(z_L);
        //             DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        //             DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        //             DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Distribute);
        //             DistributedLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
        //             DistributedLine_LT.Find('-');
        //             HoldLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        //             HoldLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        //             HoldLine_LT.SetRange("Line Type", HoldLine_LT."Line Type"::Hold);
        //             HoldLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
        //             HoldLine_LT.Find('-');
        //             if Evaluate(b_L, InventoryLine_LT."Field 1") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 1" := Format(v_L);
        //                 HoldLine_LT."Field 1" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 2") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 2" := Format(v_L);
        //                 HoldLine_LT."Field 2" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 3") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 3" := Format(v_L);
        //                 HoldLine_LT."Field 3" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 4") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 4" := Format(v_L);
        //                 HoldLine_LT."Field 4" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 5") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 5" := Format(v_L);
        //                 HoldLine_LT."Field 5" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 6") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 6" := Format(v_L);
        //                 HoldLine_LT."Field 6" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 7") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 7" := Format(v_L);
        //                 HoldLine_LT."Field 7" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 8") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 8" := Format(v_L);
        //                 HoldLine_LT."Field 8" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 9") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 9" := Format(v_L);
        //                 HoldLine_LT."Field 9" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 10") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 10" := Format(v_L);
        //                 HoldLine_LT."Field 10" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 11") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 11" := Format(v_L);
        //                 HoldLine_LT."Field 11" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 12") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 12" := Format(v_L);
        //                 HoldLine_LT."Field 12" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 13") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 13" := Format(v_L);
        //                 HoldLine_LT."Field 13" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 14") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 14" := Format(v_L);
        //                 HoldLine_LT."Field 14" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 15") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 15" := Format(v_L);
        //                 HoldLine_LT."Field 15" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 16") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 16" := Format(v_L);
        //                 HoldLine_LT."Field 16" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 17") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 17" := Format(v_L);
        //                 HoldLine_LT."Field 17" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 18") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 18" := Format(v_L);
        //                 HoldLine_LT."Field 18" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 19") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 19" := Format(v_L);
        //                 HoldLine_LT."Field 19" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 20") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 20" := Format(v_L);
        //                 HoldLine_LT."Field 20" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 21") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 21" := Format(v_L);
        //                 HoldLine_LT."Field 21" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 22") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 22" := Format(v_L);
        //                 HoldLine_LT."Field 22" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 23") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 23" := Format(v_L);
        //                 HoldLine_LT."Field 23" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 24") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 24" := Format(v_L);
        //                 HoldLine_LT."Field 24" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 25") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 25" := Format(v_L);
        //                 HoldLine_LT."Field 25" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 26") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 27" := Format(v_L);
        //                 HoldLine_LT."Field 27" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 28") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 28" := Format(v_L);
        //                 HoldLine_LT."Field 28" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 29") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 29" := Format(v_L);
        //                 HoldLine_LT."Field 29" := Format(z_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 30") then begin
        //                 v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 z_L := b_L - v_L;
        //                 DistributedLine_LT."Field 30" := Format(v_L);
        //                 HoldLine_LT."Field 30" := Format(z_L);
        //             end;
        //             DistributedLine_LT.Modify();
        //             HoldLine_LT.Modify();
        //         until InventoryLine_LT.Next() = 0;
        //     end;
        // end;
    end;

    local procedure CalculateLotQty_OLD(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     InventoryLine_LT: Record "Distribution Line Purchase";
    //     LotLine_LT: Record "Distribution Line Purchase";
    //     DistributedLine_LT: Record "Distribution Line Purchase";
    //     s_L: Decimal;
    //     s1_L: Decimal;
    //     b_L: Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        // InventoryLine_LT.Reset();
        // InventoryLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        // InventoryLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        // InventoryLine_LT.SetRange("Line Type", InventoryLine_LT."Line Type"::Inventory);
        // if InventoryLine_LT.Find('-') then
        //     repeat
        //         Clear(s_L);
        //         Clear(s1_L);
        //         Clear(b_L);

        //         LotLine_LT.Reset();
        //         LotLine_LT.SetRange("Allocation Type", InventoryLine_LT."Allocation Type");
        //         LotLine_LT.SetRange("Distribution No.", InventoryLine_LT."Distribution No.");
        //         LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Lot);
        //         LotLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
        //         if LotLine_LT.Find('-') then begin
        //             if Evaluate(b_L, InventoryLine_LT."Field 1") and Evaluate(s_L, LotLine_LT."Field 1") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 2") and Evaluate(s_L, LotLine_LT."Field 2") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 3") and Evaluate(s_L, LotLine_LT."Field 3") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 4") and Evaluate(s_L, LotLine_LT."Field 4") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 5") and Evaluate(s_L, LotLine_LT."Field 5") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 6") and Evaluate(s_L, LotLine_LT."Field 6") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 7") and Evaluate(s_L, LotLine_LT."Field 7") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 8") and Evaluate(s_L, LotLine_LT."Field 8") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 9") and Evaluate(s_L, LotLine_LT."Field 9") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 10") and Evaluate(s_L, LotLine_LT."Field 10") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 11") and Evaluate(s_L, LotLine_LT."Field 11") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 12") and Evaluate(s_L, LotLine_LT."Field 12") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 13") and Evaluate(s_L, LotLine_LT."Field 13") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 14") and Evaluate(s_L, LotLine_LT."Field 14") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 15") and Evaluate(s_L, LotLine_LT."Field 15") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 16") and Evaluate(s_L, LotLine_LT."Field 16") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 17") and Evaluate(s_L, LotLine_LT."Field 17") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 18") and Evaluate(s_L, LotLine_LT."Field 18") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 19") and Evaluate(s_L, LotLine_LT."Field 19") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 20") and Evaluate(s_L, LotLine_LT."Field 20") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 21") and Evaluate(s_L, LotLine_LT."Field 21") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 22") and Evaluate(s_L, LotLine_LT."Field 22") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 23") and Evaluate(s_L, LotLine_LT."Field 23") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 24") and Evaluate(s_L, LotLine_LT."Field 24") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 25") and Evaluate(s_L, LotLine_LT."Field 25") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 26") and Evaluate(s_L, LotLine_LT."Field 26") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 27") and Evaluate(s_L, LotLine_LT."Field 27") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 28") and Evaluate(s_L, LotLine_LT."Field 28") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 29") and Evaluate(s_L, LotLine_LT."Field 29") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;
        //             if Evaluate(b_L, InventoryLine_LT."Field 30") and Evaluate(s_L, LotLine_LT."Field 30") then begin
        //                 if s1_L = 0 then
        //                     s1_L := Round(b_L / s_L, 1, '<')
        //                 else
        //                     if Round(b_L / s_L, 1, '<') < s1_L then
        //                         s1_L := Round(b_L / s_L, 1, '<');
        //             end else begin
        //                 Clear(s_L);
        //                 Clear(b_L);
        //             end;

        //             if s1_L > 0 then begin

        //                 LotLine_LT."Packing Units" := s1_L;
        //                 LotLine_LT.Modify();

        //                 InventoryLine_LT."Packing Units" := s1_L;
        //                 InventoryLine_LT.Modify();

        //                 DistributedLine_LT.Reset();
        //                 DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        //                 DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        //                 DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Distribute);
        //                 DistributedLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
        //                 DistributedLine_LT.Find('-');
        //                 DistributedLine_LT."Packing Units" := Round(LotLine_LT."Packing Units" * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 DistributedLine_LT.Modify();

        //                 DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Rest);
        //                 DistributedLine_LT.Find('-');
        //                 DistributedLine_LT."Packing Units" := Round(LotLine_LT."Packing Units" * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
        //                 DistributedLine_LT.Modify();
        //             end;
        //         end;
        //     until InventoryLine_LT.Next() = 0;
    end;

    local procedure CalculateQtyProposal_OLD(DistributionLine_PT: Record "BET FN Distribution Line Purch")
    // var
    //     QtyPurposeLine_LT: Record "Distribution Line Purchase";
    //     SizeLine_LT: Record "Distribution Line Purchase";
    //     xLine_LT: Record "Distribution Line Purchase";
    //     MV_L: Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        /*
        if DistributionLine_PT."Numbers Of Qty. Proposal" < 0 then
          Error(Text5079204_L);
        
        xLine_LT := DistributionLine_PT;
        
        SizeLine_LT.Reset();
        SizeLine_LT.SetRange("Allocation Type",DistributionLine_PT."Allocation Type");
        SizeLine_LT.SetRange("Distribution No.",DistributionLine_PT."Distribution No.");
        SizeLine_LT.SetRange("Line Type",SizeLine_LT."Line Type"::Size);
        SizeLine_LT.SetRange("Attached to",DistributionLine_PT."Attached to");
        SizeLine_LT.Find('-');
        
        if DistributionLine_PT."Qty. Proposal" = 0 then
          QtyPurposeLine_LT.Init()
        else begin
          QtyPurposeLine_LT.Reset();
          QtyPurposeLine_LT.SetRange("Allocation Type",DistributionLine_PT."Allocation Type");
          QtyPurposeLine_LT.SetRange("Distribution No.",DistributionLine_PT."Distribution No.");
          QtyPurposeLine_LT.SetRange("Line Type",QtyPurposeLine_LT."Line Type"::Proposal);
          QtyPurposeLine_LT.SetRange("Attached to",DistributionLine_PT."Attached to");
          QtyPurposeLine_LT.SetRange("Qty. Proposal",DistributionLine_PT."Qty. Proposal");
          QtyPurposeLine_LT.Find('-');
        end;
        
        if (SizeLine_LT."Field 1" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 1")) then begin
          Evaluate(DistributionLine_PT."Field 1",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 1");
        
        if (SizeLine_LT."Field 2" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 2")) then begin
          Evaluate(DistributionLine_PT."Field 2",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 2");
        
        if (SizeLine_LT."Field 3" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 3")) then begin
          Evaluate(DistributionLine_PT."Field 3",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 3");
        
        if (SizeLine_LT."Field 4" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 4")) then begin
          Evaluate(DistributionLine_PT."Field 4",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 4");
        
        if (SizeLine_LT."Field 5" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 5")) then begin
          Evaluate(DistributionLine_PT."Field 5",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 5");
        
        if (SizeLine_LT."Field 6" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 6")) then begin
          Evaluate(DistributionLine_PT."Field 6",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 6");
        
        if (SizeLine_LT."Field 7" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 7")) then begin
          Evaluate(DistributionLine_PT."Field 7",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 7");
        
        if (SizeLine_LT."Field 8" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 8")) then begin
          Evaluate(DistributionLine_PT."Field 8",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 8");
        
        if (SizeLine_LT."Field 9" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 9")) then begin
          Evaluate(DistributionLine_PT."Field 9",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 9");
        
        if (SizeLine_LT."Field 10" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 10")) then begin
          Evaluate(DistributionLine_PT."Field 10",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 10");
        
        if (SizeLine_LT."Field 11" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 11")) then begin
          Evaluate(DistributionLine_PT."Field 11",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 11");
        
        if (SizeLine_LT."Field 12" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 12")) then begin
          Evaluate(DistributionLine_PT."Field 12",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 12");
        
        if (SizeLine_LT."Field 13" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 13")) then begin
          Evaluate(DistributionLine_PT."Field 13",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 13");
        
        if (SizeLine_LT."Field 14" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 14")) then begin
          Evaluate(DistributionLine_PT."Field 14",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 14");
        
        if (SizeLine_LT."Field 15" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 15")) then begin
          Evaluate(DistributionLine_PT."Field 15",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 15");
        
        if (SizeLine_LT."Field 16" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 16")) then begin
          Evaluate(DistributionLine_PT."Field 16",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 16");
        
        if (SizeLine_LT."Field 17" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 17")) then begin
          Evaluate(DistributionLine_PT."Field 17",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 17");
        
        if (SizeLine_LT."Field 18" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 18")) then begin
          Evaluate(DistributionLine_PT."Field 18",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 18");
        
        if (SizeLine_LT."Field 19" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 19")) then begin
          Evaluate(DistributionLine_PT."Field 19",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 19");
        
        if (SizeLine_LT."Field 20" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 20")) then begin
          Evaluate(DistributionLine_PT."Field 20",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 20");
        
        if (SizeLine_LT."Field 21" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 21")) then begin
          Evaluate(DistributionLine_PT."Field 21",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 21");
        
        if (SizeLine_LT."Field 22" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 22")) then begin
          Evaluate(DistributionLine_PT."Field 22",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 22");
        
        if (SizeLine_LT."Field 23" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 23")) then begin
          Evaluate(DistributionLine_PT."Field 23",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 23");
        
        if (SizeLine_LT."Field 24" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 24")) then begin
          Evaluate(DistributionLine_PT."Field 24",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 24");
        
        if (SizeLine_LT."Field 25" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 25")) then begin
          Evaluate(DistributionLine_PT."Field 25",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 25");
        
        if (SizeLine_LT."Field 26" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 26")) then begin
          Evaluate(DistributionLine_PT."Field 26",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 26");
        
        if (SizeLine_LT."Field 27" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 27")) then begin
          Evaluate(DistributionLine_PT."Field 27",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 27");
        
        if (SizeLine_LT."Field 28" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 28")) then begin
          Evaluate(DistributionLine_PT."Field 28",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 28");
        
        if (SizeLine_LT."Field 29" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 29")) then begin
          Evaluate(DistributionLine_PT."Field 29",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 29");
        
        if (SizeLine_LT."Field 30" <> '') and (Evaluate(MV_L,QtyPurposeLine_LT."Field 30")) then begin
          Evaluate(DistributionLine_PT."Field 30",Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"));
        end else
          Clear(DistributionLine_PT."Field 30");
        
        if DistributionLine_PT."Field 1" = '0' then
          DistributionLine_PT."Field 1" := '';
        if DistributionLine_PT."Field 2" = '0' then
          DistributionLine_PT."Field 2" := '';
        if DistributionLine_PT."Field 3" = '0' then
          DistributionLine_PT."Field 3" := '';
        if DistributionLine_PT."Field 4" = '0' then
          DistributionLine_PT."Field 4" := '';
        if DistributionLine_PT."Field 5" = '0' then
          DistributionLine_PT."Field 5" := '';
        if DistributionLine_PT."Field 6" = '0' then
          DistributionLine_PT."Field 6" := '';
        if DistributionLine_PT."Field 7" = '0' then
          DistributionLine_PT."Field 7" := '';
        if DistributionLine_PT."Field 8" = '0' then
          DistributionLine_PT."Field 8" := '';
        if DistributionLine_PT."Field 9" = '0' then
          DistributionLine_PT."Field 9" := '';
        if DistributionLine_PT."Field 10" = '0' then
          DistributionLine_PT."Field 10" := '';
        if DistributionLine_PT."Field 11" = '0' then
          DistributionLine_PT."Field 11" := '';
        if DistributionLine_PT."Field 12" = '0' then
          DistributionLine_PT."Field 12" := '';
        if DistributionLine_PT."Field 13" = '0' then
          DistributionLine_PT."Field 13" := '';
        if DistributionLine_PT."Field 14" = '0' then
          DistributionLine_PT."Field 14" := '';
        if DistributionLine_PT."Field 15" = '0' then
          DistributionLine_PT."Field 15" := '';
        if DistributionLine_PT."Field 16" = '0' then
          DistributionLine_PT."Field 16" := '';
        if DistributionLine_PT."Field 17" = '0' then
          DistributionLine_PT."Field 17" := '';
        if DistributionLine_PT."Field 18" = '0' then
          DistributionLine_PT."Field 18" := '';
        if DistributionLine_PT."Field 19" = '0' then
          DistributionLine_PT."Field 19" := '';
        if DistributionLine_PT."Field 20" = '0' then
          DistributionLine_PT."Field 20" := '';
        if DistributionLine_PT."Field 21" = '0' then
          DistributionLine_PT."Field 21" := '';
        if DistributionLine_PT."Field 22" = '0' then
          DistributionLine_PT."Field 22" := '';
        if DistributionLine_PT."Field 23" = '0' then
          DistributionLine_PT."Field 23" := '';
        if DistributionLine_PT."Field 24" = '0' then
          DistributionLine_PT."Field 24" := '';
        if DistributionLine_PT."Field 25" = '0' then
          DistributionLine_PT."Field 25" := '';
        if DistributionLine_PT."Field 26" = '0' then
          DistributionLine_PT."Field 26" := '';
        if DistributionLine_PT."Field 27" = '0' then
          DistributionLine_PT."Field 27" := '';
        if DistributionLine_PT."Field 28" = '0' then
          DistributionLine_PT."Field 28" := '';
        if DistributionLine_PT."Field 29" = '0' then
          DistributionLine_PT."Field 29" := '';
        if DistributionLine_PT."Field 30" = '0' then
          DistributionLine_PT."Field 30" := '';
        DistributionLine_PT.Modify();
        
        CalculateRestLine(xLine_LT,DistributionLine_PT);
        
        */

    end;

    local procedure Distribute1PieceByRanking_OLD(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     RestLine_LT: Record "Distribution Line Purchase";
    //     BranchLine_LT: Record "Distribution Line Purchase";
    //     RM_L: Decimal;
    //     FM_L: Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        // DistributionHeader_PT.TestField("Distribution Option", DistributionHeader_PT."Distribution Option"::Ranking);

        // RestLine_LT.Reset();
        // RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        // RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        // RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        // if RestLine_LT.Find('-') then begin
        //     repeat
        //         BranchLine_LT.Reset();
        //         BranchLine_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", Ranking, Sorting, "Attached to");
        //         BranchLine_LT.Ascending(false);
        //         BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        //         BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        //         BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
        //         BranchLine_LT.SetFilter(Ranking, ' <> %1', 0);
        //         BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
        //         if BranchLine_LT.Find('-') then begin
        //             repeat
        //                 if Evaluate(RM_L, RestLine_LT."Field 1") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 1") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 1" := Format(FM_L + 1);
        //                     RestLine_LT."Field 1" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 2") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 2") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 2" := Format(FM_L + 1);
        //                     RestLine_LT."Field 2" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 3") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 3") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 3" := Format(FM_L + 1);
        //                     RestLine_LT."Field 3" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 4") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 4") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 4" := Format(FM_L + 1);
        //                     RestLine_LT."Field 4" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 5") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 5") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 5" := Format(FM_L + 1);
        //                     RestLine_LT."Field 5" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 6") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 6") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 6" := Format(FM_L + 1);
        //                     RestLine_LT."Field 6" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 7") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 7") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 7" := Format(FM_L + 1);
        //                     RestLine_LT."Field 7" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 8") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 8") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 8" := Format(FM_L + 1);
        //                     RestLine_LT."Field 8" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 9") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 9") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 9" := Format(FM_L + 1);
        //                     RestLine_LT."Field 9" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 10") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 10") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 10" := Format(FM_L + 1);
        //                     RestLine_LT."Field 10" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 11") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 11") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 11" := Format(FM_L + 1);
        //                     RestLine_LT."Field 11" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 12") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 12") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 12" := Format(FM_L + 1);
        //                     RestLine_LT."Field 12" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 13") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 13") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 13" := Format(FM_L + 1);
        //                     RestLine_LT."Field 13" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 14") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 14") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 14" := Format(FM_L + 1);
        //                     RestLine_LT."Field 14" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 15") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 15") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 15" := Format(FM_L + 1);
        //                     RestLine_LT."Field 15" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 16") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 16") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 16" := Format(FM_L + 1);
        //                     RestLine_LT."Field 16" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 17") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 17") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 17" := Format(FM_L + 1);
        //                     RestLine_LT."Field 17" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 18") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 18") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 18" := Format(FM_L + 1);
        //                     RestLine_LT."Field 18" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 19") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 19") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 19" := Format(FM_L + 1);
        //                     RestLine_LT."Field 19" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 20") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 20") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 20" := Format(FM_L + 1);
        //                     RestLine_LT."Field 20" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 21") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 21") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 21" := Format(FM_L + 1);
        //                     RestLine_LT."Field 21" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 22") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 22") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 22" := Format(FM_L + 1);
        //                     RestLine_LT."Field 22" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 23") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 23") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 23" := Format(FM_L + 1);
        //                     RestLine_LT."Field 23" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 24") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 24") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 24" := Format(FM_L + 1);
        //                     RestLine_LT."Field 24" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 25") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 25") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 25" := Format(FM_L + 1);
        //                     RestLine_LT."Field 25" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 26") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 26") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 26" := Format(FM_L + 1);
        //                     RestLine_LT."Field 26" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 27") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 27") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 27" := Format(FM_L + 1);
        //                     RestLine_LT."Field 27" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 28") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 28") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 28" := Format(FM_L + 1);
        //                     RestLine_LT."Field 28" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 29") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 29") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 29" := Format(FM_L + 1);
        //                     RestLine_LT."Field 29" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //                 if Evaluate(RM_L, RestLine_LT."Field 30") and (RM_L > 0) then begin
        //                     if not Evaluate(FM_L, BranchLine_LT."Field 30") then
        //                         FM_L := 0;
        //                     BranchLine_LT."Field 30" := Format(FM_L + 1);
        //                     RestLine_LT."Field 30" := Format(RM_L - 1);
        //                 end;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //             until BranchLine_LT.Next() = 0;
        //         end;
        //     until RestLine_LT.Next() = 0;   // RestLine
        // end;
    end;

    local procedure CalculateRest_OLD(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     BranchLine_LT: Record "Distribution Line Purchase";
    //     RestLine_LT: Record "Distribution Line Purchase";
    //     InventorLine_LT: Record "Distribution Line Purchase";
    //     DistributedLine_LT: Record "Distribution Line Purchase";
    //     ToDistributeLine_LT: Record "Distribution Line Purchase";
    //     LotLine_LT: Record "Distribution Line Purchase";
    //     Summary_L: array[30] of Decimal;
    //     QtyInventory_L: Decimal;
    //     Qty_L: array[30] of Decimal;
    //     ZM_L: Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        /*
        RestLine_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type",RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then begin
          repeat
            Clear(Summary_L);
            Clear(Qty_L);
            Clear(QtyInventory_L);
            InventorLine_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
            InventorLine_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
            InventorLine_LT.SetRange("Line Type",InventorLine_LT."Line Type"::Inventory);
            InventorLine_LT.SetRange("Attached to",RestLine_LT."Attached to");
            InventorLine_LT.Find('-');
            DistributedLine_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
            DistributedLine_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
            DistributedLine_LT.SetRange("Line Type",DistributedLine_LT."Line Type"::Hold);
            DistributedLine_LT.SetRange("Attached to",RestLine_LT."Attached to");
            DistributedLine_LT.Find('-');
            LotLine_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
            LotLine_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
            LotLine_LT.SetRange("Line Type",InventorLine_LT."Line Type"::Lot);
            LotLine_LT.SetRange("Attached to",RestLine_LT."Attached to");
            if LotLine_LT.Find('-') then begin
              ToDistributeLine_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
              ToDistributeLine_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
              ToDistributeLine_LT.SetRange("Line Type",DistributedLine_LT."Line Type"::Distribute);
              ToDistributeLine_LT.SetRange("Attached to",RestLine_LT."Attached to");
              ToDistributeLine_LT.Find('-');
              DistributedLine_LT."Packing Units" := LotLine_LT."Packing Units"-ToDistributeLine_LT."Packing Units";
              DistributedLine_LT.Modify();
              RestLine_LT."Packing Units" := LotLine_LT."Packing Units"-DistributedLine_LT."Packing Units";
            end;
            BranchLine_LT.SetRange("Allocation Type",DistributionHeader_PT."Allocation Type");
            BranchLine_LT.SetRange("Distribution No.",DistributionHeader_PT."No.");
            BranchLine_LT.SetRange("Line Type",BranchLine_LT."Line Type"::Branch);
            BranchLine_LT.SetRange("Attached to",RestLine_LT."Attached to");
            if BranchLine_LT.Find('-') then begin
              repeat
                RestLine_LT."Packing Units" := RestLine_LT."Packing Units" - BranchLine_LT."Packing Units";
                if Evaluate(Qty_L[1],BranchLine_LT."Field 1") then
                  Summary_L[1] += Qty_L[1];
                if Evaluate(Qty_L[2],BranchLine_LT."Field 2") then
                  Summary_L[2] += Qty_L[2];
                if Evaluate(Qty_L[3],BranchLine_LT."Field 3") then
                  Summary_L[3] += Qty_L[3];
                if Evaluate(Qty_L[4],BranchLine_LT."Field 4") then
                  Summary_L[4] += Qty_L[4];
                if Evaluate(Qty_L[5],BranchLine_LT."Field 5") then
                  Summary_L[5] += Qty_L[5];
                if Evaluate(Qty_L[6],BranchLine_LT."Field 6") then
                  Summary_L[6] += Qty_L[6];
                if Evaluate(Qty_L[7],BranchLine_LT."Field 7") then
                  Summary_L[7] += Qty_L[7];
                if Evaluate(Qty_L[8],BranchLine_LT."Field 8") then
                  Summary_L[8] += Qty_L[8];
                if Evaluate(Qty_L[9],BranchLine_LT."Field 9") then
                  Summary_L[9] += Qty_L[9];
                if Evaluate(Qty_L[10],BranchLine_LT."Field 10") then
                  Summary_L[10] += Qty_L[10];
                if Evaluate(Qty_L[11],BranchLine_LT."Field 11") then
                  Summary_L[11] += Qty_L[11];
                if Evaluate(Qty_L[12],BranchLine_LT."Field 12") then
                  Summary_L[12] += Qty_L[12];
                if Evaluate(Qty_L[13],BranchLine_LT."Field 13") then
                  Summary_L[13] += Qty_L[13];
                if Evaluate(Qty_L[14],BranchLine_LT."Field 14") then
                  Summary_L[14] += Qty_L[14];
                if Evaluate(Qty_L[15],BranchLine_LT."Field 15") then
                  Summary_L[15] += Qty_L[15];
                if Evaluate(Qty_L[16],BranchLine_LT."Field 16") then
                  Summary_L[16] += Qty_L[16];
                if Evaluate(Qty_L[17],BranchLine_LT."Field 17") then
                  Summary_L[17] += Qty_L[17];
                if Evaluate(Qty_L[18],BranchLine_LT."Field 18") then
                  Summary_L[18] += Qty_L[18];
                if Evaluate(Qty_L[19],BranchLine_LT."Field 19") then
                  Summary_L[19] += Qty_L[19];
                if Evaluate(Qty_L[20],BranchLine_LT."Field 20") then
                  Summary_L[20] += Qty_L[20];
                if Evaluate(Qty_L[21],BranchLine_LT."Field 21") then
                  Summary_L[21] += Qty_L[21];
                if Evaluate(Qty_L[22],BranchLine_LT."Field 22") then
                  Summary_L[22] += Qty_L[22];
                if Evaluate(Qty_L[23],BranchLine_LT."Field 23") then
                  Summary_L[23] += Qty_L[23];
                if Evaluate(Qty_L[24],BranchLine_LT."Field 24") then
                  Summary_L[24] += Qty_L[24];
                if Evaluate(Qty_L[25],BranchLine_LT."Field 25") then
                  Summary_L[25] += Qty_L[25];
                if Evaluate(Qty_L[26],BranchLine_LT."Field 26") then
                  Summary_L[26] += Qty_L[26];
                if Evaluate(Qty_L[27],BranchLine_LT."Field 27") then
                  Summary_L[27] += Qty_L[27];
                if Evaluate(Qty_L[28],BranchLine_LT."Field 28") then
                  Summary_L[28] += Qty_L[28];
                if Evaluate(Qty_L[29],BranchLine_LT."Field 29") then
                  Summary_L[29] += Qty_L[29];
                if Evaluate(Qty_L[30],BranchLine_LT."Field 30") then
                  Summary_L[30] += Qty_L[30];
              until BranchLine_LT.Next() = 0;
        
              if Evaluate(QtyInventory_L,InventorLine_LT."Field 1") then begin
                if not Evaluate(ZM_L,DistributedLine_LT."Field 1") then
                  ZM_L := 0;
                if QtyInventory_L - ZM_L - Summary_L[1] >= 0 then
                  RestLine_LT."Field 1" := Format(QtyInventory_L - ZM_L - Summary_L[1])
                else
                  if QtyInventory_L >= 0 then
                    Error(Text5079200_G);
              end else
                Clear(RestLine_LT."Field 1");
        
              if  Evaluate(QtyInventory_L,InventorLine_LT."Field 2") then begin
                if not Evaluate(ZM_L,DistributedLine_LT."Field 2") then
                  ZM_L := 0;
                if QtyInventory_L - ZM_L - Summary_L[2] >= 0 then
                  RestLine_LT."Field 2" := Format(QtyInventory_L - ZM_L - Summary_L[2])
                else
                  if QtyInventory_L >= 0 then
                    Error(Text5079200_G);
              end else
                 Clear(RestLine_LT."Field 2");
        
              if Evaluate(QtyInventory_L,InventorLine_LT."Field 3") then begin
                if not Evaluate(ZM_L,DistributedLine_LT."Field 3") then
                  ZM_L := 0;
                if QtyInventory_L - ZM_L - Summary_L[3] >= 0 then
                  RestLine_LT."Field 3" := Format(QtyInventory_L - ZM_L - Summary_L[3])
                else
                  if QtyInventory_L >= 0 then
                    Error(Text5079200_G);
              end else
                Clear(RestLine_LT."Field 3");
        
              if Evaluate(QtyInventory_L,InventorLine_LT."Field 4") then begin
                if not Evaluate(ZM_L,DistributedLine_LT."Field 4") then
                  ZM_L := 0;
                if QtyInventory_L - ZM_L - Summary_L[4] >= 0 then
                  RestLine_LT."Field 4" := Format(QtyInventory_L - ZM_L - Summary_L[4])
                else
                  if QtyInventory_L >= 0 then
                    Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 4");
        
               if Evaluate(QtyInventory_L,InventorLine_LT."Field 5") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 5") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[5] >= 0 then
                   RestLine_LT."Field 5" := Format(QtyInventory_L - ZM_L - Summary_L[5])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 5");
        
               if Evaluate(QtyInventory_L,InventorLine_LT."Field 6") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 6") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[6] >= 0 then
                   RestLine_LT."Field 6" := Format(QtyInventory_L - ZM_L - Summary_L[6])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 6");
        
               if Evaluate(QtyInventory_L,InventorLine_LT."Field 7") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 7") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[7] >= 0 then
                   RestLine_LT."Field 7" := Format(QtyInventory_L - ZM_L - Summary_L[7])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 7");
        
               if Evaluate(QtyInventory_L,InventorLine_LT."Field 8") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 8") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[8] >= 0 then
                   RestLine_LT."Field 8" := Format(QtyInventory_L - ZM_L - Summary_L[8])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 8");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 9") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 9") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[9] >= 0 then
                   RestLine_LT."Field 9" := Format(QtyInventory_L - ZM_L - Summary_L[9])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 9");
        
               if Evaluate(QtyInventory_L,InventorLine_LT."Field 10") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 10") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[10] >= 0 then
                   RestLine_LT."Field 10" := Format(QtyInventory_L - ZM_L - Summary_L[10])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 10");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 11") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 11") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[11] >= 0 then
                   RestLine_LT."Field 11" := Format(QtyInventory_L - ZM_L - Summary_L[11])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 11");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 12") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 12") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[12] >= 0 then
                   RestLine_LT."Field 12" := Format(QtyInventory_L - ZM_L - Summary_L[12])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 12");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 13") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 13") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[13] >= 0 then
                   RestLine_LT."Field 13" := Format(QtyInventory_L - ZM_L - Summary_L[13])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 13");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 14") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 14") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[14] >= 0 then
                   RestLine_LT."Field 14" := Format(QtyInventory_L - ZM_L - Summary_L[14])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 14");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 15") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 15") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[15] >= 0 then
                   RestLine_LT."Field 15" := Format(QtyInventory_L - ZM_L - Summary_L[15])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 16");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 16") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 16") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[16] >= 0 then
                   RestLine_LT."Field 16" := Format(QtyInventory_L - ZM_L - Summary_L[16])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 16");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 17") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 17") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[17] >= 0 then
                   RestLine_LT."Field 17" := Format(QtyInventory_L - ZM_L - Summary_L[17])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 17");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 18") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 18") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[18] >= 0 then
                   RestLine_LT."Field 18" := Format(QtyInventory_L - ZM_L - Summary_L[18])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 18");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 19") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 19") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[19] >= 0 then
                   RestLine_LT."Field 19" := Format(QtyInventory_L - ZM_L - Summary_L[19])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 19");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 20") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 20") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[20] >= 0 then
                   RestLine_LT."Field 20" :=  Format(QtyInventory_L - ZM_L - Summary_L[20])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 20");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 21") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 21") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[21] >= 0 then
                   RestLine_LT."Field 21" := Format(QtyInventory_L - ZM_L - Summary_L[21])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 21");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 22") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 22") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[22] >= 0 then
                   RestLine_LT."Field 22" := Format(QtyInventory_L - ZM_L - Summary_L[22])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 22");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 23") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 23") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[23] >= 0 then
                   RestLine_LT."Field 23" := Format(QtyInventory_L - ZM_L - Summary_L[23])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 23");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 24") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 24") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[24] >= 0 then
                   RestLine_LT."Field 24" := Format(QtyInventory_L - ZM_L - Summary_L[24])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 24");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 25") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 25") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[25] >= 0 then
                   RestLine_LT."Field 25" := Format(QtyInventory_L - ZM_L - Summary_L[25])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 25");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 26") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 26") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[26] >= 0 then
                   RestLine_LT."Field 26" := Format(QtyInventory_L - ZM_L - Summary_L[26])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 26");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 27") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 27") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[27] >= 0 then
                   RestLine_LT."Field 27" := Format(QtyInventory_L - ZM_L - Summary_L[27])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 27");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 28") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 28") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[28] >= 0 then
                   RestLine_LT."Field 28" := Format(QtyInventory_L - ZM_L - Summary_L[28])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 28");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 29") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 29") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[29] >= 0 then
                   RestLine_LT."Field 29" := Format(QtyInventory_L - ZM_L - Summary_L[29])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 29");
        
               if  Evaluate(QtyInventory_L,InventorLine_LT."Field 30") then begin
                 if not Evaluate(ZM_L,DistributedLine_LT."Field 30") then
                   ZM_L := 0;
                 if QtyInventory_L - ZM_L - Summary_L[30] >= 0 then
                   RestLine_LT."Field 30" := Format(QtyInventory_L - ZM_L - Summary_L[30])
                 else
                   if QtyInventory_L >= 0 then
                     Error(Text5079200_G);
               end else
                 Clear(RestLine_LT."Field 30");
               RestLine_LT.Modify();
             end;
           until RestLine_LT.Next() = 0;
          end;
        
        */

    end;

    local procedure DistributeQty_OLD(DistributionHeader_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     RestLine_LT: Record "Distribution Line Purchase";
    //     BranchLine_LT: Record "Distribution Line Purchase";
    //     URM_L: array[30] of Decimal;
    //     RM_L: Decimal;
    //     VM_L: Decimal;
    //     "Ranking%_L": Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        // DistributionHeader_PT.TestField("Distribution Option", DistributionHeader_PT."Distribution Option"::Ranking);

        // RestLine_LT.Reset();
        // RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        // RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        // RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        // if RestLine_LT.Find('-') then begin
        //     repeat
        //         BranchLine_LT.Reset();
        //         BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        //         BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        //         BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
        //         BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
        //         BranchLine_LT.SetRange("Packing Units", 0);  // distribute only quantities without lot
        //         if BranchLine_LT.Find('-') then begin
        //             Clear(URM_L);
        //             if not Evaluate(URM_L[1], RestLine_LT."Field 1") then
        //                 URM_L[1] := 0;
        //             if not Evaluate(URM_L[2], RestLine_LT."Field 2") then
        //                 URM_L[2] := 0;
        //             if not Evaluate(URM_L[3], RestLine_LT."Field 3") then
        //                 URM_L[3] := 0;
        //             if not Evaluate(URM_L[4], RestLine_LT."Field 4") then
        //                 URM_L[4] := 0;
        //             if not Evaluate(URM_L[5], RestLine_LT."Field 5") then
        //                 URM_L[5] := 0;
        //             if not Evaluate(URM_L[6], RestLine_LT."Field 6") then
        //                 URM_L[6] := 0;
        //             if not Evaluate(URM_L[7], RestLine_LT."Field 7") then
        //                 URM_L[7] := 0;
        //             if not Evaluate(URM_L[8], RestLine_LT."Field 8") then
        //                 URM_L[8] := 0;
        //             if not Evaluate(URM_L[9], RestLine_LT."Field 9") then
        //                 URM_L[9] := 0;
        //             if not Evaluate(URM_L[10], RestLine_LT."Field 10") then
        //                 URM_L[10] := 0;
        //             if not Evaluate(URM_L[11], RestLine_LT."Field 11") then
        //                 URM_L[11] := 0;
        //             if not Evaluate(URM_L[12], RestLine_LT."Field 12") then
        //                 URM_L[12] := 0;
        //             if not Evaluate(URM_L[13], RestLine_LT."Field 13") then
        //                 URM_L[13] := 0;
        //             if not Evaluate(URM_L[14], RestLine_LT."Field 14") then
        //                 URM_L[14] := 0;
        //             if not Evaluate(URM_L[15], RestLine_LT."Field 15") then
        //                 URM_L[15] := 0;
        //             if not Evaluate(URM_L[16], RestLine_LT."Field 16") then
        //                 URM_L[16] := 0;
        //             if not Evaluate(URM_L[17], RestLine_LT."Field 17") then
        //                 URM_L[17] := 0;
        //             if not Evaluate(URM_L[18], RestLine_LT."Field 18") then
        //                 URM_L[18] := 0;
        //             if not Evaluate(URM_L[19], RestLine_LT."Field 19") then
        //                 URM_L[19] := 0;
        //             if not Evaluate(URM_L[20], RestLine_LT."Field 20") then
        //                 URM_L[20] := 0;
        //             if not Evaluate(URM_L[21], RestLine_LT."Field 21") then
        //                 URM_L[21] := 0;
        //             if not Evaluate(URM_L[22], RestLine_LT."Field 22") then
        //                 URM_L[22] := 0;
        //             if not Evaluate(URM_L[23], RestLine_LT."Field 23") then
        //                 URM_L[23] := 0;
        //             if not Evaluate(URM_L[24], RestLine_LT."Field 24") then
        //                 URM_L[24] := 0;
        //             if not Evaluate(URM_L[25], RestLine_LT."Field 25") then
        //                 URM_L[25] := 0;
        //             if not Evaluate(URM_L[26], RestLine_LT."Field 26") then
        //                 URM_L[26] := 0;
        //             if not Evaluate(URM_L[27], RestLine_LT."Field 27") then
        //                 URM_L[27] := 0;
        //             if not Evaluate(URM_L[28], RestLine_LT."Field 28") then
        //                 URM_L[28] := 0;
        //             if not Evaluate(URM_L[29], RestLine_LT."Field 29") then
        //                 URM_L[29] := 0;
        //             if not Evaluate(URM_L[30], RestLine_LT."Field 30") then
        //                 URM_L[30] := 0;

        //             repeat
        //                 BranchLine_LT.CalcFields("Ranking Total");
        //                 if BranchLine_LT."Ranking Total" <> 0 then
        //                     "Ranking%_L" := Round((BranchLine_LT.Ranking / BranchLine_LT."Ranking Total") * 100, 0.01)
        //                 else
        //                     "Ranking%_L" := 0;

        //                 if Evaluate(RM_L, RestLine_LT."Field 1") and (URM_L[1] > 0) then begin
        //                     VM_L := Round(URM_L[1] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 1" := Format(VM_L);
        //                     RestLine_LT."Field 1" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 2") and (URM_L[2] > 0) then begin
        //                     VM_L := Round(URM_L[2] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 2" := Format(VM_L);
        //                     RestLine_LT."Field 2" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 3") and (URM_L[3] > 0) then begin
        //                     VM_L := Round(URM_L[3] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 3" := Format(VM_L);
        //                     RestLine_LT."Field 3" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 4") and (URM_L[4] > 0) then begin
        //                     VM_L := Round(URM_L[4] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 4" := Format(VM_L);
        //                     RestLine_LT."Field 4" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 5") and (URM_L[5] > 0) then begin
        //                     VM_L := Round(URM_L[5] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 5" := Format(VM_L);
        //                     RestLine_LT."Field 5" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 6") and (URM_L[6] > 0) then begin
        //                     VM_L := Round(URM_L[6] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 6" := Format(VM_L);
        //                     RestLine_LT."Field 6" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 7") and (URM_L[7] > 0) then begin
        //                     VM_L := Round(URM_L[7] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 7" := Format(VM_L);
        //                     RestLine_LT."Field 7" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 8") and (URM_L[8] > 0) then begin
        //                     VM_L := Round(URM_L[8] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 8" := Format(VM_L);
        //                     RestLine_LT."Field 8" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 9") and (URM_L[9] > 0) then begin
        //                     VM_L := Round(URM_L[9] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 9" := Format(VM_L);
        //                     RestLine_LT."Field 9" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 10") and (URM_L[10] > 0) then begin
        //                     VM_L := Round(URM_L[10] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 10" := Format(VM_L);
        //                     RestLine_LT."Field 10" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 11") and (URM_L[11] > 0) then begin
        //                     VM_L := Round(URM_L[11] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 11" := Format(VM_L);
        //                     RestLine_LT."Field 11" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 12") and (URM_L[12] > 0) then begin
        //                     VM_L := Round(URM_L[12] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 12" := Format(VM_L);
        //                     RestLine_LT."Field 12" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 13") and (URM_L[13] > 0) then begin
        //                     VM_L := Round(URM_L[13] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 13" := Format(VM_L);
        //                     RestLine_LT."Field 13" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 14") and (URM_L[14] > 0) then begin
        //                     VM_L := Round(URM_L[14] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 14" := Format(VM_L);
        //                     RestLine_LT."Field 14" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 15") and (URM_L[15] > 0) then begin
        //                     VM_L := Round(URM_L[15] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 15" := Format(VM_L);
        //                     RestLine_LT."Field 15" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 16") and (URM_L[16] > 0) then begin
        //                     VM_L := Round(URM_L[16] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 16" := Format(VM_L);
        //                     RestLine_LT."Field 16" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 17") and (URM_L[17] > 0) then begin
        //                     VM_L := Round(URM_L[17] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 17" := Format(VM_L);
        //                     RestLine_LT."Field 17" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 18") and (URM_L[18] > 0) then begin
        //                     VM_L := Round(URM_L[18] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 18" := Format(VM_L);
        //                     RestLine_LT."Field 18" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 19") and (URM_L[19] > 0) then begin
        //                     VM_L := Round(URM_L[19] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 19" := Format(VM_L);
        //                     RestLine_LT."Field 19" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 20") and (URM_L[20] > 0) then begin
        //                     VM_L := Round(URM_L[20] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 20" := Format(VM_L);
        //                     RestLine_LT."Field 20" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 21") and (URM_L[21] > 0) then begin
        //                     VM_L := Round(URM_L[21] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 21" := Format(VM_L);
        //                     RestLine_LT."Field 21" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 22") and (URM_L[22] > 0) then begin
        //                     VM_L := Round(URM_L[22] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 22" := Format(VM_L);
        //                     RestLine_LT."Field 22" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 23") and (URM_L[23] > 0) then begin
        //                     VM_L := Round(URM_L[23] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 23" := Format(VM_L);
        //                     RestLine_LT."Field 23" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 24") and (URM_L[24] > 0) then begin
        //                     VM_L := Round(URM_L[24] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 24" := Format(VM_L);
        //                     RestLine_LT."Field 24" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 25") and (URM_L[25] > 0) then begin
        //                     VM_L := Round(URM_L[25] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 25" := Format(VM_L);
        //                     RestLine_LT."Field 25" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 26") and (URM_L[26] > 0) then begin
        //                     VM_L := Round(URM_L[26] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 26" := Format(VM_L);
        //                     RestLine_LT."Field 26" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 27") and (URM_L[27] > 0) then begin
        //                     VM_L := Round(URM_L[27] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 27" := Format(VM_L);
        //                     RestLine_LT."Field 27" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 28") and (URM_L[28] > 0) then begin
        //                     VM_L := Round(URM_L[28] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 28" := Format(VM_L);
        //                     RestLine_LT."Field 28" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 29") and (URM_L[29] > 0) then begin
        //                     VM_L := Round(URM_L[29] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 29" := Format(VM_L);
        //                     RestLine_LT."Field 29" := Format(RM_L - VM_L);
        //                 end;
        //                 if Evaluate(RM_L, RestLine_LT."Field 30") and (URM_L[30] > 0) then begin
        //                     VM_L := Round(URM_L[30] * ("Ranking%_L" / 100), 1, '<');
        //                     if VM_L > 0 then
        //                         BranchLine_LT."Field 30" := Format(VM_L);
        //                     RestLine_LT."Field 30" := Format(RM_L - VM_L);
        //                 end;
        //                 BranchLine_LT."Qty. (Distributed)" := true;
        //                 BranchLine_LT.Modify();
        //                 RestLine_LT.Modify();
        //             until BranchLine_LT.Next() = 0;
        //         end;
        //     until RestLine_LT.Next() = 0;   // RestLine
        // end;
    end;

    local procedure AdjustOrderQuantity_OLD()
    begin
        Error('Altfunktion zur Archivierung');

        /*
        DistributionLine1_GT.Reset();
        DistributionLine1_GT.SetRange("Distribution No.","No.");
        DistributionLine1_GT.SetRange("Line Type",DistributionLine1_GT."Line Type"::Rest);
        if DistributionLine1_GT.Find('-') then
          repeat
            RR1_GTR.Open(Database::"Distribution Line Purchase");
            RR1_GTR.GetTable(DistributionLine1_GT);
            DistributionLine_GT.Reset();
            DistributionLine_GT.SetRange("Distribution No.","No.");
            DistributionLine_GT.SetRange("Line Type",DistributionLine_GT."Line Type"::Size);
            DistributionLine_GT.SetRange("Attached to",DistributionLine1_GT."Attached to");
            DistributionLine_GT.Find('-');
            RR2_GTR.Open(Database::"Distribution Line Purchase");
            RR2_GTR.GetTable(DistributionLine_GT);
            DistributionLine_GT.Reset();
            DistributionLine_GT.SetRange("Distribution No.","No.");
            DistributionLine_GT.SetRange("Line Type",DistributionLine_GT."Line Type"::Inventory);
            DistributionLine_GT.SetRange("Attached to",DistributionLine1_GT."Attached to");
            DistributionLine_GT.Find('-');
            RR3_GTR.Open(Database::"Distribution Line Purchase");
            RR3_GTR.GetTable(DistributionLine_GT);
            DistributionLine_GT.Reset();
            DistributionLine_GT.SetRange("Distribution No.","No.");
            DistributionLine_GT.SetRange("Line Type",DistributionLine_GT."Line Type"::Distribute);
            DistributionLine_GT.SetRange("Attached to",DistributionLine1_GT."Attached to");
            DistributionLine_GT.Find('-');
            RR4_GTR.Open(Database::"Distribution Line Purchase");
            RR4_GTR.GetTable(DistributionLine_GT);
            Field_GT.Reset();
            Field_GT.SetRange(TableNo,Database::"Distribution Line Purchase");
            Field_GT.SetRange("No.",200,299);
            PurchLine_GT.Reset();
            PurchLine_GT.SetCurrentKey("Document Type","Document No.",Type,"No.","Size Run",Size,Colour,"Location Code");
            PurchLine_GT.SetRange("Document Type",PurchLine_GT."Document Type"::Order);
            PurchLine_GT.SetRange("Document No.","Source Document No.");
            PurchLine_GT.SetRange(Type,PurchLine_GT.Type::Item);
            PurchLine_GT.SetRange("No.","Item No.");
            PurchLine_GT.SetRange("Size Run",DistributionLine_GT."Size Run");
            PurchLine_GT.SetRange(Colour,Colour);
            PurchLine_GT.SetRange("Location Code","Distribute from Location Code");
            if Field_GT.Find('-') then
              repeat
                Clear(temp1_G);
                Clear(temp2_G);
                Clear(temp3_G);
                Clear(temp4_G);
                Clear(temp5_G);
                Clear(temp6_G);
                Clear(temp7_G);
                FR1_G := RR1_GTR.Field(Field_GT."No.");
                temp1_G := FR1_G.Value();
                FR2_G := RR2_GTR.Field(Field_GT."No.");
                temp2_G := FR2_G.Value();
                FR3_G := RR3_GTR.Field(Field_GT."No.");
                temp3_G := FR3_G.Value();
                FR4_G := RR4_GTR.Field(Field_GT."No.");
                temp4_G := FR4_G.Value();
                if temp2_G <> '' then begin
                  PurchLine_GT.SetRange(Size,temp2_G);
                  if not PurchLine_GT.Find('-') then
                    Error(Text5079207_G);
                  if PurchLine_GT.Count() > 1 then
                    Message(Text5079208_G);
                  if temp1_G <> '' then
                    if Evaluate(temp5_G,temp1_G) then begin
                      PurchLine_GT.Validate(Quantity,PurchLine_GT.Quantity - temp5_G);
                      PurchLine_GT.Modify();
                      if PurchLine_GT.Quantity = 0 then
                        PurchLine_GT.Delete(true);
                      FR1_G.Value('');
                      if temp3_G <> '' then
                        if not Evaluate(temp6_G,temp3_G) then
                          Error(Text5079209_G,temp3_G);
                      FR3_G.Value(Format(temp6_G - temp5_G));
                      if temp4_G <> '' then
                        if not Evaluate(temp7_G,temp4_G) then
                          Error(Text5079210_G,temp4_G);
                      FR4_G.Value(Format(temp7_G - temp5_G));
                    end else
                      Error(Text5079211_G,temp1_G);
                end;
              until Field_GT.Next() = 0;
            FR1_G := RR1_GTR.Field(23);
            FR1_G.Value(false);
            RR1_GTR.Modify();
            RR3_GTR.Modify();
            RR4_GTR.Modify();
          until DistributionLine1_GT.Next() = 0;
         */

    end;

    local procedure CreateSingleOrder_OLD(DistribHeadPurch_PT: Record "BET FN Distribution Hdr Purch")
    // var
    //     Location_LT: Record Location;
    //     DistribLinePurch_LT: Record "Distribution Line Purchase";
    //     SourceOrderLine_LT: Record "Purchase Line";
    //     SourcePurchHead_LT: Record "Purchase Header";
    //     DistribLineSize_LT: Record "Distribution Line Purchase";
    //     DistribHeadPurch2_LT: Record "Distribution Header Purchase";
    //     QtyToDistribute_L: Decimal;
    begin
        Error('Altfunktion zur Archivierung');

        /*
        // Speichern Verteilung
        DistribHeadPurch2_LT.LockTable();
        DistribHeadPurch2_LT.Get(DistribHeadPurch_PT."Allocation Type",DistribHeadPurch_PT."No.");
        RR1_GTR.Open(Database::"Distribution Line Purchase");
        RR2_GTR.Open(Database::"Distribution Line Purchase");
        Field_GT.Reset();
        Field_GT.SetRange(TableNo,Database::"Distribution Line Purchase");
        
        // EinzelOrder Errichten
        DistribLinePurch_LT.SetRange("Allocation Type",DistribHeadPurch_PT."Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.",DistribHeadPurch_PT."No.");
        DistribLinePurch_LT.SetRange("Line Type",DistribLinePurch_LT."Line Type"::Branch);
        DistribLinePurch_LT.SetRange("Direct Shipment",true);
        DistribLinePurch_LT.SetRange("Order Created",false);
        if DistribLinePurch_LT.Find('-') then repeat   // DistribLinePurch Schleife
          OrderCreated_G := false;
          Location_LT.Get(DistribLinePurch_LT."Location Code");
          SourcePurchHead_LT.Get(SourcePurchHead_LT."Document Type"::Order,DistribHeadPurch_PT."Source Document No.");
          // Größenzeile Finden
          DistribLineSize_LT.Reset();
          DistribLineSize_LT.SetRange("Allocation Type",DistribLinePurch_LT."Allocation Type");
          DistribLineSize_LT.SetRange("Distribution No.",DistribLinePurch_LT."Distribution No.");
          DistribLineSize_LT.SetRange("Line Type",DistribLineSize_LT."Line Type"::Size);
          DistribLineSize_LT.SetRange("Attached to",DistribLinePurch_LT."Attached to");
          DistribLineSize_LT.Find('-');
          // Ende Größenzeile
          RR1_GTR.GetTable(DistribLinePurch_LT);
          RR2_GTR.GetTable(DistribLineSize_LT);
          Field_GT.SetRange("No.",200,299);
          if Field_GT.Find('-') then repeat
            FR1_G := RR1_GTR.Field(Field_GT."No.");
            Temp1_G := FR1_G.Value();
            FR2_G := RR2_GTR.Field(Field_GT."No.");
            Temp2_G := FR2_G.Value();
            if Evaluate(QtyToDistribute_L,Temp1_G) and
              (QtyToDistribute_L > 0) and
              (Temp2_G <> '')
            then
              CreateOrder(Temp2_G,Temp1_G,DistribLineSize_LT,SourcePurchHead_LT,DistribLinePurch_LT,DistribHeadPurch_PT);
          until Field_GT.Next() = 0;
          SourcePurchHead_LT."Attached to Order" := SourcePurchHead_LT."No.";
          SourcePurchHead_LT.Modify();
          SourceOrderLine_LT.Reset();
          SourceOrderLine_LT.SetCurrentKey("Document Type","Document No.",Type);
          SourceOrderLine_LT.SetRange("Document Type",SourcePurchHead_LT."Document Type");
          SourceOrderLine_LT.SetRange("Document No.",SourcePurchHead_LT."No.");
          if SourceOrderLine_LT.Find('-') then
            SourceOrderLine_LT.ModifyAll("Attached to Order No.",SourcePurchHead_LT."No.");
          if OrderCreated_G then begin
            DistribLinePurch_LT."Order Created" := true;
            DistribLinePurch_LT."Source Document No." := NewPurchHead_GT."No.";
          end;
          DistribLinePurch_LT.Stored := true;
          DistribLinePurch_LT.Modify();
        until DistribLinePurch_LT.Next() = 0;
        
        DistribLinePurch_LT.Reset();
        DistribLinePurch_LT.SetRange("Allocation Type",DistribHeadPurch_PT."Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.",DistribHeadPurch_PT."No.");
        DistribLinePurch_LT.SetRange("Line Type",DistribLinePurch_LT."Line Type"::Branch);
        if DistribLinePurch_LT.Find('-') then repeat
          Location_LT.Get(DistribLinePurch_LT."Location Code");
          SourcePurchHead_LT.Get(SourcePurchHead_LT."Document Type"::Order,DistribHeadPurch_PT."Source Document No.");
          // Größenzeile Finden
          DistribLineSize_LT.Reset();
          DistribLineSize_LT.SetRange("Allocation Type",DistribLinePurch_LT."Allocation Type");
          DistribLineSize_LT.SetRange("Distribution No.",DistribLinePurch_LT."Distribution No.");
          DistribLineSize_LT.SetRange("Line Type",DistribLineSize_LT."Line Type"::Size);
          DistribLineSize_LT.SetRange("Attached to",DistribLinePurch_LT."Attached to");
          DistribLineSize_LT.Find('-');
          // Ende Größenzeile
          RR1_GTR.GetTable(DistribLinePurch_LT);
          RR2_GTR.GetTable(DistribLineSize_LT);
          Field_GT.SetRange("No.",200,299);
          if (Field_GT.Find('-')) and
            (not DistribLinePurch_LT."Direct Shipment")
          then repeat
            FR1_G := RR1_GTR.Field(Field_GT."No.");
            Temp1_G := FR1_G.Value();
            FR2_G := RR2_GTR.Field(Field_GT."No.");
            Temp2_G := FR2_G.Value();
          until Field_GT.Next() = 0;
        until DistribLinePurch_LT.Next()=0;
        RR1_GTR.Close();
        RR2_GTR.Close();
        
        // Stelle alle Zeilen auf gespeichert
        DistribLinePurch_LT.Reset();
        DistribLinePurch_LT.SetRange("Allocation Type",DistribHeadPurch_PT."Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.",DistribHeadPurch_PT."No.");
        DistribLinePurch_LT.ModifyAll(Stored,true);
        
        DistribHeadPurch2_LT.Stored := true;
        DistribHeadPurch2_LT.Modify();
        */

    end;
}

