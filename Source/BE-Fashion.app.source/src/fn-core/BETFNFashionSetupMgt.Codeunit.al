/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5138672 "BET FN Fashion Setup Mgt"
{
    // Aktivierung, Initialisierung, Deaktivierung von Fashion Tests in CRONUS-Standardfunktionen.
    // 
    // beterna SKe 27.05.2019 - erstellt.
    // beterna CLI 08.07.2019 - erweitert um Prüfung "Post Direct Transfer with FN"


    trigger OnRun()
    begin
    end;

    procedure GetFashionSetup(var FashionSetup_PT: Record "BET FN Fashion Setup")
    var
        NoSetupFoundErr: Label 'No setup found for BE-Fashion. Please open Page "Fashion Setup" to configure BE-Fashion.';
    begin
        // beterna SKe 26.07.2019
        // Fashion Setup laden
        if not FashionSetup_PT.Get() then
            Error(NoSetupFoundErr);
    end;

}
