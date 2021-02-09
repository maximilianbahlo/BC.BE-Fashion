/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232716 "BET FN Shpg Agt Lbl DHL Intshp"
{
    Access = Internal;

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

                if SalSetup_LT."DHL Intraship Test Mode" and (SalSetup_LT."Mail for Test Mode" <> '') then
                    TempSalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                 SalSetup_LT,
                                                                 'REQUEST_' + MsgType_P,
                                                                 RequestText_L,
                                                                 GetFileExt(SalSetup_LT),
                                                                 TempSalHeader_GTT."Interface Type");

                SalMgt_LC.SetRequestHeaderValue(TempHeaderValue_LTT, 'Accept-Encoding', 'gzip,deflate');
                if SalMgt_LC.SendHttpRequest(URL_L,
                                                       RequestText_L,
                                                       ResponseText_L,
                                                       SalSetup_LT."DHL Intraship Application ID",
                                                       SalSetup_LT."DHL Intras. Application Token",
                                                       true,                  // Basic Auth.
                                                       HttpMethod_L::POST,
                                                       TempHeaderValue_LTT,
                                                       'application/soap+xml;charset=UTF-8;action="urn:' + MsgType_P + '"',
                                                       false,                 // Show Error
                                                       false,
                                                       '') then begin      // Convert CodePage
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
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://www.w3.org/2003/05/soap-envelope"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:de="http://de.ws.intraship"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Intraship Cis User");         // geschaeftskunden_api
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Intraship Cis Signature");    // Dhl_ep_test1
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:type', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'de:CreateShipmentDDRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Version');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:majorRelease', '1');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:minorRelease', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        if not TempSalHeader_GTT."DHL Multipack" then
            repeat
                BuildTagShipmentOrder(Buffer_PTT, SalSetup_PT);
            until TempSalLine_GTT.Next() = 0
        else
            BuildTagShipmentOrder(Buffer_PTT, SalSetup_PT);

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'de:CreateShipmentDDRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure BuildTagShipmentOrder(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
        MultipieceShipmentMustHaveAtleastTwoPackagesErr: Label 'A multiple-piece shipment must have at least two packages.';
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentOrder');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'SequenceNumber', Format(TempSalLine_GTT."Line No."));
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Shipment');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentDetails');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ProductCode', TempSalHeader_GTT."DHL ProductCode");       // "EPN" normles Inlands DHL Paket
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ShipmentDate', GetDate(TempSalHeader_GTT."Shipment Date"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:EKP', SalSetup_PT."DHL Intraship Cis EKP");             // 5000000000
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Attendance');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:partnerID', SalSetup_PT."DHL Intraship Cis Partner ID");     // '01'
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Attendance');
        if TempSalLine_GTT."Reference No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CustomerReference', TempSalLine_GTT."Reference No.");

        if TempSalHeader_GTT."DHL Multipack" then begin
            TempSalLine_GTT.Reset();
            TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
            if TempSalLine_GTT.Count() = 1 then
                Error(MultipieceShipmentMustHaveAtleastTwoPackagesErr);
            TempSalLine_GTT.FindSet();
            repeat
                BuildTagShipmentItem(Buffer_PTT);
            until TempSalLine_GTT.Next() = 0;
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Multipack', 'TRUE');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            // EPN-Mehrpaketsendung kann einzeln ausgeliefert werden
            // wenn nicht Nachnahme vereinbart ist
            if TempSalHeader_GTT."DHL allow partially delivery" and
               (TempSalHeader_GTT."DHL ProductCode" = 'EPN') and
               (TempSalHeader_GTT."Is COD" = false) then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ServiceGroupDHLPaket');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'ParticularDelivery', 'TRUE');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ServiceGroupDHLPaket');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
            end;
        end else
            BuildTagShipmentItem(Buffer_PTT);

        if TempSalHeader_GTT."DHL ProductCode" = 'RPN' then begin   // Regiopaket Österreich
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'accountOwner ', 'TRUE');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ServiceGroupDHLPaket');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');
        end;

        if TempSalHeader_GTT."Is COD" then begin                    // Nachnahme
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Service');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ServiceGroupOther');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'COD');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CODAmount', BETFNShpgAgtLblMgt.DecUsFormat(TempSalHeader_GTT."COD Amount"));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'CODCurrency', TempSalHeader_GTT."COD Currency Code");
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'COD');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ServiceGroupOther');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Service');

            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'BankData');                      // Bankdaten
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:accountOwner', TempSalHeader_GTT."Bank Account Owner");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:accountNumber', DelChr(TempSalHeader_GTT."Bank Account Number", '=', ' '));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:bankCode', DelChr(TempSalHeader_GTT."Bank Code", '=', ' '));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:bankName', TempSalHeader_GTT."Bank Name");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:iban', DelChr(TempSalHeader_GTT."Bank Iban", '=', ' ')); // keine Leerzeichen in IBAN
            if TempSalHeader_GTT."Bank Note" <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:note', TempSalHeader_GTT."Bank Note");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:bic', DelChr(TempSalHeader_GTT."Bank Bic", '=', ' '));
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'BankData');
        end;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentDetails');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Shipper');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Company');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Company');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name1', TempSalHeader_GTT."From Name");
        if TempSalHeader_GTT."From Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name2', TempSalHeader_GTT."From Name 2");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Company');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Company');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Address');
        if TempSalHeader_GTT."From Address 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName',
              TempSalHeader_GTT."From Address" + ' ' + TempSalHeader_GTT."From Address 2")
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."From Address");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."From Street No.");
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Zip');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:germany', TempSalHeader_GTT."From Post Code");
        //ValueNode(Buffer_PTT,'cis:england','');
        //ValueNode(Buffer_PTT,'cis:other','');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Zip');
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
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Company');
        //StartNode(Buffer_PTT,'cis:Person');
        //ValueNode(Buffer_PTT,'cis:firstname','Markus');
        //ValueNode(Buffer_PTT,'cis:lastname' ,'Meier');
        //EndinNode(Buffer_PTT,'cis:Person');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Company');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name1', TempSalHeader_GTT."To Name");
        if TempSalHeader_GTT."To Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:name2', TempSalHeader_GTT."To Name 2");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Company');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Company');

        case TempSalHeader_GTT."DHL Receiver Type" of
            TempSalHeader_GTT."DHL Receiver Type"::Address:
                begin
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Address');
                    if TempSalHeader_GTT."To Address 2" <> '' then
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."To Address" + ' ' +
                          TempSalHeader_GTT."To Address 2")
                    else
                        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetName', TempSalHeader_GTT."To Address");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:streetNumber', TempSalHeader_GTT."To Street No.");
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Zip');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:other', TempSalHeader_GTT."To Post Code");
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Zip');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:city', TempSalHeader_GTT."To City");
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Origin');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:countryISOCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code"));
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Origin');
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Address');
                end;
            TempSalHeader_GTT."DHL Receiver Type"::Packstation:
                begin
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Packstation');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PackstationNumber', TempSalHeader_GTT."DHL Packstation No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PostNumber', TempSalHeader_GTT."DHL Post No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Zip', TempSalHeader_GTT."To Post Code");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'City', TempSalHeader_GTT."To City");
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Packstation');
                end;
            TempSalHeader_GTT."DHL Receiver Type"::"Post Office":
                begin
                    BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'Postfiliale');
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PostfilialNumber', TempSalHeader_GTT."DHL Shop No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PostNumber', TempSalHeader_GTT."DHL Post No.");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'Zip', TempSalHeader_GTT."To Post Code");
                    BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'City', TempSalHeader_GTT."To City");
                    BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Postfiliale');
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
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'Shipment');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentOrder');
    end;

    local procedure BuildTagShipmentItem(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentItem');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'WeightInKG', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Weight"));
        if TempSalLine_GTT."Pack. Length" > 0 then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'LengthInCM', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Length"));
        if TempSalLine_GTT."Pack. Width" > 0 then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'WidthInCM', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Width"));
        if TempSalLine_GTT."Pack. Height" > 0 then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'HeightInCM', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Height"));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'PackageType', 'PK');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentItem');
    end;

    local procedure CreateRequest_GetLabelDD(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://www.w3.org/2003/05/soap-envelope"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:de="http://de.ws.intraship"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Intraship Cis User");         // geschaeftskunden_api
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Intraship Cis Signature");    // Dhl_ep_test1
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:type', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'de:GetLabelDDRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Version');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:majorRelease', '1');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:minorRelease', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            if TempSalLine_GTT."Request - Shipment Number" <> '' then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentNumber');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:shipmentNumber', TempSalLine_GTT."Request - Shipment Number");
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentNumber');
            end;
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'de:GetLabelDDRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_DeleteShipmentDD(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://www.w3.org/2003/05/soap-envelope"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:de="http://de.ws.intraship"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:cis="http://dhl.de/webservice/cisbase"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:user', SalSetup_PT."DHL Intraship Cis User");         // geschaeftskunden_api
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:signature', SalSetup_PT."DHL Intraship Cis Signature");    // Dhl_ep_test1
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:type', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Authentification');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'de:DeleteShipmentDDRequest');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'cis:Version');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:majorRelease', '1');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:minorRelease', '0');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'cis:Version');

        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            if TempSalLine_GTT."Request - Shipment Number" <> '' then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'ShipmentNumber');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'cis:shipmentNumber', TempSalLine_GTT."Request - Shipment Number");
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'ShipmentNumber');
            end;
        until TempSalLine_GTT.Next() = 0;

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'de:DeleteShipmentDDRequest');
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
        SalSetup_PT.TestField("DHL Intraship Archive Response");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."DHL Intraship Archive Response"), FileNamePart_P, '', true);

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
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    if not TempSalHeader_GTT."DHL Multipack" then
                        repeat
                            GetRespValues_CreateShipmentDD(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                        until TempSalLine_GTT.Next() = 0
                    else
                        GetRespValues_CreateShipmentDD(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                end;
            'getLabelDD':                                                              // im XML nach Label suchen
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_GetLabelDD(XmlDocument_L, SalSetup_PT, LabelFileName_L);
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

    local procedure GetRespValues_GetLabelDD(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text)
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Shipment Number" + ''']/following::Labelurl[1]';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            TempSalLine_GTT."Label Url" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 250);
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Intraship Label File Type");
            //  SalMgt_LC.DownloadFile(TempSalLine_GTT."Label Url",TempSalLine_GTT."Label Path");
            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Intraship Label File Type",
                                    SalSetup_PT."Interface Type"::"DHL Intraship", false);
        end else
            Message(NodeNotFoundErr, 'Labelurl');
        TempSalLine_GTT.Modify();
    end;

    local procedure GetRespValues_CreateShipmentDD(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        TempSalLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        XmlNodeList_L: XmlNodeList;
        xPath_L: Text;
        Loop_L: Integer;
        Loop2_L: Integer;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        xPath_L := '//SequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::ShipmentNumber/shipmentNumber';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
            TempSalLine_GTT."Response - Shipment Number" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'shipmentNumber');
            exit(ErrorMsg_P = '');
        end;
        xPath_L := '//SequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::PieceInformation/PieceNumber/licensePlate';
        if TempSalHeader_GTT."DHL Multipack" then begin
            if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then begin
                Loop2_L := 0;
                for Loop_L := XmlNodeList_L.Count() downto 1 do begin
                    XmlNodeList_L.Get(Loop_L, XmlNode_L);
                    Loop2_L += 1;
                    if Loop2_L > 1 then begin
                        TempSalLine_LTT.Copy(TempSalLine_GTT, true);
                        TempSalLine_LTT.Next(Loop2_L);
                        TempSalLine_LTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30);
                        TempSalLine_LTT.Modify();
                    end else
                        TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30);
                end;
            end else begin
                ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'licensePlate');
                exit(ErrorMsg_P = '');
            end;
        end else
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
            else begin
                ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'licensePlate');
                exit(ErrorMsg_P = '');
            end;

        xPath_L := '//SequenceNumber[text()=' + Format(TempSalLine_GTT."Line No.") + ']/following-sibling::Labelurl';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            TempSalLine_GTT."Label Url" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 250);
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."DHL Intraship Label File Type");
            //  SalMgt_LC.DownloadFile(TempSalLine_GTT."Label Url",TempSalLine_GTT."Label Path");

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."DHL Intraship Label File Type",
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

        if SalSetup_PT."DHL Intraship Test Mode" then begin
            SalSetup_PT.TestField("DHL Intraship Test Url");
            SalSetup_PT.TestField("DHL Intraship Developer ID");
            SalSetup_PT.TestField("DHL Intraship Dev. Password");
            SalSetup_PT.TestField("DHL Intraship Test Cis User");
            SalSetup_PT.TestField("DHL Intras. Test Cis Signature");
            SalSetup_PT.TestField("DHL Intraship Test Cis EKP");
            SalSetup_PT.TestField("DHL Intra. Test Cis Partner ID");

            SalSetup_PT."DHL Intraship Application ID" := SalSetup_PT."DHL Intraship Developer ID";
            SalSetup_PT."DHL Intras. Application Token" := SalSetup_PT."DHL Intraship Dev. Password";
            SalSetup_PT."DHL Intraship Url" := SalSetup_PT."DHL Intraship Test Url";
            SalSetup_PT."DHL Intraship Cis User" := SalSetup_PT."DHL Intraship Test Cis User";
            SalSetup_PT."DHL Intraship Cis Signature" := SalSetup_PT."DHL Intras. Test Cis Signature";
            SalSetup_PT."DHL Intraship Cis EKP" := SalSetup_PT."DHL Intraship Test Cis EKP";
            SalSetup_PT."DHL Intraship Cis Partner ID" := SalSetup_PT."DHL Intra. Test Cis Partner ID";
        end;

        SalSetup_PT.TestField("DHL Intraship Archive Request");
        SalSetup_PT.TestField("DHL Intraship Archive Response");
        SalSetup_PT.TestField("DHL Intraship Application ID");
        SalSetup_PT.TestField("DHL Intras. Application Token");
        SalSetup_PT.TestField("DHL Intraship Url");
        SalSetup_PT.TestField("DHL Intraship Cis User");
        SalSetup_PT.TestField("DHL Intraship Cis Signature");
        SalSetup_PT.TestField("DHL Intraship Cis EKP");
        SalSetup_PT.TestField("DHL Intraship Cis Partner ID");

        ShipAgLabelURL_LT.Get(SalSetup_PT."DHL Intraship Url");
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
}

