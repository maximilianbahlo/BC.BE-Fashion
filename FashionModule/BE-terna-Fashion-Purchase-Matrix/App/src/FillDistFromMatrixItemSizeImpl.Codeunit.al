namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using Microsoft.Purchases.Document;

codeunit 5618876 FillDistFromMatrixItemSizeImpl implements IFillDistributionFromMatrix
{
    Access = Public;

    /// <summary>
    /// Copies the matrix entries to the item distribution temporary record based on the purchase header information. This function retrieves the relevant matrix entries for the items in the purchase order and populates the provided temporary record with the necessary data to facilitate the creation of item distributions. The copied data typically includes details about item sizes and quantities that are essential for accurate distribution management in the context of purchase orders.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header record containing information about the purchase order.</param>
    /// <param name="TempBETFNDistributionHdrPurch">The temporary record for distribution header purchases.</param>
    procedure CopyMatrixEntriesToItemDistribution(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        FillDistFromMatrixItemSize: Codeunit FillDistFromMatrixItemSize;
    begin
        FillDistFromMatrixItemSize.CopyMatrixEntriesToItemDistribution(PurchaseHeader, TempBETFNDistributionHdrPurch);
    end;

    /// <summary>
    /// Creates item distributions from the purchase order based on the item sizes defined in the purchase order matrix. This function takes the purchase header and a temporary record for distribution header purchases, and generates the necessary item distribution records that reflect the quantities and sizes specified in the purchase order matrix. The generated distributions can then be used for inventory management and fulfillment processes related to the purchase order.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header record containing information about the purchase order.</param>
    /// <param name="TempBETFNDistributionHdrPurch">The temporary record for distribution header purchases.</param>
    procedure CreateDistributionsFromPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        FillDistFromMatrixItemSize: Codeunit FillDistFromMatrixItemSize;
    begin
        FillDistFromMatrixItemSize.CreateDistributionsFromPurchaseOrder(PurchaseHeader, TempBETFNDistributionHdrPurch);
    end;

    /// <summary>
    /// Stores the item distributions from the purchase order matrix into the provided temporary record. This function is responsible for taking the distribution data that has been generated based on the item sizes in the purchase order matrix and storing it in a temporary table that can be used for further processing, such as creating distribution records or performing calculations related to inventory and purchasing. The temporary record typically contains information about the distribution of items based on their sizes, which is essential for managing inventory and fulfilling purchase orders accurately.
    /// </summary>
    /// <param name="TempBETFNDistributionHdrPurch">The temporary record to store the item distributions.</param>
    procedure StoreItemDistributions(var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        FillDistFromMatrixItemSize: Codeunit FillDistFromMatrixItemSize;
    begin
        FillDistFromMatrixItemSize.StoreItemDistributions(TempBETFNDistributionHdrPurch);
    end;
}