codeunit 5232674 "BET FN Clr Assg INDESADV EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", OnBeforeDeleteEvent, '', false, false)]
    local procedure "Warehouse Receipt Header_OnBeforeDeleteEvent"(var Rec: Record "Warehouse Receipt Header"; RunTrigger: Boolean)
    var
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [edi] Clear link to Warehouse Receipt Header on IN DESADV.
            BETFNINDESADVMgt.ClearAssignedINDESADV(Rec);
    end;
}
