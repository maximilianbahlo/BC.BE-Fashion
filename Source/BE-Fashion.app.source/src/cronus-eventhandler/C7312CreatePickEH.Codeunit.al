codeunit 5407755 C_7312_CreatePick_EH
{
    // beterna CLI 25.04.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD7312 ausgelagert
    // beterna CLI 26.04.19 VAR-Parameter TempWarehouseActivityLine in Fkt. OnCreateTempActivityLine_FN auf temporär gesetzt
    // beterna CLI 17.07.19 - Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    //                      - Objektename geändert (T_7312_CreatePick_EH > C_7312_CreatePick_EH)


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Pick", 'OnCreateTempActivityLineOnAfterTransferFrom', '', false, false)]
    local procedure OnCreateTempActivityLineOnAfterTransferFrom_FN(var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna CLI 17.07.19
        WhseActivLineFunctions_LC.OnCreateTempActivityLine_FN(TempWarehouseActivityLine);
    end;
}

