/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
codeunit 5232723 "BET FN Shpg Agt Lbl PCH"
{
    // Post CH erforderliche Einstellungen:
    // - webserviceBarcode Benutzer
    // - webserviceBarcode Passwort
    // - webserviceBarcode Lizenz
    // - cid (z.B. Navyboot:992495446996)
    // 
    // beterna KWE 09.05.19 - Code-Isolierung: XML gekapselt


    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "Post CH": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                CallWebService('ReadServiceGroups');                    // !noch nicht implementiert:Gibt alle Dienstleistungsgruppen zurück.
            20:
                CallWebService('GenerateLabel');                        // Sendung - Gibt einen oder mehrere generierte Adressträger im Binär- format zurück für
            40:
                CallWebService('GenerateBarcode');                      // !noch nicht implementiert:
            50:
                CallWebService('GenerateSingleBarcodes');               // !noch nicht implementiert:
            60:
                CallWebService('ReadAdditionalServices');               // !noch nicht implementiert:Gibt alle Zusatzleistungen zu einer mitgelieferten Basisleistung zurück.
            70:
                CallWebService('ReadAllowedServicesByFrankingLicense'); // !noch nicht implementiert:Gibt alle für eine Frankierlizenz gültigen Dienstleistungsgruppen (DLGs) mit Beschreibung, PostId und dazugehörenden Basisleistungen zurück.
            80:
                CallWebService('ReadBasicServices');                    // !noch nicht implementiert:Gibt alle Basisleistungen zu einer mitgelieferten Dienstleistungsgruppe zurück
            89:
                CallWebService('ReadDeliveryInstructions');             // !noch nicht implementiert:Gibt alle Zustellanweisungen zu einer mitgelieferten Basisleistung zurück
            90:
                CallWebService('ReadLabelLayouts');                     // !noch nicht implementiert:Gibt alle Darstellungsarten zu einer mitgelieferten Basisleistung zurück
            99:
                CallWebService('ValidateCombination');                  // !noch nicht implementiert:Gibt eine Validierungsantwort zu einer bestimmten Kombination von Dienstleistungscodes.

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
    procedure SetMode_ReadServiceGroups(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_GenerateLabel(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 20;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_ReadBasicServices(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 80;
        CopyLabelBufferToGlobal(SalHeader_PTT, SalLine_PTT);
    end;

    [Scope('OnPrem')]
    procedure SetMode_ReadAdditionalServices(var SalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var SalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 60;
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
        URL_L: Text;
        NoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestWasNotPossibleErr: Label 'The request "%1" for DHL was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, URL_L);

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::"Post CH");
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat

                if SalSetup_LT."PCH Test Mode" and (SalSetup_LT."Mail for Test Mode" <> '') then
                    TempSalHeader_GTT."To Email" := SalSetup_LT."Mail for Test Mode";

                BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                 SalSetup_LT,
                                                                 'REQUEST_' + MsgType_P,
                                                                 RequestText_L,
                                                                 GetFileExt(),
                                                                 TempSalHeader_GTT."Interface Type");

                //SalMgt_LC.SetRequestHeaderValue(HeaderValue_LTT,'transfer-encoding','chunked');
                // SalMgt_LC.SetRequestHeaderValue(HeaderValue_LTT,'SoapAction',MsgType_P);

                if SalMgt_LC.SendHttpRequestDotNet_PostCh(URL_L,
                                                       RequestText_L,
                                                       ResponseText_L,
                                                       SalSetup_LT."PCH Webservice User",
                                                       SalSetup_LT."PCH Webservice Password",
                                                       true,                  // Basic Auth.
                                                       HttpMethod_L::POST,
                                                       TempHeaderValue_LTT,
                                                       'text/xml;charset=utf-8',
                                                       false,                 // Show Error
                                                       false) then begin      // Convert CodePage
                    if ResponseText_L.Length() = 0 then
                        Error(NoResponseErr, MsgType_P);
                    ResponseFileName_L := SaveResponseToFile(SalSetup_LT, 'RESPONSE_' + MsgType_P, ResponseText_L, MsgType_P);
                end else
                    Error(RequestWasNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
            until TempSalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CheckLabelBuffer(MsgType_P: Text)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
    begin
        ShippingAgent_LT.Get(TempSalHeader_GTT."Shipping Agent Code");
        ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::"Post CH");


        case MsgType_P of
            'GenerateLabel':
                begin
                    TempSalHeader_GTT.TestField("From Name");
                    TempSalHeader_GTT.TestField("From Address");
                    TempSalHeader_GTT.TestField("From Post Code");
                    TempSalHeader_GTT.TestField("From City");
                    TempSalHeader_GTT.TestField("From Country/Region Code");
                    TempSalHeader_GTT.TestField("To Name");
                    TempSalHeader_GTT.TestField("To Address");
                    TempSalHeader_GTT.TestField("To Post Code");
                    TempSalHeader_GTT.TestField("To City");
                    TempSalHeader_GTT.TestField("To Country/Region Code");
                    if TempSalHeader_GTT."PCH GAS Retoure" then
                        TempSalHeader_GTT.TestField("Ext. Doc. No.")
                    else
                        TempSalHeader_GTT.TestField("Ship. Reference No.");

                    TempSalLine_GTT.TestField("Package No.");
                    TempSalHeader_GTT.TestField("Shipping Agent Service Code");
                    TempSalLine_GTT.TestField("Pack. Weight");

                    ShippingAgentServices_LT.Get(TempSalHeader_GTT."Shipping Agent Code", TempSalHeader_GTT."Shipping Agent Service Code");
                    ShippingAgentServices_LT.TestField("BET FN PCH Return", TempSalHeader_GTT."PCH GAS Retoure");
                end;
            // 'ReadServiceGroups':
            // begin
            //      SalLine_GTT.Reset();
            //      SalLine_GTT.SetRange("Entry No.",SalHeader_GTT."Entry No.");
            //      SalLine_GTT.SetFilter("Shipment Number",'<>%1',' ');
            //      IF SalLine_GTT.IsEmpty() THEN
            //        Error(Text001_L,MsgType_P,SalLine_GTT.FIELDCAPTION(SalLine_GTT."Shipment Number"));
            // end;
            'ReadBasicServices':
                TempSalHeader_GTT.TestField("Shipping Agent Code");

            'ReadAdditionalServices':
                TempSalHeader_GTT.TestField("Shipping Agent Service Code");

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
            'ReadServiceGroups':
                CreateRequest_ReadServiceGroups(XmlBuffer_PTT, SalSetup_PT);
            'GenerateLabel':
                CreateRequest_GenerateLabel(XmlBuffer_PTT, SalSetup_PT);
            'ReadBasicServices':
                CreateRequest_ReadBasicServices(XmlBuffer_PTT, SalSetup_PT);
            'ReadAdditionalServices':
                CreateRequest_ReadAdditionalServices(XmlBuffer_PTT);
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure CreateRequest_ReadServiceGroups(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:typ="https://wsbc.post.ch/wsbc/barcode/v2_3/types"');
        EndinNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'typ:ReadServiceGroups');
        ValueNode(Buffer_PTT, 'typ:Language', 'de'); /*de,fr,it,en*/
        EndinNode(Buffer_PTT, 'typ:ReadServiceGroups');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');

    end;

    local procedure CreateRequest_ReadBasicServices(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:typ="https://wsbc.post.ch/wsbc/barcode/v2_3/types"');
        EndinNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'typ:ReadBasicServices');
        ValueNode(Buffer_PTT, 'typ:Language', 'de');          /*de,fr,it,en*/
        ValueNode(Buffer_PTT, 'typ:ServiceGroupID', TempSalHeader_GTT."Shipping Agent Code");     // int - Numerische Identifikation der Dienstleistungsgruppe, die von der 'ReadServiceGroups' bekommen ist.
        EndinNode(Buffer_PTT, 'typ:ReadServiceGroups');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');

    end;

    local procedure CreateRequest_ReadAdditionalServices(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    begin
        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:typ="https://wsbc.post.ch/wsbc/barcode/v2_3/types"');
        EndinNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'typ:ReadAdditionalServices');
        ValueNode(Buffer_PTT, 'typ:Language', 'de');          /*de,fr,it,en*/
        ValueNode(Buffer_PTT, 'typ:PRZL', TempSalHeader_GTT."Shipping Agent Service Code");
        // Kurzbezeichnung eines Dienstleistungscodes. Pro PRZL-Element wird nur ein Dienstleistungscode ausgegeben. Ist die Basisleistung mit mehreren Dienstleistungscod
        EndinNode(Buffer_PTT, 'typ:ReadAdditionalServices');
        EndinNode(Buffer_PTT, 'soapenv:Body');
        EndinNode(Buffer_PTT, 'soapenv:Envelope');

    end;

    local procedure CreateRequest_GenerateLabel(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        Number_L: Integer;
        PCHBasicServiceCode_L: Text[50];
        LenServiceCode_L: Integer;
        Len_L: Integer;
    begin
        ShippingAgentServices_LT.Get(TempSalHeader_GTT."Shipping Agent Code", TempSalHeader_GTT."Shipping Agent Service Code");

        StartNode(Buffer_PTT, 'soapenv:Envelope');
        SetAttrib(Buffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        SetAttrib(Buffer_PTT, 'xmlns:typ="https://wsbc.post.ch/wsbc/barcode/v2_3/types"');
        EmptNode(Buffer_PTT, 'soapenv:Header');
        StartNode(Buffer_PTT, 'soapenv:Body');
        StartNode(Buffer_PTT, 'typ:GenerateLabel');
        ValueNode(Buffer_PTT, 'typ:Language', 'de');                              /*de,fr,it,en*/ //Sprache, in welcher der Service aufgerufen wird
        StartNode(Buffer_PTT, 'typ:Envelope');

        StartNode(Buffer_PTT, 'typ:LabelDefinition');
        case SalSetup_PT."PCH Label Layout" of
            SalSetup_PT."PCH Label Layout"::A5:
                ValueNode(Buffer_PTT, 'typ:LabelLayout', 'A5'); // Darstellungsart des Adressträgers, könnte auch per 'ReadLabelLayouts' aufgerufen werden
            SalSetup_PT."PCH Label Layout"::A6:
                ValueNode(Buffer_PTT, 'typ:LabelLayout', 'A6');
            SalSetup_PT."PCH Label Layout"::A7:
                ValueNode(Buffer_PTT, 'typ:LabelLayout', 'A7');
        end;
        ValueNode(Buffer_PTT, 'typ:PrintAddresses', 'RecipientAndCustomer'); /*None,OnlyRecipient,OnlyCustomer,RecipientAndCustomer*/ // Angabe zum Aufdruck von Absender- und Empfängeradresse(Lieferschein)
        case SalSetup_PT."PCH Label File Type" of
            SalSetup_PT."PCH Label File Type"::ZPL2:
                ValueNode(Buffer_PTT, 'typ:ImageFileType', 'ZPL');// Dateiformat des Adressträgers
            else
                ValueNode(Buffer_PTT, 'typ:ImageFileType', 'PDF');
        end;
        ValueNode(Buffer_PTT, 'typ:ImageResolution', '300');                                // Auflösung des Adressträgers in DPI (dots per inch)
        ValueNode(Buffer_PTT, 'typ:PrintPreview', 'false');                                 // PrintPreview enabled/disabled
        EndinNode(Buffer_PTT, 'typ:LabelDefinition');
        StartNode(Buffer_PTT, 'typ:FileInfos');
        ValueNode(Buffer_PTT, 'typ:FrankingLicense', SalSetup_PT."PCH Webservice License"); // Frankierlizenz Nummer
        ValueNode(Buffer_PTT, 'typ:PpFranking', 'false');                                   // Gibt an, ob das PP-Flag gesetzt ist oder nicht
        StartNode(Buffer_PTT, 'typ:Customer');
        ValueNode(Buffer_PTT, 'typ:Name1', TempSalHeader_GTT."From Name");                  // Absender Information
                                                                                            //ValueNode(Buffer_PTT,'typ:Name2','SalHeader_GTT."From Name 2"');
        ValueNode(Buffer_PTT, 'typ:Street', TempSalHeader_GTT."From Address");              // Absender Adresse (Strasse und Hausnummer)
                                                                                            //ValueNode(Buffer_PTT,'typ:POBox','');
        ValueNode(Buffer_PTT, 'typ:ZIP', TempSalHeader_GTT."From Post Code");
        ValueNode(Buffer_PTT, 'typ:City', TempSalHeader_GTT."From City");
        ValueNode(Buffer_PTT, 'typ:Country', TempSalHeader_GTT."From Country/Region Code");
        //ValueNode(Buffer_PTT,'typ:Logo',);                                          // Binäres Logo des Kunden
        //ValueNode(Buffer_PTT,'typ:LogoFormat','');                                  // Format des Logos {GIF,JPG,PNG}
        //ValueNode(Buffer_PTT,'typ:LogoRotation','');          {0, 90, 180, 270}     // Drehung im Uhrzeigersinn
        //ValueNode(Buffer_PTT,'<typ:LogoAspectRatio','');      {EXPAND, KEEP}        // Seitenverhältnis (Breite zu Höhe)
        //ValueNode(Buffer_PTT,'typ:LogoHorizontalAlign','');   {WITH_CONTENT,LEFT}   // Horizontale Ausrichtung
        //ValueNode(Buffer_PTT,'typ:LogoVerticalAlign','');     {TOP, MIDDLE}         // Vertikale Ausrichtung
        //ValueNode(Buffer_PTT,'typ:DomicilePostOffice','');                          // Domizilpoststelle
        EndinNode(Buffer_PTT, 'typ:Customer');
        //ValueNode(Buffer_PTT,'typ:CustomerSystem','');                                    // Optionaler Parameter, um Namen des Kundensystems anzugeben
        EndinNode(Buffer_PTT, 'typ:FileInfos');
        StartNode(Buffer_PTT, 'typ:Data');
        StartNode(Buffer_PTT, 'typ:Provider');
        StartNode(Buffer_PTT, 'typ:Sending');
        if TempSalHeader_GTT."PCH GAS Retoure" then
            ValueNode(Buffer_PTT, 'typ:SendingID', TempSalHeader_GTT."Ext. Doc. No.")
        else
            ValueNode(Buffer_PTT, 'typ:SendingID', TempSalHeader_GTT."Ship. Reference No.");
        TempSalLine_GTT.Reset();
        if TempSalLine_GTT.IsEmpty() then begin
            // falls noch keine Pakete dann dummy-Zeile schreiben
            TempSalLine_GTT.Init();
            TempSalLine_GTT."Entry No." := TempSalHeader_GTT."Entry No.";
            TempSalLine_GTT."Line No." := 10000;
            if TempSalHeader_GTT."PCH GAS Retoure" then
                TempSalLine_GTT."Package No." := TempSalHeader_GTT."Ext. Doc. No."
            else
                TempSalLine_GTT."Package No." := TempSalHeader_GTT."Ship. Reference No.";
            TempSalLine_GTT."Pack. Weight" := SalSetup_PT."PCH def. Pack. Weight";
            TempSalLine_GTT.Insert();
        end;
        TempSalLine_GTT.FindSet();
        repeat
            StartNode(Buffer_PTT, 'typ:Item');

            ValueNode(Buffer_PTT, 'typ:ItemID', TempSalLine_GTT."Package No.");     // ID vergeben durch Kunden auf Ebene Adressträger, wird in Response unverändert zurückgegeben
                                                                                    //ValueNode(Buffer_PTT,'typ:ItemNumber','');                                // Sendungsnummer
                                                                                    //ValueNode(Buffer_PTT,'typ:IdentCode',);                                   // Wird nur von Post-internen Systemen verwendet
            StartNode(Buffer_PTT, 'typ:Recipient');                                        // Angaben zum Empfänger
                                                                                           //            ValueNode(Buffer_PTT,'typ:PostIdent',);
                                                                                           //            ValueNode(Buffer_PTT,'typ:Title',);
                                                                                           //            ValueNode(Buffer_PTT,'typ:PersonallyAddressed',);                         // Wenn auf False gesetzt, werden auf dem Adressträger zuerst die Firma und anschliessend der Empfänger angegeben.Bei True umgekehrt. Default True.
            ValueNode(Buffer_PTT, 'typ:Name1', TempSalHeader_GTT."To Name");
            //            ValueNode(Buffer_PTT,'typ:FirstName',);
            //            ValueNode(Buffer_PTT,'typ:Name2',);
            //            ValueNode(Buffer_PTT,'typ:Name3',);
            //            ValueNode(Buffer_PTT,'typ:AddressSuffix',);
            ValueNode(Buffer_PTT, 'typ:Street', TempSalHeader_GTT."To Address");
            //            ValueNode(Buffer_PTT,'typ:HouseNo',);
            //            ValueNode(Buffer_PTT,'typ:POBox',);                                       // Bezeichnung «Postfach» und – wenn vorhanden – Postfach-Nummer
            //            ValueNode(Buffer_PTT,'typ:FloorNo',);                                     // Stockwerkbezeichnung (nur Datenübermittlung, wird auf Adressträger nicht angedruckt)
            //            ValueNode(Buffer_PTT,'typ:MailboxNo',);                                   // Integer - Briefkastennummer (nur Datenübermittlung, wird auf Adressträger nicht angedruckt)
            ValueNode(Buffer_PTT, 'typ:ZIP', TempSalHeader_GTT."To Post Code");
            ValueNode(Buffer_PTT, 'typ:City', TempSalHeader_GTT."To City");
            ValueNode(Buffer_PTT, 'typ:Country', TempSalHeader_GTT."To Country/Region Code");
            ValueNode(Buffer_PTT, 'typ:Phone', TempSalHeader_GTT."To Phone");
            //            ValueNode(Buffer_PTT,'typ:Mobile',);
            ValueNode(Buffer_PTT, 'typ:EMail', TempSalHeader_GTT."To Email");
            //            StartNode(Buffer_PTT,'typ:LabelAddress');     {kann 2 bis 5 Labels sein} // Wird verwendet, um die Adresszeilen in der eigenen Reihenfolge darzustellen oder um lange Adressen spezifisch abzukürzen.
            //              ValueNode(Buffer_PTT,'typ:LabelLine',);                                // Inhalte der Empfänger-Adresszeilen, minimal 2, maximal 5 Adresszeilen
            //              ValueNode(Buffer_PTT,'typ:LabelLine',);
            //            EndinNode(Buffer_PTT,'typ:LabelAddress');
            EndinNode(Buffer_PTT, 'typ:Recipient');
            //          StartNode(Buffer_PTT,'typ:AdditionalINFOS');
            //            StartNode(Buffer_PTT,'typ:AdditionalData');    {kann 1 bis 50 sein}
            //              ValueNode(Buffer_PTT,'typ:Type',);                                // Allg. Schlüssel für Beleglose Nachnahme (BLN) Nachnahmebetrag in CHF. Zusätzliche Schlüssel für BLN mit ESR -ESR-Referenznummer
            //              ValueNode(Buffer_PTT,'typ:Value',);                               // STRING (0..50) - Wert zu Zusatzinformation, Dezimalstelle muss mit Punkt getrennt werden (Komma unzulässig)
            //            EndinNode(Buffer_PTT,'typ:AdditionalData');
            //          EndinNode(Buffer_PTT,'typ:AdditionalINFOS');
            StartNode(Buffer_PTT, 'typ:Attributes');

            if TempSalHeader_GTT."PCH GAS Retoure" then         //*****!! FÜR EINE RÜCKLIEFERUNG !!******
                ValueNode(Buffer_PTT, 'typ:PRZL', 'GAS');                            /*GAS - Abkürzung für Geschäftsantwortsendung, bei einer Rücklieferung notwendigt, könnte auch mit mehreren PRZL kombiniert werden.*/

            if ShippingAgentServices_LT."BET FN PCH Basic Service Code" <> '' then   // sind als kommagetrennte String in ShippingAgentServices_LT."PCH Basic Sevice Code" gespeichert

                if StrPos(ShippingAgentServices_LT."BET FN PCH Basic Service Code", ',') > 0 then begin
                    LenServiceCode_L := StrLen(ShippingAgentServices_LT."BET FN PCH Basic Service Code");
                    Number_L := 1;
                    while Len_L < LenServiceCode_L do begin
                        PCHBasicServiceCode_L := CopyStr(SelectStr(Number_L, ShippingAgentServices_LT."BET FN PCH Basic Service Code"), 1, 50);
                        ValueNode(Buffer_PTT, 'typ:PRZL', PCHBasicServiceCode_L);          // !!! Dienstleistungscode. Alle existierende Codes kann man mit 'ReadBasicServices' bekommen.
                        Number_L += 1;
                        Len_L := Len_L + StrLen(PCHBasicServiceCode_L) + 1;
                    end;
                end else
                    ValueNode(Buffer_PTT, 'typ:PRZL', ShippingAgentServices_LT."BET FN PCH Basic Service Code");  /* Die PRZL - Kombinationen aus mehreren Dienstleistungscodes,
                                                                                                            z. B. «PRI, SP» werden jeweils einzeln in Elementen übermittelt.
                                                                                                            Das erwähnte Beispiel wird also wie folgt angegeben
                                                                                                            (Reihenfolge der einzelnen Elemente spielt keine Rolle):
                                                                                                            <PRZL>PRI</PRZL>
                                                                                                            <PRZL>SP</PRZL>*/

            //            ValueNode(Buffer_PTT,'typ:FreeText',);                             // STRING(0..34) - Freitext für Empfängeradresse, z.B. "Danke für Ihre Bestellung!"
            //            ValueNode(Buffer_PTT,'typ:DeliveryDate',);                         // Zustelldatum (für Zustellanweisung 3217(Terminlieferung; zustellen am ... (F))
            //            ValueNode(Buffer_PTT,'typ:ParcelNo',SalLine_GTT."Package No.");     // Paket-Nummer von Total (für Zustellanweisung 3218(Zustellen, wenn alle Sendungen vor Ort sind))
            //            ValueNode(Buffer_PTT,'typ:ParcelTotal',);                          // Anzahl Pakete (für Zustellanweisung 3218(Zustellen, wenn alle Sendungen vor Ort sind))
            //            ValueNode(Buffer_PTT,'typ:DeliveryPlace',);                        // Abladeort (für Zustellanweisung 3219(Sendung deponieren))
            //            ValueNode(Buffer_PTT,'typ:ProClima',);                             // Aufdruck von ProClima-Logo
            StartNode(Buffer_PTT, 'typ:Dimensions');
            ValueNode(Buffer_PTT, 'typ:Weight', StrSubstNo('%1', TempSalLine_GTT."Pack. Weight")); // Gewicht in Gramm (limitiert auf 5 Stellen) für Dienstleistungsgruppen Paket, Express und Lösungen
            EndinNode(Buffer_PTT, 'typ:Dimensions');
            //            StartNode(Buffer_PTT,'typ:UNNumbers');                              //Behälter für UN-Nummern für Zusatzleistung «LQ»  (Gefahrengut)
            //              ValueNode(Buffer_PTT,'typ:UNNumbers',);   {kann 0 bis N sein}     // Liste von UN-Nummern (limitiert auf 4 Stellen) für Zusatzleistung «LQ» (Gefahrengut)
            //            EndinNode(Buffer_PTT,'typ:UNNumbers');
            EndinNode(Buffer_PTT, 'typ:Attributes');
            //          StartNode(Buffer_PTT,'typ:Notification');                             // Liste von Avisierungsservices
            //          SetAttrib(Buffer_PTT,' Type="Mail"'); {Mail, SMS} {nächste 5 Notes können IN jede Order eingefügt werden}
            //            StartNode(Buffer_PTT,'typ:Communication');
            //              ValueNode(Buffer_PTT,'typ:Email',);  {muss nur einer von beiden sein}
            //              ValueNode(Buffer_PTT,'typ:Mobile',); {muss nur einer von beiden sein}
            //            EndinNode(Buffer_PTT,'typ:Communication');
            //            ValueNode(Buffer_PTT,'typ:Service',);                               // Service-Code
            //            ValueNode(Buffer_PTT,'typ:FreeText1',);
            //            ValueNode(Buffer_PTT,'typ:FreeText2',);
            //            ValueNode(Buffer_PTT,'typ:Language','de');
            //          EndinNode(Buffer_PTT,'typ:Notification');
            EndinNode(Buffer_PTT, 'typ:Item');
        until TempSalLine_GTT.Next() = 0;
        EndinNode(Buffer_PTT, 'typ:Sending');
        EndinNode(Buffer_PTT, 'typ:Provider');
        EndinNode(Buffer_PTT, 'typ:Data');
        EndinNode(Buffer_PTT, 'typ:Envelope');
        EndinNode(Buffer_PTT, 'typ:GenerateLabel');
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
        SalSetup_PT.TestField("PCH Archive Response");
        if GuiAllowed() then
            Window_L.Open(StrSubstNo(PrintLabelLbl, Format(TempSalHeader_GTT."Interface Type")) + '#1###############################');
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."PCH Archive Response"), FileNamePart_P, '', true);

        case MsgType_P of
            'ReadServiceGroups', 'GenerateLabel':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt();
        TempFileName_L := TemporaryPath() + FileMgt_LC.GetFileName(FileName_R);
        File_L.WriteMode(true);
        File_L.TextMode(true);
        File_L.Create(TempFileName_L, TextEncoding::UTF8);
        File_L.CreateOutStream(OutStream_L);

        SalMgt_LC.DelFromBigText(' xmlns="https://wsbc.post.ch/wsbc/barcode/v2_3/types"', ResponseText_P);
        // SalMgt_LC.DelFromBigText('env:' ,ResponseText_P);
        // SalMgt_LC.DelFromBigText('ns1:' ,ResponseText_P);
        // SalMgt_LC.DelFromBigText('ns4:' ,ResponseText_P);
        ResponseText_P.Write(OutStream_L);

        case MsgType_P of
            'GenerateLabel':
                begin
                    File_L.CreateInStream(InStream_L);                                      // im XML nach Sendungsverfolungsnr. und Label suchen
                    DotNet_XmlDocument_LC.InitXmlDocument();
                    DotNet_XmlDocument_LC.Load(InStream_L);
                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    repeat
                        GetRespValues_GetLabel(DotNet_XmlDocument_LC, SalSetup_PT, LabelFileName_L);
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

    local procedure GetRespValues_GetLabel(var DotNet_XmlDocument_PC: Codeunit "BET FN DotNet XmlDocument FN"; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text)
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        DotNet_XmlNode_LC: Codeunit "BET FN DotNet XmlNode FN";
        Base64_L: BigText;
        xPath_L: Text;
        NoLabelCreatedMsg: Label 'No label created for %1. \Return of shipment partner:"%2"', Comment = '%1 %2';
    begin
        xPath_L := '//ItemID[text()="' + TempSalLine_GTT."Package No." + '"]/following-sibling::*[name()="Label"]';
        if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
            //SalLine_GTT."Label Url"  := Node_L.InnerText;
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."PCH Label File Type");
            //SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path");

            Clear(Base64_L);
            Base64_L.AddText(DotNet_XmlNode_LC.InnerText());
            SalMgt_LC.Base64ToFile(Base64_L, TempSalLine_GTT."Label Path", false);

            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    SalMgt_LC.GetPrinter(SalSetup_PT, TempSalHeader_GTT."Interface Type"),
                                    SalSetup_PT."PCH Label File Type",
                                    SalSetup_PT."Interface Type"::"Post CH", false);
        end else begin
            xPath_L := '//ItemID[text()="' + TempSalLine_GTT."Package No." + '"]/following-sibling::*[name()="Errors"]';
            if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
                xPath_L := '//Error';
                if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then begin
                    xPath_L := '//Message';
                    if SalMgt_LC.FindNodeByXmlDocument(DotNet_XmlDocument_PC, DotNet_XmlNode_LC, xPath_L) then
                        Message(StrSubstNo(NoLabelCreatedMsg, TempSalLine_GTT."Package No.", DotNet_XmlNode_LC.InnerText()));
                end;
            end;
        end;
        TempSalLine_GTT.Modify();
    end;

    local procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; var URL_P: Text)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();
        SalSetup_PT.TestField("PCH Archive Request");
        SalSetup_PT.TestField("PCH Archive Response");
        SalSetup_PT.TestField("PCH Webservice Password");
        SalSetup_PT.TestField("PCH Url");
        SalSetup_PT.TestField("PCH Webservice License");
        SalSetup_PT.TestField("PCH Webservice User");
        SalSetup_PT.TestField("PCH Webservice Password");
        SalSetup_PT.TestField("PCH def. Pack. Weight");
        // SalSetup_PT.TestField("PCH Label File Type");
        // SalSetup_PT.TestField("PCH Label Size");
        // SalSetup_PT.TestField("PCH Label Layout");

        ShipAgLabelURL_LT.Get(SalSetup_PT."PCH Url");
        URL_P := ShipAgLabelURL_LT.URL;
    end;

    local procedure GetFileExt(): Text
    begin
        exit('xml');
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
        MaxAttributesErr: Label 'A maximum %1 attributes can be stored per node.\\ Node %2 \Attrribute %3', Comment = '%1 %2 %3';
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

