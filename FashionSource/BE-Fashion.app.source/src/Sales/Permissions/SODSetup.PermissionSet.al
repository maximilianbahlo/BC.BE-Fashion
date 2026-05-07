namespace BeTerna.Fashion.Sales;

permissionset 5079456 "SOD - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order Dist., Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}