namespace BeTerna.Fashion.Test.FnCore;
/// <summary>
/// This codeunit provides event handlers for codeunit_132250_"Library - Test Initialize".
/// </summary>
codeunit 92013 "BET FN C132250 LibTest EH"
{
    Access = Internal;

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

