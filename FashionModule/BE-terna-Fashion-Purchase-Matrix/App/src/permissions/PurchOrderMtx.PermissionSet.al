namespace BeTerna.Fashion.Purchase.OrderMatrix;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using BeTerna.Fashion.Purchase.OrderMatrix.Subscriber;

permissionset 5618863 "Purch Order Mtx"
{
    Access = Public;
    Assignable = true;

    Caption = 'Purchase Order Matrix', MaxLength = 30;
    Permissions =
        tabledata "Purch Matrix Header" = RIMD,
        tabledata "Purch Matrix Line" = RIMD,
        tabledata "Purchase Order Matrix Entry" = RIMD,
        tabledata "Purchase Order Matrix Setup" = RIM,
        tabledata "Item Distr. Creation Type" = RIMD,
        table "Purch Matrix Header" = X,
        table "Purch Matrix Line" = X,
        table "Purchase Order Matrix Entry" = X,
        table "Purchase Order Matrix Setup" = X,
        table "Item Distr. Creation Type" = X,
        query "Purchase Order Matrix Item Lot" = X,
        codeunit "C6620 CopyDocumentMgt EH" = X,
        codeunit "T5618871PurchMatrixSourceType" = X,
        codeunit "C5079320 ItemDistrMgt EH" = X,
        codeunit "C415 ReleasePurchaseDoc EH" = X,
        codeunit "T5618870PurchMatrixSourceType" = X,
        codeunit "T5618869PurchMatrixSourceType" = X,
        codeunit "PurchMatrixSourceTypeDefImpl" = X,
        codeunit "Purchase Order Matrix Install" = X,
        codeunit "PurchMatrixResetImpl" = X,
        codeunit "FPurchMatrixReset" = X,
        codeunit "Upgrade Trigger Mgt." = X,
        codeunit "T39 PurchaseLine EH" = X,
        codeunit "CreateMatrixDataItemSize" = X,
        codeunit "CreateMatrixDataItemSizeImpl" = X,
        codeunit "Purch Order Matrix Item Size" = X,
        codeunit "CreateMatrixDataItemLot" = X,
        codeunit "Create Matrix Data Mgt." = X,
        codeunit "Purch Order Matrix Item Lot" = X,
        codeunit "Purchase Order Matrix Mgt" = X,
        codeunit "Purch Order Matrix Shift Mgt" = X,
        codeunit "MatrixDistributionDefaultImpl" = X,
        codeunit "FillDistFromMatrixItemSizeImpl" = X,
        codeunit "CreateMatrixDataDefaultImpl" = X,
        codeunit "FillDistFromMatrixItemSize" = X,
        codeunit "CreateMatrixDataItemLotImpl" = X,
        codeunit "FillDistFromMatrixItemLotImpl" = X,
        codeunit "FillDistFromMatrixItemLot" = X,
        codeunit "DistributeByWeight" = X,
        codeunit "T38PurchaseHeaderEH" = X,
        codeunit "DistributeByWeightImpl" = X,
        codeunit "Purch Matrix Init Helper" = X,
        codeunit "Purch Matrix Dist Helper" = X,
        codeunit "FillDistFromMatrixDefImpl" = X,
        codeunit "FPurchMatrixSourceType" = X,
        codeunit "POM Error Helper" = X,
        codeunit "T38PurchMatrixSourceType" = X,
        codeunit "T39PurchMatrixSourceType" = X,
        page "Purch Order Item Size Matrix" = X,
        page "Purch Order Item Lot Matrix" = X,
        page "Default Lot Factbox" = X,
        page "Item Distr. Creation Types" = X,
        page "Purchase Order Matrix Entries" = X,
        page "Purchase Order Matrix Lines" = X,
        page "Purch Matrix" = X,
        page "Purchase Order Matrix Setup" = X,
        page "Item Lot Factbox" = X,
        page "Purch Order Matrix Rec Locks" = X,
        page "Purch Matrix Headers" = X,
        page "Purch Matrix Lines" = X;
}
