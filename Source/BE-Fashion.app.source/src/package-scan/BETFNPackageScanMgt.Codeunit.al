/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
codeunit 5079316 "BET FN Package Scan Mgt."
{
    /// <summary>
    /// Creates a new Package Scan Header of the specified Document Type and opens it in a Scan Page.
    /// </summary>
    /// <param name="BETFNPackageScanType">The document type of the Package Scan Header to be created.</param>
    procedure OpenNewScanPage(DocumentType: Enum "BET FN Package Scan Type")
    var
        BETFNPackageScanHeader: Record "BET FN Package Scan Header";
        BETFNPackageScan: Page "BET FN Package Scan";
    begin
        BETFNPackageScanHeader.Init();
        BETFNPackageScanHeader."No." := '';
        BETFNPackageScanHeader."Document Type" := DocumentType;
        BETFNPackageScanHeader."Location Code" := GetDefaultLocation(UserId(), true);
        BETFNPackageScanHeader.Insert(true);

        Commit();

        BETFNPackageScan.SetRecord(BETFNPackageScanHeader);
        BETFNPackageScan.SetMinimizedView(true);
        BETFNPackageScan.LookupMode(true);
        BETFNPackageScan.RunModal();
    end;

    /// <summary>
    /// Gets the default location set up in the Warehouse Employee table. Optionally throws an error, if no definite default location can be found.
    /// </summary>
    /// <param name="UserId">User ID referenced in the Warehouse Employee table.</param>
    /// <param name="ThrowErrors">If true, throws errors if no definite location code is found. If false, the procedure returns an empty code instead.</param>
    /// <returns>Location code.</returns>
    procedure GetDefaultLocation(UserId: Code[50]; ThrowErrors: Boolean): Code[10]
    var
        WarehouseEmployee: Record "Warehouse Employee";
        NoDefaultLocationErr: Label 'No default location set up for the warehouse employee %1.';
        MultipleDefaultLocationErr: Label 'Multiple default locations set up for the warehouse employee %1.';
    begin
        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId);
        WarehouseEmployee.SetRange(Default, true);

        if not WarehouseEmployee.Find('-') then begin
            if ThrowErrors then
                Error(NoDefaultLocationErr, UserId());

            exit('');
        end;

        if not (WarehouseEmployee.Next() = 0) then begin
            if ThrowErrors then
                Error(MultipleDefaultLocationErr, UserId());

            exit('');
        end;

        exit(WarehouseEmployee."Location Code");
    end;

    /// <summary>
    /// Inserts a scanned package as a new line of the Package Scan Header or removes an already scanned package.
    /// </summary>
    /// <param name="PackageNo">The scanned package no.</param>
    /// <param name="BETFNPackageScanHeader">The Package Scan Header to add the package to.</param>
    /// <param name="Cancel">If true the package will be removed, if false the package will be added.</param>
    procedure InsertPackageFromScanfield(PackageNo: Code[20]; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; Cancel: Boolean)
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        NextLineNo: Integer;
        PackageNotFoundErr: Label 'There is no posted package %1.', Comment = '%1: Package ID';
        PackageScannedErr: Label 'Package %1 was already scanned.', Comment = '%1: Package ID';
        CancellationErr: Label 'Package %1 was not scanned yet and cannot be cancelled.', Comment = '%1: Package ID';
    begin
        if PackageNo = '' then
            exit;

        if not BETFNPackageHeaderArchive.Get(PackageNo) then
            Error(PackageNotFoundErr, PackageNo);

        CheckScannedPackage(BETFNPackageHeaderArchive, BETFNPackageScanHeader, true);

        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        BETFNPackageScanLine.SetRange("Package No.", PackageNo);
        if BETFNPackageScanLine.FindFirst() then begin  //Package scanned already
            if Cancel then
                BETFNPackageScanLine.Delete()
            else
                Error(PackageScannedErr, PackageNo);
        end else begin                                  //Package not scanned yet
            if Cancel then
                Error(CancellationErr, PackageNo);

            BETFNPackageScanLine.SetRange("Package No.");

            BETFNPackageScanLine.LockTable();
            if BETFNPackageScanLine.FindLast() then
                NextLineNo := BETFNPackageScanLine."Line No." + 10000
            else
                NextLineNo := 10000;

            BETFNPackageScanLine.Init();
            BETFNPackageScanLine."Document No." := BETFNPackageScanHeader."No.";
            BETFNPackageScanLine."Document Type" := BETFNPackageScanHeader."Document Type";
            BETFNPackageScanLine."Line No." := NextLineNo;
            BETFNPackageScanLine."Shipment No." := BETFNPackageHeaderArchive."Shipment No.";
            BETFNPackageScanLine."Package No." := BETFNPackageHeaderArchive."No.";
            BETFNPackageScanLine.Weight := BETFNPackageHeaderArchive.Weight;
            BETFNPackageScanLine."Tracking ID" := BETFNPackageHeaderArchive."Tracking ID";
            BETFNPackageScanLine."Location Code" := BETFNPackageScanHeader."Location Code";
            BETFNPackageScanLine."Ship-to Name" := BETFNPackageHeaderArchive."Ship-to Name";
            BETFNPackageScanLine."Ship-to Name 2" := BETFNPackageHeaderArchive."Ship-to Name 2";
            BETFNPackageScanLine."Ship-to Address" := BETFNPackageHeaderArchive."Ship-to Address";
            BETFNPackageScanLine."Ship-to Address 2" := BETFNPackageHeaderArchive."Ship-to Address 2";
            BETFNPackageScanLine."Ship-to City" := BETFNPackageHeaderArchive."Ship-to City";
            BETFNPackageScanLine."Ship-to Contact" := BETFNPackageHeaderArchive."Ship-to Contact";
            BETFNPackageScanLine."Ship-to Post Code" := BETFNPackageHeaderArchive."Ship-to Post Code";
            BETFNPackageScanLine."Ship-to County" := BETFNPackageHeaderArchive."Ship-to County";
            BETFNPackageScanLine."Ship-to Country/Region Code" := BETFNPackageHeaderArchive."Ship-to Country/Region Code";
            BETFNPackageScanLine."Destination No." := BETFNPackageHeaderArchive."Destination No.";
            BETFNPackageScanLine."Ship-to Code" := BETFNPackageHeaderArchive."Ship-to Code";
            BETFNPackageScanLine.Insert(true);
        end;

        BETFNPackageScanHeader.Modify(false);
    end;

    /// <summary>
    /// Checks a scanned package before inserting it into the Package Scan document. Uses either Error messages or the return parameter as a result.
    /// </summary>
    /// <param name="BETFNPackageHeaderArchive">The scanned Package Header Archive record to be checked.</param>
    /// <param name="BETFNPackageScanHeader">The Package Scan Header the package was scanned into. May be modified during the checking process.</param>
    /// <param name="ThrowError">If true, the function will throw an Error message for a failed check. If false, the result can be deduced from the return value.</param>
    /// <returns>Returns true if all checks were passed, returns false if at least one check failed.</returns>
    local procedure CheckScannedPackage(BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; ThrowError: Boolean): Boolean;
    var
        LocationMismatchErr: Label 'Receiving Location of the package (%1) does not match that of the current document (%2).', Comment = '%1: Receiving Location Code, %2: Current Location Code';
        AlreadyReceivedErr: Label 'Package %1 is already marked as having been received.', Comment = '%1: Package ID';
        AlreadyClaimedErr: Label 'Package %1 is already marked as having been claimed', Comment = '%1: Package ID';
    begin
        if BETFNPackageScanHeader."Location Code" = '' then begin
            BETFNPackageScanHeader."Location Code" := BETFNPackageHeaderArchive."BET FN Receiving Location Code";
        end else begin
            if BETFNPackageHeaderArchive."BET FN Receiving Location Code" <> BETFNPackageScanHeader."Location Code" then begin
                if ThrowError then
                    Error(LocationMismatchErr, BETFNPackageHeaderArchive."BET FN Receiving Location Code", BETFNPackageScanHeader."Location Code")
                else
                    exit(false);
            end;
        end;

        case true of
            (BETFNPackageScanHeader."Document Type" = BETFNPackageScanHeader."Document Type"::Receive) and BETFNPackageHeaderArchive."Package Received":
                begin
                    if ThrowError then
                        Error(AlreadyReceivedErr, BETFNPackageHeaderArchive."No.")
                    else
                        exit(false);
                end;
            (BETFNPackageScanHeader."Document Type" = BETFNPackageScanHeader."Document Type"::Claim) and BETFNPackageHeaderArchive."Package Claimed":
                begin
                    if ThrowError then
                        Error(AlreadyClaimedErr, BETFNPackageHeaderArchive."No.")
                    else
                        exit(false);
                end;
        end;

        exit(true);
    end;

    /// <summary>
    /// Finish the Package Scan, process the scanned packages and archive the document.
    /// </summary>
    /// <param name="BETFNPackageScanHeader">Record "BET FN Package Scan Header".</param>
    /// <param name="WithConfirm">Boolean.</param>
    procedure FinishPackageScan(BETFNPackageScanHeader: Record "BET FN Package Scan Header"; WithConfirm: Boolean)
    var
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch";
        ConfirmFinishQst: Label 'Do you want to finish the scan and process %1 package(s)?', Comment = '%1: Package Count';
        NoPackagesMsg: Label 'No packages were scanned.';
    begin
        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        if BETFNPackageScanLine.FindSet(false, false) then begin
            if WithConfirm then
                if not Confirm(ConfirmFinishQst, false, BETFNPackageScanLine.Count()) then
                    exit;

            repeat
                SetFlagOnPackageArchive(BETFNPackageScanLine."Package No.", BETFNPackageScanLine."Document Type");
            until BETFNPackageScanLine.Next() = 0;

            BETFNPackageScanHdrArch.ArchivePackageScan(BETFNPackageScanHeader, BETFNPackageScanHdrArch);
            Commit();

            case BETFNPackageScanHeader."Document Type" of
                "BET FN Package Scan Type"::Receive:
                    BatchSendMailsReceiveForPackageScanArchive(BETFNPackageScanHdrArch);
                "BET FN Package Scan Type"::Claim:
                    PrintClaimDocumentForPackageScanArchive(BETFNPackageScanHdrArch, false);
            end;
        end else begin
            if WithConfirm then
                Message(NoPackagesMsg);

            exit;
        end;
    end;

    /// <summary>
    /// Marks a Package Header Archive as being either received or claimed, as specified by the Scan Type.
    /// </summary>
    /// <param name="PackageNo">Number of the Package Header Archive to be modified.</param>
    /// <param name="BETFNPackageScanType">Scan Type that specifies which fields will be modified.</param>
    procedure SetFlagOnPackageArchive(PackageNo: Code[20]; BETFNPackageScanType: Enum "BET FN Package Scan Type")
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
    begin
        BETFNPackageHeaderArchive.Get(PackageNo);

        case BETFNPackageScanType of
            "BET FN Package Scan Type"::Receive:
                begin
                    BETFNPackageHeaderArchive."Package Received" := true;
                    BETFNPackageHeaderArchive."Package Received Date" := WorkDate();
                end;
            "BET FN Package Scan Type"::Claim:
                begin
                    BETFNPackageHeaderArchive."Package Claimed" := true;
                    BETFNPackageHeaderArchive."Package Claimed Date" := WorkDate();
                end;
        end;

        BETFNPackageHeaderArchive.Modify();
    end;

    /// <summary>
    /// Sends an e-mail for every received package in an archived Package Scan document.
    /// </summary>
    /// <param name="BETFNPackageScanHdrArch">Package Scan Header Archive for which to send the e-mail(s).</param>
    procedure BatchSendMailsReceiveForPackageScanArchive(BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch")
    var
        BETFNPackageScanLineArch: Record "BET FN Package Scan Line Arch";
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
    begin
        if BETFNPackageScanHdrArch."Document Type" <> BETFNPackageScanHdrArch."Document Type"::Receive then
            exit;

        BETFNPackageScanLineArch.Reset();
        BETFNPackageScanLineArch.SetRange("Document No.", BETFNPackageScanHdrArch."No.");
        BETFNPackageScanLineArch.SetRange("Document Type", BETFNPackageScanHdrArch."Document Type");
        if BETFNPackageScanLineArch.FindSet() then
            repeat
                BETFNPackageHeaderArchive.Get(BETFNPackageScanLineArch."Package No.");
                if BETFNPackageHeaderArchive."Package Received" and not BETFNPackageHeaderArchive."Package Claimed" then
                    SendMailReceiveForPackageArchive(BETFNPackageHeaderArchive, false);
            until BETFNPackageScanLineArch.Next() = 0;
    end;

    /// <summary>
    /// Sends an e-mail to the consignee customer of a received package, informing them that the package may be claimed.
    /// </summary>
    /// <param name="BETFNPackageHeaderArchive">Package Header Archive for which to send the e-mail.</param>
    procedure SendMailReceiveForPackageArchive(BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; ManualCall: Boolean)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        PackageNotReceivedErr: Label 'Package %1 has not been received yet.', Comment = '%1: Package ID';
        PackageClaimedErr: Label 'Package %1 was claimed already.', Comment = '%1: Package ID';
        SendMailQst: Label 'Do you want to send an e-mail to the consignee of this package, to inform them that it may be claimed?';
        MailWasSentMsg: Label 'E-mail was sent.';
        EmailDocEntryNo: Integer;
    begin
        if ManualCall then begin
            if not BETFNPackageHeaderArchive."Package Received" then
                Error(PackageNotReceivedErr, BETFNPackageHeaderArchive."No.");

            if BETFNPackageHeaderArchive."Package Claimed" then
                Error(PackageClaimedErr, BETFNPackageHeaderArchive."No.");

            if not Confirm(SendMailQst, false) then
                exit;
        end;

        EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntry(Database::"BET FN Package Header Archive", BETFNPackageHeaderArchive.SystemId, true, "BET FN Email Doc. Entry Type"::"Rec.Package");
        if (EmailDocEntryNo <> 0) and ManualCall then begin
            //Send e-mail immediately
            BETFNEmailDocumentEntry.SetRange("Entry No.", EmailDocEntryNo);
            BETFNEmailDocumentMgt.SendEmailDocumentEntryBatch(BETFNEmailDocumentEntry, false);

            Message(MailWasSentMsg);
        end;
    end;

    /// <summary>
    /// Get the customer no. and the e-mail address for an archived package header.
    /// </summary>
    /// <param name="BETFNPackageHeaderArchive">Record "BET FN Package Header Archive".</param>
    /// <param name="CustomerNo">The found customer no.</param>
    /// <param name="SendToAddress">The found e-mail address.</param>
    procedure GetCustomerAndSendToAddress(BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var CustomerNo: Code[20]; var SendToAddress: Text)
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        Customer: Record Customer;
        ShiptoAddress: Record "Ship-to Address";
    begin
        Clear(CustomerNo);
        Clear(SendToAddress);

        if PostedWhseShipmentHeader.Get(BETFNPackageHeaderArchive."Posted Ship. No.") then begin
            case PostedWhseShipmentHeader."BET FN Destination Type" of
                PostedWhseShipmentHeader."BET FN Destination Type"::Customer:
                    begin
                        Customer.Get(PostedWhseShipmentHeader."BET FN Destination No");
                        CustomerNo := Customer."No.";

                        if (PostedWhseShipmentHeader."BET FN Ship To Code" <> '') then begin
                            ShiptoAddress.Get(CustomerNo, PostedWhseShipmentHeader."BET FN Ship To Code");
                            SendToAddress := ShiptoAddress."E-Mail";
                        end else
                            SendToAddress := Customer."E-Mail";
                    end;
            end;
        end;
    end;

    /// <summary>
    /// Print the Claim verification incl. the package content list for an archived Package Scan document.
    /// </summary>
    /// <param name="BETFNPackageScanHdrArch">The Package Scan Header Archive for which to print the Claim verification document.</param>
    procedure PrintClaimDocumentForPackageScanArchive(BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch"; ManualCall: Boolean)
    begin
        if ManualCall then
            if BETFNPackageScanHdrArch."Document Type" <> BETFNPackageScanHdrArch."Document Type"::Claim then
                exit;

        BETFNPackageScanHdrArch.SetRange("No.", BETFNPackageScanHdrArch."No.");
        Report.RunModal(Report::"BET FN Package Claim Document", ManualCall, false, BETFNPackageScanHdrArch);
    end;

    /// <summary>
    /// Is run when the Package Scan Page is closed. Deletes the scan document if there are no scanned packages, 
    /// or finishes the scan document after a confirmation prompt if there are scanned packages and the boolean parameter is set to "true".
    /// </summary>
    /// <param name="BETFNPackageScanHeader">Record "BET FN Package Scan Header".</param>
    /// <param name="WithFinish">Determines if a prompt is shown, asking for confirmation to finish the Scan process.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CloseScanPage(BETFNPackageScanHeader: Record "BET FN Package Scan Header"; WithFinish: Boolean): Boolean
    var
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
    begin
        if BETFNPackageScanHeader."No." = '' then
            exit(true);

        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        if BETFNPackageScanLine.IsEmpty() then begin
            BETFNPackageScanHeader.Delete(true);
        end else begin
            if WithFinish then
                FinishPackageScan(BETFNPackageScanHeader, true);
        end;

        exit(true);
    end;
}
