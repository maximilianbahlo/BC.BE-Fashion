codeunit 92012 "Library - EDI FN"
{
    // beterna SKe 05.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    var
        LibraryUtility_GC: Codeunit "Library - Utility";


    procedure CreateEDIPartner(var EDIPartner_PT: Record "EDI Partner")
    begin
        // beterna SKe 05.07.2019
        // EDI Partner anlegen
        EDIPartner_PT.Init();
        EDIPartner_PT.Code := LibraryUtility_GC.GenerateRandomCode(EDIPartner_PT.FIELDNO(Code), DATABASE::"EDI Partner");
        EDIPartner_PT.Insert();
    end;
}

