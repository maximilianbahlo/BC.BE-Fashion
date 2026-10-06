namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Inventory.Item;

codeunit 5618868 DistributeByWeight
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Lot Line" = r;

    procedure Distribute(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; RecordVariant: Variant; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; DistributeByWeightStep: Enum "Distribute By Weight Step")
    var
        TempItemVariant: Record "Item Variant" temporary;
        TempBETFNLotLine: Record "BET FN Lot Line" temporary;
        RecordRef: RecordRef;
    begin
        if not RecordVariant.IsRecord() then
            exit;

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"Item Variant":
                case DistributeByWeightStep of
                    DistributeByWeightStep::"Suggest Distribution":
                        begin
                            TempItemVariant.Copy(RecordVariant, true);
                            this.SuggestDistributionForItemVariants(PurchMatrixHeader, TempPurchMatrixLine, TempItemVariant, TempPurchaseOrderMatrixEntry);
                        end;
                    DistributeByWeightStep::"Distribute Remainders":
                        begin
                            TempItemVariant.Copy(RecordVariant, true);
                            this.DistributeRemaindersForItemVariants(PurchMatrixHeader, TempPurchMatrixLine, TempItemVariant, TempPurchaseOrderMatrixEntry);
                        end;
                end;
            Database::"BET FN Lot Line":
                case DistributeByWeightStep of
                    DistributeByWeightStep::"Suggest Distribution":
                        begin
                            TempBETFNLotLine.Copy(RecordVariant, true);
                            this.SuggestDistributionForItemLots(PurchMatrixHeader, TempPurchMatrixLine, TempBETFNLotLine, TempPurchaseOrderMatrixEntry);
                        end;
                    DistributeByWeightStep::"Distribute Remainders":
                        begin
                            TempBETFNLotLine.Copy(RecordVariant, true);
                            this.DistributeRemaindersForItemLots(PurchMatrixHeader, TempPurchMatrixLine, TempBETFNLotLine, TempPurchaseOrderMatrixEntry);
                        end;
                end;
        end;
    end;

    /// <summary>
    /// Suggests a weight-based distribution of quantities for item variants across locations.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing the main configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary matrix lines with location and size run information</param>
    /// <param name="TempItemVariant">Temporary item variants to distribute quantities for</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries that will store the distribution results</param>
    procedure SuggestDistributionForItemVariants(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempPurchMatrixLineQuantity: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineLocation: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineToDistribute: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineDistributionRemainder: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineDistributionHold: Record "Purch Matrix Line" temporary;
        PurchOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        DistributionQuantity: Decimal;
        QtyToDistribute: Decimal;
        HoldQuantity: Decimal;
        RemainderQuantity: Decimal;
        RankingTotal: Integer;
        NoRankingErr: Label 'No location rankings found, please set up location rankings first.';
    begin
        PurchMatrixHeader.TestField("Distribution Type");
        PurchMatrixHeader.TestField("Distribution Direction", PurchMatrixHeader."Distribution Direction"::"Top Down");

        this.PrepareSuggestDistributionLines(
            TempPurchMatrixLine,
            TempPurchMatrixLineQuantity,
            TempPurchMatrixLineLocation,
            TempPurchMatrixLineToDistribute,
            TempPurchMatrixLineDistributionRemainder,
            TempPurchMatrixLineDistributionHold);

        // clear all distribution data
        this.ClearDistributionDataForItemColours(PurchMatrixHeader, TempPurchMatrixLineQuantity."Size Run", TempPurchMatrixLineQuantity.Colour, TempPurchaseOrderMatrixEntry);

        RankingTotal := this.CalcRankingTotal(TempPurchMatrixLineQuantity);

        if RankingTotal = 0 then
            Error(NoRankingErr);

        this.FilterItemVariantsForDistribution(TempItemVariant, TempPurchMatrixLineQuantity);

        repeat
            DistributionQuantity := PurchOrderMatrixItemSize.GetMatrixQuantity(TempPurchaseOrderMatrixEntry, TempPurchMatrixLineQuantity, TempItemVariant.Code);
            QtyToDistribute := this.ApplyDistributionPercentage(DistributionQuantity, PurchMatrixHeader."Distribution %");

            HoldQuantity := DistributionQuantity - QtyToDistribute;

            PurchOrderMatrixItemSize.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineToDistribute, TempItemVariant.Code, QtyToDistribute, TempPurchaseOrderMatrixEntry, false);
            PurchOrderMatrixItemSize.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineDistributionHold, TempItemVariant.Code, HoldQuantity, TempPurchaseOrderMatrixEntry, false);

            RemainderQuantity := this.DistributeItemVariantQuantityToLocations(
                PurchMatrixHeader,
                TempPurchMatrixLineLocation,
                TempPurchMatrixLineQuantity,
                TempItemVariant,
                QtyToDistribute,
                RankingTotal,
                TempPurchaseOrderMatrixEntry);

            PurchOrderMatrixItemSize.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineDistributionRemainder, TempItemVariant.Code, RemainderQuantity, TempPurchaseOrderMatrixEntry, false);
        until TempItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Suggests a weight-based distribution of quantities for item lots across locations.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing the main configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary matrix lines with location and size run information</param>
    /// <param name="TempBETFNLotLine">Temporary item lot lines to distribute quantities for</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries that will store the distribution results</param>
    procedure SuggestDistributionForItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempPurchMatrixLineQuantity: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineLocation: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineToDistribute: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineDistributionRemainder: Record "Purch Matrix Line" temporary;
        TempPurchMatrixLineDistributionHold: Record "Purch Matrix Line" temporary;
        PurchOrderMatrixItemLot: Codeunit "Purch Order Matrix Item Lot";
        DistributionQuantity: Decimal;
        QtyToDistribute: Decimal;
        HoldQuantity: Decimal;
        RemainderQuantity: Decimal;
        RankingTotal: Integer;
        NoRankingErr: Label 'No location rankings found, please set up location rankings first.';
    begin
        PurchMatrixHeader.TestField("Distribution Type");
        PurchMatrixHeader.TestField("Distribution Direction", PurchMatrixHeader."Distribution Direction"::"Top Down");

        this.PrepareSuggestDistributionLines(
            TempPurchMatrixLine,
            TempPurchMatrixLineQuantity,
            TempPurchMatrixLineLocation,
            TempPurchMatrixLineToDistribute,
            TempPurchMatrixLineDistributionRemainder,
            TempPurchMatrixLineDistributionHold);

        // clear all distribution data
        this.ClearDistributionDataForItemColours(PurchMatrixHeader, TempPurchMatrixLineQuantity."Size Run", TempPurchMatrixLineQuantity.Colour, TempPurchaseOrderMatrixEntry);

        RankingTotal := this.CalcRankingTotal(TempPurchMatrixLineQuantity);

        if RankingTotal = 0 then
            Error(NoRankingErr);

        this.FilterItemLotsForDistribution(TempBETFNLotLine, TempPurchMatrixLine);

        repeat
            DistributionQuantity := PurchOrderMatrixItemLot.GetMatrixQuantity(TempPurchMatrixLineQuantity, TempBETFNLotLine."Lot Code", TempPurchaseOrderMatrixEntry);
            QtyToDistribute := this.ApplyDistributionPercentage(DistributionQuantity, PurchMatrixHeader."Distribution %");

            HoldQuantity := DistributionQuantity - QtyToDistribute;


            PurchOrderMatrixItemLot.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineToDistribute, TempBETFNLotLine."Lot Code", QtyToDistribute, TempPurchaseOrderMatrixEntry);
            PurchOrderMatrixItemLot.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineDistributionHold, TempBETFNLotLine."Lot Code", HoldQuantity, TempPurchaseOrderMatrixEntry);

            RemainderQuantity := this.DistributeItemLotQuantityToLocations(
                PurchMatrixHeader,
                TempPurchMatrixLineLocation,
                TempPurchMatrixLine,
                TempBETFNLotLine,
                QtyToDistribute,
                RankingTotal,
                TempPurchaseOrderMatrixEntry);

            PurchOrderMatrixItemLot.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineDistributionRemainder, TempBETFNLotLine."Lot Code", RemainderQuantity, TempPurchaseOrderMatrixEntry);
        until TempBETFNLotLine.Next() = 0;
    end;

    local procedure PrepareSuggestDistributionLines(var SourceTempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchMatrixLineQuantity: Record "Purch Matrix Line" temporary; var TempPurchMatrixLineLocation: Record "Purch Matrix Line" temporary; var TempPurchMatrixLineToDistribute: Record "Purch Matrix Line" temporary; var TempPurchMatrixLineDistributionRemainder: Record "Purch Matrix Line" temporary; var TempPurchMatrixLineDistributionHold: Record "Purch Matrix Line" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
        NoLocationLinesErr: Label 'No location lines found to suggest distribution, please select locations first.';
        NoRankingErr: Label 'No location rankings found, please set up location rankings first.';
    begin
        TempPurchMatrixLineQuantity.Copy(SourceTempPurchMatrixLine, true);
        TempPurchMatrixLineLocation.Copy(SourceTempPurchMatrixLine, true);
        TempPurchMatrixLineToDistribute.Copy(SourceTempPurchMatrixLine, true);
        TempPurchMatrixLineDistributionRemainder.Copy(SourceTempPurchMatrixLine, true);
        TempPurchMatrixLineDistributionHold.Copy(SourceTempPurchMatrixLine, true);

        TempPurchMatrixLineQuantity.Reset();
#pragma warning disable AA0210
        TempPurchMatrixLineQuantity.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchMatrixLineQuantity.SetRange("Line Type", TempPurchMatrixLineQuantity."Line Type"::"Quantity (Total)");
        TempPurchMatrixLineQuantity.SetRange("Item No.", SourceTempPurchMatrixLine."Item No.");
        TempPurchMatrixLineQuantity.SetRange(Colour, SourceTempPurchMatrixLine.Colour);
        TempPurchMatrixLineQuantity.SetRange("Size Run", SourceTempPurchMatrixLine."Size Run");
        TempPurchMatrixLineQuantity.SetRange("Expected Receipt Date", SourceTempPurchMatrixLine."Expected Receipt Date");
        TempPurchMatrixLineQuantity.SetRange("Matrix Recording Type", SourceTempPurchMatrixLine."Matrix Recording Type");
#pragma warning restore AA0210
        if not TempPurchMatrixLineQuantity.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixLineTotalNotFoundError(SourceTempPurchMatrixLine.Colour, SourceTempPurchMatrixLine."Size Run", SourceTempPurchMatrixLine."Expected Receipt Date");

        TempPurchMatrixLineToDistribute.Reset();
#pragma warning disable AA0210
        TempPurchMatrixLineToDistribute.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchMatrixLineToDistribute.SetRange("Line Type", TempPurchMatrixLineToDistribute."Line Type"::"Quantity to Distribute");
        TempPurchMatrixLineToDistribute.SetRange("Item No.", SourceTempPurchMatrixLine."Item No.");
        TempPurchMatrixLineToDistribute.SetRange(Colour, SourceTempPurchMatrixLine.Colour);
        TempPurchMatrixLineToDistribute.SetRange("Size Run", SourceTempPurchMatrixLine."Size Run");
        TempPurchMatrixLineToDistribute.SetRange("Expected Receipt Date", SourceTempPurchMatrixLine."Expected Receipt Date");
        TempPurchMatrixLineToDistribute.SetRange("Matrix Recording Type", SourceTempPurchMatrixLine."Matrix Recording Type");
#pragma warning restore AA0210
        if not TempPurchMatrixLineToDistribute.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixLineToDistributeNotFoundError(SourceTempPurchMatrixLine.Colour, SourceTempPurchMatrixLine."Size Run", SourceTempPurchMatrixLine."Expected Receipt Date");

        TempPurchMatrixLineDistributionRemainder.Reset();
#pragma warning disable AA0210
        TempPurchMatrixLineDistributionRemainder.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchMatrixLineDistributionRemainder.SetRange("Line Type", TempPurchMatrixLineDistributionRemainder."Line Type"::"Distribution Remainder");
        TempPurchMatrixLineDistributionRemainder.SetRange("Item No.", SourceTempPurchMatrixLine."Item No.");
        TempPurchMatrixLineDistributionRemainder.SetRange(Colour, SourceTempPurchMatrixLine.Colour);
        TempPurchMatrixLineDistributionRemainder.SetRange("Size Run", SourceTempPurchMatrixLine."Size Run");
        TempPurchMatrixLineDistributionRemainder.SetRange("Expected Receipt Date", SourceTempPurchMatrixLine."Expected Receipt Date");
        TempPurchMatrixLineDistributionRemainder.SetRange("Matrix Recording Type", SourceTempPurchMatrixLine."Matrix Recording Type");
#pragma warning restore AA0210
        if not TempPurchMatrixLineDistributionRemainder.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixLineDistributionRemainderNotFoundError(SourceTempPurchMatrixLine.Colour, SourceTempPurchMatrixLine."Size Run", SourceTempPurchMatrixLine."Expected Receipt Date");

        TempPurchMatrixLineDistributionHold.Reset();
#pragma warning disable AA0210
        TempPurchMatrixLineDistributionHold.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchMatrixLineDistributionHold.SetRange("Line Type", TempPurchMatrixLineDistributionHold."Line Type"::"Distribution Hold");
        TempPurchMatrixLineDistributionHold.SetRange("Item No.", SourceTempPurchMatrixLine."Item No.");
        TempPurchMatrixLineDistributionHold.SetRange(Colour, SourceTempPurchMatrixLine.Colour);
        TempPurchMatrixLineDistributionHold.SetRange("Size Run", SourceTempPurchMatrixLine."Size Run");
        TempPurchMatrixLineDistributionHold.SetRange("Expected Receipt Date", SourceTempPurchMatrixLine."Expected Receipt Date");
        TempPurchMatrixLineDistributionHold.SetRange("Matrix Recording Type", SourceTempPurchMatrixLine."Matrix Recording Type");
#pragma warning restore AA0210
        if not TempPurchMatrixLineDistributionHold.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixLineDistributionHoldNotFoundError(SourceTempPurchMatrixLine.Colour, SourceTempPurchMatrixLine."Size Run", SourceTempPurchMatrixLine."Expected Receipt Date");

        TempPurchMatrixLineLocation.Reset();
#pragma warning disable AA0210
        TempPurchMatrixLineLocation.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchMatrixLineLocation.SetRange("Line Type", TempPurchMatrixLineLocation."Line Type"::Location);
        TempPurchMatrixLineLocation.SetRange("Item No.", TempPurchMatrixLineQuantity."Item No.");
        TempPurchMatrixLineLocation.SetRange(Colour, TempPurchMatrixLineQuantity.Colour);
        TempPurchMatrixLineLocation.SetRange("Size Run", TempPurchMatrixLineQuantity."Size Run");
        TempPurchMatrixLineLocation.SetRange("Expected Receipt Date", TempPurchMatrixLineQuantity."Expected Receipt Date");
        TempPurchMatrixLineLocation.SetRange("Matrix Recording Type", TempPurchMatrixLineQuantity."Matrix Recording Type");
#pragma warning restore AA0210
        if not TempPurchMatrixLineLocation.Find('-') then
            Error(NoLocationLinesErr);

#pragma warning disable AA0210
        TempPurchMatrixLineLocation.SetFilter("Location Ranking", '>0');
#pragma warning restore AA0210
        if not TempPurchMatrixLineLocation.Find('-') then
            Error(NoRankingErr);
    end;

    local procedure FilterItemVariantsForDistribution(var TempItemVariant: Record "Item Variant" temporary; TempPurchMatrixLineQuantity: Record "Purch Matrix Line" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size");
        TempItemVariant.SetRange("Item No.", TempPurchMatrixLineQuantity."Item No.");
        TempItemVariant.SetRange("BET FN Colour", TempPurchMatrixLineQuantity.Colour);

        if TempPurchMatrixLineQuantity."Size Run" <> '' then
            TempItemVariant.SetRange("BET FN Size Run", TempPurchMatrixLineQuantity."Size Run");

        if not TempItemVariant.Find('-') then
            POMErrorHelper.ThrowItemVariantNotFoundError(TempPurchMatrixLineQuantity."Item No.", TempPurchMatrixLineQuantity.Colour);
    end;

    local procedure FilterItemLotsForDistribution(var TempBETFNLotLine: Record "BET FN Lot Line" temporary; TempPurchMatrixLine: Record "Purch Matrix Line" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        TempBETFNLotLine.Reset();
        TempBETFNLotLine.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempBETFNLotLine.SetRange("Size Run", TempPurchMatrixLine."Size Run");

        if not TempBETFNLotLine.Find('-') then
            POMErrorHelper.ThrowLotLineNotFoundError(TempPurchMatrixLine.Colour, TempPurchMatrixLine."Size Run");
    end;

    local procedure ApplyDistributionPercentage(DistributionQuantity: Decimal; DistributionPercentage: Decimal): Decimal
    begin
        if DistributionPercentage = 0 then
            exit(DistributionQuantity);

        exit(Round(DistributionQuantity * DistributionPercentage / 100, 1, '<'));
    end;

    local procedure DistributeItemVariantQuantityToLocations(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLineLocation: Record "Purch Matrix Line" temporary; TempPurchMatrixLineQuantity: Record "Purch Matrix Line" temporary; TempItemVariant: Record "Item Variant" temporary; QtyToDistribute: Decimal; RankingTotal: Integer; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary): Decimal
    var
        PurchOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        POMErrorHelper: Codeunit "POM Error Helper";
        DistributedQuantity: Decimal;
        RemainderQuantity: Decimal;
    begin
        RemainderQuantity := QtyToDistribute;
        if QtyToDistribute = 0 then
            exit(RemainderQuantity);

        if not TempPurchMatrixLineLocation.Find('-') then
            POMErrorHelper.ThrowPurchMatrixLocationLineNotFoundError(TempPurchMatrixLineQuantity.Colour, TempPurchMatrixLineQuantity."Size Run", TempPurchMatrixLineQuantity."Expected Receipt Date");

        repeat
            TempPurchMatrixLineLocation.TestField("Item No.");
            TempPurchMatrixLineLocation.TestField(Colour);

            DistributedQuantity := Round(QtyToDistribute * TempPurchMatrixLineLocation."Location Ranking" / RankingTotal, 1, '<');
            PurchOrderMatrixItemSize.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineLocation, TempItemVariant.Code, DistributedQuantity, TempPurchaseOrderMatrixEntry, false);

            RemainderQuantity -= DistributedQuantity;
        until TempPurchMatrixLineLocation.Next() = 0;

        exit(RemainderQuantity);
    end;

    local procedure DistributeItemLotQuantityToLocations(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLineLocation: Record "Purch Matrix Line" temporary; TempPurchMatrixLine: Record "Purch Matrix Line" temporary; TempBETFNLotLine: Record "BET FN Lot Line" temporary; QtyToDistribute: Decimal; RankingTotal: Integer; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary): Decimal
    var
        PurchOrderMatrixItemLot: Codeunit "Purch Order Matrix Item Lot";
        POMErrorHelper: Codeunit "POM Error Helper";
        DistributedQuantity: Decimal;
        RemainderQuantity: Decimal;
    begin
        RemainderQuantity := QtyToDistribute;
        if QtyToDistribute = 0 then
            exit(RemainderQuantity);

        if not TempPurchMatrixLineLocation.Find('-') then
            POMErrorHelper.ThrowPurchMatrixLocationLineNotFoundError(TempPurchMatrixLine.Colour, TempPurchMatrixLine."Size Run", TempPurchMatrixLine."Expected Receipt Date");

        repeat
            TempPurchMatrixLineLocation.TestField("Item No.");
            TempPurchMatrixLineLocation.TestField(Colour);

            DistributedQuantity := Round(QtyToDistribute * TempPurchMatrixLineLocation."Location Ranking" / RankingTotal, 1, '<');
            PurchOrderMatrixItemLot.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineLocation, TempBETFNLotLine."Lot Code", DistributedQuantity, TempPurchaseOrderMatrixEntry);

            RemainderQuantity -= DistributedQuantity;
        until TempPurchMatrixLineLocation.Next() = 0;

        exit(RemainderQuantity);
    end;

    /// <summary>
    /// Distributes remaining quantities for item variants that couldn't be evenly distributed in the initial pass.
    /// Remainders are distributed one unit at a time to locations with highest ranking first.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing the main configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary matrix lines including Distribution Remainder lines</param>
    /// <param name="TempItemVariant">Temporary item variants that have remaining quantities</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update with remainder distribution</param>
    procedure DistributeRemaindersForItemVariants(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempPurchaseOrderMatrixLineLocation: Record "Purch Matrix Line" temporary;
        TempPurchaseOrderMatrixLineDistributionRemainder: Record "Purch Matrix Line" temporary;
        PurchOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        POMErrorHelper: Codeunit "POM Error Helper";
        RemainingQuantity: Decimal;
        LocationQuantity: Decimal;
    begin
        TempPurchaseOrderMatrixLineLocation.Copy(TempPurchMatrixLine, true);
        TempPurchaseOrderMatrixLineDistributionRemainder.Copy(TempPurchMatrixLine, true);

        TempPurchaseOrderMatrixLineDistributionRemainder.Reset();
#pragma warning disable AA0210
        TempPurchaseOrderMatrixLineDistributionRemainder.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Line Type", TempPurchaseOrderMatrixLineDistributionRemainder."Line Type"::"Distribution Remainder");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Size Run", TempPurchMatrixLine."Size Run");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Expected Receipt Date", TempPurchMatrixLine."Expected Receipt Date");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Matrix Recording Type", TempPurchMatrixLine."Matrix Recording Type");
