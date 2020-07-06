codeunit 5407842 C_408_DimensionManagement_EH
{
    // beterna USC 07.02.2018 - Objekt angelegt
    //                        - Auslagerung Quellcode aus CU408


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, 'OnAfterSetupObjectNoList', '', false, false)]
    local procedure OnAfterSetupObjectNoList_FN(var TempAllObjWithCaption: Record AllObjWithCaption temporary)
    var
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        DimensionMgtFunctions_LC.SetupObjectNoList_FN(TempAllObjWithCaption);  // beterna USC 07.02.2018
    end;
}

