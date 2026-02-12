namespace BeTerna.Fashion.Sales;

permissionset 5079459 "ACC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Agent Commission, Setup';
    Permissions =
        tabledata "BET FN Commission Setup" = Rimd,
        tabledata "BET FN Commission" = Rimd;
}