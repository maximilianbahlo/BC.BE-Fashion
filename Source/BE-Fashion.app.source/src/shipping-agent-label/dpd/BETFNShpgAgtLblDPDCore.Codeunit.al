/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232720 "BET FN Shpg Agt Lbl DPD Core"
{
    Access = Internal;

    // Die Adresse des Versender ist in den Stammdaten eines DPD Core Accounts (Cloud User ID) hinterlegt und kann nicht
    // aktiv beim Aufruf von setOrder() übermittelt werden. Es wird lediglich die Adresse des Empfängers übermittelt.

    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "DPD Core": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            99:
                CallWebService('getAuth');             // täglichen Token holen
            10:
                CallWebService('storeOrders');         // Sendungen angelegen + DPD Paket Etiketten erstellen
            20:
                CallWebService('getParcelLifeCycle');  // Trackingdaten abrufen
            30:
                CallWebService('getZipCodeRules');     // gibt zum Standort des Users folgende Daten zurück: PickUpDepot, ExpressCutOff, NoPickUpDates
            40:
                CallWebService('getParcelShopFinder'); // gibt ParcelShops für angegebene Addresse/Geodaten zurück
            50:
                CallWebService('getTrackingData');     // Sendungsverfolgung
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
    procedure SetMode_getAuth()
    begin
        RunMode_G := 99;
    end;

    [Scope('OnPrem')]
    procedure SetMode_storeOrders(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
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
    procedure SetMode_getTrackingData(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 50;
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
        URL_L: Text;
        NoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestNotPossibleErr: Label 'The request "%1" for DPD was not possible.\\Status %2', Comment = '%1 %2';
    begin
        TempSalTracking_GTT.Reset();
        if TempSalTracking_GTT.IsEmpty() then
            TempSalTracking_GTT.DeleteAll();

        GetSetup(SalSetup_LT, MsgType_P = 'getAuth', URL_L);

        case MsgType_P of
            'getAuth':
                URL_L := URL_L + '/LoginService/V2_0/';
            'storeOrders':
                URL_L := URL_L + '/ShipmentService/V3_2/';
            'getTrackingData':
                URL_L := URL_L + '/ParcelLifeCycleService/V2_0/';
        end;

        if MsgType_P = 'getAuth' then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

            RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                              SalSetup_LT,
                                                              'REQUEST_' + MsgType_P,
                                                              RequestText_L,
                                                              GetFileExt(SalSetup_LT),
                                                              TempSalHeader_GTT."Interface Type"::"DPD Core");
            if SalMgt_LC.SendHttpRequest(URL_L,
                                                        RequestText_L,
                                                        ResponseText_L,
                                                        '',
                                                        '',
                                                        false,
                                                        HttpMethod_L::POST,
                                                        TempHeaderValue_LTT,
                                                        'application/soap+xml;charset=UTF-8',
                                                        false,                 // Show Error
                                                        false,
                                                        '') then begin      // Convert CodePage
                if ResponseText_L.Length() = 0 then
                    Error(NoResponseErr, MsgType_P);
                SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P, ResponseText_L, MsgType_P);
            end else
                Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
            exit;
        end;

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::"DPD Core");
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat
                TempSalLine_GTT.Reset();
                TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                TempSalLine_GTT.FindSet();
                repeat

                    if SalSetup_LT."DPD Core Test Mode" and (SalSetup_LT."Mail for Test Mode" <> '') then
                        TempSalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                    BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                    RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                     SalSetup_LT,
                                                                     'REQUEST_' + MsgType_P,
                                                                     RequestText_L,
                                                                     GetFileExt(SalSetup_LT),
                                                                     TempSalHeader_GTT."Interface Type");

                    if SalMgt_LC.SendHttpRequest(URL_L,
                                                RequestText_L,
                                                ResponseText_L,
                                                '',
                                                '',
                                                false,
                                                HttpMethod_L::POST,
                                                TempHeaderValue_LTT,
                                                'application/soap+xml;charset=UTF-8',
                                                false,                 // Show Error
                                                false,
                                                '') then begin      // Convert CodePage
                        if ResponseText_L.Length() = 0 then
                            Error(NoResponseErr, MsgType_P);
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
        OnlyOnePackageMayBeUsedErr: Label 'For delivery by DPD only one packet may be used.';
    begin
        case MsgType_P of
            'storeOrders':
                begin
                    ShippingAgent_LT.Get(TempSalHeader_GTT."Shipping Agent Code");
                    ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::"DPD Core");

                    TempSalHeader_GTT.TestField("Shipment Date");

                    TempSalHeader_GTT.TestField("To Name");                         // Adressprüfung
                    TempSalHeader_GTT.TestField("To Address");
                    TempSalHeader_GTT.TestField("To City");
                    TempSalHeader_GTT.TestField("To Post Code");
                    TempSalHeader_GTT.TestField("To Country/Region Code");

                    if TempSalHeader_GTT."Is COD" then
                        if TempSalLine_GTT.Count() > 1 then
                            Error(OnlyOnePackageMayBeUsedErr);

                end;
            'getParcelLifeCycle':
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
            'getAuth':
                CreateRequest_getAuth(XmlBuffer_PTT, SalSetup_PT);
            'storeOrders':
                CreateRequest_storeOrders(XmlBuffer_PTT, SalSetup_PT);
            'getTrackingData':
                CreateRequest_getTrackingData(XmlBuffer_PTT, SalSetup_PT);
            //'getParcelLifeCycle': CreateRequest_getParcelLifeCycle(XmlBuffer_PTT,SalSetup_PT);
            //'getZipCodeRules' : CreateRequest_getZipCodeRules(XmlBuffer_PTT,SalSetup_PT);
            //'getParcelShopFinder' : CreateRequest_getParcelShopFinder(XmlBuffer_PTT,SalSetup_PT);
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure CreateRequest_getTrackingData(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:ns="http://dpd.com/common/service/types/Authentication/2.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:ns1="http://dpd.com/common/service/types/ParcelLifeCycleService/2.0"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ns:authentication');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'delisId', SalSetup_PT."DPD Core Delis. ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'authToken', SalSetup_PT."DPD Core Token");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'messageLanguage', 'de_DE');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ns:authentication');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ns1:getTrackingData');

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'parcelLabelNumber', TempSalLine_GTT."Request - Tracking-ID");

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ns1:getTrackingData');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_getAuth(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:ns="http://dpd.com/common/service/types/LoginService/2.0"');
        BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ns:getAuth');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'delisId', SalSetup_PT."DPD Core Delis. ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'password', SalSetup_PT."DPD Core Password");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'messageLanguage', 'de_DE');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ns:getAuth');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_storeOrders(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:ns="http://dpd.com/common/service/types/Authentication/2.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:ns1="http://dpd.com/common/service/types/ShipmentService/3.2"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ns:authentication');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'delisId', SalSetup_PT."DPD Core Delis. ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'authToken', SalSetup_PT."DPD Core Token");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'messageLanguage', 'de_DE');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ns:authentication');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ns1:storeOrders');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'printOptions');
        case SalSetup_PT."DPD Core Label File Type" of
            SalSetup_PT."DPD Core Label File Type"::ZPL:
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'printerLanguage', 'ZPL');
            else
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'printerLanguage', 'PDF');
        end;
        case SalSetup_PT."DPD Core Label Size" of
            SalSetup_PT."DPD Core Label Size"::A6:
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'paperFormat', 'A6');
            SalSetup_PT."DPD Core Label Size"::A7:
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'paperFormat', 'A7');
            else
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'paperFormat', 'A4');
        end;
        /*
        StartNode(Buffer_PTT,'printer');
        ValueNode(Buffer_PTT,'manufacturer','');
        ValueNode(Buffer_PTT,'model','');
        ValueNode(Buffer_PTT,'revision','');
        ValueNode(Buffer_PTT,'offsetX','0');
        ValueNode(Buffer_PTT,'offsetY','0');
        ValueNode(Buffer_PTT,'connectionType','SERIAL');    // SERIAL, PARALLEL
        ValueNode(Buffer_PTT,'barcodeCapable2D',GetBool(SalSetup_PT."DPD Core 2D Barcode"));
        EndinNode(Buffer_PTT,'printer');
        */
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'startPosition', 'UPPER_LEFT'); // UPPER_LEFT, UPPER_RIGHT, LOWER_LEFT, LOWER_RIGHT
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'printOptions');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'order');                      // wäre bis zu 30 mal je Übertragung möglich - momentan eine Order je Übertragung

        BuildTagGeneralShipmentData(Buffer_PTT, SalSetup_PT);
        BuildTagParcels(Buffer_PTT, SalSetup_PT);
        BuildTagProductAndServiceData(Buffer_PTT);

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'order');

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ns1:storeOrders');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure BuildTagGeneralShipmentData(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
        NameBuffer_L: array[2] of Text;
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'generalShipmentData');

        //ValueNode(Buffer_PTT,'mpsId','');                                                               // optional - genau 25 Zeichen - The shipment number for consignment data. The shipment number is only accepted if the parcel label number is allocate
        //ValueNode(Buffer_PTT,'cUser',COPYSTR(DELCHR(USERID,'=','\'),1,10));                               // optional - max. 10 Zeichen - User ID of the person who made the entry.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'mpsCustomerReferenceNumber1', TempSalHeader_GTT."Ship. Reference No.");
        // optional - max. 35 oder 50 Zeichen - Consignment customer reference number 1 (maximal length 35), also customer reference number for collection req
        if TempSalHeader_GTT."Ext. Doc. No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'mpsCustomerReferenceNumber2', TempSalHeader_GTT."Ext. Doc. No.");              // optional - max. 35 Zeichen - Consignment customer reference number 2.
        //ValueNode(Buffer_PTT,'mpsCustomerReferenceNumber3','');                                         // optional - max. 35 Zeichen - Consignment customer reference number 3.
        //ValueNode(Buffer_PTT,'mpsCustomerReferenceNumber4','');                                         // optional - max. 35 Zeichen - Consignment customer reference number 4.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'identificationNumber', TempSalHeader_GTT."Ship. Reference No.");             // optional - max 999 Zeichen - Serves as unique alphanumeric key of the shipment used by customer. Can obtain up to 999 ciphers.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'sendingDepot', SalSetup_PT."DPD Core Sending Depot");
        // genau 4 Stellen - Sending depot for consignment, ordering depot for collection request, customer's depot for pickup information or creating/sending
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'product', TempSalHeader_GTT."DPD Ship. Service");               // CL, E830, E10, E12, E18, IE2, PL, PL+, MAIL - Selection of product, exactly one per shipment, mandatory for consignment data.
        if TempSalHeader_GTT."DPD Complete Delivery" then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'mpsCompleteDelivery', GetBool(TempSalHeader_GTT."DPD Complete Delivery"));     // Komplettlieferung - Defines if the shipment should be sent as complete delivery. Mandatory for COD. Default value is false.
        //ValueNode(Buffer_PTT,'mpsCompleteDeliveryLabel','false');                                       // Defines if the label for complete delivery is printed for pickup. Default value is false.
        //ValueNode(Buffer_PTT,'mpsVolume','');                                                           // optional - max. 999999999 - Gesamtvolumen in cm3 (Integer)
        //ValueNode(Buffer_PTT,'mpsWeight','');                                                           // optional - max. 999999999 - Gesamtgewicht in 10 gram Units 300 equals 3kg (Integer)
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'mpsExpectedSendingDate', GetDate(TempSalHeader_GTT."Shipment Date"));            // optional - Date when the shipment is expected to be transferred to the system. Format is YYYYMMDD.
        //ValueNode(Buffer_PTT,'mpsExpectedSendingTime',GetTime(173000T));                                // optional - Time when the shipment is expected to be transferred to the system. Format is HHMMSS.

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'sender');                                                                   // Consignment sender's address, collection request customer's address or pickup information customer's address.
        NameBuffer_L[1] := TempSalHeader_GTT."From Name";
        NameBuffer_L[2] := TempSalHeader_GTT."From Name 2";
        SplitText(NameBuffer_L[1], NameBuffer_L[2], 35);
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'name1', NameBuffer_L[1]);                         // Name of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        if NameBuffer_L[2] <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'name2', NameBuffer_L[2]);                       // optional - max. 35 Zeichen
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'street', TempSalHeader_GTT."From Address");            // Street of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'houseNo', TempSalHeader_GTT."From Street No.");         // House number of address owner. Maximum length is 8.
        if TempSalHeader_GTT."From County" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'state', TempSalHeader_GTT."From County");           // State of address owner in ISO 3166-2 code (e.g. BY = Bayern).
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'country', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code")); // Country of address owner in ISO 3166-1 alpha-2 format (e.g. 'DE').
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'zipCode', TempSalHeader_GTT."From Post Code");          // Zip code of address owner.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'city', TempSalHeader_GTT."From City");               // City/town of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        //ValueNode(Buffer_PTT,'gln'     ,'');                                    // maxInclusive: 9999999999999 - International location number of address owner
        //ValueNode(Buffer_PTT,'customerNumber',SalSetup_PT."DPD Core Cust. No.");// maxLength: 17 - Customer number of address owner. Maximum length is 17 for consignment and pickup information, 11 for collection request. Mandatory for sender's address.
        if TempSalHeader_GTT."From Contact" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'contact', TempSalHeader_GTT."From Contact");          // maxLength: 35 - Contact person of address owner
        if TempSalHeader_GTT."From Phone" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'phone', TempSalHeader_GTT."From Phone");            // maxLength: 30 - Phone number of address owner. Mandatory if phone is the chosen notification channel. No required data format.
        if TempSalHeader_GTT."From Fax. No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'fax', TempSalHeader_GTT."From Fax. No.");         // maxLength: 30 - Fax number of address owner. No required data format.
        if TempSalHeader_GTT."From Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'email', TempSalHeader_GTT."From Email");            // maxLength: 50 - Email address of address owner. For collection requests the maximum length is 40, otherwise always 50.
        //ValueNode(Buffer_PTT,'comment' ,'');                                    // maxLength: 70 - Comment on address owner.
        //ValueNode(Buffer_PTT,'iaccount','');                                    // maxLength: 50 - Account allocation or cost center (for VTG) of invoice data for consignments.
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'sender');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'recipient');                                        // Address of the recipient. For parcel shop delivery address of the real recipient.
        NameBuffer_L[1] := TempSalHeader_GTT."To Name";
        NameBuffer_L[2] := TempSalHeader_GTT."To Name 2";
        SplitText(NameBuffer_L[1], NameBuffer_L[2], 35);
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'name1', NameBuffer_L[1]);                         // Name of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        if NameBuffer_L[2] <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'name2', NameBuffer_L[2]);                       // optional - max. 35 Zeichen
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'street', TempSalHeader_GTT."To Address");              // Street of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'houseNo', TempSalHeader_GTT."To Street No.");           // House number of address owner. Maximum length is 8.
        if TempSalHeader_GTT."To County" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'state', TempSalHeader_GTT."To County");             // State of address owner in ISO 3166-2 code (e.g. BY = Bayern).
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'country', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code")); // Country of address owner in ISO 3166-1 alpha-2 format (e.g. 'DE').
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'zipCode', TempSalHeader_GTT."To Post Code");            // Zip code of address owner.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'city', TempSalHeader_GTT."To City");                 // City/town of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        //ValueNode(Buffer_PTT,'gln'     ,'');                                    // maxInclusive: 9999999999999 - International location number of address owner
        //ValueNode(Buffer_PTT,'customerNumber','');                              // maxLength: 17 - Customer number of address owner. Maximum length is 17 for consignment and pickup information, 11 for collection request. Mandatory for sender's address.
        if TempSalHeader_GTT."To Contact" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'contact', TempSalHeader_GTT."To Contact");            // maxLength: 35 - Contact person of address owner
        if TempSalHeader_GTT."To Phone" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'phone', TempSalHeader_GTT."To Phone");              // maxLength: 30 - Phone number of address owner. Mandatory if phone is the chosen notification channel. No required data format.
        if TempSalHeader_GTT."To Fax. No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'fax', TempSalHeader_GTT."To Fax. No.");           // maxLength: 30 - Fax number of address owner. No required data format.
        if TempSalHeader_GTT."To Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'email', TempSalHeader_GTT."To Email");              // maxLength: 50 - Email address of address owner. For collection requests the maximum length is 40, otherwise always 50.
        //ValueNode(Buffer_PTT,'comment' ,'');                                    // maxLength: 70 - Comment on address owner.
        //ValueNode(Buffer_PTT,'iaccount','');                                    // maxLength: 50 - Account allocation or cost center (for VTG) of invoice data for consignments.
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'recipient');

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'generalShipmentData');
    end;

    local procedure BuildTagParcels(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        ParcelLabelNumber_L: Code[20];
        NoSeries_L: Code[20];
        DpdWeight_L: Integer;
    begin
        DpdWeight_L := Round(TempSalLine_GTT."Pack. Weight" * 100, 1, '<');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'parcels');
        if SalSetup_PT."DPD Core own Lbl. Nos." then begin
            NoSeriesMgt_LC.InitSeries(SalSetup_PT."DPD Core Parcel Label Nos.", SalSetup_PT."DPD Core Parcel Label Nos.", Today(), ParcelLabelNumber_L, NoSeries_L);
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'parcelLabelNumber', ParcelLabelNumber_L);                    // Parcel label number. Number range and validity are checked. Length can be 11 or 14
        end;
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'customerReferenceNumber1', TempSalLine_GTT."Reference No.");     // maxLength: 35 - Parcel customer reference number 1.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'customerReferenceNumber2', TempSalLine_GTT."Reference No. 2");   // maxLength: 35 - Parcel customer reference number 2.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'customerReferenceNumber3', TempSalLine_GTT."Package No.");       // maxLength: 35 - Parcel customer reference number 3.
        //ValueNode(Buffer_PTT,'customerReferenceNumber4','');                              // maxLength: 35 - Parcel customer reference number 4.
        //ValueNode(Buffer_PTT,'swap','false');                                             // Defines if the parcel is a consignment swap parcel. Default value is false.
        //ValueNode(Buffer_PTT,'volume','0');                                               // Volume of the single parcel (length/width/height in format LLLWWWHHH) in cm without separators.
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'weight', Format(DpdWeight_L));
        // Parcel weight in grams rounded in 10 gram units without decimal delimiter (e.g. 300 equals 3kg). Consignement allows 8-digit values, collection requests 7-digit an
        //ValueNode(Buffer_PTT,'hazardousLimitedQuantities','false');                       // Defines if the parcel is a limited quantities hazardous goods parcel. Default value is false.

        /* dieser Service muss separat im Deport beantragt/freigeschalten werden
        StartNode(Buffer_PTT,'higherInsurance');
        ValueNode(Buffer_PTT,'amount','0');                                               // Increased insurance value with 2 decimal point positions without separators.
        ValueNode(Buffer_PTT,'currency','EUR');                                           // Currency code for increased insurance in format ISO 4217 alpha 3.
        EndinNode(Buffer_PTT,'higherInsurance');
        */

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'content', TempSalLine_GTT."Parcel Content");                     // Content of the parcel. Mandatory for increased insurance. For collection requests maximum length is 50, for consignment it is 35.
        //ValueNode(Buffer_PTT,'addService','1');                                           // Additional service. Possible values are: 1 = delivery information; 2 = documents return; 3 = written permission to deposit goods by sender
        //ValueNode(Buffer_PTT,'messageNumber','1');                                        // Message number for consignment shipper information. Default value is 1.
        if TempSalHeader_GTT."DPD Shop Del./Ret." then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'function', 'LOCKSHOP');
        // Blockable functions, possible values are: LOCKDZB = delivery to a third party with notification of delivery. LOCKASG = written permission to deposit goods; LOCKEVM
        //ValueNode(Buffer_PTT,'parameter','');                                             // maxLength: 300 - Free text for blockable functions.

        if TempSalHeader_GTT."Is COD" then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cod');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'amount', GetDeci(TempSalHeader_GTT."COD Amount"));
            // COD amount in the currency of the destination country. The amount is specified as integer value e.g. 300.00 becomes 30000. Please note the national ceilings for co
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'currency', TempSalHeader_GTT."COD Currency Code");    // ISO 4217 alpha-3 currency code (destination country).
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'inkasso', TempSalHeader_GTT."COD Payment Type");     // Defines collection type. Possible values are: 0 = cash; 1 = crossed cheque
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'purpose', TempSalHeader_GTT."Bank Note");            // maxLength: 14 - Purpose of use.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'bankCode', TempSalHeader_GTT."Bank Code");            // maxLength: 25 - Bank code. If this value is filled, parameters for bankName, bankAccountNumber and bankAccountHolder must also be filled.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'bankName', TempSalHeader_GTT."Bank Name");            // maxLength: 27 - Bank name. If this value is filled, parameters for bankCode, bankAccountNumber and bankAccountHolder must also be filled.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'bankAccountNumber', TempSalHeader_GTT."Bank Account Number");  // maxLength: 25 - Bank account number.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'bankAccountHolder', TempSalHeader_GTT."Bank Account Owner");   // maxLength: 30 - Account holder. If this value is filled, parameters for bankCode, bankName and bankAccountNumber must also be filled.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'iban', TempSalHeader_GTT."Bank Iban");
            // maxLength: 50 - International bank account number . If this value is filled, parameters for bankCode, bankName, bankAccountNumber and bankAccountHolder must also b
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'bic', TempSalHeader_GTT."Bank Bic");             // maxLength: 50 - Bank identifier code. If this value is filled, parameters for bankCode, bankName, bankAccountNumber and bankAccountHolder must also be filled.
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cod');
        end;

        //ValueNode(Buffer_PTT,'printInfo1OnParcelLabel','false');              // Determines if content of parameter info1 will be added on the label of a collection request parcel. Default value is false.
        //ValueNode(Buffer_PTT,'info1','');                                     // maxLength: 29 - Information text 1. Will be printed on the parcel label if the flag printInfo1OnParcellabel is set to true.
        //ValueNode(Buffer_PTT,'info2','');                                     // maxLength: 30 - Information text 2. Will not be printed on the parcel label.
        if TempSalHeader_GTT."DPD Return" then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'returns', GetBool(TempSalHeader_GTT."DPD Return"));  // Defines if parcel is a return parcel. The return parcel must always be next in order to the corresponding outbound parcel. Default value is false.

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'parcels');

    end;

    local procedure BuildTagProductAndServiceData(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
        NameBuffer_L: array[2] of Text;
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'productAndServiceData');

        if TempSalHeader_GTT.Pickup then                                            // Defines the shipment type. Possible values are: consignment, collection request order, pickup information
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'orderType', 'collection request order')
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'orderType', 'consignment');
        //ValueNode(Buffer_PTT,'saturdayDelivery' ,'false');                    // Defines if saturday delivery is demanded. Only selectable for product "E12". Default value is false.
        if TempSalHeader_GTT."DPD ex Works Delivery" then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'exWorksDelivery', GetBool(TempSalHeader_GTT."DPD ex Works Delivery")); // Defines if the recipient has to pay the consignment. Default value is false.
                                                                                                                             //ValueNode(Buffer_PTT,'guarantee'        ,'false');                    // Set to true if an international shipment shall use Guarantee, only for products NP and E18 in international parcels
                                                                                                                             //ValueNode(Buffer_PTT,'tyres'            ,'false');                    // Set to true if this consignment contains bulk tyres, only for product NP.

        if TempSalHeader_GTT."DPD Shop Del./Ret." then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'personalDelivery');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'type', '3');
            /*
            ValueNode(Buffer_PTT,'floor'      ,'');                             // maxLength: 30 - Floor where the personal delivery shall take place. This field is only used for department delivery.
            ValueNode(Buffer_PTT,'building'   ,'');                             // maxLength: 30 - Building where the personal delivery shall take place. This field is only used for department delivery (type 1).
            ValueNode(Buffer_PTT,'department' ,'');                             // maxLength: 30 - Department where the personal delivery shall take place. This field is only used for department delivery (type 1).
            ValueNode(Buffer_PTT,'name'       ,'');                             // maxLength: 35 - Name of the person authorised to accept the consignment. This field is only used for delivery with ID-Check (types 2 and 4).
                                  ValueNode(Buffer_PTT,'phone'      ,'');                             // maxLength: 20 - Telephone number of the person authorised to accept the consignment. This field is only used for delivery with ID-Check (types 2 and 4).
          No
          r
          eq
          ui
          re
          d
          da
          ta
          f
          or
          m
            ValueNode(Buffer_PTT,'personId'   ,'');                             // maxLength: 35 - Personal identification number of the person authorised to accept the consignment. This field is only used for delivery with ID-Check (types 2 and 4).
            */
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'personalDelivery');
        end;

        if TempSalHeader_GTT.Pickup then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'pickup');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'tour', '001');                                 // Tour number (between 000 and 999).
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'quantity', '1');                               // Quantity of pickup parcels. Mandatory for consignment.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'date', GetDate(TempSalHeader_GTT."Pickup Date"));
            // Pickup date in consignments and collection requests. The collection day for advice customers.
            // The from date for pickup information. Format is YYYYMMDD.
            // It can also be used as pickup date for collection requests, then format is YYMMDD. Mandatory for consignment.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'day', GetWeekDay(TempSalHeader_GTT."Pickup Date"));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'fromTime1', '0600');                                 // From time 1 for consignments and pickup information. Format is hhmm.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'toTime1', '2000');                                   // Until time 1 for consignments and pickup information. Format is hhmm.
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'collectionRequestAddress');                         //Contains pickup address information for collection requests.
            NameBuffer_L[1] := TempSalHeader_GTT."From Name";
            NameBuffer_L[2] := TempSalHeader_GTT."From Name 2";
            SplitText(NameBuffer_L[1], NameBuffer_L[2], 35);
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'name1', NameBuffer_L[1]);                         // Name of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
            if NameBuffer_L[2] <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'name2', NameBuffer_L[2]);                       // optional - max. 35 Zeichen
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'street', TempSalHeader_GTT."From Address");            // Street of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'houseNo', TempSalHeader_GTT."From Street No.");         // House number of address owner. Maximum length is 8.
            if TempSalHeader_GTT."From County" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'state', TempSalHeader_GTT."From County");           // State of address owner in ISO 3166-2 code (e.g. BY = Bayern).
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'country', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code")); // Country of address owner in ISO 3166-1 alpha-2 format (e.g. 'DE').
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'zipCode', TempSalHeader_GTT."From Post Code");          // Zip code of address owner.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'city', TempSalHeader_GTT."From City");               // City/town of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
                                                                                                           //ValueNode(Buffer_PTT,'gln'     ,'');                                    // maxInclusive: 9999999999999 - International location number of address owner
                                                                                                           //ValueNode(Buffer_PTT,'customerNumber',SalSetup_PT."DPD Core Cust. No.");// maxLength: 17 - Customer number of address owner. Maximum length is 17 for consignment and pickup information, 11 for collection request. Mandatory for sender's address.
            if TempSalHeader_GTT."From Contact" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'contact', TempSalHeader_GTT."From Contact");          // maxLength: 35 - Contact person of address owner
            if TempSalHeader_GTT."From Phone" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'phone', TempSalHeader_GTT."From Phone");            // maxLength: 30 - Phone number of address owner. Mandatory if phone is the chosen notification channel. No required data format.
            if TempSalHeader_GTT."From Fax. No." <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'fax', TempSalHeader_GTT."From Fax. No.");         // maxLength: 30 - Fax number of address owner. No required data format.
            if TempSalHeader_GTT."From Email" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'email', TempSalHeader_GTT."From Email");            // maxLength: 50 - Email address of address owner. For collection requests the maximum length is 40, otherwise always 50.
                                                                                                                                 //ValueNode(Buffer_PTT,'comment' ,'');                                    // maxLength: 70 - Comment on address owner.
                                                                                                                                 //ValueNode(Buffer_PTT,'iaccount','');                                    // maxLength: 50 - Account allocation or cost center (for VTG) of invoice data for consignments.
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'collectionRequestAddress');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'pickup');
        end;

        if TempSalHeader_GTT."DPD Shop Del./Ret." then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'parcelShopDelivery');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'parcelShopId', TempSalHeader_GTT."DPD Shop ID");
            if TempSalHeader_GTT."To Email" <> '' then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'parcelShopNotification');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'channel', '1');                             // Defines channel of notification. Possible values are: 1 = email, 2 = telephone, 3 = SMS
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'value', TempSalHeader_GTT."To Email");        // maxLength: 50 - Value for the chosen channel, i.e. the phone number or the e-mail address. No required data format for SMS and phone.
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'language', 'DE');                            // Language of the notification in ISO 3166-1 alpha-2 format (e.g. 'DE').
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'parcelShopNotification');
            end;
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'parcelShopDelivery');
        end;

        if (TempSalHeader_GTT."DPD Predict") and (TempSalHeader_GTT."To Email" <> '') then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'predict');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'channel', '1');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'value', TempSalHeader_GTT."To Email");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'language', 'DE');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'predict');
        end;

        /*
        IF TempSalHeader_GTT."To Email" <> '' then begin
          StartNode(Buffer_PTT,'personalDeliveryNotification');
          ValueNode(Buffer_PTT,'channel' ,'1');
          ValueNode(Buffer_PTT,'value'   ,TempSalHeader_GTT."To Email");
          ValueNode(Buffer_PTT,'language','DE');
          EndinNode(Buffer_PTT,'personalDeliveryNotification');
        end;
        */

        if TempSalHeader_GTT."To Email" <> '' then begin    // 2 = non-delivery + 4 = delivery + 16 = out for delivery
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'proactiveNotification');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'channel', '1');         // Defines type of proactive notification. Possible values are: 1 = email, 2 = telephone, 3 = SMS, 6 = FAX, 7 = postcard
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'value', TempSalHeader_GTT."To Email");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'rule', '22');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'language', 'DE');        // Language of the proactive notification in ISO-3166-1 alpha-2 format (e.g. 'DE').
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'proactiveNotification');
        end;

        /*
        StartNode(Buffer_PTT,'delivery');
        ValueNode(Buffer_PTT,'day'     ,'');            // Allowed delivery days in the week (0 = Sunday, 1 = Monday etc.). Comma separated list of possible delivery days (e.g. "2,3,4,5").
        ValueNode(Buffer_PTT,'dateFrom','');            // Fixed delivery from date - format YYYYMMDD, e.g. 20080213.
        ValueNode(Buffer_PTT,'dateTo'  ,'');
        ValueNode(Buffer_PTT,'timeFrom','');            // Time from which the consignee is available - format hhmm (local time receipient country), e.g. 1400 or 0830.
        ValueNode(Buffer_PTT,'timeTo'  ,'');
        EndinNode(Buffer_PTT,'delivery');
        */
        /*
        StartNode(Buffer_PTT,'invoiceAddress');         // Contains data about invoice recipient if it differs for consignment.
        NameBuffer_L[1] := TempSalHeader_GTT."To Name";
        NameBuffer_L[2] := TempSalHeader_GTT."To Name 2";
        SplitText(NameBuffer_L[1],NameBuffer_L[2],35);
        ValueNode(Buffer_PTT,'name1'   ,NameBuffer_L[1]);                         // Name of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        ValueNode(Buffer_PTT,'name2'   ,NameBuffer_L[2]);                         // optional - max. 35 Zeichen
        ValueNode(Buffer_PTT,'street'  ,TempSalHeader_GTT."To Address");              // Street of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        ValueNode(Buffer_PTT,'houseNo' ,TempSalHeader_GTT."To Street No.");           // House number of address owner. Maximum length is 8.
        ValueNode(Buffer_PTT,'state'   ,TempSalHeader_GTT."To County");               // State of address owner in ISO 3166-2 code (e.g. BY = Bayern).
        ValueNode(Buffer_PTT,'country' ,SalMgt_LC.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code")); // Country of address owner in ISO 3166-1 alpha-2 format (e.g. 'DE').
        ValueNode(Buffer_PTT,'zipCode' ,TempSalHeader_GTT."To Post Code");            // Zip code of address owner.
        ValueNode(Buffer_PTT,'city'    ,TempSalHeader_GTT."To City");                 // City/town of address owner. For dangerous goods the maximum length is 50, otherwise always 35.
        ValueNode(Buffer_PTT,'gln'     ,'');                                      // maxInclusive: 9999999999999 - International location number of address owner
        ValueNode(Buffer_PTT,'customerNumber','');                                // maxLength: 17 - Customer number of address owner. Maximum length is 17 for consignment and pickup information, 11 for collection request. Mandatory for sender's address.
        ValueNode(Buffer_PTT,'contact' ,TempSalHeader_GTT."To Contact");              // maxLength: 35 - Contact person of address owner
        ValueNode(Buffer_PTT,'phone'   ,TempSalHeader_GTT."To Phone");                // maxLength: 30 - Phone number of address owner. Mandatory if phone is the chosen notification channel. No required data format.
        ValueNode(Buffer_PTT,'fax'     ,TempSalHeader_GTT."To Fax. No.");             // maxLength: 30 - Fax number of address owner. No required data format.
        ValueNode(Buffer_PTT,'email'   ,TempSalHeader_GTT."To Email");                // maxLength: 50 - Email address of address owner. For collection requests the maximum length is 40, otherwise always 50.
        ValueNode(Buffer_PTT,'comment' ,'');                                      // maxLength: 70 - Comment on address owner.
        ValueNode(Buffer_PTT,'iaccount','');                                      // maxLength: 50 - Account allocation or cost center (for VTG) of invoice data for consignments.
        EndinNode(Buffer_PTT,'invoiceAddress');
        */

        //ValueNode(Buffer_PTT,'countrySpecificService','');                      // In some relations a specific service code can be set which overwrites the feature selection.

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'productAndServiceData');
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
        SalSetup_PT.TestField("DPD Core Archive Response");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."DPD Core Archive Response"), FileNamePart_P, '', true);

        case MsgType_P of
            'storeOrders', 'getAuth':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt(SalSetup_PT);
        TempFileName_L := TemporaryPath() + FileMgt_LC.GetFileName(FileName_R);
        File_L.WriteMode(true);
        File_L.TextMode(true);
        File_L.Create(TempFileName_L, TextEncoding::UTF8);
        File_L.CreateOutStream(OutStream_L);

        SalMgt_LC.DelFromBigText('soapenv:', ResponseText_P);
        SalMgt_LC.DelFromBigText(' xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"', ResponseText_P);
        ResponseText_P.Write(OutStream_L);

        case MsgType_P of
            'storeOrders':                                                        // im XML nach Sendungsverfolungsnr. und Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);
                    GetRespValues_storeOrders(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                end;
            'getAuth':                                                           // im XML nach Token suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);
                    GetRespValues_getAuth(XmlDocument_L, LabelFileName_L, ErrorMsg_L);
                end;
            'getTrackingData':
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);
                    GetRespValues_getTrackingData(XmlDocument_L, ErrorMsg_L);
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

    local procedure GetRespValues_storeOrders(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        TempSalLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        XmlNodeList_L: XmlNodeList;
        Base64_L: BigText;
        xPath_L: Text;
        Loop_L: Integer;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        if TempSalHeader_GTT.Pickup then begin
            xPath_L := '//dpdReference';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
            else begin
                ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'dpdReference');
                xPath_L := '//message';
                if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                    ErrorMsg_P := XmlNode_L.AsXmlText().Value();
                exit(ErrorMsg_P = '');
            end;
        end else begin

            xPath_L := '//parcelLabelNumber';
            if TempSalLine_LTT.Count() > 1 then begin
                if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then
                    for Loop_L := 1 to XmlNodeList_L.Count() do begin
                        XmlNodeList_L.Get(Loop_L, XmlNode_L);
                        if Loop_L > 1 then begin
                            TempSalLine_LTT.Copy(TempSalLine_GTT, true);
                            TempSalLine_LTT.Next(Loop_L - 1);
                            TempSalLine_LTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30);
                            TempSalLine_LTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
                            TempSalLine_LTT.Modify();
                        end else
                            TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30);
                    end
                else
                    Message(NodeNotFoundErr, 'parcelLabelNumber');
            end else
                if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                    TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
                else begin
                    ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'parcelLabelNumber');
                    xPath_L := '//message';
                    if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                        ErrorMsg_P := XmlNode_L.AsXmlText().Value();
                    exit(ErrorMsg_P = '');
                end;

            xPath_L := '//parcellabelsPDF';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
                TempSalLine_GTT."Label Path" := LabelFileName_P + '.' + Format(SalSetup_PT."DPD Core Label File Type");

                Clear(Base64_L);
                Base64_L.AddText(XmlNode_L.AsXmlText().Value());
                SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", false);

                if TempSalHeader_GTT."Print Label" then
                    SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                        SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                        SalSetup_PT."DPD Core Label File Type", SalSetup_PT."Interface Type"::"DPD Core", false);
            end else begin
                ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'parcellabelsPDF');
                xPath_L := '//message';
                if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                    ErrorMsg_P := XmlNode_L.AsXmlText().Value();
                exit(ErrorMsg_P = '');
            end;
        end;

        TempSalLine_GTT.Modify();
        exit(true);
    end;

    local procedure GetRespValues_getAuth(var XmlDocument_P: XmlDocument; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';
        SalSetup_LT.Get();

        xPath_L := '//authToken';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            if SalSetup_LT."DPD Core Test Mode" then begin
                SalSetup_LT."DPD Core Test Token" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 50);
                SalSetup_LT."DPD Core Test Token Date" := Today();
            end else begin
                SalSetup_LT."DPD Core Token" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 50);
                SalSetup_LT."DPD Core Token Date" := Today();
            end;
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'authToken');
            exit(false);
        end;

        xPath_L := '//depot';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            if SalSetup_LT."DPD Core Test Mode" then
                SalSetup_LT."DPD Core Test Sending Depot" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 4)
            else
                SalSetup_LT."DPD Core Sending Depot" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 4);
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'depot');
            exit(false);
        end;

        SalSetup_LT.Modify();
        exit(true);
    end;

    local procedure GetRespValues_getTrackingData(var XmlDocument_P: XmlDocument; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L, XmlNode2_L : Xmlnode;
        LineNo_L: Integer;
        xPath_L: Text;
    begin
        ErrorMsg_P := '';

        TempSalLine_GTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
        TempSalLine_GTT."Response - Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";

        xPath_L := '//statusInfo/status[text()=''ACCEPTED'']/following-sibling::statusHasBeenReached';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            if LowerCase(XmlNode_L.AsXmlText().Value()) = 'true' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
                TempSalTracking_GTT."Event Code" := 'ACCEPTED';

                xPath_L := 'preceding-sibling::description/content/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'following-sibling::date/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(ConvertStr(XmlNode2_L.AsXmlText().Value(), '/', '.'), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13, 5)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'following-sibling::location/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);
                //TempSalTracking_GTT."Tracking Country" := DetailNode_L.InnerText;

                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'statusInfo/status');
            exit(ErrorMsg_P = '');

        xPath_L := '//statusInfo/status[text()=''AT_SENDING_DEPOT'']/following-sibling::statusHasBeenReached';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            if LowerCase(XmlNode_L.AsXmlText().Value()) = 'true' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
                TempSalTracking_GTT."Event Code" := 'AT_SENDING_DEPOT';

                xPath_L := 'preceding-sibling::description/content/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'following-sibling::date/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(ConvertStr(XmlNode2_L.AsXmlText().Value(), '/', '.'), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13, 5)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'following-sibling::location/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);
                //TempSalTracking_GTT."Tracking Country" := DetailNode_L.InnerText;
                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'statusInfo/status');
            exit(ErrorMsg_P = '');

        xPath_L := '//statusInfo/status[text()=''ON_THE_ROAD'']/following-sibling::statusHasBeenReached';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            if LowerCase(XmlNode_L.AsXmlText().Value()) = 'true' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
                TempSalTracking_GTT."Event Code" := 'ON_THE_ROAD';

                xPath_L := 'preceding-sibling::description/content/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                xPath_L := 'following-sibling::date/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(ConvertStr(XmlNode2_L.AsXmlText().Value(), '/', '.'), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13, 5)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'following-sibling::location/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);
                //TempSalTracking_GTT."Tracking Country" := DetailNode_L.InnerText;
                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'statusInfo/status');
            exit(ErrorMsg_P = '');

        xPath_L := '//statusInfo/status[text()=''AT_DELIVERY_DEPOT'']/following-sibling::statusHasBeenReached';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            if LowerCase(XmlNode_L.AsXmlText().Value()) = 'true' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
                TempSalTracking_GTT."Event Code" := 'AT_DELIVERY_DEPOT';

                xPath_L := 'preceding-sibling::description/content/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'following-sibling::date/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(ConvertStr(XmlNode2_L.AsXmlText().Value(), '/', '.'), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13, 5)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'following-sibling::location/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);
                //TempSalTracking_GTT."Tracking Country" := DetailNode_L.InnerText;
                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'statusInfo/status');
            exit(ErrorMsg_P = '');

        xPath_L := '//statusInfo/status[text()=''DELIVERED'']/following-sibling::statusHasBeenReached';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            if LowerCase(XmlNode_L.AsXmlText().Value()) = 'true' then begin
                LineNo_L += 1;
                TempSalTracking_GTT.Init();
                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                TempSalTracking_GTT."Tracking Line No." := LineNo_L;
                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";
                TempSalTracking_GTT."Event Code" := 'DELIVERED';

                xPath_L := 'preceding-sibling::description/content/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                xPath_L := 'following-sibling::date/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then begin
                    if not Evaluate(TempSalTracking_GTT."Tracking Date", CopyStr(ConvertStr(XmlNode2_L.AsXmlText().Value(), '/', '.'), 1, 10)) then
                        TempSalTracking_GTT."Tracking Date" := 0D;
                    if not Evaluate(TempSalTracking_GTT."Tracking Time", CopyStr(XmlNode2_L.AsXmlText().Value(), 13, 5)) then
                        TempSalTracking_GTT."Tracking Time" := 0T;
                end;

                xPath_L := 'following-sibling::location/content';
                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);
                //TempSalTracking_GTT."Tracking Country" := DetailNode_L.InnerText;
                TempSalTracking_GTT.Insert();
            end;
        end else
            //ErrorMsg_P := StrSubstNo(Text003_L,'statusInfo/status');
            exit(ErrorMsg_P = '');

        TempSalLine_GTT.Modify();
    end;

    local procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LogIn_P: Boolean; var URL_P: Text)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
        ShipAgLabelDPDCore_LC: Codeunit "BET FN Shpg Agt Lbl DPD Core";
        ErrorInInterfaceErr: Label 'Error in interface %1:\\%2', Comment = '%1 %2';
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if not LogIn_P then
            if SalSetup_PT."DPD Core Test Mode" then
                if (SalSetup_PT."DPD Core Test Token Date" < Today()) or
                   (SalSetup_PT."DPD Core Test Token" = '') or
                   (SalSetup_PT."DPD Core Test Sending Depot" = '') then begin
                    ShipAgLabelDPDCore_LC.SetMode_getAuth();
                    if not ShipAgLabelDPDCore_LC.Run() then
                        Error(ErrorInInterfaceErr, 'DPD Core', GetLastErrorText());
                    SalSetup_PT.Get();
                end
                else
                    if (SalSetup_PT."DPD Core Token Date" < Today()) or
                       (SalSetup_PT."DPD Core Token" = '') or
                       (SalSetup_PT."DPD Core Sending Depot" = '') then begin
                        ShipAgLabelDPDCore_LC.SetMode_getAuth();
                        if not ShipAgLabelDPDCore_LC.Run() then
                            Error(ErrorInInterfaceErr, 'DPD Core', GetLastErrorText());
                        SalSetup_PT.Get();
                    end;

        if SalSetup_PT."DPD Core Test Mode" then begin
            SalSetup_PT.TestField(SalSetup_PT."DPD Core Test Url");
            SalSetup_PT.TestField(SalSetup_PT."DPD Core Test Delis. ID");
            SalSetup_PT.TestField(SalSetup_PT."DPD Core Test Password");
            SalSetup_PT.TestField(SalSetup_PT."DPD Core Test Cust. No.");
            if not LogIn_P then begin
                SalSetup_PT.TestField(SalSetup_PT."DPD Core Test Token");
                // muss täglich abgerufen werden
                SalSetup_PT.TestField(SalSetup_PT."DPD Core Test Sending Depot");
            end;

            SalSetup_PT."DPD Core Url" := SalSetup_PT."DPD Core Test Url";
            SalSetup_PT."DPD Core Delis. ID" := SalSetup_PT."DPD Core Test Delis. ID";
            SalSetup_PT."DPD Core Password" := SalSetup_PT."DPD Core Test Password";
            SalSetup_PT."DPD Core Cust. No." := SalSetup_PT."DPD Core Test Cust. No.";
            SalSetup_PT."DPD Core Token" := SalSetup_PT."DPD Core Test Token";
            SalSetup_PT."DPD Core Token Date" := SalSetup_PT."DPD Core Test Token Date";
            SalSetup_PT."DPD Core Sending Depot" := SalSetup_PT."DPD Core Test Sending Depot";
            SalSetup_PT."DPD Core own Lbl. Nos." := SalSetup_PT."DPD Core Test own Lbl. Nos.";
        end;

        SalSetup_PT.TestField(SalSetup_PT."DPD Core Url");
        SalSetup_PT.TestField(SalSetup_PT."DPD Core Archive Request");
        SalSetup_PT.TestField(SalSetup_PT."DPD Core Archive Response");
        SalSetup_PT.TestField(SalSetup_PT."DPD Core Delis. ID");
        SalSetup_PT.TestField(SalSetup_PT."DPD Core Password");
        SalSetup_PT.TestField(SalSetup_PT."DPD Core Cust. No.");
        if not LogIn_P then begin
            SalSetup_PT.TestField(SalSetup_PT."DPD Core Token");
            // muss täglich abgerufen werden
            SalSetup_PT.TestField(SalSetup_PT."DPD Core Sending Depot");
        end;

        ShipAgLabelURL_LT.Get(SalSetup_PT."DPD Core Url");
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
        exit(Format(Date_P, 0, '<Year4><Month,2><Day,2>'));
    end;

    local procedure GetTime(Time_P: Time): Text
    begin
        exit(Format(Time_P, 0, '<Hours24,2><Minutes,2><Seconds,2>'));
    end;

    local procedure GetBool(Bool_P: Boolean): Text[250]
    begin
        if Bool_P then
            exit('true')
        else
            exit('false');
    end;

    local procedure GetDeci(Decimal_P: Decimal): Text[250]
    begin
        exit(CopyStr(DelChr(Format(Round(Decimal_P, 0.01, '='), 0, '<Integer><Decimals,3>'), '=', ',.'), 1, 250));
    end;

    local procedure SplitText(var Text1_P: Text; var Text2_P: Text; NewMaxLen_P: Integer)
    var
        ShipAgLabelMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        ShipAgLabelMgt_LC.SplitText(Text1_P, Text2_P, NewMaxLen_P);
    end;

    local procedure GetWeekDay(Date_P: Date): Text[1]
    var
        WeekDay_L: Integer;
    begin
        WeekDay_L := Date2DWY(TempSalHeader_GTT."Pickup Date", 1);
        if WeekDay_L = 7 then
            WeekDay_L := 0;
        exit(Format(WeekDay_L));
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

