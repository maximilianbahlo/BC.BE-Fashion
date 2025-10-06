namespace BeTerna.Fashion.PDM;
using BeTerna.PDM.ProcessChain;

permissionset 5079416 "MDA-PDM - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data PDM, Setup';
    IncludedPermissionSets = "Process Chain Setup";

    Permissions =
        tabledata "BET FN PDM Setup" = RIMD,
        tabledata "BET FN Status Colours" = RIMD,
        tabledata "BET FN Washing Labels" = RIMD,
        tabledata "BET FN Sample Type" = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Model Procedure Tmplt" = RIMD,
        tabledata "BET FN Model Proc Tmplt Ln" = RIMD,
        tabledata "BET FN Model Procedure Tasks" = RIMD;
#pragma warning restore AL0432

}