codeunit 5079264 "BET FN Sales Posting Func EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Sales Posting Functions", OnBeforeCreateSalesCrMemo_FN, '', false, false)]
    local procedure "BET FN Sales Posting Functions_OnBeforeCreateSalesCrMemo_FN"(ReturnRecHeader: Record "Return Receipt Header"; var IsHandled: Boolean)
    begin
        if ReturnRecHeader."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
            IsHandled := true
        else
            IsHandled := false;
    end;
}