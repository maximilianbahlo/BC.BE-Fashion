/// <summary>
/// Codeunit contains event subscribers for codeunit 5707 "TransferOrder-Post + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407878 "BET FN C5707TransOrdPostPrtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post + Print", OnBeforePost, '', false, false)]
    local procedure TransferOrderPostPrint_OnBeforePost(var TransHeader: Record "Transfer Header"; var IsHandled: Boolean)
    var
        TransfOrderPostPrintFun_LC: Codeunit "BET FN TransOrd PostPrint Func";
    begin
        // [cronus-object-functions] Buchung mit SuppressCommit. Ersetzt codeunit 5707 "TransferOrder-Post + Print".
        TransfOrderPostPrintFun_LC.TransferOrderPostPrint_FN(TransHeader, IsHandled);
    end;
}

