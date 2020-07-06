codeunit 5407778 T_5877_PhysInvtRecordHeader_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB5005352 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 keine Änderungen
    // beterna CLI 31.07.19 Umstellung Inventurtabellen:
    //                           - Objektname geändert da die Tabelle unter der neuen ID 5877 Phys. Invt. Record Header existiert (alt: T_5005352_PhysInvtRecHeader_EH)
    //                           - Fkt. OnBeforeErrorIfUserIsNotWhseEmployee_FN aufgrund Nichtverwendung gelöscht
    // beterna CLI 16.08.19 Code-Isolierung: FN-Code ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Phys. Invt. Record Header"; RunTrigger: Boolean)
    var
        PhysInvtRecordHeaderFunc_LC: Codeunit "Phys. Invt. Record Header Func";
    begin
        // beterna CLI 16.08.19
        if RunTrigger then
            PhysInvtRecordHeaderFunc_LC.OnBeforeInsertEvent_FN(Rec);
    end;
}

