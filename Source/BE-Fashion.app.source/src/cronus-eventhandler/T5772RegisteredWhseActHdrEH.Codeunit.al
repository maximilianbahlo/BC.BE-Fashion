codeunit 5407753 T_5772_RegisteredWhseActHdr_EH
{
    // beterna CLI 26.04.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD7307 ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Registered Whse. Activity Hdr.", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Registered Whse. Activity Hdr."; RunTrigger: Boolean)
    var
        RegWhseActHdrFunctions_LC: Codeunit "Reg. Whse. Act. Hdr. Functions";
    begin
        if RunTrigger then
            RegWhseActHdrFunctions_LC.OnBeforeInsertEvent_FN(Rec);
    end;
}

