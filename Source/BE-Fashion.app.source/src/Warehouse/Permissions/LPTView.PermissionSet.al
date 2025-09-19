namespace BeTerna.Fashion.Warehouse;

permissionset 5079487 "LPT - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Label Print, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Label Print Job Header" = R,
        tabledata "BET FN Label Print Job Line" = R,
        tabledata "BET FN Label Print Job Trkg Ln" = R,
        tabledata "BET FN Label Prt Job Item Fltr" = R;
}