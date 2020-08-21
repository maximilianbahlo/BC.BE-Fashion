/// <summary>
/// Codeunit contains event subscribers for codeunit 5706 "TransferOrder-Post (Yes/No)".
/// </summary>
codeunit 5407877 C_5706_TransfOrderPostYesNo_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post (Yes/No)", 'OnBeforePost', '', false, false)]
    local procedure OnBeforePost_FN(var TransHeader: Record "Transfer Header"; var IsHandled: Boolean)
    var
        TransfOrderPostYesNoFun_LC: Codeunit "TransfOrder-Post (Yes/No) Fun.";
    begin
        // beterna CLI 17.07.2019
        // ersetzt COD5706 TransferOrder-Post (Yes/No)
        TransfOrderPostYesNoFun_LC.TransferOrderPostYesNo_FN(TransHeader, IsHandled);
    end;
}

