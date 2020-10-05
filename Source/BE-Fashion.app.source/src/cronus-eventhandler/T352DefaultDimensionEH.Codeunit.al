/// <summary>
/// Codeunit contains event subscribers for table 352 "Default Dimension".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407832 T_352_DefaultDimension_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Default Dimension", 'OnAfterUpdateGlobalDimCode', '', false, false)]
    local procedure OnAfterUpdateGlobalDimCode_FN(GlobalDimCodeNo: Integer; TableID: Integer; AccNo: Code[20]; NewDimValue: Code[20])
    var
        GlobalDimensionFunctions_LC: Codeunit "Global Dimension Functions";
    begin
        // [cronus-object-functions]
        GlobalDimensionFunctions_LC.CallUpdateLocationGlobalDimCode(GlobalDimCodeNo, TableID, AccNo, NewDimValue);
    end;
}

