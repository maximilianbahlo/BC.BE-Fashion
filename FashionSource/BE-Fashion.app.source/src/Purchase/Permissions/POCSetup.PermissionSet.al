namespace BeTerna.Fashion.Purchase;

permissionset 5079431 "POC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Component Providing, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Providing Setup" = RIMD;
}