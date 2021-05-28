#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407722 "BET FN T5407799FileTransLnEH"
{
    // beterna StK 13.10.17 - Erstellt
    // beterna KT DP 29.05.2019  - Event korrigiert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5407799, 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent(var Rec: Record "BET FN File Transfer Line"; RunTrigger: Boolean)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if (Rec.IsTemporary()) or (not RunTrigger) then
            exit;
        FileTransferMgt_LC.TestStatusOnHold(Rec."Document No.");
        FileTransferMgt_LC.InitFileTransferLine(Rec);
        FileTransferMgt_LC.SetUserModifiedLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5407799, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent(var Rec: Record "BET FN File Transfer Line"; var xRec: Record "BET FN File Transfer Line"; RunTrigger: Boolean)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if (Rec.IsTemporary()) or (not RunTrigger) then
            exit;
        FileTransferMgt_LC.TestStatusOnHold(Rec."Document No.");
        FileTransferMgt_LC.SetUserModifiedLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5407799, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent(var Rec: Record "BET FN File Transfer Line"; RunTrigger: Boolean)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if (Rec.IsTemporary()) or (not RunTrigger) then
            exit;
        FileTransferMgt_LC.TestStatusOnHold(Rec."Document No.");
    end;
}
#endif