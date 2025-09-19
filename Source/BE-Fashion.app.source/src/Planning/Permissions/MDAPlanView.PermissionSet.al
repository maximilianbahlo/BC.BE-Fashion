namespace BeTerna.Fashion.Planning;

permissionset 5079418 "MDA-Plan - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data Planning, View';
    Permissions =
        tabledata "BET FN Planning Setup" = R,
        tabledata "BET FN Planning Level" = R,
        tabledata "BET FN Planning Type" = R,
        tabledata "BET FN Scenario" = R,
        tabledata "BET FN Scenario Dimension" = R,
        tabledata "BET FN Scenario Dimension Line" = R,
        tabledata "BET FN Financial Year" = R,
        tabledata "BET FN Planning Layout Tmplt" = R;
}