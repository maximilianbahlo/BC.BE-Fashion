codeunit 5079239 "BET FN EDI Az Blob Storage" implements "BET FN EDI Storage"
{

    procedure DownloadFile(FullFileName: Text[2048]): Boolean
    begin
    end;

    procedure FileExists(FullFileName: Text[2048]): Boolean
    begin
    end;

    procedure DirectoryExists(Path: Text[2048]): Boolean
    begin
    end;

    procedure ReadDirectory(Path: Text[2048]): Record "Name/Value Buffer"
    begin
    end;

    procedure ReadFile(FullFileName: Text[2048]): List of [Text]
    begin
    end;

    procedure WriteFile(FileContent: List of [Text]; FileName: Text[2048]; IDReceiver: Text[35]; var ErrorResponse: Text[250]): Boolean
    begin
    end;

    procedure GetFileName(FullFileName: Text[2048]): Text[255]
    begin
    end;

    procedure CheckStorageConnection(): Boolean
    begin
    end;

    procedure DownloadImportFile(FullFileName: Text[2048])
    begin
    end;

    procedure DownloadExportFile(FullFileName: Text[2048])
    begin
    end;

    procedure DownloadExportFile(FullFileName: Text[2048]; ILNReceiver: Code[13])
    begin
    end;

    procedure ArchiveFile(var FullFileName: Text[2048])
    begin
    end;

    procedure ReadImportDirectory(): Record "Name/Value Buffer"
    begin
    end;

}
