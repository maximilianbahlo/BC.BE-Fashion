codeunit 5079255 "BET FN FileDropManagement"
{
    procedure FileDropBegin(FileName: Text)
    begin
        FileDropInProgress := true;
        CurrentFileName := FileName;
    end;

    procedure FileDrop(Data: Text)
    begin
        if StrPos(Data, 'data:') <> 0 then
            Data := CopyStr(Data, StrPos(Data, ',') + 1);

        DataString.Append(Data);
    end;

    procedure FileDropEnd()
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        OutStream: OutStream;
        InStream: InStream;
        ToFile: Text;
    begin
        TempBlob.CreateOutStream(OutStream);
        Base64Convert.FromBase64(DataString.ToText(), OutStream);
        TempBlob.CreateInStream(InStream);
        ToFile := GetCurrentFileName();
        DownloadFromStream(InStream, 'Download', '', '', ToFile);
        FileDropInProgress := false;
    end;

    procedure GetCurrentFileName(): Text
    begin
        exit(CurrentFileName);
    end;

    var
        FileDropInProgress: Boolean;
        CurrentFileName: Text;
        DataString: TextBuilder;
}