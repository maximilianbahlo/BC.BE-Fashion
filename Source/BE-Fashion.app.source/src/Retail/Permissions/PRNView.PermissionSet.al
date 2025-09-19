namespace BeTerna.Fashion.Retail;

permissionset 5079373 "PRN - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Price Notification, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Price Notif. Entry" = R;
}