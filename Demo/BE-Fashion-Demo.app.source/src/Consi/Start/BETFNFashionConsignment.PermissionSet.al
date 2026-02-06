namespace BeTerna.Fashion.Demo.Consi;

permissionset 5594406 "BET FN Fashion Consignment"
{
    Access = Internal;
    Assignable = false;
    Caption = 'BET FN Fashion Consignment';

    Permissions =
                    codeunit "Create Consignment Item" = x,
                    codeunit "BE-Fashion Consignment Impl" = x,
                    codeunit "Mod Item Category Postinggrp" = x,
                    tabledata "BET FN Order Type" = rimd,
                    tabledata "BET FN Vendor Consgt Condition" = rimd;
}