codeunit 5079264 "BET FN Sales Posting Func EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Sales Posting Functions", OnBeforeCreateSalesCrMemo_FN, '', false, false)]
    local procedure BETFNSalesPostingFunctions_OnBeforeCreateSalesCrMemoFN(ReturnRecHeader: Record "Return Receipt Header"; var IsHandled: Boolean)
    begin
        if ReturnRecHeader."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
            IsHandled := true;
    end;
}