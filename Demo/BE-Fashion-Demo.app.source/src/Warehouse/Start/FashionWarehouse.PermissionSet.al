namespace BeTerna.Fashion.Demo.Warehouse;

using Microsoft.Warehouse.Setup;

permissionset 5594403 "Fashion Warehouse"
{
    Access = Internal;
    Assignable = false;
    Caption = 'BET FN Fashion Sales';

    Permissions =
        codeunit "Create Warehouse No Series" = X,
        codeunit "Fashion Warehouse Demo Setup" = X,
        codeunit "Create Deficiency" = X,
        codeunit "Warehouse Labels" = X,
        codeunit "BE-Fashion Warehouse Impl" = X,
        tabledata "Warehouse Setup" = RIMD;

}