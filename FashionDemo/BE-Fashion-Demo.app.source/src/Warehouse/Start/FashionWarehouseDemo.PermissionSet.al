namespace BeTerna.Fashion.Demo.Warehouse;

using Microsoft.Warehouse.Setup;

permissionset 5594403 "Fashion Warehouse Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Warehouse Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Warehouse Impl" = X,
        codeunit "Create Deficiency" = X,
        codeunit "Create Warehouse No Series" = X,
        codeunit "Fashion Warehouse Demo Setup" = X,
        codeunit "Warehouse Labels" = X,
        tabledata "Warehouse Setup" = RIMD;

}