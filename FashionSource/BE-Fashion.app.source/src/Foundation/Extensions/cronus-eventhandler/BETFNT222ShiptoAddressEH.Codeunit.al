/// <summary>
/// Codeunit contains event subscribers for table 222 "Ship-to Address".
/// Modules: [cronus-object-functions] [customer-structure]
/// </summary>
codeunit 5407644 "BET FN T222ShiptoAddressEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", OnBeforeDeleteEvent, '', false, false)]
    local procedure ShipToAddress_OnBeforeDeleteEvent(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
        ShiptoAddressFunctions_LC: Codeunit "BET FN Ship To Address Funcs";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [cronus-object-functions]
            ShiptoAddressFunctions_LC.CheckIfDeletionIsAllowed(Rec, RunTrigger);

            // [customer-structure] Delete Distribution Center address.
            CustomerStructureMgt_LC.DeleteDCAddress(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", OnBeforeRenameEvent, '', false, false)]
    local procedure ShipToAddress_OnBeforeRenameEvent(var Rec: Record "Ship-to Address"; var xRec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "BET FN Ship To Address Funcs";
    begin
        // [cronus-object-functions] Forbid renames.
        ShiptoAddressFunctions_LC.ThrowErrorOnRename(Rec, xRec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", OnBeforeModifyEvent, '', false, false)]
    local procedure ShipToAddress_OnBeforeModifyEvent(var Rec: Record "Ship-to Address"; var xRec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
    begin
        if RunTrigger then
            // [customer-structure] Update Distribution Center address.
            CustomerStructureMgt_LC.ProcessShipToAddrModification(Rec, xRec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", OnBeforeInsertEvent, '', false, false)]
    local procedure ShipToAddress_OnBeforeInsertEvent(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
    begin
        if RunTrigger then
            // [customer-structure] Create new code.
            CustomerStructureMgt_LC.InsertNewShipToAddress(Rec);
    end;
}

