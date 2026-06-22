namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;

codeunit 5618869 MatrixDistributionDefaultImpl implements IMatrixDistribution
{
    Access = Internal;

    /// <summary>
    /// Default implementation that should not be used - throws an error
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header with distribution settings</param>
    /// <param name="TempPurchMatrixLine">Temporary purchase order matrix lines</param>
    /// <param name="RecordVariant">Variant record containing item lots or variants</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    /// <param name="DistributeByWeightStep">The step of the weight distribution process</param>
    procedure Distribute(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; RecordVariant: Variant; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; DistributeByWeightStep: Enum "Distribute By Weight Step")
    begin
        Error(TheDefaultImplementationOfTheMatrixDistributionMustNotBeUsedErr);
    end;

    /// <summary>
    /// Default implementation that should not be used - throws an error
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header</param>
    /// <param name="SizeRunCode">The size run code, can be empty if no size run should be filtered</param>
    /// <param name="ColourCode">The colour code to clear the data for</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemColours(PurchMatrixHeader: Record "Purch Matrix Header"; SizeRunCode: Code[10]; ColourCode: Code[35]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        Error(TheDefaultImplementationOfTheMatrixDistributionMustNotBeUsedErr);
    end;

    /// <summary>
    /// Default implementation that should not be used - throws an error
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="BETFNLotLine">The item lot line record</param>
    /// <param name="ItemLotCode">The item lot code to clear the data for</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var BETFNLotLine: Record "BET FN Lot Line"; ItemLotCode: Code[10]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        Error(TheDefaultImplementationOfTheMatrixDistributionMustNotBeUsedErr);
    end;

    var
        TheDefaultImplementationOfTheMatrixDistributionMustNotBeUsedErr: Label 'The default implementation of the matrix distribution interface must not be used.';

}