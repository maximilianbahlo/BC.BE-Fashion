/// <summary>
/// This codeunit provides event handlers for codeunit 132250 "Library - Test Initialize".
/// </summary>
codeunit 92013 C_132250_LibraryTestInit_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Library - Test Initialize", OnAfterTestSuiteInitialize, '', false, false)]
    local procedure OnAfterTestSuiteInitialize(CallerCodeunitID: Integer)
    var
    begin
        // Disable FN Tests for cronus tests
        // FashionSetupMgt.DisableFNChecksForTesting(Sender, CallerCodeunitID); #todo
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Library - Test Initialize", OnTestInitialize, '', false, false)]
    local procedure OnTestInitialize(CallerCodeunitID: Integer)
    var
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        // Disable FN Tests for cronus tests
        BETFNFashionInitialize.DisableDefaultFNChecks()
    end;
}

