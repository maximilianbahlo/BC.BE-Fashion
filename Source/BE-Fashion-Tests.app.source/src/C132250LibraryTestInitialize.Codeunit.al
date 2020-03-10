codeunit 92013 C_132250_LibraryTestInitialize
{
    // beterna SKe 27.05.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 132250, 'OnAfterTestSuiteInitialize', '', false, false)]
    local procedure OnAfterTestSuiteInitialize_FN(var Sender: Codeunit "Library - Test Initialize"; CallerCodeunitID: Integer)
    var
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
    begin
        // FN Tests für CRONUS-Tests deaktivieren
        // FashionSetupMgt_LC.DisableFNChecksForTesting(Sender, CallerCodeunitID); #todo
    end;

    [EventSubscriber(ObjectType::Codeunit, 132250, 'OnTestInitialize', '', false, false)]
    local procedure OnTestInitialize_FN(CallerCodeunitID: Integer)
    var
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        Sender_LC: Codeunit "Library - Test Initialize";
    begin
        // FN Tests für CRONUS-Tests deaktivieren - für div. Test-CODS ist OnAfterTestSuiteInitialize() zu spät, da bspw. vorher Lagerorte angelegt werden
        // FashionSetupMgt_LC.DisableFNChecksForTesting(Sender_LC, CallerCodeunitID); #todo
    end;
}

