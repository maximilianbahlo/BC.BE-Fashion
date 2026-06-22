namespace BeTerna.Fashion.Purchase.OrderMatrix;

using BeTerna.Fashion.Inventory.Lot.Document;

permissionset 5618864 "Purch Order Mtx Adm"
{
    Access = Public;
    Assignable = true;
    IncludedPermissionSets = "Purch Order Mtx";

    Caption = 'Purchase Order Matrix Admin', MaxLength = 30;

    Permissions =
        tabledata "Purch Order Matrix Rec Lock" = RIMD,
        table "Purch Order Matrix Rec Lock" = X;
}
