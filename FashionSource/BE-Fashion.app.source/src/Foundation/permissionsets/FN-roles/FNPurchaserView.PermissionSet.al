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

permissionset 5138637 "FN Purchaser, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Purchaser, View', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "FN Core - View",
        "Gen-Purch - View",
        "MDA-Purch - View",
        "MDA-Item - View",
        "MDA-PDM - View",
        "FN Pricing - View",
        "POP - View",
        "ORP - View",
        "LSD - View",
        "WRB - View",
        "WRC - View",
        "QAG - View",
        "WRT - View",
        "POC - View",
        "POS - View",
        "Gen-EDI - View",
        "EIB - View",
        "EID - View",
        "EIP - View",
        "EIR - View",
        "EOI - View",
        "EOS - View",
        "EMP - View",
        "EXP - View",
        "InvStat - View",
        "InvPost - View",
        "D365 PURCH DOC, EDIT",
        "D365 WHSE, VIEW",
        "D365 VENDOR, VIEW",
        "Process Chain View";
}