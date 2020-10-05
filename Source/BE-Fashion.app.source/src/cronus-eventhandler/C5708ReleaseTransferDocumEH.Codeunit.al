/// <summary>
/// Codeunit contains event subscribers for codeunit 5708 "Release Transfer Document".
/// Modules: [general whs]
/// </summary>
codeunit 5407874 C_5708_ReleaseTransferDocum_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Transfer Document", 'OnBeforeReleaseTransferDoc', '', true, true)]
    local procedure OnBeforeReleaseTransferDoc_FN(var TransferHeader: Record "Transfer Header")
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // [general whs] Fill zone fields on transfer header on release.
        WHSGoodDataMgt_LC.TransferHeaderFindZonesForHeader(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Transfer Document", 'OnBeforeReopenTransferDoc', '', true, true)]
    local procedure OnBeforeReopenTransferDoc_FN(var TransferHeader: Record "Transfer Header")
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // [general whs] Clear zone fields on transfer header on reopen.
        WHSGoodDataMgt_LC.TransferHeaderClearZonesForHeader(TransferHeader);
    end;

}

