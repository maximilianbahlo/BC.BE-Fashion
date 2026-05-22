namespace BeTerna.Fashion.Intercompany;

permissionset 5079255 "FN Intercomp - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Intercompany, Edit', MaxLength = 30;
    IncludedPermissionSets = "FN Intercomp - View";
    Permissions =
        tabledata "BET FN IC Inbox Item Chrg" = RIMD,
        tabledata "BET FN IC Outbx Item Chrg" = RIMD,
        tabledata "BET FN Intercompany Cue" = RIMD;
}