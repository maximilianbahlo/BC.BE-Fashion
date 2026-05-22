namespace BeTerna.Fashion.Sales;

permissionset 5079366 "MDA-Sales - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Sales, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Agent" = R,
        tabledata "BET FN Agents Assigned" = R,
        tabledata "BET FN Customer Block Reason" = R,
        tabledata "BET FN Customer Group" = R,
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Ring" = R,
        tabledata "BET FN Sales Channel" = R,
        tabledata "BET FN Value Added Serv. Ass." = R,
        tabledata "BET FN Value Added Serv. Group" = R,
        tabledata "BET FN Value Added Serv.GrLine" = R,
        tabledata "BET FN Value Added Service" = R;
}