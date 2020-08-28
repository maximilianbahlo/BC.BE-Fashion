/// <summary>
/// Codeunit contains event subscribers for table 337 "Reservation Entry".
/// Modules: [ident]
/// </summary>
codeunit 5407823 "T_337_ReservationEntry EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Reservation Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertReservationEntry(var Rec: Record "Reservation Entry"; RunTrigger: Boolean)
    var
        IdentNoMgmt_LC: Codeunit "Ident No. Mgmt.";
    begin
        // [ident]
        IdentNoMgmt_LC.AddFNFieldsResEntry(Rec);

        if not Rec.IsTemporary() then
            // [ident]
            IdentNoMgmt_LC.CreateIdentCardFromResEntry(Rec);
    end;
}

