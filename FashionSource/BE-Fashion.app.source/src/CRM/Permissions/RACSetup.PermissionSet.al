namespace BeTerna.Fashion.CRM;

permissionset 5079301 "RAC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Retail Action, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}