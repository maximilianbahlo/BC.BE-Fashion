namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.PDM;
using BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Purchase;
using BeTerna.Fashion.Retail;
using BeTerna.Fashion.Warehouse;
using BeTerna.PDM.ProcessChain;
using System.Security.AccessControl;

permissionset 5138639 "FN Purchaser, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Purchaser, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Purchaser, View",
        "Gen-Purch - Edit",
        "MDA-Purch - Edit",
        "MDA-Item - Edit",
        "MDA-PDM - Edit",
        "FN Pricing - Edit",
        "POP - Edit",
        "ORP - Edit",
        "LSD - Edit",
        "WRB - Edit",
        "WRC - Edit",
        "WRT - Edit",
        "POC - Edit",
        "POS - Edit",
        "Gen-EDI - Edit",
        "EIB - Edit",
        "EID - Edit",
        "EIP - Edit",
        "EIR - Edit",
        "EOI - Edit",
        "EOS - Edit",
        "EMP - Edit",
        "EXP - Edit",
        "D365 PURCH DOC, EDIT",
        "D365 PURCH DOC, POST",
        "D365 WHSE, EDIT",
        "D365 VENDOR, EDIT",
        "Process Chain Edit"
    ;
}