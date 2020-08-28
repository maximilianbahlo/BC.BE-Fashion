/// <summary>
/// Codeunit contains event subscribers for codeunit 5700 "User Setup Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407741 C_5700_UserSetupManagement_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"User Setup Management", 'OnBeforeGetSalesFilter', '', false, false)]
    local procedure OnBeforeGetSalesFilter2_FN(UserCode: Code[50]; var UserLocation: Code[10]; var UserRespCenter: Code[10]; var IsHandled: Boolean)
    var
        UserSetupMgtFunctions_LC: Codeunit "User Setup Mgt. Functions";
    begin
        // [cronus-object-functions]
        UserSetupMgtFunctions_LC.CheckUserLocationCentralWhseWholeSale_FN(UserCode, UserLocation, UserRespCenter, IsHandled);
    end;
}

