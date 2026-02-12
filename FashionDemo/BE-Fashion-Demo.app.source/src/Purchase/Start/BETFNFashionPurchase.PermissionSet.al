namespace BeTerna.Fashion.Demo.Purchase;

using Microsoft.Purchases.Vendor;
using BeTerna.Fashion.Demo.Pricing;



permissionset 5594408 "BET FN Fashion Purchase"
{
    Access = Internal;
    Assignable = false;
    Caption = 'BET FN Fashion Purchase';

    Permissions =
                    codeunit "BE-Fashion Purchase Impl" = x,
                    codeunit "Create Vendor" = x,
                    codeunit "Vendor Name Labels" = x,
                    codeunit "Vendor No/Colour Labels" = x,
                    codeunit "Create Inventory for Item" = x,
                    codeunit "Create Agencies Assg." = x,
                    codeunit "Purchase No. Series Setup" = x,
                    codeunit "Purchase Setup Steps" = x,
                    codeunit "Contact Labels" = x,
                    codeunit "Create Branch Ranking" = x,
                    codeunit "Purchase General Labels" = x,
                    codeunit "Modify Fashion Item Vendor" = x,
                    codeunit "Create Factories Assg." = x,
                    codeunit "Create Over Receipt" = x,
                    codeunit "Create Suppl. Condition" = x,
                    codeunit "FD Create Vendor Colour" = x,
                    codeunit "Update FN Setup 4 Pricing" = x,
                    codeunit "FD Create Vendor Oversize" = x,
                    codeunit "Create Vendor Colour Assign" = x,
                    tabledata "BET FN Vendor Colours Assigned" = rimd,
                    tabledata "Vendor" = rimd;

}