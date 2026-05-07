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
using System.Security.AccessControl;

permissionset 5138651 "FN Admin, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Admin, View', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "FN Core - View",
        "FN Consi - View",
        "FN CRM - View",
        "FN EDI - View",
        "FN Intercomp - View",
        "FN Inventory - View",
        "FN Manufact - View",
        "FN PDM - View",
        "FN Planning - View",
        "FN Pricing - View",
        "FN Purchase - View",
        "FN Retail - View",
        "FN Sales - View",
        "FN Whse - View",
        "D365 READ";
}