namespace BeTerna.Fashion.Retail;

permissionset 5079383 "PBI - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Pullback Instruction, Edit';
    IncludedPermissionSets = "PBI - View";
    Permissions =
        tabledata "BET FN Pull Back Header" = RIMD,
        tabledata "BET FN Pull Back From Location" = RIMD,
        tabledata "BET FN Pull Back Item Colour" = RIMD,
        tabledata "BET FN Pull Back SKU per Loc." = RIMD,
        tabledata "BET FN Pull Back Scan Request" = RIMD;
}