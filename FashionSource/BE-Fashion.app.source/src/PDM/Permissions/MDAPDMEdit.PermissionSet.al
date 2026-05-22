namespace BeTerna.Fashion.PDM;

using BeTerna.PDM.ProcessChain;

permissionset 5079415 "MDA-PDM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data PDM, Edit', MaxLength = 30;
    IncludedPermissionSets = "MDA-PDM - View",
                            "Process Chain Edit";

    Permissions =
        tabledata "BET FN Accessory" = RIMD,
        tabledata "BET FN Accessory Class" = RIMD,
        tabledata "BET FN Bundle Line" = RIMD,
        tabledata "BET FN Colour Position" = RIMD,
        tabledata "BET FN Colour Position Matrix" = RIMD,
        tabledata "BET FN Colour Position Mtx Txt" = RIMD,
        tabledata "BET FN Colour Position Text" = RIMD,
        tabledata "BET FN Fibre" = RIMD,
        tabledata "BET FN Ingredient Content" = RIMD,
        tabledata "BET FN Ingredient Content Line" = RIMD,
        tabledata "BET FN Material" = RIMD,
        tabledata "BET FN Material Classification" = RIMD,
        tabledata "BET FN Material Description" = RIMD,
        tabledata "BET FN Material Producer" = RIMD,
        tabledata "BET FN Material Season Colours" = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Model Procedure Line" = RIMD,
        tabledata "BET FN Model Status Mtx Items" = RIMD,
#pragma warning restore AL0432,
        tabledata "BET FN PDM Cue" = RIMD,
#pragma warning disable AL0432
    tabledata "BET FN Process Chain Header" = RIMD,
#pragma warning restore AL0432
        tabledata "BET FN Washing Labels Assigned" = RIMD;
}