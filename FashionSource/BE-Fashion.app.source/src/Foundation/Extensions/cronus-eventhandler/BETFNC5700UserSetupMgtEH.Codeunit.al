/// <summary>
/// Codeunit contains event subscribers for codeunit 5700 "User Setup Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407741 "BET FN C5700UserSetupMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"User Setup Management", OnBeforeGetSalesFilter, '', false, false)]
    local procedure UserSetupManagement_OnBeforeGetSalesFilter(UserCode: Code[50]; var UserLocation: Code[10]; var UserRespCenter: Code[10]; var IsHandled: Boolean)
    var
        UserSetupMgtFunctions_LC: Codeunit "BET FN User Setup Mgt Funcs";
    begin
        // [cronus-object-functions]
        UserSetupMgtFunctions_LC.CheckUserLocationCentralWhseWholeSale_FN(UserCode, UserLocation, UserRespCenter, IsHandled);
    end;
}

