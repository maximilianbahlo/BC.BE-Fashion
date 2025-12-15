namespace BeTerna.Fashion.PDM;

using BeTerna.PDM.ProcessChain;

permissionset 5079415 "MDA-PDM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data PDM, Edit';
    IncludedPermissionSets = "MDA-PDM - View",
                            "Process Chain Edit";

    Permissions =
        tabledata "BET FN PDM Cue" = Rimd,
        tabledata "BET FN Colour Position" = Rimd,
        tabledata "BET FN Colour Position Text" = Rimd,
        tabledata "BET FN Colour Position Matrix" = Rimd,
        tabledata "BET FN Colour Position Mtx Txt" = Rimd,
        tabledata "BET FN Washing Labels Assigned" = Rimd,
        tabledata "BET FN Accessory" = Rimd,
        tabledata "BET FN Accessory Class" = Rimd,
        tabledata "BET FN Fibre" = Rimd,
        tabledata "BET FN Ingredient Content" = Rimd,
        tabledata "BET FN Ingredient Content Line" = Rimd,
        tabledata "BET FN Material" = Rimd,
        tabledata "BET FN Material Classification" = Rimd,
        tabledata "BET FN Material Description" = Rimd,
        tabledata "BET FN Material Producer" = Rimd,
        tabledata "BET FN Material Season Colours" = Rimd,
#pragma warning disable AL0432
        tabledata "BET FN Process Chain Header" = Rimd,
        tabledata "BET FN Model Procedure Line" = Rimd,
        tabledata "BET FN Model Status Mtx Items" = Rimd,
#pragma warning restore AL0432
        tabledata "BET FN Bundle Line" = Rimd;
}