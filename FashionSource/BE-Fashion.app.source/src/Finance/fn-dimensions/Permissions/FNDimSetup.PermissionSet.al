namespace BeTerna.Fashion.Dimensions;

permissionset 5079253 "FN Dim - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Dimension, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Dimensions" = RIMD,
        tabledata "BET FN Fashion Setup" = RIMD;
}