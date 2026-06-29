namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Pricing;
using BeTerna.Fashion.Demo.Sales;
using Microsoft.Purchases.Vendor;



permissionset 5594408 "Fashion Purchase Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Purchase Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Purchase Impl" = x,
        codeunit "Contact Labels" = x,
        codeunit "Create Agencies Assg." = x,
        codeunit "Create Brand Assignment" = x,
        codeunit "Create Branch Ranking" = x,
        codeunit "Create Container Types" = x,
        codeunit "Create Factories Assg." = x,
        codeunit "Create Inventory for Item" = x,
        codeunit "Create Item Category Vendor" = x,
        codeunit "Create Over Receipt" = x,
        codeunit "Create Purchase Orders" = x,
        codeunit "Create Suppl. Condition" = x,
        codeunit "Create Vendor" = x,
        codeunit "Create Vendor Colour Assign" = x,
        codeunit "FD Create Vendor Colour" = x,
        codeunit "FD Create Vendor Oversize" = x,
        codeunit "Modify Fashion Item Vendor" = x,
        codeunit "PurchOrder WhseRcpt Labels" = x,
        codeunit "Purchase General Labels" = x,
        codeunit "Purchase No. Series Setup" = x,
        codeunit "Purchase Setup Steps" = x,
        codeunit "Create Whse Receipts" = x,
        codeunit "Update FN Setup 4 Pricing" = x,
        codeunit "Vendor Name Labels" = x,
        codeunit "Vendor No/Colour Labels" = x,
        tabledata "BET FN Brands Assigned" = rimd,
        tabledata "BET FN Item Category Vendor" = rimd,
        tabledata "BET FN Vendor Colours Assigned" = rimd,
        tabledata "Vendor" = rimd;

}
