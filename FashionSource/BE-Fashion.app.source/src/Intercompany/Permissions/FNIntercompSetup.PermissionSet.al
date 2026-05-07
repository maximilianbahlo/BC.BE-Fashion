namespace BeTerna.Fashion.Intercompany;

permissionset 5079256 "FN Intercomp - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Intercompany, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Intercompany Setup" = RIMD;
}