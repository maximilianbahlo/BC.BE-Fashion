namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Consignment;
using BeTerna.Fashion.CRM;
using Beterna.Fashion.EDI;
using BeTerna.Fashion.Intercompany;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Manufactoring;
using BeTerna.Fashion.PDM;
using BeTerna.Fashion.Planning;
using BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Purchase;
using BeTerna.Fashion.Retail;
using BeTerna.Fashion.Sales;
using BeTerna.Fashion.Warehouse;

permissionset 5138652 "FN Admin, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Admin, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Admin, View",
        "FN Core - Edit",
        "FN Consi - Edit",
        "FN CRM - Edit",
        "FN EDI - Edit",
        "FN Intercomp - Edit",
        "FN Inventory - Edit",
        "FN Manufact - Edit",
        "FN PDM - Edit",
        "FN Planning - Edit",
        "FN Pricing - Edit",
        "FN Purchase - Edit",
        "FN Retail - Edit",
        "FN Sales - Edit",
        "FN Whse - Edit";
}