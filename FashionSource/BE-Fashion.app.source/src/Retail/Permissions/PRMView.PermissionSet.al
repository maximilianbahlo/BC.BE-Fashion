namespace BeTerna.Fashion.Retail;

permissionset 5079370 "PRM - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Price Management, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Posted Price Mgt Dtl Ln" = R,
        tabledata "BET FN Posted Price Mgt Header" = R,
        tabledata "BET FN Posted Price Mgt Ln" = R,
        tabledata "BET FN Price Mgt Date" = R,
        tabledata "BET FN Price Mgt Detail Line" = R,
        tabledata "BET FN Price Mgt Entry" = R,
        tabledata "BET FN Price Mgt Header" = R,
        tabledata "BET FN Price Mgt Line" = R,
        tabledata "BET FN Price Notif. Entry" = R;
}