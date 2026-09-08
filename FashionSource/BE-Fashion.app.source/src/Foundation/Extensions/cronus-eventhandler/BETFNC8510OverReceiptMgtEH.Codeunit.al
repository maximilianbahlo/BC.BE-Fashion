/// <summary>
/// Codeunit BET FN C8510 OverReceiptMgt EH (ID 5079476).
/// </summary>
codeunit 5079476 "BET FN C8510 OverReceiptMgt EH"
{
    Access = Public;
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Over-Receipt Mgt.", OnBeforeVerifyOverReceiptQuantity, '', false, false)]
    local procedure OverReceiptMgt_OnBeforeVerifyOverReceiptQuantity(PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        BETFNOverReceiptMgt: Codeunit "BET FN Over-Receipt Mgt.";
    begin
        if IsHandled then
            exit;

        IsHandled := true;
        BETFNOverReceiptMgt.VerifyOverReceiptQtyWithError(PurchaseLine, xPurchaseLine);
    end;
}