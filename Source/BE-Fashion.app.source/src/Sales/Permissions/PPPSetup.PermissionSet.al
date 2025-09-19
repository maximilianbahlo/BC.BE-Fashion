namespace BeTerna.Fashion.Sales;

permissionset 5079462 "PPP - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Picking Proposal, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD,
        tabledata "BET FN Picking Prpsl Bat Setup" = RIMD;
}