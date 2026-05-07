namespace BeTerna.Fashion.Sales;

permissionset 5079462 "PPP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Picking Proposal, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd,
        tabledata "BET FN Picking Prpsl Bat Setup" = RIMD;
}