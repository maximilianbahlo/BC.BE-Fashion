namespace BeTerna.Fashion.Retail;

permissionset 5079382 "PBI - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Pullback Instruction, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Pull Back From Location" = R,
        tabledata "BET FN Pull Back Header" = R,
        tabledata "BET FN Pull Back Item Colour" = R,
        tabledata "BET FN Pull Back Scan Request" = R,
        tabledata "BET FN Pull Back SKU per Loc." = R;
}