/// <summary>
/// Provides the error handling implementation for unknown fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079306 "BET FN FN Doc Unknown Stor. Ex" implements "BET FN Fashion Doc Storage Ex"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = r;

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

    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)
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