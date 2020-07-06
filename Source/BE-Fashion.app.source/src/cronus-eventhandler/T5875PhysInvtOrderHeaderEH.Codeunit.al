codeunit 5407779 T_5875_PhysInvtOrderHeader_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB5005350 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 keine Änderungen
    // beterna CLI 01.08.19 Umstellung Inventurtabellen:
    //                           - Objektname geändert da die Tabelle unter der neuen ID 5875 Phys. Invt. Order Header existiert (alt: T_5005350_PhysInvtOrdHeader_EH)
    //                           - Fkt. OnBeforeErrorIfUserIsNotWhseEmployee_FN aufgrund Nichtverwendung gelöscht
    // beterna CLI 21.08.19 FN-Code aus TAB5875 "Phys. Invt. Order Header" in COD5138724 "Phys. Invt. Order Header Func." ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record "Phys. Invt. Order Header"; RunTrigger: Boolean)
    var
        PhysInventoryMgt_LC: Codeunit "Phys. Inventory Mgt.";
    begin
        // beterna CLI 21.08.19
        if RunTrigger then
            PhysInventoryMgt_LC.DeletePhysInvtMgtByInvtOrder(Rec);
    end;
}

