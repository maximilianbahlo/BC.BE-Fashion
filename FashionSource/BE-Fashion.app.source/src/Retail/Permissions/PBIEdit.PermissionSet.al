namespace BeTerna.Fashion.Retail;

permissionset 5079383 "PBI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Pullback Instruction, Edit', MaxLength = 30;
    IncludedPermissionSets = "PBI - View";
    Permissions =
        tabledata "BET FN Pull Back Header" = RIMD,
        tabledata "BET FN Pull Back From Location" = RIMD,
        tabledata "BET FN Pull Back Item Colour" = RIMD,
        tabledata "BET FN Pull Back SKU per Loc." = RIMD,
        tabledata "BET FN Pull Back Scan Request" = RiMD;
}