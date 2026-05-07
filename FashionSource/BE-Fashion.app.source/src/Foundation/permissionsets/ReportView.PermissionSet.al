namespace BeTerna.Fashion.Foundation;

permissionset 5079224 "Report - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Reports, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Print Container Setup" = R,
        tabledata "BET FN Print Matrix Container" = R,
        tabledata "BET FN Print Matrix Cntr Ent" = R,
        tabledata "BET FN Print Matrix Cntr Hdr" = R;
}