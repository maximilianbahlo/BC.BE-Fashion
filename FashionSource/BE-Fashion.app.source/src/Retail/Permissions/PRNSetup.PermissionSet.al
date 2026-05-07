namespace BeTerna.Fashion.Retail;

permissionset 5079375 "PRN - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Price Notification, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}