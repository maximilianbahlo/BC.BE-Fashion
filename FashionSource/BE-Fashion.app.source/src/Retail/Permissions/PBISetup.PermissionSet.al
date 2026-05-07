namespace BeTerna.Fashion.Retail;

permissionset 5079384 "PBI - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Pullback Instruction, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}