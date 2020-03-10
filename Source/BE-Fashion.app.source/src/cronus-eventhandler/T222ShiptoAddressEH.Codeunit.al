codeunit 5407644 T_222_ShiptoAddress_EH
{
    // beterna KWE 22.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 222, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            ShiptoAddressFunctions_LC.OnBeforeDelete_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, 222, 'OnBeforeRenameEvent', '', false, false)]
    local procedure OnBeforeRename(var Rec: Record "Ship-to Address"; var xRec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        ShiptoAddressFunctions_LC.OnBeforeRename_FN(Rec, xRec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, 222, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModify(var Rec: Record "Ship-to Address"; var xRec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            ShiptoAddressFunctions_LC.OnBeforeModify_FN(Rec, xRec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, 222, 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        ShiptoAddressFunctions_LC: Codeunit "Ship-to Address Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            ShiptoAddressFunctions_LC.OnBeforeInsert_FN(Rec, RunTrigger);
    end;
}

