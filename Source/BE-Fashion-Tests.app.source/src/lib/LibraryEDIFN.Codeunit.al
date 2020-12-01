codeunit 92012 "Library - EDI FN"
{
    var
        LibraryUtility: Codeunit "Library - Utility";

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// EDI Partner anlegen
    /// </summary>
    procedure CreateEDIPartner(var EDIPartner: Record "EDI Partner")
    begin
        EDIPartner.Init();
        EDIPartner.Code := LibraryUtility.GenerateRandomCode(EDIPartner.FIELDNO(Code), DATABASE::"EDI Partner");
        EDIPartner.Insert();
    end;
}

