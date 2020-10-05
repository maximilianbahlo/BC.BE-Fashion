/// <summary>
/// Codeunit contains event subscribers for codeunit 408 "DimensionManagement".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407842 C_408_DimensionManagement_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, 'OnAfterSetupObjectNoList', '', false, false)]
    local procedure OnAfterSetupObjectNoList_FN(var TempAllObjWithCaption: Record AllObjWithCaption temporary)
    var
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        // [cronus-object-functions]
        DimensionMgtFunctions_LC.SetupObjectNoList_FN(TempAllObjWithCaption);
    end;
}

