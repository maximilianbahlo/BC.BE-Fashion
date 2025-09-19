namespace BeTerna.Fashion.Foundation;

permissionset 5079224 "Report - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Reports, View';
    Permissions =
        tabledata "BET FN Print Container Setup" = R,
        tabledata "BET FN Print Matrix Container" = R,
        tabledata "BET FN Print Matrix Cntr Ent" = R,
        tabledata "BET FN Print Matrix Cntr Hdr" = R;
}