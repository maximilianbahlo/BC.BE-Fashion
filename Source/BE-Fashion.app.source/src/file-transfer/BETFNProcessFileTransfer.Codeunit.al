#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407724 "BET FN Process File Transfer"
{
    // beterna StK 13.10.17 - Erstellt
    // beterna KWE 11.07.19 - Beterna.NavAddins isoliert

    TableNo = "BET FN File Transfer Header";

    trigger OnRun()
    begin
        Code(Rec);
    end;

    var
        EventNo_G: Integer;

    local procedure "Code"(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        FileTransferLine_LT: Record "BET FN File Transfer Line";
        FileTransferSetup_LT: Record "BET FN File Transfer Setup";
        FileTransferLogEntry_LT: Record "BET FN File Transfer Log Entry";
        TempNameValueBuffer_LTT: Record "Name/Value Buffer" temporary;
        ProcessFileTransLogEntry_LC: Codeunit "BET FN Procs FileTrans Log Ent";
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
        CountFilesTransfered_L: Integer;
        UserIsNotAllowedToTransferFilesErr: Label 'User %1 is not allowed to transfer files.', Comment = '%1';
        StartFileTransferQst: Label 'Start file transfer %1 manually now?', Comment = '%1';
    begin
        if EventNo_G = 0 then
            EventNo_G := FileTransferMgt_LC.GetLastEventNo();

        FileTransferSetup_LT.Get();
        if not FileTransferSetup_LT."File Transfer is active" then
            exit;
        if (FileTransferSetup_LT."Only Allow Transfers By UserID" <> '') and (FileTransferSetup_LT."Only Allow Transfers By UserID" <> UserId()) then
            Error(UserIsNotAllowedToTransferFilesErr, UserId());
        if (FileTransferHeader_PT.Status <> FileTransferHeader_PT.Status::Ready) and (FileTransferHeader_PT.Status <> FileTransferHeader_PT.Status::"In Process") then
            FileTransferHeader_PT.TestField(Status, FileTransferHeader_PT.Status::Ready);
        if GuiAllowed() then
            if not Confirm(StrSubstNo(StartFileTransferQst, FileTransferHeader_PT."No."), true) then
                exit;

        FileTransferLine_LT.Reset();
        FileTransferLine_LT.SetRange("Document No.", FileTransferHeader_PT."No.");
        FileTransferLine_LT.LockTable();
        if FileTransferLine_LT.FindSet() then
            repeat
                // Dateibufferliste befüllen
                if FileTransferLine_LT.Type = FileTransferLine_LT.Type::Send then
                    FileTransferMgt_LC.GetLocalServerDirectoryFilesList(TempNameValueBuffer_LTT, FileTransferLine_LT."Local Folder")
                else
                    FileTransferMgt_LC.GetRemoteServerDirectoryFilesList(TempNameValueBuffer_LTT, FileTransferLine_LT."Remote Folder", FileTransferHeader_PT.Username, FileTransferHeader_PT.Password);

                TempNameValueBuffer_LTT.Reset();
                TempNameValueBuffer_LTT.SetFilter(Name, FileTransferLine_LT."File Filter");
                if TempNameValueBuffer_LTT.FindSet() then begin
                    CountFilesTransfered_L := 1;
                    repeat
                        Clear(ProcessFileTransLogEntry_LC);
                        // Init Log Entry
                        FileTransferMgt_LC.InitFileTransferLogEntry(FileTransferHeader_PT."No.",
                          FileTransferLine_LT."Line No.",
                          FileTransferLogEntry_LT,
                          EventNo_G,
                          TempNameValueBuffer_LTT.Name);
                        if FileTransferLine_LT."COMMIT Before Transfer" then
                            Commit();
                        // Start Dateitransfer
                        if FileTransferHeader_PT."Transfer Type" <> FileTransferHeader_PT."Transfer Type"::"Local Transfer" then
                            TransferNoneLocal(FileTransferHeader_PT, FileTransferLogEntry_LT, TempNameValueBuffer_LTT);
                        CountFilesTransfered_L += 1;
                        if FileTransferLine_LT."COMMIT After Transfer" then
                            Commit();
                        // Warten auf Netzwerkressourcen
                        if FileTransferLine_LT."Sleep Time Between Files" <> 0 then
                            Sleep(FileTransferLine_LT."Sleep Time Between Files");
                    until TempNameValueBuffer_LTT.Next() = 0;
                end;
            until FileTransferLine_LT.Next() = 0;
    end;

    local procedure TransferNoneLocal(var FileTransferHeader_PT: Record "BET FN File Transfer Header"; var FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry"; NameValueBuffer_PTT: Record "Name/Value Buffer" temporary)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
        ProcessFileTransLogEntry_LC: Codeunit "BET FN Procs FileTrans Log Ent";
        ErrorText_L: Text[250];
        Directory_L: Text;
        Filename_L: Text;
        LastIndexOf_L: Integer;
        SizeInBytesBuffer_L: BigInteger;
    begin
        // TODO beterna KWE 11.07.19 - derzeit auskommentiert
        // Berechne MD5 Prüfsumme vor Transfer
        // if not FileTransferHeader_PT."Deactivate MD5 Check" then begin
        //  IF FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send then begin
        //    FileTransferLogEntry_PT."Locale MD5-Checksum" := COPYSTR(FtpManagement_LC.GetMD5Checksum(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename,FALSE),1,MaxStrLen(FileTransferLogEntry_PT."Locale MD5-Checksum"));
        //  end else begin
        //    FileTransferLogEntry_PT."Remote MD5-Checksum" := COPYSTR(FtpManagement_LC.GetMD5Checksum(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename,TRUE),1,MaxStrLen(FileTransferLogEntry_PT."Remote MD5-Checksum"));
        //  end;
        // end;

        // Original Dateieigenschaften
        if FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send then
            FileTransferMgt_LC.GetLocalServerFileProperties(NameValueBuffer_PTT.Value, FileTransferLogEntry_PT."File Date", FileTransferLogEntry_PT."File Time", SizeInBytesBuffer_L)
        else begin
            LastIndexOf_L := LastIndexOf(NameValueBuffer_PTT.Value, '/');
            Directory_L := CopyStr(NameValueBuffer_PTT.Value, 1, LastIndexOf_L);
            Filename_L := CopyStr(NameValueBuffer_PTT.Value, LastIndexOf_L, StrLen(NameValueBuffer_PTT.Value) - LastIndexOf_L);
            FileTransferMgt_LC.GetRemoteServerFileProperties(Directory_L, Filename_L, FileTransferLogEntry_PT."File Date", FileTransferLogEntry_PT."File Time", FileTransferHeader_PT.Username, FileTransferHeader_PT.Password);
            //TODO    WriteErrorToLogEntry(FileTransferLogEntry_PT,Text001_L);
        end;
        FileTransferLogEntry_PT.Modify();

        // Transferieren
        ClearLastError();
        Clear(ErrorText_L);
        Clear(ProcessFileTransLogEntry_LC);
        Commit();
        if not ProcessFileTransLogEntry_LC.Run(FileTransferLogEntry_PT) then begin
            ErrorText_L := StrSubstNo(GetLastErrorText(), 1, MaxStrLen(ErrorText_L));
            WriteErrorToLogEntry(FileTransferLogEntry_PT, ErrorText_L);
        end else begin
            FileTransferLogEntry_PT.Get(FileTransferLogEntry_PT."Entry No.");
            // Berechne MD5 Prüfsumme nach Transfer
            // TODO beterna KWE 11.07.19 - derzeit auskommentiert
            //  if not FileTransferHeader_PT."Deactivate MD5 Check" then begin
            //    IF FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send THEN
            //      FileTransferLogEntry_PT."Remote MD5-Checksum" := COPYSTR(FtpManagement_LC.GetMD5Checksum(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename,TRUE),1,MaxStrLen(FileTransferLogEntry_PT."Remote MD5-Checksum"))
            //    ELSE
            //      FileTransferLogEntry_PT."Locale MD5-Checksum" := COPYSTR(FtpManagement_LC.GetMD5Checksum(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename,FALSE),1,MaxStrLen(FileTransferLogEntry_PT."Locale MD5-Checksum"));
            //    IF FileTransferLogEntry_PT."Locale MD5-Checksum" <> FileTransferLogEntry_PT."Remote MD5-Checksum" then begin
            //      ErrorText_L := StrSubstNo(Text002_L,1,MaxStrLen(ErrorText_L));
            //      WriteErrorToLogEntry(FileTransferLogEntry_PT,ErrorText_L);
            //      // Lösche Ziel bei Übertragungsfehlern? Oder Dateiverarbeitung über erfolgreiche Transfer Log. Entry
            //      {
            //      IF FileTransferLogEntry_PT.Type::Send THEN
            //          FileTransfer_GDNET.DeleteFile(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename)
            //      ELSE
            //        File.Erase(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename);
            //      }
            //    end else begin
            //      IF FileTransferLogEntry_PT."File Moved" then begin
            //        IF FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send THEN
            //          File.Erase(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename)
            //        ELSE
            //          FileTransfer_GDNET.DeleteFile(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename);
            // //TODO          FtpManagement_LC.DeleteFile();
            //      end;
            //      FileTransferLogEntry_PT."Successfully Transfered" := TRUE;
            //    end;
            //  end;
            FileTransferLogEntry_PT.Modify();
        end;
    end;

    local procedure TransferLocal(var FileTransferHeader_PT: Record "BET FN File Transfer Header"; var FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry"; NameValueBuffer_PTT: Record "Name/Value Buffer" temporary)
    var
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
        SizeInBytesBuffer_L: BigInteger;
    begin
        // Berechne MD5 Prüfsumme vor Transfer
        // TODO beterna KWE 11.07.19 - derzeit auskommentiert
        // if not FileTransferHeader_PT."Deactivate MD5 Check" then begin
        //  IF FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send then begin
        //    FileTransferLogEntry_PT."Locale MD5-Checksum" := COPYSTR(FtpManagement_LC.GetMD5Checksum(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename,FALSE),1,MaxStrLen(FileTransferLogEntry_PT."Locale MD5-Checksum"));
        //  end else begin
        //    FileTransferLogEntry_PT."Remote MD5-Checksum" := COPYSTR(FtpManagement_LC.GetMD5Checksum(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename,FALSE),1,MaxStrLen(FileTransferLogEntry_PT."Remote MD5-Checksum"));
        //  end;
        // end;
        // Original Dateieigenschaften
        if FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send then
            FileTransferMgt_LC.GetLocalServerFileProperties(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename, FileTransferLogEntry_PT."File Date", FileTransferLogEntry_PT."File Time", SizeInBytesBuffer_L)
        else
            FileTransferMgt_LC.GetLocalServerFileProperties(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename, FileTransferLogEntry_PT."File Date", FileTransferLogEntry_PT."File Time", SizeInBytesBuffer_L);
        FileTransferLogEntry_PT.Modify();

        // Transferieren
        // TODO
        /*
        ClearLastError();
        Clear(ErrorText_L);
        Clear(ProcessFileTransLogEntry_LC);
        ProcessFileTransLogEntry_LC.SetFileTransferConnection(FileTransfer_GDNET);
        Commit();
        if not ProcessFileTransLogEntry_LC.Run(FileTransferLogEntry_PT) then begin
          ErrorText_L := StrSubstNo(GETLASTERRORTEXT,1,MaxStrLen(ErrorText_L));
          WriteErrorToLogEntry(FileTransferLogEntry_PT,ErrorText_L);
        end else begin
          FileTransferLogEntry_PT.Get(FileTransferLogEntry_PT."Entry No.");
          // Berechne MD5 Prüfsumme nach Transfer
          if not FileTransferHeader_PT."Deactivate MD5 Check" then begin
            IF FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send THEN
              FileTransferLogEntry_PT."Remote MD5-Checksum" := COPYSTR(FileTransfer_GDNET.GetMD5Checksum(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename,TRUE),1,MaxStrLen(FileTransferLogEntry_PT."Remote MD5-Checksum"))
            ELSE
              FileTransferLogEntry_PT."Locale MD5-Checksum" := COPYSTR(FileTransfer_GDNET.GetMD5Checksum(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename,FALSE),1,MaxStrLen(FileTransferLogEntry_PT."Locale MD5-Checksum"));
            IF FileTransferLogEntry_PT."Locale MD5-Checksum" <> FileTransferLogEntry_PT."Remote MD5-Checksum" then begin
              ErrorText_L := StrSubstNo(Text002_L,1,MaxStrLen(ErrorText_L));
              WriteErrorToLogEntry(FileTransferLogEntry_PT,ErrorText_L);
              // Lösche Ziel bei Übertragungsfehlern? Oder Dateiverarbeitung über erfolgreiche Transfer Log. Entry
              {
              IF FileTransferLogEntry_PT.Type::Send THEN
                  FileTransfer_GDNET.DeleteFile(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename)
              ELSE
                File.Erase(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename);
              }
            end else begin
              IF FileTransferLogEntry_PT."File Moved" then begin
                IF FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send THEN
                  File.Erase(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename)
                ELSE
                  FileTransfer_GDNET.DeleteFile(FileTransferLogEntry_PT."Remote Folder" + FileTransferLogEntry_PT.Filename);
              end;
              FileTransferLogEntry_PT."Successfully Transfered" := TRUE;
            end;
          end;
          FileTransferLogEntry_PT.Modify();
        end;
        */

    end;

    local procedure SetEventNo(EventNo_P: Integer)
    begin
        EventNo_G := EventNo_P;
    end;

    local procedure WriteErrorToLogEntry(var FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry"; ErrorText_P: Text[250])
    begin
        FileTransferLogEntry_PT."Has Error" := true;
        FileTransferLogEntry_PT."Error Text" := ErrorText_P;
        FileTransferLogEntry_PT.Modify();
    end;

    local procedure LastIndexOf(Text_P: Text; Substring_P: Text): Integer
    var
        Text_L: Text;
        SearchString_L: Text;
        TextLength_L: Integer;
        Pos_L: Integer;
    begin
        if (Text_P = '') or (Substring_P = '') then
            exit(0);

        Text_L := Text_P;
        TextLength_L := StrLen(Substring_P);

        while StrLen(Text_L) >= TextLength_L do begin
            Pos_L := StrLen(Text_L) - TextLength_L + 1;
            if Pos_L < 1 then
                exit(0);
            SearchString_L := CopyStr(Text_L, Pos_L, TextLength_L);

            if SearchString_L = Substring_P then
                exit(Pos_L);

            Text_L := CopyStr(Text_L, 1, StrLen(Text_L) - 1);
        end;

        exit(0);
    end;
}
#endif