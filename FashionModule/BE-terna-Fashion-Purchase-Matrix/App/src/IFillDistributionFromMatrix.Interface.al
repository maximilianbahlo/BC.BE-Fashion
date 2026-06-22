namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using Microsoft.Purchases.Document;

interface IFillDistributionFromMatrix
{
    Access = Public;

    /// <summary>
    /// Copies the matrix distribution to the item distribution. The item distribution is created before. The matrix entries are delete afterwards.
    /// </summary>
    /// <param name="PurchaseHeader">the purchase order</param>
    /// <param name="TempBETFNDistributionHdrPurch">holds all the distribution headers that were created before the procedure is called</param>
    procedure CopyMatrixEntriesToItemDistribution(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary);

    /// <summary>
    /// Method is called before CopyMatrixEntriesToItemDistribution to create and collect the distribution headers and set header data
    /// </summary>
    /// <param name="PurchaseHeader">the purchase order</param>
    /// <param name="TempBETFNDistributionHdrPurch">collects the distribution headers for use in CopyMatrixEntriesToItemDistribution</param>
    procedure CreateDistributionsFromPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary);

    /// <summary>
    /// Store the created item distributions
    /// </summary>
    /// <param name="TempBETFNDistributionHdrPurch">the created item distributions</param>
    procedure StoreItemDistributions(var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary);
}