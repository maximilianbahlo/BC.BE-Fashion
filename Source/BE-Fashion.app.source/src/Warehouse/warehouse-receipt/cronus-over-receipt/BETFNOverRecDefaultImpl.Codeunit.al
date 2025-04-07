codeunit 5079424 "BET FN Over-Rec. Default Impl" implements "BET FN Over Receipt Check"
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    internal procedure IsOverReceiptPercentAllowedForOverReceiptCode(var OverReceiptCode: Record "Over-Receipt Code"): Boolean
    begin
        exit(false);
    end;

    internal procedure IsOverReceiptAllowedForPurchaseLine(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; OverReceiptCode: Record "Over-Receipt Code"): Boolean
    begin
        exit(false);
    end;
}