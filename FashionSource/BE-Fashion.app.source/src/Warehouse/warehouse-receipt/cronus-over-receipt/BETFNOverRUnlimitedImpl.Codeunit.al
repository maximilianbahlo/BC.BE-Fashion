codeunit 5079439 "BET FN Over-R. Unlimited Impl" implements "BET FN Over Receipt Check"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    trigger OnRun()
    begin
    end;

    internal procedure IsOverReceiptPercentAllowedForOverReceiptCode(var OverReceiptCode: Record "Over-Receipt Code"): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if OverReceiptCode."Over-Receipt Tolerance %" <> 0 then
            OverReceiptCode.FieldError("Over-Receipt Tolerance %");

        exit(true);
    end;

    internal procedure IsOverReceiptAllowedForPurchaseLine(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; OverReceiptCode: Record "Over-Receipt Code"): Boolean
    begin
        // allow unlimited over-receipt
        exit(true);
    end;
}