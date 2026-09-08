/// <summary>
/// Codeunit contains event subscribers for codeunit 408 "DimensionManagement".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407842 "BET FN C408DimensionMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, OnAfterSetupObjectNoList, '', false, false)]
    local procedure DimensionManagement_OnAfterSetupObjectNoList(var TempAllObjWithCaption: Record AllObjWithCaption temporary)
    var
        DimensionMgtFunctions_LC: Codeunit "BET FN Dimension Mgt Funcs";
    begin
        // [cronus-object-functions]
        DimensionMgtFunctions_LC.SetupObjectNoList_FN(TempAllObjWithCaption);
    end;
}

