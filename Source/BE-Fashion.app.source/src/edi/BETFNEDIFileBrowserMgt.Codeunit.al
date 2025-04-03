codeunit 5079285 "BET FN EDI File Browser Mgt"
{
    Access = Public;

    var
        HideDialog: Boolean;

    procedure SetHideDialog(HideDialogParam: Boolean)
    begin
        HideDialog := HideDialogParam;
    end;

    procedure UpdateFileBrowser(var BETFNEDIFileBrowser: Record "BET FN EDI File Browser")
    var
        TempNameValueBuffer: Record "Name/Value Buffer" temporary;
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        NextEntryNo: Integer;
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        BETFNEDIMgt.GetHandler(BETFNEDIStorage);
        BETFNEDIStorage.ReadImportDirectory(TempNameValueBuffer);

        BETFNEDIFileBrowser.Reset();
        BETFNEDIFileBrowser.DeleteAll();

        NextEntryNo := 1;
        TempNameValueBuffer.Reset();
        if TempNameValueBuffer.FindSet() then
            repeat
                BETFNEDIFileBrowser.Init();
                NextEntryNo := NextEntryNo + 1;
                BETFNEDIFileBrowser."Entry No." := NextEntryNo;
                GetFileInformation(TempNameValueBuffer."Value Long", BETFNEDIFileBrowser);
                BETFNEDIFileBrowser.Insert();
            until TempNameValueBuffer.Next() = 0;
    end;

    procedure InitFileImportFromBrowser(var BETFNEDIFileBrowser: Record "BET FN EDI File Browser")
    var
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        TempBETFNEDIFileBrowser: Record "BET FN EDI File Browser" temporary;
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
        IDReceiverDoesNotMatchCompanyGLNErr: Label 'File %1 can not be imported for Company %2. ID Receiver %3 does not match to Company GLN %4.', Comment = '%1 %2 %3 %4';
        ImportFilesTxt: Label 'Import Files: ';
        UnknownMessageNameTxt: Label 'Unknown Message Name';
        ErrorText: Text;
    begin
        BETFNEDISetup.Get();

        BETFNEDIFileBrowser.SetCurrentKey(Priority);
        if BETFNEDIFileBrowser.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNEDIFileBrowser.Count(), ImportFilesTxt);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                GetFileInformation(BETFNEDIFileBrowser."Full File Name", TempBETFNEDIFileBrowser);
                Clear(BETFNEDIMgt);
                SetHideDialog(true);
                if BETFNEDIFileBrowser."For Current Company" then
                    case TempBETFNEDIFileBrowser."Message Name" of
                        BETFNEDISetup."ORDERS Message name":
                            ImportSingleEDIFile(BETFNEDISetup."ORDERS Message name", BETFNEDIFileBrowser."Full File Name");
                        BETFNEDISetup."SLSRPT Message name":
                            ImportSingleEDIFile(BETFNEDISetup."SLSRPT Message name", BETFNEDIFileBrowser."Full File Name");
                        BETFNEDISetup."INVRPT Message name":
                            ImportSingleEDIFile(BETFNEDISetup."INVRPT Message name", BETFNEDIFileBrowser."Full File Name");
                        BETFNEDISetup."PRICAT Message Name":
                            ImportSingleEDIFile(BETFNEDISetup."PRICAT Message Name", BETFNEDIFileBrowser."Full File Name");
                        BETFNEDISetup."ORDRSP Message name":
                            ImportSingleEDIFile(BETFNEDISetup."ORDRSP Message name", BETFNEDIFileBrowser."Full File Name");
                        BETFNEDISetup."DESADV Message name":
                            ImportSingleEDIFile(BETFNEDISetup."DESADV Message name", BETFNEDIFileBrowser."Full File Name");
                        BETFNEDISetup."INVOIC Message name":
                            ImportSingleEDIFile(BETFNEDISetup."INVOIC Message name", BETFNEDIFileBrowser."Full File Name");
#pragma warning disable AL0432 // Task#37394 
                        BETFNEDISetup."REMADV Message Name":
                            ImportSingleEDIFile(BETFNEDISetup."REMADV Message Name", BETFNEDIFileBrowser."Full File Name");
#pragma warning restore AL0432 // Task#37394
                        else begin
                            IsHandled := false;
#pragma warning disable AL0432
                            OnInitFileImportFromBrowserElseCase(TempBETFNEDIFileBrowser."Message Name", BETFNEDIFileBrowser."Full File Name", IsHandled);
