namespace BeTerna.Fashion.PDM;

permissionset 5079290 "Gen-PDM - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General PDM, View';
    Permissions =
        tabledata "BET FN PDM Cue" = R,
        tabledata "BET FN PDM Setup" = R,
        tabledata "BET FN Product Planning" = R;
}