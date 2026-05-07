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

permissionset 5138653 "FN Admin, Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Admin, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "FN Core - Setup",
        "FN Consi - Setup",
        "FN CRM - Setup",
        "FN EDI - Setup",
        "FN Intercomp - Setup",
        "FN Inventory - Setup",
        "FN Manufact - Setup",
        "FN PDM - Setup",
        "FN Planning - Setup",
        "FN Pricing - Setup",
        "FN Purchase - Setup",
        "FN Retail - Setup",
        "FN Sales - Setup",
        "FN Whse - Setup",
        "D365 RM SETUP",
        "D365 FA, SETUP",
        "D365 IC, SETUP",
        "D365 HR, SETUP",
        "D365 INV, SETUP",
        "D365 Fin Cons Setup",
        "D365 JOBS, SETUP",
        "D365 WHSE, SETUP",
        "D365 COSTACC, SETUP",
        "D365 ASSEMBLY, SETUP",
        "D365PREM SMG, SETUP",
        "D365 SETUP";
}