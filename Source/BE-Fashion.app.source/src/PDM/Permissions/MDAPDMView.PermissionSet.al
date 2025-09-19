namespace BeTerna.Fashion.PDM;

permissionset 5079364 "MDA-PDM - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data PDM, View';
    Permissions =
        tabledata "BET FN PDM Setup" = R,
        tabledata "BET FN PDM Cue" = R,
        tabledata "BET FN Colour Position" = R,
        tabledata "BET FN Colour Position Text" = R,
        tabledata "BET FN Colour Position Matrix" = R,
        tabledata "BET FN Colour Position Mtx Txt" = R,
        tabledata "BET FN Status Colours" = R,
        tabledata "BET FN Washing Labels" = R,
        tabledata "BET FN Washing Labels Assigned" = R,
        tabledata "BET FN Accessory" = R,
        tabledata "BET FN Accessory Class" = R,
        tabledata "BET FN Sample Type" = R,
        tabledata "BET FN Fibre" = R,
        tabledata "BET FN Ingredient Content" = R,
        tabledata "BET FN Ingredient Content Line" = R,
        tabledata "BET FN Material" = R,
        tabledata "BET FN Material Classification" = R,
        tabledata "BET FN Material Description" = R,
        tabledata "BET FN Material Producer" = R,
        tabledata "BET FN Material Season Colours" = R,
        tabledata "BET FN Process Chain Header" = R,
        tabledata "BET FN Model Procedure Line" = R,
        tabledata "BET FN Model Procedure Tasks" = R,
        tabledata "BET FN Model Procedure Tmplt" = R,
        tabledata "BET FN Model Proc Tmplt Ln" = R,
        tabledata "BET FN Model Status Mtx Items" = R,
        tabledata "BET FN Bundle Line" = R;
}