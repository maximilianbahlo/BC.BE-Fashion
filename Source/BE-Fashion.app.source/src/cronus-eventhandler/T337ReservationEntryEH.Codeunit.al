codeunit 5407823 "T_337_ReservationEntry EH"
{
    // beterna DAN 08.11.17 erstellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Reservation Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertReservationEntry(var Rec: Record "Reservation Entry"; RunTrigger: Boolean)
    var
        IdentNoMgmt_LC: Codeunit "Ident No. Mgmt.";
    begin
        IdentNoMgmt_LC.AddFNFieldsResEntry(Rec);
        if not Rec.IsTemporary() then
            IdentNoMgmt_LC.CreateIdentCardFromResEntry(Rec);
    end;
}

