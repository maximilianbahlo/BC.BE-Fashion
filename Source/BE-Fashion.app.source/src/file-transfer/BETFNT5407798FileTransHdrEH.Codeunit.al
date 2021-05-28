#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407721 "BET FN T5407798FileTransHdrEH"
{
    // beterna StK 13.10.17 - Erstellt
    // beterna KT DP 29.05.2019  - Events korrigiert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent(var Rec: Record "BET FN File Transfer Header"; RunTrigger: Boolean)
    var
        TempxFileTransferHeader_LTT: Record "BET FN File Transfer Header" temporary;
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        TempxFileTransferHeader_LTT.Init();
        FileTransferMgt_LC.InitFileTransferHeader(Rec, TempxFileTransferHeader_LTT);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent(var Rec: Record "BET FN File Transfer Header"; RunTrigger: Boolean)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        FileTransferMgt_LC.DeleteFileTransferLines(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; RunTrigger: Boolean)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if RunTrigger then
            FileTransferMgt_LC.TestStatusOnHold(Rec."No.");
        FileTransferMgt_LC.SetUserModified(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; RunTrigger: Boolean)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if RunTrigger then
            FileTransferMgt_LC.TestStatusOnHold(Rec."No.");
        // FileTransferMgt_LC.SetUserModified(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Transfer Type', false, false)]
    local procedure OnAfterValidateTransferType(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec."Transfer Type" <> xRec."Transfer Type") then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo("Transfer Type"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure OnAfterValidateNo(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        FileTransferMgt_LC.InitFileTransferHeader(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Status', false, false)]
    local procedure OnAfterValidateStatus(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec.Status <> xRec.Status) and (Rec.Status = Rec.Status::Ready) then
            FileTransferMgt_LC.CheckFileTransfer(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Server', false, false)]
    local procedure OnAfterValidateServer(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec.Server <> xRec.Server) then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo(Server));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Port', false, false)]
    local procedure OnAfterValidatePort(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec.Port <> xRec.Port) then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo(Port));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Username', false, false)]
    local procedure OnAfterValidateUsername(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec.Username <> xRec.Username) then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo(Username));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Password', false, false)]
    local procedure OnAfterValidatePassword(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec.Password <> xRec.Password) then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo(Password));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'COMMIT Before Transfer', false, false)]
    local procedure OnAfterValidateCOMMITBeforeTransfer(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec."COMMIT Before Transfer" <> xRec."COMMIT Before Transfer") then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo("COMMIT Before Transfer"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'COMMIT After Transfer', false, false)]
    local procedure OnAfterValidateCOMMITAfterTransfer(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec."COMMIT After Transfer" <> xRec."COMMIT After Transfer") then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo("COMMIT After Transfer"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Deactivate MD5 Check', false, false)]
    local procedure OnAfterValidateDeactivateMD5Check(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec."Deactivate MD5 Check" <> xRec."Deactivate MD5 Check") then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo("Deactivate MD5 Check"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Sleep Time Between Files', false, false)]
    local procedure OnAfterValidateSleepTimeBetweenFiles(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec."Sleep Time Between Files" <> xRec."Sleep Time Between Files") then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo("Sleep Time Between Files"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN File Transfer Header", 'OnAfterValidateEvent', 'Max. No. of Filetransfers', false, false)]
    local procedure OnAfterValidateMaxNoofFiletransfers(var Rec: Record "BET FN File Transfer Header"; var xRec: Record "BET FN File Transfer Header"; CurrFieldNo: Integer)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        if Rec.IsTemporary() then
            exit;
        if (Rec."Max. No. of Filetransfers" <> xRec."Max. No. of Filetransfers") then
            FileTransferMgt_LC.UpdateFileTransferLine(Rec, Rec.FieldNo("Max. No. of Filetransfers"));
    end;
}
#endif