/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232721 "BET FN Shpg Agt Lbl DHL Ship"
{
    Access = Internal;
    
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
        TempSalHeader_GTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalLine_GTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        TempSalTracking_GTT: Record "BET FN Shipping Agt Trkg Buf" temporary;
        RunMode_G: Integer;

    [Scope('OnPrem')]
    procedure SetMode_CreateShipmentOrder(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_GetLabel(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 20;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_DeleteShipmentOrder(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 30;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_GetExportDoc(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 40;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_Sendungsverfolgung(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 50;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    local procedure CallWebServiceRest(MsgType_P: Text)
    var
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        TempHeaderValue_LTT: Record "Name/Value Buffer" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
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

        TempSalTracking_GTT.Reset();
        if TempSalTracking_GTT.IsEmpty() then
            TempSalTracking_GTT.DeleteAll();

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::"DHL Shipping");
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat

                BuildRequestBufferRest(SalSetup_LT, MsgType_P, Parameter_L);

                RequestFileName_L := SalMgt_LC.SaveRestRequestToFile(Parameter_L,
                                                                     SalSetup_LT,
                                                                     'REQUEST_' + MsgType_P,
                                                                     GetFileExt(SalSetup_LT),
                                                                     TempSalHeader_GTT."Interface Type");

                if not SalSetup_LT."DHL Shipping Test Mode" then begin
                    ContentType_L := '';
                    WebRequestHost_L := 'cig.dhl.de'; // ev. per Setup einsteuern wenn sich das je ändert
                end else
                    ContentType_L := ''; //'text/xml;charset=UTF-8'; //'application/octet-stream';

                //SalMgt_LC.SetRequestHeaderValue(HeaderValue_LTT,'Accept-Encoding','gzip,deflate');
                if SalMgt_LC.SendHttpRestRequest_DHL_Versenden(
                // if SalMgt_LC.SendHttpRequest(
                      URL_L,
                      MsgType_P,
                      Parameter_L,
                      ResponseText_L,
                      SalSetup_LT."DHL Shipping Application ID",
                      SalSetup_LT."DHL Shipping Application Token",
                      true,                         // Basic Auth.
                      HttpMethod_L::GET,
                      TempHeaderValue_LTT,
                      ContentType_L,                // Content Type
                      false,                        // Show Error
                      false,                        // Convert CodePage
                      WebRequestHost_L) then begin
                    if ResponseText_L.Length() = 0 then
                        Error(NoResponseErr, MsgType_P);
                    ResponseFileName_L := SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P, ResponseText_L, MsgType_P);
                end else
                    Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
            until TempSalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CallWebServiceSoap(MsgType_P: Text)
    var
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        TempXmlBuffer_LTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary;
        TempHeaderValue_LTT: Record "Name/Value Buffer" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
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

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::"DHL Shipping");
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat

                if SalSetup_LT."DHL Shipping Test Mode" and (SalSetup_LT."Mail for Test Mode" <> '') then
                    TempSalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                BuildRequestBufferSoap(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                 SalSetup_LT,
                                                                 'REQUEST_' + MsgType_P,
                                                                 RequestText_L,
                                                                 GetFileExt(SalSetup_LT),
                                                                 TempSalHeader_GTT."Interface Type");

                SalMgt_LC.SetRequestHeaderValue(TempHeaderValue_LTT, 'Accept-Encoding', 'gzip,deflate');

                if not SalSetup_LT."DHL Shipping Test Mode" then begin
                    SalMgt_LC.SetRequestHeaderValue(TempHeaderValue_LTT, 'SOAPAction', '"urn:' + MsgType_P + '"'); // z. B. createShipmentOrder
                    ContentType_L := 'text/xml;charset=UTF-8';
                    WebRequestHost_L := 'cig.dhl.de'; // ev. per Setup einsteuern wenn sich das je ändert
                end else
                    ContentType_L := 'application/soap+xml;charset=UTF-8;action="urn:' + MsgType_P + '"';

                if SalMgt_LC.SendHttpRequest(
                      URL_L,
                      RequestText_L,
                      ResponseText_L,
                      SalSetup_LT."DHL Shipping Application ID",
                      SalSetup_LT."DHL Shipping Application Token",
                      true,                  // Basic Auth.
                      HttpMethod_L::POST,
                      TempHeaderValue_LTT,
                      ContentType_L,
                      false,                 // Show Error
                      false,                 // Convert CodePage
                      WebRequestHost_L) then begin
                    if ResponseText_L.Length() = 0 then
                        Error(NoResponseErr, MsgType_P);
                    ResponseFileName_L := SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P, ResponseText_L, MsgType_P);
                end else
                    Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
            until TempSalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CheckLabelBuffer(MsgType_P: Text)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        MessageTypeMustBeSpecifiedErr: Label 'For message type %1 %2 must be specified.', Comment = '%1 %2';
    begin
        ShippingAgent_LT.Get(TempSalHeader_GTT."Shipping Agent Code");
        ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::"DHL Shipping");

        case MsgType_P of
            'createShipmentOrder':
                begin
                    TempSalHeader_GTT.TestField("Shipment Date");
                    TempSalHeader_GTT.TestField("To Name");                         // Adressprüfung
                    if TempSalHeader_GTT."DHL Receiver Type" = TempSalHeader_GTT."DHL Receiver Type"::Address then
                        TempSalHeader_GTT.TestField("To Address");
                    TempSalHeader_GTT.TestField("To City");
                    TempSalHeader_GTT.TestField("To Post Code");
                    TempSalHeader_GTT.TestField("To Country/Region Code");

                    if TempSalHeader_GTT."Is COD" then begin
                        TempSalLine_GTT.Reset();
                        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                        TempSalHeader_GTT."DHL Multipack" := TempSalLine_GTT.Count() > 1;   // bei Nachnahme mit mehreren Paketen -> Multipack
                        TempSalHeader_GTT."DHL allow partially delivery" := false;    // mehrere Nachnahme-Pakete immer zusammen ausliefern
                    end;

                end;
            'getLabel':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Tracking-ID"));
                end;
            'deleteShipmentOrder':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Tracking-ID"));
                end;
            'getExportDoc':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Tracking-ID"));
                end;
            'sendungsverfolgung':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Tracking-ID", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Tracking-ID"));
                end;
        end;
    end;

    local procedure BuildRequestBufferRest(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; MsgType_P: Text; var Parameter_P: Text)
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

    local procedure BuildRequestBufferSoap(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; MsgType_P: Text; var XmlBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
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

    local procedure CreateRequest_Sendungsverfolgung(var Parameter_P: Text; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    begin
        Parameter_P := '?xml=%3C%3Fxml%20version%3D%221.0%22%20encoding%3D%22UTF-8%22%20standalone%3D%22no%22%3F%3E%3Cdata%20appname%3D%';
        if SalSetup_PT."DHL Shipping Test Mode" then
            Parameter_P += '22zt12345'
        else
            Parameter_P += SalSetup_PT."DHL Shipping Application ID";
        Parameter_P += '%22%20language-code%3D%22de%22%20password%3D%22';
        if SalSetup_PT."DHL Shipping Test Mode" then
            Parameter_P += 'geheim'
        else
            Parameter_P += SalSetup_PT."DHL Shipping Application Token";
        Parameter_P += '%22%20piece-code%3D%22';

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindFirst();
        Parameter_P := Parameter_P + TempSalLine_GTT."Request - Tracking-ID";

        Parameter_P += '%22%20request%3D%22';
        Parameter_P += 'd-get-piece-detail';  // 'd-get-piece', 'd-get-piece-events'
        Parameter_P += '%22%2F%3E';
    end;

    local procedure CreateRequest_CreateShipmentOrder(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Shipping Cis User");         // 2222222222_01
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Shipping Cis Signature");    // pass
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:CreateShipmentOrderRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:Version');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'majorRelease', '2');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'minorRelease', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            BuildTagShipmentOrder(Buffer_PTT, SalSetup_PT);
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:CreateShipmentOrderRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure BuildTagShipmentOrder(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentOrder');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'sequenceNumber', Format(TempSalLine_GTT."Line No."));
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Shipment');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentDetails');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'product', TempSalHeader_GTT."DHL ProductCode");                 // V01PAK normles Inlands DHL Paket

        // immer 14-stellig "EKP(10) + Verfahren(2) + Teilnahme(2)"
        // EKP z.B. 2222222222
        // Verfahren one of "01,06,53,54,55,82,86"
        // Teilnahme '01' bis '99' oder 'AA' bis 'ZZ' wird von DHL-Kundenservice vergeben - Unterscheidung zwecks Standort oder Abrechnung
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:accountNumber',
          SalSetup_PT."DHL Shipping Cis EKP" +
          TempSalHeader_GTT."DHL Verfahren" +
          TempSalHeader_GTT."DHL Teilnahme");
        if TempSalLine_GTT."Reference No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'customerReference', TempSalLine_GTT."Reference No.");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'shipmentDate', GetDate(TempSalHeader_GTT."Shipment Date"));

        if TempSalHeader_GTT."DHL Return Label" then begin
            // immer 14-stellig "EKP(10) + Verfahren(2) + Teilnahme(2)"
            // EKP z.B. 2222222222
            // Verfahren one of "07,83"
            // Teilnahme '01' bis '99' oder 'AA' bis 'ZZ' wird von DHL-Kundenservice vergeben - Unterscheidung zwecks Standort oder Abrechnung
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'returnShipmentAccountNumber',
              SalSetup_PT."DHL Shipping Cis EKP" +
              '07' +
              '03');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'returnShipmentReference', TempSalLine_GTT."Reference No.");
        end;

        BuildTagShipmentItem(Buffer_PTT);

        if TempSalHeader_GTT."DHL Go Green" or
           TempSalHeader_GTT."DHL Return Label" or
           TempSalHeader_GTT."Is COD" then
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');

        if TempSalHeader_GTT."DHL Go Green" then begin
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'GoGreen');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'active="1"');
        end;

        if TempSalHeader_GTT."DHL Add. Insurance" then begin
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'NoticeOfNonDeliverability');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'active="1"');
        end;

        if TempSalHeader_GTT."DHL Add. Insurance" then begin
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'AdditionalInsurance');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'active="1"');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, CopyStr('insuranceAmount="' + BETFNShpgAgtLblMgt.DecUsFormat(TempSalHeader_GTT."Insurance Amount") + '"', 1, 250));
        end;

        if TempSalHeader_GTT."DHL Return Label" then begin
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'ReturnReceipt');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'active="1"');
        end;

        if TempSalHeader_GTT."Is COD" then begin                    // Nachnahme
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'CashOnDelivery');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'active="1"');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'addFee="0"');
            BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, CopyStr('codAmount="' + BETFNShpgAgtLblMgt.DecUsFormat(TempSalHeader_GTT."COD Amount") + '"', 1, 250));
            // SalHeader_GTT."COD Currency Code"
        end;

        if TempSalHeader_GTT."DHL Go Green" or
           TempSalHeader_GTT."DHL Return Label" or
           TempSalHeader_GTT."Is COD" then
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');

        if TempSalHeader_GTT.Notification in [TempSalHeader_GTT.Notification::"If Email address", TempSalHeader_GTT.Notification::Yes] then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Notification');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'recipientEmailAddress', TempSalHeader_GTT."To Email");
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Notification');
        end;

        if TempSalHeader_GTT."Is COD" then begin                    // Nachnahme
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'BankData');                      // Bankdaten
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:accountOwner', TempSalHeader_GTT."Bank Account Owner");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:bankName', TempSalHeader_GTT."Bank Name");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:iban', DelChr(TempSalHeader_GTT."Bank Iban", '=', ' ')); // keine Leerzeichen in IBAN
            if TempSalHeader_GTT."Bank Note" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:note1', TempSalHeader_GTT."Bank Note");
            //ValueNode(Buffer_PTT,'cis:note2',);
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:bic', DelChr(TempSalHeader_GTT."Bank Bic", '=', ' '));
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'BankData');
        end;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentDetails');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Shipper');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Name');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name1', TempSalHeader_GTT."From Name");
        if TempSalHeader_GTT."From Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name2', TempSalHeader_GTT."From Name 2");
        // ValueNode(Buffer_PTT,'cis:name3',);
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Name');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Address');
        if TempSalHeader_GTT."From Address 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName',
              TempSalHeader_GTT."From Address" + ' ' + TempSalHeader_GTT."From Address 2")
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."From Address");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."From Street No.");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:zip', TempSalHeader_GTT."From Post Code");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."From City");
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Origin');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:countryISOCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Origin');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Address');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Communication');
        if TempSalHeader_GTT."From Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:email', TempSalHeader_GTT."From Email");
        if TempSalHeader_GTT."From Contact" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:contactPerson', TempSalHeader_GTT."From Contact");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:phone', TempSalHeader_GTT."From Phone");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Communication');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Shipper');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Receiver');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name1', TempSalHeader_GTT."To Name");

        case TempSalHeader_GTT."DHL Receiver Type" of
            TempSalHeader_GTT."DHL Receiver Type"::Address:
                begin
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Address');
                    if TempSalHeader_GTT."To Name 2" <> '' then
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name2', TempSalHeader_GTT."To Name 2");
                    //ValueNode(Buffer_PTT,'cis:name3',);
                    if TempSalHeader_GTT."To Address 2" <> '' then
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."To Address" + ' ' +
                          TempSalHeader_GTT."To Address 2")
                    else
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."To Address");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."To Street No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:zip', TempSalHeader_GTT."To Post Code");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."To City");
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Origin');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:countryISOCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code"));
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Origin');
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Address');
                end;
            TempSalHeader_GTT."DHL Receiver Type"::Packstation:
                begin
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Packstation');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:postNumber', TempSalHeader_GTT."DHL Post No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:packstationNumber', TempSalHeader_GTT."DHL Packstation No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:zip', TempSalHeader_GTT."To Post Code");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."To City");
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Packstation');
                end;
            TempSalHeader_GTT."DHL Receiver Type"::"Post Office":
                begin
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Postfiliale');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:postNumber', TempSalHeader_GTT."DHL Post No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:postfilialNumber', TempSalHeader_GTT."DHL Shop No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:zip', TempSalHeader_GTT."To Post Code");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."To City");
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Postfiliale');
                end;
            TempSalHeader_GTT."DHL Receiver Type"::"Parcel Shop":
                begin
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ParcelShop');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:parcelShopNumber', TempSalHeader_GTT."DHL Shop No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."To Address");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."To Street No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:zip', TempSalHeader_GTT."To Post Code");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."To City");
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ParcelShop');
                end;
        end;
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Communication');
        if TempSalHeader_GTT."To Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:email', TempSalHeader_GTT."To Email")
        else
            if TempSalHeader_GTT."To Contact" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:contactPerson', TempSalHeader_GTT."To Contact")
            else
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:phone', TempSalHeader_GTT."To Phone");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Communication');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Receiver');

        if TempSalHeader_GTT."DHL Return Label" then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ReturnReceiver');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Name');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name1', TempSalHeader_GTT."From Name");
            if TempSalHeader_GTT."From Name 2" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name2', TempSalHeader_GTT."From Name 2");
            // ValueNode(Buffer_PTT,'cis:name3',);
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Name');

            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Address');
            if TempSalHeader_GTT."From Address 2" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName',
                  TempSalHeader_GTT."From Address" + ' ' + TempSalHeader_GTT."From Address 2")
            else
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."From Address");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."From Street No.");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:zip', TempSalHeader_GTT."From Post Code");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."From City");
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Origin');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:countryISOCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code"));
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Origin');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Address');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Communication');
            if TempSalHeader_GTT."From Email" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:email', TempSalHeader_GTT."From Email");
            if TempSalHeader_GTT."From Contact" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:contactPerson', TempSalHeader_GTT."From Contact");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:phone', TempSalHeader_GTT."From Phone");
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Communication');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ReturnReceiver');
        end;

        if TempSalHeader_GTT."DHL Export Doc." then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ExportDocument');
            //ValueNode(Buffer_PTT,'invoiceNumber',);
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'exportType', 'OTHER');   // "OTHER", "PRESENT", "COMMERCIAL_SAMPLE", "DOCUMENT", "RETURN_OF_GOODS"
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'exportTypeDescription', 'permanent'); // wenn OTHER
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'termsOfTrade', 'DDP');   // DDP, DXV, DDU, DDX
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'placeOfCommital', TempSalHeader_GTT."To City");
            //ValueNode(Buffer_PTT,'additionalFee','1.00');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ExportDocPosition');    // 0 bis 6 mal
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'description', 'bag');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'countryCodeOrigin', 'DE');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'customsTariffNumber', '39262000');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'amount', '15');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'netWeightInKG', '0.2'); //SalMgt_LC.DecUsFormat(SalLine_GTT."Pack. Weight"));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'customsValue', '12.00');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ExportDocPosition');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ExportDocument');
        end;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Shipment');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'labelResponseType', 'B64'); // alternativ 'URL' zum Download
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentOrder');
    end;

    local procedure BuildTagShipmentItem(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentItem');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'weightInKG', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Weight"));
        if TempSalLine_GTT."Pack. Length" > 0 then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'lengthInCM', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Length"));
        if TempSalLine_GTT."Pack. Width" > 0 then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'widthInCM', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Width"));
        if TempSalLine_GTT."Pack. Height" > 0 then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'heightInCM', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Height"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentItem');
    end;

    local procedure CreateRequest_GetLabel(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Shipping Cis User");         // 2222222222_01
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Shipping Cis Signature");    // pass
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:GetLabelRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:Version');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'majorRelease', '2');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'minorRelease', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            if TempSalLine_GTT."Request - Tracking-ID" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:shipmentNumber', TempSalLine_GTT."Request - Tracking-ID");
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'labelResponseType', 'B64');
        //ValueNode(Buffer_PTT,'labelResponseType','URL');

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:GetLabelRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_DeleteShipmentOrder(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Shipping Cis User");         // 2222222222_01
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Shipping Cis Signature");    // pass
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:DeleteShipmentOrderRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:Version');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'majorRelease', '2');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'minorRelease', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            if TempSalLine_GTT."Request - Tracking-ID" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:shipmentNumber', TempSalLine_GTT."Request - Tracking-ID");
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:DeleteShipmentOrderRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_GetExportDoc(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:bus="http://dhl.de/webservices/businesscustomershipping"');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Shipping Cis User");         // 2222222222_01
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Shipping Cis Signature");    // pass
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:GetExportDocRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'bus:Version');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'majorRelease', '2');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'minorRelease', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            if TempSalLine_GTT."Request - Tracking-ID" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:shipmentNumber', TempSalLine_GTT."Request - Tracking-ID");
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'bus:GetExportDocRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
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
        PrintLabelLbl: Label 'Print label %1\', Comment = '%1';
    begin
        FileName_R := '';
        SalSetup_PT.TestField("DHL Shipping Archive Response");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."DHL Shipping Archive Response"), FileNamePart_P, '', true);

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
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_CreateShipmentOrder(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                    until TempSalLine_GTT.Next() = 0;
                end;
            'getLabel':                                                                // im XML nach Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_GetLabel(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                    until TempSalLine_GTT.Next() = 0;
                end;
            'getExportDoc':                                                              // im XML nach Export Dokument suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_GetLabel(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                    until TempSalLine_GTT.Next() = 0;
                end;
            'sendungsverfolgung':
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        if TempSalLine_GTT."Request - Tracking-ID" <> '' then
                            GetRespValues_Sendungsverfolgung(XmlDocument_L, ErrorMsg_L);
                    until TempSalLine_GTT.Next() = 0;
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

    local procedure GetRespValues_GetLabel(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        Base64_L: BigText;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following::labelData[1]';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            //SalLine_GTT."Label Url"  := Node_L.InnerText;
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Shipping Label File Type");
            //SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path");

            Clear(Base64_L);
            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", false);

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Shipping Label File Type",
                                    SalSetup_PT."Interface Type"::"DHL Shipping", false);
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'labelData');
            xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following::Status/statusText';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                ErrorMsg_P := XmlNode_L.AsXmlText().Value();
            exit(ErrorMsg_P = '');
        end;

        TempSalLine_GTT.Modify();
    end;

    local procedure GetRespValues_CreateShipmentOrder(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        Base64_L: BigText;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//sequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::LabelData/shipmentNumber';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30);
            TempSalLine_GTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'shipmentNumber');
            xPath_L := '//sequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::LabelData/Status/statusMessage';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                ErrorMsg_P := XmlNode_L.AsXmlText().Value();
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//sequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::LabelData/labelData';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            //SalLine_GTT."Label Url" := ; wir fragen jetzt auch für DHL Base64 ab
            TempSalLine_GTT."Label Path" :=
              LabelFileName_P + '_' + TempSalLine_GTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."DHL Shipping Label File Type");
            //SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path"); wir fragen jetzt auch für DHL Base64 ab

            Clear(Base64_L);
            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", false);

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Shipping Label File Type",
                                    SalSetup_PT."Interface Type"::"DHL Shipping", false);

        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'labelData');
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//sequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::LabelData/exportLabelData';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            //SalLine_GTT."Label Url" := ; wir fragen jetzt auch für DHL Base64 ab
            TempSalLine_GTT."Exp. Doc. Path" :=
              LabelFileName_P + '_ExpDoc_' + TempSalLine_GTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."DHL Shipping Label File Type");

            Clear(Base64_L);
            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Exp. Doc. Path", false);

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Exp. Doc. Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Shipping Label File Type",
                                    SalSetup_PT."Interface Type"::"DHL Shipping", false);
        end;


        TempSalLine_GTT.Modify();
        exit(true);
    end;

    local procedure GetRespValues_GetExpDoc(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        Base64_L: BigText;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following::exportDocData[1]';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            //SalLine_GTT."Label Url"  := Node_L.InnerText;
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Shipping Label File Type");
            TempSalLine_GTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
            TempSalLine_GTT."Response - Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
            //SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path");

            Clear(Base64_L);
            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", false);

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Shipping Label File Type",
                                    SalSetup_PT."Interface Type"::"DHL Shipping", false);
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'exportDocData');
            xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following::Status/statusText';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                ErrorMsg_P := XmlNode_L.AsXmlText().Value();
            exit(ErrorMsg_P = '');
        end;

        TempSalLine_GTT.Modify();
    end;

    local procedure GetRespValues_Sendungsverfolgung(var XmlDocument_P: XmlDocument; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L, XmlNode2_L : XmlNode;
        XmlNodeList_L, XmlNodeList2_L : XmlNodeList;
        XmlAttribute_L: XmlAttribute;
        XmlElement_L: XmlElement;
        Loop_L: Integer;
        DetailLoop_L: Integer;
        xPath_L: Text;
        RecipientName_L: Text;
        RecipientIdText_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        TempSalLine_GTT."Response - Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
        TempSalLine_GTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

        xPath_L := '//data[@name=''piece-shipment''][@piece-code=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']';
        if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then
            for Loop_L := 1 to XmlNodeList_L.Count() do begin
                XmlNodeList_L.Get(Loop_L, XmlNode_L);
                XmlNode_L.GetParent(XmlElement_L);

                if XmlElement_L.Attributes().Get('recipient-name', XmlAttribute_L) then
                    RecipientName_L := XmlAttribute_L.Value();
                if XmlElement_L.Attributes().Get('recipient-id-text', XmlAttribute_L) then
                    RecipientIdText_L := XmlAttribute_L.Value();

                xPath_L := '//data[@name=''piece-shipment''][@piece-code=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/child::data/child::data';
                if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList2_L) then
                    for DetailLoop_L := 1 to XmlNodeList2_L.Count() do begin
                        XmlNodeList2_L.Get(DetailLoop_L, XmlNode2_L);
                        XmlNode2_L.GetParent(XmlElement_L);

                        TempSalTracking_GTT.Init();
                        TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                        TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                        TempSalTracking_GTT."Tracking Line No." := DetailLoop_L;
                        TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                        TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                        if XmlElement_L.Attributes().Get('event-short-status', XmlAttribute_L) then
                            TempSalTracking_GTT."Tracking Status" := CopyStr(XmlAttribute_L.Value(), 1, 250);

                        if XmlElement_L.Attributes().Get('event-timestamp', XmlAttribute_L) then begin
                            // z.B. 17.03.2016 11:44
                            if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(XmlAttribute_L.Value(), 1, 10)) then
                                TempSalTracking_GTT."Tracking Date" := 0D;
                            if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlAttribute_L.Value(), 12)) then
                                TempSalTracking_GTT."Tracking Time" := 0T;
                        end;

                        //SalMgt_LC.FindAttribute(DetailNode_L,Attribute_L,'recipient-city');
                        if XmlElement_L.Attributes().Get('event-location', XmlAttribute_L) then
                            TempSalTracking_GTT."Tracking City" := CopyStr(XmlAttribute_L.Value(), 1, 100);

                        if XmlElement_L.Attributes().Get('event-country', XmlAttribute_L) then
                            TempSalTracking_GTT."Tracking Country" := CopyStr(XmlAttribute_L.Value(), 1, 30);

                        if XmlElement_L.Attributes().Get('ice', XmlAttribute_L) then
                            TempSalTracking_GTT."Event Code" := CopyStr(XmlAttribute_L.Value(), 1, 20);

                        TempSalTracking_GTT."Tracking Recipient" := CopyStr(RecipientName_L, 1, 50);
                        TempSalTracking_GTT."Tracking Recipient Descr." := CopyStr(RecipientIdText_L, 1, 100);
                        TempSalTracking_GTT.Insert();
                    end;
            end
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'data');
            exit(ErrorMsg_P = '');
        end;

        TempSalLine_GTT.Modify();
    end;

    local procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; var URL_P: Text; Rest_P: Boolean)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if SalSetup_PT."DHL Shipping Test Mode" then begin
            SalSetup_PT.TestField("DHL Shipping Test Url SOAP");
            if Rest_P then
                SalSetup_PT.TestField("DHL Shipping Test Url REST");
            SalSetup_PT.TestField("DHL Shipping Developer ID");
            SalSetup_PT.TestField("DHL Shipping Dev. Password");
            SalSetup_PT.TestField("DHL Shipping Test Cis User");
            SalSetup_PT.TestField("DHL Shpg. Test Cis Signature");
            SalSetup_PT.TestField("DHL Shipping Test Cis EKP");

            SalSetup_PT."DHL Shipping Application ID" := SalSetup_PT."DHL Shipping Developer ID";
            SalSetup_PT."DHL Shipping Application Token" := SalSetup_PT."DHL Shipping Dev. Password";
            SalSetup_PT."DHL Shipping Url SOAP" := SalSetup_PT."DHL Shipping Test Url SOAP";
            SalSetup_PT."DHL Shipping Url REST" := SalSetup_PT."DHL Shipping Test Url REST";
            SalSetup_PT."DHL Shipping Cis User" := SalSetup_PT."DHL Shipping Test Cis User";
            SalSetup_PT."DHL Shipping Cis Signature" := SalSetup_PT."DHL Shpg. Test Cis Signature";
            SalSetup_PT."DHL Shipping Cis EKP" := SalSetup_PT."DHL Shipping Test Cis EKP";
        end;

        SalSetup_PT.TestField("DHL Shipping Archive Request");
        SalSetup_PT.TestField("DHL Shipping Archive Response");
        SalSetup_PT.TestField("DHL Shipping Application ID");
        SalSetup_PT.TestField("DHL Shipping Application Token");
        SalSetup_PT.TestField("DHL Shipping Url SOAP");
        if Rest_P then
            SalSetup_PT.TestField("DHL Shipping Url REST");
        SalSetup_PT.TestField("DHL Shipping Cis User");
        SalSetup_PT.TestField("DHL Shipping Cis Signature");
        SalSetup_PT.TestField("DHL Shipping Cis EKP");

        if Rest_P then
            ShipAgLabelURL_LT.Get(SalSetup_PT."DHL Shipping Url REST")
        else
            ShipAgLabelURL_LT.Get(SalSetup_PT."DHL Shipping Url SOAP");
        URL_P := ShipAgLabelURL_LT.URL;
    end;

    local procedure GetFileExt(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"): Text
    begin
        exit('xml');
        /*
        CASE "DHL File Extension" OF
         "DHL File Extension"::XML : exit('xml');
         "DHL File Extension"::TXT : exit('txt');
        end;
        */
    end;

    local procedure GetDate(Date_P: Date): Text[250]
    begin
        exit(Format(Date_P, 0, '<Year4>-<Month,2>-<Day,2>'));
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

