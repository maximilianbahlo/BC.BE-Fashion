namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;

interface IMatrixDistribution
{
    Access = Public;

    /// <summary>
    /// suggests a distribution for all locations and item lots
    /// </summary>
    /// <param name="PurchMatrixHeader">the matrix parameters</param>
    /// <param name="TempPurchMatrixLine">the temporary purchase order matrix lines</param>
    /// <param name="RecordVariant">the temporary item lots, that are used in the matrix</param>
    /// <param name="TempPurchaseOrderMatrixEntry">the temporary purchase order matrix entries</param>
    /// <param name="DistributeByWeightStep">the step of the distribution by weight process</param>
    procedure Distribute(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; RecordVariant: Variant; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; DistributeByWeightStep: Enum "Distribute By Weight Step");

    /// <summary>
    /// clears any calculated distribution data
    /// </summary>
    /// <param name="PurchMatrixHeader">the matrix parameters</param>
    /// <param name="SizeRunCode">the size run code, can be empty if no size run should be filtered</param>
    /// <param name="TempPurchaseOrderMatrixEntry">the temporary purchase order matrix entries</param>
    /// <param name="ColourCode">The colour code to clear the data for. The data is cleared for all colours of the given item if this parameter is empty.</param>
    procedure ClearDistributionDataForItemColours(PurchMatrixHeader: Record "Purch Matrix Header"; SizeRunCode: Code[10]; ColourCode: Code[35]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary);

    /// <summary>
    /// clears any calculated distribution data for item lots using the configured distribution type.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="BETFNLotLine">The item lot line record</param>
    /// <param name="LotCode">The item lot code to clear the data for</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var BETFNLotLine: Record "BET FN Lot Line"; LotCode: Code[10]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary);
}