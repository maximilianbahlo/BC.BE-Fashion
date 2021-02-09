/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232717 "BET FN Shpg Agt Lbl UPS"
{
    Access = Internal;

    // SERVICE-URL´s
    // * /Ship       - Sendung anlegen
    // * /Void       - Sendung löschen
    // * /LBRecovery - Label abrufen (bis zu 30 Tage)

    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "UPS": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                CallWebService('Ship');        // Sendungen angelegen + Paket Etiketten erstellen
            20:
                CallWebService('LBRecovery');  // Etiketten für zuvor angelegte Sendungen abrufen
            30:
                CallWebService('Void');        // Sendungen löschen
            40:
                CallWebService('Track');       // Sendungsverfolgung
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
    procedure SetMode_Ship(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_LBRecovery(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 20;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_Void(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 30;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_Track(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 40;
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
        RequestFileName_L: Text[250];
        ResponseFileName_L: Text;
        HttpMethod_L: Option GET,POST;
        RunNextLine_L: Boolean;
        Mode_L: Text;
        FileNamePart_L: Text;
        URL_L: Text;
        NoResponseErr: Label 'Received no response for %1 %2.', Comment = '%1 %2';
        RequestNotPossibleErr: Label 'The request "%1" for UPS was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, MsgType_P, URL_L);

        TempSalTracking_GTT.Reset();
        if TempSalTracking_GTT.IsEmpty() then
            TempSalTracking_GTT.DeleteAll();

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::UPS);
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat

                GetOwnAuthentication(SalSetup_LT, TempSalHeader_GTT);
                if SalSetup_LT."UPS Test Mode" and (SalSetup_LT."Mail for Test Mode" <> '') then
                    TempSalHeader_GTT."To Email" := SalMgt_LC.CheckMailAddr(SalSetup_LT."Mail for Test Mode");

                if not TempSalHeader_GTT."UPS Multipack" then begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet();
                end;

                RunNextLine_L := true;
                while RunNextLine_L do begin
                    Mode_L := 'Confirm';
                    FileNamePart_L := 'REQUEST_' + MsgType_P + '_' + Mode_L;

                    if TempSalHeader_GTT."Ship. Reference No." <> '' then
                        FileNamePart_L := FileNamePart_L + '_' + TempSalHeader_GTT."Ship. Reference No.";
                    if TempSalLine_GTT."Package No." <> '' then
                        FileNamePart_L := FileNamePart_L + '_' + TempSalLine_GTT."Package No.";

                    BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT, Mode_L);

                    RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                     SalSetup_LT,
                                                                     FileNamePart_L,
                                                                     RequestText_L,
                                                                     GetFileExt(),
                                                                     TempSalHeader_GTT."Interface Type");

                    if SalMgt_LC.SendHttpRequest(URL_L,
                                                           RequestText_L,
                                                           ResponseText_L,
                                                           '',
                                                           '',
                                                           false,
                                                           HttpMethod_L::POST,
                                                           TempHeaderValue_LTT,
                                                           'text/xml; charset=UTF-8', // Content Type
                                                           false,                     // Show Error
                                                           false,
                                                           '') then begin          // Convert CodePage
                        if ResponseText_L.Length() = 0 then
                            Error(NoResponseErr, MsgType_P, Mode_L);
                        ResponseFileName_L := SaveResponseToFile(SalSetup_LT, FileNamePart_L, ResponseText_L, MsgType_P, Mode_L);

                        if MsgType_P <> 'Track' then begin
                            Mode_L := 'Accept';
                            FileNamePart_L := 'REQUEST_' + MsgType_P + '_' + Mode_L;

                            if TempSalHeader_GTT."Ship. Reference No." <> '' then
                                FileNamePart_L := FileNamePart_L + '_' + TempSalHeader_GTT."Ship. Reference No.";
                            if TempSalLine_GTT."Package No." <> '' then
                                FileNamePart_L := FileNamePart_L + '_' + TempSalLine_GTT."Package No.";

                            BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT, Mode_L);

                            RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                             SalSetup_LT,
                                                                             FileNamePart_L,
                                                                             RequestText_L,
                                                                             GetFileExt(),
                                                                             TempSalHeader_GTT."Interface Type");

                            if SalMgt_LC.SendHttpRequest(URL_L,
                                                                   RequestText_L,
                                                                   ResponseText_L,
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   HttpMethod_L::POST,
                                                                   TempHeaderValue_LTT,
                                                                   'text/xml; charset=UTF-8', // Content Type
                                                                   false,                     // Show Error
                                                                   false,
                                                                   '') then begin          // Convert CodePage
                                if ResponseText_L.Length() = 0 then
                                    Error(NoResponseErr, MsgType_P, Mode_L);
                                ResponseFileName_L := SaveResponseToFile(SalSetup_LT, FileNamePart_L, ResponseText_L, MsgType_P, Mode_L);

                            end else
                                Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());   // Accept
                        end;
                    end else
                        Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());       // Confirm

                    RunNextLine_L := not TempSalHeader_GTT."UPS Multipack";
                    if RunNextLine_L then
                        RunNextLine_L := TempSalLine_GTT.Next() > 0;
                end;

            until TempSalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CheckLabelBuffer(MsgType_P: Text)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        MustBeSpecifiedErr: Label 'For message type %1 %2 must be specified.', Comment = '%1 %2';
    begin
        ShippingAgent_LT.Get(TempSalHeader_GTT."Shipping Agent Code");
        ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::UPS);

        case MsgType_P of
            'Ship':
                begin
                    TempSalHeader_GTT.TestField("Shipment Date");

                    TempSalHeader_GTT.TestField("To Name");                         // Adressprüfung
                    TempSalHeader_GTT.TestField("To Address");
                    TempSalHeader_GTT.TestField("To City");
                    //if not CountryRegion_LT.Get(TempSalHeader_GTT."To Country/Region Code") THEN
                    //  Clear(CountryRegion_LT);
                    //if not CountryRegion_LT."UPS no check Post Code" THEN
                    TempSalHeader_GTT.TestField("To Post Code");
                    TempSalHeader_GTT.TestField("To Country/Region Code");

                end;
            'LBRecovery':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Shipment Number", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Shipment Number"));
                end;
            'Void':
                begin
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.SetFilter("Request - Shipment Number", '<>%1', ' ');
                    if TempSalLine_GTT.IsEmpty() then
                        Error(MustBeSpecifiedErr, MsgType_P, TempSalLine_GTT.FieldCaption(TempSalLine_GTT."Request - Shipment Number"));
                end;
        end;
    end;

    local procedure BuildRequestBuffer(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; MsgType_P: Text; var XmlBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; Mode_P: Text)
    var
        UnknownMessageTypeErr: Label 'Unknown Message Type %1 %2.', Comment = '%1 %2';
    begin
        CheckLabelBuffer(MsgType_P);

        XmlBuffer_PTT.Reset();
        XmlBuffer_PTT.DeleteAll();

        case Mode_P of
            'Confirm':
                case MsgType_P of
                    'Ship':
                        CreateRequest_ShipConfirm(XmlBuffer_PTT, SalSetup_PT);
                    'LBRecovery':
                        CreateRequest_LBRecoveryConfirm(XmlBuffer_PTT, SalSetup_PT);
                    'Void':
                        CreateRequest_VoidConfirm(XmlBuffer_PTT, SalSetup_PT);
                    'Track':
                        CreateRequest_Track(XmlBuffer_PTT, SalSetup_PT);
                    else
                        Error(UnknownMessageTypeErr, MsgType_P, Mode_P);
                end;
            'Accept':
                case MsgType_P of
                    'Ship':
                        CreateRequest_ShipAccept(XmlBuffer_PTT, SalSetup_PT);
                    'LBRecovery':
                        CreateRequest_LBRecoveryAccept(XmlBuffer_PTT, SalSetup_PT);
                    'Void':
                        CreateRequest_VoidAccept(XmlBuffer_PTT, SalSetup_PT);
                    else
                        Error(UnknownMessageTypeErr, MsgType_P, Mode_P);
                end;
            else
                Error(UnknownMessageTypeErr, MsgType_P, Mode_P);
        end;
    end;

    local procedure CreateRequest_Track(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v1="http://www.ups.com/XMLSchema/XOLTWS/UPSS/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v2="http://www.ups.com/XMLSchema/XOLTWS/Track/v2.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v11="http://www.ups.com/XMLSchema/XOLTWS/Common/v1.0"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Username', SalSetup_PT."UPS User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Password', SalSetup_PT."UPS Password");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:AccessLicenseNumber', SalSetup_PT."UPS Access License No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v2:TrackRequest');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Request');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:RequestOption', 'activity');  // All Activity (siehe Request Option Matrix)
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Request');

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v2:InquiryNumber', TempSalLine_GTT."Request - Tracking-ID");

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v2:TrackRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_ShipConfirm(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
        RefText_L: Text[250];
        AddrLine_L: array[3] of Text[35];
        AddrTemp_L: Text[35];
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v1="http://www.ups.com/XMLSchema/XOLTWS/UPSS/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v11="http://www.ups.com/XMLSchema/XOLTWS/Ship/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v12="http://www.ups.com/XMLSchema/XOLTWS/Common/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v13="http://www.ups.com/XMLSchema/XOLTWS/IF/v1.0"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Username', SalSetup_PT."UPS User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Password', SalSetup_PT."UPS Password");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:AccessLicenseNumber', SalSetup_PT."UPS Access License No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ShipConfirmRequest');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v12:Request');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v12:RequestOption', 'validate');     // Valid values are validate and nonvalidate
        if TempSalHeader_GTT."UPS Customer Context" <> '' then begin  // to synchronize request/response pairs - it is echoed back by the server
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v12:TransactionReference');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v12:CustomerContext', TempSalHeader_GTT."UPS Customer Context"); // NAV interne Referenznr. z. B. Warenausgansnr. etc.
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v12:TransactionReference');
        end;
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v12:Request');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Shipment');                     // nur einmal je Anfrage
        if GetGoodsDescr(SalSetup_PT) <> '' then                  // max. 35 Zeichen, Beschreibung der Ware - nur für internationale Lieferungen (gilt nicht innerhalb der EU)
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', GetGoodsDescr(SalSetup_PT));

        // ACHTUNG: keine Referenznummern bei Versand innerhalb USA erlaubt, ggf. über Herkunftsland überspringen
        // geht nur auf Shipment oder Paket - nicht beides
        if TempSalHeader_GTT."Ext. Doc. No." <> '' then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ReferenceNumber');
            //ValueNode(Buffer_PTT,'v11:Code','');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Value', TempSalHeader_GTT."Ext. Doc. No.");
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ReferenceNumber');
        end;

        if (TempSalHeader_GTT."UPS Multipack" = false) and
           ((TempSalLine_GTT."Reference No." <> '') or (TempSalLine_GTT."Reference No. 2" <> '')) then begin
            RefText_L := TempSalLine_GTT."Reference No.";
            if TempSalLine_GTT."Reference No. 2" <> '' then
                if RefText_L = '' then
                    RefText_L := TempSalLine_GTT."Reference No. 2"
                else
                    RefText_L := RefText_L + '/' + TempSalLine_GTT."Reference No. 2";
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ReferenceNumber');
            //ValueNode(Buffer_PTT,'v11:Code','');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Value', RefText_L);
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ReferenceNumber');
        end else
            if TempSalHeader_GTT."Ship. Reference No." <> '' then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ReferenceNumber');
                //ValueNode(Buffer_PTT,'v11:Code','');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Value', CopyStr(ConvChar(TempSalHeader_GTT."Ship. Reference No."), 1, 250));
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ReferenceNumber');
            end;

        if TempSalHeader_GTT."UPS Return Shipment" then begin         // Return Service
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ReturnService');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Code', TempSalHeader_GTT."UPS Ret. Ship. Code"); // 9 = UPS Print Return Label (PRL)
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', GetReturnShipDescr(TempSalHeader_GTT."UPS Ret. Ship. Code"));
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ReturnService');
        end;

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Shipper');
        if TempSalHeader_GTT."From Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Name', CopyStr(ConvChar(TempSalHeader_GTT."From Name" + ' ' + TempSalHeader_GTT."From Name 2"), 1, 250))
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Name', CopyStr(ConvChar(TempSalHeader_GTT."From Name"), 1, 250));
        if TempSalHeader_GTT."From Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AttentionName', CopyStr(ConvChar(TempSalHeader_GTT."From Name" + ' ' + TempSalHeader_GTT."From Name 2"), 1, 250))
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AttentionName', CopyStr(ConvChar(TempSalHeader_GTT."From Name"), 1, 250));
        if TempSalHeader_GTT."From Phone" <> '' then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Phone');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Number', TempSalHeader_GTT."From Phone");
            if TempSalHeader_GTT."From Phone Ext." <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Extension', TempSalHeader_GTT."From Phone Ext.");
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Phone');
        end;
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:ShipperNumber', SalSetup_PT."UPS Shipper No."); // Shipper’s six digit account number - UPS Account No.
        if TempSalHeader_GTT."From Fax. No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:FaxNumber', TempSalHeader_GTT."From Fax. No.");
        if TempSalHeader_GTT."From Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:EMailAddress', TempSalHeader_GTT."From Email");
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Address');
        if TempSalHeader_GTT."From Address 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AddressLine', TempSalHeader_GTT."From Address" + ' ' + TempSalHeader_GTT."From Address 2")
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AddressLine', TempSalHeader_GTT."From Address");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:City', TempSalHeader_GTT."From City");
        if TempSalHeader_GTT."From County" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:StateProvinceCode', TempSalHeader_GTT."From County");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:PostalCode', TempSalHeader_GTT."From Post Code");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:CountryCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."From Country/Region Code"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Address');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Shipper');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ShipTo');
        if TempSalHeader_GTT."To Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Name', CopyStr(ConvChar(TempSalHeader_GTT."To Name" + ' ' + TempSalHeader_GTT."To Name 2"), 1, 250))
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Name', CopyStr(ConvChar(TempSalHeader_GTT."To Name"), 1, 250));
        if TempSalHeader_GTT."To Name 2" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AttentionName', CopyStr(ConvChar(TempSalHeader_GTT."To Name" + ' ' + TempSalHeader_GTT."To Name 2"), 1, 250))
        else
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AttentionName', CopyStr(ConvChar(TempSalHeader_GTT."To Name"), 1, 250));
        if TempSalHeader_GTT."To Phone" <> '' then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Phone');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Number', CopyStr(ConvChar(TempSalHeader_GTT."To Phone"), 1, 250));
            if TempSalHeader_GTT."To Phone Ext." <> '' then
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Extension', CopyStr(ConvChar(TempSalHeader_GTT."To Phone Ext."), 1, 250));
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Phone');
        end;
        if TempSalHeader_GTT."To Fax. No." <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:FaxNumber', TempSalHeader_GTT."To Fax. No.");
        if TempSalHeader_GTT."To Email" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:EMailAddress', CopyStr(ConvChar(TempSalHeader_GTT."To Email"), 1, 250));
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Address');

        // max. 3 Adresszeilen sind bei UPS möglich
        Clear(AddrLine_L);
        AddrTemp_L := CopyStr(BETFNShpgAgtLblMgt.XmlEncodeSpecialChars(ConvChar(TempSalHeader_GTT."To Address")), 1, 35);
        if StrLen(AddrTemp_L) > 35 then begin
            AddrLine_L[1] := CopyStr(AddrTemp_L, 1, 35);
            AddrLine_L[2] := CopyStr(AddrTemp_L, 36, 35);
        end else
            AddrLine_L[1] := AddrTemp_L;
        AddrTemp_L := CopyStr(BETFNShpgAgtLblMgt.XmlEncodeSpecialChars(ConvChar(TempSalHeader_GTT."To Address 2")), 1, 35);
        if AddrLine_L[2] = '' then begin
            if StrLen(AddrTemp_L) > 35 then begin
                AddrLine_L[2] := CopyStr(AddrTemp_L, 1, 35);
                AddrLine_L[3] := CopyStr(AddrTemp_L, 36, 35);
            end else
                AddrLine_L[2] := AddrTemp_L;
        end else
            AddrLine_L[3] := CopyStr(AddrTemp_L, 1, 35);

        if AddrLine_L[3] <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AddressLine', AddrLine_L[3]);
        if AddrLine_L[2] <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AddressLine', AddrLine_L[2]);
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AddressLine', AddrLine_L[1]);

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:City', CopyStr(ConvChar(TempSalHeader_GTT."To City"), 1, 250));
        if TempSalHeader_GTT."To County" <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:StateProvinceCode', CopyStr(ConvChar(TempSalHeader_GTT."To County"), 1, 250));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:PostalCode', CopyStr(ConvChar(TempSalHeader_GTT."To Post Code"), 1, 250));
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:CountryCode', BETFNShpgAgtLblMgt.GetCountryIsoCode(TempSalHeader_GTT."To Country/Region Code"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Address');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ShipTo');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:PaymentInformation');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ShipmentCharge');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Type', '01');                                        // 01 = Transportation, 02 = Duties and Taxes
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:BillShipper');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:AccountNumber', SalSetup_PT."UPS Shipper No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:BillShipper');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ShipmentCharge');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:PaymentInformation');

        if SalSetup_PT."UPS negotiated Rates" then begin                              // ausgehandelte Tarife verwenden
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ShipmentRatingOptions');
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'v11:NegotiatedRatesIndicator');
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ShipmentRatingOptions');
        end;

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Service');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Code', TempSalHeader_GTT."UPS Service Code");     // z.B. 11 = UPS Standard
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', GetServiceDescription(TempSalHeader_GTT."UPS Service Code"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Service');

        if (TempSalHeader_GTT."To Email" <> '') or TempSalHeader_GTT."Is COD" then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ShipmentServiceOptions');
            if TempSalHeader_GTT."To Email" <> '' then begin
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Notification');                                 // Quantum View Notification
                                                                                                                                 // 5 - QV In-transit Notification
                                                                                                                                 // 6 - QV Ship Notification
                                                                                                                                 // 7 - QV Exception Notification
                                                                                                                                 // 8 - QV Delivery Notification
                                                                                                                                 // 2 - Return Notification or Label Creation Notification
                                                                                                                                 // 012 - Alternate Delivery Location Notification
                                                                                                                                 // 013 - UAP Shipper Notification
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:NotificationCode', '6');

                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:EMail');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:EMailAddress', TempSalHeader_GTT."To Email");
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:UndeliverableEMailAddress', BETFNShpgAgtLblMgt.CheckMailAddr(SalSetup_PT."Mail for undeliverable Email"));
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:FromName', SalSetup_PT."Mail Notif. from Name");
                //ValueNode(Buffer_PTT,'v11:Memo','');    // bis 150 Zeichen - Mail Body
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Subject', 'Tracking Number');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:EMail');

                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Notification');
            end;

            if TempSalHeader_GTT."Is COD" then begin                                      // Nachnahme
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:COD');
                BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:CODAmount');
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:CurrencyCode', TempSalHeader_GTT."COD Currency Code");
                BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:MonetaryValue', BETFNShpgAgtLblMgt.DecUsFormat(TempSalHeader_GTT."COD Amount"));
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:CODAmount');
                BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:COD');
            end;
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ShipmentServiceOptions');
        end;

        if TempSalHeader_GTT."UPS Multipack" then begin
            TempSalLine_GTT.Reset();
            TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
            TempSalLine_GTT.FindSet();
            repeat
                BuildTagPackage(Buffer_PTT, SalSetup_PT);        // max. 200 Pakete je Lieferung - bei Return Shipments max. 20 Pakete erlaubt
            until TempSalLine_GTT.Next() = 0;
        end else
            BuildTagPackage(Buffer_PTT, SalSetup_PT);

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Shipment');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:LabelSpecification');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:LabelImageFormat');
        if SalSetup_PT."UPS Label File Type" = SalSetup_PT."UPS Label File Type"::ZPL then begin
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Code', 'ZPL');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', 'ZPL');
        end else begin
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Code', 'GIF');    // GIF, ZPL, EPL, SPL   - UPS kann kein PDF
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', 'GIF');
        end;
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:LabelImageFormat');
        if SalSetup_PT."UPS Label File Type" = SalSetup_PT."UPS Label File Type"::ZPL then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:LabelStockSize');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Height', '8');           // 6 oder 8 erlaubt
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Width', '4');           // nur 4 erlabut
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:LabelStockSize');
        end;
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:LabelSpecification');

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ShipConfirmRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure BuildTagPackage(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Package');
        if TempSalLine_GTT."UPS Package Descr." <> '' then   // Paketbeschreibung max. 35 Zeichen, Required for shipment with return service.
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', TempSalLine_GTT."UPS Package Descr.");

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Packaging');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Code', TempSalLine_GTT."UPS Packaging Code");
        if GetPackagingDescr(TempSalLine_GTT."UPS Packaging Code") <> '' then
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', GetPackagingDescr(TempSalLine_GTT."UPS Packaging Code"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Packaging');

        if (TempSalLine_GTT."Pack. Length" > 0) and
           (TempSalLine_GTT."Pack. Width" > 0) and
           (TempSalLine_GTT."Pack. Height" > 0) then begin
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:Dimensions');
            BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:UnitOfMeasurement');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Code', TempSalLine_GTT."Pack. Dim.  UoM");
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', GetDimUomDescr(TempSalLine_GTT."Pack. Dim.  UoM"));
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:UnitOfMeasurement');
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Length', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Length"));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Width', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Width"));
            BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Height', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Height"));
            BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Dimensions');
        end;

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:PackageWeight');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:UnitOfMeasurement');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Code', TempSalLine_GTT."Weight UoM");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Description', GetWeightUomDescr(TempSalLine_GTT."Weight UoM"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:UnitOfMeasurement');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:Weight', BETFNShpgAgtLblMgt.DecUsFormat(TempSalLine_GTT."Pack. Weight"));
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:PackageWeight');

        if TempSalLine_GTT."UPS Large Package Indicator" then
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'v11:LargePackageIndicator');        // Presence of the indicator mentions that the package is Large Package

        if TempSalLine_GTT."UPS Add. Handling Indicator" then
            BETFNShpgAgtLblMgt.EmptyNode(Buffer_PTT, 'v11:AdditionalHandlingIndicator');  // Additional Handling Required. The presence indicates additional handling is required, the absence indicates no additional handling is required.

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:Package');
    end;

    local procedure CreateRequest_ShipAccept(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
        Digest_L, DigestText_L : Text[250];
        InStream_L: InStream;
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v1="http://www.ups.com/XMLSchema/XOLTWS/UPSS/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v11="http://www.ups.com/XMLSchema/XOLTWS/Ship/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:v12="http://www.ups.com/XMLSchema/XOLTWS/Common/v1.0"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Username', SalSetup_PT."UPS User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Password', SalSetup_PT."UPS Password");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:AccessLicenseNumber', SalSetup_PT."UPS Access License No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v11:ShipAcceptRequest');

        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v12:Request');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v12:RequestOption', 'validate');  // Valid values are validate and nonvalidate
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v12:Request');

        TempSalHeader_GTT.CalcFields("UPS Shipment Digest");
        TempSalHeader_GTT."UPS Shipment Digest".CreateInStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(DigestText_L);
            Digest_L := Digest_L + DigestText_L;
        end;

        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v11:ShipmentDigest', Digest_L);

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v11:ShipAcceptRequest');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_LBRecoveryConfirm(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:auth="http://www.ups.com/schema/xpci/1.0/auth"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:envr="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsd="http://www.w3.org/2001/XMLSchema"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:upss="http://www.ups.com/XMLSchema/XOLTWS/UPSS/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:common="http://www.ups.com/XMLSchema/XOLTWS/Common/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsi="http://www.w3.org/2001/XMLSchemainstance"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Username', SalSetup_PT."UPS User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Password', SalSetup_PT."UPS Password");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:AccessLicenseNumber', SalSetup_PT."UPS Access License No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');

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

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_LBRecoveryAccept(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:auth="http://www.ups.com/schema/xpci/1.0/auth"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:envr="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsd="http://www.w3.org/2001/XMLSchema"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:upss="http://www.ups.com/XMLSchema/XOLTWS/UPSS/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:common="http://www.ups.com/XMLSchema/XOLTWS/Common/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsi="http://www.w3.org/2001/XMLSchemainstance"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Username', SalSetup_PT."UPS User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Password', SalSetup_PT."UPS Password");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:AccessLicenseNumber', SalSetup_PT."UPS Access License No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');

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

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_VoidConfirm(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:auth="http://www.ups.com/schema/xpci/1.0/auth"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:envr="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsd="http://www.w3.org/2001/XMLSchema"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:upss="http://www.ups.com/XMLSchema/XOLTWS/UPSS/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:common="http://www.ups.com/XMLSchema/XOLTWS/Common/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsi="http://www.w3.org/2001/XMLSchemainstance"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Username', SalSetup_PT."UPS User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Password', SalSetup_PT."UPS Password");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:AccessLicenseNumber', SalSetup_PT."UPS Access License No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');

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

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_VoidAccept(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        BETFNShpgAgtLblMgt: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Envelope');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:auth="http://www.ups.com/schema/xpci/1.0/auth"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:envr="http://schemas.xmlsoap.org/soap/envelope/"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsd="http://www.w3.org/2001/XMLSchema"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:upss="http://www.ups.com/XMLSchema/XOLTWS/UPSS/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:common="http://www.ups.com/XMLSchema/XOLTWS/Common/v1.0"');
        BETFNShpgAgtLblMgt.SetAttrib(Buffer_PTT, 'xmlns:xsi="http://www.w3.org/2001/XMLSchemainstance"');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Username', SalSetup_PT."UPS User ID");
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:Password', SalSetup_PT."UPS Password");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UsernameToken');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.ValueNode(Buffer_PTT, 'v1:AccessLicenseNumber', SalSetup_PT."UPS Access License No.");
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:ServiceAccessToken');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'v1:UPSSecurity');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Header');
        BETFNShpgAgtLblMgt.StartNode(Buffer_PTT, 'soapenv:Body');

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

        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Body');
        BETFNShpgAgtLblMgt.EndNode(Buffer_PTT, 'soapenv:Envelope');
    end;

    local procedure SaveResponseToFile(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FileNamePart_P: Text; ResponseText_P: BigText; MsgType_P: Text; Mode_P: Text) FileName_R: Text
    var
        FileMgt_LC: Codeunit "File Management";
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlDocument_L: XmlDocument;
        TempFileName_L: Text;
        ErrorMsg_L: Text;
        Window_L: Dialog;
        File_L: File;
        OutStream_L: OutStream;
        LabelFileName_L: Text;
        InStream_L: InStream;
        DoArchive_L: Boolean;
        PrintLabelLbl: Label 'Print label %1\', Comment = '%1';
    begin
        FileName_R := '';
        SalSetup_PT.TestField("UPS Archive Response");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."UPS Archive Response"), FileNamePart_P, '', true);

        case MsgType_P of
            'Ship', 'LBRecovery', 'Track':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt();
        TempFileName_L := TemporaryPath() + FileMgt_LC.GetFileName(FileName_R);
        File_L.WriteMode(true);
        File_L.TextMode(true);
        File_L.Create(TempFileName_L, TextEncoding::UTF8);
        File_L.CreateOutStream(OutStream_L);

        SalMgt_LC.DelFromBigText('ship:', ResponseText_P);
        SalMgt_LC.DelFromBigText('err:', ResponseText_P);
        SalMgt_LC.DelFromBigText('trk:', ResponseText_P);
        //SalMgt_LC.DelFromBigText('xmlns:ship="http://www.ups.com/XMLSchema/XOLTWS/Ship/v1.0"',ResponseText_P);
        //SalMgt_LC.DelFromBigText('ns1:' ,ResponseText_P);
        //SalMgt_LC.DelFromBigText('ns4:' ,ResponseText_P);
        ResponseText_P.Write(OutStream_L);

        case MsgType_P of
            'Ship':                                                        // im XML nach Sendungsverfolungsnr. und Label suchen
                begin
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);
                    GetRespValues_Ship(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L, Mode_P);
                end;
            'LBRecovery':                                                  // im XML nach Label suchen
                begin
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_LBRecovery(XmlDocument_L, SalSetup_PT, LabelFileName_L);
                    until TempSalLine_GTT.Next() = 0;
                end;
            'Track':
                begin
                    File_L.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_Track(XmlDocument_L, ErrorMsg_L);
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

    local procedure GetRespValues_Ship(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text; Mode_P: Text): Boolean
    var
        TempSalLine_LTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L, XmlNode2_L : XmlNode;
        XmlNodeList_L: XmlNodeList;
        Base64_L: BigText;
        OutStream_L: OutStream;
        xPath_L: Text;
        xPath2_L: Text;
        Loop_L: Integer;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        if Mode_P = 'Confirm' then begin
            xPath_L := '//ShipmentDigest';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
                TempSalHeader_GTT."UPS Shipment Digest".CreateOutStream(OutStream_L);
                OutStream_L.WriteText(XmlNode_L.AsXmlText().Value());
                TempSalHeader_GTT.Modify();
            end else begin
                ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'ShipmentDigest');
                xPath_L := '//Description';
                if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                    ErrorMsg_P := XmlNode_L.AsXmlText().Value();
            end;
            exit(ErrorMsg_P = '');
        end;

        if Mode_P = 'Accept' then begin
            if TempSalHeader_GTT."UPS Multipack" then begin
                TempSalLine_GTT.Reset();
                TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                TempSalLine_GTT.FindSet();
            end;

            xPath_L := '//ShipmentIdentificationNumber';
            if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                TempSalLine_GTT."Response - Shipment Number" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
            else
                Error(NodeNotFoundErr, 'ShipmentIdentificationNumber');

            xPath_L := '//TrackingNumber';
            if TempSalHeader_GTT."UPS Multipack" then begin
                if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then
                    for Loop_L := 1 to XmlNodeList_L.Count() do begin
                        XmlNodeList_L.Get(Loop_L, XmlNode_L);
                        if Loop_L > 1 then begin
                            TempSalLine_LTT.Copy(TempSalLine_GTT, true);
                            TempSalLine_LTT.Next(Loop_L - 1);
                            TempSalLine_LTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30);
                            TempSalLine_LTT."Response - Shipment Number" := TempSalLine_GTT."Response - Shipment Number";
                            TempSalLine_LTT.Modify();
                        end else
                            TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30);
                    end
                else
                    Message(NodeNotFoundErr, 'TrackingNumber');
            end else

                if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then
                    TempSalLine_GTT."Response - Tracking-ID" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 30)
                else
                    Message(NodeNotFoundErr, 'TrackingNumber');

            xPath_L := '//GraphicImage';
            if TempSalHeader_GTT."UPS Multipack" then begin
                if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then
                    for Loop_L := 1 to XmlNodeList_L.Count() do begin
                        XmlNodeList_L.Get(Loop_L, XmlNode_L);
                        if Loop_L > 1 then begin
                            TempSalLine_LTT.Copy(TempSalLine_GTT, true);
                            TempSalLine_LTT.Next(Loop_L - 1);
                            if TempSalLine_LTT."Response - Tracking-ID" <> '' then
                                TempSalLine_LTT."Label Path" :=
                                  LabelFileName_P + Format(TempSalLine_LTT."Line No.") + '_' + TempSalLine_LTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."UPS Label File Type")
                            else
                                TempSalLine_LTT."Label Path" := LabelFileName_P + Format(TempSalLine_LTT."Line No.") + '.' + Format(SalSetup_PT."UPS Label File Type");
                            TempSalLine_LTT.Modify();

                            Clear(Base64_L);
                            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
                            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_LTT."Label Path", SalSetup_PT."UPS Label File Type" = SalSetup_PT."UPS Label File Type"::GIF);

                            if TempSalHeader_GTT."Print Label" then begin
                                if SalSetup_PT."UPS Label File Type" = SalSetup_PT."UPS Label File Type"::ZPL then
                                    Sleep(2000);   // der Zebradrucker kommt sonst durcheinander
                                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_LTT."Label Path",
                                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                                    SalSetup_PT."UPS Label File Type", SalSetup_PT."Interface Type"::UPS, false);
                            end;
                        end else begin
                            TempSalLine_GTT."Label Path" :=
                              LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '_' + TempSalLine_LTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."UPS Label File Type");

                            Clear(Base64_L);
                            Base64_L.AddText(XmlNode_L.AsXmlText().Value());
                            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", SalSetup_PT."UPS Label File Type" = SalSetup_PT."UPS Label File Type"::GIF);

                            if TempSalHeader_GTT."Print Label" then
                                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                                    SalSetup_PT."UPS Label File Type", SalSetup_PT."Interface Type"::UPS, false);

                            xPath2_L := '//NegotiatedRateCharges/TotalCharge/MonetaryValue'; // ausgehandelte Gesamt-Kosten speichern (bei Mehrpaket alle Kosten auf das erste Paket speichern)
                            if XmlDocument_P.SelectSingleNode(xPath2_L, XmlNode2_L) then
                                if not Evaluate(TempSalLine_GTT."Total Charge", SalMgt_LC.StrConvUs2Dec(XmlNode2_L.AsXmlText().Value())) then
                                    TempSalLine_GTT."Total Charge" := 0;

                            if TempSalLine_GTT."Total Charge" = 0 then begin
                                xPath2_L := '//ShipmentCharges/TotalCharges/MonetaryValue';     // normale Gesamt-Kosten speichern (bei Mehrpaket alle Kosten auf das erste Paket speichern)
                                if XmlDocument_P.SelectSingleNode(xPath2_L, XmlNode2_L) then
                                    if not Evaluate(TempSalLine_GTT."Total Charge", SalMgt_LC.StrConvUs2Dec(XmlNode2_L.AsXmlText().Value())) then
                                        TempSalLine_GTT."Total Charge" := 0;
                            end;
                        end;
                    end
                else
                    Message(NodeNotFoundErr, 'GraphicImage');
            end else
                if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
                    if TempSalLine_GTT."Response - Tracking-ID" <> '' then
                        TempSalLine_GTT."Label Path" :=
                          LabelFileName_P + '_' + TempSalLine_GTT."Response - Tracking-ID" + '.' + Format(SalSetup_PT."UPS Label File Type")
                    else
                        TempSalLine_GTT."Label Path" := LabelFileName_P + '.' + Format(SalSetup_PT."UPS Label File Type");

                    Clear(Base64_L);
                    Base64_L.AddText(XmlNode_L.AsXmlText().Value());
                    SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", SalSetup_PT."UPS Label File Type" = SalSetup_PT."UPS Label File Type"::GIF);

                    if TempSalHeader_GTT."Print Label" then
                        SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                            SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                            SalSetup_PT."UPS Label File Type", SalSetup_PT."Interface Type"::UPS, false);

                    xPath2_L := '//NegotiatedRateCharges/TotalCharge/MonetaryValue'; // ausgehandelte Gesamt-Kosten speichern (bei Mehrpaket alle Kosten auf das erste Paket speichern)
                    if XmlDocument_P.SelectSingleNode(xPath2_L, XmlNode2_L) then
                        if not Evaluate(TempSalLine_GTT."Total Charge", SalMgt_LC.StrConvUs2Dec(XmlNode2_L.AsXmlText().Value())) then
                            TempSalLine_GTT."Total Charge" := 0;

                    if TempSalLine_GTT."Total Charge" = 0 then begin
                        xPath2_L := '//ShipmentCharges/TotalCharges/MonetaryValue';    // normale Gesamt-Kosten speichern
                        if XmlDocument_P.SelectSingleNode(xPath2_L, XmlNode2_L) then
                            if not Evaluate(TempSalLine_GTT."Total Charge", SalMgt_LC.StrConvUs2Dec(XmlNode2_L.AsXmlText().Value())) then
                                TempSalLine_GTT."Total Charge" := 0;
                    end;
                end else
                    Error(NodeNotFoundErr, 'GraphicImage');
            TempSalLine_GTT.Modify();
            exit(true);
        end;
    end;

    local procedure GetRespValues_LBRecovery(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text)
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        //TODO beterna KWE 12.07.19 - Download muss neu implementiert werden

        xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Shipment Number" + ''']/following::Labelurl[1]';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            TempSalLine_GTT."Label Url" := CopyStr(XmlNode_L.AsXmlText().Value(), 1, 250);
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."UPS Label File Type");
            //  SalMgt_LC.DownloadFile(TempSalLine_GTT."Label Url",TempSalLine_GTT."Label Path");
            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."UPS Label File Type", SalSetup_PT."Interface Type"::UPS, false);
        end else
            Message(NodeNotFoundErr, 'Labelurl');
        TempSalLine_GTT.Modify();
    end;

    local procedure GetRespValues_Track(var XmlDocument_P: XmlDocument; var ErrorMsg_P: Text): Boolean
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L, XmlNode2_L : XmlNode;
        XmlNodeList_L: XmlNodeList;
        Loop_L: Integer;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        TempSalLine_GTT."Response - Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
        TempSalLine_GTT."Response - Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

        xPath_L := '//Package/TrackingNumber[text()=''' + TempSalLine_GTT."Request - Tracking-ID" + ''']/following-sibling::Activity';
        if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then begin
            if XmlNodeList_L.Count() > 0 then
                for Loop_L := 1 to XmlNodeList_L.Count() do begin
                    XmlNodeList_L.Get(Loop_L, XmlNode_L);

                    TempSalTracking_GTT.Init();
                    TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                    TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                    TempSalTracking_GTT."Tracking Line No." := XmlNodeList_L.Count() - Loop_L + 1;
                    TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                    TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                    xPath_L := 'ActivityLocation/Address/City';
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                    xPath_L := 'ActivityLocation/Address/CountryCode';
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                    xPath_L := 'Status/Type';     // I=In Transit; D=Delivered; X=Exception; P=Pickup; M=Manifest Pickup
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        TempSalTracking_GTT."Event Code" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 20);

                    xPath_L := 'Status/Description';
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                    xPath_L := 'Date';
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        if not Evaluate(TempSalTracking_GTT."Tracking Date",
                                        CopyStr(XmlNode2_L.AsXmlText().Value(), 7, 2) + '.' +
                                        CopyStr(XmlNode2_L.AsXmlText().Value(), 5, 2) + '.' +
                                        CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 4)) then
                            TempSalTracking_GTT."Tracking Date" := 0D;

                    xPath_L := 'Time';
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        if not Evaluate(TempSalTracking_GTT."Tracking Time",
                                        CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 2) + ':' +
                                        CopyStr(XmlNode2_L.AsXmlText().Value(), 3, 2)) then
                            TempSalTracking_GTT."Tracking Time" := 0T;

                    xPath_L := 'ActivityLocation/SignedForByName';
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        TempSalTracking_GTT."Tracking Recipient" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 50);

                    xPath_L := 'ActivityLocation/Description';
                    if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                        TempSalTracking_GTT."Tracking Recipient Descr." := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                    TempSalTracking_GTT.Insert();

                end
            else begin
                // nach alternativer Trackingnummer suchen
                xPath_L := '//Package/AlternateTrackingInfo/Value[text()=''' + TempSalLine_GTT."Request - Tracking-ID" +
                           ''']/ancestor::AlternateTrackingInfo/ancestor::Package/child::Activity';
                if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then begin
                    if XmlNodeList_L.Count() > 0 then
                        for Loop_L := 1 to XmlNodeList_L.Count() do begin
                            XmlNodeList_L.Get(Loop_L, XmlNode_L);

                            TempSalTracking_GTT.Init();
                            TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                            TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                            TempSalTracking_GTT."Tracking Line No." := XmlNodeList_L.Count() - Loop_L + 1;
                            TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                            TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                            xPath_L := 'ActivityLocation/City';
                            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                            xPath_L := 'ActivityLocation/CountryCode';
                            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                            //xPath_L := 'Status/Type';     // I=In Transit; D=Delivered; X=Exception; P=Pickup; M=Manifest Pickup
                            //IF SalMgt_LC.FindNode(Node_L,xPath_L,DetailNode_L) THEN
                            //  TempSalTracking_GTT.ICE := DetailNode_L.InnerText;

                            xPath_L := 'Description';
                            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                            xPath_L := 'Date';
                            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                if not Evaluate(TempSalTracking_GTT."Tracking Date",
                                                CopyStr(XmlNode2_L.AsXmlText().Value(), 7, 2) + '.' +
                                                CopyStr(XmlNode2_L.AsXmlText().Value(), 5, 2) + '.' +
                                                CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 4)) then
                                    TempSalTracking_GTT."Tracking Date" := 0D;

                            xPath_L := 'Time';
                            if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                if not Evaluate(TempSalTracking_GTT."Tracking Time",
                                                CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 2) + ':' +
                                                CopyStr(XmlNode2_L.AsXmlText().Value(), 3, 2)) then
                                    TempSalTracking_GTT."Tracking Time" := 0T;

                            //TempSalTracking_GTT."Tracking Recipient" := DetailNode_L.InnerText;
                            //TempSalTracking_GTT."Tracking Recipient Descr." := DetailNode_L.InnerText;
                            TempSalTracking_GTT.Insert();
                        end
                    else begin
                        // nach Fracht suchen
                        xPath_L := '//Shipment/Activity';
                        if XmlDocument_P.SelectNodes(xPath_L, XmlNodeList_L) then
                            for Loop_L := 1 to XmlNodeList_L.Count() do begin
                                XmlNodeList_L.Get(Loop_L, XmlNode_L);

                                TempSalTracking_GTT.Init();
                                TempSalTracking_GTT."Entry No." := TempSalLine_GTT."Entry No.";
                                TempSalTracking_GTT."Label Line No." := TempSalLine_GTT."Line No.";
                                TempSalTracking_GTT."Tracking Line No." := XmlNodeList_L.Count() - Loop_L + 1;
                                TempSalTracking_GTT."Tracking-ID" := TempSalLine_GTT."Request - Tracking-ID";
                                TempSalTracking_GTT."Shipment Number" := TempSalLine_GTT."Request - Shipment Number";

                                xPath_L := 'ActivityLocation/City';
                                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                    TempSalTracking_GTT."Tracking City" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 100);

                                xPath_L := 'ActivityLocation/CountryCode';
                                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                    TempSalTracking_GTT."Tracking Country" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 30);

                                //xPath_L := 'Status/Type';     // I=In Transit; D=Delivered; X=Exception; P=Pickup; M=Manifest Pickup
                                //IF SalMgt_LC.FindNode(Node_L,xPath_L,DetailNode_L) THEN
                                //  TempSalTracking_GTT.ICE := DetailNode_L.InnerText;

                                xPath_L := 'Description';
                                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                    TempSalTracking_GTT."Tracking Status" := CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 250);

                                xPath_L := 'Date';
                                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                    if not Evaluate(TempSalTracking_GTT."Tracking Date",
                                                    CopyStr(XmlNode2_L.AsXmlText().Value(), 7, 2) + '.' +
                                                    CopyStr(XmlNode2_L.AsXmlText().Value(), 5, 2) + '.' +
                                                    CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 4)) then
                                        TempSalTracking_GTT."Tracking Date" := 0D;

                                xPath_L := 'Time';
                                if XmlNode_L.SelectSingleNode(xPath_L, XmlNode2_L) then
                                    if not Evaluate(TempSalTracking_GTT."Tracking Time",
                                                    CopyStr(XmlNode2_L.AsXmlText().Value(), 1, 2) + ':' +
                                                    CopyStr(XmlNode2_L.AsXmlText().Value(), 3, 2)) then
                                        TempSalTracking_GTT."Tracking Time" := 0T;

                                //TempSalTracking_GTT."Tracking Recipient" := DetailNode_L.InnerText;
                                //TempSalTracking_GTT."Tracking Recipient Descr." := DetailNode_L.InnerText;
                                TempSalTracking_GTT.Insert();
                            end
                        else begin
                            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'Shipment/Activity');
                            exit(ErrorMsg_P = '');
                        end;
                    end;
                end else begin
                    ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'Package/AlternateTrackingInfo/Value');
                    exit(ErrorMsg_P = '');
                end;
            end;
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'Package/Activity');
            exit(ErrorMsg_P = '');
        end;

        TempSalLine_GTT.Modify();
    end;

    [Scope('OnPrem')]
    procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; MsgType_P: Text; var URL_P: Text)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if SalSetup_PT."UPS Test Mode" then begin
            SalSetup_PT.TestField(SalSetup_PT."UPS Test Url");
            SalSetup_PT.TestField(SalSetup_PT."UPS Test Access License No.");
            SalSetup_PT.TestField(SalSetup_PT."UPS Test User ID");
            SalSetup_PT.TestField(SalSetup_PT."UPS Test Password");
            SalSetup_PT.TestField(SalSetup_PT."UPS Test Shipper No.");

            SalSetup_PT."UPS Url" := SalSetup_PT."UPS Test Url";
            SalSetup_PT."UPS Access License No." := SalSetup_PT."UPS Test Access License No.";
            SalSetup_PT."UPS User ID" := SalSetup_PT."UPS Test User ID";
            SalSetup_PT."UPS Password" := SalSetup_PT."UPS Test Password";
            SalSetup_PT."UPS Shipper No." := SalSetup_PT."UPS Test Shipper No.";

        end;

        SalSetup_PT.TestField(SalSetup_PT."UPS Archive Request");
        SalSetup_PT.TestField(SalSetup_PT."UPS Archive Response");
        SalSetup_PT.TestField(SalSetup_PT."UPS Url");
        SalSetup_PT.TestField(SalSetup_PT."UPS User ID");
        SalSetup_PT.TestField(SalSetup_PT."UPS Password");
        SalSetup_PT.TestField(SalSetup_PT."UPS Access License No.");
        SalSetup_PT.TestField(SalSetup_PT."UPS Shipper No.");

        if MsgType_P <> '' then begin
            ShipAgLabelURL_LT.Get(SalSetup_PT."UPS Url");
            URL_P := ShipAgLabelURL_LT.URL;
            if URL_P[StrLen(URL_P)] <> '/' then
                URL_P := URL_P + '/';
            URL_P := URL_P + MsgType_P;
        end;

    end;

    local procedure GetOwnAuthentication(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary)
    var
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        ShipAgentOwnAuth_LT: Record "BET FN Shipping Agt Own Authn";
        UseDefaultAuth_L: Boolean;
    begin

        UseDefaultAuth_L := TempSalHeader_GTT."Own Auth. Type" = TempSalHeader_GTT."Own Auth. Type"::" ";

        if not UseDefaultAuth_L then
            UseDefaultAuth_L := SalHeader_PTT."Own Auth. Code" = '';

        if not UseDefaultAuth_L then
            case TempSalHeader_GTT."Own Auth. Type" of
                TempSalHeader_GTT."Own Auth. Type"::Location:
                    if ShipAgentOwnAuth_LT.Get(ShipAgentOwnAuth_LT."Interface Type"::UPS,
                                               TempSalHeader_GTT."Own Auth. Type",
                                               SalHeader_PTT."Own Auth. Code") then begin

                        if SalSetup_PT."UPS Test Mode" then begin
                            ShipAgentOwnAuth_LT.TestField("UPS Test Access License No.");
                            ShipAgentOwnAuth_LT.TestField("UPS Test User ID");
                            ShipAgentOwnAuth_LT.TestField("UPS Test Password");
                            ShipAgentOwnAuth_LT.TestField("UPS Test Shipper No.");
                            SalSetup_PT."UPS Access License No." := ShipAgentOwnAuth_LT."UPS Test Access License No.";
                            SalSetup_PT."UPS User ID" := ShipAgentOwnAuth_LT."UPS Test User ID";
                            SalSetup_PT."UPS Password" := ShipAgentOwnAuth_LT."UPS Test Password";
                            SalSetup_PT."UPS Shipper No." := ShipAgentOwnAuth_LT."UPS Test Shipper No.";
                            SalSetup_PT."UPS negotiated Rates" := ShipAgentOwnAuth_LT."UPS negotiated Rates";
                        end else begin
                            ShipAgentOwnAuth_LT.TestField("UPS Access License No.");
                            ShipAgentOwnAuth_LT.TestField("UPS User ID");
                            ShipAgentOwnAuth_LT.TestField("UPS Password");
                            ShipAgentOwnAuth_LT.TestField("UPS Shipper No.");
                            SalSetup_PT."UPS Access License No." := ShipAgentOwnAuth_LT."UPS Access License No.";
                            SalSetup_PT."UPS User ID" := ShipAgentOwnAuth_LT."UPS User ID";
                            SalSetup_PT."UPS Password" := ShipAgentOwnAuth_LT."UPS Password";
                            SalSetup_PT."UPS Shipper No." := ShipAgentOwnAuth_LT."UPS Shipper No.";
                            SalSetup_PT."UPS negotiated Rates" := ShipAgentOwnAuth_LT."UPS negotiated Rates";
                        end;
                    end else
                        UseDefaultAuth_L := true;
                else
                    UseDefaultAuth_L := true;
            end;

        if UseDefaultAuth_L then begin
            SalSetup_LT.Get();
            if SalSetup_PT."UPS Test Mode" then begin
                SalSetup_LT.TestField("UPS Test Access License No.");
                SalSetup_LT.TestField("UPS Test User ID");
                SalSetup_LT.TestField("UPS Test Password");
                SalSetup_LT.TestField("UPS Test Shipper No.");
                SalSetup_PT."UPS Access License No." := SalSetup_LT."UPS Test Access License No.";
                SalSetup_PT."UPS User ID" := SalSetup_LT."UPS Test User ID";
                SalSetup_PT."UPS Password" := SalSetup_LT."UPS Test Password";
                SalSetup_PT."UPS Shipper No." := SalSetup_LT."UPS Test Shipper No.";
            end;
        end;

        SalSetup_PT.TestField("UPS User ID");
        SalSetup_PT.TestField("UPS Password");
        SalSetup_PT.TestField("UPS Access License No.");
        SalSetup_PT.TestField("UPS Shipper No.");
    end;

    local procedure GetGoodsDescr(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"): Text[35]
    begin
        if TempSalHeader_GTT."UPS Goods Description" <> '' then
            exit(TempSalHeader_GTT."UPS Goods Description");
        if SalSetup_PT."Goods Description" <> '' then
            exit(SalSetup_PT."Goods Description");
    end;

    local procedure GetServiceDescription(ServiceCode_P: Code[2]): Text[35]
    begin
        case ServiceCode_P of
            '01':
                exit('Next Day Air');
            '02':
                exit('2nd Day Air');
            '03':
                exit('Ground');
            '07':
                exit('Express');
            '08':
                exit('Expedited');
            '11':
                exit('UPS Standard');
            '12':
                exit('3 Day Select');
            '13':
                exit('Next Day Air Saver');
            '14':
                exit('UPS Next Day Air Early');
            '54':
                exit('Express Plus');
            '59':
                exit('2nd Day Air A.M.');
            '65':
                exit('UPS Saver');
            'M2':
                exit('First Class Mail');
            'M3':
                exit('Priority Mail');
            'M4':
                exit('Expedited MaiI Innovations');
            'M5':
                exit('Priority Mail Innovations');
            'M6':
                exit('Economy Mail Innovations');
            '70':
                exit('UPS Access Point Economy');
            '82':
                exit('UPS Today() Standard');
            '83':
                exit('UPS Today() Dedicated Courier');
            '84':
                exit('UPS Today() Intercity');
            '85':
                exit('UPS Today() Express');
            '86':
                exit('UPS Today() Express Saver');
            '96':
                exit('UPS Worldwide Express Freight');
        end;
    end;

    local procedure GetPackagingDescr(PackagingCode_P: Text[2]): Text[35]
    begin
        case PackagingCode_P of
            '01':
                exit('UPS Letter');
            '02':
                exit('Customer Supplied Package');
            '03':
                exit('Tube');
            '04':
                exit('PAK');
            '21':
                exit('UPS Express Box');
            '24':
                exit('UPS 25KG Box');
            '25':
                exit('UPS 10KG Box');
            '30':
                exit('Pallet');
            '2a':
                exit('Small Express Box');
            '2b':
                exit('Medium Express Box');
            '2c':
                exit('Large Express Box');
            '56':
                exit('Flats');
            '57':
                exit('Parcels');
            '58':
                exit('BPM');
            '59':
                exit('First Class');
            '60':
                exit('Priority');
            '61':
                exit('Machinables');
            '62':
                exit('Irregulars');
            '63':
                exit('Parcel Post');
            '64':
                exit('BPM Parcel');
            '65':
                exit('Media Mail');
            '66':
                exit('BPM Flat');
            '67':
                exit('Standard Flat');
        end;
    end;

    local procedure GetWeightUomDescr(WeightUomCode_P: Text[3]): Text[35]
    begin
        case WeightUomCode_P of
            'LBS':
                exit('Pounds');
            'KGS':
                exit('Kilograms');
            'OZS':
                exit('Ounces');
        end;
    end;

    local procedure GetDimUomDescr(DimUomCode_P: Text[2]): Text[35]
    begin
        case DimUomCode_P of
            'IN':
                exit('Inches');
            'CM':
                exit('Centimeters');
            '00':
                exit('Metric Units Of Measurement');
            '01':
                exit('English Units of Measurement');
        end;
    end;

    local procedure GetReturnShipDescr(RetShipCode_P: Text[2]): Text[250]
    begin
        case RetShipCode_P of
            '2':
                exit('UPS Print and Mail (PNM)');
            '3':
                exit('UPS Return Service 1-Attempt (RS1)');
            '5':
                exit('UPS Return Service 3-Attempt (RS3)');
            '8':
                exit('UPS Electronic Return Label (ERL)');
            '9':
                exit('UPS Print Return Label (PRL)');
            '10':
                exit('UPS Exchange Print Return Label');
            '11':
                exit('UPS Pack & Collect Service 1-Attempt Box 1');
            '12':
                exit('UPS Pack & Collect Service 1-Attempt Box 2');
            '13':
                exit('UPS Pack & Collect Service 1-Attempt Box 3');
            '14':
                exit('UPS Pack & Collect Service 1-Attempt Box 4');
            '15':
                exit('UPS Pack & Collect Service 1-Attempt Box 5');
            '16':
                exit('UPS Pack & Collect Service 3-Attempt Box 1');
            '17':
                exit('UPS Pack & Collect Service 3-Attempt Box 2');
            '18':
                exit('UPS Pack & Collect Service 3-Attempt Box 3');
            '19':
                exit('UPS Pack & Collect Service 3-Attempt Box 4');
            '20':
                exit('UPS Pack & Collect Service 3-Attempt Box 5');
        end;
    end;

    local procedure GetFileExt(): Text
    begin
        exit('xml');
        /*
        CASE "UPS File Extension" OF
         "UPS File Extension"::XML : exit('xml');
         "UPS File Extension"::TXT : exit('txt');
        end;
        */

    end;

    local procedure GetDate(Date_P: Date): Text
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

    local procedure ConvChar(Value_P: Text): Text
    var
        ShipAgLabelMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        exit(
          ShipAgLabelMgt_LC.DeleteNonPrintableCharacters(
            ShipAgLabelMgt_LC.ConvChar(CopyStr(Value_P, 1, 50), Enum::"BET FN Shipping Agent"::UPS)));
    end;
}

