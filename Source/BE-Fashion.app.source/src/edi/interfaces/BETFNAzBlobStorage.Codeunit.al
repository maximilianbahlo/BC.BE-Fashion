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
        CheckDefaultAzContainersExisting();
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

    [NonDebuggable]
    local procedure CheckDefaultAzContainersExisting()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ABSBlobClient: Codeunit "ABS Blob Client";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        StorageServiceAuthorization: Codeunit "Storage Service Authorization";
        Authorization: Interface "Storage Service Authorization";
    begin
        BETFNEDISetup.Get();
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Test Database" then begin
            Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup."ABS Shared Key Import Test");

            // ABS Storage Container Import Test
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import Test", BETFNEDISetup."ABS StgCnt. Import Test", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Import Test");

            // ABS Storage Container Import Archive Test
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import Test", BETFNEDISetup."ABS StgCnt. Imp. Archive Test", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Imp. Archive Test");

            // ABS Storage Container Export Test
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import Test", BETFNEDISetup."ABS StgCnt. Export Test", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Export Test");

            // ABS Storage Container Export Archive Test
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import Test", BETFNEDISetup."ABS StgCnt. Exp. Archive Test", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Exp. Archive Test");
        end else begin
            Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup."ABS Shared Key Import");

            // ABS Storage Container Import
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import", BETFNEDISetup."ABS StgCnt. Import", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Import");

            // ABS Storage Container Import Archive
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import", BETFNEDISetup."ABS StgCnt. Import Archive", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Import Archive");

            // ABS Storage Container Export
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import", BETFNEDISetup."ABS StgCnt. Export", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Export");

            // ABS Storage Container Export Archive
            ABSBlobClient.Initialize(BETFNEDISetup."ABS StgAcc. Import", BETFNEDISetup."ABS StgCnt. Export Archive", Authorization);
            CheckResponse(ABSBlobClient, BETFNEDISetup."ABS StgCnt. Export Archive");
        end;
    end;

    local procedure CheckResponse(var ABSBlobClient: Codeunit "ABS Blob Client"; Container: Text)
    var
        Response: Codeunit "ABS Operation Response";
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        FileOutStream: OutStream;
        FileContent: Text;
        TempFileName: Text;
        SPNotification: Notification;
        ContainerFound: Label 'Connection to az container %1 successfull.', Comment = '%1: name of container';
        ContainerNotFound: Label 'Connection to az container %1 not successfull. %2', Comment = '%1: name of container, %2: error message';
    begin
        SPNotification.Scope := SPNotification.Scope::LocalScope;
        Clear(TempBlob);
        TempFileName := FileManagement.GetSafeFileName(StrSubstNo('connection_test_%1.txt', Format(CurrentDateTime)));
        FileContent := Format(CurrentDateTime);
        TempBlob.CreateOutStream(FileOutStream, TEXTENCODING::UTF8);
        FileOutStream.WriteText(FileContent);
        TempBlob.CreateInStream(FileInStream);
        Response := ABSBlobClient.PutBlobBlockBlobStream(TempFileName, FileInStream);
        if (Response.IsSuccessful()) then begin
            SPNotification.Message := StrSubstNo(ContainerFound, Container);
            SPNotification.Send();
        end else begin
            SPNotification.Message := StrSubstNo(ContainerNotFound, Container, Response.GetError());
            SPNotification.Send();
        end;
        ABSBlobClient.DeleteBlob(TempFileName);
    end;

}
