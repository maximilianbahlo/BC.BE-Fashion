codeunit 92012 "Library - EDI FN"
{
    // beterna SKe 05.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    var
        LibraryRandom_GC: Codeunit "Library - Random";
        LibraryUtility_GC: Codeunit "Library - Utility";

    [Scope('Internal')]
    procedure CreateEDIPartner(var EDIPartner_PT: Record "EDI Partner")
    begin
        // beterna SKe 05.07.2019
        // EDI Partner anlegen
        EDIPartner_PT.INIT;
        EDIPartner_PT.Code := LibraryUtility_GC.GenerateRandomCode(EDIPartner_PT.FIELDNO(Code), DATABASE::"EDI Partner");
        EDIPartner_PT.INSERT;
    end;
}

