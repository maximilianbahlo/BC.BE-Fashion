/// <summary>
/// Codeunit contains event subscribers for table 5772 "Registered Whse. Activity Hdr.".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407753 "BET FN T5772RegdWhseActivHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Registered Whse. Activity Hdr.", OnBeforeInsertEvent, '', false, false)]
    local procedure RegisteredWhseActivityHdr_OnBeforeInsertEvent(var Rec: Record "Registered Whse. Activity Hdr."; RunTrigger: Boolean)
    var
        RegWhseActHdrFunctions_LC: Codeunit "BET FN Regd WhseActivHdr Funcs";
    begin
        if RunTrigger then
            // [cronus-object-functions] Fill registered-fields.
            RegWhseActHdrFunctions_LC.FillRegisteredFields(Rec);
    end;
}

