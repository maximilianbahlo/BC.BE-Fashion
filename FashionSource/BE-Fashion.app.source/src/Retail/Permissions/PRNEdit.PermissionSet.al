namespace BeTerna.Fashion.Retail;

permissionset 5079374 "PRN - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Price Notification, Edit', MaxLength = 30;
    IncludedPermissionSets = "PRN - View";
    Permissions =
        tabledata "BET FN Price Notif. Entry" = RMd;
}