#pragma warning restore AA0210
        if not TempPurchaseOrderMatrixLineDistributionRemainder.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixLineDistributionRemainderNotFoundError(TempPurchMatrixLine.Colour, TempPurchMatrixLine."Size Run", TempPurchMatrixLine."Expected Receipt Date");

        TempPurchaseOrderMatrixLineLocation.Reset();
        TempPurchaseOrderMatrixLineLocation.Ascending(false);
#pragma warning disable AA0210
        TempPurchaseOrderMatrixLineLocation.SetCurrentKey("Line Type", Colour, "Expected Receipt Date", "Matrix Recording Type", "Location Ranking");
        TempPurchaseOrderMatrixLineLocation.SetRange("Line Type", TempPurchaseOrderMatrixLineLocation."Line Type"::Location);
        TempPurchaseOrderMatrixLineLocation.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        TempPurchaseOrderMatrixLineLocation.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempPurchaseOrderMatrixLineLocation.SetRange("Size Run", TempPurchMatrixLine."Size Run");
        TempPurchaseOrderMatrixLineLocation.SetRange("Expected Receipt Date", TempPurchMatrixLine."Expected Receipt Date");
        TempPurchaseOrderMatrixLineLocation.SetRange("Matrix Recording Type", TempPurchMatrixLine."Matrix Recording Type");
        TempPurchaseOrderMatrixLineLocation.SetFilter("Location Ranking", '>%1', 0);
