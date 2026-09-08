/// <summary>
/// Codeunit contains event subscribers for codeunit 5708 "Release Transfer Document".
/// Modules: [general whs]
/// </summary>
codeunit 5407874 "BET FN C5708ReleaseTransDocEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Transfer Document", OnBeforeReleaseTransferDoc, '', true, true)]
    local procedure ReleaseTransferDocument_OnBeforeReleaseTransferDoc(var TransferHeader: Record "Transfer Header")
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [general whs] Fill zone fields on transfer header on release.
        WHSGoodDataMgt_LC.TransferHeaderFindZonesForHeader(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Transfer Document", OnBeforeReopenTransferDoc, '', true, true)]
    local procedure ReleaseTransferDocument_OnBeforeReopenTransferDoc(var TransferHeader: Record "Transfer Header")
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [general whs] Clear zone fields on transfer header on reopen.
        WHSGoodDataMgt_LC.TransferHeaderClearZonesForHeader(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Transfer Document", OnBeforeCheckTransitLocations, '', false, false)]
    local procedure ReleaseTransferDocument_OnBeforeCheckTransitLocations(var TransferHeader: Record "Transfer Header"; var IsHandled: Boolean)
    var
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        if IsHandled then
            exit;

        IsHandled := BETFNICTransferOrder.CheckTransitLocationsOnRelease(TransferHeader);
    end;
}

