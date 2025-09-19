namespace BeTerna.Fashion.PDM;

permissionset 5079416 "MDA-PDM - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data PDM, Setup';
    Permissions =
        tabledata "BET FN PDM Setup" = RIMD,
        tabledata "BET FN Status Colours" = RIMD,
        tabledata "BET FN Washing Labels" = RIMD,
        tabledata "BET FN Sample Type" = RIMD,
        tabledata "BET FN Model Procedure Tmplt" = RIMD,
        tabledata "BET FN Model Proc Tmplt Ln" = RIMD,
        tabledata "BET FN Model Procedure Tasks" = RIMD;
}