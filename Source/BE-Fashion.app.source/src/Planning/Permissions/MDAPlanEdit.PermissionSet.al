namespace BeTerna.Fashion.Planning;

permissionset 5079421 "MDA-Plan - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Planning, Edit';
    IncludedPermissionSets = "MDA-Plan - View";
    Permissions =
        tabledata "BET FN Planning Level" = Rimd,
        tabledata "BET FN Planning Type" = Rimd,
        tabledata "BET FN Scenario" = Rimd,
        tabledata "BET FN Scenario Dimension" = Rimd,
        tabledata "BET FN Scenario Dimension Line" = Rimd,
        tabledata "BET FN Financial Year" = Rimd,
        tabledata "BET FN Planning Layout Tmplt" = Rimd;
}