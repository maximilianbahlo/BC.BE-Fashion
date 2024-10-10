/// <summary>
/// Provides the error handling implementation for unknown fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
#pragma warning disable AL0432
codeunit 5079274 "BET FN FN Doc Unknown Storage" implements "BET FN Fashion Doc Storage"
#pragma warning restore AL0432
{
    ObsoleteState = Pending;
    ObsoleteReason = 'replaced by codeunit "BET FN FN Doc Unknown Stor. Ex"';
    ObsoleteTag = '23.0';

    var
        InvalidValueErr: Label 'Invalid value assigned for %1. Please assign a new value in %2.', Comment = '%1 = Interface name, %2 = Setup table name';

    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        ShowMessage();
        exit;
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
    begin
        ShowMessage();
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        ShowMessage();
        exit;
    end;

    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
    begin
        ShowMessage();
        exit;
    end;

    procedure DeleteFile(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
    begin
        ShowMessage();
        exit;
    end;

    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
    begin
        ShowMessage();
        exit;
    end;

    #region helper

    /// <summary>
    /// Displays a message when the assigned value does not exist.
    /// </summary>
    local procedure ShowMessage()
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        Message(StrSubstNo(InvalidValueErr, BETFNFashionDocTypAssgd.FieldCaption("Storage Type Ex"), BETFNFashionDocTypAssgd.TableCaption()));
    end;

    #endregion helper
}