namespace BeTerna.Fashion.Test.EDI;

using Microsoft.Utilities;
using System.Utilities;

/// <summary>
/// Verifies Azure Blob Storage behavior for EDI directories.
/// </summary>
/// <remarks>
/// Covers live integration behavior of structured import and export paths. It does not test Azure Blob Storage itself.
/// </remarks>
codeunit 92029 "EDI Az Blob Storage ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    // [Test] Comment in if you want to test it
    procedure ReadImportDirectoryWithPathSucceeds()
    var
        TempNameValueBuffer: Record "Name/Value Buffer" temporary;
        BETFNEDIAzBlobStorage: Codeunit "BET FN EDI Az Blob Storage";
        StorageAccount: Text[50];
        StorageContainerWithPath: Text[50];
        SharedKey: Text;
    begin
        // [FEATURE] [edi] Azure Blob Storage import directory
        // [SCENARIO] Read an import directory below an Azure Blob Storage container
        // [GIVEN] A valid storage account, container, and shared key
        StorageAccount := '';
        StorageContainerWithPath := '';
        SharedKey := '';
        InitializeStorageSetup(StorageAccount, StorageContainerWithPath, SharedKey);

        // [WHEN] The import directory is read
        BETFNEDIAzBlobStorage.ReadImportDirectory(TempNameValueBuffer);

        // [THEN] The directory is read without an Azure URI error
    end;

    // [Test] Comment in if you want to test it
    procedure WriteExportFileWithPathSucceeds()
    var
        BETFNEDIAzBlobStorage: Codeunit "BET FN EDI Az Blob Storage";
        Assert: Codeunit Assert;
        FileContent: List of [Text];
        ErrorResponse: Text[250];
        FileName: Text[2048];
        FullFileName: Text[2048];
        StorageAccount: Text[50];
        StorageContainerWithPath: Text[50];
        SharedKey: Text;
    begin
        // [FEATURE] [edi] Azure Blob Storage export directory
        // [SCENARIO] Write an export file below an Azure Blob Storage container
        // [GIVEN] A valid storage account, container, and shared key
        StorageAccount := '';
        StorageContainerWithPath := '';
        SharedKey := '';
        InitializeStorageSetup(StorageAccount, StorageContainerWithPath, SharedKey);
        FileContent.Add(Format(CurrentDateTime()));
        FileName := 'outbound_subfolder_test.txt';

        // [WHEN] An export file is written
        Assert.IsTrue(BETFNEDIAzBlobStorage.WriteFile(FileContent, FileName, '', ErrorResponse, FullFileName), ErrorResponse);

        // [THEN] The returned URI points to the configured subfolder
        Assert.IsTrue(FullFileName.Contains(StorageContainerWithPath + '/'), 'The export URI does not contain the configured storage path.');
    end;

    // [Test] Comment in if you want to test it
    // [HandlerFunctions('HandleStorageNotification')] Comment in if you want to test it
    procedure ArchivePathsAreAccessible()
    var
        BETFNEDIAzBlobStorage: Codeunit "BET FN EDI Az Blob Storage";
        Assert: Codeunit Assert;
        StorageAccount: Text[50];
        StorageContainerWithPath: Text[50];
        SharedKey: Text;
    begin
        // [FEATURE] [edi] Azure Blob Storage archive directories
        // [SCENARIO] Access import and export archive directories below an Azure Blob Storage container
        // [GIVEN] All storage containers are configured with a subfolder
        StorageAccount := '';
        StorageContainerWithPath := '';
        SharedKey := '';
        InitializeStorageSetup(StorageAccount, StorageContainerWithPath, SharedKey);
        Clear(StorageNotificationError);
        StorageNotificationCount := 0;

        // [WHEN] The storage connections are checked
        BETFNEDIAzBlobStorage.CheckStorageConnection();

        // [THEN] Import, import archive, export, and export archive are accessible
        Assert.AreEqual(4, StorageNotificationCount, 'Not all storage connections were checked.');
        Assert.AreEqual('', StorageNotificationError, StorageNotificationError);
    end;

    [SendNotificationHandler]
    procedure HandleStorageNotification(var StorageNotification: Notification): Boolean
    begin
        StorageNotificationCount += 1;
        if StorageNotification.Message().Contains('not successful') then
            StorageNotificationError := StorageNotification.Message();
        exit(true);
    end;

    local procedure InitializeStorageSetup(StorageAccount: Text[50]; StorageContainerWithPath: Text[50]; SharedKey: Text)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Test Database", true);
        BETFNFashionSetup.Modify(true);

        BETFNEDISetup.Get();
        BETFNEDISetup.Validate("ABS StgAcc.", StorageAccount);
        BETFNEDISetup.Validate("ABS StgCnt. Import", StorageContainerWithPath);
        BETFNEDISetup.Validate("ABS StgCnt. Import Archive", StorageContainerWithPath);
        BETFNEDISetup.Validate("ABS StgCnt. Export", StorageContainerWithPath);
        BETFNEDISetup.Validate("ABS StgCnt. Export Archive", StorageContainerWithPath);
        BETFNEDISetup.Validate("ABS StgAcc. Test", StorageAccount);
        BETFNEDISetup.Validate("ABS StgCnt. Import Test", StorageContainerWithPath);
        BETFNEDISetup.Validate("ABS StgCnt. Imp. Archive Test", StorageContainerWithPath);
        BETFNEDISetup.Validate("ABS StgCnt. Export Test", StorageContainerWithPath);
        BETFNEDISetup.Validate("ABS StgCnt. Exp. Archive Test", StorageContainerWithPath);
        BETFNEDISetup.Modify(true);
        BETFNEDISetup.SetABSSAStoken('');
        BETFNEDISetup.SetABSSharedKeyImport(SharedKey);
        BETFNEDISetup.SetABSSAStokenTest('');
        BETFNEDISetup.SetABSSharedKeyImportTest(SharedKey);
    end;

    var
        StorageNotificationCount: Integer;
        StorageNotificationError: Text;
}
