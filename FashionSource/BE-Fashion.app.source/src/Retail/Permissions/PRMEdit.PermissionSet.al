namespace BeTerna.Fashion.Retail;

permissionset 5079371 "PRM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Price Management, Edit', MaxLength = 30;
    IncludedPermissionSets = "PRM - View";
    Permissions =
        tabledata "BET FN Posted Price Mgt Dtl Ln" = Rimd,
        tabledata "BET FN Posted Price Mgt Header" = Rimd,
        tabledata "BET FN Posted Price Mgt Ln" = Rimd,
        tabledata "BET FN Price Mgt Date" = Rimd,
        tabledata "BET FN Price Mgt Header" = RIMD,
        tabledata "BET FN Price Mgt Line" = RIMD,
        tabledata "BET FN Price Mgt Detail Line" = Rimd,
        tabledata "BET FN Price Mgt Entry" = Rimd,
        tabledata "BET FN Price Notif. Entry" = Rimd;
}