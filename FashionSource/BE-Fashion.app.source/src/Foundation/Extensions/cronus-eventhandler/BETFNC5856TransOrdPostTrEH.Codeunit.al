namespace BeTerna.Fashion.Foundation;

using Microsoft.Inventory.Transfer;

/// <summary>
/// Codeunit contains event subscribers for codeunit 5856 "TransferOrder-Post Transfer".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407813 "BET FN C5856TransOrdPostTrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Transfer", OnInsertDirectTransHeaderOnBeforeDirectTransHeaderInsert, '', false, false)]
    local procedure TransferOrderPostTransfer_OnInsertDirectTransHeaderOnBeforeDirectTransHeaderInsert(var DirectTransHeader: Record "Direct Trans. Header"; TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        // [cronus-object-functions] FN Feldübertragungen auf Geb. Direkte Umlagerung.
        TransferHeaderFunctions_LC.CopyFromTransHeaderToDirectTransHeader(DirectTransHeader, TransferHeader);
    end;
}
