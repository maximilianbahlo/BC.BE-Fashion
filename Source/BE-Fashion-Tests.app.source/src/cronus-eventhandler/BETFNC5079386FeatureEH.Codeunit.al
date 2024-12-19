codeunit 92070 "BET FN C5079386 Feature EH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Feature Key Mgt", OnIsCronusOverReceiptHandlingEnabled, '', false, false)]
    local procedure OnIsCronusOverReceiptHandlingEnabled(var Result: Boolean)
    var
        BETFNOverReceiptHelper: Codeunit "BET FN Over Receipt Helper";
    begin
        BETFNOverReceiptHelper.GetOverReceiptEnabled(Result);
    end;
}
