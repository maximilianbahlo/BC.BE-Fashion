/// <summary>
/// Codeunit contains event subscribers for codeunit 5706 "TransferOrder-Post (Yes/No)".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407877 "BET FN C5706TransOrdPostYesNEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post (Yes/No)", "OnBeforePost", '', false, false)]
    local procedure OnBeforePost_FN(var TransHeader: Record "Transfer Header"; var IsHandled: Boolean)
    var
        TransfOrderPostYesNoFun_LC: Codeunit "BET FN TransOrd PostYesNo Func";
        BETFNRejTransferOrderMgt: Codeunit "BET FN Rej. Transfer Order Mgt";
    begin
        // [item-request] Check if Transfer total Quantity is == to the Lines on Item Request
        BETFNRejTransferOrderMgt.CheckRejectOnBeforeTransferOrderPost(TransHeader);

        // [cronus-object-functions] Buchung mit SuppressCommit. Ersetzt codeunit 5706 "TransferOrder-Post (Yes/No).
        TransfOrderPostYesNoFun_LC.TransferOrderPostYesNo_FN(TransHeader, IsHandled);
    end;
}

