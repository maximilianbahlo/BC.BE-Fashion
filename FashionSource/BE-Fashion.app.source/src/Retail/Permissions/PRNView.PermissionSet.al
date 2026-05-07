namespace BeTerna.Fashion.Retail;

permissionset 5079373 "PRN - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Price Notification, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Price Notif. Entry" = R;
}