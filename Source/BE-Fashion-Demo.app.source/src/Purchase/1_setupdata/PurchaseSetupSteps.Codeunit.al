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
        SetNonGrossSalesPriceNecessary();
    end;

    local procedure EnableSkipManualWhseEventTest()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup."Skip manual whse event test" := true;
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

    local procedure SetNonGrossSalesPriceNecessary()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        if FashionSetup.Get() then begin
            FashionSetup."Non Gross Sales Price necess." := true;
            FashionSetup.Modify(true);
        end;
    end;
}