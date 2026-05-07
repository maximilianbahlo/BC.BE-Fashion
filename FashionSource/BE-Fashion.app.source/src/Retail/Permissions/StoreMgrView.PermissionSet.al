namespace BeTerna.Fashion.Retail;

permissionset 5079239 "StoreMgr - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Store Manager, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Store Mgt Cue" = R,
        tabledata "BET FN Mob Storemanager Setup" = R;
}