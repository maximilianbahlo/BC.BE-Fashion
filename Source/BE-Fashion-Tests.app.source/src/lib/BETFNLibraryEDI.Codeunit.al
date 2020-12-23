codeunit 92012 "BET FN Library - EDI"
{
    var
        LibraryUtility: Codeunit "Library - Utility";

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// EDI Partner anlegen
    /// </summary>
    procedure CreateEDIPartner(var EDIPartner: Record "BET FN EDI Partner")
    begin
        EDIPartner.Init();
        EDIPartner.Code := LibraryUtility.GenerateRandomCode(EDIPartner.FIELDNO(Code), DATABASE::"BET FN EDI Partner");
        EDIPartner.Insert();
    end;
}

