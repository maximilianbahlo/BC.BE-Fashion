namespace BeTerna.Fashion.Sales;

permissionset 5079440 "MDA-Sales - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Sales, Edit', MaxLength = 30;
    IncludedPermissionSets = "MDA-Sales - View";
    Permissions =
        tabledata "BET FN Agent" = RIMD,
        tabledata "BET FN Agents Assigned" = RIMD,
        tabledata "BET FN Value Added Serv. Ass." = RIMD,
        tabledata "BET FN Ring" = RIMD;
}