namespace BeTerna.Fashion.Intercompany;

permissionset 5079254 "FN Intercomp - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Intercompany, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN IC Inbox Item Chrg" = R,
        tabledata "BET FN IC Outbx Item Chrg" = R,
        tabledata "BET FN Intercompany Cue" = R,
        tabledata "BET FN Intercompany Setup" = R;
}