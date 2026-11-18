namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Warehouse.Setup;

permissionset 5594403 "Fashion Warehouse Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Warehouse Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Warehouse Impl" = X,
        codeunit "Create Deficiency" = X,
        codeunit "Create Quality Check" = X,
        codeunit "Create Shipping Unit" = X,
        codeunit "Create Warehouse No Series" = X,
        codeunit "Fashion Warehouse Demo Setup" = X,
        codeunit "Warehouse Labels" = X,
        tabledata "BET FN Quality Check Criteria" = RIMD,
        tabledata "BET FN Quality Check Rating" = RIMD,
        tabledata "BET FN Quality Check Setup" = RIMD,
        tabledata "BET FN Quality Check Type" = RIMD,
        tabledata "BET FN Quality Check Type Crit" = RIMD,
        tabledata "BET FN Scan Check Source Table" = RIMD,
        tabledata "Warehouse Setup" = RIMD;

}