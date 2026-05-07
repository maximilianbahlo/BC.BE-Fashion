namespace BeTerna.Fashion.Warehouse;

permissionset 5079486 "WhseAct - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Warehouse Activity, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = RIMd;
}