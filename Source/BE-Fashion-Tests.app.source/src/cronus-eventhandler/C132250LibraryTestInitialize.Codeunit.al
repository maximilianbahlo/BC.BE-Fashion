codeunit 92013 C_132250_LibraryTestInitialize
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 132250, 'OnAfterTestSuiteInitialize', '', false, false)]
    local procedure OnAfterTestSuiteInitialize(CallerCodeunitID: Integer)
    var
    begin
        // FN Tests für CRONUS-Tests deaktivieren
        // FashionSetupMgt.DisableFNChecksForTesting(Sender, CallerCodeunitID); #todo
    end;

    [EventSubscriber(ObjectType::Codeunit, 132250, 'OnTestInitialize', '', false, false)]
    local procedure OnTestInitialize(CallerCodeunitID: Integer)
    var
        InitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
    begin
        // FN Tests für CRONUS-Tests deaktivieren
        InitializeBeFashion.DisableDefaultFNChecks()
    end;
}

