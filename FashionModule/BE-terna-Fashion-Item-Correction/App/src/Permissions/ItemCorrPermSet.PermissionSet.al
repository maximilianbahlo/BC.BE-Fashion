namespace BeTerna.Fashion.Inventory.ItemCorrection;

permissionset 5594267 "Item Corr. Perm. Set"
{
    Caption = 'Item Correction Permissions', MaxLength = 30, Locked = true;
    Assignable = true;
    Access = Public;

    Permissions = table "Item Correction Entry" = X,
        query "Item Correction" = X,
        codeunit "Item Correction Facade" = X,
        codeunit "Item Correction Mgt" = X,
        codeunit "Item Correction Event Funcs" = X,
        codeunit "Item Corr. Item Event Sub" = X,
        codeunit "Item Corr. ItemVar Event Sub" = X,
        codeunit "Event Bridge" = X,
        codeunit ItemCorrectionPurchLine = X,
        codeunit ItemCorrectionSalesLine = X,
        codeunit ItemCorrIdentCard = X,
        codeunit ItemCorrItemLedgerEntry = X,
        codeunit ItemCorrJournalLine = X,
        codeunit ItemCorrNonstockItem = X,
        codeunit ItemCorrPhyInvtLedgEntr = X,
        codeunit ItemCorrPostedWhseRctLn = X,
        codeunit ItemCorrPostWhseShptLn = X,
        codeunit ItemCorrPurchCrMemoLine = X,
        codeunit ItemCorrPurchInvLine = X,
        codeunit ItemCorrPurchLnArchive = X,
        codeunit ItemCorrPurchRcptLine = X,
        codeunit ItemCorrRequisitionLine = X,
        codeunit ItemCorrReturnReceiptLn = X,
        codeunit ItemCorrReturnShptLn = X,
        codeunit ItemCorrSalesCrMemoLine = X,
        codeunit ItemCorrSalesInvoiceLn = X,
        codeunit ItemCorrSalesLnArchive = X,
        codeunit ItemCorrSalesShipmentLn = X,
        codeunit ItemCorrStkeepingUnit = X,
        codeunit ItemCorrStockDeprInvt = X,
        codeunit ItemCorrTransferLine = X,
        codeunit ItemCorrTransferRctLine = X,
        codeunit ItemCorrTransferShptLn = X,
        codeunit ItemCorrValueEntry = X,
        codeunit ItemCorrWhReceiptLine = X,
        codeunit ItemCorrWhRecLineMatrix = X,
        codeunit ItemCorrWhShipmentLine = X,
        codeunit ItemCorrPriceListLine = X,
        codeunit ItemCorrPostedPriceMgtLine = X,
        codeunit "Use Item Correction" = X,
        codeunit "Item Corr. Feature OnInstall" = X,
        codeunit "Item Corr. Feature OnUpgrade" = X;
}