#pragma warning restore AL0432
                            OnInitFileImportFromBrowserElseCaseEx(TempBETFNEDIFileBrowser."Message Name", BETFNEDIFileBrowser."Full File Name", HideDialog, IsHandled);

                            if not IsHandled then begin
                                BETFNEDIMgt.CreateEventJournalEntry(BETFNEDIEventJournal, true);
                                BETFNEDIMgt.FinishEventJournalEntry(BETFNEDIEventJournal, BETFNEDIFileBrowser."Full File Name", true, UnknownMessageNameTxt, "BET FN EDI Ev. Jnl. Doc. Type"::" ");
                            end;
                        end;
                    end
                else begin

                    // Fashion CZ 23.05.16 ...
                    ErrorText := StrSubstNo(IDReceiverDoesNotMatchCompanyGLNErr, BETFNEDIFileBrowser."Full File Name", CompanyName(), BETFNEDIFileBrowser."ID Receiver", BETFNEDIMgt.GetGLN("BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText));
                    if not GuiAllowed() then begin
                        BETFNEDIMgt.CreateEventJournalEntry(BETFNEDIEventJournal, true);
                        BETFNEDIMgt.FinishEventJournalEntry(BETFNEDIEventJournal, BETFNEDIFileBrowser."Full File Name", true, ErrorText, "BET FN EDI Ev. Jnl. Doc. Type"::" ");
                    end else
                        Error(ErrorText);

                end;
            until BETFNEDIFileBrowser.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    [Obsolete('#27999 Pending removal - Replaced by procedure GetFileInformation', '23.0')]
    procedure GetFileInformations(FullFileName: Text[250]; var BETFNEDIFileBrowser: Record "BET FN EDI File Browser")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ErrorText: Text;
        StringBuffer: Text[250];
        Line: Text;
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField(Separator);

        BETFNEDIMgt.GetHandler(BETFNEDIStorage);
        ImportFileList := BETFNEDIStorage.ReadFile(FullFileName);
        OnGetFileInformationOnAfterReadFileImpList(ImportFileList);
        if ImportFileList.Count() > 0 then begin
            Line := ImportFileList.Get(1);
            BETFNEDIMgt.RemoveBOM(Line);

            BETFNEDIFileBrowser."File Name" := CopyStr(BETFNEDIStorage.GetFileName(FullFileName), 1, MaxStrLen(BETFNEDIFileBrowser."File Name"));
            BETFNEDIFileBrowser."Full File Name" := FullFileName;
            BETFNEDIFileBrowser."Record Key" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."Record Key"));
            if CopyStr(BETFNEDIFileBrowser."Record Key", 1, 3) = 'BTE' then begin
                BETFNEDIFileBrowser."Message Name" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."Message Name"));

                if BETFNEDIFileBrowser."Message Name" in
                  [BETFNEDISetup."ORDERS Message name", BETFNEDISetup."SLSRPT Message name", BETFNEDISetup."INVRPT Message name"]
                then begin
                    StringBuffer := BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator);
                    StringBuffer := BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator);
                end;

                BETFNEDIFileBrowser."ID Receiver" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."ID Receiver"));
                BETFNEDIFileBrowser."ID Sender" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."ID Sender"));

                BETFNEDIFileBrowser."For Current Company" := (BETFNEDIFileBrowser."ID Receiver" = BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText));    // Fashion CZ 23.05.16

            end else
                BETFNEDIFileBrowser."Record Key" := '';
            case BETFNEDIFileBrowser."Message Name" of
                BETFNEDISetup."PRICAT Message Name":
                    BETFNEDIFileBrowser.Priority := 0;
                BETFNEDISetup."ORDRSP Message name":
                    BETFNEDIFileBrowser.Priority := 1;
                BETFNEDISetup."DESADV Message name":
                    BETFNEDIFileBrowser.Priority := 2;
                BETFNEDISetup."INVOIC Message name":
                    BETFNEDIFileBrowser.Priority := 3;
                BETFNEDISetup."ORDERS Message name":
                    BETFNEDIFileBrowser.Priority := 4;
                BETFNEDISetup."SLSRPT Message name":
                    BETFNEDIFileBrowser.Priority := 5;
                BETFNEDISetup."INVRPT Message name":
                    BETFNEDIFileBrowser.Priority := 6;
                else
                    BETFNEDIFileBrowser.Priority := 10;
            end;
        end;
    end;

    procedure GetFileInformation(FullFileName: Text[2048]; var BETFNEDIFileBrowser: Record "BET FN EDI File Browser")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ErrorText: Text;
        StringBuffer: Text[250];
        Line: Text;
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField(Separator);

        BETFNEDIMgt.GetHandler(BETFNEDIStorage);
        ImportFileList := BETFNEDIStorage.ReadFile(FullFileName);
        OnGetFileInformationOnAfterReadFileImpList(ImportFileList);
        if ImportFileList.Count() > 0 then begin
            Line := ImportFileList.Get(1);
            BETFNEDIMgt.RemoveBOM(Line);

            BETFNEDIFileBrowser."File Name" := CopyStr(BETFNEDIStorage.GetFileName(FullFileName), 1, MaxStrLen(BETFNEDIFileBrowser."File Name"));
            BETFNEDIFileBrowser."Full File Name" := FullFileName;
            BETFNEDIFileBrowser."Record Key" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."Record Key"));
            if CopyStr(BETFNEDIFileBrowser."Record Key", 1, 3) = 'BTE' then begin
                BETFNEDIFileBrowser."Message Name" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."Message Name"));

                if BETFNEDIFileBrowser."Message Name" in
                  [BETFNEDISetup."ORDERS Message name", BETFNEDISetup."SLSRPT Message name", BETFNEDISetup."INVRPT Message name"]
                then begin
                    StringBuffer := BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator);
                    StringBuffer := BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator);
                end;

                BETFNEDIFileBrowser."ID Receiver" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."ID Receiver"));
                BETFNEDIFileBrowser."ID Sender" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, BETFNEDISetup.Separator), 1, MaxStrLen(BETFNEDIFileBrowser."ID Sender"));

                BETFNEDIFileBrowser."For Current Company" := (BETFNEDIFileBrowser."ID Receiver" = BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText));    // Fashion CZ 23.05.16

            end else
                BETFNEDIFileBrowser."Record Key" := '';
            case BETFNEDIFileBrowser."Message Name" of
                BETFNEDISetup."PRICAT Message Name":
                    BETFNEDIFileBrowser.Priority := 0;
                BETFNEDISetup."ORDRSP Message name":
                    BETFNEDIFileBrowser.Priority := 1;
                BETFNEDISetup."DESADV Message name":
                    BETFNEDIFileBrowser.Priority := 2;
                BETFNEDISetup."INVOIC Message name":
                    BETFNEDIFileBrowser.Priority := 3;
                BETFNEDISetup."ORDERS Message name":
                    BETFNEDIFileBrowser.Priority := 4;
                BETFNEDISetup."SLSRPT Message name":
                    BETFNEDIFileBrowser.Priority := 5;
                BETFNEDISetup."INVRPT Message name":
                    BETFNEDIFileBrowser.Priority := 6;
                else
                    BETFNEDIFileBrowser.Priority := 10;
            end;
        end;
    end;

    /// <summary>
    /// Imports EDI messages based on the EDI File Browser
    /// </summary>
    /// <param name="FilterText"></param>
    procedure StartImportEdiFiles(FilterText: Text)
    var
        TempBETFNEDIFileBrowser: Record "BET FN EDI File Browser" temporary;
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
    begin
        // !! if FilterText_P = '' then
        // !!   exit;

        Clear(BETFNEDIMgt);
        TempBETFNEDIFileBrowser.Reset();
        TempBETFNEDIFileBrowser.DeleteAll();

        UpdateFileBrowser(TempBETFNEDIFileBrowser);
        TempBETFNEDIFileBrowser.SetFilter("Message Name", FilterText);
        InitFileImportFromBrowser(TempBETFNEDIFileBrowser);
    end;

    /// <summary>
    /// Imports an EDI message and, if necessary, writes an error if the import did not work
    /// </summary>
    /// <param name="MessageType"></param>
    /// <param name="FullFileName"></param>
    procedure ImportSingleEDIFile(MessageType: Text; FullFileName: Text)
    var
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        BETFNEDIEventJournal2: Record "BET FN EDI Event Journal";
        BETFNEDIImportMessage: Codeunit "BET FN EDI Import Message";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        ErrorDuringImportTxt: Label 'An error occured during the Import. Description: %1.', Comment = '%1';
        ErrorText: Text;
    begin
        Clear(BETFNEDIImportMessage);
        BETFNEDIImportMessage.SetInEdiSourceType(MessageType);
        BETFNEDIImportMessage.SetFileName(FullFileName);
        BETFNEDIImportMessage.SetHideDialog(HideDialog);
        Commit();
        if not BETFNEDIImportMessage.Run() then begin

            ErrorText := StrSubstNo(ErrorDuringImportTxt, GetLastErrorText());

            BETFNEDIEventJournal2.Reset();
            BETFNEDIEventJournal2.SetRange("File Name", FullFileName);
            BETFNEDIEventJournal2.SetRange(ErrorText, ErrorText);
            BETFNEDIEventJournal2.SetRange(EventType, BETFNEDIEventJournal2.EventType::Import);
            BETFNEDIEventJournal2.SetRange(Finished, false);
            if BETFNEDIEventJournal2.IsEmpty() then begin
                Clear(BETFNEDIMgt);
                BETFNEDIMgt.CreateEventJournalEntry(BETFNEDIEventJournal, true);
                BETFNEDIMgt.FinishEventJournalEntry(BETFNEDIEventJournal, CopyStr(FullFileName, 1, 2048), true, ErrorText, BETFNEDIMgt.GetEdiMessageType2(MessageType));
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetFileInformationOnAfterReadFileImpList(var ImportFileList: List of [Text])
    begin
    end;

    [Obsolete('replaced by OnInitFileImportFromBrowserElseCaseEx', '22.2')]
    [IntegrationEvent(false, false)]
    local procedure OnInitFileImportFromBrowserElseCase(MessageName: Text; FileName: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitFileImportFromBrowserElseCaseEx(MessageName: Text; FileName: Text; HideDialog: Boolean; var IsHandled: Boolean)
    begin
    end;
}
