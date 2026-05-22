namespace BeTerna.Fashion.PDM;

using BeTerna.PDM.ProcessChain;

permissionset 5079364 "MDA-PDM - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data PDM, View', MaxLength = 30;
    IncludedPermissionSets = "Process Chain View";
    Permissions =
        tabledata "BET FN Accessory" = R,
        tabledata "BET FN Accessory Class" = R,
        tabledata "BET FN Bundle Line" = R,
        tabledata "BET FN Colour Position" = R,
        tabledata "BET FN Colour Position Matrix" = R,
        tabledata "BET FN Colour Position Mtx Txt" = R,
        tabledata "BET FN Colour Position Text" = R,
        tabledata "BET FN Fibre" = R,
        tabledata "BET FN Ingredient Content" = R,
        tabledata "BET FN Ingredient Content Line" = R,
        tabledata "BET FN Material" = R,
        tabledata "BET FN Material Classification" = R,
        tabledata "BET FN Material Description" = R,
        tabledata "BET FN Material Producer" = R,
        tabledata "BET FN Material Season Colours" = R,
#pragma warning disable AL0432
        tabledata "BET FN Model Proc Tmplt Ln" = R,
        tabledata "BET FN Model Procedure Line" = R,
        tabledata "BET FN Model Procedure Tasks" = R,
        tabledata "BET FN Model Procedure Tmplt" = R,
        tabledata "BET FN Model Status Mtx Items" = R,
#pragma warning restore AL0432
        tabledata "BET FN PDM Cue" = R,
        tabledata "BET FN PDM Setup" = R,
#pragma warning disable AL0432
        tabledata "BET FN Process Chain Header" = R,
#pragma warning restore AL0432
        tabledata "BET FN Sample Type" = R,
        tabledata "BET FN Status Colours" = R,
        tabledata "BET FN Washing Labels" = R,
        tabledata "BET FN Washing Labels Assigned" = R;
}