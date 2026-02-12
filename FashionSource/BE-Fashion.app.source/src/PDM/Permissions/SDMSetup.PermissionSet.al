namespace BeTerna.Fashion.PDM;

permissionset 5079408 "SDM - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Style Description, Setup';
    Permissions =
        tabledata "BET FN PDM Setup" = Rimd,
        tabledata "BET FN Property Template" = Rimd,
        tabledata "BET FN Property Template Line" = Rimd;
}