namespace BeTerna.Fashion.Retail;

permissionset 5079383 "PBI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Pullback Instruction, Edit';
    IncludedPermissionSets = "PBI - View";
    Permissions =
        tabledata "BET FN Pull Back Header" = Rimd,
        tabledata "BET FN Pull Back From Location" = Rimd,
        tabledata "BET FN Pull Back Item Colour" = Rimd,
        tabledata "BET FN Pull Back SKU per Loc." = Rimd,
        tabledata "BET FN Pull Back Scan Request" = Rimd;
}