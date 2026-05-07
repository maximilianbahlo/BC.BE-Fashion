/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
codeunit 5407717 "BET FN Register Frt Doc Mgt"
{
    TableNo = "BET FN Freight Document Header";
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Freight Doc Hdr Arch" = ri,
                      tabledata "BET FN Freight Doc Ln Arch" = rim,
                      tabledata "BET FN Freight Document Line" = rd,
                      tabledata "BET FN Freight Document Header" = rmd,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Warehouse Shipment Header" = rid,
                      tabledata "Warehouse Shipment Line" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnRun()
    begin
        Code(Rec);
    end;

    local procedure "Code"(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    begin

        UpdatePostingNos(FreightDocumentHeader_PT);
        ArchiveDocument(FreightDocumentHeader_PT);
    end;

    procedure RegisterYesNo(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; Print_P: Boolean)
    var
        FreightDocumentHeaderArchive_LT: Record "BET FN Freight Doc Hdr Arch";
        RegisterFreightDocumentMgt_LC: Codeunit "BET FN Register Frt Doc Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        CancelledByUserErr: Label 'Canceled by User.';
        FreightDocumentRegisteredMsg: Label 'Freight Document was registered. Registered Number is\\%1', Comment = '%1';
        RegisterDocumentQst: Label 'Do you want do register the Document?\Continue?';
    begin
        FreightDocumentHeader_PT.TestField(Status, FreightDocumentHeader_PT.Status::Released);

        if not ConfirmManagement.GetResponse(RegisterDocumentQst, false) then
            Error(CancelledByUserErr);

        if CheckExistsUnPostedDocuments(FreightDocumentHeader_PT) then
            AnswerPostUnPostedDocuments(FreightDocumentHeader_PT);

        RegisterFreightDocumentMgt_LC.Run(FreightDocumentHeader_PT);
        Clear(RegisterFreightDocumentMgt_LC);

        FreightDocumentHeaderArchive_LT.Get(FreightDocumentHeader_PT."Posted No.");
        if Print_P then begin
            Commit(); // persist the posted changes before printing the document
            FreightDocumentHeaderArchive_LT.SetRecFilter();
            PrintDocument(FreightDocumentHeaderArchive_LT);
        end;

        Message(FreightDocumentRegisteredMsg, FreightDocumentHeaderArchive_LT."No.")
    end;

    local procedure UpdatePostingNos(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Registered Freight List Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Registered Freight List Nos."));
        FreightDocumentHeader_PT."Posted No. Series" := FashionSetup_LT."Registered Freight List Nos.";
        FreightDocumentHeader_PT."Posted No." := NoSeries.GetNextNo(FreightDocumentHeader_PT."Posted No. Series", WorkDate(), true);
        FreightDocumentHeader_PT.Modify();

        FreightDocumentHeader_PT.TestField("Posted No.");
    end;

    local procedure ArchiveDocument(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        FreightDocumentHeaderArchive_LT: Record "BET FN Freight Doc Hdr Arch";
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
    begin
        FreightDocumentHeader_PT.TestField("No.");

        ArchiveFreightDocumentHeader(FreightDocumentHeader_PT, FreightDocumentHeaderArchive_LT); //ohne VAR / mit VAR

        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
        FreightDocumentLine_LT.FindSet(true);
        repeat
            ArchiveFreightDocumentLine(FreightDocumentHeaderArchive_LT, FreightDocumentLine_LT);
        until FreightDocumentLine_LT.Next() = 0;
    end;

    local procedure ArchiveFreightDocumentHeader(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; var FreightDocumentHeaderArchive_PT: Record "BET FN Freight Doc Hdr Arch")
    begin
        FreightDocumentHeader_PT.TestField("Posted No.");
        FreightDocumentHeaderArchive_PT.TransferFields(FreightDocumentHeader_PT);

        FreightDocumentHeaderArchive_PT."No." := FreightDocumentHeader_PT."Posted No.";
        FreightDocumentHeaderArchive_PT."No. Series" := FreightDocumentHeader_PT."Posted No. Series";

        FreightDocumentHeaderArchive_PT."Document No." := FreightDocumentHeader_PT."No.";
        FreightDocumentHeaderArchive_PT."Document No. Series" := FreightDocumentHeader_PT."No. Series";

        FreightDocumentHeaderArchive_PT."Registering by User" := BETFNHelpersGeneral.ReturnUserId();
        FreightDocumentHeaderArchive_PT."Registering Date" := WorkDate();
        FreightDocumentHeaderArchive_PT."Registering Time" := Time();

        FreightDocumentHeaderArchive_PT.Insert(true);

        FreightDocumentHeader_PT.Delete();
    end;

    local procedure ArchiveFreightDocumentLine(FreightDocumentHeaderArchive_PT: Record "BET FN Freight Doc Hdr Arch"; FreightDocumentLine_PT: Record "BET FN Freight Document Line")
    var
        FreightDocumentLineArchive_LT: Record "BET FN Freight Doc Ln Arch";
    begin
        FreightDocumentLineArchive_LT.Init();
        FreightDocumentLineArchive_LT.TransferFields(FreightDocumentLine_PT);
        FreightDocumentLineArchive_LT."Document No." := FreightDocumentHeaderArchive_PT."No.";
        FreightDocumentLineArchive_LT.Insert();

        FreightDocumentLine_PT.Delete();
    end;

    local procedure CheckExistsUnPostedDocuments(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"): Boolean
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
    begin
        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
        FreightDocumentLine_LT.SetFilter(Type, '%1|%2', FreightDocumentLine_LT.Type::Package, FreightDocumentLine_LT.Type::Warehouse);
        if FreightDocumentLine_LT.IsEmpty() then
            exit(false);

        exit(true);
    end;

    local procedure AnswerPostUnPostedDocuments(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        BookUnpostedDocumentsQst: Label 'There are unposted Documents (Package/Whse.Shipments).\Should they be posted after registration?';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeAnswerPostUnPostedDocuments(FreightDocumentHeader_PT, IsHandled);
        if IsHandled then
            exit;

        //Sollen nach der Registrierung des Beleges die Pakete/WA's gebucht werden?
        FreightDocumentHeader_PT."Logistic Document are to post" := ConfirmManagement.GetResponse(BookUnpostedDocumentsQst, true);
        FreightDocumentHeader_PT.Modify();
    end;

    procedure PrintDocument(var FreightDocumentHeaderArchive_PT: Record "BET FN Freight Doc Hdr Arch")
    var
        FreightDocumentList_LR: Report "BET FN Freight Document List";
        IsHandled: Boolean;
        InvalidFunctionCallErr: Label 'Procedure called incorrectly. \There are no filters set.';
    begin
        OnBeforePrintDocument(FreightDocumentHeaderArchive_PT, IsHandled);
        if IsHandled then
            exit;

        Clear(FreightDocumentList_LR);
        if FreightDocumentHeaderArchive_PT.GetFilters() = '' then
            Error(InvalidFunctionCallErr);

        FreightDocumentList_LR.SetTableView(FreightDocumentHeaderArchive_PT);
        FreightDocumentList_LR.Run();
    end;

    procedure PostLogistikDocuments(FreightDocumentHeaderArchive_PT: Record "BET FN Freight Doc Hdr Arch"; Confirm_P: Boolean)
    var
        FreightDocumentLineArchive_LT: Record "BET FN Freight Doc Ln Arch";
        ModFreightDocumentLineArchive_LT: Record "BET FN Freight Doc Ln Arch";
        TempWarehouseShipmentHeader_LTT: Record "Warehouse Shipment Header" temporary;
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ConfirmManagement: Codeunit "Confirm Management";
        CancelledByUserErr: Label 'Canceled by User. ';
        NoLinesToPostErr: Label 'No Lines to post.';
        PostLogisticDocumentsQst: Label 'Do you want to post logistic documents?\Continue?';
        ProgrammingErrorErr: Label 'Programming error';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostLogistikDocuments(FreightDocumentHeaderArchive_PT, Confirm_P, IsHandled);
        if IsHandled then
            exit;

        FreightDocumentHeaderArchive_PT.TestField("Logistic Document are to post", true);
        FreightDocumentHeaderArchive_PT.CalcFields("All Lines are posted", "Error in Lines");
        FreightDocumentHeaderArchive_PT.TestField("All Lines are posted", false);

        if Confirm_P then
            if not ConfirmManagement.GetResponse(PostLogisticDocumentsQst, false) then
                Error(CancelledByUserErr);

        FreightDocumentLineArchive_LT.Reset();
        FreightDocumentLineArchive_LT.SetRange("Document No.", FreightDocumentHeaderArchive_PT."No.");
        FreightDocumentLineArchive_LT.SetRange("Logistic Document posted", false);
        FreightDocumentLineArchive_LT.SetFilter(Type, '%1|%2', FreightDocumentLineArchive_LT.Type::Package, FreightDocumentLineArchive_LT.Type::Warehouse);

        if FreightDocumentLineArchive_LT.IsEmpty() then
            if Confirm_P then
                Error(NoLinesToPostErr);

        //Zeilen Zusammensammeln, und WA Buchen
        TempWarehouseShipmentHeader_LTT.Reset();
        TempWarehouseShipmentHeader_LTT.DeleteAll();
        if not TempWarehouseShipmentHeader_LTT.IsTemporary() then
            Error(ProgrammingErrorErr);

        if FreightDocumentLineArchive_LT.FindSet(false) then
            repeat
                //Auf Vollständigkeit wurde bereits bei Freigabe geprüft
                case FreightDocumentLineArchive_LT.Type of
                    //Pakete
                    FreightDocumentLineArchive_LT.Type::Package:
                        if not TempWarehouseShipmentHeader_LTT.Get(FreightDocumentLineArchive_LT."Logistic Document") then begin
                            TempWarehouseShipmentHeader_LTT.Init();
                            TempWarehouseShipmentHeader_LTT."No." := FreightDocumentLineArchive_LT."Logistic Document";
                            TempWarehouseShipmentHeader_LTT.Insert();

                            //Zu einem WA / geb. WA alle Pakete vorhanden im Beleg
                            TempWarehouseShipmentHeader_LTT.Reset();
                            TempWarehouseShipmentHeader_LTT.FindSet();
                            repeat
                                WarehouseShipmentLine_LT.Reset();
                                WarehouseShipmentLine_LT.SetRange("No.", TempWarehouseShipmentHeader_LTT."No.");
                                if WarehouseShipmentLine_LT.FindSet(true) then begin  // possibly already posted if several packages

                                    //Alle Paketzeilen zu einem WA
                                    ModFreightDocumentLineArchive_LT.Reset();
                                    ModFreightDocumentLineArchive_LT.SetRange("Document No.", FreightDocumentHeaderArchive_PT."No.");
                                    ModFreightDocumentLineArchive_LT.SetRange(Type, ModFreightDocumentLineArchive_LT.Type::Package);
                                    ModFreightDocumentLineArchive_LT.SetRange("Logistic Document", TempWarehouseShipmentHeader_LTT."No.");

                                    PostWhseShipment(ModFreightDocumentLineArchive_LT, WarehouseShipmentLine_LT); //enhtält Commit
                                end;
                            until TempWarehouseShipmentHeader_LTT.Next() = 0;
                        end;
                    //Warehouse
                    FreightDocumentLineArchive_LT.Type::Warehouse:
                        begin
                            WarehouseShipmentLine_LT.Reset();
                            WarehouseShipmentLine_LT.SetRange("No.", FreightDocumentLineArchive_LT."Source No.");
                            if WarehouseShipmentLine_LT.FindSet(true) then begin

                                ModFreightDocumentLineArchive_LT.Get(FreightDocumentLineArchive_LT."Document No.", FreightDocumentLineArchive_LT."Line No.");
                                ModFreightDocumentLineArchive_LT.SetRecFilter();

                                PostWhseShipment(ModFreightDocumentLineArchive_LT, WarehouseShipmentLine_LT);//enhtält Commit
                            end;
                        end;
                end;
            until FreightDocumentLineArchive_LT.Next() = 0;
    end;

    local procedure PostWhseShipment(var FreightDocumentLineArchive_PT: Record "BET FN Freight Doc Ln Arch"; var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNC5763WhsePostShipManEH: Codeunit "BET FN C5763WhsePostShipManEH";
        WrongFunctionCallErr: Label '[intern] Incorrect function call.';
        IsHandled: Boolean;
    begin
        //FreightDocumentLineArchive_PT gefilter auf WA wenn typ Paket, dann N Datensätze, bei Whse Shipment kommt ein DS rein
        if FreightDocumentLineArchive_PT.GetFilters() = '' then
            Error(WrongFunctionCallErr);

        Commit(); // persist the freight document state before starting warehouse shipment posting
        if BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then begin
            // Cronus Warehouse Shipment Posting
            WhsePostShipment.SetSuppressCommit(true);
            Clear(BETFNC5763WhsePostShipManEH);
            BETFNC5763WhsePostShipManEH.SetWarehouseShipmentHeaderNo(WarehouseShipmentLine_PT."No.");
            BindSubscription(BETFNC5763WhsePostShipManEH);

            if not WhsePostShipment.Run(WarehouseShipmentLine_PT) then begin
                FreightDocumentLineArchive_PT.ModifyAll("Error by Posting", true);
                FreightDocumentLineArchive_PT.ModifyAll("Error Text", CopyStr(GetLastErrorText(), 1, MaxStrLen(FreightDocumentLineArchive_PT."Error Text")));
            end else begin
                FreightDocumentLineArchive_PT.ModifyAll("Error by Posting", false);
                FreightDocumentLineArchive_PT.ModifyAll("Error Text", '');
                FreightDocumentLineArchive_PT.ModifyAll("Logistic Document posted", true);

                PostedWhseShipmentHeader_LT.Reset();
                PostedWhseShipmentHeader_LT.SetRange("Whse. Shipment No.", WarehouseShipmentLine_PT."No.");
                PostedWhseShipmentHeader_LT.SetRange("Posting Date", WorkDate());
                PostedWhseShipmentHeader_LT.FindLast();

                FreightDocumentLineArchive_PT.ModifyAll("Posted Logistic Document", PostedWhseShipmentHeader_LT."No.");
            end;

            UnbindSubscription(BETFNC5763WhsePostShipManEH);
        end else begin
            IsHandled := false;
            OnBeforeWhseShptPosting(FreightDocumentLineArchive_PT, WarehouseShipmentLine_PT, IsHandled);
            if IsHandled then
                exit;

            // FN Warehouse Shipment Posting
            if not WhsePostShipmentFN_LC.Run(WarehouseShipmentLine_PT) then begin
                FreightDocumentLineArchive_PT.ModifyAll("Error by Posting", true);
                FreightDocumentLineArchive_PT.ModifyAll("Error Text", CopyStr(GetLastErrorText(), 1, MaxStrLen(FreightDocumentLineArchive_PT."Error Text")));
            end else begin
                FreightDocumentLineArchive_PT.ModifyAll("Error by Posting", false);
                FreightDocumentLineArchive_PT.ModifyAll("Error Text", '');
                FreightDocumentLineArchive_PT.ModifyAll("Logistic Document posted", true);

                PostedWhseShipmentHeader_LT.Reset();
                PostedWhseShipmentHeader_LT.SetRange("Whse. Shipment No.", WarehouseShipmentLine_PT."No.");
                PostedWhseShipmentHeader_LT.SetRange("Posting Date", WorkDate());
                PostedWhseShipmentHeader_LT.FindLast();

                FreightDocumentLineArchive_PT.ModifyAll("Posted Logistic Document", PostedWhseShipmentHeader_LT."No.");
            end;
        end;

        Commit(); // persist the posted changes before printing the document
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintDocument(var FreightDocumentHeaderArchive_PT: Record "BET FN Freight Doc Hdr Arch"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAnswerPostUnPostedDocuments(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostLogistikDocuments(var FreightDocumentHeaderArchive_PT: Record "BET FN Freight Doc Hdr Arch"; var Confirm_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhseShptPosting(var FreightDocumentLineArchive_PT: Record "BET FN Freight Doc Ln Arch"; var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;
}

