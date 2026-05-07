/// <summary>
/// Drag n drop factbox implementation for edi file browser.
/// Modules: [edi]
/// </summary>
#pragma warning disable LC0048
codeunit 5079259 "BET FN EDI DragDrop Management" implements "BET ADD DragDrop"
{
    Access = Internal;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN Fashion Setup" = r;

    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GotEDISetup: Boolean;
        GotFashionSetup: Boolean;

    procedure FinalizeTransfer(RecRef: RecordRef; Data: Text; FileName: Text)
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        OutStream: OutStream;
    begin
        // stream base64 data in blob
        TempBlob.CreateOutStream(OutStream);
        Base64Convert.FromBase64(Data, OutStream);
        TempBlob.CreateInStream(FileInStream);

        // upload to az
        ABSBlobClient := this.GetImportStorageContainerClient();
        ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(FileName, FileInStream);
        if not ABSOperationResponse.IsSuccessful() then
            Error(ABSOperationResponse.GetError());
    end;

    local procedure GetImportStorageContainerClient(): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // ABS Storage Container Import
        StorageServiceAuthorization := this.GetAuth();
        this.GetImportStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetImportStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        this.GetEDISetup();
        this.GetFashionSetup();
        if this.BETFNFashionSetup."Test Database" then begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Import Test";
        end else begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc.";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Import";
        end;
    end;

    local procedure GetEDISetup()
    var
        ErrorInfo: ErrorInfo;
        BETFNEDISetupNotFoundErr: Label 'EDI Setup not found.';
    begin
        if not this.GotEDISetup then begin
            if not this.BETFNEDISetup.Get() then begin
                ErrorInfo.ErrorType(ErrorType::Client);
                ErrorInfo.Verbosity(Verbosity::Error);
                ErrorInfo.Message(BETFNEDISetupNotFoundErr);
                Error(ErrorInfo);
            end;
            this.GotEDISetup := true;
        end;
    end;

    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not this.GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(this.BETFNFashionSetup);
            this.GotFashionSetup := true;
        end;
    end;

    [NonDebuggable]
    local procedure GetAuth(): Interface "Storage Service Authorization"
    var
        StorageServiceAuthorization: Codeunit "Storage Service Authorization";
        Authorization: Interface "Storage Service Authorization";
        ListOfServices: List of [Enum "SAS Service Type"];
        ListOfResources: List of [Enum "SAS Resource Type"];
        ListOfPermissions: List of [Enum "SAS Permission"];
    begin
        this.GetEDISetup();
        this.GetFashionSetup();

        ListOfServices.Add(Enum::"SAS Service Type"::Blob);
        ListOfResources.Add(Enum::"SAS Resource Type"::Object);
        ListOfPermissions.Add(Enum::"SAS Permission"::Read);
        ListOfPermissions.Add(Enum::"SAS Permission"::Add);
        ListOfPermissions.Add(Enum::"SAS Permission"::Create);
        ListOfPermissions.Add(Enum::"SAS Permission"::Write);
        ListOfPermissions.Add(Enum::"SAS Permission"::Delete);
        ListOfPermissions.Add(Enum::"SAS Permission"::List);

        if this.BETFNFashionSetup."Test Database" then begin
            if this.BETFNEDISetup.GetABSSAStokenTestSecret().IsEmpty() then
                Authorization := StorageServiceAuthorization.CreateSharedKey(this.BETFNEDISetup.GetABSSharedKeyImportTestSecretText())
            else
                Authorization := StorageServiceAuthorization.UseReadySAS(this.BETFNEDISetup.GetABSSAStokenTestSecret());
        end else
            if this.BETFNEDISetup.GetABSSAStokenSecret().IsEmpty() then
                Authorization := StorageServiceAuthorization.CreateSharedKey(this.BETFNEDISetup.GetABSSharedKeyImportSecretText())
            else
                Authorization := StorageServiceAuthorization.UseReadySAS(this.BETFNEDISetup.GetABSSAStokenSecret());

        exit(Authorization);
    end;
}
#pragma warning restore LC0048