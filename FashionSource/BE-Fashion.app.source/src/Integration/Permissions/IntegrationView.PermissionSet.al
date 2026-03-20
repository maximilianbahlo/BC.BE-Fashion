namespace BeTerna.Fashion.Integration;
using BeTerna.Fashion.Integration.HistoricalData;

permissionset 5079296 "Integration - View"
{
    Assignable = false;
    Access = Public;
    Permissions =
        tabledata "BET FN Attachment Type" = R,
        tabledata "BET FN Fashion Doc Src Tabs" = R,
        tabledata "BET FN Fashion Doc Typ Assgd" = R,
        tabledata "BET FN Fashion Document" = R,
        tabledata "BET FN External Link" = R,
        tabledata "BET FN Import Export Path" = R,
        tabledata "Historical Entry" = R;
}