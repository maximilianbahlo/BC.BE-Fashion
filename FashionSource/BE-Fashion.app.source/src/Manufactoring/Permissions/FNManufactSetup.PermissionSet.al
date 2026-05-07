namespace BeTerna.Fashion.Manufactoring;

permissionset 5079265 "FN Manufact - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Manufacturing, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}