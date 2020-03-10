codeunit 5407741 "User Setup Management Events"
{
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"User Setup Management", 'OnBeforeGetSalesFilter', '', false, false)]
    local procedure OnBeforeGetSalesFilter2_FN(UserCode: Code[50]; var UserLocation: Code[10]; var UserRespCenter: Code[10]; var IsHandled: Boolean)
    var
        UserSetupMgtFunctions_LC: Codeunit "User Setup Mgt. Functions";
    begin
        // beterna CLI 16.07.19
        UserSetupMgtFunctions_LC.CheckUserLocationCentralWhseWholeSale_FN(UserCode, UserLocation, UserRespCenter, IsHandled);
    end;
}

