namespace BeTerna.Fashion.PDM;

permissionset 5079408 "SDM - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Style Description, Setup';
    Permissions =
        tabledata "BET FN PDM Setup" = RIMD,
        tabledata "BET FN Property Template" = RIMD,
        tabledata "BET FN Property Template Line" = RIMD;
}