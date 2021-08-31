/// <summary>
/// Provides the error handling implementation for unknown fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079273 "BET FN FN Doc Unknown Storage" implements "BET FN Fashion Doc Storage"
{
    trigger OnRun()
    begin
        ShowMessage();
    end;

    var
        InvalidValueErr: Label 'Invalid value assigned for %1. Please assign a new value in %2.', Comment = '%1 = Interface name, %2 = Setup table name';

    // procedure DownloadFile(FilePath: Text[250]): Boolean;
    // begin
    //     ShowMessage();
    //     exit(false);
    // end;

    #region helper

    /// <summary>
    /// Displays a message when the assigned value does not exist.
    /// </summary>
    local procedure ShowMessage()
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        // TODO: Storage type by assigned type
        Message(StrSubstNo(InvalidValueErr, BETFNFashionDocTypAssgd.FieldCaption("Storage Type"), BETFNFashionDocTypAssgd.TableCaption()));
    end;

    procedure DownloadFile(BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document"; FilePath: Text[250]): Boolean;
    begin
        ShowMessage();
        exit(false);
    end;

    #endregion
}