#pragma warning restore AA0210

        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size");
        TempItemVariant.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        TempItemVariant.SetRange("BET FN Colour", TempPurchMatrixLine.Colour);

        if TempPurchMatrixLine."Size Run" <> '' then
            TempItemVariant.SetRange("BET FN Size Run", TempPurchMatrixLine."Size Run");

        if not TempItemVariant.Find('-') then
            POMErrorHelper.ThrowItemVariantNotFoundError(TempPurchMatrixLine."Item No.", TempPurchMatrixLine.Colour);

        repeat
            RemainingQuantity := PurchOrderMatrixItemSize.GetMatrixQuantity(TempPurchaseOrderMatrixEntry, TempPurchaseOrderMatrixLineDistributionRemainder, TempItemVariant.Code);

            if RemainingQuantity = 0 then
                continue;

            if not TempPurchaseOrderMatrixLineLocation.Find('-') then
                POMErrorHelper.ThrowPurchMatrixLocationLineNotFoundError(TempPurchMatrixLine.Colour, TempPurchMatrixLine."Size Run", TempPurchMatrixLine."Expected Receipt Date");

            repeat
                LocationQuantity := PurchOrderMatrixItemSize.GetMatrixQuantity(TempPurchaseOrderMatrixEntry, TempPurchaseOrderMatrixLineLocation, TempItemVariant.Code);

                LocationQuantity += 1;
                RemainingQuantity -= 1;

                PurchOrderMatrixItemSize.SaveValueFromMatrix(PurchMatrixHeader, TempPurchaseOrderMatrixLineLocation, TempItemVariant.Code, LocationQuantity, TempPurchaseOrderMatrixEntry, false);
            until (TempPurchaseOrderMatrixLineLocation.Next() = 0) or (RemainingQuantity = 0);

            PurchOrderMatrixItemSize.SaveValueFromMatrix(PurchMatrixHeader, TempPurchaseOrderMatrixLineDistributionRemainder, TempItemVariant.Code, RemainingQuantity, TempPurchaseOrderMatrixEntry, false);
        until TempItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Distributes remaining quantities for item lots that couldn't be evenly distributed in the initial pass.
    /// Remainders are distributed one unit at a time to locations with highest ranking first.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing the main configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary matrix lines including Distribution Remainder lines</param>
    /// <param name="TempBETFNLotLine">Temporary item lot lines that have remaining quantities</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update with remainder distribution</param>
    procedure DistributeRemaindersForItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempPurchaseOrderMatrixLineLocation: Record "Purch Matrix Line" temporary;
        TempPurchaseOrderMatrixLineDistributionRemainder: Record "Purch Matrix Line" temporary;
        PurchOrderMatrixItemLot: Codeunit "Purch Order Matrix Item Lot";
        POMErrorHelper: Codeunit "POM Error Helper";
        RemainingQuantity: Decimal;
        LocationQuantity: Decimal;
    begin
        TempPurchaseOrderMatrixLineLocation.Copy(TempPurchMatrixLine, true);
        TempPurchaseOrderMatrixLineDistributionRemainder.Copy(TempPurchMatrixLine, true);

        TempPurchaseOrderMatrixLineDistributionRemainder.Reset();
