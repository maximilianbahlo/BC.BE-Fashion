codeunit 5407816 T_5107_SalesHeaderArchive_EH
{
    // beterna USC 26.04.2017 Objekt angelegt
    // beterna USC 26.04.2017 Datensätze in Sales Header Archive Extended-Tabelle mit anlegen und löschen (#901)
    // beterna KWE 16.08.2019 - "OnAfterDeleteEvent", "OnAfterInsert" erweitert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header Archive", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsert(var Rec: Record "Sales Header Archive"; RunTrigger: Boolean)
    var
        SalesHeaderArchiveFunctions_LC: Codeunit "Sales Header Archive Functions";
    begin
        // beterna KWE 16.08.2019
        SalesHeaderArchiveFunctions_LC.OnAfterInsert_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header Archive", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Sales Header Archive"; RunTrigger: Boolean)
    var
        SalesHeaderArchiveFunctions_LC: Codeunit "Sales Header Archive Functions";
    begin
        // beterna KWE 16.08.2019
        if RunTrigger then
            SalesHeaderArchiveFunctions_LC.OnAfterDelete_FN(Rec, RunTrigger);
    end;
}

