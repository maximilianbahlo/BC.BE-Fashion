namespace BeTerna.Fashion.Sales;

permissionset 5079440 "MDA-Sales - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Sales, Edit', MaxLength = 30;
    IncludedPermissionSets = "MDA-Sales - View";
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN Agent" = RIMD,
        tabledata "BET FN Agents Assigned" = RIMD,
#pragma warning restore AL0432
        tabledata "BET FN Ring" = RIMD,
        tabledata "BET FN Value Added Serv. Ass." = RIMD;
}