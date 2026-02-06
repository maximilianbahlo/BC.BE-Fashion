namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5594436 "Purchase Setup Steps"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = rimd;

    trigger OnRun()
    begin
        EnableSkipManualWhseEventTest();
        EnableOverReceiptWithoutWhseRec();
    end;

    local procedure EnableSkipManualWhseEventTest()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Skip manual whse event test", true);
        BETFNFashionSetup.Modify();
    end;

    local procedure EnableOverReceiptWithoutWhseRec()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Allow O.-Rec. without Wh. Rec.", true);
        BETFNFashionSetup.Modify();
    end;
}