namespace BeTerna.Fashion.Demo.Manufacturing;

using Microsoft.Inventory.Item;
using Microsoft.Manufacturing.ProductionBOM;
using Microsoft.Manufacturing.Setup;

permissionset 5240882 "BE-Fashion Manufacturing"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Manufacturing Demo', MaxLength = 30;

    Permissions =
        tabledata Item = R,
        tabledata "Manufacturing Setup" = RIM,
        tabledata "BET FN Providing Setup" = RIM,
        tabledata "Production BOM Header" = RIM,
        tabledata "Production BOM Line" = RIM,
        codeunit "BE-Fashion Manufacturing Impl" = X,
        codeunit "Manufacturing No. Series Setup" = X,
        codeunit "Manufacturing Labels" = X,
        codeunit "Create Providing Setup" = X,
        codeunit "Create Manufacturing Setup" = X,
        codeunit "Create Fashion BOM Production" = X,
        codeunit "Create Fashion Assembly BOM" = X;
}