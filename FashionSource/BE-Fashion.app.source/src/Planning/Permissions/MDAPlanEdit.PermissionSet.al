namespace BeTerna.Fashion.Planning;

permissionset 5079421 "MDA-Plan - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Planning, Edit', MaxLength = 30;
    IncludedPermissionSets = "MDA-Plan - View";
    Permissions =
        tabledata "BET FN Financial Year" = RIMD,
        tabledata "BET FN Planning Layout Tmplt" = RIMD,
        tabledata "BET FN Planning Level" = RIMD,
        tabledata "BET FN Planning Type" = RIMD,
        tabledata "BET FN Scenario" = RIMD,
        tabledata "BET FN Scenario Dimension" = RIMD,
        tabledata "BET FN Scenario Dimension Line" = RIMD;
}