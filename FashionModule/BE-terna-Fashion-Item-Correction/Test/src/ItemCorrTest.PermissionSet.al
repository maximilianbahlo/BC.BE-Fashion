namespace BeTerna.Fashion.Inventory.ItemCorrection.Test;

permissionset 90502 "Item Corr. Test"
{
    Assignable = true;
    Access = Public;
    Caption = 'Item Correction Test Perms', MaxLength = 30;

    Permissions = codeunit "Item Correction ITest" = X,
        codeunit "Item Correction Mgt UTest" = X,
        codeunit "Item Correction Scenario" = X,
        codeunit "Item Correction Mgt Factory" = X;
}