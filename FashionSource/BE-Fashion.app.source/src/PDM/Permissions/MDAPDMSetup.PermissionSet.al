namespace BeTerna.Fashion.PDM;
using BeTerna.PDM.ProcessChain;

permissionset 5079416 "MDA-PDM - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data PDM, Setup', MaxLength = 30;
    IncludedPermissionSets = "Process Chain Setup";

    Permissions =
        tabledata "BET FN PDM Setup" = RIMd,
        tabledata "BET FN Sample Type" = RIMD,
        tabledata "BET FN Status Colours" = RIMD,
        tabledata "BET FN Washing Labels" = RIMD;

}