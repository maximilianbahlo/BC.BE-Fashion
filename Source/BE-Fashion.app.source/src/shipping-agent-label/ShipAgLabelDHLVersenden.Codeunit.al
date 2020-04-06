codeunit 5232721 "Ship. Ag. Label DHL Versenden"
{
    // beterna KWE 09.05.19 - Code-Isolierung: XML gekapselt


    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "DHL Versenden": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                CallWebServiceSoap('createShipmentOrder'); // Sendungen angelegen + DHL Paket Etiketten erstellen
            20:
                CallWebServiceSoap('getLabel');            // Etiketten für zuvor angelegte Sendungen abrufen
            30:
                CallWebServiceSoap('deleteShipmentOrder'); // Sendungen löschen
            40:
                CallWebServiceSoap('getExportDoc');        // Export Dokumente abrufen
            50:
                CallWebServiceRest('sendungsverfolgung');  // Sendungsverfolgung
            else
                Error(ModeUnknownErr, RunMode_G);
        end;
        ClearAll();
    end;

    var
        SalHeader_GTT: Record "Ship. Ag. Label Buffer Header" temporary;
        SalLine_GTT: Record "Ship. Ag. Label Buffer Line" temporary;
        SalTracking_GTT: Record "Ship. Ag. Tacking Buffer" temporary;
        RunMode_G: Integer;

    [Scope('OnPrem')]
    procedure SetMode_CreateShipmentOrder(var SalHeader_PTT: Record "Ship. Ag. Label Buffer Header" temporary; var SalLine_PTT: Record "Ship. Ag. Label Buffer Line" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_GetLabel(var SalHeader_PTT: Record "Ship. Ag. Label Buffer Header" temporary; var SalLine_PTT: Record "Ship. Ag. Label Buffer Line" temporary)
    begin
        RunMode_G := 20;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_DeleteShipmentOrder(var SalHeader_PTT: Record "Ship. Ag. Label Buffer Header" temporary; var SalLine_PTT: Record "Ship. Ag. Label Buffer Line" temporary)
    begin
        RunMode_G := 30;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_GetExportDoc(var SalHeader_PTT: Record "Ship. Ag. Label Buffer Header" temporary; var SalLine_PTT: Record "Ship. Ag. Label Buffer Line" temporary)
    begin
        RunMode_G := 40;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_Sendungsverfolgung(var SalHeader_PTT: Record "Ship. Ag. Label Buffer Header" temporary; var SalLine_PTT: Record "Ship. Ag. Label Buffer Line" temporary)
    begin
        RunMode_G := 50;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    local procedure CallWebServiceRest(MsgType_P: Text)
    var
        SalSetup_LT: Record "Ship. Ag. Label Setup";
        EDIEventJournal_LT: Record "EDI Event Journal";
        HeaderValue_LTT: Record "Name/Value Buffer" temporary;
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
        ResponseText_L: BigText;
        HttpMethod_L: Option GET,POST;
        RequestFileName_L: Text[250];
        ResponseFileName_L: Text;
        URL_L: Text;
        Parameter_L: Text;
        ContentType_L: Text;
        WebRequestHost_L: Text;
        NoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestNotPossibleErr: Label 'The request "%1" for DHL was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, URL_L, true);

        SalTracking_GTT.Reset();
        if SalTracking_GTT.IsEmpty() then
            SalTracking_GTT.DeleteAll();

        SalHeader_GTT.Reset();
        SalHeader_GTT.SetRange("Interface Type", SalHeader_GTT."Interface Type"::"DHL Versenden");
        if SalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat

                BuildRequestBufferRest(SalSetup_LT, MsgType_P, Parameter_L);

                RequestFileName_L := SalMgt_LC.SaveRestRequestToFile(Parameter_L,
                                                                     SalSetup_LT,
                                                                     'REQUEST_' + MsgType_P,
                                                                     GetFileExt(SalSetup_LT),
                                                                     SalHeader_GTT."Interface Type");

                if not SalSetup_LT."DHL Test Mode Vers." then begin
                    ContentType_L := '';
                    WebRequestHost_L := 'cig.dhl.de'; // ev. per Setup einsteuern wenn sich das je ändert
                end else
                    ContentType_L := ''; //'text/xml;charset=UTF-8'; //'application/octet-stream';

                //SalMgt_LC.SetRequestHeaderValue(HeaderValue_LTT,'Accept-Encoding','gzip,deflate');
                if SalMgt_LC.SendHttpRestRequest_DHL_Versenden(
                      URL_L,
                      MsgType_P,
                      Parameter_L,
                      ResponseText_L,
                      SalSetup_LT."DHL Application ID Vers.",
                      SalSetup_LT."DHL Application Token Vers.",
                      true,                         // Basic Auth.
                      HttpMethod_L::GET,
                      HeaderValue_LTT,
                      ContentType_L,                // Content Type
                      false,                        // Show Error
                      false,                        // Convert CodePage
                      WebRequestHost_L) then begin
                    if ResponseText_L.Length() = 0 then
                        Error(NoResponseErr, MsgType_P);
                    ResponseFileName_L := SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P, ResponseText_L, MsgType_P);
                end else
                    Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
            until SalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CallWebServiceSoap(MsgType_P: Text)
    var
        SalSetup_LT: Record "Ship. Ag. Label Setup";
        EDIEventJournal_LT: Record "EDI Event Journal";
        XmlBuffer_LTT: Record "Ship. Ag. Label XML Buffer" temporary;
        HeaderValue_LTT: Record "Name/Value Buffer" temporary;
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
        RequestText_L: BigText;
        ResponseText_L: BigText;
        HttpMethod_L: Option GET,POST;
        RequestFileName_L: Text[250];
        ResponseFileName_L: Text;
        URL_L: Text;
        ContentType_L: Text;
        WebRequestHost_L: Text;
        NoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestNotPossibleErr: Label 'The request "%1" for DHL was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, URL_L, false);

        SalHeader_GTT.Reset();
        SalHeader_GTT.SetRange("Interface Type", SalHeader_GTT."Interface Type"::"DHL Versenden");
        if SalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat

                if SalSetup_LT."DHL Test Mode Vers." and (SalSetup_LT."Mail for Test Mode" <> '') then
                    SalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                BuildRequestBufferSoap(SalSetup_LT, MsgType_P, XmlBuffer_LTT);

                RequestFileName_L := SalMgt_LC.SaveRequestToFile(XmlBuffer_LTT,
                                                                 SalSetup_LT,
                                                                 'REQUEST_' + MsgType_P,
                                                                 RequestText_L,
                                                                 GetFileExt(SalSetup_LT),
                                                                 SalHeader_GTT."Interface Type");

                SalMgt_LC.SetRequestHeaderValue(HeaderValue_LTT, 'Accept-Encoding', 'gzip,deflate');

                if not SalSetup_LT."DHL Test Mode Vers." then begin
                    SalMgt_LC.SetRequestHeaderValue(HeaderValue_LTT, 'SOAPAction', '"urn:' + MsgType_P + '"'); // z. B. createShipmentOrder
                    ContentType_L := 'text/xml;charset=UTF-8';
                    WebRequestHost_L := 'cig.dhl.de'; // ev. per Setup einsteuern wenn sich das je ändert
                end else
                    ContentType_L := 'application/soap+xml;charset=UTF-8;action="urn:' + MsgType_P + '"';

                if SalMgt_LC.SendHttpRequestDotNet_DHL_Versenden(
                      URL_L,
                      RequestText_L,
                      ResponseText_L,
                      SalSetup_LT."DHL Application ID Vers.",
                      SalSetup_LT."DHL Application Token Vers.",
                      true,                  // Basic Auth.
                      HttpMethod_L::POST,
                      HeaderValue_LTT,
                      ContentType_L,
                      false,                 // Show Error
                      false,                 // Convert CodePage
                      WebRequestHost_L) then begin
                    if ResponseText_L.Length() = 0 then
                        Error(NoResponseErr, MsgType_P);
                    ResponseFileName_L := SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P, ResponseText_L, MsgType_P);
                end else
                    Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
            until SalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CheckLabelBuffer(MsgType_P: Text)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        MessageTypeMustBeSpecifiedErr: Label 'For message type %1 %2 must be specified.', Comment = '%1 %2';
    begin
        ShippingAgent_LT.Get(SalHeader_GTT."Shipping Agent Code");
        ShippingAgent_LT.TestField("Interface Type", ShippingAgent_LT."Interface Type"::"DHL Versenden");

        case MsgType_P of
            'createShipmentOrder':
                begin
                    SalHeader_GTT.TestField("Shipment Date");
                    SalHeader_GTT.TestField("To Name");                         // Adressprüfung
                    if SalHeader_GTT."DHL Receiver Type" = SalHeader_GTT."DHL Receiver Type"::Address then
                        SalHeader_GTT.TestField("To Address");
                    SalHeader_GTT.TestField("To City");
                    SalHeader_GTT.TestField("To Post Code");
                    SalHeader_GTT.TestField("To Country/Region Code");

                    if SalHeader_GTT."Is COD" then begin
                        SalLine_GTT.Reset();
                        SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                        SalHeader_GTT."DHL Multipack" := SalLine_GTT.Count() > 1;   // bei Nachnahme mit mehreren Paketen -> Multipack
                        SalHeader_GTT."DHL allow partially delivery" := false;    // mehrere Nachnahme-Pakete immer zusammen ausliefern
                    end;

                end;
            'getLabel':
                begin
                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if SalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, SalLine_GTT.FieldCaption(SalLine_GTT."Request - Tracking-ID"));
                end;
            'deleteShipmentOrder':
                begin
                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if SalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, SalLine_GTT.FieldCaption(SalLine_GTT."Request - Tracking-ID"));
                end;
            'getExportDoc':
                begin
                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if SalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, SalLine_GTT.FieldCaption(SalLine_GTT."Request - Tracking-ID"));
                end;
            'sendungsverfolgung':
                begin
                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if SalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, SalLine_GTT.FieldCaption(SalLine_GTT."Request - Tracking-ID"));
                end;
        end;
    end;

    local procedure BuildRequestBufferRest(SalSetup_PT: Record "Ship. Ag. Label Setup"; MsgType_P: Text; var Parameter_P: Text)
    var
        UnknownMessageTypeErr: Label 'Unknown Message Type %1.', Comment = '%1';
    begin
        CheckLabelBuffer(MsgType_P);

        Clear(Parameter_P);

        case MsgType_P of
            'sendungsverfolgung':
                CreateRequest_Sendungsverfolgung(Parameter_P, SalSetup_PT);
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure BuildRequestBufferSoap(SalSetup_PT: Record "Ship. Ag. Label Setup"; MsgType_P: Text; var XmlBuffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary)
    var
        UnknownMessageTypeErr: Label 'Unknown Message Type %1.', Comment = '%1';
    begin
        CheckLabelBuffer(MsgType_P);

        XmlBuffer_PTT.Reset();
        XmlBuffer_PTT.DeleteAll();

        case MsgType_P of
            'createShipmentOrder':
                CreateRequest_CreateShipmentOrder(XmlBuffer_PTT, SalSetup_PT);
            'getLabel':
                CreateRequest_GetLabel(XmlBuffer_PTT, SalSetup_PT);
            'deleteShipmentOrder':
                CreateRequest_DeleteShipmentOrder(XmlBuffer_PTT, SalSetup_PT);
            'getExportDoc':
                CreateRequest_GetExportDoc(XmlBuffer_PTT, SalSetup_PT);
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure CreateRequest_Sendungsverfolgung(var Parameter_P: Text; SalSetup_PT: Record "Ship. Ag. Label Setup")
    begin
        Parameter_P := '?xml=%3C%3Fxml%20version%3D%221.0%22%20encoding%3D%22UTF-8%22%20standalone%3D%22no%22%3F%3E%3Cdata%20appname%3D%';
        if SalSetup_PT."DHL Test Mode Vers." then
            Parameter_P += '22zt12345'
        else
            Parameter_P += SalSetup_PT."DHL Application ID Vers.";
        Parameter_P += '%22%20language-code%3D%22de%22%20password%3D%22';
        if SalSetup_PT."DHL Test Mode Vers." then
            Parameter_P += 'geheim'
        else
            Parameter_P += SalSetup_PT."DHL Application Token Vers.";
        Parameter_P += '%22%20piece-code%3D%22';

        SalLine_GTT.Reset();
        SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
        SalLine_GTT.FindFirst();
        Parameter_P := Parameter_P + SalLine_GTT."Request - Tracking-ID";

        Parameter_P += '%22%20request%3D%22';
        Parameter_P += 'd-get-piece-detail';  // 'd-get-piece', 'd-get-piece-events'
        Parameter_P += '%22%2F%3E';
    end;

    local procedure CreateRequest_CreateShipmentOrder(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; SalSetup_PT: Record "Ship. Ag. Label Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');
        SetAttrib(Buffer_PTT, 'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"');
        StartNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'cis:Authentification');
        ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Cis User Vers.");         // 2222222222_01
        ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Cis Signature Vers.");    // pass
        EndinNode(Buffer_PTT, 'cis:Authentification');
        EndinNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'bus:CreateShipmentOrderRequest');
        StartNode(Buffer_PTT, 'bus:Version');
        ValueNode(Buffer_PTT, 'majorRelease', '2');
        ValueNode(Buffer_PTT, 'minorRelease', '0');
        EndinNode(Buffer_PTT, 'bus:Version');

        SalLine_GTT.Reset();
        SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
        SalLine_GTT.FindSet();
        repeat
            BuildTagShipmentOrder(Buffer_PTT, SalSetup_PT);
        until SalLine_GTT.Next() = 0;

        EndinNode(Buffer_PTT, 'bus:CreateShipmentOrderRequest');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure BuildTagShipmentOrder(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; SalSetup_PT: Record "Ship. Ag. Label Setup")
    var
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
    begin
        StartNode(Buffer_PTT, 'ShipmentOrder');
        ValueNode(Buffer_PTT, 'sequenceNumber', Format(SalLine_GTT."Line No."));
        StartNode(Buffer_PTT, 'Shipment');
        StartNode(Buffer_PTT, 'ShipmentDetails');
        ValueNode(Buffer_PTT, 'product', SalHeader_GTT."DHL ProductCode");                 // V01PAK normles Inlands DHL Paket
        
        // immer 14-stellig "EKP(10) + Verfahren(2) + Teilnahme(2)"
        // EKP z.B. 2222222222
        // Verfahren one of "01,06,53,54,55,82,86"
        // Teilnahme '01' bis '99' oder 'AA' bis 'ZZ' wird von DHL-Kundenservice vergeben - Unterscheidung zwecks Standort oder Abrechnung
        ValueNode(Buffer_PTT, 'cis:accountNumber',
          SalSetup_PT."DHL Cis EKP Vers." +
          SalHeader_GTT."DHL Verfahren" +
          SalHeader_GTT."DHL Teilnahme");
        if SalLine_GTT."Reference No." <> '' then
            ValueNode(Buffer_PTT, 'customerReference', SalLine_GTT."Reference No.");
        ValueNode(Buffer_PTT, 'shipmentDate', GetDate(SalHeader_GTT."Shipment Date"));

        if SalHeader_GTT."DHL Return Label" then begin
            // immer 14-stellig "EKP(10) + Verfahren(2) + Teilnahme(2)"
            // EKP z.B. 2222222222
            // Verfahren one of "07,83"
            // Teilnahme '01' bis '99' oder 'AA' bis 'ZZ' wird von DHL-Kundenservice vergeben - Unterscheidung zwecks Standort oder Abrechnung
            ValueNode(Buffer_PTT, 'returnShipmentAccountNumber',
              SalSetup_PT."DHL Cis EKP Vers." +
              '07' +
              '03');
            ValueNode(Buffer_PTT, 'returnShipmentReference', SalLine_GTT."Reference No.");
        end;

        BuildTagShipmentItem(Buffer_PTT);

        if SalHeader_GTT."DHL Go Green" or
           SalHeader_GTT."DHL Return Label" or
           SalHeader_GTT."Is COD" then
            StartNode(Buffer_PTT, 'Service');

        if SalHeader_GTT."DHL Go Green" then begin
            EmptyNode(Buffer_PTT, 'GoGreen');
            SetAttrib(Buffer_PTT, 'active="1"');
        end;

        if SalHeader_GTT."DHL Add. Insurance" then begin
            EmptyNode(Buffer_PTT, 'NoticeOfNonDeliverability');
            SetAttrib(Buffer_PTT, 'active="1"');
        end;

        if SalHeader_GTT."DHL Add. Insurance" then begin
            EmptyNode(Buffer_PTT, 'AdditionalInsurance');
            SetAttrib(Buffer_PTT, 'active="1"');
            SetAttrib(Buffer_PTT, CopyStr('insuranceAmount="' + SalMgt_LC.DecUsFormat(SalHeader_GTT."Insurance Amount") + '"', 1, 250));
        end;

        if SalHeader_GTT."DHL Return Label" then begin
            EmptyNode(Buffer_PTT, 'ReturnReceipt');
            SetAttrib(Buffer_PTT, 'active="1"');
        end;

        if SalHeader_GTT."Is COD" then begin                    // Nachnahme
            EmptyNode(Buffer_PTT, 'CashOnDelivery');
            SetAttrib(Buffer_PTT, 'active="1"');
            SetAttrib(Buffer_PTT, 'addFee="0"');
            SetAttrib(Buffer_PTT, CopyStr('codAmount="' + SalMgt_LC.DecUsFormat(SalHeader_GTT."COD Amount") + '"', 1, 250));
            // SalHeader_GTT."COD Currency Code"
        end;

        if SalHeader_GTT."DHL Go Green" or
           SalHeader_GTT."DHL Return Label" or
           SalHeader_GTT."Is COD" then
            EndinNode(Buffer_PTT, 'Service');

        if SalHeader_GTT.Notification in [SalHeader_GTT.Notification::"If Mail Address", SalHeader_GTT.Notification::Yes] then begin
            StartNode(Buffer_PTT, 'Notification');
            ValueNode(Buffer_PTT, 'recipientEmailAddress', SalHeader_GTT."To Email");
            EndinNode(Buffer_PTT, 'Notification');
        end;

        if SalHeader_GTT."Is COD" then begin                    // Nachnahme
            StartNode(Buffer_PTT, 'BankData');                      // Bankdaten
            ValueNode(Buffer_PTT, 'cis:accountOwner', SalHeader_GTT."Bank Account Owner");
            ValueNode(Buffer_PTT, 'cis:bankName', SalHeader_GTT."Bank Name");
            ValueNode(Buffer_PTT, 'cis:iban', DelChr(SalHeader_GTT."Bank Iban", '=', ' ')); // keine Leerzeichen in IBAN
            if SalHeader_GTT."Bank Note" <> '' then
                ValueNode(Buffer_PTT, 'cis:note1', SalHeader_GTT."Bank Note");
            //ValueNode(Buffer_PTT,'cis:note2',);
            ValueNode(Buffer_PTT, 'cis:bic', DelChr(SalHeader_GTT."Bank Bic", '=', ' '));
            EndinNode(Buffer_PTT, 'BankData');
        end;

        EndinNode(Buffer_PTT, 'ShipmentDetails');

        StartNode(Buffer_PTT, 'Shipper');
        StartNode(Buffer_PTT, 'Name');
        ValueNode(Buffer_PTT, 'cis:name1', SalHeader_GTT."From Name");
        if SalHeader_GTT."From Name 2" <> '' then
            ValueNode(Buffer_PTT, 'cis:name2', SalHeader_GTT."From Name 2");
        // ValueNode(Buffer_PTT,'cis:name3',);
        EndinNode(Buffer_PTT, 'Name');

        StartNode(Buffer_PTT, 'Address');
        if SalHeader_GTT."From Address 2" <> '' then
            ValueNode(Buffer_PTT, 'cis:streetName',
              SalHeader_GTT."From Address" + ' ' + SalHeader_GTT."From Address 2")
        else
            ValueNode(Buffer_PTT, 'cis:streetName', SalHeader_GTT."From Address");
        ValueNode(Buffer_PTT, 'cis:streetNumber', SalHeader_GTT."From Street No.");
        ValueNode(Buffer_PTT, 'cis:zip', SalHeader_GTT."From Post Code");
        ValueNode(Buffer_PTT, 'cis:city', SalHeader_GTT."From City");
        StartNode(Buffer_PTT, 'cis:Origin');
        ValueNode(Buffer_PTT, 'cis:countryISOCode', SalMgt_LC.GetCountryIsoCode(SalHeader_GTT."From Country/Region Code"));
        EndinNode(Buffer_PTT, 'cis:Origin');
        EndinNode(Buffer_PTT, 'Address');
        StartNode(Buffer_PTT, 'Communication');
        if SalHeader_GTT."From Email" <> '' then
            ValueNode(Buffer_PTT, 'cis:email', SalHeader_GTT."From Email");
        if SalHeader_GTT."From Contact" <> '' then
            ValueNode(Buffer_PTT, 'cis:contactPerson', SalHeader_GTT."From Contact");
        ValueNode(Buffer_PTT, 'cis:phone', SalHeader_GTT."From Phone");
        EndinNode(Buffer_PTT, 'Communication');
        EndinNode(Buffer_PTT, 'Shipper');

        StartNode(Buffer_PTT, 'Receiver');
        ValueNode(Buffer_PTT, 'cis:name1', SalHeader_GTT."To Name");

        case SalHeader_GTT."DHL Receiver Type" of
            SalHeader_GTT."DHL Receiver Type"::Address:
                begin
                    StartNode(Buffer_PTT, 'Address');
                    if SalHeader_GTT."To Name 2" <> '' then
                        ValueNode(Buffer_PTT, 'cis:name2', SalHeader_GTT."To Name 2");
                    //ValueNode(Buffer_PTT,'cis:name3',);
                    if SalHeader_GTT."To Address 2" <> '' then
                        ValueNode(Buffer_PTT, 'cis:streetName', SalHeader_GTT."To Address" + ' ' +
                          SalHeader_GTT."To Address 2")
                    else
                        ValueNode(Buffer_PTT, 'cis:streetName', SalHeader_GTT."To Address");
                    ValueNode(Buffer_PTT, 'cis:streetNumber', SalHeader_GTT."To Street No.");
                    ValueNode(Buffer_PTT, 'cis:zip', SalHeader_GTT."To Post Code");
                    ValueNode(Buffer_PTT, 'cis:city', SalHeader_GTT."To City");
                    StartNode(Buffer_PTT, 'cis:Origin');
                    ValueNode(Buffer_PTT, 'cis:countryISOCode', SalMgt_LC.GetCountryIsoCode(SalHeader_GTT."To Country/Region Code"));
                    EndinNode(Buffer_PTT, 'cis:Origin');
                    EndinNode(Buffer_PTT, 'Address');
                end;
            SalHeader_GTT."DHL Receiver Type"::Packstation:
                begin
                    StartNode(Buffer_PTT, 'Packstation');
                    ValueNode(Buffer_PTT, 'cis:postNumber', SalHeader_GTT."DHL Post No.");
                    ValueNode(Buffer_PTT, 'cis:packstationNumber', SalHeader_GTT."DHL Packstation No.");
                    ValueNode(Buffer_PTT, 'cis:zip', SalHeader_GTT."To Post Code");
                    ValueNode(Buffer_PTT, 'cis:city', SalHeader_GTT."To City");
                    EndinNode(Buffer_PTT, 'Packstation');
                end;
            SalHeader_GTT."DHL Receiver Type"::"Post Office":
                begin
                    StartNode(Buffer_PTT, 'Postfiliale');
                    ValueNode(Buffer_PTT, 'cis:postNumber', SalHeader_GTT."DHL Post No.");
                    ValueNode(Buffer_PTT, 'cis:postfilialNumber', SalHeader_GTT."DHL Shop No.");
                    ValueNode(Buffer_PTT, 'cis:zip', SalHeader_GTT."To Post Code");
                    ValueNode(Buffer_PTT, 'cis:city', SalHeader_GTT."To City");
                    EndinNode(Buffer_PTT, 'Postfiliale');
                end;
            SalHeader_GTT."DHL Receiver Type"::"Parcel Shop":
                begin
                    StartNode(Buffer_PTT, 'ParcelShop');
                    ValueNode(Buffer_PTT, 'cis:parcelShopNumber', SalHeader_GTT."DHL Shop No.");
                    ValueNode(Buffer_PTT, 'cis:streetName', SalHeader_GTT."To Address");
                    ValueNode(Buffer_PTT, 'cis:streetNumber', SalHeader_GTT."To Street No.");
                    ValueNode(Buffer_PTT, 'cis:zip', SalHeader_GTT."To Post Code");
                    ValueNode(Buffer_PTT, 'cis:city', SalHeader_GTT."To City");
                    EndinNode(Buffer_PTT, 'ParcelShop');
                end;
        end;
        StartNode(Buffer_PTT, 'Communication');
        if SalHeader_GTT."To Email" <> '' then
            ValueNode(Buffer_PTT, 'cis:email', SalHeader_GTT."To Email")
        else
            if SalHeader_GTT."To Contact" <> '' then
                ValueNode(Buffer_PTT, 'cis:contactPerson', SalHeader_GTT."To Contact")
            else
                ValueNode(Buffer_PTT, 'cis:phone', SalHeader_GTT."To Phone");
        EndinNode(Buffer_PTT, 'Communication');
        EndinNode(Buffer_PTT, 'Receiver');

        if SalHeader_GTT."DHL Return Label" then begin
            StartNode(Buffer_PTT, 'ReturnReceiver');
            StartNode(Buffer_PTT, 'Name');
            ValueNode(Buffer_PTT, 'cis:name1', SalHeader_GTT."From Name");
            if SalHeader_GTT."From Name 2" <> '' then
                ValueNode(Buffer_PTT, 'cis:name2', SalHeader_GTT."From Name 2");
            // ValueNode(Buffer_PTT,'cis:name3',);
            EndinNode(Buffer_PTT, 'Name');

            StartNode(Buffer_PTT, 'Address');
            if SalHeader_GTT."From Address 2" <> '' then
                ValueNode(Buffer_PTT, 'cis:streetName',
                  SalHeader_GTT."From Address" + ' ' + SalHeader_GTT."From Address 2")
            else
                ValueNode(Buffer_PTT, 'cis:streetName', SalHeader_GTT."From Address");
            ValueNode(Buffer_PTT, 'cis:streetNumber', SalHeader_GTT."From Street No.");
            ValueNode(Buffer_PTT, 'cis:zip', SalHeader_GTT."From Post Code");
            ValueNode(Buffer_PTT, 'cis:city', SalHeader_GTT."From City");
            StartNode(Buffer_PTT, 'cis:Origin');
            ValueNode(Buffer_PTT, 'cis:countryISOCode', SalMgt_LC.GetCountryIsoCode(SalHeader_GTT."From Country/Region Code"));
            EndinNode(Buffer_PTT, 'cis:Origin');
            EndinNode(Buffer_PTT, 'Address');
            StartNode(Buffer_PTT, 'Communication');
            if SalHeader_GTT."From Email" <> '' then
                ValueNode(Buffer_PTT, 'cis:email', SalHeader_GTT."From Email");
            if SalHeader_GTT."From Contact" <> '' then
                ValueNode(Buffer_PTT, 'cis:contactPerson', SalHeader_GTT."From Contact");
            ValueNode(Buffer_PTT, 'cis:phone', SalHeader_GTT."From Phone");
            EndinNode(Buffer_PTT, 'Communication');
            EndinNode(Buffer_PTT, 'ReturnReceiver');
        end;

        if SalHeader_GTT."DHL Export Doc." then begin
            StartNode(Buffer_PTT, 'ExportDocument');
            //ValueNode(Buffer_PTT,'invoiceNumber',);
            ValueNode(Buffer_PTT, 'exportType', 'OTHER');   // "OTHER", "PRESENT", "COMMERCIAL_SAMPLE", "DOCUMENT", "RETURN_OF_GOODS"
            ValueNode(Buffer_PTT, 'exportTypeDescription', 'permanent'); // wenn OTHER
            ValueNode(Buffer_PTT, 'termsOfTrade', 'DDP');   // DDP, DXV, DDU, DDX
            ValueNode(Buffer_PTT, 'placeOfCommital', SalHeader_GTT."To City");
            //ValueNode(Buffer_PTT,'additionalFee','1.00');
            StartNode(Buffer_PTT, 'ExportDocPosition');    // 0 bis 6 mal
            ValueNode(Buffer_PTT, 'description', 'bag');
            ValueNode(Buffer_PTT, 'countryCodeOrigin', 'DE');
            ValueNode(Buffer_PTT, 'customsTariffNumber', '39262000');
            ValueNode(Buffer_PTT, 'amount', '15');
            ValueNode(Buffer_PTT, 'netWeightInKG', '0.2'); //SalMgt_LC.DecUsFormat(SalLine_GTT."Pack. Weight"));
            ValueNode(Buffer_PTT, 'customsValue', '12.00');
            EndinNode(Buffer_PTT, 'ExportDocPosition');
            EndinNode(Buffer_PTT, 'ExportDocument');
        end;

        EndinNode(Buffer_PTT, 'Shipment');
        ValueNode(Buffer_PTT, 'labelResponseType', 'B64'); // alternativ 'URL' zum Download
        EndinNode(Buffer_PTT, 'ShipmentOrder');
    end;

    local procedure BuildTagShipmentItem(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary)
    var
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
    begin
        StartNode(Buffer_PTT, 'ShipmentItem');
        ValueNode(Buffer_PTT, 'weightInKG', SalMgt_LC.DecUsFormat(SalLine_GTT."Pack. Weight"));
        if SalLine_GTT."Pack. Length" > 0 then
            ValueNode(Buffer_PTT, 'lengthInCM', SalMgt_LC.DecUsFormat(SalLine_GTT."Pack. Length"));
        if SalLine_GTT."Pack. Width" > 0 then
            ValueNode(Buffer_PTT, 'widthInCM', SalMgt_LC.DecUsFormat(SalLine_GTT."Pack. Width"));
        if SalLine_GTT."Pack. Height" > 0 then
            ValueNode(Buffer_PTT, 'heightInCM', SalMgt_LC.DecUsFormat(SalLine_GTT."Pack. Height"));
        EndinNode(Buffer_PTT, 'ShipmentItem');
    end;

    local procedure CreateRequest_GetLabel(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; SalSetup_PT: Record "Ship. Ag. Label Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');

        StartNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'cis:Authentification');
        ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Cis User Vers.");         // 2222222222_01
        ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Cis Signature Vers.");    // pass
        EndinNode(Buffer_PTT, 'cis:Authentification');
        EndinNode(Buffer_PTT, 'soapenv:Header');

        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'bus:GetLabelRequest');
        StartNode(Buffer_PTT, 'bus:Version');
        ValueNode(Buffer_PTT, 'majorRelease', '2');
        ValueNode(Buffer_PTT, 'minorRelease', '0');
        EndinNode(Buffer_PTT, 'bus:Version');

        SalLine_GTT.Reset();
        SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
        SalLine_GTT.FindSet();
        repeat
            if SalLine_GTT."Request - Tracking-ID" <> '' then
                ValueNode(Buffer_PTT, 'cis:shipmentNumber', SalLine_GTT."Request - Tracking-ID");
        until SalLine_GTT.Next() = 0;

        ValueNode(Buffer_PTT, 'labelResponseType', 'B64');
        //ValueNode(Buffer_PTT,'labelResponseType','URL');

        EndinNode(Buffer_PTT, 'bus:GetLabelRequest');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_DeleteShipmentOrder(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; SalSetup_PT: Record "Ship. Ag. Label Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');

        StartNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'cis:Authentification');
        ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Cis User Vers.");         // 2222222222_01
        ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Cis Signature Vers.");    // pass
        EndinNode(Buffer_PTT, 'cis:Authentification');
        EndinNode(Buffer_PTT, 'soapenv:Header');

        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'bus:DeleteShipmentOrderRequest');
        StartNode(Buffer_PTT, 'bus:Version');
        ValueNode(Buffer_PTT, 'majorRelease', '2');
        ValueNode(Buffer_PTT, 'minorRelease', '0');
        EndinNode(Buffer_PTT, 'bus:Version');

        SalLine_GTT.Reset();
        SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
        SalLine_GTT.FindSet();
        repeat
            if SalLine_GTT."Request - Tracking-ID" <> '' then
                ValueNode(Buffer_PTT, 'cis:shipmentNumber', SalLine_GTT."Request - Tracking-ID");
        until SalLine_GTT.Next() = 0;

        EndinNode(Buffer_PTT, 'bus:DeleteShipmentOrderRequest');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_GetExportDoc(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; SalSetup_PT: Record "Ship. Ag. Label Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');

        StartNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'cis:Authentification');
        ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Cis User Vers.");         // 2222222222_01
        ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Cis Signature Vers.");    // pass
        EndinNode(Buffer_PTT, 'cis:Authentification');
        EndinNode(Buffer_PTT, 'soapenv:Header');

        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'bus:GetExportDocRequest');
        StartNode(Buffer_PTT, 'bus:Version');
        ValueNode(Buffer_PTT, 'majorRelease', '2');
        ValueNode(Buffer_PTT, 'minorRelease', '0');
        EndinNode(Buffer_PTT, 'bus:Version');

        SalLine_GTT.Reset();
        SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
        SalLine_GTT.FindSet();
        repeat
            if SalLine_GTT."Request - Tracking-ID" <> '' then
                ValueNode(Buffer_PTT, 'cis:shipmentNumber', SalLine_GTT."Request - Tracking-ID");
        until SalLine_GTT.Next() = 0;

        EndinNode(Buffer_PTT, 'bus:GetExportDocRequest');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure SaveResponseToFile(SalSetup_PT: Record "Ship. Ag. Label Setup"; FileNamePart_P: Text; ResponseText_P: BigText; MsgType_P: Text) FileName_R: Text
    var
        FileMgt_LC: Codeunit "File Management";
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
        DotNet_XmlDocument_LC: Codeunit DotNet_XmlDocument_FN;
        TempFileName_L: Text;
        Window_L: Dialog;
        File_L: File;
        OutStream_L: OutStream;
        LabelFileName_L: Text;
        InStream_L: InStream;
        DoArchive_L: Boolean;
        ErrorMsg_L: Text;
        PrintLabelLbl: Label 'Print label %1\', Comment = '%1';
    begin
        FileName_R := '';
        SalSetup_PT.TestField("DHL Archive Response Vers.");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(SalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."DHL Archive Response Vers."), FileNamePart_P, '', true);

        case MsgType_P of
            'createShipmentOrder', 'getLabel', 'getExportDoc', 'sendungsverfolgung':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt(SalSetup_PT);
        TempFileName_L := TemporaryPath() + FileMgt_LC.GetFileName(FileName_R);
        File_L.WriteMode(true);
        File_L.TextMode(true);
        File_L.Create(TempFileName_L, TextEncoding::UTF8);
        File_L.CreateOutStream(OutStream_L);

        SalMgt_LC.DelFromBigText('soap:', ResponseText_P);
        SalMgt_LC.DelFromBigText('bcs:', ResponseText_P);
        SalMgt_LC.DelFromBigText('cis:', ResponseText_P);
        ResponseText_P.Write(OutStream_L);

        case MsgType_P of
            'createShipmentOrder':                                                       // im XML nach Sendungsverfolungsnr. und Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    DotNet_XmlDocument_LC.InitXmlDocument();
                    DotNet_XmlDocument_LC.Load(InStream_L);

                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_CreateShipmentOrder(DotNet_XmlDocument_LC, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                    until SalLine_GTT.Next() = 0;
                end;
            'getLabel':                                                                // im XML nach Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    DotNet_XmlDocument_LC.InitXmlDocument();
                    DotNet_XmlDocument_LC.Load(InStream_L);

                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_GetLabel(DotNet_XmlDocument_LC, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                    until SalLine_GTT.Next() = 0;
                end;
            'getExportDoc':                                                              // im XML nach Export Dokument suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    DotNet_XmlDocument_LC.InitXmlDocument();
                    DotNet_XmlDocument_LC.Load(InStream_L);

                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_GetLabel(DotNet_XmlDocument_LC, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                    until SalLine_GTT.Next() = 0;
                end;
            'sendungsverfolgung':
                begin
                    File_L.CreateInStream(InStream_L);
                    DotNet_XmlDocument_LC.InitXmlDocument();
                    DotNet_XmlDocument_LC.Load(InStream_L);

                    SalLine_GTT.Reset();
                    SalLine_GTT.SetRange("Entry No.", SalHeader_GTT."Entry No.");
                    SalLine_GTT.FindSet(true);
                    repeat
                        if SalLine_GTT."Request - Tracking-ID" <> '' then
                            GetRespValues_Sendungsverfolgung(DotNet_XmlDocument_LC, ErrorMsg_L);
                    until SalLine_GTT.Next() = 0;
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

    local procedure GetRespValues_GetLabel(var DotNet_XmlDocument_PC: Codeunit DotNet_XmlDocument_FN; SalSetup_PT: Record "Ship. Ag. Label Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
        DotNet_XmlNode_LC: Codeunit DotNet_XmlNode_FN;
        Base64_L: BigText;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//shipmentNumber[text()=''' + SalLine_GTT."Request - Tracking-ID" + ''']/following::labelData[1]';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            //SalLine_GTT."Label Url"  := Node_L.InnerText;
            SalLine_GTT."Label Path" := LabelFileName_P + Format(SalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Label File Type Vers.");
            //SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path");

            Clear(Base64_L);
            Base64_L.AddText(DotNet_XmlNode_LC.InnerText());
            SalMgt_LC.Base64ToFile(Base64_L, SalLine_GTT."Label Path", false);

            if SalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, SalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, SalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Label File Type Vers.",
                                    SalSetup_PT."Interface Type"::"DHL Versenden", false);
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'labelData');
            xPath_L := '//shipmentNumber[text()=''' + SalLine_GTT."Request - Tracking-ID" + ''']/following::Status/statusText';
            if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then
                ErrorMsg_P := DotNet_XmlNode_LC.InnerText();
            exit(ErrorMsg_P = '');
        end;

        SalLine_GTT.Modify();
    end;

    local procedure GetRespValues_CreateShipmentOrder(var DotNet_XmlDocument_PC: Codeunit DotNet_XmlDocument_FN; SalSetup_PT: Record "Ship. Ag. Label Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
        DotNet_XmlNode_LC: Codeunit DotNet_XmlNode_FN;
        Base64_L: BigText;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//sequenceNumber[text()=' + Format(SalLine_GTT."Line No.") + ']/following-sibling::LabelData/shipmentNumber';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            SalLine_GTT."Response - Tracking-ID" := CopyStr(DotNet_XmlNode_LC.InnerText(), 1, 30);
            SalLine_GTT."Response - Shipment Number" := SalLine_GTT."Request - Shipment Number";
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'shipmentNumber');
            xPath_L := '//sequenceNumber[text()=' + Format(SalLine_GTT."Line No.") + ']/following-sibling::LabelData/Status/statusMessage';
            if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then
                ErrorMsg_P := DotNet_XmlNode_LC.InnerText();
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//sequenceNumber[text()=' + Format(SalLine_GTT."Line No.") + ']/following-sibling::LabelData/labelData';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            //SalLine_GTT."Label Url" := ; wir fragen jetzt auch für DHL Base64 ab
            SalLine_GTT."Label Path" :=
              LabelFileName_P + '_' + SalLine_GTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."DHL Label File Type Vers.");
            //SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path"); wir fragen jetzt auch für DHL Base64 ab

            Clear(Base64_L);
            Base64_L.AddText(DotNet_XmlNode_LC.InnerText());
            SalMgt_LC.Base64ToFile(Base64_L, SalLine_GTT."Label Path", false);

            if SalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, SalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, SalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Label File Type Vers.",
                                    SalSetup_PT."Interface Type"::"DHL Versenden", false);

        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'labelData');
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//sequenceNumber[text()=' + Format(SalLine_GTT."Line No.") + ']/following-sibling::LabelData/exportLabelData';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            //SalLine_GTT."Label Url" := ; wir fragen jetzt auch für DHL Base64 ab
            SalLine_GTT."Exp. Doc. Path" :=
              LabelFileName_P + '_ExpDoc_' + SalLine_GTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."DHL Label File Type Vers.");

            Clear(Base64_L);
            Base64_L.AddText(DotNet_XmlNode_LC.InnerText());
            SalMgt_LC.Base64ToFile(Base64_L, SalLine_GTT."Exp. Doc. Path", false);

            if SalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, SalLine_GTT."Exp. Doc. Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, SalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Label File Type Vers.",
                                    SalSetup_PT."Interface Type"::"DHL Versenden", false);
        end;


        SalLine_GTT.Modify();
        exit(true);
    end;

    local procedure GetRespValues_GetExpDoc(var DotNet_XmlDocument_PC: Codeunit DotNet_XmlDocument_FN; SalSetup_PT: Record "Ship. Ag. Label Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
        DotNet_XmlNode_LC: Codeunit DotNet_XmlNode_FN;
        Base64_L: BigText;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//shipmentNumber[text()=''' + SalLine_GTT."Request - Tracking-ID" + ''']/following::exportDocData[1]';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            //SalLine_GTT."Label Url"  := Node_L.InnerText;
            SalLine_GTT."Label Path" := LabelFileName_P + Format(SalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Label File Type Vers.");
            SalLine_GTT."Response - Shipment Number" := SalLine_GTT."Request - Shipment Number";
            SalLine_GTT."Response - Tracking-ID" := SalLine_GTT."Request - Tracking-ID";
            //SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path");

            Clear(Base64_L);
            Base64_L.AddText(DotNet_XmlNode_LC.InnerText());
            SalMgt_LC.Base64ToFile(Base64_L, SalLine_GTT."Label Path", false);

            if SalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, SalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, SalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Label File Type Vers.",
                                    SalSetup_PT."Interface Type"::"DHL Versenden", false);
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'exportDocData');
            xPath_L := '//shipmentNumber[text()=''' + SalLine_GTT."Request - Tracking-ID" + ''']/following::Status/statusText';
            if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then
                ErrorMsg_P := DotNet_XmlNode_LC.InnerText();
            exit(ErrorMsg_P = '');
        end;

        SalLine_GTT.Modify();
    end;

    local procedure GetRespValues_Sendungsverfolgung(var DotNet_XmlDocument_PC: Codeunit DotNet_XmlDocument_FN; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
        DotNet_XmlNode_LC: Codeunit DotNet_XmlNode_FN;
        DotNet_XmlNode2_LC: Codeunit DotNet_XmlNode_FN;
        DotNet_XmlNodeList_LC: Codeunit DotNet_XmlNodeList_FN;
        DotNet_XmlNodeList2_LC: Codeunit DotNet_XmlNodeList_FN;
        DotNet_XmlAttribute_LC: Codeunit DotNet_XmlAttribute_FN;
        Loop_L: Integer;
        DetailLoop_L: Integer;
        xPath_L: Text;
        RecipientName_L: Text;
        RecipientIdText_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        SalLine_GTT."Response - Tracking-ID" := SalLine_GTT."Request - Tracking-ID";
        SalLine_GTT."Response - Shipment Number" := SalLine_GTT."Request - Shipment Number";

        xPath_L := '//data[@name=''piece-shipment''][@piece-code=''' + SalLine_GTT."Request - Tracking-ID" + ''']';
        SalMgt_LC.FindNodeList(DotNet_XmlDocument_PC, DotNet_XmlNodeList_LC, xPath_L);
        if not DotNet_XmlNodeList_LC.IsDotNetNull() then
            for Loop_L := 1 to DotNet_XmlNodeList_LC.Count() do begin
                DotNet_XmlNodeList_LC.Item(Loop_L - 1, DotNet_XmlNode_LC);

                if SalMgt_LC.FindAttribute(DotNet_XmlNode_LC, DotNet_XmlAttribute_LC, 'recipient-name') then
                    RecipientName_L := DotNet_XmlAttribute_LC.Value();
                if SalMgt_LC.FindAttribute(DotNet_XmlNode_LC, DotNet_XmlAttribute_LC, 'recipient-id-text') then
                    RecipientIdText_L := DotNet_XmlAttribute_LC.Value();

                xPath_L := '//data[@name=''piece-shipment''][@piece-code=''' + SalLine_GTT."Request - Tracking-ID" + ''']/child::data/child::data';
                SalMgt_LC.FindNodeList(DotNet_XmlDocument_PC, DotNet_XmlNodeList2_LC, xPath_L);
                if not DotNet_XmlNodeList2_LC.IsDotNetNull() then
                    for DetailLoop_L := 1 to DotNet_XmlNodeList2_LC.Count() do begin
                        DotNet_XmlNodeList2_LC.Item(DetailLoop_L - 1, DotNet_XmlNode2_LC);

                        SalTracking_GTT.Init();
                        SalTracking_GTT."Entry No." := SalLine_GTT."Entry No.";
                        SalTracking_GTT."Label Line No." := SalLine_GTT."Line No.";
                        SalTracking_GTT."Tracking Line No." := DetailLoop_L;
                        SalTracking_GTT."Tracking-ID" := SalLine_GTT."Request - Tracking-ID";
                        SalTracking_GTT."Shipment Number" := SalLine_GTT."Request - Shipment Number";

                        if SalMgt_LC.FindAttribute(DotNet_XmlNode2_LC, DotNet_XmlAttribute_LC, 'event-short-status') then
                            SalTracking_GTT."Tracking Status" := CopyStr(DotNet_XmlAttribute_LC.Value(), 1, 250);

                        if SalMgt_LC.FindAttribute(DotNet_XmlNode2_LC, DotNet_XmlAttribute_LC, 'event-timestamp') then begin
                            // z.B. 17.03.2016 11:44
                            if not Evaluate(SalTracking_GTT."Tracking Date", CopyStr(DotNet_XmlAttribute_LC.Value(), 1, 10)) then
                                SalTracking_GTT."Tracking Date" := 0D;
                            if not Evaluate(SalTracking_GTT."Tracking Time", CopyStr(DotNet_XmlAttribute_LC.Value(), 12)) then
                                SalTracking_GTT."Tracking Time" := 0T;
                        end;

                        //SalMgt_LC.FindAttribute(DetailNode_L,Attribute_L,'recipient-city');
                        if SalMgt_LC.FindAttribute(DotNet_XmlNode_LC, DotNet_XmlAttribute_LC, 'event-location') then
                            SalTracking_GTT."Tracking City" := CopyStr(DotNet_XmlAttribute_LC.Value(), 1, 100);

                        if SalMgt_LC.FindAttribute(DotNet_XmlNode2_LC, DotNet_XmlAttribute_LC, 'event-country') then
                            SalTracking_GTT."Tracking Country" := CopyStr(DotNet_XmlAttribute_LC.Value(), 1, 30);

                        if SalMgt_LC.FindAttribute(DotNet_XmlNode2_LC, DotNet_XmlAttribute_LC, 'ice') then
                            SalTracking_GTT."Event Code" := CopyStr(DotNet_XmlAttribute_LC.Value(), 1, 20);

                        SalTracking_GTT."Tracking Recipient" := CopyStr(RecipientName_L, 1, 50);
                        SalTracking_GTT."Tracking Recipient Descr." := CopyStr(RecipientIdText_L, 1, 100);
                        SalTracking_GTT.Insert();
                    end;
            end
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'data');
            exit(ErrorMsg_P = '');
        end;

        SalLine_GTT.Modify();
    end;

    local procedure GetSetup(var SalSetup_PT: Record "Ship. Ag. Label Setup"; var URL_P: Text; Rest_P: Boolean)
    var
        ShipAgLabelURL_LT: Record "Ship. Ag. Label URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if SalSetup_PT."DHL Test Mode Vers." then begin
            SalSetup_PT.TestField("DHL Test Url Vers. SOAP");
            if Rest_P then
                SalSetup_PT.TestField("DHL Test Url Vers. REST");
            SalSetup_PT.TestField("DHL Developer ID Vers.");
            SalSetup_PT.TestField("DHL Dev. Password Vers.");
            SalSetup_PT.TestField("DHL Test Cis User Vers.");
            SalSetup_PT.TestField("DHL Test Cis Signature Vers.");
            SalSetup_PT.TestField("DHL Test Cis EKP Vers.");

            SalSetup_PT."DHL Application ID Vers." := SalSetup_PT."DHL Developer ID Vers.";
            SalSetup_PT."DHL Application Token Vers." := SalSetup_PT."DHL Dev. Password Vers.";
            SalSetup_PT."DHL Url Vers. SOAP" := SalSetup_PT."DHL Test Url Vers. SOAP";
            SalSetup_PT."DHL Url Vers. REST" := SalSetup_PT."DHL Test Url Vers. REST";
            SalSetup_PT."DHL Cis User Vers." := SalSetup_PT."DHL Test Cis User Vers.";
            SalSetup_PT."DHL Cis Signature Vers." := SalSetup_PT."DHL Test Cis Signature Vers.";
            SalSetup_PT."DHL Cis EKP Vers." := SalSetup_PT."DHL Test Cis EKP Vers.";
        end;

        SalSetup_PT.TestField("DHL Archive Request Vers.");
        SalSetup_PT.TestField("DHL Archive Response Vers.");
        SalSetup_PT.TestField("DHL Application ID Vers.");
        SalSetup_PT.TestField("DHL Application Token Vers.");
        SalSetup_PT.TestField("DHL Url Vers. SOAP");
        if Rest_P then
            SalSetup_PT.TestField("DHL Url Vers. REST");
        SalSetup_PT.TestField("DHL Cis User Vers.");
        SalSetup_PT.TestField("DHL Cis Signature Vers.");
        SalSetup_PT.TestField("DHL Cis EKP Vers.");

        if Rest_P then
            ShipAgLabelURL_LT.Get(SalSetup_PT."DHL Url Vers. REST")
        else
            ShipAgLabelURL_LT.Get(SalSetup_PT."DHL Url Vers. SOAP");
        URL_P := ShipAgLabelURL_LT.URL;
    end;

    local procedure GetFileExt(SalSetup_PT: Record "Ship. Ag. Label Setup"): Text
    begin
        with SalSetup_PT do
            exit('xml');
            /*
            CASE "DHL File Extension" OF
             "DHL File Extension"::XML : EXIT('xml');
             "DHL File Extension"::TXT : EXIT('txt');
            END;
            */

    end;

    local procedure GetDate(Date_P: Date): Text[250]
    begin
        exit(Format(Date_P, 0, '<Year4>-<Month,2>-<Day,2>'));
    end;

    local procedure CopyLabelBufferToGlobal(var SalHeader_PTT: Record "Ship. Ag. Label Buffer Header" temporary; var SalLine_PTT: Record "Ship. Ag. Label Buffer Line" temporary)
    begin
        SalHeader_GTT.Reset();
        SalHeader_GTT.DeleteAll();
        SalLine_GTT.Reset();
        SalLine_GTT.DeleteAll();

        SalHeader_PTT.Reset();
        if SalHeader_PTT.FindSet() then
            repeat
                SalHeader_GTT.Init();
                SalHeader_GTT := SalHeader_PTT;
                SalHeader_GTT.Insert();
            until SalHeader_PTT.Next() = 0;

        SalLine_PTT.Reset();
        if SalLine_PTT.FindSet() then
            repeat
                SalLine_GTT.Init();
                SalLine_GTT := SalLine_PTT;
                SalLine_GTT.Insert();
            until SalLine_PTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetResponseLabelBuffer(var SalHeader_PTT: Record "Ship. Ag. Label Buffer Header" temporary; var SalLine_PTT: Record "Ship. Ag. Label Buffer Line" temporary)
    begin
        SalHeader_PTT.Reset();
        SalHeader_PTT.DeleteAll();
        SalLine_PTT.Reset();
        SalLine_PTT.DeleteAll();

        SalHeader_GTT.Reset();
        if SalHeader_GTT.FindSet() then
            repeat
                SalHeader_PTT.Init();
                SalHeader_PTT := SalHeader_GTT;
                SalHeader_PTT.Insert();
            until SalHeader_GTT.Next() = 0;

        SalLine_GTT.Reset();
        if SalLine_GTT.FindSet() then
            repeat
                SalLine_PTT.Init();
                SalLine_PTT := SalLine_GTT;
                SalLine_PTT.Insert();
            until SalLine_GTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetResponseTrackingBuffer(var SalTracking_PTT: Record "Ship. Ag. Tacking Buffer" temporary)
    begin
        SalTracking_PTT.Reset();
        SalTracking_PTT.DeleteAll();

        SalTracking_GTT.Reset();
        if SalTracking_GTT.FindSet() then
            repeat
                SalTracking_PTT.Init();
                SalTracking_PTT := SalTracking_GTT;
                SalTracking_PTT.Insert();
            until SalTracking_GTT.Next() = 0;
    end;

    local procedure StartNode(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Start, NodeName_P, '');
    end;

    local procedure EndinNode(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::"End", NodeName_P, '');
    end;

    local procedure EmptyNode(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Empty, NodeName_P, '');
    end;

    local procedure ValueNode(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; NodeName_P: Text[250]; Value_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Value, NodeName_P, Value_P);
    end;

    local procedure InsNode(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; LineType_P: Integer; NodeName_P: Text[250]; Value_P: Text[250])
    var
        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
    begin
        Value_P := ConvertStr(Value_P, '&', 'u');

        SalMgt_LC.InsNode(Buffer_PTT, LineType_P, NodeName_P, Value_P);
    end;

    local procedure SetAttrib(var Buffer_PTT: Record "Ship. Ag. Label XML Buffer" temporary; NewAttribute_P: Text[250])
    var
        MaxAttributesErr: Label 'A maximum %1 attributes can be stored per node.\\ Node %2 \Attrribute %3', Comment = '%1 %2 %3';
    begin
        with Buffer_PTT do begin
            case "Attribute Count" of
                0:
                    "Attribute 1" := NewAttribute_P;
                1:
                    "Attribute 2" := NewAttribute_P;
                2:
                    "Attribute 3" := NewAttribute_P;
                3:
                    "Attribute 4" := NewAttribute_P;
                4:
                    "Attribute 5" := NewAttribute_P;
                5:
                    "Attribute 6" := NewAttribute_P;
                else
                    Error(MaxAttributesErr, "Attribute Count", "Node Name", NewAttribute_P);
            end;
            "Attribute Count" += 1;
            Modify();
        end;
    end;
}

