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
    procedure CreateEDIPartner(var BETFNEDIPartner: Record "BET FN EDI Partner")
    begin
        BETFNEDIPartner.Init();
        BETFNEDIPartner.Code := LibraryUtility.GenerateRandomCode(BETFNEDIPartner.FIELDNO(Code), DATABASE::"BET FN EDI Partner");
        BETFNEDIPartner.Insert();
    end;
}

