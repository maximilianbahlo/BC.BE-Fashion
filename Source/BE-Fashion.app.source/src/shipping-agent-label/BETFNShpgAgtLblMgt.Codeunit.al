/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232715 "BET FN Shpg Agt Lbl Mgt"
{
    Access = Internal;

    trigger OnRun()
    var
        InterfaceModeUnknownErr: Label 'Interface "General": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                SaveZplToImage(ZplPath_G, ImageFileFormat_G, NewFilePath_G); // ZPL als Bild speichern
            else
                Error(InterfaceModeUnknownErr, RunMode_G);
        end;
        ClearAll();
    end;

    var
        [WithEvents]
        PrintDoc_G: DotNet PrintDocument;
        LastHttpStatus_G: Integer;
        DotNetPicturePath_G: Text;
        ZplPath_G: Text;
        ImageFileFormat_G: Text;
        NewFilePath_G: Text;
        RunMode_G: Integer;
        GlobalLineSpacer_G: Integer;

    [Scope('OnPrem')]
    procedure SetMode_Ship(ZplPath_P: Text; ImageFileFormat_P: Text; NewFilePath_P: Text)
    begin
        RunMode_G := 10;
        ZplPath_G := ZplPath_P;
        ImageFileFormat_G := ImageFileFormat_P;
        NewFilePath_G := NewFilePath_P;
    end;

    [Scope('OnPrem')]
    procedure CreateShipment(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    var
        ShipAgLabelDHLI_LC: Codeunit "BET FN Shpg Agt Lbl DHL Intshp";
        ShipAgLabelDHLV_LC: Codeunit "BET FN Shpg Agt Lbl DHL Ship";
        ShipAgLabelDHLE_LC: Codeunit "BET FN Shpg Agt Lbl DHL Exps";
        ShipAgLabelUPS_LC: Codeunit "BET FN Shpg Agt Lbl UPS";
        ShipAgLabelDPDCloud_LC: Codeunit "BET FN Shpg Agt Lbl DPD Cloud";
        ShipAgLabelDPDCore_LC: Codeunit "BET FN Shpg Agt Lbl DPD Core";
        ShipAgLabelPCH_LC: Codeunit "BET FN Shpg Agt Lbl PCH";
        Try_L: Boolean;
        TryCount_L: Integer;
        UnknownInterfaceTypeErr: Label 'Unknown interface type %1', Comment = '%1';
        ErrorInInterfaceErr: Label 'Error in interface %1:\\%2', Comment = '%1 %2';
        DeliveryDateCannotBeInThePastErr: Label 'The delivery date %1 can not be in the past.', Comment = '%1';
    begin
        SalBufferHeader_PTT.Reset();
        SalBufferHeader_PTT.FindSet();
        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."Interface Type");
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::"DHL Intraship":
                begin
                    if SalBufferHeader_PTT."Shipment Date" < Today() then
                        Error(DeliveryDateCannotBeInThePastErr, SalBufferHeader_PTT."Shipment Date");
                    ShipAgLabelDHLI_LC.SetMode_CreateShipmentDD(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLI_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLI_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::"DHL Shipping":
                begin
                    if SalBufferHeader_PTT."Shipment Date" < Today() then
                        Error(DeliveryDateCannotBeInThePastErr, SalBufferHeader_PTT."Shipment Date");
                    ShipAgLabelDHLV_LC.SetMode_CreateShipmentOrder(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLV_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLV_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // beterna bsf 02.10.2018...
            SalBufferHeader_PTT."Interface Type"::"DHL Express":
                begin
                    if SalBufferHeader_PTT."Shipment Date" < Today() then
                        Error(DeliveryDateCannotBeInThePastErr, SalBufferHeader_PTT."Shipment Date");
                    ShipAgLabelDHLE_LC.SetMode_ShipmentRequest(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLE_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLE_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // ... beterna bsf 02.10.2018
            SalBufferHeader_PTT."Interface Type"::"DPD Cloud":
                begin
                    if SalBufferHeader_PTT."Shipment Date" < Today() then
                        Error(DeliveryDateCannotBeInThePastErr, SalBufferHeader_PTT."Shipment Date");
                    ShipAgLabelDPDCloud_LC.SetMode_setOrder(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDPDCloud_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDPDCloud_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::"DPD Core":
                begin
                    if SalBufferHeader_PTT."Shipment Date" < Today() then
                        Error(DeliveryDateCannotBeInThePastErr, SalBufferHeader_PTT."Shipment Date");
                    ShipAgLabelDPDCore_LC.SetMode_storeOrders(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDPDCore_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDPDCore_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    if SalBufferHeader_PTT."Shipment Date" < Today() then
                        Error(DeliveryDateCannotBeInThePastErr, SalBufferHeader_PTT."Shipment Date");
                    TryCount_L := 10;
                    Try_L := true;
                    while Try_L do begin
                        TryCount_L -= 1;
                        Clear(ShipAgLabelUPS_LC);
                        ShipAgLabelUPS_LC.SetMode_Ship(SalBufferHeader_PTT, SalBufferLine_PTT);
                        if not ShipAgLabelUPS_LC.Run() then begin
                            if StrPos(GetLastErrorText(), 'SSL/TLS') > 0 then begin
                                Try_L := TryCount_L > 0;
                                if Try_L then
                                    Sleep(696);
                            end else
                                Try_L := false;
                            if not Try_L then
                                Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                        end else
                            //Message('Versuche %1',5 - TryCount_L); <- DEBUG
                            Try_L := false;
                    end;
                    ShipAgLabelUPS_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::GLS:
                Error('Schnittstelle %1 nicht eingebaut', SalBufferHeader_PTT."Interface Type");
            // beterna YB 01.09.17 ...
            SalBufferHeader_PTT."Interface Type"::"Swiss Post":
                begin
                    if SalBufferHeader_PTT."Shipment Date" < Today() then
                        Error(DeliveryDateCannotBeInThePastErr, SalBufferHeader_PTT."Shipment Date");
                    ShipAgLabelPCH_LC.SetMode_GenerateLabel(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelPCH_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelPCH_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // ... beterna YB 01.09.17
            else
                Error(UnknownInterfaceTypeErr, SalBufferHeader_PTT."Interface Type");
        end;

    end;

    [Scope('OnPrem')]
    procedure CreateShipment_WhseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; PackageNoFilter_P: Text; PrintLabel_P: Boolean)
    var
        CreateReturnLabel_L: Boolean;
    begin
        CreateReturnLabel_L := CreateShipment_WhseShipmentLoop(WarehouseShipmentHeader_PT, PackageNoFilter_P, PrintLabel_P, false);
        if CreateReturnLabel_L then begin
            Commit();
            CreateShipment_WhseShipmentLoop(WarehouseShipmentHeader_PT, PackageNoFilter_P, PrintLabel_P, true);
        end;
    end;

    local procedure CreateShipment_WhseShipmentLoop(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; PackageNoFilter_P: Text; PrintLabel_P: Boolean; CreateReturnLabel_P: Boolean) CreateReturnLabel_R: Boolean
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        PackageHeader_LT: Record "BET FN Package Header";
        ShippingAgentTackingNo_LT: Record "BET FN Shipping Agent Trkg No";
        NextCounter_L: Integer;
        CODAmount_L: Decimal;
        CODText_L: Text[100];
        ShippingLabelLbl: Label '%1 Shipping Label', Comment = '%1';
        WhseShipLbl: Label 'Whse.Ship.: %1', Comment = '%1';
        ExportDocumentLbl: Label '%1 Export Document', Comment = '%1';
        ReturnLabelLbl: Label '%1 Return Label', Comment = '%1';
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial befüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT."Shipping Agent Code", WarehouseShipmentHeader_PT."Shipping Agent Service Code", WarehouseShipmentHeader_PT."Shipment Date", PrintLabel_P);
        // Von Adressfelder füllen...
        SetBufferHeaderFromAdressFields(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT."Location Code");
        // An Adressfelder füllen...
        SetBufferHeaderToAdressFields(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT);
        // An Packstation / Postfiliale füllen...
        if not CreateReturnLabel_P then
            SetBufferHeaderDHLReceivingType(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_R := SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_P);
        // für Retourenlabel die Adressen tauschen
        if CreateReturnLabel_P then
            SetBufferHeaderSwitchAdressFields(TempSalBufferHeader_LTT);
        // Nachnahme Felder füllen...
        CODAmount_L := GetCODAmount(WarehouseShipmentHeader_PT);
        CODText_L := StrSubstNo(WhseShipLbl, WarehouseShipmentHeader_PT."No.");
        SetBufferHeaderCODFields(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT."BET FN Payment Method Code", CODAmount_L, WarehouseShipmentHeader_PT."BET FN Currency Code", CODText_L);
        TempSalBufferHeader_LTT."Own Auth. Type" := TempSalBufferHeader_LTT."Own Auth. Type"::Location;
        TempSalBufferHeader_LTT."Own Auth. Code" := WarehouseShipmentHeader_PT."Location Code";
        TempSalBufferHeader_LTT."Ext. Doc. No." := WarehouseShipmentHeader_PT."External Document No.";
        TempSalBufferHeader_LTT."Ship. Reference No." := WarehouseShipmentHeader_PT."No.";
        // Felder für Zollanmeldung
        SetBufferHeaderCustomsValue(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT, PackageNoFilter_P);
        SetBufferHeaderIncoterm(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT."Shipment Method Code");
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);
        // Prüfungen Kopf Buffer......
        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        // Wenn es einen Package No. Filter gibt, dann werden NUR Paketköpfe verwendet. Andernfalls wird geprüft, ob es Pakete gibt und wenn nicht, dann wird NUR EIN Paket auf Basis des WAs erstellt.
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        if PackageNoFilter_P <> '' then
            PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
        if PackageHeader_LT.FindSet(false, false) then
            repeat
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    PackageHeader_LT,
                                    NextCounter_L,
                                    PackageHeader_LT."No.",
                                    // Paket Nr.
                                    PackageHeader_LT.Weight,
                                    // Paket Gewicht
                                    PackageHeader_LT."No.",
                                    // Referenz Nr.
                                    WarehouseShipmentHeader_PT."No.",
                                    // Referenz Nr. 2        WA-Nr.
                                    '',
                                    // Paketinhaltstext
                                    '');
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            until PackageHeader_LT.Next() = 0
        else begin
            SetBufferLineFields(TempSalBufferLine_LTT,
                                TempSalBufferHeader_LTT,
                                WarehouseShipmentHeader_PT,
                                NextCounter_L,
                                WarehouseShipmentHeader_PT."No.",
                                // Paket Nr.
                                0,
                                // Paket Gewicht
                                WarehouseShipmentHeader_PT."No.",
                                // Referenz Nr.
                                '',
                                // Referenz Nr. 2
                                '',
                                // Paketinhaltstext
                                '');
            // Tracking ID --> nur für Nachdruck oder Sendungsverfolgung
            CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);

        end;
        // XML Port und WEB Service erstellen / Verarbeiten / Etikett drucken
        CreateShipment(TempSalBufferHeader_LTT, TempSalBufferLine_LTT);
        // Tracking ID auf Paket / Beleg schreiben......
        TempSalBufferLine_LTT.Reset();
        if TempSalBufferLine_LTT.FindSet() then
            repeat
                if not FindShippingAgentTrackingNo(ShippingAgentTackingNo_LT,
                                                   TempSalBufferLine_LTT."Response - Tracking-ID",
                                                   TempSalBufferHeader_LTT, TempSalBufferLine_LTT) then
                    InsertShippingAgentTrackingNo(ShippingAgentTackingNo_LT,
                                                  TempSalBufferLine_LTT."Response - Tracking-ID",
                                                  TempSalBufferHeader_LTT, TempSalBufferLine_LTT);
                case true of
                    PackageHeader_LT.Get(TempSalBufferLine_LTT."Package No."):
                        if (TempSalBufferLine_LTT."Response - Tracking-ID" <> '') and (TempSalBufferLine_LTT."Response - Tracking-ID" <> PackageHeader_LT."Tracking ID") then begin
                            if not CreateReturnLabel_P then begin
                                PackageHeader_LT."Tracking ID" := TempSalBufferLine_LTT."Response - Tracking-ID";
                                //PackageHeader_LT."UPS Total Charge" := TempSalBufferLine_LTT."Total Charge";
                                PackageHeader_LT.Modify();
                            end;
                            // hier ggf. im Else-Zweig die Retouren-Trackingnr. auf ein separates Feld schreiben
                            if TempSalBufferLine_LTT."Label Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachLabel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"BET FN Package Header", PackageHeader_LT, CreateReturnLabel_P);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    if CreateReturnLabel_P then
                                        PackageHeader_LT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ReturnLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")))
                                    else
                                        PackageHeader_LT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ShippingLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                            if TempSalBufferLine_LTT."Exp. Doc. Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachExpDoc(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"BET FN Package Header", PackageHeader_LT);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    PackageHeader_LT.AddLink(TempSalBufferLine_LTT."Exp. Doc. Path", StrSubstNo(ExportDocumentLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                        end;
                    WarehouseShipmentHeader_PT."No." = TempSalBufferLine_LTT."Package No.":
                        if (TempSalBufferLine_LTT."Response - Tracking-ID" <> '') and (TempSalBufferLine_LTT."Response - Tracking-ID" <> WarehouseShipmentHeader_PT."BET FN Last Tracking ID") then begin
                            if not CreateReturnLabel_P then begin
                                WarehouseShipmentHeader_PT."BET FN Last Tracking ID" := TempSalBufferLine_LTT."Response - Tracking-ID";
                                WarehouseShipmentHeader_PT.Modify();
                            end;
                            // hier ggf. im Else-Zweig die Retouren-Trackingnr. auf ein separates Feld schreiben
                            if TempSalBufferLine_LTT."Label Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachLabel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"Warehouse Shipment Header", WarehouseShipmentHeader_PT, CreateReturnLabel_P);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    if CreateReturnLabel_P then
                                        WarehouseShipmentHeader_PT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ReturnLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")))
                                    else
                                        WarehouseShipmentHeader_PT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ShippingLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                            if TempSalBufferLine_LTT."Exp. Doc. Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachExpDoc(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"Warehouse Shipment Header", WarehouseShipmentHeader_PT);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    WarehouseShipmentHeader_PT.AddLink(TempSalBufferLine_LTT."Exp. Doc. Path", StrSubstNo(ExportDocumentLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                        end;
                end;
            until TempSalBufferLine_LTT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure CreateShipment_PstWhseShipment(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; PackageNoFilter_P: Text; PrintLabel_P: Boolean)
    var
        CreateReturnLabel_L: Boolean;
    begin
        CreateReturnLabel_L := CreateShipment_PstWhseShipmentLoop(PostedWhseShipmentHeader_PT, PackageNoFilter_P, PrintLabel_P, false);
        if CreateReturnLabel_L then
            CreateShipment_PstWhseShipmentLoop(PostedWhseShipmentHeader_PT, PackageNoFilter_P, PrintLabel_P, true);
    end;

    local procedure CreateShipment_PstWhseShipmentLoop(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; PackageNoFilter_P: Text; PrintLabel_P: Boolean; CreateReturnLabel_P: Boolean) CreateReturnLabel_R: Boolean
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        NextCounter_L: Integer;
        CODAmount_L: Decimal;
        CODText_L: Text[100];
        ShippingLabelLbl: Label '%1 Shipping Label', Comment = '%1';
        WHSShipLbl: Label 'Whse.Ship.: %1', Comment = '%1';
        ExportDocumentLbl: Label '%1 Export Document', Comment = '%1';
        ReturnLabelLbl: Label '%1 Return Label', Comment = '%1';
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial befüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT."Shipping Agent Code", PostedWhseShipmentHeader_PT."Shipping Agent Service Code", PostedWhseShipmentHeader_PT."Shipment Date", PrintLabel_P);
        // Von Adressfelder füllen...
        SetBufferHeaderFromAdressFields(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT."Location Code");
        // An Adressfelder füllen...
        SetBufferHeaderToAdressFields(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT);
        // An Packstation / Postfiliale füllen...
        if not CreateReturnLabel_P then
            SetBufferHeaderDHLReceivingType(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_R := SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_P);
        // für Retourenlabel die Adressen tauschen
        if CreateReturnLabel_P then
            SetBufferHeaderSwitchAdressFields(TempSalBufferHeader_LTT);
        // Nachnahme Felder füllen...
        CODAmount_L := GetCODAmount(PostedWhseShipmentHeader_PT);
        CODText_L := StrSubstNo(WHSShipLbl, PostedWhseShipmentHeader_PT."No.");
        SetBufferHeaderCODFields(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT."BET FN Payment Method Code", CODAmount_L, PostedWhseShipmentHeader_PT."BET FN Currency Code", CODText_L);
        TempSalBufferHeader_LTT."Own Auth. Type" := TempSalBufferHeader_LTT."Own Auth. Type"::Location;
        TempSalBufferHeader_LTT."Own Auth. Code" := PostedWhseShipmentHeader_PT."Location Code";
        TempSalBufferHeader_LTT."Ext. Doc. No." := PostedWhseShipmentHeader_PT."External Document No.";
        TempSalBufferHeader_LTT."Ship. Reference No." := PostedWhseShipmentHeader_PT."No.";
        // Felder für Zollanmeldung
        SetBufferHeaderCustomsValue(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT, PackageNoFilter_P);
        SetBufferHeaderIncoterm(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT."Shipment Method Code");
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);
        // Prüfungen Kopf Buffer......
        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        // Wenn es einen Package No. Filter gibt, dann werden NUR Paketköpfe verwendet. Andernfalls wird geprüft, ob es Pakete gibt und wenn nicht, dann wird NUR EIN Paket auf Basis des WAs erstellt.
        PackageHeaderArchive_LT.Reset();
        PackageHeaderArchive_LT.SetCurrentKey("Shipment No.");
        PackageHeaderArchive_LT.SetRange("Shipment No.", PostedWhseShipmentHeader_PT."Whse. Shipment No.");
        if PackageNoFilter_P <> '' then
            PackageHeaderArchive_LT.SetFilter("No.", PackageNoFilter_P);
        if PackageHeaderArchive_LT.FindSet(false, false) then
            repeat
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    PackageHeaderArchive_LT,
                                    NextCounter_L,
                                    PackageHeaderArchive_LT."No.",
                                    // Paket Nr.
                                    PackageHeaderArchive_LT.Weight,
                                    // Paket Gewicht
                                    //PackageHeaderArchive_LT."No.",     // Referenz Nr.
                                    PostedWhseShipmentHeader_PT."BET FN Source No",
                                    // Referenz Nr.
                                    PostedWhseShipmentHeader_PT."No.",
                                    // Referenz Nr. 2        WA-Nr.
                                    '',
                                    // Paketinhaltstext
                                    '');
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            until PackageHeaderArchive_LT.Next() = 0
        else begin
            SetBufferLineFields(TempSalBufferLine_LTT,
                                TempSalBufferHeader_LTT,
                                PostedWhseShipmentHeader_PT,
                                NextCounter_L,
                                PostedWhseShipmentHeader_PT."No.",
                                // Paket Nr.
                                0,
                                // Paket Gewicht
                                //"No.",                             // Referenz Nr.
                                PostedWhseShipmentHeader_PT."BET FN Source No",
                                // Referenz Nr.
                                '',
                                // Referenz Nr. 2
                                '',
                                // Paketinhaltstext
                                '');
            // Tracking ID --> für Nachdruck oder Sendungsverfolgung
            CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);

        end;
        // XML Port und WEB Service erstellen / Verarbeiten / Etikett drucken
        CreateShipment(TempSalBufferHeader_LTT, TempSalBufferLine_LTT);
        // Tracking ID auf Paket / Beleg schreiben......
        TempSalBufferLine_LTT.Reset();
        if TempSalBufferLine_LTT.FindSet() then
            repeat
                case true of
                    PackageHeaderArchive_LT.Get(TempSalBufferLine_LTT."Package No."):
                        if (TempSalBufferLine_LTT."Response - Tracking-ID" <> '') and (TempSalBufferLine_LTT."Response - Tracking-ID" <> PackageHeaderArchive_LT."Tracking ID") then begin
                            if not CreateReturnLabel_P then begin
                                PackageHeaderArchive_LT.Validate("Tracking ID", TempSalBufferLine_LTT."Response - Tracking-ID");
                                //PackageHeader_LT."UPS Total Charge" := TempSalBufferLine_LTT."Total Charge";
                                PackageHeaderArchive_LT.Modify();
                            end;
                            // hier ggf. im Else-Zweig die Retourentrackingnr. auf ein separates Feld schreiben
                            if TempSalBufferLine_LTT."Label Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachLabel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"BET FN Package Header Archive", PackageHeaderArchive_LT, CreateReturnLabel_P);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    if CreateReturnLabel_P then
                                        PackageHeaderArchive_LT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ReturnLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")))
                                    else
                                        PackageHeaderArchive_LT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ShippingLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                            if TempSalBufferLine_LTT."Exp. Doc. Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachExpDoc(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"BET FN Package Header Archive", PackageHeaderArchive_LT);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    PackageHeaderArchive_LT.AddLink(TempSalBufferLine_LTT."Exp. Doc. Path", StrSubstNo(ExportDocumentLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                        end;
                    PostedWhseShipmentHeader_PT."No." = TempSalBufferLine_LTT."Package No.":
                        if (TempSalBufferLine_LTT."Response - Tracking-ID" <> '') and (TempSalBufferLine_LTT."Response - Tracking-ID" <> PostedWhseShipmentHeader_PT."BET FN Last Tracking ID") then begin
                            if not CreateReturnLabel_P then begin
                                PostedWhseShipmentHeader_PT."BET FN Last Tracking ID" := TempSalBufferLine_LTT."Response - Tracking-ID";
                                PostedWhseShipmentHeader_PT.Modify();
                            end;
                            // hier ggf. im Else-Zweig die Retourentrackingnr. auf ein separates Feld schreiben
                            if TempSalBufferLine_LTT."Label Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachLabel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"Warehouse Shipment Header", PostedWhseShipmentHeader_PT, CreateReturnLabel_P);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    if CreateReturnLabel_P then
                                        PostedWhseShipmentHeader_PT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ReturnLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")))
                                    else
                                        PostedWhseShipmentHeader_PT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ShippingLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                            if TempSalBufferLine_LTT."Exp. Doc. Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachExpDoc(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"Warehouse Shipment Header", PostedWhseShipmentHeader_PT);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    PostedWhseShipmentHeader_PT.AddLink(TempSalBufferLine_LTT."Exp. Doc. Path", StrSubstNo(ExportDocumentLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                        end;
                end;
            until TempSalBufferLine_LTT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure CreateShipment_Package(PackageHeader_PT: Record "BET FN Package Header"; PrintLabel_P: Boolean)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        PackageHeader_PT.TestField("Shipment No.");

        WarehouseShipmentHeader_LT.Get(PackageHeader_PT."Shipment No.");
        // hier ev. auch Pakete für Umlagerungen zulassen
        WarehouseShipmentHeader_LT.TestField("BET FN Destination Type", WarehouseShipmentHeader_LT."BET FN Destination Type"::Customer);
        WarehouseShipmentHeader_LT.TestField("BET FN Destination No");

        CreateShipment_WhseShipment(WarehouseShipmentHeader_LT, PackageHeader_PT."No.", PrintLabel_P);
    end;

    [Scope('OnPrem')]
    procedure CreateShipment_PackagePstShip(PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; PrintLabel_P: Boolean)
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
    begin
        PackageHeaderArchive_PT.TestField("Shipment No.");

        PostedWhseShipmentHeader_LT.Get(PackageHeaderArchive_PT."Posted Ship. No.");
        // hier ev. auch Pakete für Umlagerungen zulassen
        PostedWhseShipmentHeader_LT.TestField("BET FN Destination Type", PostedWhseShipmentHeader_LT."BET FN Destination Type"::Customer);
        PostedWhseShipmentHeader_LT.TestField("BET FN Destination No");

        CreateShipment_PstWhseShipment(PostedWhseShipmentHeader_LT, PackageHeaderArchive_PT."No.", PrintLabel_P);
    end;

    [Scope('OnPrem')]
    procedure CreateShipment_SalesHeader(SalesHeader_PT: Record "Sales Header"; PrintLabel_P: Boolean)
    var
        CreateReturnLabel_L: Boolean;
    begin
        CreateReturnLabel_L := CreateShipment_SalesHeaderLoop(SalesHeader_PT, PrintLabel_P, false);
        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order" then
            CreateReturnLabel_L := false;
        if CreateReturnLabel_L then
            CreateShipment_SalesHeaderLoop(SalesHeader_PT, PrintLabel_P, true);
    end;

    local procedure CreateShipment_SalesHeaderLoop(SalesHeader_PT: Record "Sales Header"; PrintLabel_P: Boolean; CreateReturnLabel_P: Boolean) CreateReturnLabel_R: Boolean
    var
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        ShipToLocation_LT: Record Location;
        NextCounter_L: Integer;
        CODAmount_L: Decimal;
        CODText_L: Text[100];
        ShippingLabelLbl: Label '%1 Shipping Label', Comment = '%1';
        ReceiptNoLbl: Label 'Receipt no.: %1', Comment = '%1';
        ExportDocumentLbl: Label '%1 Export Document', Comment = '%1';
        ReturnLabelLbl: Label '%1 Return Label', Comment = '%1';
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial befüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, SalesHeader_PT."Shipping Agent Code", SalesHeader_PT."Shipping Agent Service Code", SalesHeader_PT."Shipment Date", PrintLabel_P);

        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order" then begin
            // Von Adressfelder füllen...
            SetBufferHeaderFromAdressFields(TempSalBufferHeader_LTT, SalesHeader_PT);
            // Sell-to Felder
            // An Adressfelder füllen...
            if ShipToLocation_LT.Get(SalesHeader_PT."Location Code") then
                SetBufferHeaderToAdressFields(TempSalBufferHeader_LTT, ShipToLocation_LT)
            // Lief.-an Lagerort
            else
                SetBufferHeaderToAdressFields(TempSalBufferHeader_LTT, '');
            // Firmendaten
            TempSalBufferHeader_LTT.Pickup := true;
            // Abholauftrag
            TempSalBufferHeader_LTT."Pickup Date" := SalesHeader_PT."Shipment Date";
            // Abholdatum
            if TempSalBufferHeader_LTT."Pickup Date" = 0D then
                TempSalBufferHeader_LTT."Pickup Date" := WorkDate();
        end else begin
            // Von Adressfelder füllen...
            SetBufferHeaderFromAdressFields(TempSalBufferHeader_LTT, '');
            // hier ggf. Lagerort angeben bei '' Firmendaten
            // An Adressfelder füllen...
            SetBufferHeaderToAdressFields(TempSalBufferHeader_LTT, SalesHeader_PT);
            // Ship-to Felder
        end;
        // An Packstation / Postfiliale füllen...
        SetBufferHeaderDHLReceivingType(TempSalBufferHeader_LTT, SalesHeader_PT);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_R := SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_P);

        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::"Return Order" then
            // für Retourenlabel die Adressen tauschen
            if CreateReturnLabel_P then
                SetBufferHeaderSwitchAdressFields(TempSalBufferHeader_LTT);

        TempSalBufferHeader_LTT."Ext. Doc. No." := SalesHeader_PT."External Document No.";
        // Nachnahme Felder füllen...
        CODAmount_L := GetCODAmount(SalesHeader_PT);
        CODText_L := StrSubstNo(ReceiptNoLbl, SalesHeader_PT."No.");
        SetBufferHeaderCODFields(TempSalBufferHeader_LTT, SalesHeader_PT."Payment Method Code", CODAmount_L, SalesHeader_PT."Currency Code", CODText_L);
        // Felder für Zollanmeldung
        SetBufferHeaderCustomsValue(TempSalBufferHeader_LTT, SalesHeader_PT, '');
        SetBufferHeaderIncoterm(TempSalBufferHeader_LTT, SalesHeader_PT."Shipment Method Code");
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);
        // Prüfungen Kopf Buffer......
        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        SetBufferLineFields(TempSalBufferLine_LTT,
                            TempSalBufferHeader_LTT,
                            SalesHeader_PT,
                            NextCounter_L,
                            SalesHeader_PT."No.",
                            // Paket Nr.
                            0,
                            // Paket Gewicht
                            SalesHeader_PT."No.",
                            // Referenz Nr.
                            '',
                            // Referenz Nr. 2
                            '',
                            // Paketinhaltstext
                            '');
        // Tracking ID --> für Nachdruck oder Sendungsverfolgung
        CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
        // XML Port und WEB Service erstellen / Verarbeiten / Etikett drucken
        CreateShipment(TempSalBufferHeader_LTT, TempSalBufferLine_LTT);
        // Tracking ID auf Paket / Beleg schreiben......
        TempSalBufferLine_LTT.Reset();
        if TempSalBufferLine_LTT.FindSet() then
            repeat
                case true of
                    SalesHeader_PT."No." = TempSalBufferLine_LTT."Package No.":
                        if (TempSalBufferLine_LTT."Response - Tracking-ID" <> '') and (TempSalBufferLine_LTT."Response - Tracking-ID" <> SalesHeader_PT."BET FN Last Tracking ID") then begin
                            if not CreateReturnLabel_P then begin
                                SalesHeader_PT."BET FN Last Tracking ID" := TempSalBufferLine_LTT."Response - Tracking-ID";
                                SalesHeader_PT.Modify();
                            end;
                            // hier ggf. im Else-Zweig die Retourentrackingnr. auf ein separates Feld schreiben
                            if TempSalBufferLine_LTT."Label Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachLabel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"Warehouse Shipment Header", SalesHeader_PT, CreateReturnLabel_P);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    if CreateReturnLabel_P then
                                        SalesHeader_PT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ReturnLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")))
                                    else
                                        SalesHeader_PT.AddLink(TempSalBufferLine_LTT."Label Path", StrSubstNo(ShippingLabelLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                            if TempSalBufferLine_LTT."Exp. Doc. Path" <> '' then begin
                                ShipAgLabelSetup_LT.Get();
                                if ShipAgLabelSetup_LT."Create FN Document" then
                                    CreateFashionAttachExpDoc(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, Database::"Warehouse Shipment Header", SalesHeader_PT);
                                if ShipAgLabelSetup_LT."Create Link" then
                                    SalesHeader_PT.AddLink(TempSalBufferLine_LTT."Exp. Doc. Path", StrSubstNo(ExportDocumentLbl, Format(TempSalBufferHeader_LTT."Interface Type")));
                            end;
                        end;
                end;
            until TempSalBufferLine_LTT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure GetLabel(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    var
        ShipAgLabelDHLI_LC: Codeunit "BET FN Shpg Agt Lbl DHL Intshp";
        ShipAgLabelDHLV_LC: Codeunit "BET FN Shpg Agt Lbl DHL Ship";
        ShipAgLabelDHLE_LC: Codeunit "BET FN Shpg Agt Lbl DHL Exps";
        ShipAgLabelUPS_LC: Codeunit "BET FN Shpg Agt Lbl UPS";
        ShipAgLabelPCH_LC: Codeunit "BET FN Shpg Agt Lbl PCH";
        UnknownInterfaceTypeErr: Label 'Unknown interface type %1', Comment = '%1';
        ErrorInInterfaceErr: Label 'Error in interface %1\%2', Comment = '%1 %2';
    begin
        SalBufferHeader_PTT.Reset();
        SalBufferHeader_PTT.FindSet();
        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."Interface Type");
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::"DHL Intraship":
                begin
                    ShipAgLabelDHLI_LC.SetMode_GetLabelDD(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLI_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLI_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::"DHL Shipping":
                begin
                    ShipAgLabelDHLV_LC.SetMode_GetLabel(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLV_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLV_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // beterna bsf 02.10.2018...
            SalBufferHeader_PTT."Interface Type"::"DHL Express":
                begin
                    ShipAgLabelDHLE_LC.SetMode_RateRequest(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLE_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLE_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // ...beterna bsf 02.10.2018
            // beterna YB 31.08.17 ...
            SalBufferHeader_PTT."Interface Type"::"Swiss Post":
                begin
                    ShipAgLabelPCH_LC.SetMode_GenerateLabel(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelPCH_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelPCH_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // ... beterna YB 31.08.17
            SalBufferHeader_PTT."Interface Type"::"DPD Cloud":
                Error('Schnittstelle %1 nicht eingebaut', SalBufferHeader_PTT."Interface Type");
            SalBufferHeader_PTT."Interface Type"::"DPD Core":
                Error('Schnittstelle %1 nicht eingebaut', SalBufferHeader_PTT."Interface Type");
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    ShipAgLabelUPS_LC.SetMode_LBRecovery(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelUPS_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelUPS_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::GLS:
                Error('Schnittstelle %1 nicht eingebaut', SalBufferHeader_PTT."Interface Type");
            else
                Error(UnknownInterfaceTypeErr, SalBufferHeader_PTT."Interface Type");
        end;

    end;

    [Scope('OnPrem')]
    procedure GetLabel_Package(PackageHeader_PT: Record "BET FN Package Header"; PrintLabel_P: Boolean)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        InterfaceType_L: Option " ","DHL Intraship","DPD Cloud",UPS,GLS,"Core DPD","DHL Versenden","Post CH","DHL Express";
    begin
        PackageHeader_PT.GetShippingAgentPackageType(PackageHeader_PT, InterfaceType_L);
        case true of
            InterfaceType_L = InterfaceType_L::" ":
                PackageHeader_PT.PrintDefaultLabel(PackageHeader_PT, true);
            else begin
                    PackageHeader_PT.TestField("Shipment No.");
                    PackageHeader_PT.TestField("Tracking ID");

                    WarehouseShipmentHeader_LT.Get(PackageHeader_PT."Shipment No.");
                    WarehouseShipmentHeader_LT.TestField("BET FN Destination Type", WarehouseShipmentHeader_LT."BET FN Destination Type"::Customer);
                    WarehouseShipmentHeader_LT.TestField("BET FN Destination No");

                    GetLabel_WhseShipment(WarehouseShipmentHeader_LT, PackageHeader_PT."No.", PrintLabel_P);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLabel_PackageArchive(PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; PrintLabel_P: Boolean)
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        InterfaceType_L: Enum "BET FN Shipping Agent";
    begin
        // beterna LF JU 04.04.18 #167
        GetShippingAgentPackageType(PackageHeaderArchive_PT, InterfaceType_L);
        case true of
            InterfaceType_L = InterfaceType_L::Default:
                PackageHeaderArchivePrintDefaultLabel(PackageHeaderArchive_PT, true);
            else begin
                    PackageHeaderArchive_PT.TestField("Shipment No.");
                    PackageHeaderArchive_PT.TestField("Tracking ID");

                    PostedWhseShipmentHeader_LT.Reset();
                    PostedWhseShipmentHeader_LT.SetRange("Whse. Shipment No.", PackageHeaderArchive_PT."Shipment No.");
                    PostedWhseShipmentHeader_LT.FindFirst();
                    PostedWhseShipmentHeader_LT.TestField("BET FN Destination Type", PostedWhseShipmentHeader_LT."BET FN Destination Type"::Customer);
                    PostedWhseShipmentHeader_LT.TestField("BET FN Destination No");

                    GetLabel_PstdWhseShipment(PostedWhseShipmentHeader_LT, PackageHeaderArchive_PT."No.", PrintLabel_P);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLabel_WhseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; PackageNoFilter_P: Text; PrintLabel_P: Boolean)
    var
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        PackageHeader_LT: Record "BET FN Package Header";
        NextCounter_L: Integer;
        CreateReturnLabel_L: Boolean;
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial bewfüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT."Shipping Agent Code", WarehouseShipmentHeader_PT."Shipping Agent Service Code", WarehouseShipmentHeader_PT."Shipment Date", PrintLabel_P);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_L := false;
        SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_L);

        TempSalBufferHeader_LTT."Ext. Doc. No." := WarehouseShipmentHeader_PT."External Document No.";
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);

        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        // Wenn es einen Package No. Filter gibt, dann werden NUR Paketköpfe verwendet. Andernfalls wird geprüft, ob es Pakete gibt und wenn nicht, dann wird NUR EIN Paket auf Basis des WAs erstellt.
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
        PackageHeader_LT.SetFilter("Tracking ID", '<>%1', '');
        if PackageHeader_LT.FindSet(false, false) then
            repeat
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    PackageHeader_LT,
                                    NextCounter_L,
                                    PackageHeader_LT."No.",
                                    // Paket Nr.
                                    PackageHeader_LT.Weight,
                                    // Paket Gewicht
                                    PackageHeader_LT."No.",
                                    // Referenz Nr.
                                    WarehouseShipmentHeader_PT."No.",
                                    // Referenz Nr. 2
                                    '',
                                    // Paketinhaltstext
                                    PackageHeader_LT."Tracking ID");
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            until PackageHeader_LT.Next() = 0
        else
            if WarehouseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    WarehouseShipmentHeader_PT,
                                    NextCounter_L,
                                    WarehouseShipmentHeader_PT."No.",
                                    // Paket Nr.
                                    0,
                                    // Paket Gewicht
                                    WarehouseShipmentHeader_PT."No.",
                                    // Referenz Nr.
                                    WarehouseShipmentHeader_PT."No.",
                                    // Referenz Nr. 2
                                    '',
                                    // Paketinhaltstext
                                    WarehouseShipmentHeader_PT."BET FN Last Tracking ID");
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            end;
        // Label nochmals abrufen und ggf. drucken.....
        if not TempSalBufferLine_LTT.IsEmpty() then
            GetLabel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT);

    end;

    [Scope('OnPrem')]
    procedure GetLabel_PstdWhseShipment(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; PackageNoFilter_P: Text; PrintLabel_P: Boolean)
    var
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        NextCounter_L: Integer;
        CreateReturnLabel_L: Boolean;
    begin
        // beterna LF JU 04.04.18 #167
        // Kopf Buffer füllen..............................................
        // Buffer initial bewfüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, PostedWhseShipmentHeader_PT."Shipping Agent Code", PostedWhseShipmentHeader_PT."Shipping Agent Service Code", PostedWhseShipmentHeader_PT."Shipment Date", PrintLabel_P);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_L := false;
        SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_L);

        TempSalBufferHeader_LTT."Ext. Doc. No." := PostedWhseShipmentHeader_PT."External Document No.";
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);

        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        // Wenn es einen Package No. Filter gibt, dann werden NUR Paketköpfe verwendet. Andernfalls wird geprüft, ob es Pakete gibt und wenn nicht, dann wird NUR EIN Paket auf Basis des WAs erstellt.
        PackageHeaderArchive_LT.Reset();
        PackageHeaderArchive_LT.SetCurrentKey("Shipment No.");
        PackageHeaderArchive_LT.SetRange("Shipment No.", PostedWhseShipmentHeader_PT."Whse. Shipment No.");
        PackageHeaderArchive_LT.SetFilter("No.", PackageNoFilter_P);
        PackageHeaderArchive_LT.SetFilter("Tracking ID", '<>%1', '');
        if PackageHeaderArchive_LT.FindSet(false, false) then
            repeat
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    PackageHeaderArchive_LT,
                                    NextCounter_L,
                                    PackageHeaderArchive_LT."No.",
                                    // Paket Nr.
                                    PackageHeaderArchive_LT.Weight,
                                    // Paket Gewicht
                                    PackageHeaderArchive_LT."No.",
                                    // Referenz Nr.
                                    PostedWhseShipmentHeader_PT."No.",
                                    // Referenz Nr. 2
                                    '',
                                    // Paketinhaltstext
                                    PackageHeaderArchive_LT."Tracking ID");
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            until PackageHeaderArchive_LT.Next() = 0
        else
            if PostedWhseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    PostedWhseShipmentHeader_PT,
                                    NextCounter_L,
                                    PostedWhseShipmentHeader_PT."No.",
                                    // Paket Nr.
                                    0,
                                    // Paket Gewicht
                                    //"No.",                             // Referenz Nr.
                                    PostedWhseShipmentHeader_PT."BET FN Source No",
                                    // Referenz Nr.
                                    PostedWhseShipmentHeader_PT."No.",
                                    // Referenz Nr. 2
                                    '',
                                    // Paketinhaltstext
                                    PostedWhseShipmentHeader_PT."BET FN Last Tracking ID");
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            end;
        // Label nochmals abrufen und ggf. drucken.....
        if not TempSalBufferLine_LTT.IsEmpty() then
            GetLabel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT);

    end;

    [Scope('OnPrem')]
    procedure GetLabel_SalesHeader(SalesHeader_PT: Record "Sales Header"; PrintLabel_P: Boolean)
    begin
        Error('Funktion muss zunächst realisiert werden.');
    end;

    [Scope('OnPrem')]
    procedure DeleteShipment(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    var
        ShipAgLabelDHLI_LC: Codeunit "BET FN Shpg Agt Lbl DHL Intshp";
        ShipAgLabelDHLV_LC: Codeunit "BET FN Shpg Agt Lbl DHL Ship";
        ShipAgLabelDHLE_LC: Codeunit "BET FN Shpg Agt Lbl DHL Exps";
        ShipAgLabelUPS_LC: Codeunit "BET FN Shpg Agt Lbl UPS";
        UnknownInterfaceTypeErr: Label 'Unknown interface type %1', Comment = '%1';
        ErrorInInterfaceErr: Label 'Error in interface %1\%2', Comment = '%1 %2';
        CancellationOfDpdParcelLabelNotNecessaryErr: Label 'The cancellation of a DPD parcel label is not necessary.\If you do not need a label wrongly created, you can destroy this easy.';
    begin
        SalBufferHeader_PTT.Reset();
        SalBufferHeader_PTT.FindSet();
        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."Interface Type");
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::"DHL Intraship":
                begin
                    ShipAgLabelDHLI_LC.SetMode_DeleteShipmentDD(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLI_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLI_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::"DHL Shipping":
                begin
                    ShipAgLabelDHLV_LC.SetMode_DeleteShipmentOrder(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLV_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLV_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // beterna bsf 02.10.2018...
            SalBufferHeader_PTT."Interface Type"::"DHL Express":
                begin
                    ShipAgLabelDHLE_LC.SetMode_ShipmentDeleteRequest(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLE_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLE_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            // ...beterna bsf 02.10.2018
            SalBufferHeader_PTT."Interface Type"::"DPD Cloud":
                // Die Stornierung eines Paketscheins ist nicht nötig. Dieser wird dem Versender niemals in Rechnung gestellt,
                // solange der DPD Zusteller den Paketschein nicht einscannt.
                // Wenn Sie einen fälschlicherweise erstellten Paketschein nicht benötigen, können Sie diesen einfach
                // vernichten. Es folgen keine Konsequenzen, außer dass eine Paketscheinnummer aus dem von DPD dem
                // Versender zugeteilten Paketscheinnummernkreis umsonst verbraucht wurde.
                Error(CancellationOfDpdParcelLabelNotNecessaryErr);
            SalBufferHeader_PTT."Interface Type"::"DPD Core":
                // Die Stornierung eines Paketscheins ist nicht nötig. Dieser wird dem Versender niemals in Rechnung gestellt,
                // solange der DPD Zusteller den Paketschein nicht einscannt.
                // Wenn Sie einen fälschlicherweise erstellten Paketschein nicht benötigen, können Sie diesen einfach
                // vernichten. Es folgen keine Konsequenzen, außer dass eine Paketscheinnummer aus dem von DPD dem
                // Versender zugeteilten Paketscheinnummernkreis umsonst verbraucht wurde.
                Error(CancellationOfDpdParcelLabelNotNecessaryErr);
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    ShipAgLabelUPS_LC.SetMode_Void(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelUPS_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelUPS_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::GLS:
                Error('Schnittstelle %1 nicht eingebaut', SalBufferHeader_PTT."Interface Type");
            SalBufferHeader_PTT."Interface Type"::"Swiss Post":
                Error('Schnittstelle %1 nicht eingebaut', SalBufferHeader_PTT."Interface Type");
            // beterna YB 01.09.17
            else
                Error(UnknownInterfaceTypeErr, SalBufferHeader_PTT."Interface Type");
        end;

    end;

    [Scope('OnPrem')]
    procedure DeleteShipment_WhseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; PackageNoFilter_P: Text)
    var
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        PackageHeader_LT: Record "BET FN Package Header";
        NextCounter_L: Integer;
        CreateReturnLabel_L: Boolean;
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial bewfüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, WarehouseShipmentHeader_PT."Shipping Agent Code", WarehouseShipmentHeader_PT."Shipping Agent Service Code", WarehouseShipmentHeader_PT."Shipment Date", false);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_L := false;
        SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_L);

        TempSalBufferHeader_LTT."Ext. Doc. No." := WarehouseShipmentHeader_PT."External Document No.";
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);

        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        // Wenn es einen Package No. Filter gibt, dann werden NUR Paketköpfe verwendet. Andernfalls wird geprüft, ob es Pakete gibt und wenn nicht, dann wird NUR EIN Paket auf Basis des WAs erstellt.
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
        PackageHeader_LT.SetFilter("Tracking ID", '<>%1', '');
        if PackageHeader_LT.FindSet(false, false) then
            repeat
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    PackageHeader_LT,
                                    NextCounter_L,
                                    PackageHeader_LT."No.",
                                    // Paket Nr.
                                    PackageHeader_LT.Weight,
                                    // Paket Gewicht
                                    PackageHeader_LT."No.",
                                    // Refferenz Nr.
                                    WarehouseShipmentHeader_PT."No.",
                                    // Refferenz Nr. 2
                                    '',
                                    // Paketinhaltstext
                                    PackageHeader_LT."Tracking ID");
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            until PackageHeader_LT.Next() = 0
        else
            if WarehouseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                SetBufferLineFields(TempSalBufferLine_LTT,
                                    TempSalBufferHeader_LTT,
                                    WarehouseShipmentHeader_PT,
                                    NextCounter_L,
                                    WarehouseShipmentHeader_PT."No.",
                                    // Paket Nr.
                                    0,
                                    // Paket Gewicht
                                    WarehouseShipmentHeader_PT."No.",
                                    // Refferenz Nr.
                                    WarehouseShipmentHeader_PT."No.",
                                    // Refferenz Nr. 2
                                    '',
                                    // Paketinhaltstext
                                    WarehouseShipmentHeader_PT."BET FN Last Tracking ID");
                // Tracking ID --> für Nachdruck oder Sendungsverfolgung
                CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
            end;
        // Label nochmals abrufen und ggf. drucken.....
        if not TempSalBufferLine_LTT.IsEmpty() then
            DeleteShipment(TempSalBufferHeader_LTT, TempSalBufferLine_LTT);

    end;

    [Scope('OnPrem')]
    procedure DeleteShipment_Package(PackageHeader_PT: Record "BET FN Package Header")
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        InterfaceType_L: Option " ","DHL Intraship","DPD Cloud",UPS,GLS,"Core DPD","DHL Versenden","Post CH","DHL Express";
    begin
        PackageHeader_PT.GetShippingAgentPackageType(PackageHeader_PT, InterfaceType_L);
        case true of
            InterfaceType_L = InterfaceType_L::" ":
                exit;
            else begin
                    PackageHeader_PT.TestField("Shipment No.");
                    PackageHeader_PT.TestField("Tracking ID");

                    WarehouseShipmentHeader_LT.Get(PackageHeader_PT."Shipment No.");
                    WarehouseShipmentHeader_LT.TestField("BET FN Destination Type", WarehouseShipmentHeader_LT."BET FN Destination Type"::Customer);
                    WarehouseShipmentHeader_LT.TestField("BET FN Destination No");

                    DeleteShipment_WhseShipment(WarehouseShipmentHeader_LT, PackageHeader_PT."No.");
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteShipment_SalesHeader(SalesHeader_PT: Record "Sales Header")
    begin
        Error('Funktion muss zunächst realisiert werden.');
    end;

    [Scope('OnPrem')]
    procedure TrackParcel(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary; var SalTracking_PTT: Record "BET FN Shipping Agt Trkg Buf" temporary)
    var
        ShipAgLabelDHLV_LC: Codeunit "BET FN Shpg Agt Lbl DHL Ship";
        ShipAgLabelDHLE_LC: Codeunit "BET FN Shpg Agt Lbl DHL Exps";
        ShipAgLabelUPS_LC: Codeunit "BET FN Shpg Agt Lbl UPS";
        ShipAgLabelDPDCloud_LC: Codeunit "BET FN Shpg Agt Lbl DPD Cloud";
        ShipAgLabelDPDCore_LC: Codeunit "BET FN Shpg Agt Lbl DPD Core";
        UnknownInterfaceTypeErr: Label 'Unknown interface type %1', Comment = '%1';
        ErrorInInterfaceErr: Label 'Error in interface %1:\\%2', Comment = '%1 %2';
        ParcelTrackingNotAvailableForInterfaceErr: Label 'Sendungsverfolgung ist nicht für Schnittstelle %1 eingebaut.', Comment = '%1';
    begin
        SalBufferHeader_PTT.Reset();
        SalBufferHeader_PTT.FindSet();
        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."Interface Type");
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::"DHL Intraship":
                Error(ParcelTrackingNotAvailableForInterfaceErr, SalBufferHeader_PTT."Interface Type");
            SalBufferHeader_PTT."Interface Type"::"DHL Shipping":
                begin
                    ShipAgLabelDHLV_LC.SetMode_Sendungsverfolgung(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLV_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLV_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                    ShipAgLabelDHLV_LC.GetResponseTrackingBuffer(SalTracking_PTT);
                end;
            // beterna bsf 02.10.2018...
            SalBufferHeader_PTT."Interface Type"::"DHL Express":
                begin
                    ShipAgLabelDHLE_LC.SetMode_TrackingRequest(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDHLE_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDHLE_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                    ShipAgLabelDHLE_LC.GetResponseTrackingBuffer(SalTracking_PTT);
                end;
            // ...beterna bsf 02.10.2018
            SalBufferHeader_PTT."Interface Type"::"DPD Cloud":
                begin
                    ShipAgLabelDPDCloud_LC.SetMode_getOrderStatus(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDPDCloud_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDPDCloud_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                    ShipAgLabelDPDCloud_LC.GetResponseTrackingBuffer(SalTracking_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::"DPD Core":
                begin
                    ShipAgLabelDPDCore_LC.SetMode_getTrackingData(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelDPDCore_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelDPDCore_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                    ShipAgLabelDPDCore_LC.GetResponseTrackingBuffer(SalTracking_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    ShipAgLabelUPS_LC.SetMode_Track(SalBufferHeader_PTT, SalBufferLine_PTT);
                    if not ShipAgLabelUPS_LC.Run() then
                        Error(ErrorInInterfaceErr, SalBufferHeader_PTT."Interface Type", GetLastErrorText());
                    ShipAgLabelUPS_LC.GetResponseLabelBuffer(SalBufferHeader_PTT, SalBufferLine_PTT);
                    ShipAgLabelUPS_LC.GetResponseTrackingBuffer(SalTracking_PTT);
                end;
            SalBufferHeader_PTT."Interface Type"::GLS:
                Error(ParcelTrackingNotAvailableForInterfaceErr, SalBufferHeader_PTT."Interface Type");
            SalBufferHeader_PTT."Interface Type"::"Swiss Post":
                Error(ParcelTrackingNotAvailableForInterfaceErr, SalBufferHeader_PTT."Interface Type");
            else
                Error(UnknownInterfaceTypeErr, SalBufferHeader_PTT."Interface Type");
        end;

    end;

    [Scope('OnPrem')]
    procedure TrackParcel_Package(PackageHeader_PT: Record "BET FN Package Header")
    var
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        TempSalTracking_LTT: Record "BET FN Shipping Agt Trkg Buf" temporary;
        ShippingAgentTackingNo_LT: Record "BET FN Shipping Agent Trkg No";
        ShippingAgentTackingEvent_LT: Record "BET FN Shipping Agent Trkg Evt";
        NextCounter_L: Integer;
        CreateReturnLabel_L: Boolean;
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial befüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, PackageHeader_PT."Shipping Agent Code", PackageHeader_PT."Shipping Agent Service Code", PackageHeader_PT."Shipment Date", false);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_L := false;
        SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_L);
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);
        // Prüfungen Kopf Buffer......
        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        SetBufferLineFields(TempSalBufferLine_LTT,
                            TempSalBufferHeader_LTT,
                            PackageHeader_PT,
                            NextCounter_L,
                            PackageHeader_PT."No.",
                            // Paket Nr.
                            PackageHeader_PT.Weight,
                            // Paket Gewicht
                            PackageHeader_PT."No.",
                            // Referenz Nr.
                            '',
                            // Referenz Nr. 2
                            '',
                            // Paketinhaltstext
                            PackageHeader_PT."Tracking ID");
        // Tracking ID --> für Nachdruck oder Sendungsverfolgung
        CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
        // XML erstellen und WEB Service abrufen
        TrackParcel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, TempSalTracking_LTT);
        // Versand-Paketstatus speichern
        TempSalBufferHeader_LTT.Reset();
        if TempSalBufferHeader_LTT.FindFirst() then
            repeat
                TempSalBufferLine_LTT.Reset();
                TempSalBufferLine_LTT.SetRange("Entry No.", TempSalBufferHeader_LTT."Entry No.");
                if TempSalBufferLine_LTT.FindFirst() then
                    repeat
                        if not FindShippingAgentTrackingNo(ShippingAgentTackingNo_LT,
                                                           TempSalBufferLine_LTT."Response - Tracking-ID",
                                                           TempSalBufferHeader_LTT, TempSalBufferLine_LTT) then
                            InsertShippingAgentTrackingNo(ShippingAgentTackingNo_LT,
                                                          TempSalBufferLine_LTT."Response - Tracking-ID",
                                                          TempSalBufferHeader_LTT, TempSalBufferLine_LTT);

                        TempSalTracking_LTT.Reset();
                        TempSalTracking_LTT.SetRange("Entry No.", TempSalBufferLine_LTT."Entry No.");
                        TempSalTracking_LTT.SetRange("Label Line No.", TempSalBufferLine_LTT."Line No.");
                        if TempSalTracking_LTT.FindSet() then begin
                            ShippingAgentTackingEvent_LT.Reset();
                            ShippingAgentTackingEvent_LT.SetRange("Entry No.", ShippingAgentTackingNo_LT."Entry No.");
                            if not ShippingAgentTackingEvent_LT.IsEmpty() then
                                ShippingAgentTackingEvent_LT.DeleteAll();
                            repeat
                                InsertShippingAgentTackingEvent(ShippingAgentTackingNo_LT."Entry No.", ShippingAgentTackingEvent_LT, TempSalTracking_LTT);
                            until TempSalTracking_LTT.Next() = 0;
                            ShippingAgentTackingSetRecentEvent(ShippingAgentTackingNo_LT, ShippingAgentTackingEvent_LT);
                        end;
                    until TempSalBufferLine_LTT.Next() = 0;
                ShippingAgentTackingNoSetDelivered(ShippingAgentTackingNo_LT);
                ShippingAgentTackingNo_LT.Modify();
            until TempSalBufferHeader_LTT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure TrackParcel_PackageArchive(PackageHeaderArchive_PT: Record "BET FN Package Header Archive")
    var
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        TempSalTracking_LTT: Record "BET FN Shipping Agt Trkg Buf" temporary;
        ShippingAgentTackingNo_LT: Record "BET FN Shipping Agent Trkg No";
        ShippingAgentTackingEvent_LT: Record "BET FN Shipping Agent Trkg Evt";
        NextCounter_L: Integer;
        CreateReturnLabel_L: Boolean;
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial befüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, PackageHeaderArchive_PT."Shipping Agent Code", PackageHeaderArchive_PT."Shipping Agent Service Code", PackageHeaderArchive_PT."Shipment Date", false);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_L := false;
        SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_L);
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);
        // Prüfungen Kopf Buffer......
        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        SetBufferLineFields(TempSalBufferLine_LTT,
                            TempSalBufferHeader_LTT,
                            PackageHeaderArchive_PT,
                            NextCounter_L,
                            PackageHeaderArchive_PT."No.",
                            // Paket Nr.
                            PackageHeaderArchive_PT.Weight,
                            // Paket Gewicht
                            PackageHeaderArchive_PT."No.",
                            // Referenz Nr.
                            '',
                            // Referenz Nr. 2
                            '',
                            // Paketinhaltstext
                            PackageHeaderArchive_PT."Tracking ID");
        // Tracking ID --> für Nachdruck oder Sendungsverfolgung
        CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
        // XML erstellen und WEB Service abrufen
        TrackParcel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, TempSalTracking_LTT);
        // Versand-Paketstatus speichern
        TempSalBufferHeader_LTT.Reset();
        if TempSalBufferHeader_LTT.FindFirst() then
            repeat
                TempSalBufferLine_LTT.Reset();
                TempSalBufferLine_LTT.SetRange("Entry No.", TempSalBufferHeader_LTT."Entry No.");
                if TempSalBufferLine_LTT.FindFirst() then
                    repeat
                        if not FindShippingAgentTrackingNo(ShippingAgentTackingNo_LT,
                                                           TempSalBufferLine_LTT."Response - Tracking-ID",
                                                           TempSalBufferHeader_LTT, TempSalBufferLine_LTT) then
                            InsertShippingAgentTrackingNo(ShippingAgentTackingNo_LT,
                                                          TempSalBufferLine_LTT."Response - Tracking-ID",
                                                          TempSalBufferHeader_LTT, TempSalBufferLine_LTT);

                        TempSalTracking_LTT.Reset();
                        TempSalTracking_LTT.SetRange("Entry No.", TempSalBufferLine_LTT."Entry No.");
                        TempSalTracking_LTT.SetRange("Label Line No.", TempSalBufferLine_LTT."Line No.");
                        if TempSalTracking_LTT.FindSet() then begin
                            ShippingAgentTackingEvent_LT.Reset();
                            ShippingAgentTackingEvent_LT.SetRange("Entry No.", ShippingAgentTackingNo_LT."Entry No.");
                            if not ShippingAgentTackingEvent_LT.IsEmpty() then
                                ShippingAgentTackingEvent_LT.DeleteAll();
                            repeat
                                InsertShippingAgentTackingEvent(ShippingAgentTackingNo_LT."Entry No.", ShippingAgentTackingEvent_LT, TempSalTracking_LTT);
                            until TempSalTracking_LTT.Next() = 0;
                            ShippingAgentTackingSetRecentEvent(ShippingAgentTackingNo_LT, ShippingAgentTackingEvent_LT);
                        end;
                    until TempSalBufferLine_LTT.Next() = 0;
                ShippingAgentTackingNoSetDelivered(ShippingAgentTackingNo_LT);
                ShippingAgentTackingNo_LT.Modify();
            until TempSalBufferHeader_LTT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure TrackParcel_TrackingNo(ShippingAgentTackingNo_PT: Record "BET FN Shipping Agent Trkg No")
    var
        TempSalBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        TempSalTracking_LTT: Record "BET FN Shipping Agt Trkg Buf" temporary;
        ShippingAgentTackingEvent_LT: Record "BET FN Shipping Agent Trkg Evt";
        NextCounter_L: Integer;
        CreateReturnLabel_L: Boolean;
    begin
        // Kopf Buffer füllen..............................................
        // Buffer initial befüllen...
        InitBufferHeader(TempSalBufferHeader_LTT, ShippingAgentTackingNo_PT."Shipping Agent Code", ShippingAgentTackingNo_PT."Shipping Agent Service Code", ShippingAgentTackingNo_PT."Shipment Date", false);
        // Steuernde Felder aus der Zustellertransportart & Transportartoptionen füllen...
        CreateReturnLabel_L := false;
        SetBufferHeaderShippingAgentServiceFields(TempSalBufferHeader_LTT, CreateReturnLabel_L);
        // Buffer in Tabelle speichern....
        InsertBufferHeader(TempSalBufferHeader_LTT);
        // Prüfungen Kopf Buffer......
        CheckBufferHeader(TempSalBufferHeader_LTT, true);
        // Zeilen Buffer füllen..............................................
        SetBufferLineFields(TempSalBufferLine_LTT,
                            TempSalBufferHeader_LTT,
                            '',
                            // SourceDoc_PV
                            NextCounter_L,
                            ShippingAgentTackingNo_PT."Source No.",
                            // Paket Nr.
                            0,
                            // Paket Gewicht
                            ShippingAgentTackingNo_PT."Source No.",
                            // Referenz Nr.
                            '',
                            // Referenz Nr. 2
                            '',
                            // Paketinhaltstext
                            ShippingAgentTackingNo_PT."Tracking-ID");
        // Tracking ID --> für Nachdruck oder Sendungsverfolgung
        TempSalBufferLine_LTT."Source Document" := ShippingAgentTackingNo_PT."Source Document";
        TempSalBufferLine_LTT."Source No." := ShippingAgentTackingNo_PT."Source No.";
        TempSalBufferLine_LTT."Request - Shipment Number" := ShippingAgentTackingNo_PT."Shipment Number";

        CheckBufferLine(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, true);
        // XML erstellen und WEB Service abrufen
        TrackParcel(TempSalBufferHeader_LTT, TempSalBufferLine_LTT, TempSalTracking_LTT);
        // Versand-Paketstatus speichern
        TempSalBufferHeader_LTT.Reset();
        if TempSalBufferHeader_LTT.FindFirst() then
            repeat
                TempSalBufferLine_LTT.Reset();
                TempSalBufferLine_LTT.SetRange("Entry No.", TempSalBufferHeader_LTT."Entry No.");
                if TempSalBufferLine_LTT.FindFirst() then
                    repeat
                        TempSalTracking_LTT.Reset();
                        TempSalTracking_LTT.SetRange("Entry No.", TempSalBufferLine_LTT."Entry No.");
                        TempSalTracking_LTT.SetRange("Label Line No.", TempSalBufferLine_LTT."Line No.");
                        if TempSalTracking_LTT.FindSet() then begin
                            ShippingAgentTackingEvent_LT.Reset();
                            ShippingAgentTackingEvent_LT.SetRange("Entry No.", ShippingAgentTackingNo_PT."Entry No.");
                            if not ShippingAgentTackingEvent_LT.IsEmpty() then
                                ShippingAgentTackingEvent_LT.DeleteAll();
                            repeat
                                InsertShippingAgentTackingEvent(ShippingAgentTackingNo_PT."Entry No.", ShippingAgentTackingEvent_LT, TempSalTracking_LTT);
                            until TempSalTracking_LTT.Next() = 0;
                            ShippingAgentTackingSetRecentEvent(ShippingAgentTackingNo_PT, ShippingAgentTackingEvent_LT);
                        end;
                    until TempSalBufferLine_LTT.Next() = 0;
                ShippingAgentTackingNoSetDelivered(ShippingAgentTackingNo_PT);
                ShippingAgentTackingNo_PT.Modify();
            until TempSalBufferHeader_LTT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure GetLabelFromExternalDocuments_WhseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; PackageNoFilter_P: Text)
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        PackageHeader_LT: Record "BET FN Package Header";
        FashionDocument_LT: Record "BET FN Fashion Document";
        ShippingAgent_LT: Record "Shipping Agent";
        FileName_L: Text;
    begin
        ShipAgLabelSetup_LT.Get();

        if not ShippingAgent_LT.Get(WarehouseShipmentHeader_PT."Shipping Agent Code") then
            Clear(ShippingAgent_LT);

        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        PackageHeader_LT.SetFilter("Tracking ID", '<>%1', '');
        PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
        if PackageHeader_LT.FindSet(false, false) then
            repeat
                FashionDocument_LT.Reset();
                FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                FashionDocument_LT.SetRange("Source Table", Database::"BET FN Package Header");
                FashionDocument_LT.SetRange("Source Field 1", PackageHeader_LT."No.");
                FashionDocument_LT.SetRange("Tracking-ID", PackageHeader_LT."Tracking ID");
                if FashionDocument_LT.FindLast() then
                    //      FashionDocumentMgt_LC.GetDocument(FashionDocument_LT,FileName_L);
                    PrintFile(ShipAgLabelSetup_LT, FileName_L, '', ShipAgLabelSetup_LT."DHL Intraship Label File Type", ShippingAgent_LT."BET FN Interface Type", false);
            until PackageHeader_LT.Next() = 0
        else
            if WarehouseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                FashionDocument_LT.Reset();
                FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                FashionDocument_LT.SetRange("Source Table", Database::"Warehouse Shipment Header");
                FashionDocument_LT.SetRange("Source Field 1", WarehouseShipmentHeader_PT."No.");
                FashionDocument_LT.SetRange("Tracking-ID", WarehouseShipmentHeader_PT."BET FN Last Tracking ID");
                if not FashionDocument_LT.IsEmpty() then
                    //      FashionDocumentMgt_LC.GetDocument(FashionDocument_LT,FileName_L);
                    PrintFile(ShipAgLabelSetup_LT, FileName_L, '', ShipAgLabelSetup_LT."DHL Intraship Label File Type", ShippingAgent_LT."BET FN Interface Type", false);
            end;
    end;

    [Scope('OnPrem')]
    procedure GetLabelFromExternalDocuments_Package(PackageHeader_PT: Record "BET FN Package Header")
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        PackageHeader_PT.TestField("Shipment No.");
        PackageHeader_PT.TestField("Tracking ID");
        WarehouseShipmentHeader_LT.Get(PackageHeader_PT."Shipment No.");

        GetLabelFromExternalDocuments_WhseShipment(WarehouseShipmentHeader_LT, PackageHeader_PT."No.");
    end;

    [Scope('OnPrem')]
    procedure GetLabelFromExternalDocuments_SalesHeader(SalesHeader_PT: Record "Sales Header")
    begin
        Error('Funktion muss zunächst realisiert werden.');
    end;

    procedure GetFileName(Path_P: Text; Name_P: Text; Ext_P: Text; WithTimeStamp_P: Boolean): Text[250]
    var
        TimeStamp_L: Text;
        SpecifyPathForFileErr: Label 'Specify a path for file %1.\Check the setup.', Comment = '%1';
    begin
        if Path_P = '' then
            Error(SpecifyPathForFileErr, Name_P + '.' + Ext_P);
        if Format(Path_P[StrLen(Path_P)]) <> '\' then
            Path_P := Path_P + '\';

        if Ext_P <> '' then
            if Format(Ext_P[1]) <> '.' then
                Ext_P := '.' + Ext_P;

        if WithTimeStamp_P then
            TimeStamp_L := Format(WorkDate(), 0, '<Closing><Year><Month,2><Day,2>_') +
                           Format(Time(), 0, '<Hours24,2><Filler Character,0><Minutes,2><Filler Character,0>_<Seconds,2><Filler Character,0><Thousands,3><Filler Character,0>') + '_';

        exit(CopyStr(TimeStamp_L + Name_P + Ext_P, 1, 250));
    end;

    procedure DelFromBigText(TextToDelete_P: Text; var ResponseText_P: BigText)
    var
        BigPart1_L: BigText;
        BigPart2_L: BigText;
    begin
        while ResponseText_P.TextPos(TextToDelete_P) > 0 do begin
            ResponseText_P.GetSubText(BigPart1_L, 1, ResponseText_P.TextPos(TextToDelete_P) - 1);
            ResponseText_P.GetSubText(BigPart2_L, ResponseText_P.TextPos(TextToDelete_P) + StrLen(TextToDelete_P));
            Clear(ResponseText_P);
            BigPart1_L.AddText(BigPart2_L);
            ResponseText_P.AddText(BigPart1_L);
        end;
    end;

    procedure StrRScan(Value: Text; What: Text[1]): Integer
    var
        i: Integer;
    begin
        if StrPos(Value, What) = 0 then
            exit(0);
        for i := StrLen(Value) downto 1 do
            if Format(Value[i]) = What then
                exit(i);
    end;

    procedure NextStrPos(String_P: Text; SubString_P: Text; StartPos_P: Integer): Integer
    var
        Part1_L: Text;
        Part2_L: Text;
        SubStrPos_L: Integer;
    begin
        if (String_P = '') or (SubString_P = '') then
            exit(0);
        if StartPos_P > StrLen(String_P) then
            exit(0);
        if StartPos_P > 0 then begin
            Part1_L := CopyStr(String_P, 1, StartPos_P - 1);
            Part2_L := CopyStr(String_P, StartPos_P);
        end else
            Part2_L := String_P;
        SubStrPos_L := StrPos(Part2_L, SubString_P);
        if SubStrPos_L = 0 then
            exit(0)
        else
            exit(StrLen(Part1_L) + SubStrPos_L);
    end;

    procedure SplitText(var Text1_P: Text; var Text2_P: Text; NewMaxLen_P: Integer)
    var
        Buffer_L: Text;
        BlankPos_L: Integer;
    begin
        Text1_P := StrReplace(Text1_P, '  ', ' ');              // doppelte Leerzeichen löschen
        Text2_P := StrReplace(Text2_P, '  ', ' ');

        // beide passen jeweils in neuen Text
        if (StrLen(Text1_P) <= NewMaxLen_P) and
           (StrLen(Text2_P) <= NewMaxLen_P) then
            exit;

        if StrLen(Text1_P) > NewMaxLen_P then begin           // erster Text am Leerzeichen abschneiden und Rest1 mit Text2 verketten
            BlankPos_L := StrRScan(CopyStr(Text1_P, 1, NewMaxLen_P), ' ');
            if (BlankPos_L > 0) and ((StrLen(Text2_P) + StrLen(Text1_P) - BlankPos_L + 1) <= NewMaxLen_P) then begin
                Buffer_L := CopyStr(Text1_P, 1, BlankPos_L - 1);
                Text2_P := CopyStr(Text1_P, BlankPos_L + 1) + ' ' + Text2_P;
                Text1_P := Buffer_L;
                exit;
            end;
        end else
            if StrLen(Text2_P) > NewMaxLen_P then begin  // zweiten Text am Leerzeichen abschneiden und Rest2 mit Text1 verketten
                BlankPos_L := StrPos(CopyStr(Text2_P, StrLen(Text2_P) - NewMaxLen_P), ' ');
                if BlankPos_L > 0 then
                    BlankPos_L := StrLen(Text2_P) - NewMaxLen_P + BlankPos_L - 1;
                if (BlankPos_L > 0) and ((StrLen(Text1_P) + BlankPos_L) <= NewMaxLen_P) then begin
                    Buffer_L := CopyStr(Text2_P, BlankPos_L + 1);
                    if Text1_P <> '' then
                        Text1_P := Text1_P + ' ';
                    Text1_P := Text1_P + CopyStr(Text2_P, 1, BlankPos_L - 1);
                    Text2_P := Buffer_L;
                    exit;
                end;
            end;

        Buffer_L := Text1_P + ' ' + Text2_P;                  // einfach Verketten und ohne Rücksicht auf Leerzeichen trennen
        Text1_P := CopyStr(Buffer_L, 1, NewMaxLen_P);
        Text2_P := CopyStr(Buffer_L, NewMaxLen_P + 1, NewMaxLen_P);
    end;

    procedure DeleteNonPrintableCharacters(String_P: Text) NewString_R: Text
    var
        TempBlob_LC: Codeunit "Temp Blob";
        BigT_L: BigText;
        InStream_L: InStream;
        OutStream_L: OutStream;
        SaveText_L: Text;
        LastQuestionMark_L: Integer;
        StopIt_L: Boolean;
    begin
        // diese Zeichen können ggf. bei Adressanlage aus Webshops in das System gelangen
        NewString_R := String_P;
        SaveText_L := String_P;
        TempBlob_LC.CreateOutStream(OutStream_L, TextEncoding::MSDos);

        BigT_L.AddText(NewString_R);
        BigT_L.GetSubText(NewString_R, 1);
        BigT_L.Write(OutStream_L);

        TempBlob_LC.CreateInStream(InStream_L, TextEncoding::UTF8);
        InStream_L.ReadText(NewString_R);

        while StopIt_L = false do begin
            LastQuestionMark_L := NextStrPos(NewString_R, '?', LastQuestionMark_L);
            StopIt_L := LastQuestionMark_L = 0;
            if not StopIt_L then
                if LastQuestionMark_L = 1 then
                    if StrLen(NewString_R) = 1 then
                        NewString_R := ''
                    else
                        NewString_R := CopyStr(NewString_R, 2)
                else
                    NewString_R := CopyStr(NewString_R, 1, LastQuestionMark_L - 1) + CopyStr(NewString_R, LastQuestionMark_L + 1);
        end;
    end;

    procedure DownloadFileFromStream(var InStream_P: InStream; FileName_P: Text)
    var
        ToFolder_L: Text;
        ToFilter_L: Text;
        DownloadFailedErr: Label 'Download failed. \%1 \%2', Comment = '%1 %2';
        DownloadSuccessfulMsg: Label 'Download successful.';
        DownloadFileLbl: Label 'Download file';
    begin
        ToFolder_L := '';
        ToFilter_L := 'All Files (*.*)|*.*';
        if DownloadFromStream(InStream_P, DownloadFileLbl, ToFolder_L, ToFilter_L, FileName_P) then
            Message(DownloadSuccessfulMsg)
        else
            Message(DownloadFailedErr);
    end;

    procedure GetCountryIsoCode(CountryCode_P: Code[10]): Text[250]
    var
        CountryRegion_LT: Record "Country/Region";
    begin
        // beterna MTH 07.03.17...
        if CountryCode_P = '' then
            exit('');
        // ...beterna MTH 07.03.17

        CountryRegion_LT.Get(CountryCode_P);
        CountryRegion_LT.TestField("ISO Code");
        exit(CountryRegion_LT."ISO Code");
    end;

    procedure DecUsFormat(Input_P: Decimal) Output_R: Text[250]
    begin
        Output_R := Format(Input_P);
        if (StrPos(Output_R, '.') > 0) and
           (StrPos(Output_R, ',') > 0) and
           (StrPos(Output_R, '.') > StrPos(Output_R, ',')) then
            exit;
        Output_R := ConvertStr(Output_R, '.', '#');
        Output_R := ConvertStr(Output_R, ',', '.');
        Output_R := ConvertStr(Output_R, '#', ',');
    end;

    procedure StrConvUs2Dec(Input_P: Text): Text
    var
        TestDec_L: Decimal;
        TestTxt_L: Text;
    begin
        // erzeugt aus einem Text im US-Format das normale Format als Text (dieser kann dann per Evaluate weiterverarbeitet werden)
        TestDec_L := 1.1;
        TestTxt_L := Format(TestDec_L);
        if StrPos(TestTxt_L, '.') > 0 then
            exit(Input_P);
        if (StrPos(Input_P, '.') > 0) and
           (StrPos(Input_P, ',') > 0) and
           (StrPos(Input_P, '.') < StrPos(Input_P, ',')) then
            exit(Input_P);
        Input_P := ConvertStr(Input_P, '.', '#');
        Input_P := ConvertStr(Input_P, ',', '.');
        Input_P := ConvertStr(Input_P, '#', ',');
        exit(Input_P);
    end;

    local procedure GetStreetNumber(var Address_P: Text[50]; var StreetNo_P: Text)
    var
        BlankPos_L: Integer;
    begin
        if (StreetNo_P <> '') or (Address_P = '') then
            exit;
        Address_P := DelChr(Address_P, '>', ' ');         // Leerzeichen am Ende abschneiden
        if StrPos(Address_P, ' ') = 0 then               // Hausnummer sollte mit Leerzeichen von Straßennamen getrennt sein
            exit;
        BlankPos_L := StrRScan(Address_P, ' ');
        if not (Address_P[BlankPos_L + 1] in ['1', '2', '3', '4', '5', '6', '7', '8', '9']) then
            exit;                                         // Hausnummer sollte mit einer Zahl beginnen
        StreetNo_P := CopyStr(Address_P, BlankPos_L + 1);
        Address_P := CopyStr(CopyStr(Address_P, 1, BlankPos_L - 1), 1, 50);
    end;

    local procedure GetPhoneExt(var PhoneNo_P: Text[30]; var ExtNo_P: Text[4]; MaxPhoneNoLen_P: Integer; MaxExtLen_P: Integer)
    var
        ExtPos_L: Integer;
        PosBuf_L: Integer;
        ExtNo_L: Text[4];
    begin
        if PhoneNo_P = '' then
            exit;
        if ExtNo_P <> '' then
            exit;

        PhoneNo_P := DelChr(PhoneNo_P, '<>', ' /-');

        PosBuf_L := StrRScan(PhoneNo_P, ' ');
        if PosBuf_L > ExtPos_L then
            ExtPos_L := PosBuf_L;
        PosBuf_L := StrRScan(PhoneNo_P, '-');
        if PosBuf_L > ExtPos_L then
            ExtPos_L := PosBuf_L;
        PosBuf_L := StrRScan(PhoneNo_P, '/');
        if PosBuf_L > ExtPos_L then
            ExtPos_L := PosBuf_L;

        if ExtPos_L = 0 then begin
            if MaxPhoneNoLen_P > 0 then begin
                PhoneNo_P := DelChr(PhoneNo_P, '=', ' /-');
                if StrLen(PhoneNo_P) > MaxPhoneNoLen_P then begin
                    ExtNo_P := CopyStr(PhoneNo_P, MaxPhoneNoLen_P + 1, 4);
                    PhoneNo_P := CopyStr(CopyStr(PhoneNo_P, 1, MaxPhoneNoLen_P), 1, 30);
                end;
            end;
        end else begin
            ExtNo_L := CopyStr(PhoneNo_P, ExtPos_L + 1, 4);
            if (MaxExtLen_P > 0) and (StrLen(ExtNo_L) > MaxExtLen_P) then begin
                ExtNo_P := '';
                PhoneNo_P := PhoneNo_P;
            end else begin
                PhoneNo_P := CopyStr(CopyStr(PhoneNo_P, 1, ExtPos_L - 1), 1, 30);
                ExtNo_P := ExtNo_L;
            end;
        end;

        if (MaxPhoneNoLen_P > 0) and (StrLen(PhoneNo_P) > MaxPhoneNoLen_P) then
            PhoneNo_P := CopyStr(CopyStr(PhoneNo_P, 1, MaxPhoneNoLen_P), 1, 30);

        if (MaxExtLen_P > 0) and (StrLen(ExtNo_P) > MaxExtLen_P) then
            ExtNo_P := CopyStr(CopyStr(ExtNo_P, 1, MaxExtLen_P), 1, 4);
    end;

    local procedure GetCurrCode(CurrCode_P: Code[10]): Code[10]
    var
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
    begin
        if CurrCode_P = '' then begin
            GeneralLedgerSetup_LT.Get();
            exit(GeneralLedgerSetup_LT."LCY Code");
        end else
            exit(CurrCode_P);
    end;

    [Scope('OnPrem')]
    procedure InitSetup(var ShipAgLabelSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        AttachmentType_LT: Record "BET FN Attachment Type";
    begin
        ShipAgLabelSetup_PT."Print Type PDF" := ShipAgLabelSetup_PT."Print Type PDF"::"Ghostscript";
        ShipAgLabelSetup_PT."Ghostscript Path" := 'GHOST';
        SetUrl('GHOST', '');
        ShipAgLabelSetup_PT."Create Event Jnl. Entries" := true;

        if not AttachmentType_LT.Get('LABEL') then begin
            AttachmentType_LT.Init();
            AttachmentType_LT.Code := 'LABEL';
            AttachmentType_LT.Description := 'Versandlabel';
            AttachmentType_LT.Insert();
        end;
        ShipAgLabelSetup_PT."Attachment Type for Label" := 'LABEL';
        if not AttachmentType_LT.Get('RET_LABEL') then begin
            AttachmentType_LT.Init();
            AttachmentType_LT.Code := 'RET_LABEL';
            AttachmentType_LT.Description := 'Retouren-Versandlabel';
            AttachmentType_LT.Insert();
        end;
        ShipAgLabelSetup_PT."Attachment Type for Label" := 'RET_LABEL';
        // DHL Intraship -----
        ShipAgLabelSetup_PT."DHL Intraship Application ID" := 'BeFashion_1';
        ShipAgLabelSetup_PT."DHL Intras. Application Token" := 'pvvXCxERQGxMoTf6hAwxarvpwRbIGs';
        ShipAgLabelSetup_PT."DHL Intraship Url" := 'DHL_URL';
        SetUrl('DHL_URL', 'https://cig.dhl.de/services/production/soap');
        ShipAgLabelSetup_PT."DHL Intraship Test Url" := 'DHL_TEST_URL';
        SetUrl('DHL_TEST_URL', 'https://cig.dhl.de/services/sandbox/soap');
        ShipAgLabelSetup_PT."DHL Intraship Test Cis User" := 'geschaeftskunden_api';
        ShipAgLabelSetup_PT."DHL Intras. Test Cis Signature" := 'Dhl_ep_test1';
        ShipAgLabelSetup_PT."DHL Intraship Test Cis EKP" := '5000000000';
        ShipAgLabelSetup_PT."DHL Intra. Test Cis Partner ID" := '01';
        ShipAgLabelSetup_PT."DHL Intraship Label File Type" := ShipAgLabelSetup_PT."DHL Intraship Label File Type"::PDF;
        ShipAgLabelSetup_PT."DHL Intraship Label Report No." := 5232727;
        ShipAgLabelSetup_PT."DHL Intras. Def. Pack. Weight" := 3;
        // DHL Versenden -----
        ShipAgLabelSetup_PT."DHL Shipping Application ID" := 'BeFashion_2_1';
        ShipAgLabelSetup_PT."DHL Shipping Application Token" := 'LZQVlD2bSNF3iZ68zrEFwbeLexmdeE';
        ShipAgLabelSetup_PT."DHL Shipping Url SOAP" := 'DHL_URL2';
        SetUrl('DHL_URL2', 'https://cig.dhl.de/services/production/soap');
        ShipAgLabelSetup_PT."DHL Shipping Test Url SOAP" := 'DHL_TEST_URL2';
        SetUrl('DHL_TEST_URL2', 'https://cig.dhl.de/services/sandbox/soap');
        ShipAgLabelSetup_PT."DHL Shipping Test Cis User" := '2222222222_01';
        ShipAgLabelSetup_PT."DHL Shpg. Test Cis Signature" := 'pass';
        ShipAgLabelSetup_PT."DHL Shipping Test Cis EKP" := '2222222222';
        ShipAgLabelSetup_PT."DHL Shipping Label File Type" := ShipAgLabelSetup_PT."DHL Intraship Label File Type"::PDF;
        ShipAgLabelSetup_PT."DHL Shipping Label Report No." := 5232727;
        ShipAgLabelSetup_PT."DHL Shipping Def. Pack. Weight" := 3;
        // beterna bsf 02.10.2018
        // DHL Express -----
        // WSDL https://wsbexpress.dhl.com:443/sndpt/expressRateBook?WSDL
        ShipAgLabelSetup_PT."DHL Express Test Username" := 'DeveloperTest';
        ShipAgLabelSetup_PT."DHL Express Test Password" := 'G!7sI^0dC^7w';
        ShipAgLabelSetup_PT."DHL Express Url" := 'DHL_URL3';
        SetUrl('DHL_URL3', '');
        ShipAgLabelSetup_PT."DHL Express Test Url" := 'DHL_TEST_URL3';
        SetUrl('DHL_TEST_URL3', 'https://wsbexpress.dhl.com:443/sndpt');
        ShipAgLabelSetup_PT."DHL Express Label File Type" := ShipAgLabelSetup_PT."DHL Express Label File Type"::PDF;
        ShipAgLabelSetup_PT."DHL Express Label Report No." := 5232727;
        ShipAgLabelSetup_PT."DHL Express def. Pack. Weight" := 3;
        // ...beterna bsf 02.10.2018
        // UPS -------
        ShipAgLabelSetup_PT."UPS Url" := 'UPS_URL';
        SetUrl('UPS_URL', 'https://onlinetools.ups.com/webservices');
        ShipAgLabelSetup_PT."UPS Test Url" := 'UPS_TEST_URL';
        SetUrl('UPS_TEST_URL', 'https://wwwcie.ups.com/webservices');
        ShipAgLabelSetup_PT."UPS Label File Type" := ShipAgLabelSetup_PT."UPS Label File Type"::GIF;
        ShipAgLabelSetup_PT."UPS Label Report No." := 5232728;
        ShipAgLabelSetup_PT."UPS def. Pack. Weight" := 3;
        ShipAgLabelSetup_PT."Goods Description" := 'Textilien';
        // DPD Cloud -------
        ShipAgLabelSetup_PT."DPD Cloud Partner Name" := 'BE.Fashion';
        ShipAgLabelSetup_PT."DPD Cloud Partner Token" := '43051324E453533557A6';
        ShipAgLabelSetup_PT."DPD Cloud Url" := 'DPD_CLOUD_URL';
        SetUrl('DPD_CLOUD_URL', 'https://cloud.dpd.com/services/v1/DPDCloudService.asmx');
        ShipAgLabelSetup_PT."DPD Cloud Test Url" := 'DPD_CLOUD_TEST_URL';
        SetUrl('DPD_CLOUD_TEST_URL', 'https://cloud-stage.dpd.com/services/v1/DPDCloudService.asmx');
        ShipAgLabelSetup_PT."DPD Cloud Test Partner Name" := 'DPD Sandbox';
        ShipAgLabelSetup_PT."DPD Cloud Label File Type" := ShipAgLabelSetup_PT."DPD Cloud Label File Type"::PDF;
        ShipAgLabelSetup_PT."DPD Cloud Label Report No." := 5232729;
        ShipAgLabelSetup_PT."DPD Cloud def. Pack. Weight" := 3;
        // DPD Core -------
        // Versandsystem: BEDAV GmbH
        // Benutzername: BEDAV104
        // Kennwort: dpd
        ShipAgLabelSetup_PT."DPD Core Delis. ID" := 'BEDAV104';
        ShipAgLabelSetup_PT."DPD Core Password" := 'dpd';
        ShipAgLabelSetup_PT."DPD Core Url" := 'DPD_CORE_URL';
        SetUrl('DPD_CORE_URL', '');
        ShipAgLabelSetup_PT."DPD Core Test Url" := 'DPD_CORE_TEST_URL';
        SetUrl('DPD_CORE_TEST_URL', 'https://public-ws-stage.dpd.com/services');
        ShipAgLabelSetup_PT."DPD Core Test Delis. ID" := 'BEDAV GmbH';
        ShipAgLabelSetup_PT."DPD Core Test Cust. No." := '01040000000060856';
        ShipAgLabelSetup_PT."DPD Core Label File Type" := ShipAgLabelSetup_PT."DPD Cloud Label File Type"::PDF;
        ShipAgLabelSetup_PT."DPD Core Label Report No." := 5232729;
        ShipAgLabelSetup_PT."DPD Core def. Pack. Weight" := 3;
        //"GLS Label Report No."  := 5232730;
        //"GLS def. Pack. Weight" := 3;
        // beterna YB 01.09.17 ...
        ShipAgLabelSetup_PT."PCH Url" := 'POST_CH_URL';
        SetUrl('POST_CH_URL', 'https://wsbc.post.ch/wsbc/barcode/v2_3');
        ShipAgLabelSetup_PT."PCH Label File Type" := ShipAgLabelSetup_PT."PCH Label File Type"::PDF;
        ShipAgLabelSetup_PT."PCH Label Report No." := 5232727;
        ShipAgLabelSetup_PT."PCH def. Pack. Weight" := 100;

    end;

    procedure GetSalUrl(Code_P: Code[20]): Text
    var
        ShipAgLabelUrl_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        if Code_P = '' then
            exit('');
        if not ShipAgLabelUrl_LT.Get(Code_P) then
            Clear(ShipAgLabelUrl_LT);
        exit(ShipAgLabelUrl_LT.URL);
    end;

    procedure SetUrl(Code_P: Code[20]; Url_P: Text[250])
    var
        ShipAgLabelUrl_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        if Code_P = '' then
            exit;
        if ShipAgLabelUrl_LT.Get(Code_P) then
            ShipAgLabelUrl_LT.Delete();
        ShipAgLabelUrl_LT.Init();
        ShipAgLabelUrl_LT.Code := Code_P;
        ShipAgLabelUrl_LT.URL := Url_P;
        ShipAgLabelUrl_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure UrlDirectFolderSelection(var UrlCode_P: Code[20]; InitCode_P: Code[20])
    var
        ShipAgLabelUrl_LT: Record "BET FN Shpg Agt Lbl URL";
        OldUrl_L: Text;
    begin
        if UrlCode_P = '' then
            UrlCode_P := InitCode_P;
        if not ShipAgLabelUrl_LT.Get(UrlCode_P) then begin
            ShipAgLabelUrl_LT.Init();
            ShipAgLabelUrl_LT.Code := UrlCode_P;
            ShipAgLabelUrl_LT.Insert();
        end;
        OldUrl_L := ShipAgLabelUrl_LT.URL;
        FolderSelection(ShipAgLabelUrl_LT.URL, MaxStrLen(ShipAgLabelUrl_LT.URL));
        if OldUrl_L <> ShipAgLabelUrl_LT.URL then
            ShipAgLabelUrl_LT.Modify();
    end;

    [Scope('OnPrem')]
    procedure FolderSelection(var FolderPath_P: Text[250]; MaxLen_P: Integer)
    // var
    // ShellControl_L: Automation;
    // SelectedFolder_L: Automation;
    // FolderItem_L: Automation;
    // NewFolder_L: Text;
    // Text001_L: Label 'Select a folder ...';
    // Text002_L: Label 'The selected path is too long.\There are a maximum of %1 characters allowed.';
    begin
        // if IsClear(ShellControl_L) then
        //     Create(ShellControl_L, true, true);
        // SelectedFolder_L := ShellControl_L.BrowseForFolder(0, Text001_L, 0, '');
        // if not IsClear(SelectedFolder_L) then begin
        //     FolderItem_L := SelectedFolder_L.Self;
        //     NewFolder_L := FolderItem_L.Path;
        // end;
        // if NewFolder_L = '' then
        //     exit;
        // if (StrLen(NewFolder_L) > MaxLen_P) and (MaxLen_P > 0) then
        //     Error(Text002_L, MaxLen_P);
        // FolderPath_P := NewFolder_L;
        Error('Must be reimplemented.');
    end;

    [Scope('OnPrem')]
    procedure Base64ToFile(Base64Text_P: BigText; FilePath_P: Text; Rotate_P: Boolean): Boolean
    var
        FileMgt_LC: Codeunit "File Management";
        Bytes_L: DotNet Array;
        MemoryStream_L: DotNet MemoryStream;
        Convert_L: DotNet Convert;
        Bitmap_L: DotNet Bitmap;
        FilpType_L: DotNet RotateFlipType;
        ImageFormat_L: DotNet ImageFormat;
        OutStream_L: OutStream;
        File_L: File;
        TempFileName_L: Text;
    begin
        if Base64Text_P.Length() = 0 then
            exit(false);
        TempFileName_L := GetFileName(TemporaryPath(), 'NAVBASE64', 'TMP', true);
        File_L.Create(TempFileName_L);
        File_L.TextMode(false);
        File_L.CreateOutStream(OutStream_L);
        Bytes_L := Convert_L.FromBase64String(Base64Text_P);
        MemoryStream_L := MemoryStream_L.MemoryStream(Bytes_L);

        if Rotate_P then begin
            Bitmap_L := Bitmap_L.Bitmap(MemoryStream_L);
            Bitmap_L.RotateFlip(FilpType_L.Rotate90FlipNone);
            Bitmap_L.Save(OutStream_L, ImageFormat_L.Gif());
        end else
            MemoryStream_L.WriteTo(OutStream_L);

        File_L.Close();
        if GuiAllowed() then begin
            FileMgt_LC.DownloadToFile(TempFileName_L, FilePath_P);
            Erase(TempFileName_L);
        end else
            Rename(TempFileName_L, FilePath_P);
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure EventJnlStart(var EDIEventJournal_PT: Record "BET FN EDI Event Journal"; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        if not SalSetup_PT."Create Event Jnl. Entries" then
            exit;
        if not EDISetup_LT.Get() then
            exit;
        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_PT, false);
    end;

    [Scope('OnPrem')]
    procedure EventJnlFinish(var EDIEventJournal_PT: Record "BET FN EDI Event Journal"; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FileName_P: Text[250])
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        if not SalSetup_PT."Create Event Jnl. Entries" then
            exit;
        if not EDISetup_LT.Get() then
            exit;
        EDIMgt_LC.SetSkipGetStamp(true);
        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_PT, FileName_P, false, '', 0);
    end;

    local procedure CreateFashionAttachLabel(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; var SalBufferLine_PT: Record "BET FN Shpg Agt Lbl Buf Ln"; TableID_P: Integer; VariantTable_PV: Variant; CreateReturnLabel_P: Boolean)
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        FashionDocument_LT: Record "BET FN Fashion Document";
        FashionDocTypesAssigned_LT: Record "BET FN Fashion Doc Typ Assgd";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_L: RecordRef;
        FnLabelCode_L: Code[20];
        ShippingLabelLbl: Label '%1 Shipping Label', Comment = '%1';
        ReturnLabelLbl: Label '%1 Return Label', Comment = '%1';
    begin
        ShipAgLabelSetup_LT.Get();

        if CreateReturnLabel_P then
            FnLabelCode_L := ShipAgLabelSetup_LT."Attachment Type Return Label"
        else
            FnLabelCode_L := ShipAgLabelSetup_LT."Attachment Type for Label";

        if FnLabelCode_L = '' then
            exit;

        if (TableID_P = 0) then
            exit;

        if not FashionDocumentSourceTables_LT.Get(TableID_P) then
            exit;

        if not FashionDocTypesAssigned_LT.Get(TableID_P, FnLabelCode_L) then begin
            Clear(FashionDocTypesAssigned_LT);
            FashionDocTypesAssigned_LT.Init();
            FashionDocTypesAssigned_LT.Validate("Source Table", TableID_P);
            FashionDocTypesAssigned_LT.Validate("Attachment Type", FnLabelCode_L);
            FashionDocTypesAssigned_LT."Output Sequence" := 10;
            FashionDocTypesAssigned_LT.Insert();
        end;


        case true of
            VariantTable_PV.IsRecord():
                begin
                    RecRef_L.GetTable(VariantTable_PV);
                    FashionDocumentMgt_LC.CreateNewFashionDocFromRecRef(RecRef_L, FashionDocument_LT);
                    FashionDocument_LT.Validate("Attachment Type", FnLabelCode_L);
                    if CreateReturnLabel_P then
                        FashionDocument_LT.Description := StrSubstNo(ReturnLabelLbl, Format(SalBufferHeader_PT."Interface Type"))
                    else
                        FashionDocument_LT.Description := StrSubstNo(ShippingLabelLbl, Format(SalBufferHeader_PT."Interface Type"));
                    //      FashionDocumentMgt_LC.ImportNewFile(FashionDocument_LT,
                    //                                          SalBufferLine_PT."Label Path",
                    //                                          TRUE,
                    //                                          '',
                    //                                          '',
                    //                                          FALSE);
                    FashionDocument_LT."Tracking-ID" := SalBufferLine_PT."Response - Tracking-ID";
                    FashionDocument_LT.Modify();
                end;
        end;
    end;

    local procedure CreateFashionAttachExpDoc(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; var SalBufferLine_PT: Record "BET FN Shpg Agt Lbl Buf Ln"; TableID_P: Integer; VariantTable_PV: Variant)
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        FashionDocument_LT: Record "BET FN Fashion Document";
        FashionDocTypesAssigned_LT: Record "BET FN Fashion Doc Typ Assgd";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_L: RecordRef;
        ExportDocumentLbl: Label '%1 Export Document', Comment = '%1';
    begin
        ShipAgLabelSetup_LT.Get();
        if ShipAgLabelSetup_LT."Attachment Type for Exp. Doc." = '' then
            exit;

        if (TableID_P = 0) then
            exit;

        if not FashionDocumentSourceTables_LT.Get(TableID_P) then
            exit;

        if not FashionDocTypesAssigned_LT.Get(TableID_P, ShipAgLabelSetup_LT."Attachment Type for Exp. Doc.") then begin
            Clear(FashionDocTypesAssigned_LT);
            FashionDocTypesAssigned_LT.Init();
            FashionDocTypesAssigned_LT.Validate("Source Table", TableID_P);
            FashionDocTypesAssigned_LT.Validate("Attachment Type", ShipAgLabelSetup_LT."Attachment Type for Exp. Doc.");
            FashionDocTypesAssigned_LT."Output Sequence" := 10;
            FashionDocTypesAssigned_LT.Insert();
        end;


        case true of
            VariantTable_PV.IsRecord():
                begin
                    RecRef_L.GetTable(VariantTable_PV);
                    FashionDocumentMgt_LC.CreateNewFashionDocFromRecRef(RecRef_L, FashionDocument_LT);
                    FashionDocument_LT.Validate("Attachment Type", ShipAgLabelSetup_LT."Attachment Type for Exp. Doc.");
                    FashionDocument_LT.Description := StrSubstNo(ExportDocumentLbl, Format(SalBufferHeader_PT."Interface Type"));
                    //      FashionDocumentMgt_LC.ImportNewFile(FashionDocument_LT,
                    //                                          SalBufferLine_PT."Exp. Doc. Path",
                    //                                          TRUE,
                    //                                          '',
                    //                                          '',
                    //                                          FALSE);
                    FashionDocument_LT."Tracking-ID" := SalBufferLine_PT."Response - Tracking-ID";
                    FashionDocument_LT.Modify();
                end;
        end;
    end;

    local procedure GetCODAmount(Variant_PV: Variant) CODAmount_RP: Decimal
    // var
    //     WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    //     PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
    //     PackageHeader_LT: Record "Package Header";
    //     SalesHeader_LT: Record "Sales Header";
    //     RecRef_L: RecordRef;
    begin
        // Die Berechnung der Nachnamebeträge muss im Projekt individuell geklärt werden
        CODAmount_RP := 0;

        exit;

        // if not Variant_PV.IsRecord() then
        //     Error(FunctionNotDefinedErr);

        // RecRef_L.GetTable(Variant_PV);
        // case RecRef_L.Number() of
        //     Database::"Warehouse Shipment Header":
        //         begin
        //             RecRef_L.SetTable(WarehouseShipmentHeader_LT);
        //             Error('Berechnung Nachnahmebetrag muss im Projekt definiert werden.');
        //         end;

        //     Database::"Posted Whse. Shipment Header":
        //         begin
        //             RecRef_L.SetTable(PostedWhseShipmentHeader_LT);
        //             Error('Berechnung Nachnahmebetrag muss im Projekt definiert werden.');
        //         end;

        //     Database::"Package Header":
        //         begin
        //             RecRef_L.SetTable(PackageHeader_LT);
        //             Error('Berechnung Nachnahmebetrag muss im Projekt definiert werden.');

        //         end;
        //     Database::"Sales Header":
        //         begin
        //             RecRef_L.SetTable(SalesHeader_LT);
        //             Error('Berechnung Nachnahmebetrag muss im Projekt definiert werden.');

        //         end;

        //     else
        //         Error(FunctionNotDefinedErr);
        // end;

        // exit(CODAmount_RP);
    end;

    procedure StrReplace(Text_P: Text; Replace_P: Text; With_P: Text): Text
    begin
        if StrPos(With_P, Replace_P) > 0 then
            exit(Text_P);
        while StrPos(Text_P, Replace_P) > 0 do
            Text_P := CopyStr(Text_P, 1, StrPos(Text_P, Replace_P) - 1) + With_P +
                      CopyStr(Text_P, StrPos(Text_P, Replace_P) + StrLen(Replace_P));
        exit(Text_P);
    end;

    procedure ConvChar(Value_P: Text[50]; InterfaceType_P: Enum "BET FN Shipping Agent") ConvValue_R: Text[50]
    var
        ConvValue_L: Text;
    begin
        ConvValue_R := Value_P;
        case InterfaceType_P of
            InterfaceType_P::"DHL Intraship":
                ;
            InterfaceType_P::"DHL Shipping":
                ;
            InterfaceType_P::"DHL Express":
                ;
            InterfaceType_P::"DPD Cloud":
                ;
            InterfaceType_P::"DPD Core":
                ;
            InterfaceType_P::"Swiss Post":
                ;
            InterfaceType_P::UPS:
                begin
                    ConvValue_L := StrReplace(ConvValue_R, '–', '-');
                    ConvValue_L := StrReplace(ConvValue_R, '&', 'und');
                    ConvValue_L := StrReplace(ConvValue_R, '¦', ':');
                    ConvValue_L := StrReplace(ConvValue_R, '¨', '-');
                    ConvValue_L := StrReplace(ConvValue_R, '¯', '-');
                    ConvValue_L := StrReplace(ConvValue_R, '´', '');
                    ConvValue_L := StrReplace(ConvValue_R, '’', ',');
                    ConvValue_L := StrReplace(ConvValue_R, '“', '"');
                    ConvValue_L := StrReplace(ConvValue_R, '”', '"');
                    ConvValue_L := StrReplace(ConvValue_R, '„', '"');
                    ConvValue_L := StrReplace(ConvValue_R, '÷', ':');
                    ConvValue_L := StrReplace(ConvValue_R, '°', '');
                    ConvValue_L := StrReplace(ConvValue_R, 'µ', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, '·', '.');
                    ConvValue_L := StrReplace(ConvValue_R, '²', '2');
                    ConvValue_L := StrReplace(ConvValue_R, '³', '3');
                    ConvValue_L := StrReplace(ConvValue_R, '¾', '3/4');
                    ConvValue_L := StrReplace(ConvValue_R, 'ª', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'á', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'Á', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, 'à', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'À', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, 'â', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'Â', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, 'ä', 'ae');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ä', 'AE');
                    ConvValue_L := StrReplace(ConvValue_R, 'a', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'A', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, 'ã', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ã', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, 'å', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'Å', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, 'a', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, 'A', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, 'æ', 'ae');
                    ConvValue_L := StrReplace(ConvValue_R, 'Æ', 'AE');
                    ConvValue_L := StrReplace(ConvValue_R, 'c', 'c');
                    ConvValue_L := StrReplace(ConvValue_R, 'C', 'C');
                    ConvValue_L := StrReplace(ConvValue_R, 'c', 'c');
                    ConvValue_L := StrReplace(ConvValue_R, 'C', 'C');
                    ConvValue_L := StrReplace(ConvValue_R, 'ç', 'c');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ç', 'C');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '%');
                    ConvValue_L := StrReplace(ConvValue_R, 'd', 'd');
                    ConvValue_L := StrReplace(ConvValue_R, 'd', 'D');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ð', 'D');
                    ConvValue_L := StrReplace(ConvValue_R, 'é', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, 'É', 'E');
                    ConvValue_L := StrReplace(ConvValue_R, 'è', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, 'ê', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, 'ë', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ë', 'E');
                    ConvValue_L := StrReplace(ConvValue_R, 'e', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, 'E', 'E');
                    ConvValue_L := StrReplace(ConvValue_R, 'e', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, 'E', 'E');
                    ConvValue_L := StrReplace(ConvValue_R, 'ƒ', 'f');
                    ConvValue_L := StrReplace(ConvValue_R, 'g', 'g');
                    ConvValue_L := StrReplace(ConvValue_R, 'í', 'i');
                    ConvValue_L := StrReplace(ConvValue_R, 'Í', 'i');
                    ConvValue_L := StrReplace(ConvValue_R, 'ì', 'i');
                    ConvValue_L := StrReplace(ConvValue_R, 'î', 'i');
                    ConvValue_L := StrReplace(ConvValue_R, 'ï', 'i');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ï', 'I');
                    ConvValue_L := StrReplace(ConvValue_R, 'l', 'I');
                    ConvValue_L := StrReplace(ConvValue_R, 'L', 'L');
                    ConvValue_L := StrReplace(ConvValue_R, 'n', 'n');
                    ConvValue_L := StrReplace(ConvValue_R, 'l', 'w');
                    ConvValue_L := StrReplace(ConvValue_R, 'L', 'W');
                    ConvValue_L := StrReplace(ConvValue_R, 'N', 'N');
                    ConvValue_L := StrReplace(ConvValue_R, 'n', 'n');
                    ConvValue_L := StrReplace(ConvValue_R, 'ñ', 'n');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ñ', 'N');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'No');
                    ConvValue_L := StrReplace(ConvValue_R, 'º', '');
                    ConvValue_L := StrReplace(ConvValue_R, 'ó', 'o');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ó', 'O');
                    ConvValue_L := StrReplace(ConvValue_R, 'ò', 'o');
                    ConvValue_L := StrReplace(ConvValue_R, 'ô', 'o');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ô', 'O');
                    ConvValue_L := StrReplace(ConvValue_R, 'ö', 'oe');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ö', 'OE');
                    ConvValue_L := StrReplace(ConvValue_R, 'õ', 'o');
                    ConvValue_L := StrReplace(ConvValue_R, 'Õ', 'O');
                    ConvValue_L := StrReplace(ConvValue_R, 'o', 'o');
                    ConvValue_L := StrReplace(ConvValue_R, 'ø', 'oe');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ø', 'OE');
                    ConvValue_L := StrReplace(ConvValue_R, 'r', 'r');
                    ConvValue_L := StrReplace(ConvValue_R, 'R', 'R');
                    ConvValue_L := StrReplace(ConvValue_R, 's', 's');
                    ConvValue_L := StrReplace(ConvValue_R, 'S', 'S');
                    ConvValue_L := StrReplace(ConvValue_R, 'š', 's');
                    ConvValue_L := StrReplace(ConvValue_R, 'Š', 'S');
                    ConvValue_L := StrReplace(ConvValue_R, 's', 's');
                    ConvValue_L := StrReplace(ConvValue_R, 'S', 'S');
                    ConvValue_L := StrReplace(ConvValue_R, 'ß', 'ss');
                    ConvValue_L := StrReplace(ConvValue_R, 't', 't');
                    ConvValue_L := StrReplace(ConvValue_R, 'T', 'T');
                    ConvValue_L := StrReplace(ConvValue_R, '™', '(TM)');
                    ConvValue_L := StrReplace(ConvValue_R, 'ú', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ú', 'U');
                    ConvValue_L := StrReplace(ConvValue_R, 'ù', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, 'û', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, 'ü', 'ue');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ü', 'UE');
                    ConvValue_L := StrReplace(ConvValue_R, 'u', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, 'U', 'U');
                    ConvValue_L := StrReplace(ConvValue_R, 'u', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, 'u', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, 'U', 'U');
                    ConvValue_L := StrReplace(ConvValue_R, 'u', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, 'ý', 'y');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ý', 'Y');
                    ConvValue_L := StrReplace(ConvValue_R, 'ÿ', 'y');
                    ConvValue_L := StrReplace(ConvValue_R, 'z', 'z');
                    ConvValue_L := StrReplace(ConvValue_R, 'Z', 'Z');
                    ConvValue_L := StrReplace(ConvValue_R, 'z', 'z');
                    ConvValue_L := StrReplace(ConvValue_R, 'Z', 'Z');
                    ConvValue_L := StrReplace(ConvValue_R, 'ž', 'z');
                    ConvValue_L := StrReplace(ConvValue_R, 'Ž', 'Z');
                    ConvValue_L := StrReplace(ConvValue_R, 'a', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'B');
                    ConvValue_L := StrReplace(ConvValue_R, 'd', 'b');
                    ConvValue_L := StrReplace(ConvValue_R, 'e', 'g');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'E');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'N');
                    ConvValue_L := StrReplace(ConvValue_R, 'T', 'O');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'l');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'k');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'M');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'v');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'N');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'o');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'O');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'P');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'r');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'R');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'c');
                    ConvValue_L := StrReplace(ConvValue_R, 'S', 'S');
                    ConvValue_L := StrReplace(ConvValue_R, 't', 't');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'Y');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'a');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'A');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'b');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'B');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'w');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'W');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'g');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'G');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'd');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'D');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'E');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'e');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'E');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'je');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'JE');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'sch');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'SCH');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 's');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'S');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'i');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'I');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'i');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'I');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'ji');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'JI');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'j');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'J');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'k');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'K');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'l');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'L');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'm');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'M');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'n');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'N');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'o');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'O');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'p');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'P');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'r');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'R');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 's');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'S');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 't');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'T');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'u');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'U');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'f');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'F');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'ch');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'CH');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'z');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'Z');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'tsch');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'TSCH');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'sch');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'SCH');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'schtsch');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'SCHTSCH');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', '');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'ä');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'Ä');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'ju');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'JU');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'ja');
                    ConvValue_L := StrReplace(ConvValue_R, '?', 'JA');

                    ConvValue_R := CopyStr(ConvValue_L, 1, 50);
                end;
        //InterfaceType_P::GLS : ;
        end;
    end;

    procedure CheckMailAddr(MailInput_P: Text[80]) CheckedMail_R: Text[80]
    var
        EmailNotValidErr: Label 'E-Mail %1 is not valid.', Comment = '%1';
    begin
        if MailInput_P = '' then
            exit;
        CheckedMail_R := MailInput_P;
        CheckedMail_R := DelChr(CheckedMail_R, '=', ' ');
        if StrPos(CheckedMail_R, ';') > 0 then
            CheckedMail_R := CopyStr(CopyStr(CheckedMail_R, 1, StrPos(CheckedMail_R, ';') - 1), 1, 80);
        if StrPos(CheckedMail_R, ',') > 0 then
            CheckedMail_R := CopyStr(CopyStr(CheckedMail_R, 1, StrPos(CheckedMail_R, ',') - 1), 1, 80);
        if StrPos(CheckedMail_R, '@') = 0 then
            Error(EmailNotValidErr, CheckedMail_R);
        if StrPos(CopyStr(CheckedMail_R, StrPos(CheckedMail_R, '@') + 1), '.') = 0 then
            Error(EmailNotValidErr, CheckedMail_R);
    end;

    [Scope('OnPrem')]
    procedure GetShippingAgentPackageType(PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; var InterfaceType_P: Enum "BET FN Shipping Agent")
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
    begin
        if PackageHeaderArchive_PT."No." = '' then
            exit;

        PostedWhseShipmentHeader_LT.Reset();
        PostedWhseShipmentHeader_LT.SetRange("Whse. Shipment No.", PackageHeaderArchive_PT."Shipment No.");
        if not PostedWhseShipmentHeader_LT.FindFirst() then
            Clear(PostedWhseShipmentHeader_LT);

        if not ShippingAgent_LT.Get(PostedWhseShipmentHeader_LT."Shipping Agent Code") then
            Clear(ShippingAgent_LT);

        if not ShippingAgentServices_LT.Get(PostedWhseShipmentHeader_LT."Shipping Agent Service Code") then
            Clear(ShippingAgentServices_LT);

        InterfaceType_P := ShippingAgent_LT."BET FN Interface Type";
    end;

    [Scope('OnPrem')]
    procedure PackageHeaderArchivePrintDefaultLabel(PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; CheckPackageHeader_P: Boolean)
    var
        PackageArchiveLabel_LR: Report "BET FN FREE REPORT 1";
    begin
        if PackageHeaderArchive_PT."No." = '' then
            exit;

        if CheckPackageHeader_P then
            PackageHeaderArchive_PT.TestField("Package was weighted");

        PackageHeaderArchive_PT.Reset();
        PackageHeaderArchive_PT.SetRange("No.", PackageHeaderArchive_PT."No.");

        Clear(PackageArchiveLabel_LR);
        PackageArchiveLabel_LR.SetTableView(PackageHeaderArchive_PT);
        PackageArchiveLabel_LR.UseRequestPage(false);
        PackageArchiveLabel_LR.RunModal();
    end;

    local procedure CalcPackageTotalAmount(PackageHeader_PT: Record "BET FN Package Header") PackageTotalAmt_R: Decimal
    var
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.FindSet() then
            repeat
                if WarehouseShipmentLine_LT.Get(PackageLine_LT."Shipment No.", PackageLine_LT."Shipment Line No.") then
                    PackageTotalAmt_R += WarehouseShipmentLine_LT."BET FN Amount";
            until PackageLine_LT.Next() = 0;
    end;

    local procedure CalcPackageArchiveTotalAmount(PackageHeaderArchive_PT: Record "BET FN Package Header Archive") PackageTotalAmt_R: Decimal
    var
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
    begin
        PackageLineArchive_LT.Reset();
        PackageLineArchive_LT.SetRange("Document No.", PackageHeaderArchive_PT."No.");
        if PackageLineArchive_LT.FindSet() then
            repeat
                if PostedWhseShipmentLine_LT.Get(PackageHeaderArchive_PT."Posted Ship. No.", PackageLineArchive_LT."Shipment Line No.") then
                    PackageTotalAmt_R += PostedWhseShipmentLine_LT."BET FN Amount";
            until PackageLineArchive_LT.Next() = 0;
    end;

    local procedure GetShipmentNoByTracking(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary; TrackingId_P: Text): Text[30]
    var
        ShippingAgentTackingNo_LT: Record "BET FN Shipping Agent Trkg No";
    begin
        if not FindShippingAgentTrackingNo(ShippingAgentTackingNo_LT, TrackingId_P,
                                           SalBufferHeader_PTT, SalBufferLine_PTT) then
            Clear(ShippingAgentTackingNo_LT);
        exit(ShippingAgentTackingNo_LT."Shipment Number");
    end;

    local procedure FindShippingAgentTrackingNo(var ShippingAgentTackingNo_PT: Record "BET FN Shipping Agent Trkg No"; TrackingId_P: Text; var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary): Boolean
    begin
        ShippingAgentTackingNo_PT.Reset();
        ShippingAgentTackingNo_PT.SetCurrentKey("Tracking-ID", "Source No.", "Shipping Agent Code", "Source Document");
        ShippingAgentTackingNo_PT.SetRange("Shipping Agent Code", SalBufferHeader_PTT."Shipping Agent Code");
        ShippingAgentTackingNo_PT.SetRange("Tracking-ID", TrackingId_P);
        ShippingAgentTackingNo_PT.SetRange("Source Document", SalBufferLine_PTT."Source Document");
        ShippingAgentTackingNo_PT.SetRange("Source No.", SalBufferLine_PTT."Source No.");

        exit(ShippingAgentTackingNo_PT.FindLast());
    end;

    local procedure InsertShippingAgentTrackingNo(var ShippingAgentTackingNo_PT: Record "BET FN Shipping Agent Trkg No"; TrackingId_P: Text; var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        ShippingAgentTackingNo_PT.Init();
        ShippingAgentTackingNo_PT."Entry No." := 0;
        // autoincrement
        ShippingAgentTackingNo_PT."Source Document" := SalBufferLine_PTT."Source Document";
        ShippingAgentTackingNo_PT."Source No." := SalBufferLine_PTT."Source No.";
        ShippingAgentTackingNo_PT."Tracking-ID" := CopyStr(TrackingId_P, 1, 30);
        ShippingAgentTackingNo_PT."Shipment Number" := SalBufferLine_PTT."Response - Shipment Number";
        ShippingAgentTackingNo_PT."Shipping Agent Code" := SalBufferHeader_PTT."Shipping Agent Code";
        ShippingAgentTackingNo_PT."Shipping Agent Service Code" := SalBufferHeader_PTT."Shipping Agent Service Code";
        ShippingAgentTackingNo_PT."Shipment Date" := SalBufferHeader_PTT."Shipment Date";
        ShippingAgentTackingNo_PT."Timestamp Created" := CurrentDateTime();
        ShippingAgentTackingNo_PT.Insert();

    end;

    local procedure InsertShippingAgentTackingEvent(EntryNo_P: Integer; var ShippingAgentTackingEvent_PT: Record "BET FN Shipping Agent Trkg Evt"; var SalTracking_PTT: Record "BET FN Shipping Agt Trkg Buf" temporary)
    begin
        ShippingAgentTackingEvent_PT.Init();
        ShippingAgentTackingEvent_PT."Entry No." := EntryNo_P;
        ShippingAgentTackingEvent_PT."Line No." := SalTracking_PTT."Label Line No.";
        ShippingAgentTackingEvent_PT."Shipment Number" := SalTracking_PTT."Shipment Number";
        ShippingAgentTackingEvent_PT."Line No." := SalTracking_PTT."Tracking Line No.";
        ShippingAgentTackingEvent_PT."Tracking Status" := SalTracking_PTT."Tracking Status";
        ShippingAgentTackingEvent_PT."Tracking Date" := SalTracking_PTT."Tracking Date";
        ShippingAgentTackingEvent_PT."Tracking Time" := SalTracking_PTT."Tracking Time";
        ShippingAgentTackingEvent_PT."Tracking City" := SalTracking_PTT."Tracking City";
        ShippingAgentTackingEvent_PT."Tracking Country" := SalTracking_PTT."Tracking Country";
        ShippingAgentTackingEvent_PT."Tracking Recipient" := SalTracking_PTT."Tracking Recipient";
        ShippingAgentTackingEvent_PT."Tracking Recipient Descr." := SalTracking_PTT."Tracking Recipient Descr.";
        ShippingAgentTackingEvent_PT."Event Code" := SalTracking_PTT."Event Code";
        ShippingAgentTackingEvent_PT.Insert();

    end;

    local procedure ShippingAgentTackingNoSetDelivered(var ShippingAgentTackingNo_PT: Record "BET FN Shipping Agent Trkg No")
    begin
        // falls Überschneidungen in den Codes auftreten ggf. noch je Schnittstellenart prüfen
        ShippingAgentTackingNo_PT.Delivered :=
          ShippingAgentTackingNo_PT."Event Code" in ['DLVRD', 'OK', 'DELIVERED', 'D'];
    end;

    local procedure ShippingAgentTackingSetRecentEvent(var ShippingAgentTackingNo_PT: Record "BET FN Shipping Agent Trkg No"; ShippingAgentTackingEvent_PT: Record "BET FN Shipping Agent Trkg Evt")
    begin
        ShippingAgentTackingNo_PT."Tracking Status" := ShippingAgentTackingEvent_PT."Tracking Status";
        ShippingAgentTackingNo_PT."Tracking Date" := ShippingAgentTackingEvent_PT."Tracking Date";
        ShippingAgentTackingNo_PT."Tracking Time" := ShippingAgentTackingEvent_PT."Tracking Time";
        ShippingAgentTackingNo_PT."Tracking City" := ShippingAgentTackingEvent_PT."Tracking City";
        ShippingAgentTackingNo_PT."Tracking Country" := ShippingAgentTackingEvent_PT."Tracking Country";
        ShippingAgentTackingNo_PT."Tracking Recipient" := ShippingAgentTackingEvent_PT."Tracking Recipient";
        ShippingAgentTackingNo_PT."Tracking Recipient Descr." := ShippingAgentTackingEvent_PT."Tracking Recipient Descr.";
        ShippingAgentTackingNo_PT."Event Code" := ShippingAgentTackingEvent_PT."Event Code";

    end;

    local procedure GetSourceDocFromTrackingNo(ShippingAgentTackingNo_PT: Record "BET FN Shipping Agent Trkg No"; var SourceDoc_PV: Variant)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        SalesHeader_LT: Record "Sales Header";
    begin
        case ShippingAgentTackingNo_PT."Source Document" of
            ShippingAgentTackingNo_PT."Source Document"::"Whse. Shipment":
                begin
                    WarehouseShipmentHeader_LT.Get(ShippingAgentTackingNo_PT."Source No.");
                    SourceDoc_PV := WarehouseShipmentHeader_LT;
                end;
            ShippingAgentTackingNo_PT."Source Document"::"Pst. Whse. Shipment":
                begin
                    PostedWhseShipmentHeader_LT.Get(ShippingAgentTackingNo_PT."Source No.");
                    SourceDoc_PV := PostedWhseShipmentHeader_LT;
                end;
            ShippingAgentTackingNo_PT."Source Document"::Package:
                begin
                    PackageHeader_LT.Get(ShippingAgentTackingNo_PT."Source No.");
                    SourceDoc_PV := PackageHeader_LT;
                end;
            ShippingAgentTackingNo_PT."Source Document"::"Pack. Archive":
                begin
                    PackageHeaderArchive_LT.Get(ShippingAgentTackingNo_PT."Source No.");
                    SourceDoc_PV := PackageHeaderArchive_LT;
                end;
            ShippingAgentTackingNo_PT."Source Document"::"Sales Order":
                begin
                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, ShippingAgentTackingNo_PT."Source No.");
                    SourceDoc_PV := SalesHeader_LT;
                end;
            ShippingAgentTackingNo_PT."Source Document"::"Sales Return Order":
                begin
                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::"Return Order", ShippingAgentTackingNo_PT."Source No.");
                    SourceDoc_PV := SalesHeader_LT;
                end;
            else
                Clear(SourceDoc_PV);
        end;
    end;

    /// <summary>
    /// Sends a HTTP web request.
    /// </summary>
    /// <param name="Url">The URL of the web service.</param>
    /// <param name="RequestBody">The request content.</param>
    /// <param name="Response">The web response returned.</param>
    /// <param name="Username">The user name to authenticate.</param>
    /// <param name="Password">The credential of the user name.</param>
    /// <param name="BasicAuth">Whether to use basic authentication.</param>
    /// <param name="HttpMethod">The HTTP method.</param>
    /// <param name="TempRqstHdrValue"></param>
    /// <param name="ContentType">The content type of the web request.</param>
    /// <param name="ShowError">Whether to display errors.</param>
    /// <param name="ConvertCodePage">Whether to convert codepage.</param>
    /// <param name="WebRequestHost">The web request host.</param>
    /// <returns>TRUE if successful, FALSE on error.</returns>
    procedure SendHttpRequest(Url: Text; RequestBody: BigText; var Response: BigText; Username: Text[50]; Password: Text[30]; BasicAuth: Boolean; HttpMethod: Option GET,POST; var TempRqstHdrValue: Record "Name/Value Buffer" temporary; ContentType: Text; ShowError: Boolean; ConvertCodePage: Boolean; WebRequestHost: Text): Boolean
    var
        Uri: Codeunit "Uri";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        HttpClient: HttpClient;
        HttpContent: HttpContent;
        HttpRequestHeaders, HttpContentHeaders : HttpHeaders;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        InStream: InStream;
        OutStream: OutStream;
        JsonResponse: JsonObject;
        ResponseText: Text;
        Format1Lbl: Label '%1:%2', Locked = true;
        Format2Lbl: Label 'Basic %1', Locked = true;
        ErrorMsg: Label 'The web service returned an error message:\\Status code: %1\Description: %2', Comment = '%1: value of status code, %2: description';
    begin
        Clear(Response);
        LastHttpStatus_G := 0;
        if Url = '' then
            exit;

        if not (HttpMethod in [HttpMethod::GET, HttpMethod::POST]) then
            exit;

        TempBlob.CreateOutStream(OutStream);
        RequestBody.Write(OutStream);
        TempBlob.CreateInStream(InStream);
        HttpContent.WriteFrom(InStream);
        HttpContent.GetHeaders(HttpContentHeaders);
        HttpContentHeaders.Clear();

        HttpRequestMessage.SetRequestUri(Url);

        // if BasicAuth then
        //     if (Username <> '') and (Password <> '') then begin
        //         TempBlob.CreateOutStream(OutStream);
        //         OutStream.WriteText(StrSubstNo(Format1Lbl, Username, Password));
        //         TempBlob.CreateInStream(InStream);
        //         HttpHeaders.Add('Authorization', StrSubstNo(Format2Lbl, Base64Convert.ToBase64(InStream)));
        //     end;

        if ContentType <> '' then
            HttpContentHeaders.Add('Content-Type', ContentType);

        if TempRqstHdrValue.FindSet() then
            repeat
                HttpContentHeaders.Add(TempRqstHdrValue.Name, TempRqstHdrValue.Value);
            until TempRqstHdrValue.Next() = 0;

        case HttpMethod of
            HttpMethod::GET:
                HttpRequestMessage.Method('GET');
            HttpMethod::POST:
                begin
                    HttpRequestMessage.Method('POST');
                    // TempBlob.CreateInStream(InStream);
                    // RequestBody.Read(InStream);
                    // HttpContent.WriteFrom(InStream);
                end;
            else
                exit;
        end;

        HttpRequestMessage.Content := HttpContent;
        HttpClient.Send(HttpRequestMessage, HttpResponseMessage);

        if not HttpResponseMessage.IsSuccessStatusCode() then
            Error(ErrorMsg, HttpResponseMessage.HttpStatusCode(), HttpResponseMessage.ReasonPhrase());

        TempBlob.CreateInStream(InStream);
        HttpResponseMessage.Content().ReadAs(InStream);
        while not InStream.EOS() do begin
            InStream.ReadText(ResponseText);
            Message(ResponseText);
            Response.AddText(ResponseText);
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_DHL_Intra(URL_P: Text; RequestBody_P: BigText; var Response_P: BigText; User_P: Text[50]; Pwd_P: Text[30]; BasicAuth_P: Boolean; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        InStream_L: InStream;
        OutStream_L: OutStream;
        ResponseText_L: Text;
    begin
        Clear(Response_P);
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);

        Message('%1;%2', User_P, Pwd_P);

        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
                end;
        end;

        if User_P <> '' then
            HttpWebRequestMgt_LC.AddBasicAuthentication(User_P, Pwd_P);

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        // IF StatusCode <> 'OK' then begin
        //  IF ShowError_P THEN
        //    Error(Text002 + 'TODO....');
        //  exit(false);
        // end;

        // TODO: Error Code
        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        //  WebResponse.Close();
        //  IF ShowError_P THEN
        //    Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        //  exit(false);
        // end;
        //
        // IF WebResponse.ContentLength > 0 then begin
        //  ResponseStream := WebResponse.GetResponseStream;
        //
        //  CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        //  IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //    ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        //  ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //    ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        //  IF ConvertCodePage_P THEN
        //    StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer))
        //  ELSE
        //    StreamReader := StreamReader.StreamReader(ResponseStream);
        //  Response_P.AddText(StreamReader.ReadToEnd);
        //
        //  StreamReader.Close();
        //  ResponseStream.Close();
        //  StreamReader.Dispose();
        //  ResponseStream.Dispose();
        // end;
        //
        // WebResponse.Close();
        exit(true);
    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_DHL_Versenden(URL_P: Text; RequestBody_P: BigText; var Response_P: BigText; User_P: Text[50]; Pwd_P: Text[30]; BasicAuth_P: Boolean; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean; WebRequestHost_P: Text): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        OutStream_L: OutStream;
        InStream_L: InStream;
        ResponseText_L: Text;
    begin
        Clear(Response_P);
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);
        HttpWebRequestMgt_LC.AddSecurityProtocolTls12();


        // beterna KWE 12.07.19 - existiert nicht für HttpWebRequestMgt.
        // IF WebRequestHost_P <> '' THEN
        //  WebRequest.Host := WebRequestHost_P;





        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
                end;
        end;

        if User_P <> '' then
            HttpWebRequestMgt_LC.AddBasicAuthentication(User_P, Pwd_P);

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // WebResponse.Close();
        // IF ShowError_P THEN
        //  Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // exit(false);
        // end;
        //
        // //IF WebResponse.ContentLength > 0 then begin
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        // IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //  ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        // ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //  ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        // IF ConvertCodePage_P THEN
        //  StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer))
        // ELSE
        //  StreamReader := StreamReader.StreamReader(ResponseStream);
        // Response_P.AddText(StreamReader.ReadToEnd);
        //
        // StreamReader.Close();
        // ResponseStream.Close();
        // StreamReader.Dispose();
        // ResponseStream.Dispose();
        // //end;
        //
        // WebResponse.Close();
        exit(true);
    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRestRequest_DHL_Versenden(URL_P: Text; MsgType_P: Text; RequestParameter_P: Text; var Response_P: BigText; User_P: Text[50]; Pwd_P: Text[30]; BasicAuth_P: Boolean; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean; WebRequestHost_P: Text): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        OutStream_L: OutStream;
        InStream_L: InStream;
        ResponseText_L: Text;
    begin
        Clear(Response_P);
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        if MsgType_P <> '' then
            URL_P += '/' + MsgType_P;

        URL_P := URL_P + RequestParameter_P;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);
        HttpWebRequestMgt_LC.AddSecurityProtocolTls12();

        Message('%1: %2', User_P, Pwd_P);

        // beterna KWE 12.07.19 - existiert nicht für HttpWebRequestMgt.
        // IF WebRequestHost_P <> '' THEN
        //  WebRequest.Host := WebRequestHost_P;

        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(StrLen(RequestParameter_P));
                end;
        end;

        if User_P <> '' then
            HttpWebRequestMgt_LC.AddBasicAuthentication(User_P, Pwd_P);

        /*
        IF StrLen(RequestParameter_P) <> 0 then begin
        IF ContentType_P <> '' THEN
          WebRequest.ContentType(ContentType_P);
        WebRequest.ContentLength := StrLen(RequestParameter_P);
        RequestStream := WebRequest.GetRequestStream;
        RequestStream.Write(Encoding.UTF8.GetBytes(RequestParameter_P),0,StrLen(RequestParameter_P));
        RequestStream.Close();
        end;
        */

        if StrLen(RequestParameter_P) <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(StrLen(RequestParameter_P));
            TempBlob_LC.CreateOutStream(OutStream_L);
            OutStream_L.WriteText(RequestParameter_P);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // WebResponse.Close();
        // IF ShowError_P THEN
        //  Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // exit(false);
        // end;
        //
        // //IF WebResponse.ContentLength > 0 then begin
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        // IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //  ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        // ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //  ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        // IF ConvertCodePage_P THEN
        //  StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer))
        // ELSE
        //  StreamReader := StreamReader.StreamReader(ResponseStream);
        // Response_P.AddText(StreamReader.ReadToEnd);
        //
        // StreamReader.Close();
        // ResponseStream.Close();
        // StreamReader.Dispose();
        // ResponseStream.Dispose();
        // //end;
        //
        // WebResponse.Close();
        exit(true);

    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_DHL_Express(URL_P: Text; RequestBody_P: BigText; var Response_P: BigText; User_P: Text[50]; Pwd_P: Text[30]; BasicAuth_P: Boolean; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        OutStream_L: OutStream;
        InStream_L: InStream;
        ResponseText_L: Text;
    begin
        Clear(Response_P);
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);

        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
                end;
        end;

        if User_P <> '' then
            HttpWebRequestMgt_LC.AddBasicAuthentication(User_P, Pwd_P);

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // WebResponse.Close();
        // IF ShowError_P THEN
        //  Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // exit(false);
        // end;
        //
        // //IF WebResponse.ContentLength > 0 then begin
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        // IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //  ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        // ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //  ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        // IF ConvertCodePage_P THEN
        //  StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer))
        // ELSE
        //  StreamReader := StreamReader.StreamReader(ResponseStream);
        // Response_P.AddText(StreamReader.ReadToEnd);
        //
        // StreamReader.Close();
        // ResponseStream.Close();
        // StreamReader.Dispose();
        // ResponseStream.Dispose();
        // //end;
        //
        // WebResponse.Close();
        exit(true);
    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_UPS(URL_P: Text; RequestBody_P: BigText; var Response_P: BigText; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        OutStream_L: OutStream;
        InStream_L: InStream;
        ResponseText_L: Text;
    begin
        Clear(Response_P);
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);
        HttpWebRequestMgt_LC.AddSecurityProtocolTls12();

        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
                end;
        end;

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // WebResponse.Close();
        // IF ShowError_P THEN
        //  Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // exit(false);
        // end;
        //
        // //IF WebResponse.ContentLength > 0 then begin   UPS gibt leider keine Länge der Antwort zurück
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        // IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //  ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        // ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //  ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        // IF ConvertCodePage_P THEN
        //  StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer))
        // ELSE
        //  StreamReader := StreamReader.StreamReader(ResponseStream);
        // Response_P.AddText(StreamReader.ReadToEnd);
        //
        // StreamReader.Close();
        // ResponseStream.Close();
        // StreamReader.Dispose();
        // ResponseStream.Dispose();
        // //end;
        //
        // WebResponse.Close();
        exit(true);
    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_DPD_Cloud(URL_P: Text; RequestBody_P: BigText; var Response_P: BigText; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        OutStream_L: OutStream;
        InStream_L: InStream;
        ResponseText_L: Text;
    begin
        Clear(Response_P);
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);

        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
                end;
        end;

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // WebResponse.Close();
        // IF ShowError_P THEN
        //  Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // exit(false);
        // end;
        //
        // IF WebResponse.ContentLength > 0 then begin
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        // IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //  ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        // ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //  ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        // IF ConvertCodePage_P THEN
        //  StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer))
        // ELSE
        //  StreamReader := StreamReader.StreamReader(ResponseStream);
        // Response_P.AddText(StreamReader.ReadToEnd);
        //
        // StreamReader.Close();
        // ResponseStream.Close();
        // StreamReader.Dispose();
        // ResponseStream.Dispose();
        // end;
        //
        // WebResponse.Close();
        exit(true);
    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_DPD_Core(URL_P: Text; RequestBody_P: BigText; var Response_P: BigText; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        OutStream_L: OutStream;
        InStream_L: InStream;
        ResponseText_L: Text;
    begin
        Clear(Response_P);
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);

        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
                end;
        end;

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // WebResponse.Close();
        // IF ShowError_P THEN
        //  Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // exit(false);
        // end;
        //
        // //IF WebResponse.ContentLength > 0 then begin
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        // IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //  ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        // ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //  ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        // IF ConvertCodePage_P THEN
        //  StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer))
        // ELSE
        //  StreamReader := StreamReader.StreamReader(ResponseStream);
        // Response_P.AddText(StreamReader.ReadToEnd);
        //
        // StreamReader.Close();
        // ResponseStream.Close();
        // StreamReader.Dispose();
        // ResponseStream.Dispose();
        // //end;
        //
        // WebResponse.Close();
        exit(true);
    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_PostCh(URL_P: Text; RequestBody_P: BigText; var Response_P: BigText; User_P: Text[50]; Pwd_P: Text[30]; BasicAuth_P: Boolean; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        OutStream_L: OutStream;
        InStream_L: InStream;
        ResponseText_L: Text;
    begin
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);

        //   IF RqstHdrValue_PTT.FindSet() THEN
        //    REPEAT
        //      WebRequest.Headers.Add(RqstHdrValue_PTT.Name,RqstHdrValue_PTT.Value);
        //    until RqstHdrValue_PTT.Next() = 0;
        //WebRequest.TransferEncoding('chunked');

        // TODO beterna KWE 12.07.19 - SendChunked nicht vorhanden in HttpWebRequestMgt.
        //WebRequest.SendChunked(true);

        //  IF (RequestHeaderSingleValueName <> '') AND (RequestHeaderSingleValue <> '') THEN
        //   WebRequest.Headers.Add(RequestHeaderSingleValueName,RequestHeaderSingleValue);

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(0);
                end;
        end;

        if User_P <> '' then
            HttpWebRequestMgt_LC.AddBasicAuthentication(User_P, Pwd_P);

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.AddHeader('accept', 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8');
            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(ResponseText_L);
            Response_P.AddText(ResponseText_L);
        end;

        /*
        //
        Clear(RequestBody_L);
        RequestBody_L := SystemWebHttpUtility.UrlEncode(FORMAT(RequestBody_G));
        Bytes := Encoding.ASCII.GetBytes(FORMAT(RequestBody_L));
        RequestStream.Write(Bytes,0,Bytes.Length);
        //
        */

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // if not ShowError_P THEN
        //  Message(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // WebResponse.Close();
        // exit(false);
        // end;
        //
        // //IF WebResponse.ContentLength > 0 then begin        ... BEDAV BG BSF 12.0.2015 ... hat "0" obwohl Antwort enthalten
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // CompressionMode := 0; //0=CompressionMode.Decompress, 1=CompressionMode.Compress
        // IF (StrPos(LowerCase(WebResponse.ContentEncoding),'gzip') > 0) THEN
        //  ResponseStream := GZipStream.GZipStream(ResponseStream,CompressionMode)
        // ELSE IF (StrPos(LowerCase(WebResponse.ContentEncoding),'deflate') > 0) THEN
        //  ResponseStream := DeflateStream.DeflateStream(ResponseStream,CompressionMode);
        //
        // IF ConvertCodePage_P THEN
        //  StreamReader := StreamReader.StreamReader(ResponseStream)
        // ELSE
        //  StreamReader := StreamReader.StreamReader(ResponseStream,Encoding.GetEncoding(DotNetFunctions_LC.OEMCodePageServer));
        // Response_P.AddText(StreamReader.ReadToEnd);
        //
        // StreamReader.Close();
        // ResponseStream.Close();
        // StreamReader.Dispose();
        // ResponseStream.Dispose();
        // //end;                                               ... BEDAV BG BSF 12.0.2015 ... hat "0" obwohl Antwort enthalten
        //
        // WebResponse.Close();
        exit(true);

    end;

    [Scope('OnPrem')]
    [Obsolete('This procedure is obsolete. Use the procedure ''SendHttpRequest'' instead', '17.0')]
    procedure SendHttpRequestDotNet_Labelary(URL_P: Text; RequestBody_P: BigText; NewFilePath_P: Text; HttpMethod_P: Option GET,POST; var RqstHdrValue_PTT: Record "Name/Value Buffer" temporary; ContentType_P: Text; ShowError_P: Boolean; ConvertCodePage_P: Boolean): Boolean
    var
        TempBlob_LC: Codeunit "Temp Blob";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        DotNet_Uri_LC: Codeunit "BET FN DotNet Uri FN";
        FileMgt_LC: Codeunit "File Management";
        File_L: File;
        OutStream_L: OutStream;
        InStream_L: InStream;
        TempFileName_L: Text;
    begin
        LastHttpStatus_G := 0;
        if URL_P = '' then
            exit;

        if not (HttpMethod_P in [HttpMethod_P::GET, HttpMethod_P::POST]) then
            exit;

        DotNet_Uri_LC.EscapeUriString(URL_P);
        HttpWebRequestMgt_LC.Initialize(URL_P);

        if RqstHdrValue_PTT.FindSet() then
            repeat
                HttpWebRequestMgt_LC.AddHeader(RqstHdrValue_PTT.Name, RqstHdrValue_PTT.Value);
            until RqstHdrValue_PTT.Next() = 0;

        case HttpMethod_P of
            HttpMethod_P::GET:
                HttpWebRequestMgt_LC.SetMethod('GET');
            HttpMethod_P::POST:
                begin
                    HttpWebRequestMgt_LC.SetMethod('POST');
                    HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
                end;
        end;

        HttpWebRequestMgt_LC.AddHeader('accept', 'application/pdf');

        if RequestBody_P.Length() <> 0 then begin
            if ContentType_P <> '' then
                HttpWebRequestMgt_LC.SetContentType(ContentType_P);

            HttpWebRequestMgt_LC.SetContentLength(RequestBody_P.Length());
            TempBlob_LC.CreateOutStream(OutStream_L);
            RequestBody_P.Write(OutStream_L);
            HttpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        end;

        // TODO: WebResponse kann nicht über die MS Methoden abgefragt werden ...
        HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        HttpWebRequestMgt_LC.GetResponseStream(InStream_L);

        TempFileName_L := GetFileName(TemporaryPath(), 'NAV_ZPLCONV', 'TMP', true);
        File_L.Create(TempFileName_L);
        File_L.TextMode(false);
        File_L.CreateOutStream(OutStream_L);
        CopyStream(OutStream_L, InStream_L);
        File_L.Close();

        if GuiAllowed() then begin
            FileMgt_LC.DownloadToFile(TempFileName_L, NewFilePath_P);
            Erase(TempFileName_L);
        end else
            Rename(TempFileName_L, NewFilePath_P);

        // WebResponse := WebRequest.GetResponse;
        // HttpStatusCode := WebResponse.StatusCode;
        // LastHttpStatus_G := Convert.ToInt32(HttpStatusCode);
        // IF UpperCase(HttpStatusCode.ToString) <> 'OK' then begin
        // WebResponse.Close();
        // IF ShowError_P THEN
        //  Error(Text002 + ' ' + Format(LastHttpStatus_G) + ' ' + COPYSTR(WebResponse.StatusDescription,1,250) + '\');
        // exit(false);
        // end;
        //
        // ResponseStream := WebResponse.GetResponseStream;
        //
        // TempFileName_L := GetFileName(TEMPORARYPATH,'NAV_ZPLCONV','TMP',TRUE);
        // File_L.CREATE(TempFileName_L);
        // File_L.TEXTMODE(false);
        // File_L.CREATEOUTSTREAM(OutStream_L);
        // ResponseStream.CopyTo(OutStream_L);
        // File_L.Close();
        //
        // IF GUIALLOWED then begin
        // FileMgt_LC.DownloadToFile(TempFileName_L,NewFilePath_P);
        // ERASE(TempFileName_L);
        // END ELSE
        // RENAME(TempFileName_L,NewFilePath_P);
        //
        // ResponseStream.Close();
        // ResponseStream.Dispose();
        // WebResponse.Close();
        exit(true);
    end;

    procedure SetRequestHeaderValue(var HeaderValue_PTT: Record "Name/Value Buffer" temporary; Name_P: Text[250]; Value_P: Text[250])
    begin
        if (Name_P = '') or (Value_P = '') then
            exit;

        HeaderValue_PTT.Reset();
        if HeaderValue_PTT.FindLast() then;
        HeaderValue_PTT.Init();
        HeaderValue_PTT.ID := HeaderValue_PTT.ID + 1;
        HeaderValue_PTT.Name := Name_P;
        HeaderValue_PTT.Value := Value_P;
        HeaderValue_PTT.Insert();
    end;

    procedure GetLastHttpStatus(): Integer
    begin
        exit(LastHttpStatus_G);
    end;

    [Scope('OnPrem')]
    procedure SaveRequestToFile(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FileNamePart_P: Text; var RequestText_P: BigText; FileExt_P: Text; InterfaceType_P: Enum "BET FN Shipping Agent") FileName_R: Text[250]
    var
        TempBlob_LC: Codeunit "Temp Blob";
        InStream_L: InStream;
        InStream2_L: InStream;
        OutStream_L: OutStream;
        Count_L: Integer;
        Index_L: Integer;
        Line_L: Text;
        Value_L: Text;
        Indent_L: Text;
        Attributes_L: Text;
        LastUpdate_L: DateTime;
        Window_L: Dialog;
        SaveRequestLbl: Label 'Save request "%1"', Comment = '%1';
        FormatTxt: Label '<%1%2>', Comment = '%1 %2', Locked = true;
        Format2Txt: Label '</%1>', Comment = '%1', Locked = true;
        Format3Txt: Label '<%1%3>%2</%1>', Comment = '%1 %2 %3', Locked = true;
        Format4Txt: Label '<%1%2/>', Comment = '%1 %2', Locked = true;
    begin
        Clear(RequestText_P);
        FileName_R := '';
        if Buffer_PTT.IsEmpty() then
            exit;
        LastUpdate_L := CurrentDateTime();
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(SaveRequestLbl, Format(InterfaceType_P)) + '@1@@@@@@@@@@@@@@@@@@@@');
        Buffer_PTT.Reset();
        Buffer_PTT.FindFirst();
        while Buffer_PTT.FindSet() do begin
            FileName_R := GetFileName(TemporaryPath(), FileNamePart_P, FileExt_P, true);
            TempBlob_LC.CreateOutStream(OutStream_L);
            Count_L := Buffer_PTT.Count();
            repeat
                Index_L += 1;
                if GuiAllowed() and
                   (CurrentDateTime() - LastUpdate_L > 100) then begin
                    Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
                    LastUpdate_L := CurrentDateTime();
                end;
                Indent_L := GetIndent(Buffer_PTT);
                Attributes_L := GetAttributes(Buffer_PTT);
                if Buffer_PTT."Is big Value Node" then begin
                    Buffer_PTT.CalcFields(Buffer_PTT."Big Value");
                    Buffer_PTT."Big Value".CreateInStream(InStream2_L);
                    InStream2_L.ReadText(Value_L);
                end else
                    Value_L := Buffer_PTT.Value;
                case Buffer_PTT."Line Type" of
                    Buffer_PTT."Line Type"::Declaration:
                        Line_L := '<?xml version="1.0" encoding="UTF-8" standalone="no"?>';
                    Buffer_PTT."Line Type"::Start:
                        Line_L := Indent_L + StrSubstNo(FormatTxt, Buffer_PTT."Node Name", Attributes_L);
                    Buffer_PTT."Line Type"::"End":
                        Line_L := Indent_L + StrSubstNo(Format2Txt, Buffer_PTT."Node Name");
                    Buffer_PTT."Line Type"::Empty:
                        Line_L := Indent_L + StrSubstNo(Format4Txt, Buffer_PTT."Node Name", Attributes_L);
                    Buffer_PTT."Line Type"::Value:
                        Line_L := Indent_L + StrSubstNo(Format3Txt, Buffer_PTT."Node Name", Value_L, Attributes_L);
                    else
                        Line_L := '';
                end;
                OutStream_L.WriteText(XmlEncodeSpecialChars(Line_L));
            //OutStream_L.WRITETEXT(); // Fehler "Unexpected end of file" bei UPS Multipack - auch bei anderen Webservices benötigt ?
            until Buffer_PTT.Next() = 0;

            TempBlob_LC.CreateInStream(InStream_L);

            if SalSetup_PT."Archive Request Files" then
                DownloadFileFromStream(InStream_L, FileName_R);

            RequestText_P.Read(InStream_L);

            Buffer_PTT.DeleteAll();
            Buffer_PTT.Reset();
        end;
        if GuiAllowed() then
            Window_L.Close();

    end;

    [Scope('OnPrem')]
    procedure SaveRestRequestToFile(var Parameter_P: Text; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FileNamePart_P: Text; FileExt_P: Text; InterfaceType_P: Enum "BET FN Shipping Agent") FileName_R: Text[250]
    var
        TempBlob_LC: Codeunit "Temp Blob";
        InStream_L: InStream;
        OutStream_L: OutStream;
    begin
        if not SalSetup_PT."Archive Request Files" then
            exit;

        FileName_R := '';
        if Parameter_P = '' then
            exit;

        FileName_R := GetFileName(TemporaryPath(), FileNamePart_P, FileExt_P, true);

        TempBlob_LC.CreateOutStream(OutStream_L);
        OutStream_L.WriteText(XmlEncodeSpecialChars(Parameter_P));
        // OutStream_L.WriteLine(); // Fehler "Unexpected end of file" bei UPS Multipack - auch bei anderen Webservices benötigt ?

        if SalSetup_PT."Archive Request Files" then
            DownloadFileFromStream(InStream_L, FileName_R);
    end;

    procedure GetIndent(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary): Text
    begin
        exit(PadStr('', Buffer_PTT.Level * 2, ' '));
    end;

    procedure GetAttributes(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary) return: Text
    begin
        if Buffer_PTT."Attribute Count" > 0 then
            return := ' ' + Buffer_PTT."Attribute 1";
        if Buffer_PTT."Attribute Count" > 1 then
            return := return + ' ' + Buffer_PTT."Attribute 2";
        if Buffer_PTT."Attribute Count" > 2 then
            return := return + ' ' + Buffer_PTT."Attribute 3";
        if Buffer_PTT."Attribute Count" > 3 then
            return := return + ' ' + Buffer_PTT."Attribute 4";
        if Buffer_PTT."Attribute Count" > 4 then
            return := return + ' ' + Buffer_PTT."Attribute 5";
        if Buffer_PTT."Attribute Count" > 5 then
            return := return + ' ' + Buffer_PTT."Attribute 6";

    end;

    procedure StartNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Start, NodeName_P, '');
    end;

    procedure EndNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::"End", NodeName_P, '');
    end;

    procedure EmptyNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Empty, NodeName_P, '');
    end;

    procedure ValueNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250]; Value_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Value, NodeName_P, Value_P);
    end;

    procedure InsNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; LineType_P: Enum "BET FN Shipping Agent Label XML Line Type"; NodeName_P: Text[250]; Value_P: Text[250])
    var
        EntryNo_L: Integer;
        Level_L: Integer;
        OutStream_L: OutStream;
    begin
        Value_P := ConvertStr(Value_P, '&', 'u');

        Buffer_PTT.Reset();
        if Buffer_PTT.FindLast() then begin
            EntryNo_L := Buffer_PTT."Entry No.";
            Level_L := Buffer_PTT.Level;
            if Buffer_PTT."Line Type" = Buffer_PTT."Line Type"::Start then
                Level_L += 1;
        end;
        if LineType_P = Buffer_PTT."Line Type"::"End" then
            Level_L -= 1;

        if (LineType_P = Buffer_PTT."Line Type"::Value) and (Value_P = '') then
            LineType_P := Buffer_PTT."Line Type"::Empty;

        EntryNo_L += 1;
        Buffer_PTT.Init();
        Buffer_PTT."Entry No." := EntryNo_L;
        Buffer_PTT."Line Type" := LineType_P;
        Buffer_PTT."Node Name" := CopyStr(NodeName_P, 1, 50);
        Buffer_PTT.Level := Level_L;

        if StrLen(Value_P) > 250 then begin
            Buffer_PTT."Is big Value Node" := true;
            Buffer_PTT."Big Value".CreateOutStream(OutStream_L);
            OutStream_L.WriteText(Value_P);
        end else
            Buffer_PTT.Value := Value_P;

        Buffer_PTT.Insert();
    end;

    procedure SetAttrib(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NewAttribute_P: Text[250])
    var
        MaxAttributesErr: Label 'A maximum %1 attributes can be stored per node.\\ Node %2 \Attribute %3', Comment = '%1 %2 %3';
    begin
        case Buffer_PTT."Attribute Count" of
            0:
                Buffer_PTT."Attribute 1" := NewAttribute_P;
            1:
                Buffer_PTT."Attribute 2" := NewAttribute_P;
            2:
                Buffer_PTT."Attribute 3" := NewAttribute_P;
            3:
                Buffer_PTT."Attribute 4" := NewAttribute_P;
            4:
                Buffer_PTT."Attribute 5" := NewAttribute_P;
            5:
                Buffer_PTT."Attribute 6" := NewAttribute_P;
            else
                Error(MaxAttributesErr, Buffer_PTT."Attribute Count", Buffer_PTT."Node Name", NewAttribute_P);
        end;
        Buffer_PTT."Attribute Count" += 1;
        Buffer_PTT.Modify();
    end;

    procedure XmlEncodeSpecialChars(InputString_P: Text): Text
    var
        NewString_L: Text;
    begin
        NewString_L := InputString_P;
        NewString_L := XmlConvertStrings(NewString_L, '&nbsp;', ' ');
        NewString_L := XmlConvertStrings(NewString_L, 'ä', 'ae');
        NewString_L := XmlConvertStrings(NewString_L, 'ö', 'oe');
        NewString_L := XmlConvertStrings(NewString_L, 'ü', 'ue');
        NewString_L := XmlConvertStrings(NewString_L, 'Ä', 'Ae');
        NewString_L := XmlConvertStrings(NewString_L, 'Ö', 'Oe');
        NewString_L := XmlConvertStrings(NewString_L, 'Ü', 'Ue');
        NewString_L := XmlConvertStrings(NewString_L, 'ß', 'ss');
        exit(NewString_L);
    end;

    local procedure XmlConvertStrings(InputString_P: Text; FromString_P: Text[10]; ToString_P: Text[10]) OutputString: Text
    var
        Pos_L: Integer;
    begin
        if (InputString_P = '') or (FromString_P = '') or (ToString_P = '') then
            exit(InputString_P);

        Pos_L := StrPos(InputString_P, FromString_P);
        if (Pos_L = 0) or (Pos_L = StrPos(InputString_P, ToString_P)) then
            exit(InputString_P)
        else begin
            while Pos_L > 0 do begin
                if Pos_L > 1 then
                    OutputString := OutputString + CopyStr(InputString_P, 1, Pos_L - 1) + ToString_P
                else
                    OutputString := OutputString + ToString_P;

                //Der Ausgangs-String muss schrittweise abgebaut werden, da der "FromString" im "ToString" enthalten sein kann.
                if Pos_L < StrLen(InputString_P) then
                    InputString_P := CopyStr(InputString_P, Pos_L + StrLen(FromString_P))
                else
                    InputString_P := '';

                Pos_L := StrPos(InputString_P, FromString_P);
            end;
            if InputString_P <> '' then
                OutputString := OutputString + InputString_P;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckBufferHeader(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; ShowError_P: Boolean): Boolean
    var
        ShippingAgent_LT: Record "Shipping Agent";
        StreetNo_L: Text;
        UnknownCodeForErr: Label 'Unknown code %1 %2 for %3.', Comment = '%1 %2 %3';
        UnknownProductCodeErr: Label 'Unknown product code %1.', Comment = '%1';
        UnknownReturnProductCodeErr: Label 'Unknown return product code %1.', Comment = '%1';
    begin
        ShippingAgent_LT.Get(SalBufferHeader_PTT."Shipping Agent Code");
        if ShippingAgent_LT."BET FN Interface Type" = ShippingAgent_LT."BET FN Interface Type"::Default then begin
            if ShowError_P then
                ShippingAgent_LT.TestField("BET FN Interface Type");
            exit(false);
        end;

        SalBufferHeader_PTT."Interface Type" := ShippingAgent_LT."BET FN Interface Type";
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::"DHL Intraship":
                begin
                    StreetNo_L := SalBufferHeader_PTT."To Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."To Address", StreetNo_L);
                    SalBufferHeader_PTT."To Street No." := CopyStr(StreetNo_L, 1, 30);
                    StreetNo_L := SalBufferHeader_PTT."From Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."From Address", StreetNo_L);
                    SalBufferHeader_PTT."From Street No." := CopyStr(StreetNo_L, 1, 30);

                    if not (SalBufferHeader_PTT."DHL ProductCode" in ['BPI', 'EPI', 'EPN', 'EUP', 'EXI', 'EXP', 'OFP', 'RPN', '']) then begin
                        if ShowError_P then
                            Error(UnknownProductCodeErr, SalBufferHeader_PTT."DHL ProductCode");
                        exit(false);
                    end;
                    if SalBufferHeader_PTT."DHL ProductCode" = 'EPI' then
                        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."To Contact");
                end;

            SalBufferHeader_PTT."Interface Type"::"DHL Shipping":
                begin
                    StreetNo_L := SalBufferHeader_PTT."To Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."To Address", StreetNo_L);
                    SalBufferHeader_PTT."To Street No." := CopyStr(StreetNo_L, 1, 30);
                    StreetNo_L := SalBufferHeader_PTT."From Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."From Address", StreetNo_L);
                    SalBufferHeader_PTT."From Street No." := CopyStr(StreetNo_L, 1, 30);

                    SalBufferHeader_PTT."To Name" := ConvChar(SalBufferHeader_PTT."To Name", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To Name 2" := ConvChar(SalBufferHeader_PTT."To Name 2", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To Contact" := ConvChar(SalBufferHeader_PTT."To Contact", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To Address" := ConvChar(SalBufferHeader_PTT."To Address", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To Address 2" := ConvChar(SalBufferHeader_PTT."To Address 2", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To City" := CopyStr(ConvChar(SalBufferHeader_PTT."To City", SalBufferHeader_PTT."Interface Type"), 1, 30);

                    if SalBufferHeader_PTT."DHL Retoure" then begin
                        if not (SalBufferHeader_PTT."DHL ProductCode" in ['V01PAK', 'V06PAK', 'V86PARCEL', 'V87PARCEL']) then begin
                            if ShowError_P then
                                Error(UnknownReturnProductCodeErr, SalBufferHeader_PTT."DHL ProductCode");
                            exit(false);
                        end;
                        case SalBufferHeader_PTT."DHL ProductCode" of
                            'V01PAK', 'V06PAK':
                                SalBufferHeader_PTT."DHL Verfahren" := '07';
                            'V86PARCEL', 'V87PARCEL':
                                SalBufferHeader_PTT."DHL Verfahren" := '83';
                        end;
                    end else begin
                        if not (SalBufferHeader_PTT."DHL ProductCode" in ['V01PAK', 'V01PRIO', 'V06PAK', 'V53WPAK', 'V54EPAK', 'V55PAK',
                                                      'V06TG', 'V06WZ', 'V86PARCEL', 'V87PARCEL', 'V82PARCEL']) then begin
                            if ShowError_P then
                                Error(UnknownProductCodeErr, SalBufferHeader_PTT."DHL ProductCode");
                            exit(false);
                        end;
                        case SalBufferHeader_PTT."DHL ProductCode" of
                            'V01PAK', 'V01PRIO', 'V06TG', 'V06WZ':
                                SalBufferHeader_PTT."DHL Verfahren" := '01';
                            'V06PAK':
                                SalBufferHeader_PTT."DHL Verfahren" := '06';
                            'V53WPAK':
                                SalBufferHeader_PTT."DHL Verfahren" := '53';
                            'V54EPAK':
                                SalBufferHeader_PTT."DHL Verfahren" := '54';
                            'V55PAK':
                                SalBufferHeader_PTT."DHL Verfahren" := '55';
                            'V86PARCEL', 'V82PARCEL':
                                SalBufferHeader_PTT."DHL Verfahren" := '82';
                            'V87PARCEL':
                                SalBufferHeader_PTT."DHL Verfahren" := '86';
                        end;
                    end;
                end;
            // beterna bsf 02.10.2018...
            SalBufferHeader_PTT."Interface Type"::"DHL Express":
                begin
                    GlobalLineSpacer_G := 1;
                    // Rückgabe von DHL Express liefert nicht die Zeilennr. sondern zählt selbst von 1,2,3... hoch :-<
                    //GetStreetNumber("To Address"  ,"To Street No.");
                    //GetStreetNumber("From Address","From Street No.");
                    if not (SalBufferHeader_PTT."DHL Express Service Type" in ['I', 'O', '1', 'N', 'X', 'D', 'K', 'L', 'T', 'U', 'E', 'M', 'Y', 'P', 'W', 'H']) then begin
                        if ShowError_P then
                            Error(UnknownProductCodeErr, SalBufferHeader_PTT."DHL ProductCode");
                        exit(false);
                    end;
                    if SalBufferHeader_PTT.Incoterm = '' then
                        SalBufferHeader_PTT.Incoterm := 'DAP';
                end;
            // ...beterna bsf 02.10.2018
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    GetPhoneExt(SalBufferHeader_PTT."From Phone", SalBufferHeader_PTT."From Phone Ext.", 15, 4);
                    GetPhoneExt(SalBufferHeader_PTT."To Phone", SalBufferHeader_PTT."To Phone Ext.", 15, 4);
                    SalBufferHeader_PTT."To Post Code" := DelChr(SalBufferHeader_PTT."To Post Code", '=', ' ');
                    // UPS verträgt keine Leerzeichen in der PLZ z.B. GB und NL
                    SalBufferHeader_PTT."From Name" := ConvChar(SalBufferHeader_PTT."From Name", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."From Name 2" := ConvChar(SalBufferHeader_PTT."From Name 2", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To Name" := ConvChar(SalBufferHeader_PTT."To Name", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To Name 2" := ConvChar(SalBufferHeader_PTT."To Name 2", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."To Contact" := ConvChar(SalBufferHeader_PTT."To Contact", SalBufferHeader_PTT."Interface Type");
                    SalBufferHeader_PTT."From Name" := CopyStr(XmlEncodeSpecialChars(SalBufferHeader_PTT."From Name"), 1, 50);
                    SalBufferHeader_PTT."From Name 2" := CopyStr(XmlEncodeSpecialChars(SalBufferHeader_PTT."From Name 2"), 1, 50);
                    SalBufferHeader_PTT."To Name" := CopyStr(XmlEncodeSpecialChars(SalBufferHeader_PTT."To Name"), 1, 50);
                    SalBufferHeader_PTT."To Name 2" := CopyStr(XmlEncodeSpecialChars(SalBufferHeader_PTT."To Name 2"), 1, 50);
                    if StrLen(SalBufferHeader_PTT."From Name") > 35 then
                        SalBufferHeader_PTT."From Name" := CopyStr(SalBufferHeader_PTT."From Name", 1, 35);
                    if StrLen(SalBufferHeader_PTT."From Name 2") > 35 then
                        SalBufferHeader_PTT."From Name 2" := CopyStr(SalBufferHeader_PTT."From Name 2", 1, 35);
                    if StrLen(SalBufferHeader_PTT."From Phone" + SalBufferHeader_PTT."From Phone Ext.") > 15 then
                        SalBufferHeader_PTT."From Phone" := DelChr(SalBufferHeader_PTT."From Phone", '=', ' ');
                    if StrLen(SalBufferHeader_PTT."To Phone" + SalBufferHeader_PTT."To Phone Ext.") > 15 then
                        SalBufferHeader_PTT."To Phone" := DelChr(SalBufferHeader_PTT."To Phone", '=', ' ');
                    if StrLen(SalBufferHeader_PTT."From Phone" + SalBufferHeader_PTT."From Phone Ext.") > 15 then
                        SalBufferHeader_PTT."From Phone" := DelChr(SalBufferHeader_PTT."From Phone", '=', '()');
                    if StrLen(SalBufferHeader_PTT."To Phone" + SalBufferHeader_PTT."To Phone Ext.") > 15 then
                        SalBufferHeader_PTT."To Phone" := DelChr(SalBufferHeader_PTT."To Phone", '=', '()');
                    if StrLen(SalBufferHeader_PTT."To Name") > 35 then
                        SalBufferHeader_PTT."To Name" := CopyStr(SalBufferHeader_PTT."To Name", 1, 35);
                    if StrLen(SalBufferHeader_PTT."To Name 2") > 35 then
                        SalBufferHeader_PTT."To Name 2" := CopyStr(SalBufferHeader_PTT."To Name 2", 1, 35);
                    if not CheckBufferFieldLenHeader(SalBufferHeader_PTT, ShowError_P) then
                        exit(false);
                    if not (SalBufferHeader_PTT."UPS Service Code" in ['01', '02', '03', '07', '08', '11', '12', '13', '14', '54', '59', '65',
                                                   'M2', 'M3', 'M4', 'M5', 'M6',
                                                   '70', '82', '83', '84', '85', '86', '96']) then begin
                        if ShowError_P then
                            Error(UnknownProductCodeErr, SalBufferHeader_PTT."UPS Service Code");
                        exit(false);
                    end;
                    if SalBufferHeader_PTT."UPS Return Shipment" then begin
                        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."UPS Ret. Ship. Code");
                        if not (SalBufferHeader_PTT."UPS Ret. Ship. Code" in ['2', '3', '5', '8', '9', '10', '11', '12', '13', '14', '15', '16', '17', '18', '19', '20']) then begin
                            if ShowError_P then
                                Error(UnknownCodeForErr, SalBufferHeader_PTT.FieldCaption(SalBufferHeader_PTT."UPS Ret. Ship. Code"), SalBufferHeader_PTT."UPS Ret. Ship. Code", Format(SalBufferHeader_PTT."Interface Type"));
                            exit(false);
                        end;
                    end;
                end;

            SalBufferHeader_PTT."Interface Type"::"DPD Core":
                begin
                    if SalBufferHeader_PTT."To Country/Region Code" = '' then
                        SalBufferHeader_PTT."To Country/Region Code" := 'DE';
                    if SalBufferHeader_PTT."From Country/Region Code" = '' then
                        SalBufferHeader_PTT."From Country/Region Code" := 'DE';

                    StreetNo_L := SalBufferHeader_PTT."To Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."To Address", StreetNo_L);
                    SalBufferHeader_PTT."To Street No." := CopyStr(StreetNo_L, 1, 30);
                    StreetNo_L := SalBufferHeader_PTT."From Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."From Address", StreetNo_L);
                    SalBufferHeader_PTT."From Street No." := CopyStr(StreetNo_L, 1, 30);

                    if SalBufferHeader_PTT."To Address 2" <> '' then
                        SalBufferHeader_PTT."To Address" :=
                          CopyStr(SalBufferHeader_PTT."To Address" + ' ' + SalBufferHeader_PTT."To Address 2", 1, 35);
                    if SalBufferHeader_PTT."From Address 2" <> '' then
                        SalBufferHeader_PTT."From Address" :=
                          CopyStr(SalBufferHeader_PTT."From Address" + ' ' + SalBufferHeader_PTT."From Address 2", 1, 35);
                    if SalBufferHeader_PTT."COD Amount" > 0 then begin
                        // Nachnahme
                        SalBufferHeader_PTT."Is COD" := true;
                        SalBufferHeader_PTT."DPD Complete Delivery" := true;
                    end;
                    SalBufferHeader_PTT."DPD Shop Del./Ret." := LowerCase(SalBufferHeader_PTT."DPD Ship. Service") in ['shop_delivery', 'shop_return'];
                    SalBufferHeader_PTT."DPD Predict" := LowerCase(SalBufferHeader_PTT."DPD Ship. Service") in ['classic_predict', 'Classic_Predict'];
                    SalBufferHeader_PTT."DPD COD" :=
                      LowerCase(SalBufferHeader_PTT."DPD Ship. Service") in ['classic_cod', 'classic_cod_predict', 'express_830_cod', 'express_10_cod', 'express_12_cod', 'express_18_cod'];
                    SalBufferHeader_PTT."DPD Return" := LowerCase(SalBufferHeader_PTT."DPD Ship. Service") in ['shop_return', 'classic_return'];
                    // freigeschaltete/konfigurierte Produkte: Classic; E8 - E18; Express; Nachnahme; Samstag; Unfrei; Predict; Retoure; Paketshop Zustellung; Reifen
                    case LowerCase(SalBufferHeader_PTT."DPD Ship. Service") of
                        'classic', 'classic_predict', 'classic_cod', 'classic_cod_predict', 'classic_return':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'CL';
                        // DPD CLASSIC
                        'express_830', 'express_830_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'E830';
                        // DPD 8:30
                        'express_10', 'express_10_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'E10';
                        // DPD 10:00
                        'express_12', 'express_12_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'E12';
                        // DPD 12:00
                        'express_18', 'express_18_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'E18';
                        // DPD 18:00
                        'express':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'IE2';
                        // DPD EXPRESS
                        'parcelletter':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'PL';
                        // DPD PARCELLetter
                        'parcelletterplus':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'PL+';
                        // DPD PARCELLetterPlus
                        'mail':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'MAIL';
                        // DPD International Mail
                        else
                            if ShowError_P then
                                Error(UnknownProductCodeErr, SalBufferHeader_PTT."DPD Ship. Service");
                            exit(false);
                    end;
                    if SalBufferHeader_PTT."Is COD" then begin
                        if SalBufferHeader_PTT."COD Payment Type" = '' then
                            SalBufferHeader_PTT."COD Payment Type" := '0';
                        // Cash
                        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."COD Amount");
                        case LowerCase(SalBufferHeader_PTT."COD Payment Type") of
                            'cash', '0':
                                SalBufferHeader_PTT."COD Payment Type" := '0';
                            'crossed cheque',
                          'cheque', '1':
                                SalBufferHeader_PTT."COD Payment Type" := '1';
                            else
                                if ShowError_P then
                                    Error(UnknownCodeForErr, SalBufferHeader_PTT.FieldCaption(SalBufferHeader_PTT."COD Payment Type"), SalBufferHeader_PTT."COD Payment Type", Format(SalBufferHeader_PTT."Interface Type"));
                                exit(false);
                        end;
                    end;
                end;

            SalBufferHeader_PTT."Interface Type"::"DPD Cloud":
                begin
                    StreetNo_L := SalBufferHeader_PTT."To Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."To Address", StreetNo_L);
                    SalBufferHeader_PTT."To Street No." := CopyStr(StreetNo_L, 1, 30);
                    StreetNo_L := SalBufferHeader_PTT."From Street No.";
                    GetStreetNumber(SalBufferHeader_PTT."From Address", StreetNo_L);
                    SalBufferHeader_PTT."From Street No." := CopyStr(StreetNo_L, 1, 30);
                    if SalBufferHeader_PTT."To Country/Region Code" in ['USA', 'CAN', 'US', 'CA'] then begin
                        if ShowError_P then
                            SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."To County");
                        exit(false);
                    end;
                    case LowerCase(SalBufferHeader_PTT."DPD Ship. Service") of
                        'classic':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Classic';
                        'classic_predict':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Classic_Predict';
                        'classic_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Classic_COD';
                        'classic_cod_predict':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Classic_COD_Predict';
                        'shop_delivery':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Shop_Delivery';
                        'shop_return':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Shop_Return';
                        'classic_return':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Classic_Return';
                        'express_830':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_830';
                        'express_830_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_830_COD';
                        'express_10':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_10';
                        'express_10_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_10_COD';
                        'express_12':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_12';
                        'express_12_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_12_COD';
                        'express_18':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_18';
                        'express_18_cod':
                            SalBufferHeader_PTT."DPD Ship. Service" := 'Express_18_COD';
                        else
                            if ShowError_P then
                                Error(UnknownProductCodeErr, SalBufferHeader_PTT."DPD Ship. Service");
                            exit(false);
                    end;
                    if SalBufferHeader_PTT."Is COD" then begin
                        if SalBufferHeader_PTT."COD Payment Type" = '' then
                            SalBufferHeader_PTT."COD Payment Type" := 'Cash';
                        SalBufferHeader_PTT.TestField(SalBufferHeader_PTT."COD Amount");
                        case LowerCase(SalBufferHeader_PTT."COD Payment Type") of
                            'cash':
                                SalBufferHeader_PTT."COD Payment Type" := 'Cash';
                            'cheque':
                                SalBufferHeader_PTT."COD Payment Type" := 'Cheque';
                            else
                                if ShowError_P then
                                    Error(UnknownCodeForErr, SalBufferHeader_PTT.FieldCaption(SalBufferHeader_PTT."COD Payment Type"), SalBufferHeader_PTT."COD Payment Type", Format(SalBufferHeader_PTT."Interface Type"));
                                exit(false);
                        end;
                    end;
                end;
            SalBufferHeader_PTT."Interface Type"::"Swiss Post":
                begin
                    SalBufferHeader_PTT."From Phone" := DelChr(SalBufferHeader_PTT."From Phone", '=', '-,./\|');
                    SalBufferHeader_PTT."To Phone" := DelChr(SalBufferHeader_PTT."To Phone", '=', '-,./\|');
                    //IF COPYSTR(SalBufferHeader_PTT."From Phone" , 1, 1) NOT in ['0','7']
                end;

        end;

        SalBufferHeader_PTT.Modify();
        exit(true);

    end;

    [Scope('OnPrem')]
    procedure CheckBufferLine(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary; ShowError_P: Boolean): Boolean
    var
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        UnknownCodeErr: Label 'Unknown code %1 %2 for %3.', Comment = '%1 %2 %3';
        MaxAllowedPerPackageErr: Label 'For interface %1 maximum %2 %3 allowed per package.', Comment = '%1 %2 %3';
    begin
        // Allgemeine Prüfungen unabhängig vom Interface Typ......................
        if SalBufferLine_PTT."Parcel Content" = '' then begin
            SalSetup_LT.Get();
            SalSetup_LT.TestField("Goods Description");
            SalBufferLine_PTT."Parcel Content" := SalSetup_LT."Goods Description";
        end;
        // Prüfungen je Interface Typ......................
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::"DHL Intraship":
                begin
                    if SalBufferLine_PTT."Pack. Weight" = 0 then begin
                        // DHL kann nur KG
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DHL Intras. Def. Pack. Weight");
                        SalBufferLine_PTT."Pack. Weight" := SalSetup_LT."DHL Intras. Def. Pack. Weight";
                        // DHL benötigt das/irgendein Paketgewicht
                    end;
                    if SalBufferLine_PTT."Pack. Weight" > 31.5 then begin
                        if ShowError_P then
                            Error(MaxAllowedPerPackageErr, Format(SalBufferHeader_PTT."Interface Type"), 31.5, 'KG');
                        exit(false);
                    end;
                end;
            SalBufferHeader_PTT."Interface Type"::"DHL Shipping":
                begin
                    if SalBufferLine_PTT."Pack. Weight" = 0 then begin
                        // DHL kann nur KG
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DHL Shipping Def. Pack. Weight");
                        SalBufferLine_PTT."Pack. Weight" := SalSetup_LT."DHL Shipping Def. Pack. Weight";
                        // DHL benötigt das/irgendein Paketgewicht
                    end;
                    if SalBufferLine_PTT."Pack. Weight" > 31.5 then begin
                        if ShowError_P then
                            Error(MaxAllowedPerPackageErr, Format(SalBufferHeader_PTT."Interface Type"), 31.5, 'KG');
                        exit(false);
                    end;
                end;
            // beterna bsf 02.10.2018...
            SalBufferHeader_PTT."Interface Type"::"DHL Express":
                begin
                    if SalBufferLine_PTT."Pack. Weight" = 0 then begin
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DHL Express def. Pack. Weight");
                        SalBufferLine_PTT."Pack. Weight" := SalSetup_LT."DHL Express def. Pack. Weight";
                    end;
                    if SalBufferLine_PTT."Pack. Length" = 0 then begin
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DHL Express Def. Pack. Length");
                        SalBufferLine_PTT."Pack. Length" := SalSetup_LT."DHL Express Def. Pack. Length";
                    end;
                    if SalBufferLine_PTT."Pack. Width" = 0 then begin
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DHL Express Def. Pack. Width");
                        SalBufferLine_PTT."Pack. Width" := SalSetup_LT."DHL Express Def. Pack. Width";
                    end;
                    if SalBufferLine_PTT."Pack. Height" = 0 then begin
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DHL Express Def. Pack. Height");
                        SalBufferLine_PTT."Pack. Height" := SalSetup_LT."DHL Express Def. Pack. Height";
                    end;
                end;
            // ...beterna bsf 02.10.2018
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    if SalBufferLine_PTT."Pack. Weight" = 0 then begin
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("UPS def. Pack. Weight");
                        SalBufferLine_PTT."Pack. Weight" := SalSetup_LT."UPS def. Pack. Weight";
                        // UPS benötigt das/irgendein Paketgewicht
                        SalBufferLine_PTT."Weight UoM" := 'KGS';
                        // UPS kann auch LBS
                    end;
                    // Umrechnung Pfund - ggf. abhängig von Einrichtung bei Versand aus USA
                    //"Pack. Weight" := Round("Pack. Weight" * 2.20462,0.01,'=');
                    //"Weight UoM"   := 'LBS';
                    if SalBufferLine_PTT."UPS Packaging Code" = '' then
                        SalBufferLine_PTT."UPS Packaging Code" := '02';
                    // Customer Supplied Package
                    if not (SalBufferLine_PTT."UPS Packaging Code" in ['01', '02', '03', '04', '21', '24', '25', '30',
                                                     '2a', '2b', '2c',
                                                     '56', '57', '58', '59', '60', '61', '62', '63', '64', '65', '66', '67']) then begin
                        if ShowError_P then
                            Error(UnknownCodeErr, SalBufferLine_PTT.FieldCaption(SalBufferLine_PTT."UPS Packaging Code"), SalBufferLine_PTT."UPS Packaging Code", Format(SalBufferHeader_PTT."Interface Type"));
                        exit(false);
                    end;
                    if SalBufferLine_PTT."Weight UoM" = '' then
                        SalBufferLine_PTT."Weight UoM" := 'KGS';
                    if SalBufferLine_PTT."Pack. Dim.  UoM" = '' then
                        SalBufferLine_PTT."Pack. Dim.  UoM" := 'CM';
                    if not (SalBufferLine_PTT."Pack. Dim.  UoM" in ['IN', 'CM', '00', '01']) then
                        if ShowError_P then
                            Error(UnknownCodeErr, SalBufferLine_PTT.FieldCaption(SalBufferLine_PTT."Pack. Dim.  UoM"), SalBufferLine_PTT."Pack. Dim.  UoM", Format(SalBufferHeader_PTT."Interface Type"));
                    exit(false);
                    // if not ("Weight UoM" in ['LBS', 'KGS', 'OZS']) then
                    //     if ShowError_P then
                    //         Error(UnknownCodeErr, FieldCaption("Weight UoM"), "Weight UoM", Format(SalBufferHeader_PTT."Interface Type"));
                    //     exit(false);
                end;
            SalBufferHeader_PTT."Interface Type"::"DPD Cloud":
                begin
                    if SalBufferLine_PTT."Pack. Weight" = 0 then begin
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DPD Cloud def. Pack. Weight");
                        SalBufferLine_PTT."Pack. Weight" := SalSetup_LT."DPD Cloud def. Pack. Weight";
                        // DPD benötigt das/irgendein Paketgewicht
                    end;
                    if SalBufferLine_PTT."Pack. Weight" > 31.5 then begin
                        if ShowError_P then
                            Error(MaxAllowedPerPackageErr, Format(SalBufferHeader_PTT."Interface Type"), 31.5, 'KG');
                        exit(false);
                    end;
                end;
            SalBufferHeader_PTT."Interface Type"::"DPD Core":
                begin
                    if SalBufferLine_PTT."Pack. Weight" = 0 then begin
                        SalSetup_LT.Get();
                        SalSetup_LT.TestField("DPD Core def. Pack. Weight");
                        SalBufferLine_PTT."Pack. Weight" := SalSetup_LT."DPD Core def. Pack. Weight";
                        // DPD benötigt das/irgendein Paketgewicht
                    end;
                    if SalBufferLine_PTT."Pack. Weight" > 31.5 then begin
                        if ShowError_P then
                            Error(MaxAllowedPerPackageErr, Format(SalBufferHeader_PTT."Interface Type"), 31.5, 'KG');
                        exit(false);
                    end;
                end;
            // beterna YB 01.09.17 ...
            SalBufferHeader_PTT."Interface Type"::"Swiss Post":
                if SalBufferLine_PTT."Pack. Weight" = 0 then begin
                    SalSetup_LT.Get();
                    SalSetup_LT.TestField("PCH def. Pack. Weight");
                    SalBufferLine_PTT."Pack. Weight" := SalSetup_LT."PCH def. Pack. Weight";
                end;
        // ... beterna YB 01.09.17
        end;

        SalBufferLine_PTT.Modify();
        exit(true);

    end;

    local procedure CheckBufferFieldLenHeader(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; ShowError_P: Boolean): Boolean
    begin
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    if not CheckFieldLen(SalBufferHeader_PTT, SalBufferHeader_PTT.FieldCaption(SalBufferHeader_PTT."From Phone"), SalBufferHeader_PTT."From Phone", 15, ShowError_P) then
                        exit(false);
                    if not CheckFieldLen(SalBufferHeader_PTT, SalBufferHeader_PTT.FieldCaption(SalBufferHeader_PTT."To Phone"), SalBufferHeader_PTT."To Phone", 15, ShowError_P) then
                        exit(false);
                    if not CheckFieldLen(SalBufferHeader_PTT, SalBufferHeader_PTT.FieldCaption(SalBufferHeader_PTT."From Phone Ext."), SalBufferHeader_PTT."From Phone Ext.", 4, ShowError_P) then
                        exit(false);
                    if not CheckFieldLen(SalBufferHeader_PTT, SalBufferHeader_PTT.FieldCaption(SalBufferHeader_PTT."To Phone Ext."), SalBufferHeader_PTT."To Phone Ext.", 4, ShowError_P) then
                        exit(false);
                end;
        end;
        exit(true);

    end;

    local procedure CheckBufferFieldLenLine(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary; ShowError_P: Boolean): Boolean
    begin
        case SalBufferHeader_PTT."Interface Type" of
            SalBufferHeader_PTT."Interface Type"::UPS:
                begin
                    if not CheckFieldLen(SalBufferHeader_PTT, SalBufferLine_PTT.FieldCaption(SalBufferLine_PTT."Pack. Dim.  UoM"), SalBufferLine_PTT."Pack. Dim.  UoM", 2, ShowError_P) then
                        exit(false);
                    if not CheckFieldLen(SalBufferHeader_PTT, SalBufferLine_PTT.FieldCaption(SalBufferLine_PTT."Weight UoM"), SalBufferLine_PTT."Weight UoM", 3, ShowError_P) then
                        exit(false);
                end;
        end;
        exit(true);

    end;

    local procedure CheckFieldLen(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; FieldCaption_P: Text; Value_P: Text; MaxLen_P: Integer; ShowError_P: Boolean): Boolean
    var
        FieldMustNotBeLongerErr: Label 'Feld %1 darf nicht länger als %2 sein für Schnittstelle %3.\\Wert %4', Comment = '%1 %2 %3 %4';
    begin
        if ShowError_P and (StrLen(Value_P) > MaxLen_P) then
            Error(FieldMustNotBeLongerErr, FieldCaption_P, MaxLen_P, Format(SalBufferHeader_PTT."Interface Type"), Value_P);
        exit(StrLen(Value_P) <= MaxLen_P);
    end;

    local procedure PrintFile_DirectPdf(PdfPath_P: Text; Printer_P: Text): Boolean
    // var
    //WshShell_L: Automation;
    // Mode_L: Integer;
    // Wait_L: Boolean;
    begin
        // LPR -S printerdnsalias -P raw C:\files\file.pdf
        // IP-Adresse des Druckers geht auch
        // Drucker muss direkt PDF Printing unterstützen

        // if IsClear(WshShell_L) then
        //     Create(WshShell_L, false, true);

        // Mode_L := 1;
        // Wait_L := false;
        // WshShell_L.Run(StrSubstNo('LPR -S "%1" -P raw "%2"', Printer_P, PdfPath_P), Mode_L, Wait_L);
        // Clear(WshShell_L);

        // exit(true);
        Error('Must be reimplemented.');
    end;

    [Scope('OnPrem')]
    procedure PrintFile_Win(Path_P: Text)
    // var
    // MShell: Automation;
    // Folder: Automation;
    // FolderItems: Automation;
    // FolderItem: Automation;
    // FolderItemVerbs: Automation;
    // FolderItemVerb: Automation;
    // i: Integer;
    // Dir: Text;
    // FileName: Text;
    // FoundPrintVerb: Boolean;
    // PrintVerb: Label 'PRINT';
    // FileNamePos_L: Integer;
    begin
        // Create(MShell, true, true);
        // FileNamePos_L := StrRScan(Path_P, '\');
        // Dir := CopyStr(Path_P, 1, FileNamePos_L - 1);
        // FileName := CopyStr(Path_P, FileNamePos_L + 1);
        // Folder := MShell.NameSpace(Dir);
        // FolderItems := Folder.Items;
        // FolderItem := FolderItems.Item(FileName);
        // FolderItemVerbs := FolderItem.Verbs;
        // i := -1;
        // repeat
        //     i += 1;
        //     if i < FolderItemVerbs.Count then
        //         FolderItemVerb := FolderItemVerbs.Item(i);
        //     FoundPrintVerb := StrPos(UpperCase(DelChr(FolderItemVerb.Name, '=', '&')), PrintVerb) > 0;
        // until FoundPrintVerb or (i >= FolderItemVerbs.Count);
        // if FoundPrintVerb then begin
        //     FolderItemVerb.DoIt;
        //     Clear(MShell);
        // end else begin
        //     Clear(MShell);
        //     Error('Could not print file %1\Make sure you use a file extension you can print from Windows Explorer', Dir + FileName);
        // end;

        Error('Must be reimplemented.');
    end;

    [Scope('OnPrem')]
    procedure PrintFile_Acrobat(PdfPath_P: Text; Printer_P: Text; RunOnClient_P: Boolean): Boolean
    // var
    // WshShell_L: Automation;
    // Mode_L: Integer;
    // Wait_L: Boolean;
    // AcroPath_L: Text;
    begin
        // if IsClear(WshShell_L) then
        //     Create(WshShell_L, false, true);
        // AcroPath_L := GetAcroRdPath(RunOnClient_P);
        // if AcroPath_L = '' then
        //     exit(false);
        // Mode_L := 1;
        // Wait_L := false;
        // WshShell_L.Run(StrSubstNo('"%1" /s /o /h /t "%2" "%3"', AcroPath_L, PdfPath_P, Printer_P), Mode_L, Wait_L);
        // Clear(WshShell_L);
        // exit(true);

        Error('Must be reimplemented.');
    end;

    [Scope('OnPrem')]
    procedure GetDefaultPrinter() return: Text
    // var
    // Wsh: Automation;
    // RegKey: Text;
    begin
        // Create(Wsh, true, true);
        // RegKey := 'HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\Windows\Device';
        // return := Format(Wsh.RegRead(RegKey));
        // if return <> '' then
        //     if StrPos(return, ',') > 0 then
        //         return := CopyStr(return, 1, StrPos(return, ',') - 1);
        // Clear(Wsh);

        Error('Must be reimplemented.');
    end;

    [Scope('OnPrem')]
    procedure SetDefaultPrinter(NewDefaultPrinter: Text)
    // var
    // Wsh: Automation;
    // Style: Integer;
    // Wait: Boolean;
    begin
        // if NewDefaultPrinter = '' then
        //     exit;
        // Create(Wsh, true, true);
        // Style := 1;
        // Wait := true;
        // Wsh.Run(StrSubstNo('rundll32 printui.dll,PrintUIEntry /y /n "%1"', NewDefaultPrinter), Style, Wait);
        // Clear(Wsh);

        Error('Must be reimplemented.');
    end;

    [Scope('OnPrem')]
    procedure KillAcrobat()
    // var
    // WshShell_L: Automation;
    // Mode_L: Integer;
    // Wait_L: Boolean;
    begin
        // if IsClear(WshShell_L) then
        //     Create(WshShell_L, false, true);
        // Mode_L := 1;
        // Wait_L := true;
        // WshShell_L.Run('powershell Stop-Process -processname AcroRd*', Mode_L, Wait_L);
        // Clear(WshShell_L);

        Error('Must be reimplemented');
    end;

    [Scope('OnPrem')]
    procedure GetAcroRdPath(RunOnClient_P: Boolean) return: Text
    var
        AdobeFolder: Record File;
        AdobeVersion: Record File;
        AcroExe: Record File;
        environment: DotNet Environment;
        [RunOnClient]
        Folder: DotNet Directory;
        [RunOnClient]
        Lst: DotNet List_Of_T;
        [RunOnClient]
        Obj: DotNet Object;
        [RunOnClient]
        FolderLst: DotNet List_Of_T;
        [RunOnClient]
        FolderObj: DotNet Object;
        SearchPath: Text;
        i: Integer;
    begin
        if RunOnClient_P then begin
            SearchPath := environment.GetEnvironmentVariable('PROGRAMFILES(x86)') + '\Adobe';
            FolderObj := Folder.GetDirectories(SearchPath, 'Reader*');
            FolderLst := FolderLst.List();
            FolderLst.AddRange(FolderObj);
            for i := 0 to FolderLst.Count() - 1 do begin
                Obj := Folder.GetFiles(Format(FolderLst.Item(i)) + '\Reader', 'AcroRd32.exe');
                Lst := Lst.List();
                Lst.AddRange(Obj);
                if Lst.Count() > 0 then begin
                    return := Format(Lst.Item(0));
                    exit;
                end;
            end;
        end else begin
            AdobeFolder.SetFilter(Path, '''' + environment.GetEnvironmentVariable('PROGRAMFILES(x86)') + '\Adobe''');
            AdobeFolder.SetRange("Is a file", false);
            if AdobeFolder.FindSet() then
                repeat
                    AdobeVersion.Reset();
                    AdobeVersion.SetFilter(Path, '''' + AdobeFolder.Path + '''');
                    AdobeVersion.SetRange("Is a file", false);
                    if AdobeVersion.FindSet() then
                        repeat
                            AcroExe.Reset();
                            AcroExe.SetFilter(Path, '''' + AdobeVersion.Path + '\' + AdobeVersion.Name + '\Reader''');
                            AcroExe.SetRange(Name, 'AcroRd32.exe');
                            AcroExe.SetRange("Is a file", true);
                            if AcroExe.FindFirst() then begin
                                return := AcroExe.Path + '\' + AcroExe.Name;
                                exit;
                            end;
                        until AdobeVersion.Next() = 0;
                until AdobeFolder.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetPrinter(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; InterfaceType_P: Enum "BET FN Shipping Agent") Printer_R: Text
    var
        ReportId_L: Integer;
    begin
        case InterfaceType_P of
            InterfaceType_P::"DHL Intraship":
                ReportId_L := SalSetup_PT."DHL Intraship Label Report No.";
            InterfaceType_P::"DHL Shipping":
                ReportId_L := SalSetup_PT."DHL Shipping Label Report No.";
            InterfaceType_P::"DHL Express":
                ReportId_L := SalSetup_PT."DHL Express Label Report No.";  // beterna bsf 02.10.2018
            InterfaceType_P::"DPD Cloud":
                ReportId_L := SalSetup_PT."DPD Cloud Label Report No.";
            InterfaceType_P::"DPD Core":
                ReportId_L := SalSetup_PT."DPD Core Label Report No.";
            InterfaceType_P::UPS:
                ReportId_L := SalSetup_PT."UPS Label Report No.";
        //InterfaceType_P::GLS : ReportId_L := SalSetup_PT."GLS Label Report No.";
        //InterfaceType_P::"Post CH"       : ReportId_L := SalSetup_PT."PCH Label Report No."; // beterna YB 01.09.17
        end;

        if ReportId_L = 0 then begin
            Printer_R := GetDefaultPrinter();
            if Printer_R <> '' then
                exit;
        end;

        /* Benutzerabh. Durcker / PC abhängiger Drucker
        WITH Setup_PT do begin
          Host_L := FollowMePrinting_LT.HostAssist;
          Clear(FollowMePrinting_LT);
          if not FollowMePrinting_LT.Get(Host_L,USERID,ReportId_L) THEN
            if not FollowMePrinting_LT.Get(Host_L,'',ReportId_L) THEN
              if not FollowMePrinting_LT.Get(Host_L,USERID,0) THEN
                if not FollowMePrinting_LT.Get(Host_L,'',0) THEN
                  FollowMePrinting_LT.Get(Host_L,USERID,ReportId_L); // Fehler anzeigen
          FollowMePrinting_LT.TestField("Printer Name");
          exit(FollowMePrinting_LT."Printer Name");
        end;
        */

        // beterna bsf 02.10.2018
        if ((InterfaceType_P = InterfaceType_P::UPS) and (SalSetup_PT."UPS Label File Type" = SalSetup_PT."UPS Label File Type"::ZPL)) or
           ((InterfaceType_P = InterfaceType_P::"DHL Express") and (SalSetup_PT."DHL Express Label File Type" = SalSetup_PT."DHL Express Label File Type"::ZPL)) or
           ((InterfaceType_P = InterfaceType_P::"DPD Core") and (SalSetup_PT."DPD Core Label File Type" = SalSetup_PT."DPD Core Label File Type"::ZPL)) then
            Printer_R := FindPrinterPath(ReportId_L)
        else
            // Printer_R := AppMgt_LC.FindPrinter(ReportId_L);  // beterna CLI 07.12.18
            if Printer_R = '' then
                Printer_R := GetDefaultPrinter();

    end;

    [Scope('OnPrem')]
    procedure FindPrinterPath(ReportID: Integer): Text[250]
    var
        PrinterSelection: Record "Printer Selection";
    begin
        Clear(PrinterSelection);

        if not PrinterSelection.Get(UserId(), ReportID) then
            if not PrinterSelection.Get('', ReportID) then
                if not PrinterSelection.Get(UserId(), 0) then
                    if PrinterSelection.Get('', 0) then;

        if PrinterSelection."BET FN Printer Path" <> '' then
            exit(PrinterSelection."BET FN Printer Path")
        else
            exit(PrinterSelection."Printer Name"); // hier neues Feld "Printer Path" zurückgeben
    end;

    local procedure PrintFile_GhostScript(PdfPath_P: Text; Printer_P: Text; GhostPath_P: Text; InterfaceType_P: Enum "BET FN Shipping Agent"): Boolean
    var
        [RunOnClient]
        Process_LDN: DotNet Process;
        Command_L: Text;
    begin
        Printer_P := StrSubstNo('"%1"', Printer_P);
        PdfPath_P := StrSubstNo('"%1"', PdfPath_P);
        GhostPath_P := StrSubstNo('"%1"', GhostPath_P);

        if InterfaceType_P = InterfaceType_P::"DHL Shipping" then
            Command_L := '-G -dNoCancel=true -P ' + Printer_P + ' -F ' + PdfPath_P + ' /N 256'
        else
            Command_L := '-G -dNoCancel=true -P ' + Printer_P + ' -F ' + PdfPath_P;

        Clear(Process_LDN);
        Process_LDN := Process_LDN.Process();
        Process_LDN.StartInfo().UseShellExecute(false);
        Process_LDN.StartInfo().FileName(GhostPath_P);
        Process_LDN.StartInfo().Arguments(Command_L);
        Process_LDN.StartInfo().CreateNoWindow(true);
        Process_LDN.Start();
        Clear(Process_LDN);

        exit(true);
    end;

    local procedure PrintFile_SumartraPDF(PdfPath_P: Text; Printer_P: Text; SumatraPath_P: Text): Boolean
    var
        [RunOnClient]
        Process_LDN: DotNet Process;
        Command_L: Text;
    begin
        //exit(false);
        Printer_P := StrSubstNo('"%1"', Printer_P);                //01.09.17 GGG
        PdfPath_P := StrSubstNo('"%1"', PdfPath_P);
        SumatraPath_P := StrSubstNo('"%1"', SumatraPath_P);

        //Command_L := '-G -dNoCancel=true -P '+ Printer_P + ' -F ' + PdfPath_P;
        Command_L := '"' + SumatraPath_P + '" -silent -exit-on-print -print-settings "noscale" -print-to "' +
                           Printer_P + '" "' + PdfPath_P + '"';
        //SumatraPDF.exe -silent -exit-on-print -print-to {DRUCKERNAME} {DATEINAME}

        Clear(Process_LDN);
        Process_LDN := Process_LDN.Process();
        Process_LDN.StartInfo().UseShellExecute(false);
        Process_LDN.StartInfo().FileName(SumatraPath_P);
        Process_LDN.StartInfo().Arguments(Command_L);
        Process_LDN.StartInfo().CreateNoWindow(true);
        Process_LDN.Start();
        Clear(Process_LDN);

        exit(true);
    end;

    local procedure PrintFile_Sumatra(PdfPath_P: Text; Printer_P: Text; ProgrammPath_P: Text): Boolean
    var
        [RunOnClient]
        Process_LDN: DotNet Process;
        SrvProcess_LDN: DotNet Process;
        Command_L: Text;
    begin
        Printer_P := StrSubstNo('"%1"', Printer_P);
        PdfPath_P := StrSubstNo('"%1"', PdfPath_P);
        ProgrammPath_P := StrSubstNo('"%1"', ProgrammPath_P);

        Command_L := '-silent -exit-on-print -print-to ' + Printer_P + ' -F ' + PdfPath_P;

        if GuiAllowed() then begin
            Clear(Process_LDN);
            Process_LDN := Process_LDN.Process();
            Process_LDN.StartInfo().UseShellExecute(false);
            Process_LDN.StartInfo().FileName(ProgrammPath_P);
            Process_LDN.StartInfo().Arguments(Command_L);
            Process_LDN.StartInfo().CreateNoWindow(true);
            Process_LDN.Start();
            Clear(Process_LDN);
        end else begin //BEDAV RR 24.02.17
            Command_L := ' -silent -exit-on-print -print-to ' + Printer_P + ' ' + PdfPath_P;
            Clear(SrvProcess_LDN);
            SrvProcess_LDN := SrvProcess_LDN.Process();
            SrvProcess_LDN.StartInfo().UseShellExecute(false);
            SrvProcess_LDN.StartInfo().FileName(ProgrammPath_P);
            SrvProcess_LDN.StartInfo().Arguments(Command_L);
            SrvProcess_LDN.StartInfo().CreateNoWindow(true);
            SrvProcess_LDN.Start();
            Clear(SrvProcess_LDN);
        end;

        exit(true);
    end;

    local procedure PrintFile_DotNet(ImagePath_P: Text; Printer_P: Text; DocName_P: Text)
    var
        PrinterNotValidErr: Label 'Printer %1 is not valid.', Comment = '%1';
    begin
        DotNetPicturePath_G := ImagePath_P;
        PrintDoc_G := PrintDoc_G.PrintDocument();
        PrintDoc_G.DocumentName(DocName_P);
        PrintDoc_G.PrinterSettings().PrinterName(Printer_P);
        if not PrintDoc_G.PrinterSettings().IsValid() then
            Error(PrinterNotValidErr, Printer_P);
        PrintDoc_G.Print();
        //PrintDoc_G.Dispose();
        DotNetPicturePath_G := '';
    end;

    local procedure PrintFile_NavReport(InterfaceType_P: Enum "BET FN Shipping Agent"; FilePath_P: Text; Preview_P: Boolean)
    var
        ShipAgentLabelUPS_LR: Report "BET FN Shpg Agt Lbl UPS";
        PrintPerNavReportNotAvailableErr: Label 'Print per NAV report not available for %1.', Comment = '%1';
    begin
        case InterfaceType_P of
            InterfaceType_P::UPS:
                begin
                    if Preview_P then
                        ShipAgentLabelUPS_LR.UseRequestPage(Preview_P);
                    ShipAgentLabelUPS_LR.SetLabelImage(FilePath_P); // hier ggf. weiteren Parameter für Label-Format einbauen
                    ShipAgentLabelUPS_LR.Run();
                end;
            else
                Error(PrintPerNavReportNotAvailableErr, InterfaceType_P);
        end;
    end;

    local procedure PrintFile_CopyToPrinter(FilePath_P: Text; Printer_P: Text): Boolean
    // var
    //WshShell_L: Automation;
    // Mode_L: Integer;
    // Wait_L: Boolean;
    begin
        // if IsClear(WshShell_L) then
        //     Create(WshShell_L, false, true);
        // Mode_L := 1;
        // Wait_L := false;
        // WshShell_L.Run(StrSubstNo('COPY "%1" "%2"', FilePath_P, Printer_P), Mode_L, Wait_L);
        // Clear(WshShell_L);
        // exit(true);

        Error('Must be reimplemented.');
    end;

    local procedure PrintFile_CmdPrint(FilePath_P: Text; Printer_P: Text): Boolean
    // var
    // WshShell_L: Automation;
    // Mode_L: Integer;
    // Wait_L: Boolean;
    begin
        // if IsClear(WshShell_L) then
        //     Create(WshShell_L, false, true);
        // Mode_L := 1;
        // Wait_L := false;

        // //Message(StrSubstNo('print /D:%1 %2',Printer_P,FilePath_P));

        // WshShell_L.Run(StrSubstNo('print /D:%1 "%2"', Printer_P, FilePath_P), Mode_L, Wait_L);
        // Clear(WshShell_L);
        // exit(true);

        Error('Must be reimplemented.');
    end;

    [Scope('OnPrem')]
    procedure PrintFile(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FilePath_P: Text; Printer_P: Text; LabelFileType_P: Enum "BET FN Shipping Agent Label File Type"; InterfaceType_P: Enum "BET FN Shipping Agent"; Preview_P: Boolean)
    var
        DefaultPrinter_L: Text;
        TestPrinter_L: Text;
        Zpl2PdfFilePath_L: Text;
        FileTypeCannotBePrintedErr: Label 'File type %1 cannot be printed.', Comment = '%1';
        PleaseWaitQst: Label 'Please wait until %1 label are printed.\If you have all label please press "Yes".', Comment = '%1';
    begin
        case LabelFileType_P of
            LabelFileType_P::PDF:
                if not Preview_P then
                    case SalSetup_PT."Print Type PDF" of
                        SalSetup_PT."Print Type PDF"::"Windows Def. Prog.":
                            begin
                                if DefaultPrinter_L = '' then begin
                                    DefaultPrinter_L := GetDefaultPrinter();                    // holt Standarddrucker
                                    TestPrinter_L := DefaultPrinter_L;
                                end else
                                    TestPrinter_L := GetDefaultPrinter();                       // holt zur Kontrolle den aktuellen Std. Drucker
                                if Printer_P <> TestPrinter_L then
                                    SetDefaultPrinter(Printer_P);                             // ändert ggf. Standardrucker
                                PrintFile_Win(FilePath_P);                                  // Druckt das Label über Windows-Std. Drucker
                                if (DefaultPrinter_L <> '') and (Printer_P <> DefaultPrinter_L) then begin
                                    while not Confirm(PleaseWaitQst, false, 1) do;                  // wartet bis gedruckt ist - geht das besser?
                                    SetDefaultPrinter(DefaultPrinter_L);                      // setzt den Standardrucker auf Ursprung zurück
                                end;
                            end;
                        SalSetup_PT."Print Type PDF"::Acrobat:
                            PrintFile_Acrobat(FilePath_P, Printer_P, true);
                        SalSetup_PT."Print Type PDF"::"Ghostscript":
                            begin
                                SalSetup_PT.TestField("Ghostscript Path");
                                if Printer_P = '' then
                                    Printer_P := 'STD';
                                PrintFile_GhostScript(FilePath_P, Printer_P, GetSalUrl(SalSetup_PT."Ghostscript Path"), InterfaceType_P);
                            end;
                        // beterna YB 01.09.17 ...
                        SalSetup_PT."Print Type PDF"::"Sumatra PDF":
                            begin
                                SalSetup_PT.TestField("Sumatra PDF Path");
                                if Printer_P = '' then
                                    Printer_P := GetDefaultPrinter();                    // holt Standarddrucker
                                PrintFile_Sumatra(FilePath_P, Printer_P, GetSalUrl(SalSetup_PT."Sumatra PDF Path"));
                            end;
                    // ... beterna YB 01.09.17
                    end
                else
                    HyperLink(FilePath_P);

            LabelFileType_P::GIF, LabelFileType_P::JPG, LabelFileType_P::PNG:
                //PrintFile_DotNet(FilePath_P,Printer_P,Text002_L);
                PrintFile_NavReport(InterfaceType_P, FilePath_P, Preview_P);
            //LabelFileType_P::EPL,
            LabelFileType_P::ZPL:
                if Preview_P then begin
                    Zpl2PdfFilePath_L := CopyStr(FilePath_P, 1, StrLen(FilePath_P) - 3) + 'PDF';
                    if not Exists(Zpl2PdfFilePath_L) then
                        if not SaveZplToImage(FilePath_P, 'PDF', Zpl2PdfFilePath_L) then
                            exit;
                    HyperLink(Zpl2PdfFilePath_L);
                end else
                    PrintFile_CmdPrint(FilePath_P, Printer_P);
            else
                Error(FileTypeCannotBePrintedErr, Format(LabelFileType_P));
        end;
    end;

    [Scope('OnPrem')]
    procedure RePrintLabel_WhseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; PackageNoFilter_P: Text; AskBeforePrint_P: Boolean; Preview_P: Boolean)
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        PackageHeader_LT: Record "BET FN Package Header";
        FashionDocument_LT: Record "BET FN Fashion Document";
        ShippingAgent_LT: Record "Shipping Agent";
        RecordLink_LT: Record "Record Link";
        RecordRef_L: RecordRef;
        FileName_L: Text;
        FileType_L: Enum "BET FN Shipping Agent Label File Type";
        FoundDoc_L: Boolean;
        TableCaption_L: Text;
        DocumentNo_L: Text;
        Printer_L: Text;
        ReprintOfShippingLabelsNotProvidedErr: Label 'The reprint of Shipping Labels for Interface Type %1 is not provided.', Comment = '%1';
        CouldNotFindLinkedShippingLabelErr: Label 'Could not find linked shipping label for %1 %2.', Comment = '%1 %2';
        UserAbortErr: Label 'User abort.';
        PrintShippingLabelQst: Label 'Do you want to print the shipping label for %1 %2?', Comment = '%1 %2';
        OpenShippingLabelQst: Label 'Do you want to open the shipping label for %1 %2?', Comment = '%1 %2';
    begin
        ShipAgLabelSetup_LT.Get();

        if not ShippingAgent_LT.Get(WarehouseShipmentHeader_PT."Shipping Agent Code") then
            Clear(ShippingAgent_LT);
        ShipAgLabelSetup_LT."Interface Type" := ShippingAgent_LT."BET FN Interface Type";
        case ShipAgLabelSetup_LT."Interface Type" of
            ShipAgLabelSetup_LT."Interface Type"::"DHL Intraship":
                FileType_L := ShipAgLabelSetup_LT."DHL Intraship Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DHL Shipping":
                FileType_L := ShipAgLabelSetup_LT."DHL Shipping Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DHL Express":
                FileType_L := ShipAgLabelSetup_LT."DHL Express Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DPD Cloud":
                FileType_L := ShipAgLabelSetup_LT."DPD Cloud Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DPD Core":
                FileType_L := ShipAgLabelSetup_LT."DPD Core Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::UPS:
                FileType_L := ShipAgLabelSetup_LT."UPS Label File Type";
            else
                Error(ReprintOfShippingLabelsNotProvidedErr, ShippingAgent_LT."BET FN Interface Type");
        end;

        Printer_L := GetPrinter(ShipAgLabelSetup_LT, ShippingAgent_LT."BET FN Interface Type");

        TableCaption_L := WarehouseShipmentHeader_PT.TableCaption();
        if PackageNoFilter_P = '' then
            DocumentNo_L := WarehouseShipmentHeader_PT."No."
        else
            DocumentNo_L := PackageNoFilter_P;

        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        PackageHeader_LT.SetFilter("Tracking ID", '<>%1', '');
        PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
        if PackageHeader_LT.FindSet(false, false) then
            repeat
                FashionDocument_LT.Reset();
                FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                if ShipAgLabelSetup_LT."Attachment Type for Label" <> '' then
                    FashionDocument_LT.SetRange("Attachment Type", ShipAgLabelSetup_LT."Attachment Type for Label");
                FashionDocument_LT.SetRange("Source Table", Database::"BET FN Package Header");
                FashionDocument_LT.SetRange("Source Field 1", PackageHeader_LT."No.");
                FashionDocument_LT.SetRange("Tracking-ID", PackageHeader_LT."Tracking ID");
                if FashionDocument_LT.FindLast() then begin
                    if AskBeforePrint_P then begin
                        if Preview_P then
                            if not Confirm(OpenShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                Error(UserAbortErr)
                            else
                                if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr);

                        AskBeforePrint_P := false;
                    end;
                    //      FashionDocumentMgt_LC.GetDocument(FashionDocument_LT,FileName_L);
                    PrintFile(ShipAgLabelSetup_LT, FileName_L, Printer_L, FileType_L, ShippingAgent_LT."BET FN Interface Type", Preview_P);
                    FoundDoc_L := true;
                end;
            until PackageHeader_LT.Next() = 0
        else
            if WarehouseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                FashionDocument_LT.Reset();
                FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                if ShipAgLabelSetup_LT."Attachment Type for Label" <> '' then
                    FashionDocument_LT.SetRange("Attachment Type", ShipAgLabelSetup_LT."Attachment Type for Label");
                FashionDocument_LT.SetRange("Source Table", Database::"Warehouse Shipment Header");
                FashionDocument_LT.SetRange("Source Field 1", WarehouseShipmentHeader_PT."No.");
                FashionDocument_LT.SetRange("Tracking-ID", WarehouseShipmentHeader_PT."BET FN Last Tracking ID");
                //if FashionDocument_LT.FindLast() then begin
                if not FashionDocument_LT.IsEmpty() then begin
                    if AskBeforePrint_P then begin
                        if Preview_P then begin
                            if not Confirm(OpenShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                Error(UserAbortErr);
                        end else
                            if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                Error(UserAbortErr);
                        AskBeforePrint_P := false;
                    end;
                    //      FashionDocumentMgt_LC.GetDocument(FashionDocument_LT,FileName_L);
                    PrintFile(ShipAgLabelSetup_LT, FileName_L, Printer_L, FileType_L, ShippingAgent_LT."BET FN Interface Type", Preview_P);
                    FoundDoc_L := true;
                end;
            end;

        if not FoundDoc_L then begin  // falls kein FN-Dockument vorhanden - nach einem Link suchen
            PackageHeader_LT.Reset();
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
            PackageHeader_LT.SetFilter("Tracking ID", '<>%1', '');
            PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
            if PackageHeader_LT.FindSet(false, false) then
                repeat
                    Clear(RecordRef_L);
                    RecordRef_L.GetTable(PackageHeader_LT);
                    RecordRef_L.FindFirst();
                    RecordLink_LT.Reset();
                    RecordLink_LT.SetRange("Record ID", RecordRef_L.RecordId());
                    RecordLink_LT.SetRange(Type, RecordLink_LT.Type::Link);
                    RecordLink_LT.SetRange(Company, CompanyName());
                    if RecordLink_LT.URL1 <> '' then
                        RecordLink_LT.SetFilter(URL1, '@*%1', '.' + Format(FileType_L));
                    if RecordLink_LT.FindLast() then begin
                        if AskBeforePrint_P then begin
                            if Preview_P then begin
                                if not Confirm(OpenShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr);
                            end else
                                if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr);
                            AskBeforePrint_P := false;
                        end;
                        FileName_L := RecordLink_LT.URL1;
                        PrintFile(ShipAgLabelSetup_LT,
                                  RecordLink_LT.URL1,
                                  Printer_L,
                                  FileType_L,
                                  ShippingAgent_LT."BET FN Interface Type",
                                  Preview_P);
                        FoundDoc_L := true;
                    end;
                until PackageHeader_LT.Next() = 0
            else
                if WarehouseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                    Clear(RecordRef_L);
                    RecordRef_L.GetTable(PackageHeader_LT);
                    RecordRef_L.FindFirst();
                    RecordLink_LT.Reset();
                    RecordLink_LT.SetRange("Record ID", RecordRef_L.RecordId());
                    RecordLink_LT.SetRange(Type, RecordLink_LT.Type::Link);
                    RecordLink_LT.SetRange(Company, CompanyName());
                    if RecordLink_LT.URL1 <> '' then
                        RecordLink_LT.SetFilter(URL1, '@*%1', '.' + Format(FileType_L));
                    if RecordLink_LT.FindLast() then begin
                        if AskBeforePrint_P then begin
                            if Preview_P then
                                if not Confirm(OpenShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr)
                                else
                                    if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                        Error(UserAbortErr);
                            AskBeforePrint_P := false;
                        end;
                        FileName_L := RecordLink_LT.URL1;
                        PrintFile(ShipAgLabelSetup_LT, FileName_L, Printer_L, FileType_L, ShippingAgent_LT."BET FN Interface Type", Preview_P);
                        FoundDoc_L := true;
                    end;
                end;
        end;

        if not FoundDoc_L then
            Error(CouldNotFindLinkedShippingLabelErr, TableCaption_L, DocumentNo_L);
    end;

    [Scope('OnPrem')]
    procedure RePrintLabel_PstWhseShipment(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; PackageNoFilter_P: Text; AskBeforePrint_P: Boolean; Preview_P: Boolean)
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        FashionDocument_LT: Record "BET FN Fashion Document";
        ShippingAgent_LT: Record "Shipping Agent";
        RecordLink_LT: Record "Record Link";
        RecordRef_L: RecordRef;
        FileName_L: Text;
        FileType_L: Enum "BET FN Shipping Agent Label File Type";
        FoundDoc_L: Boolean;
        TableCaption_L: Text;
        DocumentNo_L: Text;
        Printer_L: Text;
        ReprintOfShippingLabelsForInterfaceTypeNotProvidedErr: Label 'The reprint of Shipping Labels for Interface Type %1 is not provided.', Comment = '%1';
        CouldNotFindLinkedShippingLabelErr: Label 'Could not find linked shipping label for %1 %2.', Comment = '%1 %2';
        UserAbortErr: Label 'User abort.';
        PrintShippingLabelQst: Label 'Do you want to print the shipping label for %1 %2?', Comment = '%1 %2';
        ViewShippingLabelQst: Label 'Do you want to view the shipping label for %1 %2?', Comment = '%1 %2';
    begin
        ShipAgLabelSetup_LT.Get();

        if not ShippingAgent_LT.Get(PostedWhseShipmentHeader_PT."Shipping Agent Code") then
            Clear(ShippingAgent_LT);
        ShipAgLabelSetup_LT."Interface Type" := ShippingAgent_LT."BET FN Interface Type";
        case ShipAgLabelSetup_LT."Interface Type" of
            ShipAgLabelSetup_LT."Interface Type"::"DHL Intraship":
                FileType_L := ShipAgLabelSetup_LT."DHL Intraship Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DHL Shipping":
                FileType_L := ShipAgLabelSetup_LT."DHL Shipping Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DHL Express":
                FileType_L := ShipAgLabelSetup_LT."DHL Express Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::UPS:
                FileType_L := ShipAgLabelSetup_LT."UPS Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DPD Cloud":
                FileType_L := ShipAgLabelSetup_LT."DPD Cloud Label File Type";
            ShipAgLabelSetup_LT."Interface Type"::"DPD Core":
                FileType_L := ShipAgLabelSetup_LT."DPD Core Label File Type";
            else
                Error(ReprintOfShippingLabelsForInterfaceTypeNotProvidedErr, ShippingAgent_LT."BET FN Interface Type");
        end;

        Printer_L := GetPrinter(ShipAgLabelSetup_LT, ShippingAgent_LT."BET FN Interface Type");

        TableCaption_L := PostedWhseShipmentHeader_PT.TableCaption();
        if PackageNoFilter_P = '' then
            DocumentNo_L := PostedWhseShipmentHeader_PT."No."
        else
            DocumentNo_L := PackageNoFilter_P;

        PackageHeaderArchive_LT.Reset();
        PackageHeaderArchive_LT.SetCurrentKey("Shipment No.");
        PackageHeaderArchive_LT.SetRange("Shipment No.", PostedWhseShipmentHeader_PT."Whse. Shipment No.");
        // statt:
        //PackageHeaderArchive_LT.SetRange("Shipment No.",PostedWhseShipmentHeader_PT."No.");
        PackageHeaderArchive_LT.SetFilter("Tracking ID", '<>%1', '');
        PackageHeaderArchive_LT.SetFilter("No.", PackageNoFilter_P);
        if PackageHeaderArchive_LT.FindSet(false, false) then
            repeat
                FashionDocument_LT.Reset();
                FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                if ShipAgLabelSetup_LT."Attachment Type for Label" <> '' then
                    FashionDocument_LT.SetRange("Attachment Type", ShipAgLabelSetup_LT."Attachment Type for Label");
                FashionDocument_LT.SetRange("Source Table", Database::"BET FN Package Header Archive");
                FashionDocument_LT.SetRange("Source Field 1", PackageHeaderArchive_LT."No.");
                FashionDocument_LT.SetRange("Tracking-ID", PackageHeaderArchive_LT."Tracking ID");
                if FashionDocument_LT.FindLast() then begin
                    if AskBeforePrint_P then begin
                        if Preview_P then
                            if not Confirm(ViewShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                Error(UserAbortErr)
                            else
                                if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr);
                        AskBeforePrint_P := false;
                    end;
                    //      FashionDocumentMgt_LC.GetDocument(FashionDocument_LT,FileName_L);
                    PrintFile(ShipAgLabelSetup_LT, FileName_L, Printer_L, FileType_L, ShippingAgent_LT."BET FN Interface Type", Preview_P);
                    FoundDoc_L := true;
                end;
            until PackageHeaderArchive_LT.Next() = 0
        else
            if PostedWhseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                FashionDocument_LT.Reset();
                FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                if ShipAgLabelSetup_LT."Attachment Type for Label" <> '' then
                    FashionDocument_LT.SetRange("Attachment Type", ShipAgLabelSetup_LT."Attachment Type for Label");
                FashionDocument_LT.SetRange("Source Table", Database::"Posted Whse. Shipment Header");
                FashionDocument_LT.SetRange("Source Field 1", PostedWhseShipmentHeader_PT."No.");
                FashionDocument_LT.SetRange("Tracking-ID", PostedWhseShipmentHeader_PT."BET FN Last Tracking ID");
                //if FashionDocument_LT.FindLast() then begin
                if not FashionDocument_LT.IsEmpty() then begin
                    if AskBeforePrint_P then begin
                        if Preview_P then
                            if not Confirm(ViewShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                Error(UserAbortErr)
                            else
                                if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr);
                        AskBeforePrint_P := false;
                    end;
                    //      FashionDocumentMgt_LC.GetDocument(FashionDocument_LT,FileName_L);
                    PrintFile(ShipAgLabelSetup_LT, FileName_L, Printer_L, FileType_L, ShippingAgent_LT."BET FN Interface Type", Preview_P);
                    FoundDoc_L := true;
                end;
            end;

        if not FoundDoc_L then begin  // falls kein FN-Dockument vorhanden - nach einem Link suchen
            PackageHeaderArchive_LT.Reset();
            PackageHeaderArchive_LT.SetCurrentKey("Shipment No.");
            PackageHeaderArchive_LT.SetRange("Shipment No.", PostedWhseShipmentHeader_PT."Whse. Shipment No.");
            PackageHeaderArchive_LT.SetFilter("Tracking ID", '<>%1', '');
            PackageHeaderArchive_LT.SetFilter("No.", PackageNoFilter_P);
            if PackageHeaderArchive_LT.FindSet() then
                repeat
                    Clear(RecordRef_L);
                    RecordRef_L.GetTable(PackageHeaderArchive_LT);
                    RecordRef_L.FindFirst();
                    RecordLink_LT.Reset();
                    RecordLink_LT.SetRange("Record ID", RecordRef_L.RecordId());
                    RecordLink_LT.SetRange(Type, RecordLink_LT.Type::Link);
                    RecordLink_LT.SetRange(Company, CompanyName());
                    if RecordLink_LT.URL1 <> '' then
                        RecordLink_LT.SetFilter(URL1, '@*%1', '.' + Format(FileType_L));
                    if RecordLink_LT.FindLast() then begin
                        if AskBeforePrint_P then begin
                            if Preview_P then
                                if not Confirm(ViewShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr)
                                else
                                    if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                        Error(UserAbortErr);
                            AskBeforePrint_P := false;
                        end;
                        FileName_L := RecordLink_LT.URL1;
                        PrintFile(ShipAgLabelSetup_LT,
                                  RecordLink_LT.URL1,
                                  Printer_L,
                                  FileType_L,
                                  ShippingAgent_LT."BET FN Interface Type",
                                  Preview_P);
                        FoundDoc_L := true;
                    end;
                until PackageHeaderArchive_LT.Next() = 0
            else
                if PostedWhseShipmentHeader_PT."BET FN Last Tracking ID" <> '' then begin
                    Clear(RecordRef_L);
                    RecordRef_L.GetTable(PackageHeaderArchive_LT);
                    RecordRef_L.FindFirst();
                    RecordLink_LT.Reset();
                    RecordLink_LT.SetRange("Record ID", RecordRef_L.RecordId());
                    RecordLink_LT.SetRange(Type, RecordLink_LT.Type::Link);
                    RecordLink_LT.SetRange(Company, CompanyName());
                    if RecordLink_LT.URL1 <> '' then
                        RecordLink_LT.SetFilter(URL1, '@*%1', '.' + Format(FileType_L));
                    if RecordLink_LT.FindLast() then begin
                        if AskBeforePrint_P then begin
                            if Preview_P then
                                if not Confirm(ViewShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                    Error(UserAbortErr)
                                else
                                    if not Confirm(PrintShippingLabelQst, true, TableCaption_L, DocumentNo_L) then
                                        Error(UserAbortErr);
                            AskBeforePrint_P := false;
                        end;
                        FileName_L := RecordLink_LT.URL1;
                        PrintFile(ShipAgLabelSetup_LT, FileName_L, Printer_L, FileType_L, ShippingAgent_LT."BET FN Interface Type", Preview_P);
                        FoundDoc_L := true;
                    end;
                end;
        end;

        if not FoundDoc_L then
            Error(CouldNotFindLinkedShippingLabelErr, TableCaption_L, DocumentNo_L);
    end;

    [Scope('OnPrem')]
    procedure RePrintLabel_Package(PackageHeader_PT: Record "BET FN Package Header"; AskBeforePrint_P: Boolean; Preview_P: Boolean)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        PackageHeader_PT.TestField("Shipment No.");
        PackageHeader_PT.TestField("Tracking ID");
        WarehouseShipmentHeader_LT.Get(PackageHeader_PT."Shipment No.");

        RePrintLabel_WhseShipment(WarehouseShipmentHeader_LT, PackageHeader_PT."No.", AskBeforePrint_P, Preview_P);
    end;

    [Scope('OnPrem')]
    procedure RePrintLabel_ArchPackage(PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; AskBeforePrint_P: Boolean; Preview_P: Boolean)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
    begin
        PackageHeaderArchive_PT.TestField("Shipment No.");
        PackageHeaderArchive_PT.TestField("Tracking ID");
        if not WarehouseShipmentHeader_LT.Get(PackageHeaderArchive_PT."Shipment No.") then begin
            PostedWhseShipmentHeader_LT.Reset();
            PostedWhseShipmentHeader_LT.SetRange("Whse. Shipment No.", PackageHeaderArchive_PT."Shipment No.");
            PostedWhseShipmentHeader_LT.FindFirst();
            // statt:
            //PostedWhseShipmentHeader_LT.Get(PackageHeaderArchive_PT."Posted Ship. No.");
            RePrintLabel_PstWhseShipment(PostedWhseShipmentHeader_LT, PackageHeaderArchive_PT."No.", AskBeforePrint_P, Preview_P);
        end else
            RePrintLabel_WhseShipment(WarehouseShipmentHeader_LT, PackageHeaderArchive_PT."No.", AskBeforePrint_P, Preview_P);
    end;

    [Scope('OnPrem')]
    procedure RePrintLabel_SalesHeader(SalesHeader_PT: Record "Sales Header"; Preview_P: Boolean)
    // var
    //     TempSalBufferHeader_LTT: Record "Ship. Ag. Label Buffer Header" temporary;
    //     TempSalBufferLine_LTT: Record "Ship. Ag. Label Buffer Line" temporary;
    begin
        Error('Funktion muss zunächst realisiert werden.');
    end;

    local procedure InitBufferHeader(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; ShippingAgentCode_P: Code[10]; ShippingAgentServiceCode_P: Code[10]; ShipmentDate_P: Date; PrintLabel_P: Boolean)
    begin
        SalBufferHeader_PT.Init();
        SalBufferHeader_PT."Entry No." := 1;
        SalBufferHeader_PT."Shipping Agent Code" := ShippingAgentCode_P;
        SalBufferHeader_PT."Shipping Agent Service Code" := ShippingAgentServiceCode_P;
        SalBufferHeader_PT."Print Label" := PrintLabel_P;
        if ShipmentDate_P < Today() then
            SalBufferHeader_PT."Shipment Date" := Today()
        else
            SalBufferHeader_PT."Shipment Date" := ShipmentDate_P;

    end;

    local procedure InsertBufferHeader(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr")
    begin
        if not SalBufferHeader_PT.Insert() then
            SalBufferHeader_PT.Modify();
    end;

    local procedure SetBufferHeaderFromAdressFields(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; AddVariantInputValue_PV: Variant)
    var
        CompanyInformation_LT: Record "Company Information";
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        RecRef_L: RecordRef;
        FromCompanyInformation_L: Boolean;
    begin
        // Initial wird der Absender aus der Firmenadresse geholt, könnte aber ggf. auch aus dem Lagerort, etc. kommen.
        // deshalbt der 2. Input Parameter AddVariantInputValue_P als Variant
        FromCompanyInformation_L := true;

        case true of
            AddVariantInputValue_PV.IsRecord():
                begin
                    RecRef_L.GetTable(AddVariantInputValue_PV);
                    case RecRef_L.Number() of
                        Database::Location:
                            begin
                                RecRef_L.SetTable(Location_LT);
                                SalBufferHeader_PT."From Name" := Location_LT.Name;
                                SalBufferHeader_PT."From Name 2" := Location_LT."Name 2";
                                SalBufferHeader_PT."From Address" := Location_LT.Address;
                                SalBufferHeader_PT."From Address 2" := Location_LT."Address 2";
                                SalBufferHeader_PT."From Post Code" := Location_LT."Post Code";
                                SalBufferHeader_PT."From City" := Location_LT.City;
                                SalBufferHeader_PT."From Contact" := Location_LT.Contact;
                                SalBufferHeader_PT."From County" := Location_LT.County;
                                SalBufferHeader_PT."From Country/Region Code" := Location_LT."Country/Region Code";
                                SalBufferHeader_PT."From Email" := Location_LT."E-Mail";
                                SalBufferHeader_PT."From Phone" := Location_LT."Phone No.";
                                SalBufferHeader_PT."From Fax. No." := Location_LT."Fax No.";

                                FromCompanyInformation_L := false;
                            end;
                        Database::"Sales Header":
                            begin
                                RecRef_L.SetTable(SalesHeader_LT);

                                SalBufferHeader_PT."From Name" := SalesHeader_LT."Sell-to Customer Name";
                                SalBufferHeader_PT."From Name 2" := SalesHeader_LT."Sell-to Customer Name 2";
                                SalBufferHeader_PT."From Address" := SalesHeader_LT."Sell-to Address";
                                SalBufferHeader_PT."From Address 2" := SalesHeader_LT."Sell-to Address 2";
                                SalBufferHeader_PT."From Post Code" := SalesHeader_LT."Sell-to Post Code";
                                SalBufferHeader_PT."From City" := SalesHeader_LT."Sell-to City";
                                SalBufferHeader_PT."From Contact" := SalesHeader_LT."Sell-to Contact";
                                SalBufferHeader_PT."From County" := SalesHeader_LT."Sell-to County";
                                SalBufferHeader_PT."From Country/Region Code" := SalesHeader_LT."Sell-to Country/Region Code";
                                SalBufferHeader_PT."From Email" := '';
                                SalBufferHeader_PT."From Phone" := '';
                                SalBufferHeader_PT."From Fax. No." := '';

                                FromCompanyInformation_L := false;
                            end;
                    end;
                end;
            AddVariantInputValue_PV.IsText(), AddVariantInputValue_PV.IsCode():
                case true of
                    Location_LT.Get(AddVariantInputValue_PV):
                        begin
                            SalBufferHeader_PT."From Name" := Location_LT.Name;
                            SalBufferHeader_PT."From Name 2" := Location_LT."Name 2";
                            SalBufferHeader_PT."From Address" := Location_LT.Address;
                            SalBufferHeader_PT."From Address 2" := Location_LT."Address 2";
                            SalBufferHeader_PT."From Post Code" := Location_LT."Post Code";
                            SalBufferHeader_PT."From City" := Location_LT.City;
                            SalBufferHeader_PT."From Contact" := Location_LT.Contact;
                            SalBufferHeader_PT."From County" := Location_LT.County;
                            SalBufferHeader_PT."From Country/Region Code" := Location_LT."Country/Region Code";
                            SalBufferHeader_PT."From Email" := Location_LT."E-Mail";
                            SalBufferHeader_PT."From Phone" := Location_LT."Phone No.";
                            SalBufferHeader_PT."From Fax. No." := Location_LT."Fax No.";

                            FromCompanyInformation_L := false;
                        end;

                end;

        end;

        if FromCompanyInformation_L then begin
            CompanyInformation_LT.Get();
            SalBufferHeader_PT."From Name" := CompanyInformation_LT.Name;
            SalBufferHeader_PT."From Name 2" := CompanyInformation_LT."Name 2";
            SalBufferHeader_PT."From Address" := CompanyInformation_LT.Address;
            SalBufferHeader_PT."From Address 2" := CompanyInformation_LT."Address 2";
            SalBufferHeader_PT."From Post Code" := CompanyInformation_LT."Post Code";
            SalBufferHeader_PT."From City" := CompanyInformation_LT.City;
            SalBufferHeader_PT."From Contact" := '';
            SalBufferHeader_PT."From County" := CompanyInformation_LT.County;
            SalBufferHeader_PT."From Country/Region Code" := CompanyInformation_LT."Country/Region Code";
            SalBufferHeader_PT."From Email" := CompanyInformation_LT."E-Mail";
            SalBufferHeader_PT."From Phone" := CompanyInformation_LT."Phone No.";
        end;

    end;

    local procedure SetBufferHeaderToAdressFields(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; AddVariantInputValue_PV: Variant)
    var
        CompanyInformation_LT: Record "Company Information";
        SalesHeader_LT: Record "Sales Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        Location_LT: Record Location;
        RecRef_L: RecordRef;
    begin
        // Initial ist der Empfänger. Es kann ein WA, VK-Auftrag,... sein...
        // deshalb der 2. Input Parameter AddVariantInputValue_P als Variant

        case true of
            AddVariantInputValue_PV.IsRecord():
                begin
                    RecRef_L.GetTable(AddVariantInputValue_PV);
                    case RecRef_L.Number() of
                        Database::"Sales Header":
                            begin
                                RecRef_L.SetTable(SalesHeader_LT);

                                SalBufferHeader_PT."To Name" := SalesHeader_LT."Ship-to Name";
                                SalBufferHeader_PT."To Name 2" := SalesHeader_LT."Ship-to Name 2";
                                SalBufferHeader_PT."To Address" := SalesHeader_LT."Ship-to Address";
                                SalBufferHeader_PT."To Address 2" := SalesHeader_LT."Ship-to Address 2";
                                SalBufferHeader_PT."To Post Code" := SalesHeader_LT."Ship-to Post Code";
                                SalBufferHeader_PT."To City" := SalesHeader_LT."Ship-to City";
                                SalBufferHeader_PT."To Contact" := SalesHeader_LT."Ship-to Contact";
                                SalBufferHeader_PT."To County" := SalesHeader_LT."Ship-to County";
                                SalBufferHeader_PT."To Country/Region Code" := SalesHeader_LT."Ship-to Country/Region Code";
                                SetBufferHeaderToAdressPhoneNo(SalBufferHeader_PT, "Warehouse Destination Type"::Customer, SalesHeader_LT."Sell-to Customer No.",
                                                              SalesHeader_LT."Ship-to Code", SalBufferHeader_PT."To Phone", SalBufferHeader_PT."To Fax. No.", SalBufferHeader_PT."To Email");

                            end;

                        Database::"Warehouse Shipment Header":
                            begin
                                RecRef_L.SetTable(WarehouseShipmentHeader_LT);

                                SalBufferHeader_PT."To Name" := WarehouseShipmentHeader_LT."BET FN Ship To Name";
                                SalBufferHeader_PT."To Name 2" := WarehouseShipmentHeader_LT."BET FN Ship To Name 2";
                                SalBufferHeader_PT."To Address" := WarehouseShipmentHeader_LT."BET FN Ship To Address";
                                SalBufferHeader_PT."To Address 2" := WarehouseShipmentHeader_LT."BET FN Ship To Address 2";
                                SalBufferHeader_PT."To Post Code" := WarehouseShipmentHeader_LT."BET FN Ship To Posting Code";
                                SalBufferHeader_PT."To City" := WarehouseShipmentHeader_LT."BET FN Ship To City";
                                SalBufferHeader_PT."To Contact" := WarehouseShipmentHeader_LT."BET FN Ship To Contact";
                                SalBufferHeader_PT."To County" := WarehouseShipmentHeader_LT."BET FN Ship To County";
                                SalBufferHeader_PT."To Country/Region Code" := WarehouseShipmentHeader_LT."BET FN Ship To Cntry Rgn Code";
                                SetBufferHeaderToAdressPhoneNo(SalBufferHeader_PT, WarehouseShipmentHeader_LT."BET FN Destination Type", WarehouseShipmentHeader_LT."BET FN Destination No", '',
                                                               SalBufferHeader_PT."To Phone", SalBufferHeader_PT."To Fax. No.", SalBufferHeader_PT."To Email");
                            end;

                        Database::"Posted Whse. Shipment Header":
                            begin
                                RecRef_L.SetTable(PostedWhseShipmentHeader_LT);

                                SalBufferHeader_PT."To Name" := PostedWhseShipmentHeader_LT."BET FN Ship To Name";
                                SalBufferHeader_PT."To Name 2" := PostedWhseShipmentHeader_LT."BET FN Ship To Name 2";
                                SalBufferHeader_PT."To Address" := PostedWhseShipmentHeader_LT."BET FN Ship To Address";
                                SalBufferHeader_PT."To Address 2" := PostedWhseShipmentHeader_LT."BET FN Ship To Address 2";
                                SalBufferHeader_PT."To Post Code" := PostedWhseShipmentHeader_LT."BET FN Ship To Posting Code";
                                SalBufferHeader_PT."To City" := PostedWhseShipmentHeader_LT."BET FN Ship To City";
                                SalBufferHeader_PT."To Contact" := PostedWhseShipmentHeader_LT."BET FN Ship To Contact";
                                SalBufferHeader_PT."To County" := PostedWhseShipmentHeader_LT."BET FN Ship To County";
                                SalBufferHeader_PT."To Country/Region Code" := PostedWhseShipmentHeader_LT."BET FN Ship To Cntry Rgn Code";
                                SetBufferHeaderToAdressPhoneNo(SalBufferHeader_PT, PostedWhseShipmentHeader_LT."BET FN Destination Type", PostedWhseShipmentHeader_LT."BET FN Destination No", '',
                                                               SalBufferHeader_PT."To Phone", SalBufferHeader_PT."To Fax. No.", SalBufferHeader_PT."To Email");
                            end;

                        Database::Location:
                            begin
                                RecRef_L.SetTable(Location_LT);

                                SalBufferHeader_PT."To Name" := Location_LT.Name;
                                SalBufferHeader_PT."To Name 2" := Location_LT."Name 2";
                                SalBufferHeader_PT."To Address" := Location_LT.Address;
                                SalBufferHeader_PT."To Address 2" := Location_LT."Address 2";
                                SalBufferHeader_PT."To Post Code" := Location_LT."Post Code";
                                SalBufferHeader_PT."To City" := Location_LT.City;
                                SalBufferHeader_PT."To Contact" := '';
                                SalBufferHeader_PT."To County" := Location_LT.County;
                                SalBufferHeader_PT."To Country/Region Code" := Location_LT."Country/Region Code";
                                SalBufferHeader_PT."To Email" := Location_LT."E-Mail";
                                SalBufferHeader_PT."To Phone" := Location_LT."Phone No.";
                                SalBufferHeader_PT."To Fax. No." := Location_LT."Fax No.";
                            end;

                    end;
                end;
            else
                CompanyInformation_LT.Get();
                SalBufferHeader_PT."To Name" := CompanyInformation_LT.Name;
                SalBufferHeader_PT."To Name 2" := CompanyInformation_LT."Name 2";
                SalBufferHeader_PT."To Address" := CompanyInformation_LT.Address;
                SalBufferHeader_PT."To Address 2" := CompanyInformation_LT."Address 2";
                SalBufferHeader_PT."To Post Code" := CompanyInformation_LT."Post Code";
                SalBufferHeader_PT."To City" := CompanyInformation_LT.City;
                SalBufferHeader_PT."To Contact" := '';
                SalBufferHeader_PT."To County" := CompanyInformation_LT.County;
                SalBufferHeader_PT."To Country/Region Code" := CompanyInformation_LT."Country/Region Code";
                SalBufferHeader_PT."To Email" := CompanyInformation_LT."E-Mail";
                SalBufferHeader_PT."To Phone" := CompanyInformation_LT."Phone No.";
        end;
    end;

    local procedure SetBufferHeaderSwitchAdressFields(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr")
    var
        CopySalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr";
    begin
        CopySalBufferHeader_PT.Copy(SalBufferHeader_PT, false);
        SalBufferHeader_PT."From Name" := SalBufferHeader_PT."To Name";
        SalBufferHeader_PT."From Name 2" := SalBufferHeader_PT."To Name 2";
        SalBufferHeader_PT."From Address" := SalBufferHeader_PT."To Address";
        SalBufferHeader_PT."From Address 2" := SalBufferHeader_PT."To Address 2";
        SalBufferHeader_PT."From Post Code" := SalBufferHeader_PT."To Post Code";
        SalBufferHeader_PT."From City" := SalBufferHeader_PT."To City";
        SalBufferHeader_PT."From Contact" := SalBufferHeader_PT."To Contact";
        SalBufferHeader_PT."From County" := SalBufferHeader_PT."To County";
        SalBufferHeader_PT."From Country/Region Code" := SalBufferHeader_PT."To Country/Region Code";
        SalBufferHeader_PT."From Email" := SalBufferHeader_PT."To Email";
        SalBufferHeader_PT."From Phone" := SalBufferHeader_PT."To Phone";
        SalBufferHeader_PT."From Fax. No." := SalBufferHeader_PT."To Fax. No.";

        SalBufferHeader_PT."To Name" := CopySalBufferHeader_PT."From Name";
        SalBufferHeader_PT."To Name 2" := CopySalBufferHeader_PT."From Name 2";
        SalBufferHeader_PT."To Address" := CopySalBufferHeader_PT."From Address";
        SalBufferHeader_PT."To Address 2" := CopySalBufferHeader_PT."From Address 2";
        SalBufferHeader_PT."To Post Code" := CopySalBufferHeader_PT."From Post Code";
        SalBufferHeader_PT."To City" := CopySalBufferHeader_PT."From City";
        SalBufferHeader_PT."To Contact" := CopySalBufferHeader_PT."From Contact";
        SalBufferHeader_PT."To County" := CopySalBufferHeader_PT."From County";
        SalBufferHeader_PT."To Country/Region Code" := CopySalBufferHeader_PT."From Country/Region Code";
        SalBufferHeader_PT."To Email" := CopySalBufferHeader_PT."From Email";
        SalBufferHeader_PT."To Phone" := CopySalBufferHeader_PT."From Phone";
        SalBufferHeader_PT."To Fax. No." := CopySalBufferHeader_PT."From Fax. No.";

    end;

    local procedure SetBufferHeaderShippingAgentServiceFields(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; var CreateReturnLabel_P: Boolean): Boolean
    var
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        ShippingAgentServiceOption_LT: Record "BET FN Shipping Agent Serv Opt";
        OriginShippingAgentServiceOption_LT: Record "BET FN Shipping Agent Serv Opt";
    begin
        if CreateReturnLabel_P then begin
            if not OriginShippingAgentServiceOption_LT.Get(SalBufferHeader_PT."Shipping Agent Code", SalBufferHeader_PT."Shipping Agent Service Code") then
                Clear(OriginShippingAgentServiceOption_LT);
            if not ShippingAgentServices_LT.Get(SalBufferHeader_PT."Shipping Agent Code", SalBufferHeader_PT."Shipping Agent Service Code") then
                exit(false);
            OriginShippingAgentServiceOption_LT.TestField("Return Label Code");
            if not ShippingAgentServiceOption_LT.Get(SalBufferHeader_PT."Shipping Agent Code", OriginShippingAgentServiceOption_LT."Return Label Code") then
                Clear(ShippingAgentServiceOption_LT);
        end else begin
            if not ShippingAgentServices_LT.Get(SalBufferHeader_PT."Shipping Agent Code", SalBufferHeader_PT."Shipping Agent Service Code") then
                exit(false);
            if not ShippingAgentServiceOption_LT.Get(SalBufferHeader_PT."Shipping Agent Code", SalBufferHeader_PT."Shipping Agent Service Code") then
                Clear(ShippingAgentServiceOption_LT);
            CreateReturnLabel_P := ShippingAgentServiceOption_LT."Is Return Label";
        end;

        SalBufferHeader_PT."DHL Express Service Type" := ShippingAgentServiceOption_LT."DHL Express Service Type";
        SalBufferHeader_PT."DHL Ex. Transport Insurance" := ShippingAgentServiceOption_LT."DHL Ex. Transport Insurance";
        SalBufferHeader_PT."DHL Ex. Early Delivery before8" := ShippingAgentServiceOption_LT."DHL Ex. Early Delivery before8";
        SalBufferHeader_PT."DHL Ex. Evening Delivery 17-22" := ShippingAgentServiceOption_LT."DHL Ex. Evening Delivery 17-22";
        SalBufferHeader_PT."DHL Ex. Saturday deliv. natio." := ShippingAgentServiceOption_LT."DHL Ex. Saturday deliv. natio.";
        SalBufferHeader_PT."DHL Ex. Saturday deliv. inter." := ShippingAgentServiceOption_LT."DHL Ex. Saturday deliv. inter.";
        SalBufferHeader_PT."DHL Ex.Sundays/Holidays Deliv." := ShippingAgentServiceOption_LT."DHL Ex.Sundays/Holidays Deliv.";
        SalBufferHeader_PT."DHL Ex. Late Pickup" := ShippingAgentServiceOption_LT."DHL Ex. Late Pickup";
        SalBufferHeader_PT."DHL Ex. Saturday Pickup" := ShippingAgentServiceOption_LT."DHL Ex. Saturday Pickup";
        SalBufferHeader_PT."DHL Ex. Hold for Collection" := ShippingAgentServiceOption_LT."DHL Ex. Hold for Collection";
        SalBufferHeader_PT."DHL Ex. Neutral Delivery" := ShippingAgentServiceOption_LT."DHL Ex. Neutral Delivery";
        SalBufferHeader_PT."DHL Ex. Duties and Taxes Paid" := ShippingAgentServiceOption_LT."DHL Ex. Duties and Taxes Paid";
        SalBufferHeader_PT."DHL Ex. Import Billing" := ShippingAgentServiceOption_LT."DHL Ex. Import Billing";
        SalBufferHeader_PT."DHL Ex. Deliv. on Appointment" := ShippingAgentServiceOption_LT."DHL Ex. Deliv. on Appointment";
        SalBufferHeader_PT."DHL Ex. Data Staging" := ShippingAgentServiceOption_LT."DHL Ex. Data Staging";
        SalBufferHeader_PT."DHL Express Return Label" := CreateReturnLabel_P;

        SalBufferHeader_PT."DHL ProductCode" := ShippingAgentServices_LT."BET FN DHL Product Code";
        SalBufferHeader_PT."DHL allow partially delivery" := ShippingAgentServices_LT."BET FN DHL Allowance Part Dlvy";
        // zusammenhalten=false; einzeln zusenden=true
        SalBufferHeader_PT."DHL Multipack" := ShippingAgentServices_LT."BET FN DHL Multipack";
        // Mehrpaketlieferung
        SalBufferHeader_PT."DHL Teilnahme" := ShippingAgentServices_LT."BET FN DHL Participation";
        SalBufferHeader_PT."DHL Go Green" := ShippingAgentServices_LT."BET FN DHL Go Green";
        SalBufferHeader_PT."DHL Return Label" := ShippingAgentServices_LT."BET FN DHL Return Label";
        SalBufferHeader_PT."DHL Export Doc." := ShippingAgentServices_LT."BET FN DHL Export Document";
        SalBufferHeader_PT."DHL Add. Insurance" := ShippingAgentServices_LT."BET FN DHL Additional Insur";
        SalBufferHeader_PT."DHL Notice of non Deliverabil." := ShippingAgentServices_LT."BET FN DHL Notice Of Non Dlvby";
        SalBufferHeader_PT.Notification := ShippingAgentServices_LT."BET FN DHL Notification";
        SalBufferHeader_PT."Insurance Amount" := ShippingAgentServices_LT."BET FN Insurance Amount";

        SalBufferHeader_PT."UPS Multipack" := ShippingAgentServices_LT."BET FN UPS Multipack";
        SalBufferHeader_PT."UPS Service Code" := ShippingAgentServices_LT."BET FN UPS Service Code";
        SalBufferHeader_PT."UPS Return Shipment" := ShippingAgentServices_LT."BET FN UPS Return Shipment";
        SalBufferHeader_PT."UPS Ret. Ship. Code" := ShippingAgentServices_LT."BET FN UPS Return Shpt Code";
        SalBufferHeader_PT."DPD Ship. Service" := ShippingAgentServices_LT."BET FN DPD Shipping Service";

        SalBufferHeader_PT."PCH GAS Retoure" := ShippingAgentServices_LT."BET FN PCH Return";
        // beterna YB 01.09.17
        // nicht in Dauerschleife Retourenetiketten erzeugen
        exit((CreateReturnLabel_P = false) and (ShippingAgentServiceOption_LT."Return Label Code" <> ''));

    end;

    local procedure SetBufferHeaderToAdressPhoneNo(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; SourceTable_P: Enum "Warehouse Destination Type"; SourceNo_P: Code[20]; SourceNo2_P: Code[20]; var PhoneNo_P: Text[30]; var FaxNo_P: Text[30]; var EMail_P: Text[80])
    var
        Customer_LT: Record Customer;
        ShiptoAddress_LT: Record "Ship-to Address";
        Vendor_LT: Record Vendor;
        OrderAddress_LT: Record "Order Address";
        Location_LT: Record Location;
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
    begin
        // BEDAV FL 01.04.16...
        case SourceTable_P of
            SourceTable_P::Customer:
                begin
                    if ShiptoAddress_LT.Get(SourceNo_P, SourceNo2_P) then begin
                        if PhoneNo_P = '' then
                            PhoneNo_P := ShiptoAddress_LT."Phone No.";
                        if FaxNo_P = '' then
                            FaxNo_P := ShiptoAddress_LT."Fax No.";
                        if EMail_P = '' then
                            EMail_P := CheckMailAddr(ShiptoAddress_LT."E-Mail");
                    end;
                    if (PhoneNo_P = '') or (FaxNo_P = '') or (EMail_P = '') then
                        Customer_LT.Get(SourceNo_P);
                    if PhoneNo_P = '' then
                        PhoneNo_P := Customer_LT."Phone No.";
                    if FaxNo_P = '' then
                        FaxNo_P := Customer_LT."Fax No.";
                    if EMail_P = '' then
                        EMail_P := CheckMailAddr(Customer_LT."E-Mail");
                end;
            SourceTable_P::Vendor:
                begin
                    if OrderAddress_LT.Get(SourceNo_P, SourceNo2_P) then
                        PhoneNo_P := OrderAddress_LT."Phone No.";
                    if (PhoneNo_P = '') or (FaxNo_P = '') or (EMail_P = '') then
                        Vendor_LT.Get(SourceNo_P);
                    if PhoneNo_P = '' then
                        PhoneNo_P := Vendor_LT."Phone No.";
                    if FaxNo_P = '' then
                        FaxNo_P := Vendor_LT."Fax No.";
                    if EMail_P = '' then
                        EMail_P := CheckMailAddr(Vendor_LT."E-Mail");
                end;
            SourceTable_P::Location:
                begin
                    if (PhoneNo_P = '') or (FaxNo_P = '') or (EMail_P = '') then
                        Location_LT.Get(SourceNo_P);
                    if PhoneNo_P = '' then
                        PhoneNo_P := Location_LT."Phone No.";
                    if FaxNo_P = '' then
                        FaxNo_P := Location_LT."Fax No.";
                    if EMail_P = '' then
                        EMail_P := CheckMailAddr(Location_LT."E-Mail");
                end;
        end;

        if PhoneNo_P = '' then begin
            SalSetup_LT.Get();
            if SalSetup_LT."Default Phone No." <> '' then
                PhoneNo_P := SalSetup_LT."Default Phone No.";
        end;

    end;

    local procedure SetBufferHeaderDHLReceivingType(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; AddVariantInputValue_PV: Variant)
    begin
        // Initial ist der Empfänger. Es kann ein WA, VK-Auftrag,... sein...
        // deshalbt der 2. Input Parameter AddVariantInputValue_P als Variant
        // AKTUELL erfolgt KEINE Unterscheidung ob die Adresse eine Adresse, Paketstation oder Postfiliale ist. Nachfolgend nur ein Beispiel für die Umsetzung.
        //         Tatsächlich kann die Umsetzung über den VARIANT Parameter erfolgen, der ein Customer, WA Kopf, VK-Kopf sein könnte,...
        SalBufferHeader_PT."DHL Receiver Type" := SalBufferHeader_PT."DHL Receiver Type"::Address;

        case SalBufferHeader_PT."DHL Receiver Type" of
            SalBufferHeader_PT."DHL Receiver Type"::Address:
                ;
            SalBufferHeader_PT."DHL Receiver Type"::Packstation:
                begin
                    SalBufferHeader_PT."DHL Packstation No." := '145';
                    SalBufferHeader_PT."To Street No." := SalBufferHeader_PT."DHL Packstation No.";
                    SalBufferHeader_PT."DHL Post No." := '12345678';
                    SalBufferHeader_PT."To Address" := 'Packstation';
                    SalBufferHeader_PT."To Address 2" := SalBufferHeader_PT."DHL Post No.";
                    // BEISPIELDATEN ...
                    SalBufferHeader_PT."To Name" := 'Max Mustermann';
                    SalBufferHeader_PT."To Post Code" := '53113';
                    SalBufferHeader_PT."To City" := 'Bonn';
                    SalBufferHeader_PT."To Country/Region Code" := 'DE';
                    // ... BEISPIELDATEN
                end;
            SalBufferHeader_PT."DHL Receiver Type"::"Post Office":
                begin
                    SalBufferHeader_PT."DHL Shop No." := '501';
                    SalBufferHeader_PT."To Street No." := SalBufferHeader_PT."DHL Shop No.";
                    SalBufferHeader_PT."DHL Post No." := '12345678';
                    SalBufferHeader_PT."To Address" := 'Postfiliale';
                    SalBufferHeader_PT."To Address 2" := SalBufferHeader_PT."DHL Post No.";
                    // BEISPIELDATEN ...
                    SalBufferHeader_PT."To Name" := 'Max Mustermann';
                    SalBufferHeader_PT."To Post Code" := '12345';
                    SalBufferHeader_PT."To City" := 'Musterstadt';
                    SalBufferHeader_PT."To Country/Region Code" := 'DE';
                    // ... BEISPIELDATEN
                end;
        end;

    end;

    local procedure SetBufferHeaderCODFields(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; PaymentMethod_P: Code[10]; CODAmount_P: Decimal; CODCurrency_P: Code[10]; BankNote_P: Text[100])
    var
        PaymentMethod_LT: Record "Payment Method";
        BankAccount_LT: Record "Bank Account";
        CompanyInformation: Record "Company Information";
    begin
        if not PaymentMethod_LT.Get(PaymentMethod_P) then
            exit;

        SalBufferHeader_PT."Is COD" := PaymentMethod_LT."BET FN Is COD";
        if not SalBufferHeader_PT."Is COD" then
            exit;

        CompanyInformation.Get();

        SalBufferHeader_PT."COD Payment Type" := 'Cash';
        // es gäbe noch Scheck, aber aktuell fix auf Cash festgelegt
        SalBufferHeader_PT."COD Currency Code" := GetCurrCode(CODCurrency_P);
        SalBufferHeader_PT."COD Amount" := CODAmount_P;
        SalBufferHeader_PT."Bank Note" := BankNote_P;
        // z. Bsp. RG Nr. ,...;
        SalBufferHeader_PT."DHL allow partially delivery" := false;
        // zusammenhalten=false; einzeln zusenden=true
        if BankAccount_LT.Get(PaymentMethod_LT."BET FN COD Bank Account") then begin
            SalBufferHeader_PT."Bank Account Owner" := CompanyInformation.Name;
            SalBufferHeader_PT."Bank Account Number" := BankAccount_LT."Bank Account No.";
            SalBufferHeader_PT."Bank Code" := BankAccount_LT."Bank Branch No.";
            SalBufferHeader_PT."Bank Name" := BankAccount_LT.Name;
            SalBufferHeader_PT."Bank Iban" := BankAccount_LT.IBAN;
            SalBufferHeader_PT."Bank Bic" := BankAccount_LT."SWIFT Code";
        end else begin
            SalBufferHeader_PT."Bank Account Owner" := CompanyInformation.Name;
            SalBufferHeader_PT."Bank Account Number" := CompanyInformation."Bank Account No.";
            SalBufferHeader_PT."Bank Code" := CompanyInformation."Bank Branch No.";
            SalBufferHeader_PT."Bank Name" := CompanyInformation."Bank Name";
            SalBufferHeader_PT."Bank Iban" := CompanyInformation.IBAN;
            SalBufferHeader_PT."Bank Bic" := CompanyInformation."SWIFT Code";
        end;

    end;

    local procedure SetBufferHeaderIncoterm(var SalBufferHeader_PT: Record "BET FN Shpg Agt Lbl Buf Hdr"; ShipmentMethod_P: Code[10])
    var
        AssignedIncoterm_LT: Record "BET FN Assigned Incoterm";
    begin
        if AssignedIncoterm_LT.Get(ShipmentMethod_P) and
               (AssignedIncoterm_LT.Incoterm <> '') then
            SalBufferHeader_PT.Incoterm := AssignedIncoterm_LT.Incoterm
        else
            SalBufferHeader_PT.Incoterm := CopyStr(ShipmentMethod_P, 1, MaxStrLen(SalBufferHeader_PT.Incoterm));
    end;

    local procedure SetBufferHeaderCustomsValue(var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; VariantInputValue_PV: Variant; PackageNoFilter_P: Text)
    var
        SalesHeader_LT: Record "Sales Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        RecRef_L: RecordRef;
    begin
        case true of
            VariantInputValue_PV.IsRecord():
                begin
                    RecRef_L.GetTable(VariantInputValue_PV);
                    case RecRef_L.Number() of
                        Database::"Sales Header":
                            begin
                                RecRef_L.SetTable(SalesHeader_LT);
                                SalesHeader_LT.CalcFields(Amount);
                                SalBufferHeader_PTT."Customs Declaration Value" := SalesHeader_LT.Amount;
                            end;
                        Database::"Warehouse Shipment Header":
                            begin
                                RecRef_L.SetTable(WarehouseShipmentHeader_LT);
                                if PackageNoFilter_P = '' then begin
                                    WarehouseShipmentHeader_LT.CalcFields("BET FN Total Amount");
                                    SalBufferHeader_PTT."Customs Declaration Value" := WarehouseShipmentHeader_LT."BET FN Total Amount";
                                end else begin
                                    PackageHeader_LT.Reset();
                                    PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
                                    if PackageHeader_LT.FindSet() then
                                        repeat
                                            SalBufferHeader_PTT."Customs Declaration Value" += CalcPackageTotalAmount(PackageHeader_LT);
                                        until PackageHeader_LT.Next() = 0;
                                end;
                            end;
                        Database::"Posted Whse. Shipment Header":
                            begin
                                RecRef_L.SetTable(PostedWhseShipmentHeader_LT);
                                if PackageNoFilter_P = '' then begin
                                    PostedWhseShipmentHeader_LT.CalcFields("BET FN Total Amount");
                                    SalBufferHeader_PTT."Customs Declaration Value" := PostedWhseShipmentHeader_LT."BET FN Total Amount";
                                end else begin
                                    PackageHeader_LT.Reset();
                                    PackageHeader_LT.SetFilter("No.", PackageNoFilter_P);
                                    if PackageHeader_LT.FindSet() then
                                        repeat
                                            SalBufferHeader_PTT."Customs Declaration Value" += CalcPackageTotalAmount(PackageHeader_LT);
                                        until PackageHeader_LT.Next() = 0;
                                end;
                            end;
                        Database::"BET FN Package Header":
                            begin
                                RecRef_L.SetTable(PackageHeader_LT);
                                SalBufferHeader_PTT."Customs Declaration Value" := CalcPackageTotalAmount(PackageHeader_LT);
                            end;
                        Database::"BET FN Package Header Archive":
                            begin
                                RecRef_L.SetTable(PackageHeaderArchive_LT);
                                SalBufferHeader_PTT."Customs Declaration Value" := CalcPackageArchiveTotalAmount(PackageHeaderArchive_LT);
                            end;
                    end;
                end;
        end;
    end;

    local procedure SetBufferLineFields(var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary; var SalBufferHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; SourceDoc_PV: Variant; var NextLineNo_P: Integer; PackageNo_P: Code[20]; PackageWeight_P: Decimal; RefferenceNo_P: Text[30]; RefferenceNo2_P: Text[30]; ParcelContent_P: Text[30]; TrackingID_P: Text[30])
    begin
        if GlobalLineSpacer_G > 0 then
            NextLineNo_P += GlobalLineSpacer_G
        else
            NextLineNo_P += 10;

        SalBufferLine_PTT.Reset();
        SalBufferLine_PTT.Init();
        SalBufferLine_PTT."Entry No." := SalBufferHeader_PTT."Entry No.";
        SalBufferLine_PTT."Line No." := NextLineNo_P;

        SalBufferLine_PTT."Package No." := PackageNo_P;
        SalBufferLine_PTT."Pack. Weight" := PackageWeight_P;
        //SalBufferLine_PTT."Length in CM" := PackageLength_p;
        //SalBufferLine_PTT."Width in CM"  := PackageWidth_P;
        //SalBufferLine_PTT."Height in CM" := PackageHeight_P
        SalBufferLine_PTT."Reference No." := RefferenceNo_P;
        SalBufferLine_PTT."Reference No. 2" := RefferenceNo2_P;
        SalBufferLine_PTT."Parcel Content" := ParcelContent_P;
        SalBufferLine_PTT."Request - Tracking-ID" := TrackingID_P;

        // Sendungsnr. --> für Sendungsverfolgung
        if TrackingID_P <> '' then
            SalBufferLine_PTT."Request - Shipment Number" := GetShipmentNoByTracking(SalBufferHeader_PTT, SalBufferLine_PTT, TrackingID_P);

        SetBufferLineSourceDoc(SalBufferLine_PTT, SourceDoc_PV);
        SalBufferLine_PTT.Insert();
    end;

    local procedure SetBufferLineSourceDoc(var SalBufferLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary; SourceDoc_PV: Variant)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        SalesHeader_LT: Record "Sales Header";
        RecRef_L: RecordRef;
    begin
        if not SourceDoc_PV.IsRecord() then
            exit;

        RecRef_L.GetTable(SourceDoc_PV);
        case RecRef_L.Number() of
            Database::"Warehouse Shipment Header":
                begin
                    RecRef_L.SetTable(WarehouseShipmentHeader_LT);
                    SalBufferLine_PTT."Source Document" := SalBufferLine_PTT."Source Document"::"Whse. Shipment";
                    SalBufferLine_PTT."Source No." := WarehouseShipmentHeader_LT."No.";
                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    RecRef_L.SetTable(PostedWhseShipmentHeader_LT);
                    SalBufferLine_PTT."Source Document" := SalBufferLine_PTT."Source Document"::"Pst. Whse. Shipment";
                    SalBufferLine_PTT."Source No." := PostedWhseShipmentHeader_LT."No.";
                end;
            Database::"BET FN Package Header":
                begin
                    RecRef_L.SetTable(PackageHeader_LT);
                    SalBufferLine_PTT."Source Document" := SalBufferLine_PTT."Source Document"::Package;
                    SalBufferLine_PTT."Source No." := PackageHeader_LT."No.";
                end;
            Database::"BET FN Package Header Archive":
                begin
                    RecRef_L.SetTable(PackageHeaderArchive_LT);
                    SalBufferLine_PTT."Source Document" := SalBufferLine_PTT."Source Document"::"Pack. Archive";
                    SalBufferLine_PTT."Source No." := PackageHeaderArchive_LT."No.";
                end;
            Database::"Sales Header":
                begin
                    RecRef_L.SetTable(SalesHeader_LT);
                    case SalesHeader_LT."Document Type" of
                        SalesHeader_LT."Document Type"::Order:
                            SalBufferLine_PTT."Source Document" := SalBufferLine_PTT."Source Document"::"Sales Order";
                        SalesHeader_LT."Document Type"::"Return Order":
                            SalBufferLine_PTT."Source Document" := SalBufferLine_PTT."Source Document"::"Sales Return Order";
                    end;
                    SalBufferLine_PTT."Source No." := SalesHeader_LT."No.";
                end;
            else
                SalBufferLine_PTT."Source Document" := SalBufferLine_PTT."Source Document"::" ";
                SalBufferLine_PTT."Source No." := '';
        end;

    end;

    [Scope('OnPrem')]
    procedure SaveZplToImage(ZplPath_P: Text; ImageFileFormat_P: Text; NewFilePath_P: Text): Boolean
    var
        ShipAgLabelSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        TempHeaderValue_LTT: Record "Name/Value Buffer" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        ShipAgLabelUPS_LC: Codeunit "BET FN Shpg Agt Lbl UPS";
        RequestText_L: BigText;
        RequestText2_L: BigText;
        RequestText3_L: BigText;
        File_L: File;
        InStream_L: InStream;
        HttpMethod_L: Option GET,POST;
        URL_L: Text;
        RequestWasNotPossibleErr: Label 'The request "ZPL to image" was not possible.\\Status %1\\%2', Comment = '%1 %2';
    begin
        ShipAgLabelUPS_LC.GetSetup(ShipAgLabelSetup_LT, '', URL_L);

        if ImageFileFormat_P = '' then
            ImageFileFormat_P := 'PDF';

        File_L.Open(ZplPath_P);
        File_L.CreateInStream(InStream_L);
        RequestText_L.Read(InStream_L);
        File_L.Close();

        if RequestText_L.TextPos('^POI') > 0 then begin
            RequestText_L.GetSubText(RequestText2_L, 1, RequestText_L.TextPos('^POI') - 1);
            RequestText_L.GetSubText(RequestText3_L, RequestText_L.TextPos('^POI') + 4);
            RequestText2_L.AddText('^PON');
            RequestText2_L.AddText(RequestText3_L);
            RequestText_L := RequestText2_L;
        end;

        URL_L := 'http://api.labelary.com/v1/printers/8dpmm/labels/4x6/0/';
        if not SalMgt_LC.SendHttpRequestDotNet_Labelary(URL_L,
                                                        RequestText_L,
                                                        NewFilePath_P,
                                                        HttpMethod_L::POST,
                                                        TempHeaderValue_LTT,
                                                        'application/x-www-form-urlencoded', // Content Type
                                                        false,                               // Show Error
                                                        false) then                          // Convert CodePage
            Error(RequestWasNotPossibleErr, SalMgt_LC.GetLastHttpStatus(), GetLastErrorText());

        exit(true);
    end;

    local procedure testRunPostCH()
    var
        TempShipAgLabelBufferHeader_LTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempShipAgLabelBufferLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
    begin
        //PrintDoc_G := TRUE;
        TempShipAgLabelBufferHeader_LTT."Ship. Reference No." := 'WA11';
        TempShipAgLabelBufferHeader_LTT."Interface Type" := TempShipAgLabelBufferHeader_LTT."Interface Type"::"Swiss Post";
        TempShipAgLabelBufferHeader_LTT."From Name" := 'NB';
        TempShipAgLabelBufferHeader_LTT."From Address" := 'TestStraße 1';
        TempShipAgLabelBufferHeader_LTT."From Post Code" := '2587';
        TempShipAgLabelBufferHeader_LTT."From City" := 'Teststadt';
        TempShipAgLabelBufferHeader_LTT."From Country/Region Code" := 'CH';
        TempShipAgLabelBufferHeader_LTT."Ext. Doc. No." := 'B1234';
        TempShipAgLabelBufferHeader_LTT."Entry No." := 10;
        TempShipAgLabelBufferHeader_LTT."To Name" := 'Mustermann Max';
        TempShipAgLabelBufferHeader_LTT."To Address" := 'Musterstraße 2';
        TempShipAgLabelBufferHeader_LTT."To City" := 'Musterstadt';
        TempShipAgLabelBufferHeader_LTT."To Country/Region Code" := 'CH';
        TempShipAgLabelBufferHeader_LTT."To Post Code" := '3214';
        TempShipAgLabelBufferHeader_LTT."To Phone" := '+41341 255789';
        TempShipAgLabelBufferHeader_LTT."To Email" := 'kkk@tt';
        TempShipAgLabelBufferHeader_LTT."Shipping Agent Code" := 'PCH';
        TempShipAgLabelBufferHeader_LTT."Shipping Agent Service Code" := '1';
        TempShipAgLabelBufferHeader_LTT."Print Label" := true;
        TempShipAgLabelBufferHeader_LTT.Insert();

        TempShipAgLabelBufferLine_LTT."Entry No." := 10;
        TempShipAgLabelBufferLine_LTT."Line No." := 10;
        TempShipAgLabelBufferLine_LTT."Package No." := '00022';
        TempShipAgLabelBufferLine_LTT."Response - Shipment Number" := 'WA112';
        TempShipAgLabelBufferLine_LTT."Pack. Weight" := 132;
        TempShipAgLabelBufferLine_LTT.Insert();
        GetLabel(TempShipAgLabelBufferHeader_LTT, TempShipAgLabelBufferLine_LTT);
        Message('Fertig');
    end;

    // trigger PrintDoc_G::BeginPrint(sender: Variant; e: DotNet PrintEventArgs)
    // begin
    // end;

    // trigger PrintDoc_G::EndPrint(sender: Variant; e: DotNet PrintEventArgs)
    // begin
    // end;

    trigger PrintDoc_G::PrintPage(sender: Variant; e: DotNet PrintPageEventArgs)
    var
        PrintImage_L: DotNet Image;
        Stream_L: DotNet Stream;
        StreamReader: DotNet StreamReader;
    begin
        // wenn hier Fehler auftreten, dann bitte prüfen ob der Pfad ein verknüpftes Laufwerk ist - das geht dann nicht
        // bitte mit IP-Adresse oder UNC-Pfad angeben
        PrintImage_L := PrintImage_L.FromFile(DotNetPicturePath_G);
        e.Graphics.DrawImage(PrintImage_L, 0, 0);
        PrintImage_L.Dispose();
    end;

    // trigger PrintDoc_G::QueryPageSettings(sender: Variant; e: DotNet QueryPageSettingsEventArgs)
    // begin
    // end;

    // trigger PrintDoc_G::Disposed(sender: Variant; e: DotNet EventArgs)
    // begin
    // end;
}

