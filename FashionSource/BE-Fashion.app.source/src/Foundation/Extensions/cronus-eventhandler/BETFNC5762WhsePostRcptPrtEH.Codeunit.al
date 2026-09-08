/// <summary>
/// Codeunit contains event subscribers for codeunit 5762 "Whse.-Post Receipt + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407865 "BET FN C5762WhsePostRcptPrtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt + Print", OnBeforeCode, '', false, false)]
    local procedure WhsePostReceiptPrint_OnBeforeCode(var WhseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    var
        WhsePostRecPrintFun_LC: Codeunit "BET FN Whse Post Rec Prt Func";
    begin
        // [cronus-object-functions] Wareneingang buchen und drucken mit SuppressCommit. Ersetzt codeunit 5762 "Whse.-Post Receipt + Print".
        WhsePostRecPrintFun_LC.WhsePostReceiptPrint_FN(WhseReceiptLine, IsHandled);
    end;
}

