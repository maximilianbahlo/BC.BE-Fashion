/// <summary>
/// Codeunit contains event subscribers for table 222 "Ship-to Address".
/// </summary>
codeunit 5407644 T_222_ShiptoAddress_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            ShiptoAddressFunctions_LC.OnBeforeDelete_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", 'OnBeforeRenameEvent', '', false, false)]
    local procedure OnBeforeRename(var Rec: Record "Ship-to Address"; var xRec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        ShiptoAddressFunctions_LC.OnBeforeRename_FN(Rec, xRec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModify(var Rec: Record "Ship-to Address"; var xRec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            ShiptoAddressFunctions_LC.OnBeforeModify_FN(Rec, xRec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            ShiptoAddressFunctions_LC.OnBeforeInsert_FN(Rec, RunTrigger);
    end;
}

