/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
codeunit 5232716 "BET FN Shpg Agt Lbl DHL Intshp"
{
    // beterna KWE 09.05.19 - Code-Isolierung: XML gekapselt
    // beterna KWE 18.07.19 - DownloadFile auskommentiert


    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "DHL Intraship": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                CallWebService('createShipmentDD');  // DD-Sendungen angelegen + DHL Paket Etiketten erstellen
            20:
                CallWebService('getLabelDD');        // Etiketten für zuvor angelegte DD-Sendungen abrufen
            30:
                CallWebService('deleteShipmentDD');  // DD-Sendungen löschen
            else
                Error(ModeUnknownErr, RunMode_G);
        end;
        ClearAll();
    end;

    var
        TempSalHeader_GTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalLine_GTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        RunMode_G: Integer;

    [Scope('OnPrem')]
    procedure SetMode_CreateShipmentDD(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_GetLabelDD(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 20;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_DeleteShipmentDD(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 30;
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
        URL_L: Text;
        NoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestNotPossibleErr: Label 'The request "%1" for DHL was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, URL_L);

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::"DHL Intraship");
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat

                if SalSetup_LT."DHL Test Mode Intras." and (SalSetup_LT."Mail for Test Mode" <> '') then
                    TempSalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                 SalSetup_LT,
                                                                 'REQUEST_' + MsgType_P,
                                                                 RequestText_L,
                                                                 GetFileExt(SalSetup_LT),
                                                                 TempSalHeader_GTT."Interface Type");

                SalMgt_LC.SetRequestHeaderValue(TempHeaderValue_LTT, 'Accept-Encoding', 'gzip,deflate');
                if SalMgt_LC.SendHttpRequestDotNet_DHL_Intra(URL_L,
                                                       RequestText_L,
                                                       ResponseText_L,
                                                       SalSetup_LT."DHL Application ID Intras.",
                                                       SalSetup_LT."DHL Application Token Intras.",
                                                       true,                  // Basic Auth.
                                                       HttpMethod_L::POST,
                                                       TempHeaderValue_LTT,
                                                       'application/soap+xml;charset=UTF-8;action="urn:' + MsgType_P + '"',
                                                       false,                 // Show Error
                                                       false) then begin      // Convert CodePage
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
        ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::"DHL Intraship");

        case MsgType_P of
            'createShipmentDD':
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
            'getLabelDD':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Shipment Number", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MessageTypeMustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Shipment Number"));
                end;
            'deleteShipmentDD':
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
            'createShipmentDD':
                CreateRequest_CreateShipmentDD(XmlBuffer_PTT, SalSetup_PT);
            'getLabelDD':
                CreateRequest_GetLabelDD(XmlBuffer_PTT, SalSetup_PT);
            'deleteShipmentDD':
                CreateRequest_DeleteShipmentDD(XmlBuffer_PTT, SalSetup_PT);
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure CreateRequest_CreateShipmentDD(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://www.w3.org/2003/05/soap-envelope"');
        SetAttrib(Buffer_PTT, 'xmlns:de="http://de.ws.intraship"');
        SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        StartNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'cis:Authentification');
        ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Cis User Intras.");         // geschaeftskunden_api
        ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Cis Signature Intras.");    // Dhl_ep_test1
        ValueNode(Buffer_PTT, 'cis:type', '0');
        EndinNode(Buffer_PTT, 'cis:Authentification');
        EndinNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'de:CreateShipmentDDRequest');
        StartNode(Buffer_PTT, 'cis:Version');
        ValueNode(Buffer_PTT, 'cis:majorRelease', '1');
        ValueNode(Buffer_PTT, 'cis:minorRelease', '0');
        EndinNode(Buffer_PTT, 'cis:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        if not TempSalHeader_GTT."DHL Multipack" then
            repeat
                BuildTagShipmentOrder(Buffer_PTT, SalSetup_PT);
            until TempSalLine_GTT.Next() = 0
        else
            BuildTagShipmentOrder(Buffer_PTT, SalSetup_PT);

        EndinNode(Buffer_PTT, 'de:CreateShipmentDDRequest');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure BuildTagShipmentOrder(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        MultipieceShipmentMustHaveAtleastTwoPackagesErr: Label 'A multiple-piece shipment must have at least two packages.';
    begin
        StartNode(Buffer_PTT, 'ShipmentOrder');
        ValueNode(Buffer_PTT, 'SequenceNumber', Format(TempSalLine_GTT."Line No."));
        StartNode(Buffer_PTT, 'Shipment');
        StartNode(Buffer_PTT, 'ShipmentDetails');
        ValueNode(Buffer_PTT, 'ProductCode', TempSalHeader_GTT."DHL ProductCode");       // "EPN" normles Inlands DHL Paket
        ValueNode(Buffer_PTT, 'ShipmentDate', GetDate(TempSalHeader_GTT."Shipment Date"));
        ValueNode(Buffer_PTT, 'cis:EKP', SalSetup_PT."DHL Cis EKP Intras.");             // 5000000000
        StartNode(Buffer_PTT, 'Attendance');
        ValueNode(Buffer_PTT, 'cis:partnerID', SalSetup_PT."DHL Cis Partner ID Intras.");     // '01'
        EndinNode(Buffer_PTT, 'Attendance');
        if TempSalLine_GTT."Reference No." <> '' then
            ValueNode(Buffer_PTT, 'CustomerReference', TempSalLine_GTT."Reference No.");

        if TempSalHeader_GTT."DHL Multipack" then begin
            TempSalLine_GTT.Reset();
            TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
            if TempSalLine_GTT.Count() = 1 then
                Error(MultipieceShipmentMustHaveAtleastTwoPackagesErr);
            TempSalLine_GTT.FindSet();
            repeat
                BuildTagShipmentItem(Buffer_PTT);
            until TempSalLine_GTT.Next() = 0;
            StartNode(Buffer_PTT, 'Service');
            StartNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            ValueNode(Buffer_PTT, 'Multipack', 'TRUE');
            EndinNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            EndinNode(Buffer_PTT, 'Service');
            // EPN-Mehrpaketsendung kann einzeln ausgeliefert werden
            // wenn nicht Nachnahme vereinbart ist
            if TempSalHeader_GTT."DHL allow partially delivery" and
               (TempSalHeader_GTT."DHL ProductCode" = 'EPN') and
               (TempSalHeader_GTT."Is COD" = false) then begin
                StartNode(Buffer_PTT, 'Service');
                StartNode(Buffer_PTT, 'ServiceGroupDHLPaket');
                ValueNode(Buffer_PTT, 'ParticularDelivery', 'TRUE');
                EndinNode(Buffer_PTT, 'ServiceGroupDHLPaket');
                EndinNode(Buffer_PTT, 'Service');
            end;
        end else
            BuildTagShipmentItem(Buffer_PTT);

        if TempSalHeader_GTT."DHL ProductCode" = 'RPN' then begin   // Regiopaket Österreich
            StartNode(Buffer_PTT, 'Service');
            StartNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            ValueNode(Buffer_PTT, 'accountOwner ', 'TRUE');
            EndinNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            EndinNode(Buffer_PTT, 'Service');
        end;

        if TempSalHeader_GTT."Is COD" then begin                    // Nachnahme
            StartNode(Buffer_PTT, 'Service');
            StartNode(Buffer_PTT, 'ServiceGroupOther');
            StartNode(Buffer_PTT, 'COD');
            ValueNode(Buffer_PTT, 'CODAmount', SalMgt_LC.DecUsFormat(TempSalHeader_GTT."COD Amount"));
            ValueNode(Buffer_PTT, 'CODCurrency', TempSalHeader_GTT."COD Currency Code");
            EndinNode(Buffer_PTT, 'COD');
            EndinNode(Buffer_PTT, 'ServiceGroupOther');
            EndinNode(Buffer_PTT, 'Service');

            StartNode(Buffer_PTT, 'BankData');                      // Bankdaten
            ValueNode(Buffer_PTT, 'cis:accountOwner', TempSalHeader_GTT."Bank Account Owner");
            ValueNode(Buffer_PTT, 'cis:accountNumber', DelChr(TempSalHeader_GTT."Bank Account Number", '=', ' '));
            ValueNode(Buffer_PTT, 'cis:bankCode', DelChr(TempSalHeader_GTT."Bank Code", '=', ' '));
            ValueNode(Buffer_PTT, 'cis:bankName', TempSalHeader_GTT."Bank Name");
            ValueNode(Buffer_PTT, 'cis:iban', DelChr(TempSalHeader_GTT."Bank Iban", '=', ' ')); // keine Leerzeichen in IBAN
            if TempSalHeader_GTT."Bank Note" <> '' then
                ValueNode(Buffer_PTT, 'cis:note', TempSalHeader_GTT."Bank Note");
            ValueNode(Buffer_PTT, 'cis:bic', DelChr(TempSalHeader_GTT."Bank Bic", '=', ' '));
            EndinNode(Buffer_PTT, 'BankData');
        end;

        EndinNode(Buffer_PTT, 'ShipmentDetails');
        StartNode(Buffer_PTT, 'Shipper');
        StartNode(Buffer_PTT, 'Company');
        StartNode(Buffer_PTT, 'cis:Company');
        ValueNode(Buffer_PTT, 'cis:name1', TempSalHeader_GTT."From Name");
        if TempSalHeader_GTT."From Name 2" <> '' then
            ValueNode(Buffer_PTT, 'cis:name2', TempSalHeader_GTT."From Name 2");
        EndinNode(Buffer_PTT, 'cis:Company');
        EndinNode(Buffer_PTT, 'Company');
        StartNode(Buffer_PTT, 'Address');
        if TempSalHeader_GTT."From Address 2" <> '' then
            ValueNode(Buffer_PTT, 'cis:streetName',
              TempSalHeader_GTT."From Address" + ' ' + TempSalHeader_GTT."From Address 2")
        else
            ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."From Address");
        ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."From Street No.");
        StartNode(Buffer_PTT, 'cis:Zip');
        ValueNode(Buffer_PTT, 'cis:germany', TempSalHeader_GTT."From Post Code");
        //ValueNode(Buffer_PTT,'cis:england','');
        //ValueNode(Buffer_PTT,'cis:other','');
        EndinNode(Buffer_PTT, 'cis:Zip');
        ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."From City");
        StartNode(Buffer_PTT, 'cis:Origin');
        ValueNode(Buffer_PTT, 'cis:countryISOCode', SalMgt_LC.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code"));
        EndinNode(Buffer_PTT, 'cis:Origin');
        EndinNode(Buffer_PTT, 'Address');
        StartNode(Buffer_PTT, 'Communication');
        if TempSalHeader_GTT."From Email" <> '' then
            ValueNode(Buffer_PTT, 'cis:email', TempSalHeader_GTT."From Email");
        if TempSalHeader_GTT."From Contact" <> '' then
            ValueNode(Buffer_PTT, 'cis:contactPerson', TempSalHeader_GTT."From Contact");
        ValueNode(Buffer_PTT, 'cis:phone', TempSalHeader_GTT."From Phone");
        EndinNode(Buffer_PTT, 'Communication');
        EndinNode(Buffer_PTT, 'Shipper');
        StartNode(Buffer_PTT, 'Receiver');
        StartNode(Buffer_PTT, 'Company');
        //StartNode(Buffer_PTT,'cis:Person');
        //ValueNode(Buffer_PTT,'cis:firstname','Markus');
        //ValueNode(Buffer_PTT,'cis:lastname' ,'Meier');
        //EndinNode(Buffer_PTT,'cis:Person');
        StartNode(Buffer_PTT, 'cis:Company');
        ValueNode(Buffer_PTT, 'cis:name1', TempSalHeader_GTT."To Name");
        if TempSalHeader_GTT."To Name 2" <> '' then
            ValueNode(Buffer_PTT, 'cis:name2', TempSalHeader_GTT."To Name 2");
        EndinNode(Buffer_PTT, 'cis:Company');
        EndinNode(Buffer_PTT, 'Company');

        case TempSalHeader_GTT."DHL Receiver Type" of
            TempSalHeader_GTT."DHL Receiver Type"::Address:
                begin
                    StartNode(Buffer_PTT, 'Address');
                    if TempSalHeader_GTT."To Address 2" <> '' then
                        ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."To Address" + ' ' +
                          TempSalHeader_GTT."To Address 2")
                    else
                        ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."To Address");
                    ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."To Street No.");
                    StartNode(Buffer_PTT, 'cis:Zip');
                    ValueNode(Buffer_PTT, 'cis:other', TempSalHeader_GTT."To Post Code");
                    EndinNode(Buffer_PTT, 'cis:Zip');
                    ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."To City");
                    StartNode(Buffer_PTT, 'cis:Origin');
                    ValueNode(Buffer_PTT, 'cis:countryISOCode', SalMgt_LC.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code"));
                    EndinNode(Buffer_PTT, 'cis:Origin');
                    EndinNode(Buffer_PTT, 'Address');
                end;
            TempSalHeader_GTT."DHL Receiver Type"::Packstation:
                begin
                    StartNode(Buffer_PTT, 'Packstation');
                    ValueNode(Buffer_PTT, 'PackstationNumber', TempSalHeader_GTT."DHL Packstation No.");
                    ValueNode(Buffer_PTT, 'PostNumber', TempSalHeader_GTT."DHL Post No.");
                    ValueNode(Buffer_PTT, 'Zip', TempSalHeader_GTT."To Post Code");
                    ValueNode(Buffer_PTT, 'City', TempSalHeader_GTT."To City");
                    EndinNode(Buffer_PTT, 'Packstation');
                end;
            TempSalHeader_GTT."DHL Receiver Type"::"Post Office":
                begin
                    StartNode(Buffer_PTT, 'Postfiliale');
                    ValueNode(Buffer_PTT, 'PostfilialNumber', TempSalHeader_GTT."DHL Shop No.");
                    ValueNode(Buffer_PTT, 'PostNumber', TempSalHeader_GTT."DHL Post No.");
                    ValueNode(Buffer_PTT, 'Zip', TempSalHeader_GTT."To Post Code");
                    ValueNode(Buffer_PTT, 'City', TempSalHeader_GTT."To City");
                    EndinNode(Buffer_PTT, 'Postfiliale');
                end;
        end;

        StartNode(Buffer_PTT, 'Communication');
        if TempSalHeader_GTT."To Email" <> '' then
            ValueNode(Buffer_PTT, 'cis:email', TempSalHeader_GTT."To Email")
        else
            if TempSalHeader_GTT."To Contact" <> '' then
                ValueNode(Buffer_PTT, 'cis:contactPerson', TempSalHeader_GTT."To Contact")
            else
                ValueNode(Buffer_PTT, 'cis:phone', TempSalHeader_GTT."To Phone");
        EndinNode(Buffer_PTT, 'Communication');

        EndinNode(Buffer_PTT, 'Receiver');
        EndinNode(Buffer_PTT, 'Shipment');
        EndinNode(Buffer_PTT, 'ShipmentOrder');
    end;

    local procedure BuildTagShipmentItem(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        StartNode(Buffer_PTT, 'ShipmentItem');
        ValueNode(Buffer_PTT, 'WeightInKG', SalMgt_LC.DecUsFormat(TempSalLine_GTT."Pack. Weight"));
        if TempSalLine_GTT."Pack. Length" > 0 then
            ValueNode(Buffer_PTT, 'LengthInCM', SalMgt_LC.DecUsFormat(TempSalLine_GTT."Pack. Length"));
        if TempSalLine_GTT."Pack. Width" > 0 then
            ValueNode(Buffer_PTT, 'WidthInCM', SalMgt_LC.DecUsFormat(TempSalLine_GTT."Pack. Width"));
        if TempSalLine_GTT."Pack. Height" > 0 then
            ValueNode(Buffer_PTT, 'HeightInCM', SalMgt_LC.DecUsFormat(TempSalLine_GTT."Pack. Height"));
        ValueNode(Buffer_PTT, 'PackageType', 'PK');
        EndinNode(Buffer_PTT, 'ShipmentItem');
    end;

    local procedure CreateRequest_GetLabelDD(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://www.w3.org/2003/05/soap-envelope"');
        SetAttrib(Buffer_PTT, 'xmlns:de="http://de.ws.intraship"');
        SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        StartNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'cis:Authentification');
        ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Cis User Intras.");         // geschaeftskunden_api
        ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Cis Signature Intras.");    // Dhl_ep_test1
        ValueNode(Buffer_PTT, 'cis:type', '0');
        EndinNode(Buffer_PTT, 'cis:Authentification');
        EndinNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'de:GetLabelDDRequest');
        StartNode(Buffer_PTT, 'cis:Version');
        ValueNode(Buffer_PTT, 'cis:majorRelease', '1');
        ValueNode(Buffer_PTT, 'cis:minorRelease', '0');
        EndinNode(Buffer_PTT, 'cis:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            if TempSalLine_GTT."Request - Shipment Number" <> '' then begin
                StartNode(Buffer_PTT, 'ShipmentNumber');
                ValueNode(Buffer_PTT, 'cis:shipmentNumber', TempSalLine_GTT."Request - Shipment Number");
                EndinNode(Buffer_PTT, 'ShipmentNumber');
            end;
        until TempSalLine_GTT.Next() = 0;

        EndinNode(Buffer_PTT, 'de:GetLabelDDRequest');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_DeleteShipmentDD(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://www.w3.org/2003/05/soap-envelope"');
        SetAttrib(Buffer_PTT, 'xmlns:de="http://de.ws.intraship"');
        SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        StartNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'cis:Authentification');
        ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Cis User Intras.");         // geschaeftskunden_api
        ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Cis Signature Intras.");    // Dhl_ep_test1
        ValueNode(Buffer_PTT, 'cis:type', '0');
        EndinNode(Buffer_PTT, 'cis:Authentification');
        EndinNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'de:DeleteShipmentDDRequest');
        StartNode(Buffer_PTT, 'cis:Version');
        ValueNode(Buffer_PTT, 'cis:majorRelease', '1');
        ValueNode(Buffer_PTT, 'cis:minorRelease', '0');
        EndinNode(Buffer_PTT, 'cis:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            if TempSalLine_GTT."Request - Shipment Number" <> '' then begin
                StartNode(Buffer_PTT, 'ShipmentNumber');
                ValueNode(Buffer_PTT, 'cis:shipmentNumber', TempSalLine_GTT."Request - Shipment Number");
                EndinNode(Buffer_PTT, 'ShipmentNumber');
            end;
        until TempSalLine_GTT.Next() = 0;

        EndinNode(Buffer_PTT, 'de:DeleteShipmentDDRequest');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure SaveResponseToFile(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FileNamePart_P: Text; ResponseText_P: BigText; MsgType_P: Text) FileName_R: Text
    var
        FileMgt_LC: Codeunit "File Management";
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        DotNet_XmlDocument_LC: Codeunit "BET FN DotNet XmlDocument FN";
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
        SalSetup_PT.TestField("DHL Archive Response Intras.");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."DHL Archive Response Intras."), FileNamePart_P, '', true);

        case MsgType_P of
            'createShipmentDD', 'getLabelDD':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt(SalSetup_PT);
        TempFileName_L := TemporaryPath() + FileMgt_LC.GetFileName(FileName_R);
        File_L.WriteMode(true);
        File_L.TextMode(true);
        File_L.Create(TempFileName_L, TextEncoding::UTF8);
        File_L.CreateOutStream(OutStream_L);

        SalMgt_LC.DelFromBigText('soap:', ResponseText_P);
        SalMgt_LC.DelFromBigText('env:', ResponseText_P);
        SalMgt_LC.DelFromBigText('ns1:', ResponseText_P);
        SalMgt_LC.DelFromBigText('ns4:', ResponseText_P);
        ResponseText_P.Write(OutStream_L);

        case MsgType_P of
            'createShipmentDD':                                                        // im XML nach Sendungsverfolungsnr. und Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    DotNet_XmlDocument_LC.InitXmlDocument();
                    DotNet_XmlDocument_LC.Load(InStream_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    if not TempSalHeader_GTT."DHL Multipack" then
                        repeat
                            GetRespValues_CreateShipmentDD(DotNet_XmlDocument_LC, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                        until TempSalLine_GTT.Next() = 0
                    else
                        GetRespValues_CreateShipmentDD(DotNet_XmlDocument_LC, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                end;
            'getLabelDD':                                                              // im XML nach Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    DotNet_XmlDocument_LC.InitXmlDocument();
                    DotNet_XmlDocument_LC.Load(InStream_L);
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_GetLabelDD(DotNet_XmlDocument_LC, SalSetup_PT, LabelFileName_L);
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

    local procedure GetRespValues_GetLabelDD(var DotNet_XmlDocument_PC: Codeunit "BET FN DotNet XmlDocument FN"; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text)
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        DotNet_XmlNode_LC: Codeunit "BET FN DotNet XmlNode FN";
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Shipment Number" + ''']/following::Labelurl[1]';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            TempSalLine_GTT."Label Url" := CopyStr(DotNet_XmlNode_LC.InnerText(), 1, 250);
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Label File Type Intras.");
            //  SalMgt_LC.DownloadFile(TempSalLine_GTT."Label Url",TempSalLine_GTT."Label Path");
            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Label File Type Intras.",
                                    SalSetup_PT."Interface Type"::"DHL Intraship", false);
        end else
            Message(NodeNotFoundErr, 'Labelurl');
        TempSalLine_GTT.Modify();
    end;

    local procedure GetRespValues_CreateShipmentDD(var DotNet_XmlDocument_PC: Codeunit "BET FN DotNet XmlDocument FN"; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        TempSalLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        DotNet_XmlNode_LC: Codeunit "BET FN DotNet XmlNode FN";
        DotNet_XmlNodeList_LC: Codeunit "BET FN DotNet XmlNodeList FN";
        xPath_L: Text;
        Loop_L: Integer;
        Loop2_L: Integer;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//SequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::ShipmentNumber/shipmentNumber';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then
            TempSalLine_GTT."Response - Shipment Number" := CopyStr(DotNet_XmlNode_LC.InnerText(), 1, 30)
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'shipmentNumber');
            exit(ErrorMsg_P = '');
        end;
        xPath_L := '//SequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::PieceInformation/PieceNumber/licensePlate';
        if TempSalHeader_GTT."DHL Multipack" then begin
            SalMgt_LC.FindNodeList(DotNet_XmlDocument_PC, DotNet_XmlNodeList_LC, xPath_L);
            if not DotNet_XmlNodeList_LC.IsDotNetNull() then begin
                Loop2_L := 0;
                for Loop_L := DotNet_XmlNodeList_LC.Count() downto 1 do begin
                    DotNet_XmlNodeList_LC.Item(Loop_L - 1, DotNet_XmlNode_LC);
                    Loop2_L += 1;
                    if Loop2_L > 1 then begin
                        TempSalLine_LTT.Copy(TempSalLine_GTT, true);
                        TempSalLine_LTT.Next(Loop2_L - 1);
                        TempSalLine_LTT."Response - Tracking-ID" := CopyStr(DotNet_XmlNode_LC.InnerText(), 1, 30);
                        TempSalLine_LTT.Modify();
                    end else
                        TempSalLine_GTT."Response - Tracking-ID" := CopyStr(DotNet_XmlNode_LC.InnerText(), 1, 30);
                end;
            end else begin
                ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'licensePlate');
                exit(ErrorMsg_P = '');
            end;
        end else
            if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then
                TempSalLine_GTT."Response - Tracking-ID" := CopyStr(DotNet_XmlNode_LC.InnerText(), 1, 30)
            else begin
                ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'licensePlate');
                exit(ErrorMsg_P = '');
            end;

        xPath_L := '//SequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::Labelurl';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            TempSalLine_GTT."Label Url" := CopyStr(DotNet_XmlNode_LC.InnerText(), 1, 250);
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Label File Type Intras.");
            //  SalMgt_LC.DownloadFile(TempSalLine_GTT."Label Url",TempSalLine_GTT."Label Path");

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Label File Type Intras.",
                                    SalSetup_PT."Interface Type"::"DHL Intraship", false);

        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'Labelurl');
            exit(ErrorMsg_P = '');
        end;
        TempSalLine_GTT.Modify();
        exit(true);
    end;

    local procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; var URL_P: Text)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if SalSetup_PT."DHL Test Mode Intras." then begin
            SalSetup_PT.TestField("DHL Test Url Intras.");
            SalSetup_PT.TestField("DHL Developer ID Intras.");
            SalSetup_PT.TestField("DHL Dev. Password Intras.");
            SalSetup_PT.TestField("DHL Test Cis User Intras.");
            SalSetup_PT.TestField("DHL Test Cis Signature Intras.");
            SalSetup_PT.TestField("DHL Test Cis EKP Intras.");
            SalSetup_PT.TestField("DHL Test Cis Partner ID Intras");

            SalSetup_PT."DHL Application ID Intras." := SalSetup_PT."DHL Developer ID Intras.";
            SalSetup_PT."DHL Application Token Intras." := SalSetup_PT."DHL Dev. Password Intras.";
            SalSetup_PT."DHL Url Intras." := SalSetup_PT."DHL Test Url Intras.";
            SalSetup_PT."DHL Cis User Intras." := SalSetup_PT."DHL Test Cis User Intras.";
            SalSetup_PT."DHL Cis Signature Intras." := SalSetup_PT."DHL Test Cis Signature Intras.";
            SalSetup_PT."DHL Cis EKP Intras." := SalSetup_PT."DHL Test Cis EKP Intras.";
            SalSetup_PT."DHL Cis Partner ID Intras." := SalSetup_PT."DHL Test Cis Partner ID Intras";
        end;

        SalSetup_PT.TestField("DHL Archive Request Intras.");
        SalSetup_PT.TestField("DHL Archive Response Intras.");
        SalSetup_PT.TestField("DHL Application ID Intras.");
        SalSetup_PT.TestField("DHL Application Token Intras.");
        SalSetup_PT.TestField("DHL Url Intras.");
        SalSetup_PT.TestField("DHL Cis User Intras.");
        SalSetup_PT.TestField("DHL Cis Signature Intras.");
        SalSetup_PT.TestField("DHL Cis EKP Intras.");
        SalSetup_PT.TestField("DHL Cis Partner ID Intras.");

        ShipAgLabelURL_LT.Get(SalSetup_PT."DHL Url Intras.");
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

    local procedure StartNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Start, NodeName_P, '');
    end;

    local procedure EndinNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::"End", NodeName_P, '');
    end;

    local procedure EmptNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Empty, NodeName_P, '');
    end;

    local procedure ValueNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NodeName_P: Text[250]; Value_P: Text[250])
    begin
        InsNode(Buffer_PTT, Buffer_PTT."Line Type"::Value, NodeName_P, Value_P);
    end;

    local procedure InsNode(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; LineType_P: Integer; NodeName_P: Text[250]; Value_P: Text[250])
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        Value_P := ConvertStr(Value_P, '&', 'u');    // ... BEDAV BG 07.04.2015 ...

        SalMgt_LC.InsNode(Buffer_PTT, LineType_P, NodeName_P, Value_P);
    end;

    local procedure SetAttrib(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; NewAttribute_P: Text[250])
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
}

