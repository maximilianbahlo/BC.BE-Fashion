/// <summary>
/// Codeunit contains event subscribers for table 352 "Default Dimension".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407832 "BET FN T352DefaultDimensionEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Default Dimension", OnAfterUpdateGlobalDimCode, '', false, false)]
    local procedure DefaultDimension_OnAfterUpdateGlobalDimCode(GlobalDimCodeNo: Integer; TableID: Integer; AccNo: Code[20]; NewDimValue: Code[20])
    var
        GlobalDimensionFunctions_LC: Codeunit "BET FN Global Dimension Funcs";
    begin
        // [cronus-object-functions]
        GlobalDimensionFunctions_LC.CallUpdateLocationGlobalDimCode(GlobalDimCodeNo, TableID, AccNo, NewDimValue);
    end;
}

