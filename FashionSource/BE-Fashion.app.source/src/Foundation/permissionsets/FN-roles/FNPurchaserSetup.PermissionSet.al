namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.EDI;
using BeTerna.Fashion.Inventory;
using BeTerna.Fashion.PDM;
using BeTerna.Fashion.Pricing;
using BeTerna.Fashion.Purchase;
using BeTerna.Fashion.Retail;
using BeTerna.Fashion.Warehouse;
using BeTerna.PDM.ProcessChain;

permissionset 5138640 "FN Purchaser, Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Purchaser, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "FN Base",
        "Gen-Purch - Setup",
        "MDA-Purch - Setup",
        "MDA-Item - Setup",
        "MDA-PDM - Setup",
        "FN Pricing - Setup",
        "POP - Setup",
        "ORP - Setup",
        "LSD - Setup",
        "WRB - Setup",
        "WRT - Setup",
        "POC - Setup",
        "POS - Setup",
        "Gen-EDI - Setup",
        "EIB - Setup",
        "EID - Setup",
        "EIP - Setup",
        "EIR - Setup",
        "EOI - Setup",
        "EOS - Setup",
        "Process Chain Setup"
;
}