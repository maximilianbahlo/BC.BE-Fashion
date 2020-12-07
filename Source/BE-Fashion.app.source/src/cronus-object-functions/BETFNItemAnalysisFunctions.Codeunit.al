/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079432 "BET FN Item Analysis Functions"
{
    // beterna CLI 20.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD7150 ausgelagert
    // beterna CLI 17.05.19 keine Änderungen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckItemAnalysisViewDisabled_FN(var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 20.03.19
        FashionSetup_LT.Get();
        if FashionSetup_LT."Disable Item Analysis View" then
            IsHandled_P := true;
    end;
}

