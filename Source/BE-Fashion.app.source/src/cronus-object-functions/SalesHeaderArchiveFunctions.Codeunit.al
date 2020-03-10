codeunit 5232555 "Sales Header Archive Functions"
{
    // beterna KWE 16.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterInsert_FN(var SalesHeaderArchive_PT: Record "Sales Header Archive"; RunTrigger_P: Boolean)
    var
        SalesHeaderArchiveExtended_LT: Record "Sales Header Archive Extended";
    begin
        // beterna KWE 16.08.2019
        // beterna USC 26.04.2017 (#901)
        with SalesHeaderArchive_PT do
            if not IsTemporary() then
                SalesHeaderArchiveExtended_LT.InsertSalesHeaderArchExtFromSalesHeaderArch(SalesHeaderArchive_PT);
    end;

    [Scope('OnPrem')]
    procedure OnAfterDelete_FN(var SalesHeaderArchive_PT: Record "Sales Header Archive"; RunTrigger_P: Boolean)
    var
        DocCommissionLineArchiv_LT: Record "Doc. Commission Line Archiv";
        SalesHeaderArchiveExtended_LT: Record "Sales Header Archive Extended";
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus COD5407816 OnAfterDeleteEvent_FN().
        // beterna USC 26.04.2017 (#901)
        with SalesHeaderArchive_PT do begin
            if not IsTemporary() then
                SalesHeaderArchiveExtended_LT.DeleteSalesHeaderArchExtFromSalesHeaderArch(SalesHeaderArchive_PT);

            // Fashion BEDAV TK 05.10.2015 Ticket 569
            DocCommissionLineArchiv_LT.Reset();
            DocCommissionLineArchiv_LT.SetRange(Type, DocCommissionLineArchiv_LT.Type::Sale);
            DocCommissionLineArchiv_LT.SetRange("Document Type", "Document Type");
            DocCommissionLineArchiv_LT.SetRange("Document No.", "No.");
            DocCommissionLineArchiv_LT.SetRange("Version No.", "Version No.");
            DocCommissionLineArchiv_LT.SetRange("Doc. No. Occurrence", "Doc. No. Occurrence");
            if not DocCommissionLineArchiv_LT.IsEmpty() then
                DocCommissionLineArchiv_LT.DeleteAll();
        end;
    end;
}

