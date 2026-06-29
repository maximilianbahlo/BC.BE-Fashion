namespace BeTerna.Fashion.Demo.Consi;

using BeTerna.Fashion.Demo.Purchase;

permissionset 5594406 "Fashion Consignment Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Consignment Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Consignment Impl" = x,
        codeunit "Create Consignment Item" = x,
        codeunit "Create Purchase Orders" = x,
        codeunit "Mod Item Category Postinggrp" = x,
        tabledata "BET FN Order Type" = rimd,
        tabledata "BET FN Vendor Consgt Condition" = rimd;
}