namespace BeTerna.Fashion.Inventory.ItemCorrection;

enum 5594263 "Item Correction" implements "Item Correction Document"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "Item Correction Document" = "ItemCorrectionPurchLine";

    value(0; "Purchase Line")
    {
        Caption = 'Purchase Line';
        Implementation = "Item Correction Document" = "ItemCorrectionPurchLine";
    }
    value(1; "Sales Line")
    {
        Caption = 'Sales Line';
        Implementation = "Item Correction Document" = "ItemCorrectionSalesLine";
    }
    value(2; "Journal Line")
    {
        Caption = 'Journal Line';
        Implementation = "Item Correction Document" = "ItemCorrJournalLine";
    }
    value(3; "Identification Card")
    {
        Caption = 'Identification Card';
        Implementation = "Item Correction Document" = "ItemCorrIdentCard";
    }
    value(4; "Requisition Line")
    {
        Caption = 'Requisition Line';
        Implementation = "Item Correction Document" = "ItemCorrRequisitionLine";
    }
    value(5; "Nonstock Item")
    {
        Caption = 'Nonstock Item';
        Implementation = "Item Correction Document" = "ItemCorrNonstockItem";
    }
    value(6; "Transfer Line")
    {
        Caption = 'Transfer Line';
        Implementation = "Item Correction Document" = "ItemCorrTransferLine";
    }
    value(7; "Warehouse Receipt Line")
    {
        Caption = 'Warehouse Receipt Line';
        Implementation = "Item Correction Document" = "ItemCorrWhReceiptLine";
    }
    value(8; "Warehouse Receipt Line Matrix")
    {
        Caption = 'Warehouse Receipt Line Matrix';
        Implementation = "Item Correction Document" = "ItemCorrWhRecLineMatrix";
    }
    value(9; "Warehouse Shipment Line")
    {
        Caption = 'Warehouse Shipment Line';
        Implementation = "Item Correction Document" = "ItemCorrWhShipmentLine";
    }
    value(10; "Stock depr. inventory")
    {
        Caption = 'Stock depr. inventory';
        Implementation = "Item Correction Document" = "ItemCorrStockDeprInvt";
    }
    value(11; "Stockkeeping Unit")
    {
        Caption = 'Stockkeeping Unit';
        Implementation = "Item Correction Document" = "ItemCorrStkeepingUnit";
    }
    value(12; "Item Ledger Entry")
    {
        Caption = 'Item Ledger Entry';
        Implementation = "Item Correction Document" = "ItemCorrItemLedgerEntry";
    }
    value(13; "Value Entry")
    {
        Caption = 'Value Entry';
        Implementation = "Item Correction Document" = "ItemCorrValueEntry";
    }
    value(14; "Physical Inventory Ledger Entry")
    {
        Caption = 'Physical Inventory Ledger Entry';
        Implementation = "Item Correction Document" = "ItemCorrPhyInvtLedgEntr";
    }
    value(15; "Sales Line Archive")
    {
        Caption = 'Sales Line Archive';
        Implementation = "Item Correction Document" = "ItemCorrSalesLnArchive";
    }
    value(16; "Sales Shipment Line")
    {
        Caption = 'Sales Shipment Line';
        Implementation = "Item Correction Document" = "ItemCorrSalesShipmentLn";
    }
    value(17; "Sales Invoice Line")
    {
        Caption = 'Sales Invoice Line';
        Implementation = "Item Correction Document" = "ItemCorrSalesInvoiceLn";
    }
    value(18; "Sales Credit Memo Line")
    {
        Caption = 'Sales Credit Memo Line';
        Implementation = "Item Correction Document" = "ItemCorrSalesCrMemoLine";
    }
    value(19; "Return Receipt Line")
    {
        Caption = 'Return Receipt Line';
        Implementation = "Item Correction Document" = "ItemCorrReturnReceiptLn";
    }
    value(20; "Purchase Line Archive")
    {
        Caption = 'Purchase Line Archive';
        Implementation = "Item Correction Document" = "ItemCorrPurchLnArchive";
    }
    value(21; "Purchase Receipt Line")
    {
        Caption = 'Purchase Receipt Line';
        Implementation = "Item Correction Document" = "ItemCorrPurchRcptLine";
    }
    value(22; "Purchase Invoice Line")
    {
        Caption = 'Purchase Invoice Line';
        Implementation = "Item Correction Document" = "ItemCorrPurchInvLine";
    }
    value(23; "Purchase Credit Memo Line")
    {
        Caption = 'Purchase Credit Memo Line';
        Implementation = "Item Correction Document" = "ItemCorrPurchCrMemoLine";
    }
    value(24; "Return Shipment Line")
    {
        Caption = 'Return Shipment Line';
        Implementation = "Item Correction Document" = "ItemCorrReturnShptLn";
    }
    value(25; "Transfer Shipment Line")
    {
        Caption = 'Transfer Shipment Line';
        Implementation = "Item Correction Document" = "ItemCorrTransferShptLn";
    }
    value(26; "Transfer Receipt Line")
    {
        Caption = 'Transfer Receipt Line';
        Implementation = "Item Correction Document" = "ItemCorrTransferRctLine";
    }
    value(27; "Posted Warehouse Receipt Line")
    {
        Caption = 'Posted Warehouse Receipt Line';
        Implementation = "Item Correction Document" = "ItemCorrPostedWhseRctLn";
    }
    value(28; "Posted Warehouse Shipment Line")
    {
        Caption = 'Posted Warehouse Shipment Line';
        Implementation = "Item Correction Document" = "ItemCorrPostWhseShptLn";
    }
    value(29; "Price List Line")
    {
        Caption = 'Price List Line';
        Implementation = "Item Correction Document" = "ItemCorrPriceListLine";
    }
    value(30; "Posted Price Management Line")
    {
        Caption = 'Posted Price Management Line';
        Implementation = "Item Correction Document" = "ItemCorrPostedPriceMgtLine";
    }
}

