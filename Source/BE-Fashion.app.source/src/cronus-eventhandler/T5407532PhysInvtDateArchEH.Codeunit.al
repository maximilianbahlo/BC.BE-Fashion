codeunit 5407774 T_5407532_PhysInvtDateArch_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB5407532 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 keine Änderungen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Inventory Date Archive", 'OnBeforeErrorIfUserIsNotWhseEmployee_FN', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 21.03.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