#pragma warning disable AA0210
        TempPurchaseOrderMatrixLineDistributionRemainder.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Line Type", TempPurchaseOrderMatrixLineDistributionRemainder."Line Type"::"Distribution Remainder");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Size Run", TempPurchMatrixLine."Size Run");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Expected Receipt Date", TempPurchMatrixLine."Expected Receipt Date");
        TempPurchaseOrderMatrixLineDistributionRemainder.SetRange("Matrix Recording Type", TempPurchMatrixLine."Matrix Recording Type");
#pragma warning restore AA0210
        if not TempPurchaseOrderMatrixLineDistributionRemainder.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixLineDistributionRemainderNotFoundError(TempPurchMatrixLine.Colour, TempPurchMatrixLine."Size Run", TempPurchMatrixLine."Expected Receipt Date");

        TempPurchaseOrderMatrixLineLocation.Reset();
        TempPurchaseOrderMatrixLineLocation.Ascending(false);
#pragma warning disable AA0210
        TempPurchaseOrderMatrixLineLocation.SetCurrentKey("Line Type", Colour, "Expected Receipt Date", "Matrix Recording Type", "Location Ranking");
        TempPurchaseOrderMatrixLineLocation.SetRange("Line Type", TempPurchaseOrderMatrixLineLocation."Line Type"::Location);
        TempPurchaseOrderMatrixLineLocation.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        TempPurchaseOrderMatrixLineLocation.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempPurchaseOrderMatrixLineLocation.SetRange("Size Run", TempPurchMatrixLine."Size Run");
        TempPurchaseOrderMatrixLineLocation.SetRange("Expected Receipt Date", TempPurchMatrixLine."Expected Receipt Date");
        TempPurchaseOrderMatrixLineLocation.SetRange("Matrix Recording Type", TempPurchMatrixLine."Matrix Recording Type");
        TempPurchaseOrderMatrixLineLocation.SetFilter("Location Ranking", '>%1', 0);
