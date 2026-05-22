namespace BeTerna.Fashion.PDM;

permissionset 5079407 "SDM - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Style Description, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Model Property" = R,
        tabledata "BET FN PDM Setup" = R,
        tabledata "BET FN Property Definition" = R,
        tabledata "BET FN Property Groups" = R,
        tabledata "BET FN Property Text Class" = R,
        tabledata "BET FN Property Text Header" = R,
        tabledata "BET FN Property Text Line" = R;
}