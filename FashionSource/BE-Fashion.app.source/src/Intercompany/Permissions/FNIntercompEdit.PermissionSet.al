namespace BeTerna.Fashion.Intercompany;

permissionset 5079255 "FN Intercomp - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'BE-terna Fashion Intercompany, Edit';
    IncludedPermissionSets = "FN Intercomp - View";
    Permissions =
        tabledata "BET FN Intercompany Cue" = RIMD,
        tabledata "BET FN IC Inbox Item Chrg" = RIMD,
        tabledata "BET FN IC Outbx Item Chrg" = RIMD;
}