namespace BeTerna.Fashion.Consignment;

permissionset 5079244 "FN Consi - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Cosignment, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Vendor Consgt Condition" = RIMD;
}