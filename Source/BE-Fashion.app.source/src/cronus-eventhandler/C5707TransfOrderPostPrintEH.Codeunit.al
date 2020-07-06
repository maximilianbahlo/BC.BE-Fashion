codeunit 5407878 C_5707_TransfOrderPostPrint_EH
{
    // beterna CLI 02.07.19 Objekt erstellt, ersetzt COD5707 TransferOrder-Post + Print
    // beterna CLI 17.07.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post + Print", 'OnBeforePost', '', false, false)]
    local procedure OnBeforePost_FN(var TransHeader: Record "Transfer Header"; var IsHandled: Boolean)
    var
        TransfOrderPostPrintFun_LC: Codeunit "TransfOrder-Post + Print Fun.";
    begin
        // beterna CLI 17.07.19
        // ersetzt COD5707 TransferOrder-Post + Print
        TransfOrderPostPrintFun_LC.TransferOrderPostPrint_FN(TransHeader, IsHandled);
    end;
}

