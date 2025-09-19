namespace BeTerna.Fashion.Sales;

permissionset 5079440 "MDA-Sales - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data Sales, Edit';
    IncludedPermissionSets = "MDA-Sales - View";
    Permissions =
        tabledata "BET FN Agent" = RIMD,
        tabledata "BET FN Agents Assigned" = RIMD,
        tabledata "BET FN Value Added Serv. Ass." = RIMD,
        tabledata "BET FN Ring" = RIMD;
}