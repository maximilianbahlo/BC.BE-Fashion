#if ONPREM
/// <summary>
/// Provides the error handling implementation for unknown EDI storage values.
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079265 "BET FN EDI Unknown Storage" implements "BET FN EDI Storage"
{
    trigger OnRun()
    begin
        ShowMessage();
    end;

    var
        InvalidValueErr: Label 'Invalid value assigned for %1. Please assign a new value in %2.', Comment = '%1 = Interface name, %2 = Setup table name';

    procedure DownloadFile(FilePath: Text[250]): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    procedure FileExists(FilePath: Text[250]): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    procedure ReadDirectory(Path: Text[250]): List of [Text];
    var
        List: List of [Text];
    begin
        ShowMessage();
        exit(List);
    end;

    procedure ReadFile(FilePath: Text[250]): List of [Text];
    var
        List: List of [Text];
    begin
        ShowMessage();
        exit(List);
    end;

    procedure WriteFile(FileContent: List of [Text]; FileName: Text[250]; IDReceiver: Text[35]; var ErrorResponse: Text[250]): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    local procedure ShowMessage()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        Message(StrSubstNo(InvalidValueErr, BETFNEDISetup.FieldCaption("Storage Provider"), BETFNEDISetup.TableCaption()));
    end;
}
#endif