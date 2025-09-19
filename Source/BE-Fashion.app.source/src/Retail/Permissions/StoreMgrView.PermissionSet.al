namespace BeTerna.Fashion.Retail;

permissionset 5079239 "StoreMgr - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Store Manager, View';
    Permissions =
        tabledata "BET FN Store Mgt Cue" = R,
        tabledata "BET FN Mob Storemanager Setup" = R;
}