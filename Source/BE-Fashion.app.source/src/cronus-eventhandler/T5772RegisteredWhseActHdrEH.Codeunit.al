/// <summary>
/// Codeunit contains event subscribers for table 5772 "Registered Whse. Activity Hdr.".
/// </summary>
codeunit 5407753 T_5772_RegisteredWhseActHdr_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Registered Whse. Activity Hdr.", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Registered Whse. Activity Hdr."; RunTrigger: Boolean)
    var
        RegWhseActHdrFunctions_LC: Codeunit "Reg. Whse. Act. Hdr. Functions";
    begin
        if RunTrigger then
            RegWhseActHdrFunctions_LC.OnBeforeInsertEvent_FN(Rec);
    end;
}