#pragma warning restore AA0210

        TempBETFNLotLine.Reset();
        TempBETFNLotLine.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempBETFNLotLine.SetRange("Size Run", TempPurchMatrixLine."Size Run");
        if not TempBETFNLotLine.Find('-') then
            POMErrorHelper.ThrowLotLineNotFoundError(TempPurchMatrixLine.Colour, TempPurchMatrixLine."Size Run");

        repeat
            RemainingQuantity := PurchOrderMatrixItemLot.GetMatrixQuantity(TempPurchaseOrderMatrixLineDistributionRemainder, TempBETFNLotLine."Lot Code", TempPurchaseOrderMatrixEntry);

            if RemainingQuantity = 0 then
                continue;

            if not TempPurchaseOrderMatrixLineLocation.Find('-') then
                POMErrorHelper.ThrowPurchMatrixLocationLineNotFoundError(TempPurchMatrixLine.Colour, TempPurchMatrixLine."Size Run", TempPurchMatrixLine."Expected Receipt Date");

            repeat
                LocationQuantity := PurchOrderMatrixItemLot.GetMatrixQuantity(TempPurchaseOrderMatrixLineLocation, TempBETFNLotLine."Lot Code", TempPurchaseOrderMatrixEntry);

                LocationQuantity += 1;
                RemainingQuantity -= 1;

                PurchOrderMatrixItemLot.SaveValueFromMatrix(PurchMatrixHeader, TempPurchaseOrderMatrixLineLocation, TempBETFNLotLine."Lot Code", LocationQuantity, TempPurchaseOrderMatrixEntry);
            until (TempPurchaseOrderMatrixLineLocation.Next() = 0) or (RemainingQuantity = 0);

            PurchOrderMatrixItemLot.SaveValueFromMatrix(PurchMatrixHeader, TempPurchaseOrderMatrixLineDistributionRemainder, TempBETFNLotLine."Lot Code", RemainingQuantity, TempPurchaseOrderMatrixEntry);
        until TempBETFNLotLine.Next() = 0;
    end;

    /// <summary>
    /// Clears any calculated distribution data for the specified matrix
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header</param>
    /// <param name="SizeRunCode">The size run code, can be empty if no size run should be filtered</param>
    /// <param name="ColourCode">The colour code to clear the data for. The data is cleared for all colours if empty</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemColours(PurchMatrixHeader: Record "Purch Matrix Header"; SizeRunCode: Code[10]; ColourCode: Code[35]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        TempPurchaseOrderMatrixEntry.Reset();
        TempPurchaseOrderMatrixEntry.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchaseOrderMatrixEntry.SetFilter("Line Type", '<>%1', TempPurchaseOrderMatrixEntry."Line Type"::"Quantity (Total)");
        TempPurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixHeader."Item No.");

        if ColourCode <> '' then
            TempPurchaseOrderMatrixEntry.SetRange(Colour, ColourCode);

        if SizeRunCode <> '' then
            TempPurchaseOrderMatrixEntry.SetRange("Size Run", SizeRunCode);

        TempPurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixHeader."Expected Receipt Date");
        TempPurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchMatrixHeader."Matrix Recording Type");

        if not TempPurchaseOrderMatrixEntry.IsEmpty() then
            TempPurchaseOrderMatrixEntry.DeleteAll(false);

        TempPurchaseOrderMatrixEntry.Reset();
    end;

    /// <summary>
    /// Clears any calculated distribution data for the specified item lot
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header</param>
    /// <param name="BETFNLotLine">The BET FN lot line</param>
    /// <param name="LotCode">The item lot code, can be empty if no item lot should be filtered</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var BETFNLotLine: Record "BET FN Lot Line"; LotCode: Code[10]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        LotIsMulticolourLot: Boolean;
    begin
        if LotCode <> '' then begin
            BETFNLotLine.Reset();
            BETFNLotLine.SetFilter(Colour, '<>%1', PurchMatrixHeader.Colour);
            BETFNLotLine.SetRange("Lot Code", LotCode);
            LotIsMulticolourLot := not BETFNLotLine.IsEmpty();
        end;

        TempPurchaseOrderMatrixEntry.Reset();
        TempPurchaseOrderMatrixEntry.SetCurrentKey("Line Type", Colour, "Item No.", "Expected Receipt Date", "Matrix Recording Type");
        TempPurchaseOrderMatrixEntry.SetFilter("Line Type", '<>%1', TempPurchaseOrderMatrixEntry."Line Type"::"Quantity (Total)");
        TempPurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixHeader."Item No.");
        TempPurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixHeader."Expected Receipt Date");
        TempPurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchMatrixHeader."Matrix Recording Type");

        if not LotIsMulticolourLot then
            if LotCode <> '' then
                TempPurchaseOrderMatrixEntry.SetRange("Matrix Recording Value", LotCode);

        if not TempPurchaseOrderMatrixEntry.IsEmpty() then
            TempPurchaseOrderMatrixEntry.DeleteAll(false);

        TempPurchaseOrderMatrixEntry.Reset();
    end;


    /// <summary>
    /// Calculates the total ranking for all location lines
    /// </summary>
    /// <param name="TempPurchMatrixLine">Temporary purchase matrix line to get context from</param>
    /// <returns>The sum of all location rankings</returns>
    local procedure CalcRankingTotal(var TempPurchMatrixLine: Record "Purch Matrix Line" temporary): Integer
    var
        TempPurchMatrixLine2: Record "Purch Matrix Line" temporary;
    begin
        TempPurchMatrixLine2.Copy(TempPurchMatrixLine, true);

        TempPurchMatrixLine2.Reset();
        TempPurchMatrixLine2.SetRange("Line Type", TempPurchMatrixLine2."Line Type"::Location);
        TempPurchMatrixLine2.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempPurchMatrixLine2.SetRange("Size Run", TempPurchMatrixLine."Size Run");
        TempPurchMatrixLine2.SetRange("Expected Receipt Date", TempPurchMatrixLine."Expected Receipt Date");
        TempPurchMatrixLine2.SetRange("Matrix Recording Type", TempPurchMatrixLine."Matrix Recording Type");
        TempPurchMatrixLine2.CalcSums("Location Ranking");

        exit(TempPurchMatrixLine2."Location Ranking");
    end;
}