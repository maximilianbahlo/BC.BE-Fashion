/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232722 "BET FN Shpg Agt Lbl DHL Exps"
{
    Access = Internal;

    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "DHL Express": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                CallWebService('ShipmentRequest');       // Sendung anlegen
            20:
                CallWebService('RateRequest');           // nicht implementiert
            30:
                CallWebService('ShipmentDeleteRequest'); // Sendungen löschen
            40:
                CallWebService('updateShipment');        // nicht implementiert
            50:
                CallWebService('glDHLExpressTrack');     // TrackingRequest - Sendungsverfolgung
            60:
                CallWebService('DocumentRetrieve');      // nicht implementiert
            70:
                CallWebService('requestPickup');         // nicht implementiert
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
    procedure SetMode_ShipmentRequest(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_RateRequest(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 20;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_ShipmentDeleteRequest(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 30;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_updateShipment(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 40;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_TrackingRequest(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 50;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_DocumentRetrieve(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 60;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_requestPickup(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 70;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    local procedure CallWebService(MsgType_P: Text)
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
        Retoure_L: Text;
        URL_L: Text;
        IsReturnLabel_L: Boolean;
        NoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestNotPossibleErr: Label 'The request "%1" for DHL Express was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, URL_L);

        TempSalTracking_GTT.Reset();
        if TempSalTracking_GTT.IsEmpty() then
            TempSalTracking_GTT.DeleteAll();

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::"DHL Express");
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat
                IsReturnLabel_L := TempSalHeader_GTT."DHL Express Return Label";
                if IsReturnLabel_L then
                    Retoure_L := '_RETOURE'
                else
                    Retoure_L := '';

                if SalSetup_LT."DHL Express Test Mode" and (SalSetup_LT."Mail for Test Mode" <> '') then
                    TempSalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                 SalSetup_LT,
                                                                 'REQUEST_' + MsgType_P + Retoure_L,
                                                                 RequestText_L,
                                                                 GetFileExt(SalSetup_LT),
                                                                 TempSalHeader_GTT."Interface Type");

                //SalMgt_LC.SetRequestHeaderValue(HeaderValue_LTT,'Accept-Encoding','gzip,deflate');
                if SalMgt_LC.SendHttpRequest(
                      URL_L,
                      RequestText_L,
                      ResponseText_L,
                      SalSetup_LT."DHL Express Username",
                      SalSetup_LT."DHL Express Password",
                      true,                  // Basic Auth.
                      HttpMethod_L::POST,
                      TempHeaderValue_LTT,
                      'application/soap+xml;charset=UTF-8;action="urn:' + MsgType_P + '"',
                      false,                 // Show Error
                      false, // Convert CodePage
                      '') then begin
                    if ResponseText_L.Length() = 0 then
                        Error(NoResponseErr, MsgType_P);
                    ResponseFileName_L := SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P + Retoure_L, ResponseText_L, MsgType_P);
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
        ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::"DHL Express");

        case MsgType_P of
            'ShipmentRequest':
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
            'ShipmentDeleteRequest':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Shipment Number", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Shipment Number"));
                end;
            'glDHLExpressTrack':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Shipment Number", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Shipment Number"));
                end;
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
            'ShipmentRequest':
                CreateRequest_ShipmentRequest(XmlBuffer_PTT, SalSetup_PT);
            'updateShipment':
                Error('Derzeit nicht implementiert');
            'ShipmentDeleteRequest':
                CreateRequest_ShipmentDeleteRequest(XmlBuffer_PTT, SalSetup_PT);
            'DocumentRetrieve':
                Error('Derzeit nicht implementiert');
            'RateRequest':
                Error('Derzeit nicht implementiert');
            'glDHLExpressTrack':
                CreateRequest_TrackingRequest(XmlBuffer_PTT, SalSetup_PT);
            'requestPickup':
                Error('Derzeit nicht implementiert');
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure CreateRequest_TrackingRequest(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:trac="http://scxgxtt.phx-dc.dhl.com/glDHLExpressTrack/providers/services/trackShipment"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:dhl="http://www.dhl.com"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'wsse:Security');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'soapenv:mustUnderstand="1"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'wsse:UsernameToken');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'wsu:Id="UsernameToken-12"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd"');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsse:Username', SalSetup_PT."DHL Express Test Username");    // DeveloperTest
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsse:Password', SalSetup_PT."DHL Express Test Password");    // G!7sI^0dC^7w
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'Type="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsu:Created', GetTimeStamp(CurrentDateTime()));    // 2018-10-04T09:00:26.879Z
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'wsse:UsernameToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'wsse:Security');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'trac:trackShipmentRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'trackingRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'dhl:TrackingRequest');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Request');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ServiceHeader');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'MessageTime', GetTimeStamp(CurrentDateTime())); // 2018-10-29T09:02:09
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'MessageReference', CopyStr(DelChr(CreateGuid(), '=', '{}-'), 1, 32)); // Message reference, between 28-32 characters in length.
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ServiceHeader');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Request');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'AWBNumber');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat                                                            // DHL Waybill number - 1 or more repetitions
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ArrayOfAWBNumberItem', TempSalLine_GTT."Request - Shipment Number");
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'AWBNumber');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'LevelOfDetails', 'ALL_CHECK_POINTS');        // Checkpoint Detail Indicator ALL_CHECK_POINTS oder LAST_CHECK_POINT_ONLY
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PiecesEnabled', 'S');                        // Pieces Indicator B=Both Piece and Shipment/S=Shipment Details Only/P=Piece Details Only
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'EstimatedDeliveryDateEnabled', '1');         // 1=EDD requested/0=EDD not requested (Estimated Delivery Date is not always returned
                                                                                                                  // and is subject to the scans by the DHL Operations team)
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'dhl:TrackingRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'trackingRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'trac:trackShipmentRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_ShipmentRequest(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:ship="http://scxgxtt.phx-dc.dhl.com/euExpressRateBook/ShipmentMsgRequest"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'wsse:Security');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'soapenv:mustUnderstand="1"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'wsse:UsernameToken');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'wsu:Id="UsernameToken-12"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd"');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsse:Username', SalSetup_PT."DHL Express Test Username");    // DeveloperTest
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsse:Password', SalSetup_PT."DHL Express Test Password");    // G!7sI^0dC^7w
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'Type="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsu:Created', GetTimeStamp(CurrentDateTime()));    // 2018-10-04T09:00:26.879Z
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'wsse:UsernameToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'wsse:Security');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ship:ShipmentRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'RequestedShipment');

        BuildTagShipmentInfo(Buffer_PTT, SalSetup_PT);

        // This timestamp identifies the PICKUP DATE and TIME of the rated shipment.
        // If the date is on a public holiday, Sunday or any other day where there is no pickup,
        // the rate request will return this in the error code as it is a non valid request.
        if TempSalHeader_GTT."Pickup Date" = 0D then
            TempSalHeader_GTT."Pickup Date" := TempSalHeader_GTT."Shipment Date";
        if TempSalHeader_GTT."Pickup Time" = 0T then
            TempSalHeader_GTT."Pickup Time" := SalSetup_PT."DHL Express Def. Pickup Time";
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ShipTimestamp', GetDateTime(CreateDateTime(TempSalHeader_GTT."Pickup Date", TempSalHeader_GTT."Pickup Time")));

        /* PaymentInfo - mögliche Werte
        CFR - Kosten und Fracht (engl.: Cost And FReight)
        CIF - Kosten, Versicherung und Fracht bis zum Bestimmungshafen (engl.: Cost Insurance Freight)
        CIP - Fracht und Versicherung bezahlt bis (engl.: Carriage Insurance Paid)
        CPT - Fracht bezahlt bis (engl.: Carriage Paid To)
        DAF - frei Grenze (engl.: Delivered At Frontier)
        DDP - frei verzollt (engl.: Delivered Duty Paid)
        DDU - frei unverzollt (engl.: Delivered Duty Unpaid)
        DAP - geliefert benannter Ort (engl.: Delivered At Place)
        DEQ - frei ab Kai (engl.: Delivered Ex Quay), nur für Schiffstransporte
        DES - frei ab Schiff (engl.: Delivered Ex Ship), nur für Schiffstransporte
        EXW - ab Werk (engl.: EX Works)
        FAS - frei längsseits Schiff (engl.: Free Alongside Ship)
        FCA - frei Frachtführer (engl.: Free CArrier)
        FOB - frei an Bord (engl.: Free On Board)
        */
        // falls BillingAccountNumber bei Incoterm EXW,FCA,DDP+Service DD nicht angegeben wurde erfolgt die Belastung trotzdem auf den Shipper
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PaymentInfo', TempSalHeader_GTT.Incoterm);

        BuildTagInternationalDetail(Buffer_PTT, SalSetup_PT);
        BuildTagShip(Buffer_PTT, SalSetup_PT);
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Packages');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            BuildTagRequestedPackages(Buffer_PTT, SalSetup_PT);
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Packages');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'RequestedShipment');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ship:ShipmentRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');

    end;

    local procedure BuildTagShipmentInfo(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
        FileFormatNotSupportedErr: Label 'The file format %1 is not supported by the DHL Express interface.', Comment = '%1';
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentInfo');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'DropOffType', 'REGULAR_PICKUP');                 // alternativ REQUEST_COURIER

        // z.B."N" The shipping product, corresponding to the DHL Global Product codes.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', TempSalHeader_GTT."DHL Express Service Type");

        // The DHL account number that is used for the shipment. Internally attached to this account are the customer specific rates. Please note if you use the <Account> tag then the Billing section below is not needed
        // However if you do wish to charge your shipment to a third party or receiver then please leave the ACCOUNT section out and populate the Billing section below
        if TempSalHeader_GTT."Freight Payer" = TempSalHeader_GTT."Freight Payer"::"Shipper is Payer" then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Account', SalSetup_PT."DHL Express Account")
        else begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Billing');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ShipperAccountNumber', SalSetup_PT."DHL Express Account");
            case TempSalHeader_GTT."Freight Payer" of
                TempSalHeader_GTT."Freight Payer"::"Shipper is Payer":
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ShippingPaymentType', 'S');
                TempSalHeader_GTT."Freight Payer"::"Bill-to Receiver":
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ShippingPaymentType', 'R');
                TempSalHeader_GTT."Freight Payer"::"Bill-to third Party":
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ShippingPaymentType', 'T');
            end;
            // falls BillingAccountNumber bei Incoterm EXW,FCA,DDP+Service DD nicht angegeben wurde erfolgt die Belastung trotzdem auf den Shipper
            if TempSalHeader_GTT."Freight Payer" in
              [TempSalHeader_GTT."Freight Payer"::"Bill-to Receiver", TempSalHeader_GTT."Freight Payer"::"Bill-to third Party"] then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'BillingAccountNumber', TempSalHeader_GTT."DHL Billing Account Number");
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Billing');
        end;

        BuildTagSpecialServices(Buffer_PTT, SalSetup_PT);

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Currency', 'EUR');                               // The currency of the monetary values presented in the request.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'UnitOfMeasurement', 'SI');                       // The unit of measurement for the dimensions of the package. SI, international metric system (KG, CM)/SU, UK, US system of measurement (LB, IN)

        //ValueNode(Buffer_PTT,'ShipmentIdentificationNumber','?');
        //ValueNode(Buffer_PTT,'UseOwnShipmentIdentificationNumber','N');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PackagesCount', Format(TempSalLine_GTT.Count()));      // Number of packages which need to be processed.

        //ValueNode(Buffer_PTT,'SendPackage','?');

        case SalSetup_PT."DHL Express Label File Type" of                     // Possible values: PDF, ZPL, EPL, LP2
            SalSetup_PT."DHL Express Label File Type"::PDF:
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'LabelType', 'PDF');
            SalSetup_PT."DHL Express Label File Type"::ZPL:
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'LabelType', 'ZPL');
            else
                Error(FileFormatNotSupportedErr, SalSetup_PT."DHL Express Label File Type");
        end;

        //ValueNode(Buffer_PTT,'LabelTemplate','?');
        //ValueNode(Buffer_PTT,'ArchiveLabelTemplate','?');
        //ValueNode(Buffer_PTT,'PaperlessTradeEnabled','?');
        //ValueNode(Buffer_PTT,'PaperlessTradeImage','cid:7422070276');

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentInfo');
    end;

    local procedure BuildTagSpecialServices(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        if ((TempSalHeader_GTT."Insurance Amount" > 0) and TempSalHeader_GTT."DHL Ex. Transport Insurance") or
              (TempSalHeader_GTT."DHL Ex. Data Staging".AsInteger() > 0) or
              TempSalHeader_GTT."DHL Ex. Early Delivery before8" or
              TempSalHeader_GTT."DHL Ex. Evening Delivery 17-22" or
              TempSalHeader_GTT."DHL Ex. Saturday deliv. natio." or
              TempSalHeader_GTT."DHL Ex. Saturday deliv. inter." or
              TempSalHeader_GTT."DHL Ex.Sundays/Holidays Deliv." or
              TempSalHeader_GTT."DHL Ex. Late Pickup" or
              TempSalHeader_GTT."DHL Ex. Saturday Pickup" or
              TempSalHeader_GTT."DHL Ex. Hold for Collection" or
              TempSalHeader_GTT."DHL Ex. Neutral Delivery" or
              TempSalHeader_GTT."DHL Ex. Duties and Taxes Paid" or
              TempSalHeader_GTT."DHL Ex. Import Billing" or
              TempSalHeader_GTT."DHL Ex. Deliv. on Appointment" then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'SpecialServices');

            if (TempSalHeader_GTT."Insurance Amount" > 0) and TempSalHeader_GTT."DHL Ex. Transport Insurance" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'II');
                // Enter II if you wish to get a quote for Insurance with your prospect shipment.
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceValue', BETFNShpgAgtLblMgt.DecUsFormat(TempSalHeader_GTT."Insurance Amount"));
                // Monetary value of service (e.g. Insured Value)
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CurrencyCode', 'EUR');
                //ValueNode(Buffer_PTT,'PaymentCode','?');
                //ValueNode(Buffer_PTT,'StartDate','?');
                //ValueNode(Buffer_PTT,'EndDate','?');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Nationaler Expressversand von Waren und Dokumenten mit Zustellung vor 08:00 Uhr, Verfügbarkeit vorab prüfen
            if TempSalHeader_GTT."DHL Ex. Early Delivery before8" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'TB');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Nationaler Expressversand von Waren und Dokumenten mit Zustellung zwischen 17:00 - 22:00 Uhr
            if TempSalHeader_GTT."DHL Ex. Evening Delivery 17-22" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'TD');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Nationaler Expressversand von Waren und Dokumenten mit Zustellung an Samstagen
            if TempSalHeader_GTT."DHL Ex. Saturday deliv. natio." then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'AG');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Internationaler Expressversand von Sendungen mit Zustellung an Samstagen
            if TempSalHeader_GTT."DHL Ex. Saturday deliv. inter." then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'AA');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Nationaler Expressversand von Waren und Dokumenten mit Zustellung an Sonn- Feiertagen
            if TempSalHeader_GTT."DHL Ex.Sundays/Holidays Deliv." then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'AC');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Abholung nationaler Expresssendungen ausserhalb des regulären Abholzeitraumes, Verfügbarkeit vorab prüfen
            if TempSalHeader_GTT."DHL Ex. Late Pickup" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'QD');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Abholung nationaler Expresssendungen an Samstagen
            if TempSalHeader_GTT."DHL Ex. Saturday Pickup" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'AB');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Internationaler taggenauer Versand  - Keine Zustellung / Abholung durch Empfänger im Zieldepot (Selbstabholung)
            // ODER Internationaler Expressversand - Keine Zustellung / Abholung durch Empfänger im Zieldepot (Selbstabholung)
            if TempSalHeader_GTT."DHL Ex. Hold for Collection" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'LX');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Internationaler Expressversand von zollpflichtigen - Empfänger erhält keine Information über den Zollwert
            if TempSalHeader_GTT."DHL Ex. Neutral Delivery" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'NN');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Internationaler Expressversand von zollpflichtigen Sendungen - Einfuhrabgaben (Zölle, Steuren) zahlt der Empfänger
            if TempSalHeader_GTT."DHL Ex. Duties and Taxes Paid" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'DD');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Internationaler taggenauer Versand - Frachtkosten zahlt Empfänger / Dritter
            if TempSalHeader_GTT."DHL Ex. Import Billing" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'DT');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Internationaler taggenauer Versand - Zustellung an einem definierten Tag / Terminzustellung (Verfügbarkeit vorab prüfen)
            if TempSalHeader_GTT."DHL Ex. Deliv. on Appointment" then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'TE');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
            // Data Staging Service - Dauer der Lagerung ab Erstellung (z.B. für Retourenlabel)
            if TempSalHeader_GTT."DHL Ex. Data Staging".AsInteger() > 0 then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                case TempSalHeader_GTT."DHL Ex. Data Staging" of
                    TempSalHeader_GTT."DHL Ex. Data Staging"::"3 Months":
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'PT');
                    TempSalHeader_GTT."DHL Ex. Data Staging"::"6 Months":
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'PU');
                    TempSalHeader_GTT."DHL Ex. Data Staging"::"12 Months":
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'PV');
                    TempSalHeader_GTT."DHL Ex. Data Staging"::"24 Months":
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ServiceType', 'PW');
                end;
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;

            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'SpecialServices');
        end;
    end;

    local procedure BuildTagInternationalDetail(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'InternationalDetail');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Commodities');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Description', SalSetup_PT."Goods Description");
        if TempSalHeader_GTT."Customs Declaration Value" <> 0 then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CustomsValue', BETFNShpgAgtLblMgt.DecUsFormat(TempSalHeader_GTT."Customs Declaration Value"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Commodities');
        case TempSalHeader_GTT."DHL Express Service Type" of
            'N', 'I', 'O', '1', 'U', 'D', 'K', 'L', 'T', 'X', 'W':
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Content', 'DOCUMENTS');
            'P', 'E', 'M', 'Y', 'H':
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Content', 'NON_DOCUMENTS');
        end;
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'InternationalDetail');
    end;

    local procedure BuildTagShip(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Ship');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Shipper');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Contact');
        if TempSalHeader_GTT."From Contact" <> '' then begin
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PersonName', TempSalHeader_GTT."From Contact");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CompanyName', TempSalHeader_GTT."From Name");
        end else
            if TempSalHeader_GTT."From Name 2" = '' then begin
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PersonName', TempSalHeader_GTT."From Name");
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CompanyName', TempSalHeader_GTT."From Name");
            end else begin
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PersonName', TempSalHeader_GTT."From Name 2");
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CompanyName', TempSalHeader_GTT."From Name");
            end;
        if TempSalHeader_GTT."From Phone" = '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PhoneNumber', SalSetup_PT."Default Phone No.")
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PhoneNumber', TempSalHeader_GTT."From Phone");

        if TempSalHeader_GTT."From Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'EmailAddress', TempSalHeader_GTT."From Email");
        //ValueNode(Buffer_PTT,'MobilePhoneNumber',);
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Contact');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Address');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'StreetLines', TempSalHeader_GTT."From Address");
        if TempSalHeader_GTT."From Address 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'StreetLines2', TempSalHeader_GTT."From Address 2");
        //ValueNode(Buffer_PTT,'StreetLines3',);
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'City', TempSalHeader_GTT."From City");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PostalCode', TempSalHeader_GTT."From Post Code");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CountryCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Address');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Shipper');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Recipient');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Contact');
        if TempSalHeader_GTT."To Contact" <> '' then begin
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PersonName', TempSalHeader_GTT."To Contact");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CompanyName', TempSalHeader_GTT."To Name");
        end else
            if TempSalHeader_GTT."To Name 2" = '' then begin
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PersonName', TempSalHeader_GTT."To Name");
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CompanyName', TempSalHeader_GTT."To Name");
            end else begin
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PersonName', TempSalHeader_GTT."To Name 2");
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CompanyName', TempSalHeader_GTT."To Name");
            end;
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PhoneNumber', TempSalHeader_GTT."To Phone");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'EmailAddress', TempSalHeader_GTT."To Email");
        //ValueNode(Buffer_PTT,'MobilePhoneNumber',);
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Contact');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Address');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'StreetLines', TempSalHeader_GTT."To Address");
        if TempSalHeader_GTT."To Address 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'StreetLines2', TempSalHeader_GTT."To Address 2");
        //ValueNode(Buffer_PTT,'StreetLines3',);
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'City', TempSalHeader_GTT."To City");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PostalCode', TempSalHeader_GTT."To Post Code");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CountryCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Address');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Recipient');

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Ship');
    end;

    local procedure BuildTagRequestedPackages(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'RequestedPackages');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'number="' + Format(TempSalLine_GTT."Line No.") + '"');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Weight', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Weight"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PackageContentDescription', SalSetup_PT."Goods Description");
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Dimensions');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Length', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Length"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Width', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Width"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Height', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Height"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Dimensions');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CustomerReferences', TempSalLine_GTT."Reference No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'RequestedPackages');
    end;

    local procedure CreateRequest_ShipmentDeleteRequest(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        // If a scheduled pickup was not included in the original ShipmentRequest
        // (i.e. DropOffType = REGULAR_PICKUP), then it is not necessary to delete the shipment.
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:del="http://scxgxtt.phx-dc.dhl.com/euExpressRateBook/DeleteShipmentRequest"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'wsse:Security');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'soapenv:mustUnderstand="1"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'wsse:UsernameToken');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'wsu:Id="UsernameToken-12"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd"');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsse:Username', SalSetup_PT."DHL Express Test Username");    // DeveloperTest
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsse:Password', SalSetup_PT."DHL Express Test Password");    // G!7sI^0dC^7w
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'Type="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'wsu:Created', GetTimeStamp(CurrentDateTime()));    // 2018-10-04T09:00:26.879Z
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'wsse:UsernameToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'wsse:Security');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');


        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'del:DeleteRequest');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ClientDetail');
        //ValueNode(Buffer_PTT,'sso','');
        //ValueNode(Buffer_PTT,'plant','');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ClientDetail');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PickupDate', GetDate(TempSalHeader_GTT."Shipment Date"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PickupCountry', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code"));

        // The confirmation number returned from the original shipment request.
        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'DispatchConfirmationNumber', TempSalLine_GTT."Request - Shipment Number");
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'RequestorName', TempSalHeader_GTT."From Name");
        //ValueNode(Buffer_PTT,'Reason',);  // 001..008

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'del:DeleteRequest');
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
        SalSetup_PT.TestField("DHL Express Archive Response");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."DHL Express Archive Response"), FileNamePart_P, '', true);

        case MsgType_P of
            'ShipmentRequest', 'ShipmentDeleteRequest', 'glDHLExpressTrack':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt(SalSetup_PT);
        TempFileName_L := TemporaryPath() + FileMgt_LC.GetFileName(FileName_R);
        File_L.WriteMode(true);
        File_L.TextMode(true);
        File_L.Create(TempFileName_L, TextEncoding::UTF8);
        File_L.CreateOutStream(OutStream_L);

        //SalMgt_LC.DelFromBigText('soap:',ResponseText_P);
        ResponseText_P.Write(OutStream_L);

        case MsgType_P of
            'ShipmentRequest':                                                       // im XML nach Sendungsverfolungsnr.,Sendungsidentifikationsnr. und Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_ShipmentRequest(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                    until TempSalLine_GTT.Next() = 0;
                end;
            'glDHLExpressTrack':
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        if TempSalLine_GTT."Request - Shipment Number" <> '' then
                            GetRespValues_TrackingRequest(XmlDocument_L, ErrorMsg_L);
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

    local procedure GetRespValues_ShipmentRequest(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        Base64_L: BigText;
        XmlNode_L: XmlNode;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//ShipmentIdentificationNumber';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
            TempSalLine_GTT."Response - Shipment Number" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'ShipmentIdentificationNumber');
            xPath_L := '//Notification/Message';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                if XmlNode_L.AsXmlElement().InnerXml() <> '' then
                    ErrorMsg_P := XmlNode_L.AsXmlElement().InnerXml();
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//PackagesResult/PackageResult[@number=''' + Format(TempSalLine_GTT."Line No.") + ''']/TrackingNumber';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
            TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'TrackingNumber');
            xPath_L := '//Notification/Message';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                if XmlNode_L.AsXmlText().Value() <> '' then
                    ErrorMsg_P := XmlNode_L.AsXmlText().Value();
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//LabelImage/GraphicImage';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            //TempSalLine_GTT."Label Url" := ; wir fragen jetzt auch für DHL Base64 ab
            TempSalLine_GTT."Label Path" :=
              LabelFileName_P + '_' + TempSalLine_GTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."DHL Express Label File Type");
            //SalMgt_LC.DownloadFile(TempSalLine_GTT."Label Url",TempSalLine_GTT."Label Path"); wir fragen jetzt auch für DHL Base64 ab

            Clear(Base64_L);
            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", false);

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Express Label File Type",
                                    SalSetup_PT."Interface Type"::"DHL Express", false);

        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'GraphicImage');
            exit(ErrorMsg_P = '');
        end;

        TempSalLine_GTT.Modify();
        exit(true);
    end;

    local procedure GetRespValues_TrackingRequest(var XmlDocument_P: XmlDocument; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNodeList_L: XmlNodeList;
        XmlNode_L: XmlNode;
        XmlNode2_L: XmlNode;
        Loop_L: Integer;
        xPath_L: Text;
        Rpos_L: Integer;
    begin
        ErrorMsg_P := '';

        TempSalLine_GTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
        TempSalLine_GTT."Response - Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";

        xPath_L := '//ArrayOfAWBInfoItem/AWBNumber[text()=''' + TempSalLine_GTT."Request - Shipment Number" + ''']/following-sibling::ShipmentInfo/ShipmentEvent/ArrayOfShipmentEventItem';

        XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L);

        if XmlNodeList_L.Count() = 0 then
            //ErrorMsg_P := StrSubstNo(Text003_L,'ArrayOfShipmentEventItem');
            exit(ErrorMsg_P = '');

        for Loop_L := 1 to XmlNodeList_L.Count() do begin
            XmlNodeList_L.Get(Loop_L, XmlNode_L);

            TempSalTracking_GTT.Init();
            TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
            TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
            TempSalTracking_GTT."Tracking Line No." := Loop_L;
            TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
            TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

            xPath_L := 'Date';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                if not Evaluate(TempSalTracking_GTT."Tracking Date",
                    CopyStr(XmlNode2_L.AsXmlText().Value(), 9, 2) + '.' + CopyStr(XmlNode2_L.AsXmlText().Value(), 6, 2) + '.' + CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 4)) then
                    TempSalTracking_GTT."Tracking Date" := 0D;

            xPath_L := 'Time';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                if not Evaluate(TempSalTracking_GTT."Tracking Time", XmlNode2_L.AsXmlText().Value()) then
                    TempSalTracking_GTT."Tracking Time" := 0T;

            xPath_L := 'ServiceEvent/EventCode';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

            xPath_L := 'ServiceEvent/Description';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

            xPath_L := 'ServiceArea/Description';
            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);
                if StrLen(TempSalTracking_GTT."Tracking City") > 3 then begin
                    Rpos_L := SalMgt_LC.StrRScan(TempSalTracking_GTT."Tracking City", '-');
                    if Rpos_L > 0 then
                        if (StrLen(TempSalTracking_GTT."Tracking City") - Rpos_L) <= 3 then begin
                            TempSalTracking_GTT."Tracking Country" := CopyStr(CopyStr(TempSalTracking_GTT."Tracking City", Rpos_L + 1), 1, 30);
                            TempSalTracking_GTT."Tracking City" := CopyStr(CopyStr(TempSalTracking_GTT."Tracking City", 1, Rpos_L - 1), 1, 100);
                        end;
                end;
            end;

            TempSalTracking_GTT.Insert();

        end;

        TempSalLine_GTT.Modify();
    end;

    local procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; var URL_P: Text)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if SalSetup_PT."DHL Express Test Mode" then begin
            SalSetup_PT.TestField("DHL Express Test Url");
            SalSetup_PT.TestField("DHL Express Test Username");
            SalSetup_PT.TestField("DHL Express Test Password");
            SalSetup_PT.TestField("DHL Express Test Account");

            SalSetup_PT."DHL Express Username" := SalSetup_PT."DHL Express Test Username";
            SalSetup_PT."DHL Express Password" := SalSetup_PT."DHL Express Test Password";
            SalSetup_PT."DHL Express Url" := SalSetup_PT."DHL Express Test Url";
            SalSetup_PT."DHL Express Account" := SalSetup_PT."DHL Express Test Account";
        end;

        SalSetup_PT.TestField("DHL Express Archive Request");
        SalSetup_PT.TestField("DHL Express Archive Response");
        SalSetup_PT.TestField("DHL Express Username");
        SalSetup_PT.TestField("DHL Express Password");
        SalSetup_PT.TestField("DHL Express Url");
        SalSetup_PT.TestField("DHL Express Account");

        ShipAgLabelURL_LT.Get(SalSetup_PT."DHL Express Url");
        URL_P := ShipAgLabelURL_LT.URL;

        // zunächst ist dieser Teil der URL hart programmiert - ggf. in Setup je Nachrichtenart übernehmen (derzeit Nachrichtenarten auch hart programmiert)
        case RunMode_G of
            10:
                URL_P += '/expressRateBook';   // ShipmentRequest
            20:
                URL_P += '/expressRateBook';   // RateRequest
            30:
                URL_P += '/expressRateBook';   // ShipmentDeleteRequest
            40:
                URL_P += '/updateShipment';    // updateShipment
            50:
                URL_P += '/glDHLExpressTrack'; // TrackingRequest
            60:
                URL_P += '/getePOD';           // DocumentRetrieve
            70:
                URL_P += '/requestPickup';     // requestPickup
        end;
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

    local procedure GetTimeStamp(DateTime_P: DateTime): Text[250]
    begin
        exit(Format(DateTime_P, 0, '<Year4>-<Month,2>-<Day,2>T<Hours24,2>:<Minutes,2>:<Seconds,2>.<Thousands>Z'));
    end;

    local procedure GetDateTime(DateTime_P: DateTime): Text[250]
    begin
        exit(Format(DateTime_P, 0, '<Year4>-<Month,2>-<Day,2>T<Hours24,2>:<Minutes,2>:<Seconds,2>GMT+01:00'));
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

