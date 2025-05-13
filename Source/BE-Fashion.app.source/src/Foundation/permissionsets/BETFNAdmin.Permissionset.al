/// <summary>
/// Permissions for every setup table. 
/// Regex: ^((table)\s.*(Setup"))$
/// </summary>
permissionset 5079200 "BET FN Admin"
{
    Caption = 'BE-terna Fashion Admin';
    Access = Public;
    Assignable = true;
    Permissions =
                tabledata "BET FN BE Warehouse Setup" = RIMD,
                tabledata "BET FN User Chart Period Setup" = RIMD,
                tabledata "BET FN Commission Setup" = RIMD,
                tabledata "BET FN Providing Setup" = RIMD,
                tabledata "BET FN Control Line Co Setup" = RIMD,
                tabledata "BET FN EDI Error Codes Setup" = RIMD,
                tabledata "BET FN EDI Setup" = RIMD,
                tabledata "BET FN Document Footer Setup" = RIMD,
                tabledata "BET FN Fashion Setup" = RIMD,
                tabledata "BET FN Print Container Setup" = RIMD,
                tabledata "BET FN Intercompany Setup" = RIMD,
                tabledata "BET FN Notification Use Setup" = RIMD,
                tabledata "BET FN PDM Setup" = RIMD,
                tabledata "BET FN Picking Prpsl Bat Setup" = RIMD,
                tabledata "BET FN Planning Setup" = RIMD,
                tabledata "BET FN Quality Check Setup" = RIMD,
                tabledata "BET FN Item Request Setup" = RIMD,
                tabledata "BET FN Mob Storemanager Setup" = RIMD,
                tabledata "BET FN Cons. Cleanup Entry" = RIMD;
}