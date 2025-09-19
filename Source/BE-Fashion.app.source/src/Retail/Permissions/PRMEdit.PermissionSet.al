namespace BeTerna.Fashion.Retail;

permissionset 5079371 "PRM - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Price Management, Edit';
    IncludedPermissionSets = "PRM - View";
    Permissions =
        tabledata "BET FN Posted Price Mgt Dtl Ln" = Rimd,
        tabledata "BET FN Posted Price Mgt Header" = Rimd,
        tabledata "BET FN Posted Price Mgt Ln" = Rimd,
        tabledata "BET FN Price Mgt Date" = Rimd,
        tabledata "BET FN Price Mgt Header" = RIMD,
        tabledata "BET FN Price Mgt Line" = RIMD,
        tabledata "BET FN Price Mgt Detail Line" = RIMD,
        tabledata "BET FN Price Mgt Entry" = Rimd,
        tabledata "BET FN Price Notif. Entry" = Rimd;
}