namespace BeTerna.Fashion.Retail;

permissionset 5079241 "StoreMgr - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Store Manager, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Mob Storemanager Setup" = RIMD;
}