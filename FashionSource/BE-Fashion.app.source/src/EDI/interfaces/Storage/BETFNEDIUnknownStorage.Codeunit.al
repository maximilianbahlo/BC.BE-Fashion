/// <summary>
/// Provides the error handling implementation for unknown EDI storage values.
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079265 "BET FN EDI Unknown Storage" implements "BET FN EDI Storage"
{
    Permissions = tabledata "BET FN EDI Setup" = r;
    Access = Public;

    trigger OnRun()
    begin
        ShowMessage();
    end;

    var
        InvalidValueErr: Label 'Invalid value assigned for %1. Please assign a new value in %2.', Comment = '%1 = Interface name, %2 = Setup table name';

    #region wrapper
    procedure DownloadFile(FullFileName: Text[2048]): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    procedure FileExists(FullFileName: Text[2048]): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    procedure DirectoryExists(Path: Text[2048]): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    procedure ReadDirectory(Path: Text[2048]; var NameValueBuffer: Record "Name/Value Buffer" temporary);
    begin
        ShowMessage();
    end;

    procedure ReadFile(FullFileName: Text[2048]): List of [Text];
    var
        List: List of [Text];
    begin
        ShowMessage();
        exit(List);
    end;
#pragma warning disable AA0150
    procedure WriteFile(FileContent: List of [Text]; FileName: Text[2048]; IDReceiver: Text[35]; var ErrorResponse: Text[250]; var FullFileName: Text[2048]): Boolean;
#pragma warning restore AA0150
    begin
        ShowMessage();
        exit(false);
    end;

    procedure GetFileName(FullFileName: Text[2048]): Text[255]
    begin
        ShowMessage();
        exit('');
    end;

    procedure ReadImportDirectory(var NameValueBuffer: Record "Name/Value Buffer" temporary)
    begin
    end;

    #endregion wrapper

    #region functional 
    procedure CheckStorageConnection(): Boolean
    begin
        ShowMessage();
        exit(false);
    end;

    procedure DownloadImportFile(ArchiveFileName: Text[2048])
    begin
        ShowMessage();
    end;

    procedure DownloadExportFile(FilePath: Text[2048])
    begin
        ShowMessage();
    end;

    procedure DownloadExportFile(FullFileName: Text[2048]; ILNReceiver: Code[13])
    begin
        ShowMessage();
    end;
#pragma warning disable AA0150
    procedure ArchiveFile(var FullFileName: Text[2048])
#pragma warning restore AA0150
    begin
        ShowMessage();
    end;

    #endregion functional 

    local procedure ShowMessage()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        Message(StrSubstNo(InvalidValueErr, BETFNEDISetup.FieldCaption("Storage Provider"), BETFNEDISetup.TableCaption()));
    end;
}