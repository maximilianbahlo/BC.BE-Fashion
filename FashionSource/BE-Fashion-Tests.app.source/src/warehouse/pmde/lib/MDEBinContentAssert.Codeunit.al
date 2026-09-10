namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Warehouse.Structure;

/// <summary>
/// This codeunit centralizes bin content verification for MDE tests.
///
/// Bin quantity checks are repeated across every MDE movement test, and the
/// "no Bin Content record at all" case has to be treated as quantity zero rather
/// than as a failed lookup - keeping that in one place stops each test from
/// re-implementing it.
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92137 MDEBinContentAssert
{
    Access = Public;

    var
        Assert: Codeunit Assert;
        WrongBinQuantityErr: Label 'Unexpected quantity on bin "%1" for item "%2", variant "%3".', Comment = '%1 = bin code, %2 = item no., %3 = variant code';

    /// <summary>
    /// Verifies the quantity of an item variant on a bin. A missing Bin Content
    /// record counts as quantity zero.
    /// </summary>
    /// <param name="LocationCode">Location of the bin.</param>
    /// <param name="BinCode">Bin to check.</param>
    /// <param name="ItemNo">Item to check.</param>
    /// <param name="VariantCode">Variant to check.</param>
    /// <param name="ExpectedQuantity">The expected quantity.</param>
    procedure AssertBinQuantity(LocationCode: Code[10]; BinCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; ExpectedQuantity: Decimal)
    var
        BinContent: Record "Bin Content";
        ActualQuantity: Decimal;
    begin
        ActualQuantity := 0;

        BinContent.Reset();
        BinContent.SetRange("Location Code", LocationCode);
        BinContent.SetRange("Bin Code", BinCode);
        BinContent.SetRange("Item No.", ItemNo);
        BinContent.SetRange("Variant Code", VariantCode);
        if BinContent.FindFirst() then begin
            BinContent.CalcFields(Quantity);
            ActualQuantity := BinContent.Quantity;
        end;

        Assert.AreEqual(
            ExpectedQuantity,
            ActualQuantity,
            StrSubstNo(WrongBinQuantityErr, BinCode, ItemNo, VariantCode));
    end;
}
