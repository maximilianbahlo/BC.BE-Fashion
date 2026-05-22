namespace BeTerna.Fashion.Sales;

permissionset 5079459 "ACC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Agent Commission, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Commission" = RIMD,
        tabledata "BET FN Commission Setup" = RIMD;
}