codeunit 5407865 C_5762_WhsePostRecPrint_EH
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt + Print", 'OnBeforeCode', '', false, false)]
    local procedure OnBeforeCode(var WhseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    var
        WhsePostRecPrintFun_LC: Codeunit "Whse.-Post Rec. + Print Fun.";
    begin
        // beterna SKe 17.05.2019
        // Wareneingang buchen und drucken. Ersetzt COD5762 Whse.-Post Receipt + Print
        WhsePostRecPrintFun_LC.WhsePostReceiptPrint_FN(WhseReceiptLine, IsHandled);
    end;
}

