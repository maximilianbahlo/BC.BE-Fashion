namespace BeTerna.Fashion.Sales;

permissionset 5079459 "ACC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Agent Commission, Setup', MaxLength = 30;
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN Commission" = RIMD,
        tabledata "BET FN Commission Setup" = RIMD;
#pragma warning restore AL0432
}