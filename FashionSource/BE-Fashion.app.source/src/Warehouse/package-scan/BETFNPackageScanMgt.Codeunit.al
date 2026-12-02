/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
codeunit 5079316 "BET FN Package Scan Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Package Header Archive" = rm,
        tabledata "BET FN Package Scan Header" = imd,
        tabledata "BET FN Package Scan Line" = rid,
        tabledata "BET FN Package Scan Line Arch" = r,
        tabledata "BET FN Sales Channel" = r,
        tabledata "Customer" = r,
        tabledata "Posted Whse. Shipment Header" = rm,
        tabledata "Sales Header" = r,
        tabledata "Sales Invoice Header" = r,
        tabledata "Sales Invoice Line" = r,
        tabledata "Ship-to Address" = r;

    /// <summary>
    /// Creates a new Package Scan Header of the specified Document Type and opens it in a Scan Page.
    /// </summary>
    /// <param name="DocumentType">The document type of the Package Scan Header to be created.</param>
    procedure OpenNewScanPage(DocumentType: Enum "BET FN Package Scan Type")
    var
        BETFNPackageScanHeader: Record "BET FN Package Scan Header";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        BETFNPackageScan: Page "BET FN Package Scan";
    begin
        BETFNPackageScanHeader.Init();
        BETFNPackageScanHeader."No." := '';
        BETFNPackageScanHeader."Document Type" := DocumentType;
        BETFNPackageScanHeader."Location Code" := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), true);
        BETFNPackageScanHeader.Insert(true);

        Commit(); // persist the created changes before opening the page
        BETFNPackageScan.SetRecord(BETFNPackageScanHeader);
        BETFNPackageScan.SetMinimizedView(true);
        BETFNPackageScan.LookupMode(true);
        BETFNPackageScan.RunModal();
    end;

    /// <summary>
    /// Calling function to add a line to or remove a line from a Package Scan Header, based on the scanned information and the document type.
    /// </summary>
    /// <param name="ScannedNo">The scanned number or code.</param>
    /// <param name="BETFNPackageScanHeader">The Package Scan Header to be modified.</param>
    /// <param name="Cancel">If true a line will be removed, if false a line will be added.</param>
    procedure CallInsertFromScanfield(ScannedNo: Code[20]; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; Cancel: Boolean)
    begin
        case BETFNPackageScanHeader."Document Type" of
            "BET FN Package Scan Type"::Receive,
            "BET FN Package Scan Type"::Claim:
                InsertPackageFromScanfield(ScannedNo, BETFNPackageScanHeader, Cancel);
            "BET FN Package Scan Type"::"In-house Collect":
                InsertWhseShipmentFromScanfield(ScannedNo, BETFNPackageScanHeader, Cancel);
        end;
    end;

    internal procedure ProcessPackageScan(var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
        OnBeforeProcessPackageScan(BETFNPackageScanHeader, TempScanDocumentBuffer);
        CallInsertFromScanfield(TempScanDocumentBuffer.Barcode, BETFNPackageScanHeader, TempScanDocumentBuffer.Cancel);
        if TempScanDocumentBuffer.Barcode <> '' then
            OnAfterProcessPackageScan(BETFNPackageScanHeader, TempScanDocumentBuffer);
    end;

    /// <summary>
    /// Inserts a scanned package as a new line of the Package Scan Header or removes an already scanned package.
    /// </summary>
    /// <param name="ScannedNo">The scanned package no.</param>
    /// <param name="BETFNPackageScanHeader">The Package Scan Header to add the package to.</param>
    /// <param name="Cancel">If true the package will be removed, if false the package will be added.</param>
    local procedure InsertPackageFromScanfield(ScannedNo: Code[20]; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; Cancel: Boolean)
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        NextLineNo: Integer;
        CancellationErr: Label 'Package %1 was not scanned yet and cannot be cancelled.', Comment = '%1: Package ID';
        PackageNotFoundErr: Label 'There is no posted package %1.', Comment = '%1: Package ID';
        PackageScannedErr: Label 'Package %1 was already scanned.', Comment = '%1: Package ID';
    begin
        OnBeforeInsertPackageFromScanfield(ScannedNo, BETFNPackageScanHeader, Cancel);
        if ScannedNo = '' then
            exit;

        if not BETFNPackageHeaderArchive.Get(ScannedNo) then
            Error(PackageNotFoundErr, ScannedNo);

        CheckScannedPackage(BETFNPackageHeaderArchive, BETFNPackageScanHeader, true);

        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        BETFNPackageScanLine.SetRange("Package No.", ScannedNo);
        if BETFNPackageScanLine.FindFirst() then begin  //Package scanned already
            if Cancel then
                BETFNPackageScanLine.Delete()
            else
                Error(PackageScannedErr, ScannedNo);
        end else begin                                  //Package not scanned yet
            if Cancel then
                Error(CancellationErr, ScannedNo);

            BETFNPackageScanLine.SetRange("Package No.");

            BETFNPackageScanLine.ReadIsolation(BETFNPackageScanLine.ReadIsolation::UpdLock);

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
            BETFNPackageScanLine."Tracking ID No." := BETFNPackageHeaderArchive."Tracking ID No.";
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
            OnBeforeInsertPackageScanLine(BETFNPackageScanLine, BETFNPackageHeaderArchive, BETFNPackageScanHeader);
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
    local procedure CheckScannedPackage(BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; ThrowError: Boolean): Boolean
    var
        AlreadyClaimedErr: Label 'Package %1 is already marked as having been claimed', Comment = '%1: Package ID';
        AlreadyReceivedErr: Label 'Package %1 is already marked as having been received.', Comment = '%1: Package ID';
        LocationMismatchErr: Label 'Receiving Location of the package (%1) does not match that of the current document (%2).', Comment = '%1: Receiving Location Code, %2: Current Location Code';
    begin
        if BETFNPackageScanHeader."Location Code" = '' then
            BETFNPackageScanHeader."Location Code" := BETFNPackageHeaderArchive."BET FN Receiving Location Code"
        else
            if BETFNPackageHeaderArchive."BET FN Receiving Location Code" <> BETFNPackageScanHeader."Location Code" then
                if ThrowError then
                    Error(LocationMismatchErr, BETFNPackageHeaderArchive."BET FN Receiving Location Code", BETFNPackageScanHeader."Location Code")
                else
                    exit(false);

        case true of
            (BETFNPackageScanHeader."Document Type" = BETFNPackageScanHeader."Document Type"::Receive) and BETFNPackageHeaderArchive."Package Received":
                if ThrowError then
                    Error(AlreadyReceivedErr, BETFNPackageHeaderArchive."No.")
                else
                    exit(false);
            (BETFNPackageScanHeader."Document Type" = BETFNPackageScanHeader."Document Type"::Claim) and BETFNPackageHeaderArchive."Package Claimed":
                if ThrowError then
                    Error(AlreadyClaimedErr, BETFNPackageHeaderArchive."No.")
                else
                    exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// Inserts a scanned warehouse shipment as a new line of the Package Scan Header, using the External Document No. as a reference, or removes an already scanned warehouse shipment.
    /// </summary>
    /// <param name="ScannedNo">The scanned external document no.</param>
    /// <param name="BETFNPackageScanHeader">The Package Scan Header to add the warehouse shipment to.</param>
    /// <param name="Cancel">If true the warehouse shipment will be removed, if false the warehouse shipment will be added.</param>
    local procedure InsertWhseShipmentFromScanfield(ScannedNo: Code[20]; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; Cancel: Boolean)
    var
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        NextLineNo: Integer;
        AlreadyScannedErr: Label 'Code %1 was already scanned.', Comment = '%1: External Document No.';
        CancellationErr: Label 'Code %1 was not scanned yet and cannot be cancelled.', Comment = '%1: External Document No.';
        NoInhouseCollectionErr: Label 'The scanned posted warehouse shipment %1 is not marked for in-house collection.', Comment = '%1: Scanned Number';
        OrderNotFoundErr: Label 'There is no posted warehouse shipment with no. %1.', Comment = '%1: Posted Whse. Shipment Header No.';
    begin
        if ScannedNo = '' then
            exit;

        if not PostedWhseShipmentHeader.Get(ScannedNo) then
            Error(OrderNotFoundErr, ScannedNo);

        if not (PostedWhseShipmentHeader."BET FN In-house Collection") then
            Error(NoInhouseCollectionErr, ScannedNo);

        CheckPostedWhseShipment(PostedWhseShipmentHeader, BETFNPackageScanHeader, true);

        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        BETFNPackageScanLine.SetRange("Shipment No.", PostedWhseShipmentHeader."Whse. Shipment No.");
        if BETFNPackageScanLine.FindFirst() then begin  //External Document No. scanned already
            if Cancel then
                BETFNPackageScanLine.Delete()
            else
                Error(AlreadyScannedErr, ScannedNo);
        end else begin                                  //External Document No. not scanned yet
            if Cancel then
                Error(CancellationErr, ScannedNo);

            BETFNPackageScanLine.SetRange("External Document No.");

            BETFNPackageScanLine.ReadIsolation(BETFNPackageScanLine.ReadIsolation::UpdLock);

            if BETFNPackageScanLine.FindLast() then
                NextLineNo := BETFNPackageScanLine."Line No." + 10000
            else
                NextLineNo := 10000;

            BETFNPackageScanLine.Init();
            BETFNPackageScanLine."Document No." := BETFNPackageScanHeader."No.";
            BETFNPackageScanLine."Document Type" := BETFNPackageScanHeader."Document Type";
            BETFNPackageScanLine."Line No." := NextLineNo;
            BETFNPackageScanLine."Shipment No." := PostedWhseShipmentHeader."Whse. Shipment No.";
            BETFNPackageScanLine."External Document No." := PostedWhseShipmentHeader."External Document No.";
            BETFNPackageScanLine."Location Code" := BETFNPackageScanHeader."Location Code";
            BETFNPackageScanLine."Ship-to Name" := PostedWhseShipmentHeader."BET FN Ship To Name";
            BETFNPackageScanLine."Ship-to Name 2" := PostedWhseShipmentHeader."BET FN Ship To Name 2";
            BETFNPackageScanLine."Ship-to Address" := PostedWhseShipmentHeader."BET FN Ship To Address";
            BETFNPackageScanLine."Ship-to Address 2" := PostedWhseShipmentHeader."BET FN Ship To Address 2";
            BETFNPackageScanLine."Ship-to City" := PostedWhseShipmentHeader."BET FN Ship To City";
            BETFNPackageScanLine."Ship-to Contact" := PostedWhseShipmentHeader."BET FN Ship To Contact";
            BETFNPackageScanLine."Ship-to Post Code" := PostedWhseShipmentHeader."BET FN Ship To Posting Code";
            BETFNPackageScanLine."Ship-to County" := PostedWhseShipmentHeader."BET FN Ship To County";
            BETFNPackageScanLine."Ship-to Country/Region Code" := PostedWhseShipmentHeader."BET FN Ship To Cntry Rgn Code";
            BETFNPackageScanLine."Destination No." := PostedWhseShipmentHeader."BET FN Destination No";
            BETFNPackageScanLine."Ship-to Code" := PostedWhseShipmentHeader."BET FN Ship To Code";
            BETFNPackageScanLine.Insert(true);
        end;

        BETFNPackageScanHeader.Modify(false);
    end;

    /// <summary>
    /// Checks a scanned posted warehouse shipment before inserting it into the Package Scan document. Uses either Error messages or the return parameter as a result.
    /// </summary>
    /// <param name="PostedWhseShipmentHeader">The scanned Posted Whse. Shipment Header record to be checked.</param>
    /// <param name="BETFNPackageScanHeader">The Package Scan Header the posted warehouse shipment was scanned into. May be modified during the checking process.</param>
    /// <param name="ThrowError">If true, the function will throw an Error message for a failed check. If false, the result can be deduced from the return value.</param>
    /// <returns>Returns true if all checks were passed, returns false if at least one check failed.</returns>
    local procedure CheckPostedWhseShipment(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; ThrowError: Boolean): Boolean
    var
        AlreadyCollectedErr: Label 'Posted Warehouse Shipment %1 is already marked as having been collected.', Comment = '%1: External Document No.';
        LocationMismatchErr: Label 'Location of the posted warehouse shipment (%1) does not match that of the current document (%2).', Comment = '%1: Location Code, %2: Current Location Code';
    begin
        if BETFNPackageScanHeader."Location Code" = '' then
            BETFNPackageScanHeader."Location Code" := PostedWhseShipmentHeader."Location Code"
        else
            if PostedWhseShipmentHeader."Location Code" <> BETFNPackageScanHeader."Location Code" then
                if ThrowError then
                    Error(LocationMismatchErr, PostedWhseShipmentHeader."Location Code", BETFNPackageScanHeader."Location Code")
                else
                    exit(false);

        case true of
            (BETFNPackageScanHeader."Document Type" = BETFNPackageScanHeader."Document Type"::"In-house Collect") and PostedWhseShipmentHeader."BET FN Collected":
                if ThrowError then
                    Error(AlreadyCollectedErr, PostedWhseShipmentHeader."External Document No.")
                else
                    exit(false);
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
        BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch";
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmFinishQst: Label 'Do you want to finish the scan and process %1 line(s)?', Comment = '%1: Line Count';
        NoPackagesMsg: Label 'There are no lines to process.';
    begin
        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        if BETFNPackageScanLine.FindSet(false) then begin
            if WithConfirm then
                if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmFinishQst, BETFNPackageScanLine.Count()), false) then
                    exit;

            case
                BETFNPackageScanHeader."Document Type" of
                "BET FN Package Scan Type"::Receive,
                "BET FN Package Scan Type"::Claim:
                    repeat
                        SetFlagOnPackageArchive(BETFNPackageScanLine."Package No.", BETFNPackageScanLine."Document Type");
                    until BETFNPackageScanLine.Next() = 0;
                "BET FN Package Scan Type"::"In-house Collect":
                    repeat
                        SetFlagOnPostedWhseShipment(BETFNPackageScanLine."Shipment No.");
                    until BETFNPackageScanLine.Next() = 0;
            end;

            BETFNPackageScanHdrArch.ArchivePackageScan(BETFNPackageScanHeader, BETFNPackageScanHdrArch);
            Commit(); // persist the posted changes before printing the document
            case BETFNPackageScanHeader."Document Type" of
                "BET FN Package Scan Type"::Receive:
                    BatchSendMailsReceiveForPackageScanArchive(BETFNPackageScanHdrArch);
                "BET FN Package Scan Type"::Claim:
                    PrintClaimDocumentForPackageScanArchive(BETFNPackageScanHdrArch, false);
                "BET FN Package Scan Type"::"In-house Collect":
                    BETFNMultiChannelMgt.PostProcessInHouseCollection(BETFNPackageScanHdrArch);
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

        OnAfterSetFlagOnPackageArchive(BETFNPackageHeaderArchive);
    end;

    /// <summary>
    /// Marks a Posted Whse. Shipment Header as being collected.
    /// </summary>
    /// <param name="ShipmentNo">Warehouse Shipment number of the Posted Warehouse Shipment to be modified.</param>
    procedure SetFlagOnPostedWhseShipment(ShipmentNo: Code[20])
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
    begin
        PostedWhseShipmentHeader.Reset();
        PostedWhseShipmentHeader.SetRange("Whse. Shipment No.", ShipmentNo);
        PostedWhseShipmentHeader.SetRange("BET FN In-house Collection", true);
        PostedWhseShipmentHeader.FindFirst();

        PostedWhseShipmentHeader."BET FN Collected" := true;
        PostedWhseShipmentHeader."BET FN Collection Date" := WorkDate();

        PostedWhseShipmentHeader.Modify();
    end;

    /// <summary>
    /// Sends an e-mail for every received package in an archived Package Scan document.
    /// </summary>
    /// <param name="BETFNPackageScanHdrArch">Package Scan Header Archive for which to send the e-mail(s).</param>
    procedure BatchSendMailsReceiveForPackageScanArchive(BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch")
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageScanLineArch: Record "BET FN Package Scan Line Arch";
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
    /// <param name="ManualCall">Specifies whether the action was started manually.</param>
    procedure SendMailReceiveForPackageArchive(BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; ManualCall: Boolean)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNSalesChannel: Record "BET FN Sales Channel";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesHeader: Record "Sales Header";
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        EmailDocEntryNo: Integer;
        MailWasSentMsg: Label 'E-mail was sent.';
        PackageClaimedErr: Label 'Package %1 was claimed already.', Comment = '%1: Package ID';
        PackageNotReceivedErr: Label 'Package %1 has not been received yet.', Comment = '%1: Package ID';
        SendMailQst: Label 'Do you want to send an e-mail to the consignee of this package, to inform them that it may be claimed?';
    begin
        if ManualCall then begin
            if not BETFNPackageHeaderArchive."Package Received" then
                Error(PackageNotReceivedErr, BETFNPackageHeaderArchive."No.");

            if BETFNPackageHeaderArchive."Package Claimed" then
                Error(PackageClaimedErr, BETFNPackageHeaderArchive."No.");

            if not ConfirmManagement.GetResponse(SendMailQst, false) then
                exit;
        end else begin
            // [multi-channel]
            if not PostedWhseShipmentHeader.Get(BETFNPackageHeaderArchive."Posted Ship. No.") then
                exit;

            if SalesHeader.Get(Enum::"Sales Document Type".FromInteger(PostedWhseShipmentHeader."BET FN Source Subtype"), PostedWhseShipmentHeader."BET FN Source No") then
                if (SalesHeader."BET FN Sales Channel Code" <> '') then
                    BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");

            if not BETFNSalesChannel."Send Mails from BC" then
                exit;
        end;

        EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(
            BETFNPackageHeaderArchive."No.", Database::"BET FN Package Header Archive", BETFNPackageHeaderArchive.SystemId, true, "BET FN Email Doc. Entry Type"::"Rec.Package");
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
        Customer: Record Customer;
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        ShiptoAddress: Record "Ship-to Address";
    begin
        Clear(CustomerNo);
        Clear(SendToAddress);

        if PostedWhseShipmentHeader.Get(BETFNPackageHeaderArchive."Posted Ship. No.") then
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

    /// <summary>
    /// Print the Claim verification incl. the package content list for an archived Package Scan document.
    /// </summary>
    /// <param name="BETFNPackageScanHdrArch">The Package Scan Header Archive for which to print the Claim verification document.</param>
    /// <param name="ManualCall">Specifies whether the action was started manually.</param>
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
        if BETFNPackageScanLine.IsEmpty() then
            BETFNPackageScanHeader.Delete(true)
        else
            if WithFinish then
                FinishPackageScan(BETFNPackageScanHeader, true);

        exit(true);
    end;

    /// <summary>
    /// Navigate to the Posted Sales Invoice from a Package Scan Archive (line).
    /// </summary>
    /// <param name="BETFNPackageScanLineArch">Record "BET FN Package Scan Line Arch".</param>
    procedure NavigatePostedInvoice(BETFNPackageScanLineArch: Record "BET FN Package Scan Line Arch")
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        PageManagement: Codeunit "Page Management";
    begin
        PostedWhseShipmentHeader.SetRange("Whse. Shipment No.", BETFNPackageScanLineArch."Shipment No.");
        PostedWhseShipmentHeader.SetRange("BET FN In-house Collection", true);
        PostedWhseShipmentHeader.FindFirst();

        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentHeader."No.");
        if SalesInvoiceLine.FindFirst() then begin
            SalesInvoiceHeader.Get(SalesInvoiceLine."Document No.");
            PageManagement.PageRun(SalesInvoiceHeader);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFlagOnPackageArchive(var BETFNPackageHeaderArchive: Record "BET FN Package Header Archive")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPackageFromScanfield(var ScannedNo: Code[20]; var BETFNPackageScanHeader: Record "BET FN Package Scan Header"; var Cancel: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPackageScanLine(var BETFNPackageScanLine: Record "BET FN Package Scan Line"; BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var BETFNPackageScanHeader: Record "BET FN Package Scan Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessPackageScan(BETFNPackageScanHeader: Record "BET FN Package Scan Header"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessPackageScan(BETFNPackageScanHeader: Record "BET FN Package Scan Header"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;
}
