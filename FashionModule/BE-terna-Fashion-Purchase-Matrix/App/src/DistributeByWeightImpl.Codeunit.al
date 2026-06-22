namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;

codeunit 5618867 DistributeByWeightImpl implements IMatrixDistribution
{
    Access = Public;

    /// <summary>
    /// Suggests a distribution for all locations and item lots using weight-based distribution
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header with distribution settings</param>
    /// <param name="TempPurchMatrixLine">Temporary purchase order matrix lines</param>
    /// <param name="RecordVariant">Variant record containing item lots or variants</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    /// <param name="DistributeByWeightStep">The distribution step to execute</param>
    procedure Distribute(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; RecordVariant: Variant; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; DistributeByWeightStep: Enum "Distribute By Weight Step")
    var
        DistributeByWeight: Codeunit DistributeByWeight;
    begin
        DistributeByWeight.Distribute(PurchMatrixHeader, TempPurchMatrixLine, RecordVariant, TempPurchaseOrderMatrixEntry, DistributeByWeightStep);
    end;

    /// <summary>
    /// Clears any calculated distribution data
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header</param>
    /// <param name="SizeRunCode">The size run code, can be empty if no size run should be filtered</param>
    /// <param name="ColourCode">The colour code to clear the data for. The data is cleared for all colours if empty</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemColours(PurchMatrixHeader: Record "Purch Matrix Header"; SizeRunCode: Code[10]; ColourCode: Code[35]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        DistributeByWeight: Codeunit DistributeByWeight;
    begin
        DistributeByWeight.ClearDistributionDataForItemColours(PurchMatrixHeader, SizeRunCode, ColourCode, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Clears any calculated distribution data for item lots using weight-based distribution
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="BETFNLotLine">The item lot line record</param>
    /// <param name="LotCode">The item lot code to clear the data for</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var BETFNLotLine: Record "BET FN Lot Line"; LotCode: Code[10]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        DistributeByWeight: Codeunit DistributeByWeight;
    begin
        DistributeByWeight.ClearDistributionDataForItemLots(PurchMatrixHeader, BETFNLotLine, LotCode, TempPurchaseOrderMatrixEntry);
    end;

}