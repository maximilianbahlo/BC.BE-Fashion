namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Purchases.Document;

/// <summary>
/// Helper codeunit for distribution pre-checks and purchase-order split primitives.
/// </summary>
/// <remarks>
/// Contains low-level validation and lookup routines used by distribution orchestration.
/// </remarks>
codeunit 5618901 "Purch Matrix Dist Helper"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Distribution Line Purch" = R,
        tabledata "Purchase Header" = R,
        tabledata "Purchase Line" = R;

    internal procedure ValidateSourcePurchaseHeaderForStoreDistribution(BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; var SourcePurchaseHeader: Record "Purchase Header")
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not SourcePurchaseHeader.Get(SourcePurchaseHeader."Document Type"::Order, BETFNDistributionHdrPurch."Source Document No.") then
            POMErrorHelper.ThrowPurchaseHeaderNotFoundError(SourcePurchaseHeader."Document Type"::Order, BETFNDistributionHdrPurch."Source Document No.");

        SourcePurchaseHeader.TestField(Status, SourcePurchaseHeader.Status::Released);
    end;

    internal procedure EnsureNoNegativeQuantitiesForStoreDistribution(BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch")
    var
        BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch";
        NegativeQuantitiesNotAllowedErr: Label 'Negative quantities not allowed in distribution.\Change order quantities in distribution %1.', Comment = '%1 distribution no.';
    begin
        BETFNDistributionLinePurch.Reset();
        BETFNDistributionLinePurch.SetRange("Distribution No.", BETFNDistributionHdrPurch."No.");
        BETFNDistributionLinePurch.SetRange("Line Type", BETFNDistributionLinePurch."Line Type"::Rest);
        BETFNDistributionLinePurch.SetRange("Minus Qty.", true);

        if not BETFNDistributionLinePurch.IsEmpty() then
            Error(NegativeQuantitiesNotAllowedErr, BETFNDistributionHdrPurch."No.");
    end;

    internal procedure HasDistributionQuantitiesToStore(BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"): Boolean
    var
        BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch";
        BranchRecordRef: RecordRef;
        FieldNo: Integer;
    begin
        BETFNDistributionLinePurch.Reset();
        BETFNDistributionLinePurch.SetRange("Allocation Type", BETFNDistributionHdrPurch."Allocation Type");
        BETFNDistributionLinePurch.SetRange("Distribution No.", BETFNDistributionHdrPurch."No.");
        BETFNDistributionLinePurch.SetRange("Line Type", BETFNDistributionLinePurch."Line Type"::Branch);
        BETFNDistributionLinePurch.SetRange(Stored, false);

        if not BETFNDistributionLinePurch.FindSet(false) then
            exit(false);

        repeat
            BranchRecordRef.GetTable(BETFNDistributionLinePurch);

            for FieldNo := BETFNDistributionLinePurch.FieldNo("Field 1") to BETFNDistributionLinePurch.FieldNo("Field 40") do
                if not this.IsEmptyQuantityValue(Format(BranchRecordRef.Field(FieldNo).Value())) then
                    exit(true);
        until BETFNDistributionLinePurch.Next() = 0;

        exit(false);
    end;

    internal procedure CanCreatePurchaseOrderBySizeAndQty(UsedSize: Code[10]; DistribQty: Code[10]; var QtyToDistribute: Decimal): Boolean
    begin
        if not Evaluate(QtyToDistribute, DistribQty) then
            exit(false);

        exit((QtyToDistribute > 0) and (UsedSize <> ''));
    end;

    internal procedure GetLastPurchaseLineNoForDocument(NewPurchaseHeader: Record "Purchase Header"): Integer
    var
        NewPurchaseLine: Record "Purchase Line";
        LineNo: Integer;
    begin
        NewPurchaseLine.Reset();
        NewPurchaseLine.SetLoadFields("Line No.");
        NewPurchaseLine.SetRange("Document Type", NewPurchaseHeader."Document Type");
        NewPurchaseLine.SetRange("Document No.", NewPurchaseHeader."No.");
        NewPurchaseLine.ReadIsolation := NewPurchaseLine.ReadIsolation::UpdLock;

        if NewPurchaseLine.FindLast() then
            LineNo := NewPurchaseLine."Line No.";

        exit(LineNo);
    end;

    local procedure IsEmptyQuantityValue(QtyText: Text): Boolean
    begin
        exit(QtyText in ['', '0']);
    end;
}
