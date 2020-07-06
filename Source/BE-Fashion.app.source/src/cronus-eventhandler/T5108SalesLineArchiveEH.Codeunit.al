codeunit 5232649 T_5108_SalesLineArchive_EH
{
    // beterna KWE 16.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line Archive", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Sales Line Archive"; RunTrigger: Boolean)
    var
        SalesLineArchiveFunctions_LC: Codeunit "Sales Line Archive Functions";
    begin
        // beterna KWE 16.08.2019
        // Delete Commission Lines
        if RunTrigger then
            SalesLineArchiveFunctions_LC.DeleteCommissionLines_FN(Rec);  // Fashion PROV
    end;
}

