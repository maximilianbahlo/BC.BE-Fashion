namespace BeTerna.Fashion.Dimensions;

permissionset 5079253 "FN Dim - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'BE-terna Fashion Dimension, Setup';
    Permissions =
        tabledata "BET FN Fashion Dimensions" = RIMD,
        tabledata "BET FN Fashion Setup" = RIMD;
}