/// <summary>
/// Drag n drop factbox implementation for edi file browser.
/// Modules: [edi]
/// </summary>
codeunit 5079259 "BET FN EDI DragDrop Management" implements "BET ADD DragDrop"
{
    Access = Internal;

    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GotEDISetup: Boolean;
        GotFashionSetup: Boolean;

    procedure FinalizeTransfer(RecRef: RecordRef; Data: Text; FileName: Text);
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
        ABSBlobClient := GetImportStorageContainerClient();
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
        StorageServiceAuthorization := GetAuth();
        GetImportStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetImportStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        GetEDISetup();
        GetFashionSetup();
        if BETFNFashionSetup."Test Database" then begin
            StorageAccount := BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Import Test";
        end else begin
            StorageAccount := BETFNEDISetup."ABS StgAcc.";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Import";
        end;
    end;

    local procedure GetEDISetup()
    begin
        if not GotEDISetup then begin
            BETFNEDISetup.Get();
            GotEDISetup := true;
        end;
    end;

    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            GotFashionSetup := true;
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
        GetEDISetup();
        GetFashionSetup();

        ListOfServices.Add(Enum::"SAS Service Type"::Blob);
        ListOfResources.Add(Enum::"SAS Resource Type"::Object);
        ListOfPermissions.Add(Enum::"SAS Permission"::Read);
        ListOfPermissions.Add(Enum::"SAS Permission"::Add);
        ListOfPermissions.Add(Enum::"SAS Permission"::Create);
        ListOfPermissions.Add(Enum::"SAS Permission"::Write);
        ListOfPermissions.Add(Enum::"SAS Permission"::Delete);
        ListOfPermissions.Add(Enum::"SAS Permission"::List);

        if BETFNFashionSetup."Test Database" then begin
            // Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup."ABS Shared Key Test");
            if BETFNEDISetup.GetABSSAStokenTest() = '' then
                Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup.GetABSSharedKeyImportTestSecretText())
            else
                Authorization := StorageServiceAuthorization.CreateAccountSAS(BETFNEDISetup.GetABSSAStokenTest(), Enum::"Storage Service API Version"::"2022-11-02", ListOfServices, ListOfResources, ListOfPermissions, BETFNEDISetup."ABS SAS Expiry Date Test");
        end else
            // Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup."ABS Shared Key");
            if BETFNEDISetup.GetABSSAStoken() = '' then
                Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup.GetABSSharedKeyImportSecretText())
            else
                Authorization := StorageServiceAuthorization.CreateAccountSAS(BETFNEDISetup.GetABSSAStoken(), Enum::"Storage Service API Version"::"2022-11-02", ListOfServices, ListOfResources, ListOfPermissions, BETFNEDISetup."ABS SAS Expiry Date");
        exit(Authorization);
    end;
}