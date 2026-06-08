/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
codeunit 5079235 "BET FN Warehouse Rcpt Qlty Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Quality Check Header" = rmi,
        tabledata "BET FN Quality Check Line" = rmi,
        tabledata "BET FN Quality Check Line Crit" = rid,
        tabledata "BET FN Quality Check Setup" = r,
        tabledata "BET FN Quality Check Type Crit" = r,
        tabledata "Location" = r,
        tabledata "Posted Whse. Receipt Line" = rm,
        tabledata "Purchase Header" = r,
        tabledata "Transfer Header" = rim,
        tabledata "Transfer Line" = ri;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    procedure CreateQualityCheckDocumentFromPostedWhseReceipt(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header")
    var
        QualityCheckSetup_LT: Record "BET FN Quality Check Setup";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        IsHandled: Boolean;
    begin
        QualityCheckSetup_LT.Get();
        if not QualityCheckSetup_LT."Create QS Document by Whs.Rece" then
            exit;

        IsHandled := false;
        OnBeforeCreateQualityCheckDocumentFromPostedWhseReceipt(PostedWhseReceiptHeader_PT, IsHandled);
        if IsHandled then
            exit;

        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_PT."No.");
        PostedWhseReceiptLine_LT.SetFilter("BET FN Quantity To Rc Part QM", '>%1', 0);
        PostedWhseReceiptLine_LT.SetFilter("Source Type", '%1|%2', Database::"Purchase Line", Database::"BET FN Advice Line");
        if PostedWhseReceiptLine_LT.IsEmpty() then
            exit;

        PostedWhseReceiptLine_LT.FindSet(true);
        repeat
            CreateQualityCheckDocumentFromPostedWhseReceiptLine(PostedWhseReceiptLine_LT);
        until PostedWhseReceiptLine_LT.Next() = 0;
    end;

    procedure CreateQualityCheckDocumentFromPostedWhseReceiptLine(var PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
        QualityCheckLine_LT: Record "BET FN Quality Check Line";
        QualityCheckSetup_LT: Record "BET FN Quality Check Setup";
        Location_LT: Record Location;
        PurchHeader_LT: Record "Purchase Header";
        NextQCLineNo_L: Integer;
        IsHandled: Boolean;
    begin
        QualityCheckSetup_LT.Get();
        if not QualityCheckSetup_LT."Create QS Document by Whs.Rece" then
            exit;

        IsHandled := false;
        OnBeforeCreateQualityCheckDocument(PostedWhseReceiptLine_PT, IsHandled);
        if IsHandled then
            exit;

        Location_LT.Get(PostedWhseReceiptLine_PT."Location Code");
        Location_LT.TestField("BET FN Advice Location QM");

        QualityCheckHeader_LT.Reset();
        QualityCheckHeader_LT.SetCurrentKey("Item No.", "Order No.");
        QualityCheckHeader_LT.SetRange("Item No.", PostedWhseReceiptLine_PT."Item No.");
        QualityCheckHeader_LT.SetRange("Order No.", PostedWhseReceiptLine_PT."BET FN Order No");
        QualityCheckHeader_LT.SetRange("Whse. Receipt No.", PostedWhseReceiptLine_PT."Whse. Receipt No.");
        QualityCheckHeader_LT.SetRange("Posted Whse. Receipt No.", PostedWhseReceiptLine_PT."No.");
        QualityCheckHeader_LT.SetRange("QM Released (Yes/No)", false);
        QualityCheckHeader_LT.SetRange(Finished, false);
        if not QualityCheckHeader_LT.FindSet(true) then begin
            QualityCheckHeader_LT.Init();
            QualityCheckHeader_LT."No." := '';
            QualityCheckHeader_LT.Validate("Item No.", PostedWhseReceiptLine_PT."Item No.");
            QualityCheckHeader_LT.Validate("Order No.", PostedWhseReceiptLine_PT."BET FN Order No");
            QualityCheckHeader_LT."QM Location Code" := Location_LT."BET FN Advice Location QM";

            QualityCheckHeader_LT."Target Location" := PostedWhseReceiptLine_PT."Location Code";

            QualityCheckHeader_LT."Whse. Receipt No." := PostedWhseReceiptLine_PT."Whse. Receipt No.";
            QualityCheckHeader_LT."Posted Whse. Receipt No." := PostedWhseReceiptLine_PT."No.";
            QualityCheckHeader_LT.Validate("Target Location");
            PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PostedWhseReceiptLine_PT."BET FN Order No");
            QualityCheckHeader_LT."Agency No." := PurchHeader_LT."BET FN Agency No";
            QualityCheckHeader_LT."Factory No." := PurchHeader_LT."BET FN Factory No";

            QualityCheckHeader_LT.Insert(true);
        end;

        IsHandled := false;
        OnAfterCreateQualityCheckHeader(QualityCheckHeader_LT, PostedWhseReceiptLine_PT, IsHandled);
        if IsHandled then
            exit;

        if PostedWhseReceiptLine_PT."BET FN Quantity To Rc Part QM" > 0 then begin
            QualityCheckLine_LT.Reset();
            QualityCheckLine_LT.SetRange("Document No.", QualityCheckHeader_LT."No.");
            if QualityCheckLine_LT.FindLast() then
                NextQCLineNo_L := QualityCheckLine_LT."Line No." + 10000
            else
                NextQCLineNo_L := 10000;

            QualityCheckLine_LT.SetRange("Item No.", PostedWhseReceiptLine_PT."Item No.");
            QualityCheckLine_LT.SetRange("Variant Code", PostedWhseReceiptLine_PT."Variant Code");
            QualityCheckLine_LT.SetRange(Released, false);
            if QualityCheckLine_LT.FindSet(true) then begin
                QualityCheckLine_LT.Quantity := QualityCheckLine_LT.Quantity + PostedWhseReceiptLine_PT."BET FN Quantity To Rc Part QM";
                QualityCheckLine_LT.Validate("Qty. Received", QualityCheckLine_LT."Qty. Received" + PostedWhseReceiptLine_PT.Quantity);
                QualityCheckLine_LT.Modify();
            end else begin
                QualityCheckLine_LT.Init();
                QualityCheckLine_LT."Document No." := QualityCheckHeader_LT."No.";
                QualityCheckLine_LT."Line No." := NextQCLineNo_L;
                QualityCheckLine_LT.Validate("Item No.", PostedWhseReceiptLine_PT."Item No.");
                QualityCheckLine_LT.Validate("Variant Code", PostedWhseReceiptLine_PT."Variant Code");
                QualityCheckLine_LT.Quantity := PostedWhseReceiptLine_PT."BET FN Quantity To Rc Part QM";
                QualityCheckLine_LT."Order No." := PostedWhseReceiptLine_PT."BET FN Order No";

                QualityCheckLine_LT."QM Location Code" := QualityCheckHeader_LT."QM Location Code";
                QualityCheckLine_LT.Validate("Qty. Received", PostedWhseReceiptLine_PT.Quantity);
                QualityCheckLine_LT."Unit Of Measure Code" := PostedWhseReceiptLine_PT."Unit of Measure Code";
                QualityCheckLine_LT."Whse. Receipt No." := PostedWhseReceiptLine_PT."Whse. Receipt No.";
                QualityCheckLine_LT."Whse Receipt Line No." := PostedWhseReceiptLine_PT."Whse Receipt Line No.";
                QualityCheckLine_LT."Posted Whse. Receipt No." := PostedWhseReceiptLine_PT."No.";
                QualityCheckLine_LT."Posted Whse Receipt Line No." := PostedWhseReceiptLine_PT."Line No.";
                OnCreateQualityCheckDocumentFromPostedWhseReceiptLineBeforeInsertQualityCheckLine(QualityCheckLine_LT, QualityCheckHeader_LT, PostedWhseReceiptLine_PT);
                QualityCheckLine_LT.Insert();
            end;
        end;

        //Rückschreiben zur Nachverfolgung
        PostedWhseReceiptLine_PT."BET FN Quality Check Doc Crtd" := true;
        PostedWhseReceiptLine_PT."BET FN Quality Check Doc No" := QualityCheckHeader_LT."No.";
        PostedWhseReceiptLine_PT."BET FN Quantity To Rcd Part QM" += PostedWhseReceiptLine_PT."BET FN Quantity To Rc Part QM";
        PostedWhseReceiptLine_PT."BET FN Quantity To Rc Part QM" := 0;
        PostedWhseReceiptLine_PT.Modify();
    end;

    procedure CreateManuallyQualityCheckDocument(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header")
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        ConfirmManagement: Codeunit "Confirm Management";
        CreateNewQualityCheckDocumentQst: Label 'Do you want to create a new Quality Check Document?\Continue?';
        NoQmLinesFoundErr: Label 'No QM lines were found.';
        QualityCheckWasCreatedMsg: Label 'Quality Check Document was created.';
    begin
        //vom geb. WE nacherzeugen
        if not ConfirmManagement.GetResponse(CreateNewQualityCheckDocumentQst, false) then
            exit;

        PostedWhseReceiptHeader_PT.TestField("BET FN Create Advice", false);

        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_PT."No.");
        PostedWhseReceiptLine_LT.SetFilter("BET FN Quantity To Rc Part QM", '>%1', 0);
        PostedWhseReceiptLine_LT.SetFilter("Source Type", '%1|%2', Database::"Purchase Line", Database::"BET FN Advice Line");
        if PostedWhseReceiptLine_LT.IsEmpty() then
            Error(NoQmLinesFoundErr);

        //UA Erstellen und umbuchen
        Clear(BETFNWarehousePostRcptEx);
        BETFNWarehousePostRcptEx.BETFNTransfer2Quality(PostedWhseReceiptHeader_PT."No.");

        //QS Beleg erstellen
        CreateQualityCheckDocumentFromPostedWhseReceipt(PostedWhseReceiptHeader_PT);
        Message(QualityCheckWasCreatedMsg);
    end;

    procedure CreateCheckLines(var QualityCheckLine_PT: Record "BET FN Quality Check Line"; What_P: Option InsertCriteria,DeleteCriteria)
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
        AssQualityCheckLineCrit_LT: Record "BET FN Quality Check Line Crit";
        QualityCheckTypeCriteria_LT: Record "BET FN Quality Check Type Crit";
        EvalLineNo_L: Integer;
    begin
        QualityCheckHeader_LT.Get(QualityCheckLine_PT."Document No.");

        case What_P of
            What_P::InsertCriteria:
                begin
                    QualityCheckLine_PT.TestField("Quality Check Type");

                    QualityCheckTypeCriteria_LT.Reset();
                    QualityCheckTypeCriteria_LT.SetRange("Quality Check Type", QualityCheckLine_PT."Quality Check Type");
                    if QualityCheckTypeCriteria_LT.FindSet() then begin
                        EvalLineNo_L := 0;
                        repeat
                            AssQualityCheckLineCrit_LT.Init();
                            AssQualityCheckLineCrit_LT."Source Type" := Database::"BET FN Quality Check Line";
                            AssQualityCheckLineCrit_LT."Source No." := QualityCheckLine_PT."Document No.";
                            AssQualityCheckLineCrit_LT."Source Line No." := QualityCheckLine_PT."Line No.";
                            EvalLineNo_L += 10000;
                            AssQualityCheckLineCrit_LT."Criteria Line No." := EvalLineNo_L;
                            AssQualityCheckLineCrit_LT."Quality Check Type" := QualityCheckLine_PT."Quality Check Type";
                            AssQualityCheckLineCrit_LT."Item No." := QualityCheckLine_PT."Item No.";
                            AssQualityCheckLineCrit_LT.Colour := QualityCheckLine_PT.Colour;
                            AssQualityCheckLineCrit_LT."Size Run" := QualityCheckLine_PT."Size Run";
                            AssQualityCheckLineCrit_LT.Size := QualityCheckLine_PT.Size;

                            AssQualityCheckLineCrit_LT."Revision No." := 0;
                            AssQualityCheckLineCrit_LT.Validate("Quality Check Criteria", QualityCheckTypeCriteria_LT."Quality Check Criteria");

                            AssQualityCheckLineCrit_LT."Vendor No." := QualityCheckHeader_LT."Buy-from Vendor No.";
                            AssQualityCheckLineCrit_LT.Insert();
                        until QualityCheckTypeCriteria_LT.Next() = 0;
                    end;
                end;
            What_P::DeleteCriteria:
                begin
                    AssQualityCheckLineCrit_LT.Reset();
                    AssQualityCheckLineCrit_LT.SetRange("Source Type", Database::"BET FN Quality Check Line");
                    AssQualityCheckLineCrit_LT.SetRange("Source No.", QualityCheckLine_PT."Document No.");
                    AssQualityCheckLineCrit_LT.SetRange("Source Line No.", QualityCheckLine_PT."Line No.");
                    if not AssQualityCheckLineCrit_LT.IsEmpty() then
                        AssQualityCheckLineCrit_LT.DeleteAll();
                end;
        end;
    end;

    procedure ReleaseQualityCheckDocument(var QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
        QualityCheckLine_LT: Record "BET FN Quality Check Line";
        TransferAlreadyReleasedErr: Label 'Transfer is released already.';
    begin
        QualityCheckHeader_LT.ReadIsolation := QualityCheckHeader_LT.ReadIsolation::UpdLock;
        QualityCheckHeader_LT.Get(QualityCheckHeader_PT."No.");
        if QualityCheckHeader_LT."QM Released (Yes/No)" then
            Error(TransferAlreadyReleasedErr);

        CheckAllChecks(QualityCheckHeader_LT);

        QualityCheckHeader_LT."QM Released (Yes/No)" := true;
        QualityCheckHeader_LT."QM Released Date" := Today();
        QualityCheckHeader_LT."QM Released Time" := Time();
        QualityCheckHeader_LT."QM Released User" := BETFNHelpersGeneral.ReturnUserId();
        QualityCheckHeader_LT.Modify();

        QualityCheckLine_LT.Reset();
        QualityCheckLine_LT.SetRange("Document No.", QualityCheckHeader_LT."No.");
        if not QualityCheckLine_LT.IsEmpty() then begin
            QualityCheckLine_LT.ModifyAll(Released, QualityCheckHeader_LT."QM Released (Yes/No)");
            QualityCheckLine_LT.ModifyAll("Release Date", QualityCheckHeader_LT."QM Released Date");
            QualityCheckLine_LT.ModifyAll("Release Time", QualityCheckHeader_LT."QM Released Time");
            QualityCheckLine_LT.ModifyAll("Released By User", QualityCheckHeader_LT."QM Released User");
        end;
    end;

    procedure FinishQualityCheckDocument(var QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeFinishQualityCheckDocument(QualityCheckHeader_PT, IsHandled);
        if IsHandled then
            exit;
        if not QualityCheckHeader_PT.Finished then begin
            CheckAllChecks(QualityCheckHeader_PT);

            QualityCheckHeader_PT.Finished := true;
            QualityCheckHeader_PT."Finishing Date" := Today();
            QualityCheckHeader_PT."Finishing Time" := Time();
            QualityCheckHeader_PT."Finished by User" := BETFNHelpersGeneral.ReturnUserId();
            QualityCheckHeader_PT.Modify();
        end;
    end;

    procedure ResetQualityCheckDocument(var QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
        QualityCheckLine_LT: Record "BET FN Quality Check Line";
    begin
        QualityCheckHeader_LT.ReadIsolation := QualityCheckHeader_LT.ReadIsolation::UpdLock;
        QualityCheckHeader_LT.Get(QualityCheckHeader_PT."No.");

        QualityCheckHeader_LT."QM Released (Yes/No)" := false;
        QualityCheckHeader_LT."QM Released Date" := 0D;
        QualityCheckHeader_LT."QM Released Time" := 0T;
        QualityCheckHeader_LT."QM Released User" := '';
        QualityCheckHeader_LT.Modify();

        QualityCheckLine_LT.Reset();
        QualityCheckLine_LT.SetRange("Document No.", QualityCheckHeader_LT."No.");
        if not QualityCheckLine_LT.IsEmpty() then begin
            QualityCheckLine_LT.ModifyAll(Released, QualityCheckHeader_LT."QM Released (Yes/No)");
            QualityCheckLine_LT.ModifyAll("Release Date", QualityCheckHeader_LT."QM Released Date");
            QualityCheckLine_LT.ModifyAll("Release Time", QualityCheckHeader_LT."QM Released Time");
            QualityCheckLine_LT.ModifyAll("Released By User", QualityCheckHeader_LT."QM Released User");
        end;
    end;

    local procedure CheckAllChecks(QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        AssQualityCheckLineCrit_LT: Record "BET FN Quality Check Line Crit";
        QualityCheckSetup_LT: Record "BET FN Quality Check Setup";
        OpenChecksErr: Label 'There are still open checks.';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckAllChecks(QualityCheckHeader_PT, IsHandled);
        if IsHandled then
            exit;

        QualityCheckSetup_LT.Get();
        AssQualityCheckLineCrit_LT.Reset();
        AssQualityCheckLineCrit_LT.SetRange("Source Type", Database::"BET FN Quality Check Line");
        AssQualityCheckLineCrit_LT.SetRange("Source No.", QualityCheckHeader_PT."No.");
        if AssQualityCheckLineCrit_LT.FindSet() then
            repeat
                if (AssQualityCheckLineCrit_LT."Check not o.k." or
                   AssQualityCheckLineCrit_LT."Check o.k. (minor defects)")
                   and (not QualityCheckSetup_LT."Disable Quality CheckDoc.Appr.")
                then
                    AssQualityCheckLineCrit_LT.TestField("Approved By Code");
            until AssQualityCheckLineCrit_LT.Next() = 0;

        AssQualityCheckLineCrit_LT.SetRange(Checked, false);
        if not AssQualityCheckLineCrit_LT.IsEmpty() then
            Error(OpenChecksErr);
    end;


    procedure CallCreateTransferOrderFromQC(QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        QualityCheckLine_LT: Record "BET FN Quality Check Line";
        Location_LT: Record Location;
        TransferHeader_LT: Record "Transfer Header";
        PostWhseReceiptQuality_LC: Codeunit "BET FN Posting Whse Rcpt Qlty";
        ConfirmManagement: Codeunit "Confirm Management";
        OpenTransfer_L: Boolean;
        CreateTransferOrderQst: Label 'Do you really want to transfer the remaining quantities from document %1?', Comment = '%1';
        OpenTransferOrderQst: Label 'Do you want to open created transfer order?';
    begin
        QualityCheckHeader_PT.TestField("Transfer Order QM Qty. Created", false);
        QualityCheckHeader_PT.TestField("QM Released (Yes/No)", true);
        if not ConfirmManagement.GetResponse(StrSubstNo(CreateTransferOrderQst, QualityCheckHeader_PT."No."), false) then
            exit;

        Location_LT.Reset();
        Location_LT.SetRange("BET FN Active", true);
        Location_LT.SetRange("BET FN Advice Location", false);
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetFilter(Code, '<>%1', QualityCheckHeader_PT."QM Location Code");
        if Page.RunModal(0, Location_LT) <> Action::LookupOK then
            exit;

        //Buchen Abgang
        QualityCheckLine_LT.Reset();
        QualityCheckLine_LT.SetRange("Document No.", QualityCheckHeader_PT."No.");
        QualityCheckLine_LT.SetRange("Post Neg. Adjustment", true);
        if not QualityCheckLine_LT.IsEmpty() then begin
            Clear(PostWhseReceiptQuality_LC);
            PostWhseReceiptQuality_LC.PostNegAdjustments(QualityCheckHeader_PT);
        end;

        //Erstellen UA
        CreateTransferOrderFromQC(QualityCheckHeader_PT, Location_LT.Code, TransferHeader_LT);

        OpenTransfer_L := ConfirmManagement.GetResponse(OpenTransferOrderQst, true);
        if OpenTransfer_L then
            Page.Run(Page::"Transfer Order", TransferHeader_LT);
    end;

    local procedure CreateTransferOrderFromQC(QualityCheckHeader_PT: Record "BET FN Quality Check Header"; ToLocation_P: Code[10]; var TransferHeader_PT: Record "Transfer Header")
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
        QualityCheckLine_LT: Record "BET FN Quality Check Line";
        QualityCheckSetup_LT: Record "BET FN Quality Check Setup";
        TransferLine_LT: Record "Transfer Line";
        ToLocation: Record Location;
        TransferRoute: Record "Transfer Route";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ErrorInfo: ErrorInfo;
        QtyToTransfer_L: Decimal;
        NextLineNo_L: Integer;
        NoDestinationLocationChosenErr: Label 'No destination location selected.';
        NothingToTransferErr: Label 'There is nothing to transfer.';
        NoTransferRouteErr: Label 'There is no Transfer Route from Location %1 to Location %2', Comment = '%1; %2';
        NoTransferRouteTitleErr: Label 'Transfer Route is missing.';
    begin
        if ToLocation_P = '' then
            Error(NoDestinationLocationChosenErr);
        QualityCheckSetup_LT.Get();
        if QualityCheckSetup_LT."Quality Check Doc.PostingGroup" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Quality Check Setup", QualityCheckSetup_LT.FieldNo("Quality Check Doc.PostingGroup"));

        QualityCheckLine_LT.Reset();
        QualityCheckLine_LT.SetRange("Document No.", QualityCheckHeader_PT."No.");
        QualityCheckLine_LT.SetFilter(Quantity, '>%1', 0);
        if QualityCheckLine_LT.Find('-') then begin
            TransferHeader_PT.Reset();
            TransferHeader_PT.SetRange("BET FN Source Type", Database::"BET FN Quality Check Line");
            TransferHeader_PT.SetRange("BET FN Source No", QualityCheckLine_LT."Document No.");
            TransferHeader_PT.SetRange("Transfer-from Code", QualityCheckLine_LT."QM Location Code");
            TransferHeader_PT.SetRange("Transfer-to Code", ToLocation_P);
            TransferHeader_PT.SetRange(Status, TransferHeader_PT.Status::Open);
            if not TransferHeader_PT.FindSet(true) then begin
                TransferHeader_PT.Init();
                TransferHeader_PT."No." := '';
                TransferHeader_PT."BET FN Source Type" := Database::"BET FN Quality Check Line";
                TransferHeader_PT."BET FN Source No" := QualityCheckLine_LT."Document No.";
                TransferHeader_PT.Insert(true);

                TransferHeader_PT.Validate("Posting Date", WorkDate());
                TransferHeader_PT.Validate("Transfer-from Code", QualityCheckLine_LT."QM Location Code");
                TransferHeader_PT.Validate("Transfer-to Code", ToLocation_P);
                TransferHeader_PT.Validate("BET FN General Bus Post Gr", QualityCheckSetup_LT."Quality Check Doc.PostingGroup");

                ToLocation.Get(ToLocation_P);
                if ToLocation."Require Receive" then
                    if TransferHeader_PT."In-Transit Code" = '' then begin
                        ErrorInfo.DataClassification := ErrorInfo.DataClassification::CustomerContent;
                        ErrorInfo.ErrorType := ErrorInfo.ErrorType::Client;
                        ErrorInfo.Title := NoTransferRouteTitleErr;
                        ErrorInfo.Message := StrSubstNo(NoTransferRouteErr, QualityCheckLine_LT."QM Location Code", ToLocation_P);
                        ErrorInfo.AddAction(TransferRoute.TableCaption(), Codeunit::"BET FN Transfer Header Funcs", 'OpenTransferRoutes');
                        Error(ErrorInfo);
                    end;

                TransferHeader_PT.Modify();
            end;

            TransferLine_LT.Reset();
            TransferLine_LT.ReadIsolation := TransferLine_LT.ReadIsolation::UpdLock;
            TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");

            if TransferLine_LT.FindLast() then
                NextLineNo_L := TransferLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                QtyToTransfer_L := QualityCheckLine_LT.Quantity;

                if QtyToTransfer_L > 0 then begin
                    TransferLine_LT.Init();
                    TransferLine_LT."Document No." := TransferHeader_PT."No.";
                    TransferLine_LT."Line No." := NextLineNo_L;
                    TransferLine_LT.Validate("Item No.", QualityCheckLine_LT."Item No.");
                    TransferLine_LT.Validate("Variant Code", QualityCheckLine_LT."Variant Code");
                    TransferLine_LT.Validate(Quantity, QtyToTransfer_L);
                    TransferLine_LT.Validate("Qty. to Ship", QtyToTransfer_L);
                    TransferLine_LT."BET FN Source Type" := Database::"BET FN Quality Check Line";
                    TransferLine_LT."BET FN Source No" := QualityCheckLine_LT."Document No.";
                    TransferLine_LT."BET FN Source Line No" := QualityCheckLine_LT."Line No.";
                    TransferLine_LT.Insert();

                    NextLineNo_L += 10000;
                end;
            until QualityCheckLine_LT.Next() = 0;

            QualityCheckHeader_LT.ReadIsolation := QualityCheckHeader_LT.ReadIsolation::UpdLock;
            QualityCheckHeader_LT.Get(QualityCheckHeader_PT."No.");
            QualityCheckHeader_LT."Transfer Order QM Qty. Created" := true;
            QualityCheckHeader_LT.Modify();

        end else
            Message(NothingToTransferErr);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateQualityCheckDocument(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateQualityCheckHeader(BETFNQualityCheckHeader: Record "BET FN Quality Check Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckAllChecks(BETFNQualityCheckHeader: Record "BET FN Quality Check Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateQualityCheckDocumentFromPostedWhseReceiptLineBeforeInsertQualityCheckLine(var QualityCheckLine_PT: Record "BET FN Quality Check Line"; QualityCheckHeader_PT: Record "BET FN Quality Check Header"; var PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishQualityCheckDocument(var QualityCheckHeader_PT: Record "BET FN Quality Check Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateQualityCheckDocumentFromPostedWhseReceipt(PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var IsHandled: Boolean)
    begin
    end;

}

