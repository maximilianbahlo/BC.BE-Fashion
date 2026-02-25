namespace BeTerna.Fashion.Sales;

permissionset 5079459 "ACC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Agent Commission, Setup';
    Permissions =
        tabledata "BET FN Commission Setup" = RIMD,
        tabledata "BET FN Commission" = RIMD;
}