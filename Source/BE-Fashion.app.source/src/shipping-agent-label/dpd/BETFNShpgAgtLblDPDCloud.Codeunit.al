/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232719 "BET FN Shpg Agt Lbl DPD Cloud"
{
    Access = Internal;

    // Die Adresse des Versender ist in den Stammdaten eines DPD Cloud Accounts (Cloud User ID) hinterlegt und kann nicht
    // aktiv beim Aufruf von setOrder() übermittelt werden. Es wird lediglich die Adresse des Empfängers übermittelt.

    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "DPD Cloud Service": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                CallWebService('setOrder');            // Sendungen angelegen + DPD Paket Etiketten erstellen
            20:
                CallWebService('getParcelLifeCycle');  // Auflistung möglicher Status-Codes (kein Tracking!)
            30:
                CallWebService('getZipCodeRules');     // gibt zum Standort des Users folgende Daten zurück: PickUpDepot, ExpressCutOff, NoPickUpDates
            40:
                CallWebService('getParcelShopFinder'); // gibt ParcelShops für angegebene Addresse/Geodaten zurück
            50:
                CallWebService('getOrderStatus');      // Trackingdaten abrufen
            else
                Error(ModeUnknownErr, RunMode_G);
        end;
        ClearAll();
    end;

    var
        TempSalHeader_GTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalLine_GTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        TempSalTracking_GTT: Record "BET FN Shipping Agt Trkg Buf" temporary;
        RunMode_G: Integer;

    [Scope('OnPrem')]
    procedure SetMode_setOrder(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_getParcelLifeCycle(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 20;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_getZipCodeRules(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 30;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_getParcelShopFinder(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 40;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_getOrderStatus(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 50;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    local procedure CallWebService(MsgType_P: Text)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        TempXmlBuffer_LTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary;
        TempHeaderValue_LTT: Record "Name/Value Buffer" temporary;
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        Response: Text;
        RequestText_L: BigText;
        ResponseText_L: BigText;
        HttpMethod_L: Option GET,POST;
        RequestFileName_L: Text[250];
        URL_L: Text;
        ContentType_L: Text;
        ReceivedNoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestNotPossibleErr: Label 'The request "%1" for DPD was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, URL_L);

        TempSalTracking_GTT.Reset();
        if TempSalTracking_GTT.IsEmpty() then
            TempSalTracking_GTT.DeleteAll();

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::"DPD Cloud");
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat
                TempSalLine_GTT.Reset();
                TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                TempSalLine_GTT.FindSet();
                repeat

                    if SalSetup_LT."DPD Cloud Test Mode" and (SalSetup_LT."Mail for Test Mode" <> '') then
                        TempSalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                    BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                    RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                     SalSetup_LT,
                                                                     'REQUEST_' + MsgType_P,
                                                                     RequestText_L,
                                                                     GetFileExt(SalSetup_LT),
                                                                     TempSalHeader_GTT."Interface Type");
                    case MsgType_P of
                        'getOrderStatus':
                            ContentType_L := 'text/xml;charset=utf-8';
                        else
                            ContentType_L := 'application/soap+xml;charset=UTF-8';
                    end;

                    if SalMgt_LC.SendHttpRequest(URL_L,
                                                RequestText_L,
                                                ResponseText_L,
                                                '',
                                                '',
                                                false,
                                                HttpMethod_L::POST,
                                                TempHeaderValue_LTT,
                                                ContentType_L,
                                                false,                 // Show Error
                                                false,
                                                '') then begin      // Convert CodePage
                        if ResponseText_L.Length() = 0 then
                            Error(ReceivedNoResponseErr, MsgType_P);
                        SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P, ResponseText_L, MsgType_P);
                    end else
                        Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
                until TempSalLine_GTT.Next() = 0;
            until TempSalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CheckLabelBuffer(MsgType_P: Text)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        FunctionNotPossibleErr: Label 'Function %1 is currently not possible.', Comment = '%1';
        OnlyOnePackagePossibleErr: Label 'For delivery by DPD only one packet may be used.';
    begin
        ShippingAgent_LT.Get(TempSalHeader_GTT."Shipping Agent Code");
        ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::"DPD Cloud");

        case MsgType_P of
            'setOrder':
                begin
                    TempSalHeader_GTT.TestField("Shipment Date");

                    TempSalHeader_GTT.TestField("To Name");                         // Adressprüfung
                    TempSalHeader_GTT.TestField("To Address");
                    TempSalHeader_GTT.TestField("To City");
                    TempSalHeader_GTT.TestField("To Post Code");
                    TempSalHeader_GTT.TestField("To Country/Region Code");

                    if TempSalHeader_GTT."Is COD" then
                        if TempSalLine_GTT.Count() > 1 then
                            Error(OnlyOnePackagePossibleErr);

                end;
            'getParcelLifeCycle':
                // hier ggf. noch Prüfungen einbauen
                Error(FunctionNotPossibleErr, MsgType_P);
            'getZipCodeRules':
                Error(FunctionNotPossibleErr, MsgType_P);
            'getParcelShopFinder':
                Error(FunctionNotPossibleErr, MsgType_P);
        end;
    end;

    local procedure BuildRequestBuffer(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; MsgType_P: Text; var XmlBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        UnknownMessageTypeErr: Label 'Unknown Message Type %1.', Comment = '%1';
    begin
        CheckLabelBuffer(MsgType_P);

        XmlBuffer_PTT.Reset();
        XmlBuffer_PTT.DeleteAll();

        case MsgType_P of
            'setOrder':
                CreateRequest_setOrder(XmlBuffer_PTT, SalSetup_PT);
            'getOrderStatus':
                CreateRequest_getOrderStatus(XmlBuffer_PTT, SalSetup_PT);
            //'getParcelLifeCycle' : CreateRequest_getParcelLifeCycle(XmlBuffer_PTT,SalSetup_PT);
            //'getZipCodeRules'     : CreateRequest_getZipCodeRules(XmlBuffer_PTT,SalSetup_PT);
            //'getParcelShopFinder' : CreateRequest_getParcelShopFinder(XmlBuffer_PTT,SalSetup_PT);
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure CreateRequest_getOrderStatus(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:clo="https://cloud.dpd.com/"');
        BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:getOrderStatus');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:getOrderStatusRequest');

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Version', '100');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Language', 'de_DE');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:PartnerCredentials');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Name', SalSetup_PT."DPD Cloud Partner Name");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Token', SalSetup_PT."DPD Cloud Partner Token");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:PartnerCredentials');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:UserCredentials');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:cloudUserID', SalSetup_PT."DPD Cloud Cloud User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Token', SalSetup_PT."DPD Cloud Token");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:UserCredentials');

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:ParcelNo', TempSalLine_GTT."Request - Tracking-ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:DeliveryZipCode', TempSalHeader_GTT."To Post Code");

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:getOrderStatusRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:getOrderStatus');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_setOrder(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soap:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soap="http://www.w3.org/2003/05/soap-envelope"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:clo="https://cloud.dpd.com/"');
        BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'soap:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soap:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:setOrder');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:setOrderRequest');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Version', '100');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Language', 'de_DE');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:PartnerCredentials');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Name', SalSetup_PT."DPD Cloud Partner Name");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Token', SalSetup_PT."DPD Cloud Partner Token");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:PartnerCredentials');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:UserCredentials');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:cloudUserID', SalSetup_PT."DPD Cloud Cloud User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Token', SalSetup_PT."DPD Cloud Token");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:UserCredentials');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:OrderAction', 'startOrder');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:OrderSettings');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:ShipDate', GetDate(TempSalHeader_GTT."Shipment Date"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:LabelSize', 'PDF_A6');    // 'PDF_A4');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:LabelStartPosition', 'UpperLeft'); // UpperRight, LowerLeft, LowerRight
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:OrderSettings');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:OrderDataList');

        BuildTagOrderData(Buffer_PTT, SalSetup_PT);

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:OrderDataList');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:setOrderRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:setOrder');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soap:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soap:Envelope');
    end;

    local procedure BuildTagOrderData(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:OrderData');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:ShipAddress');
        if TempSalHeader_GTT."To Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Company', TempSalHeader_GTT."To Name")
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Company', TempSalHeader_GTT."To Name" + TempSalHeader_GTT."To Name 2");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Salutation', TempSalHeader_GTT."To Salutation");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Name', TempSalHeader_GTT."To Contact");

        if TempSalHeader_GTT."From Address 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Street', TempSalHeader_GTT."To Address" + ' ' + TempSalHeader_GTT."To Address 2")
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Street', TempSalHeader_GTT."To Address");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:HouseNo', TempSalHeader_GTT."To Street No.");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Country', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:ZipCode', TempSalHeader_GTT."To Post Code");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:City', TempSalHeader_GTT."To City");
        if TempSalHeader_GTT."To County" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:State', TempSalHeader_GTT."To County");
        if TempSalHeader_GTT."To Phone" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Phone', TempSalHeader_GTT."To Phone");
        if TempSalHeader_GTT."To Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Mail', TempSalHeader_GTT."To Email");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:ShipAddress');

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:ParcelShopID', '0');

        BuildTagParcelData(Buffer_PTT);

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:OrderData');
    end;

    local procedure BuildTagParcelData(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:ParcelData');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:ShipService', TempSalHeader_GTT."DPD Ship. Service");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Weight', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Weight"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Content', TempSalLine_GTT."Parcel Content");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:YourInternalID', TempSalLine_GTT."Package No.");
        if TempSalLine_GTT."Reference No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Reference1', TempSalLine_GTT."Reference No.");
        if TempSalLine_GTT."Reference No. 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Reference2', TempSalLine_GTT."Reference No. 2");

        if TempSalHeader_GTT."Is COD" then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'clo:COD');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Purpose', TempSalHeader_GTT."Bank Note");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Amount', BETFNShpgAgtLblMgt.DecUsFormat(TempSalHeader_GTT."COD Amount"));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'clo:Payment', TempSalHeader_GTT."COD Payment Type");
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:COD');
        end;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'clo:ParcelData');
    end;

    local procedure SaveResponseToFile(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FileNamePart_P: Text; ResponseText_P: BigText; MsgType_P: Text) FileName_R: Text
    var
        FileMgt_LC: Codeunit "File Management";
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlDocument_L: XmlDocument;
        TempFileName_L: Text;
        Window_L: Dialog;
        File_L: File;
        OutStream_L: OutStream;
        LabelFileName_L: Text;
        InStream_L: InStream;
        DoArchive_L: Boolean;
        ErrorMsg_L: Text;
        PrintLabelLbl: Label 'Print label "%1"\', Comment = '%1';
    begin
        FileName_R := '';
        SalSetup_PT.TestField("DPD Cloud Archive Response");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."DPD Cloud Archive Response"), FileNamePart_P, '', true);

        case MsgType_P of
            'setOrder', 'getParcelLifeCycle':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt(SalSetup_PT);
        TempFileName_L := TemporaryPath() + FileMgt_LC.GetFileName(FileName_R);
        File_L.WriteMode(true);
        File_L.TextMode(true);
        File_L.Create(TempFileName_L, TextEncoding::UTF8);
        File_L.CreateOutStream(OutStream_L);

        SalMgt_LC.DelFromBigText('soap:', ResponseText_P);
        SalMgt_LC.DelFromBigText(' xmlns="https://cloud.dpd.com/"', ResponseText_P);
        ResponseText_P.Write(OutStream_L);

        case MsgType_P of
            'setOrder':                                                        // im XML nach Sendungsverfolungsnr. und Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);
                    GetRespValues_setOrder(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                end;
            'getOrderStatus':
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);
                    GetRespValues_getOrderStatus(XmlDocument_L, ErrorMsg_L);
                end;
        end;

        File_L.Close();

        DoArchive_L := SalSetup_PT."Archive Reponse Files";
        if (ErrorMsg_L = '') and SalSetup_PT."Archive Reponse only Errors" then
            DoArchive_L := false;
        if DoArchive_L then begin
            if GuiAllowed() then begin
                FileMgt_LC.DownloadToFile(TempFileName_L, FileName_R);
                Erase(TempFileName_L);
            end else
                Rename(TempFileName_L, FileName_R);
        end else
            Erase(TempFileName_L);

        if GuiAllowed() then
            Window_L.Close();

        if ErrorMsg_L <> '' then
            Error(ErrorMsg_L);
    end;

    local procedure GetRespValues_setOrder(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        Base64_L: BigText;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//ParcelNo';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
            TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'ParcelNo');

            xPath_L := '//ErrorMsgLong';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                ErrorMsg_P := XmlNode_L.AsXmlText().Value();

            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//LabelPDF';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            TempSalLine_GTT."Label Path" := LabelFileName_P + '.' + Format(SalSetup_PT."DPD Cloud Label File Type");

            Clear(Base64_L);
            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", false);

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DPD Cloud Label File Type", SalSetup_PT."Interface Type"::"DPD Cloud", false);

        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'LabelPDF');
            exit(ErrorMsg_P = '');
        end;

        TempSalLine_GTT.Modify();
        exit(true);
    end;

    local procedure GetRespValues_getOrderStatus(var XmlDocument_P: XmlDocument; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L, XmlNode2_L : XmlNode;
        LineNo_L: Integer;
        xPath_L: Text;
        StatusReached_L: Text;
    begin
        ErrorMsg_P := '';

        TempSalLine_GTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
        TempSalLine_GTT."Response - Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";

        xPath_L := '//getOrderStatusResult/OrderStatus/ParcelNo[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following-sibling::StatusInfoContainer/Start';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin

            xPath_L := 'StatusReached';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                StatusReached_L := XmlNode2_L.AsXmlText().Value()
            else
                StatusReached_L := '';
            if UpperCase(StatusReached_L) = 'TRUE' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                xPath_L := 'StatusID';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

                xPath_L := 'Headline';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'StatusDate';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'DepotData/Address/City';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                xPath_L := 'DepotData/Address/Country';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'StatusInfoContainer/Start');
            exit(ErrorMsg_P = '');

        xPath_L := '//getOrderStatusResult/OrderStatus/ParcelNo[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following-sibling::StatusInfoContainer/OnTheRoad';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin

            xPath_L := 'StatusReached';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                StatusReached_L := XmlNode2_L.AsXmlText().Value()
            else
                StatusReached_L := '';
            if UpperCase(StatusReached_L) = 'TRUE' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                xPath_L := 'StatusID';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

                xPath_L := 'Headline';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'StatusDate';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'DepotData/Address/City';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                xPath_L := 'DepotData/Address/Country';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'StatusInfoContainer/OnTheRoad');
            exit(ErrorMsg_P = '');

        xPath_L := '//getOrderStatusResult/OrderStatus/ParcelNo[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following-sibling::StatusInfoContainer/DeliveryDepot';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin

            xPath_L := 'StatusReached';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                StatusReached_L := XmlNode2_L.AsXmlText().Value()
            else
                StatusReached_L := '';
            if UpperCase(StatusReached_L) = 'TRUE' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                xPath_L := 'StatusID';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

                xPath_L := 'Headline';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'StatusDate';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'DepotData/Address/City';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                xPath_L := 'DepotData/Address/Country';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'StatusInfoContainer/DeliveryDepot');
            exit(ErrorMsg_P = '');

        xPath_L := '//getOrderStatusResult/OrderStatus/ParcelNo[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following-sibling::StatusInfoContainer/CarLoad';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin

            xPath_L := 'StatusReached';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                StatusReached_L := XmlNode2_L.AsXmlText().Value()
            else
                StatusReached_L := '';
            if UpperCase(StatusReached_L) = 'TRUE' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                xPath_L := 'StatusID';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

                xPath_L := 'Headline';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'StatusDate';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'DepotData/Address/City';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                xPath_L := 'DepotData/Address/Country';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'StatusInfoContainer/CarLoad');
            exit(ErrorMsg_P = '');

        xPath_L := '//getOrderStatusResult/OrderStatus/ParcelNo[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following-sibling::StatusInfoContainer/Delivered';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin

            xPath_L := 'StatusReached';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                StatusReached_L := XmlNode2_L.AsXmlText().Value()
            else
                StatusReached_L := '';
            if UpperCase(StatusReached_L) = 'TRUE' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                xPath_L := 'StatusID';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

                xPath_L := 'Headline';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'StatusDate';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'DepotData/Address/City';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                xPath_L := 'DepotData/Address/Country';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'StatusInfoContainer/Delivered');
            exit(ErrorMsg_P = '');

        xPath_L := '//getOrderStatusResult/OrderStatus/ParcelNo[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following-sibling::StatusInfoContainer/Delivered';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin

            xPath_L := 'StatusReached';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                StatusReached_L := XmlNode2_L.AsXmlText().Value()
            else
                StatusReached_L := '';
            if UpperCase(StatusReached_L) = 'TRUE' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                xPath_L := 'StatusID';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

                xPath_L := 'Headline';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'StatusDate';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'DepotData/Address/City';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                xPath_L := 'DepotData/Address/Country';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'StatusInfoContainer/Delivered');
            exit(ErrorMsg_P = '');

        TempSalLine_GTT.Modify();
    end;

    local procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; var URL_P: Text)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if SalSetup_PT."DPD Cloud Test Mode" then begin
            SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Test Url");
            SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Test Partner Name");
            SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Test Partner Token");
            SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Test Cloud User ID");
            SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Test Cloud Token");

            SalSetup_PT."DPD Cloud Url" := SalSetup_PT."DPD Cloud Test Url";
            SalSetup_PT."DPD Cloud Partner Name" := SalSetup_PT."DPD Cloud Test Partner Name";
            SalSetup_PT."DPD Cloud Partner Token" := SalSetup_PT."DPD Cloud Test Partner Token";
            SalSetup_PT."DPD Cloud Cloud User ID" := SalSetup_PT."DPD Cloud Test Cloud User ID";
            SalSetup_PT."DPD Cloud Token" := SalSetup_PT."DPD Cloud Test Cloud Token";
        end;

        SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Url");
        SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Archive Request");
        SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Archive Response");
        SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Partner Name");
        SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Partner Token");
        SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Cloud User ID");
        SalSetup_PT.TestField(SalSetup_PT."DPD Cloud Token");

        ShipAgLabelURL_LT.Get(SalSetup_PT."DPD Cloud Url");
        URL_P := ShipAgLabelURL_LT.URL;

    end;

    local procedure GetFileExt(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"): Text
    begin
        exit('xml');
        /*
        CASE "DPD File Extension" OF
         "DPD File Extension"::XML : exit('xml');
         "DPD File Extension"::TXT : exit('txt');
        end;
        */
    end;

    local procedure GetDate(Date_P: Date): Text[250]
    begin
        exit(Format(Date_P, 0, '<Year4>-<Month,2>-<Day,2>') + 'T00:00:00');
    end;

    local procedure CopyLabelBufferToGlobal(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.DeleteAll();
        TempSalLine_GTT.Reset();
        TempSalLine_GTT.DeleteAll();

        SalHeader_PTT.Reset();
        if SalHeader_PTT.FindSet() then
            repeat
                TempSalHeader_GTT.Init();
                TempSalHeader_GTT := SalHeader_PTT;
                TempSalHeader_GTT.Insert();
            until SalHeader_PTT.Next() = 0;

        SalLine_PTT.Reset();
        if SalLine_PTT.FindSet() then
            repeat
                TempSalLine_GTT.Init();
                TempSalLine_GTT := SalLine_PTT;
                TempSalLine_GTT.Insert();
            until SalLine_PTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetResponseLabelBuffer(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        SalHeader_PTT.Reset();
        SalHeader_PTT.DeleteAll();
        SalLine_PTT.Reset();
        SalLine_PTT.DeleteAll();

        TempSalHeader_GTT.Reset();
        if TempSalHeader_GTT.FindSet() then
            repeat
                SalHeader_PTT.Init();
                SalHeader_PTT := TempSalHeader_GTT;
                SalHeader_PTT.Insert();
            until TempSalHeader_GTT.Next() = 0;

        TempSalLine_GTT.Reset();
        if TempSalLine_GTT.FindSet() then
            repeat
                SalLine_PTT.Init();
                SalLine_PTT := TempSalLine_GTT;
                SalLine_PTT.Insert();
            until TempSalLine_GTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetResponseTrackingBuffer(var SalTracking_PTT: Record "BET FN Shipping Agt Trkg Buf" temporary)
    begin
        SalTracking_PTT.Reset();
        SalTracking_PTT.DeleteAll();

        TempSalTracking_GTT.Reset();
        if TempSalTracking_GTT.FindSet() then
            repeat
                SalTracking_PTT.Init();
                SalTracking_PTT := TempSalTracking_GTT;
                SalTracking_PTT.Insert();
            until TempSalTracking_GTT.Next() = 0;
    end;
}

