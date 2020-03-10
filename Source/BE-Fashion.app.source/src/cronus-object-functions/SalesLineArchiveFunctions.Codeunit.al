codeunit 5138730 "Sales Line Archive Functions"
{
    // beterna CLI 05.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktion "DeleteCommissionLines_FN" aus TAB5108 "Sales Line Archive" ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure DeleteCommissionLines_FN(var SalesLineArchive_PT: Record "Sales Line Archive")
    var
        DocCommissionLineArchiv_LT: Record "Doc. Commission Line Archiv";
    begin
        // beterna CLI 05.08.19 aus COD5138730 Sales Line Archive Functions
        // Fashion PROV
        DocCommissionLineArchiv_LT.Reset();
        DocCommissionLineArchiv_LT.SetRange("Document Type", SalesLineArchive_PT."Document Type");
        DocCommissionLineArchiv_LT.SetRange("Document No.", SalesLineArchive_PT."Document No.");
        DocCommissionLineArchiv_LT.SetRange("Document Line No.", SalesLineArchive_PT."Line No.");
        DocCommissionLineArchiv_LT.SetRange("Version No.", SalesLineArchive_PT."Version No.");
        DocCommissionLineArchiv_LT.SetRange("Doc. No. Occurrence", SalesLineArchive_PT."Doc. No. Occurrence");
        if not DocCommissionLineArchiv_LT.IsEmpty() then
            DocCommissionLineArchiv_LT.DeleteAll();
    end;
}

