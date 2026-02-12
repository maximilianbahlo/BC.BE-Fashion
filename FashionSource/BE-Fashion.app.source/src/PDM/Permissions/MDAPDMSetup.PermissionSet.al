namespace BeTerna.Fashion.PDM;
using BeTerna.PDM.ProcessChain;

permissionset 5079416 "MDA-PDM - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data PDM, Setup';
    IncludedPermissionSets = "Process Chain Setup";

    Permissions =
        tabledata "BET FN PDM Setup" = Rimd,
        tabledata "BET FN Status Colours" = Rimd,
        tabledata "BET FN Washing Labels" = Rimd,
        tabledata "BET FN Sample Type" = Rimd,
#pragma warning disable AL0432
        tabledata "BET FN Model Procedure Tmplt" = Rimd,
        tabledata "BET FN Model Proc Tmplt Ln" = Rimd,
        tabledata "BET FN Model Procedure Tasks" = Rimd;
#pragma warning restore AL0432

}