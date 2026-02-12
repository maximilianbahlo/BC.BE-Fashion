namespace BeTerna.Fashion.Sales;

permissionset 5079440 "MDA-Sales - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Sales, Edit';
    IncludedPermissionSets = "MDA-Sales - View";
    Permissions =
        tabledata "BET FN Agent" = Rimd,
        tabledata "BET FN Agents Assigned" = Rimd,
        tabledata "BET FN Value Added Serv. Ass." = Rimd,
        tabledata "BET FN Ring" = Rimd;
}