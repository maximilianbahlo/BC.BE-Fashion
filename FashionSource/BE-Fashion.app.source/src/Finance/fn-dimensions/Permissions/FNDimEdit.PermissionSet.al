namespace BeTerna.Fashion.Dimensions;

permissionset 5079252 "FN Dim - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Dimension, Edit', MaxLength = 30;
    IncludedPermissionSets = "FN Dim - View";
    Permissions =
        tabledata "BET FN Fashion Default Dim" = RIMD,
        tabledata "BET FN Fashion Dimension 1" = RIMD,
        tabledata "BET FN Fashion Dimension 2" = RIMD,
        tabledata "BET FN Fashion Dimension 3" = RIMD,
        tabledata "BET FN Fashion Dimension 4" = RIMD,
        tabledata "BET FN Fashion Dimension 5" = RIMD,
        tabledata "BET FN Fashion Dimension 6" = RIMD,
        tabledata "BET FN Fashion Dimension 7" = RIMD,
        tabledata "BET FN Fashion Dimension 8" = RIMD,
        tabledata "BET FN Fashion Dimension 9" = RIMD,
        tabledata "BET FN Fashion Dimension 10" = RIMD;
}