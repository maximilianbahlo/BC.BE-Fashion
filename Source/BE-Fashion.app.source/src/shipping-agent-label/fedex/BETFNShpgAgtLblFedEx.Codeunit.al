codeunit 5079254 "BET FN Shpg Agt Lbl FedEx"
{
    // version BS

    // beterna BS BA 27.05.20  - CU erstellt
    // beterna BS BA 01.10.20  - Ausgabe Fehlermeldung
    // beterna BS BA 05.10.20  - Bundesstaat in Requests
    // beterna BS BA 21.10.20  - Testfields auskommentiert
    // beterna BS AH 2021-01-05 Erweiterung Filename um Referenzen
    // beterna BS BC 08.02.21 - Tausendertrennzeichen
    // beterna BS BC 16.02.21 - YOUR_PACKAGING statt FEDEX_BOX
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    trigger OnRun()
    var
        ModeUnknownErr: Label 'Interface "FedEx": Mode %1 unknown.', Comment = '%1';
    begin
        case RunMode_G of
            10:
                CallWebService('createShipment');
            else
                Error(ModeUnknownErr, RunMode_G);
        end;
        ClearAll();
    end;

    var
        GLSetup_GT: Record "General Ledger Setup";
        TempSalHeader_GTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary;
        TempSalLine_GTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        RunMode_G: Integer;
        GLSet_G: Boolean;

    #region RunModes

    procedure SetMode_CreateShipmentOrder(var TempSalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var TempSalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        RunMode_G := 10;
        CopyLabelBufferToGlobal(TempSalHeader_PTT, TempSalLine_PTT);
    end;

    #endregion

    #region MessageTypes

    local procedure CallWebService(MsgType_P: Text)
    var
        SalSetup_LT: Record "BET FN Shipping Agt Lbl Setup";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        TempXmlBuffer_LTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary;
        TempHeaderValue_LTT: Record "Name/Value Buffer" temporary;
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        RequestText_L: BigText;
        ResponseText_L: BigText;
        RequestFileName_L: Text;
        ResponseFileName_L: Text;
        URL_L: Text;
        FileNamePart_L: Text;
        HttpMethod_L: Option GET,POST;
        NoResponseErr: Label 'Received no response for %1.', Comment = '%1';
        RequestNotPossibleErr: Label 'The request "%1" for DHL was not possible.\\Status %2', Comment = '%1 %2';
    begin
        GetSetup(SalSetup_LT, URL_L);

        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.SetRange("Interface Type", TempSalHeader_GTT."Interface Type"::FedEx);
        if TempSalHeader_GTT.FindSet() then begin
            SalMgt_LC.EventJnlStart(EDIEventJournal_LT, SalSetup_LT);
            repeat
                BuildRequestBuffer(SalSetup_LT, MsgType_P, TempXmlBuffer_LTT);

                // beterna BS AH 2021-01-05 ..
                FileNamePart_L := 'REQUEST_' + MsgType_P;
                if TempSalHeader_GTT."Ship. Reference No." <> '' then
                    FileNamePart_L := FileNamePart_L + '_' + TempSalHeader_GTT."Ship. Reference No.";
                if TempSalLine_GTT."Package No." <> '' then
                    FileNamePart_L := FileNamePart_L + '_' + TempSalLine_GTT."Package No.";

                RequestFileName_L := SalMgt_LC.SaveRequestToFile(TempXmlBuffer_LTT,
                                                                SalSetup_LT,
                                                                FileNamePart_L,
                                                                RequestText_L,
                                                                GetFileExt(SalSetup_LT),
                                                                TempSalHeader_GTT."Interface Type");
                // .. beterna BS AH 2021-01-05

                if SalMgt_LC.SendHttpRequest(URL_L,
                                            RequestText_L,
                                            ResponseText_L,
                                            SalSetup_LT."FedEx Key",
                                            SalSetup_LT."FedEx Password",
                                            true,                  // Basic Auth.
                                            HttpMethod_L::POST,
                                            TempHeaderValue_LTT,
                                            'text/xml; charset=UTF-8', // Content Type
                                            false,                 // Show Error
                                            false,
                                            '',
                                            Enum::"BET FN Shipping Agent"::FedEx) then begin      // Convert CodePage
                    if ResponseText_L.Length() = 0 then
                        Error(NoResponseErr, MsgType_P);

                    // beterna BS AH 2021-01-05 ..
                    ResponseFileName_L := SaveResponseToFile(SalSetup_LT, FileNamePart_L, ResponseText_L, MsgType_P);
                    // .. beterna BS AH 2021-01-05

                end else
                    Error(RequestNotPossibleErr, MsgType_P, SalMgt_LC.GetLastHttpStatus());
            until TempSalHeader_GTT.Next() = 0;
            SalMgt_LC.EventJnlFinish(EDIEventJournal_LT, SalSetup_LT, RequestFileName_L);
        end;
    end;

    local procedure CheckLabelBuffer(MsgType_P: Text)
    var
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        ShippingAgent_LT.Get(TempSalHeader_GTT."Shipping Agent Code");
        ShippingAgent_LT.TestField("BET FN Interface Type", ShippingAgent_LT."BET FN Interface Type"::FedEx);

        case MsgType_P of
            'createShipment':
                begin
                    //ToDo -> Testfields anpassen
                    TempSalHeader_GTT.TestField("Shipment Date");
                    TempSalHeader_GTT.TestField("To Name");                         // Adressprüfung
                    TempSalHeader_GTT.TestField("To Address");
                    TempSalHeader_GTT.TestField("To City");
                    TempSalHeader_GTT.TestField("To Post Code");
                    TempSalHeader_GTT.TestField("To Country/Region Code");
                end;
        end;
    end;

    #endregion

    #region Request

    local procedure BuildRequestBuffer(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; MsgType_P: Text; var TempXmlBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        UnknownMessageTypeErr: Label 'Unknown Message Type %1.', Comment = '%1';
    begin
        CheckLabelBuffer(MsgType_P);

        TempXmlBuffer_PTT.Reset();
        TempXmlBuffer_PTT.DeleteAll();

        case MsgType_P of
            'createShipment':
                CreateRequest_CreateShipment(TempXmlBuffer_PTT, SalSetup_PT);
            else
                Error(UnknownMessageTypeErr, MsgType_P);
        end;
    end;

    local procedure CreateRequest_CreateShipment(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        Contact_LT: Record Contact;
        ShipAgLabelMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        Currency_L: Code[10];
        Amount_L: Decimal;
        AmountText_L: Text[20];
        IsHandled_L: Boolean;
    begin
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'soapenv:Envelope');
        ShipAgLabelMgt_LC.SetAttrib(TempBuffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        ShipAgLabelMgt_LC.SetAttrib(TempBuffer_PTT, 'xmlns:v23="http://FedEx.com/ws/ship/v23"');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'soapenv:Body');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ProcessShipmentRequest');
        ShipAgLabelMgt_LC.SetAttrib(TempBuffer_PTT, 'xmlns="http://FedEx.com/ws/ship/v23"');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'WebAuthenticationDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'UserCredential');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Key', SalSetup_PT."FedEx Key");
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Password', SalSetup_PT."FedEx Password");
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'UserCredential');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'WebAuthenticationDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ClientDetail');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'AccountNumber', Format(SalSetup_PT."FedEx Account Number"));
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'MeterNumber', Format(SalSetup_PT."FedEx Meter Number"));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ClientDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'TransactionDetail');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CustomerTransactionId', 'CreatePendingRequest'); // evtl. ToDo
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'TransactionDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Version');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ServiceId', 'ship');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Major', '23');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Intermediate', '0');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Minor', '0');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Version');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'RequestedShipment');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ShipTimestamp', GetDate(TempSalHeader_GTT."Shipment Date")); // ToDo Uhrzeit (Sommerzeit?)
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'DropoffType', 'REGULAR_PICKUP');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ServiceType', 'INTERNATIONAL_PRIORITY');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PackagingType', 'YOUR_PACKAGING'); // beterna BS BC 16.02.21 - YOUR_PACKAGING statt FEDEX_BOX
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Shipper');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Contact');
        if Contact_LT.Get(SalSetup_PT."FedEx Shipper Contact") then begin
            if Contact_LT.Type = Contact_LT.Type::Person then
                ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PersonName', Contact_LT.Name)
            else
                ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CompanyName', Contact_LT.Name);
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PhoneNumber', GetPhoneNo(Contact_LT."Phone No."));
            ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
            ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Address');
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', Contact_LT.Address);
            if Contact_LT."Address 2" <> '' then
                ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', Contact_LT."Address 2");
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'City', Contact_LT.City);
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PostalCode', Contact_LT."Post Code");
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryCode', Contact_LT."Country/Region Code");
        end else begin
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PersonName', TempSalHeader_GTT."From Name");
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PhoneNumber', GetPhoneNo(TempSalHeader_GTT."From Phone"));
            ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
            ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Address');
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', TempSalHeader_GTT."From Address");
            if TempSalHeader_GTT."From Address 2" <> '' then
                ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', TempSalHeader_GTT."From Address 2");
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'City', TempSalHeader_GTT."From City");
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PostalCode', TempSalHeader_GTT."From Post Code");
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryCode', TempSalHeader_GTT."From Country/Region Code");
        end;
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Shipper');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Recipient');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PersonName', TempSalHeader_GTT."To Name");
        if Contact_LT.Get(SalSetup_PT."FedEx Shipper Contact") then //beterna BS JuH 18.12.20
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PhoneNumber', GetPhoneNo(Contact_LT."Phone No."))
        else
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PhoneNumber', GetPhoneNo(TempSalHeader_GTT."To Phone"));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', TempSalHeader_GTT."To Address");
        if TempSalHeader_GTT."To Address 2" <> '' then
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', TempSalHeader_GTT."To Address 2");
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'City', TempSalHeader_GTT."To City");
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StateOrProvinceCode', TempSalHeader_GTT."To County"); // beterna BS BA 05.10.20
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PostalCode', TempSalHeader_GTT."To Post Code");
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryCode', TempSalHeader_GTT."To Country/Region Code");
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Recipient');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ShippingChargesPayment');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PaymentType', 'SENDER');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Payor');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ResponsibleParty');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'AccountNumber', Format(SalSetup_PT."FedEx Account Number"));
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Contact');
        if Contact_LT."No." <> '' then begin
            IsHandled_L := false;
            OnCreateRequest_CreateShipmentBeforeContactHandling(TempBuffer_PTT, Contact_LT, IsHandled_L);

            if not IsHandled_L then begin
                if Contact_LT.Type = Contact_LT.Type::Person then
                    ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PersonName', Contact_LT.Name)
                else
                    ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CompanyName', Contact_LT.Name);
            end;

            ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
            ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Address');
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryCode', Contact_LT."Country/Region Code");
        end else begin
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PersonName', TempSalHeader_GTT."From Name");
            ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
            ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Address');
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryCode', TempSalHeader_GTT."From Country/Region Code");
        end;
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ResponsibleParty');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Payor');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ShippingChargesPayment');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomsClearanceDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'DutiesPayment');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PaymentType', 'RECIPIENT');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'DutiesPayment');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomsValue');
        GetCustomsValue(Currency_L, Amount_L);
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Currency', Currency_L);
        // beterna BS BC 08.02.21 - Tausendertrennzeichen ...
        AmountText_L := ShipAgLabelMgt_LC.DecUsFormat(Amount_L);
        AmountText_L := DelChr(AmountText_L, '=', ',');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Amount', AmountText_L);
        //ValueNode(Buffer_PTT,'Amount',ShipAgLabelMgt_LC.DecUsFormat(Amount_L));
        // ... beterna BS BC 08.02.21 - Tausendertrennzeichen
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomsValue');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CommercialInvoice');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'DeclarationStatement', 'I, the exporter of the products covered by this document, declare that, except otherwise clearly indicated, these products are of EC preferential origin.');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Purpose', 'SOLD');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'TermsOfSale', 'DDP');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CommercialInvoice');
        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            GetValuesForTagCommodities(TempBuffer_PTT);
        until TempSalLine_GTT.Next() = 0;

        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomsClearanceDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'LabelSpecification');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'LabelFormatType', 'COMMON2D');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ImageType', Format(SalSetup_PT."FedEx Label File Type"));
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'LabelStockType', 'STOCK_4X6');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'LabelPrintingOrientation', 'TOP_EDGE_OF_TEXT_FIRST');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'LabelSpecification');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'RateRequestTypes', 'LIST');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PackageCount', '1');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'RequestedPackageLineItems');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Units', 'KG');
        TempSalLine_GTT.CalcSums("Pack. Weight");
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Value', ShipAgLabelMgt_LC.DecUsFormat(TempSalLine_GTT."Pack. Weight"));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomerReferences');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CustomerReferenceType', 'CUSTOMER_REFERENCE');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Value', TempSalHeader_GTT."Ship. Reference No."); // ToDo
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomerReferences');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'RequestedPackageLineItems');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'RequestedShipment');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ProcessShipmentRequest');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'soapenv:Body');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'soapenv:Envelope');
    end;

    local procedure CreateRequest_CreateShipmentTest(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup")
    var
        Contact_LT: Record Contact;
        ShipAgLabelMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        Currency_L: Code[10];
        Amount_L: Decimal;
    begin
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'soapenv:Envelope');
        ShipAgLabelMgt_LC.SetAttrib(TempBuffer_PTT, 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"');
        ShipAgLabelMgt_LC.SetAttrib(TempBuffer_PTT, 'xmlns:v23="http://FedEx.com/ws/ship/v23"');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'soapenv:Body');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ProcessShipmentRequest');
        ShipAgLabelMgt_LC.SetAttrib(TempBuffer_PTT, 'xmlns="http://FedEx.com/ws/ship/v23"');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'WebAuthenticationDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'UserCredential');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Key', SalSetup_PT."FedEx Key");
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Password', SalSetup_PT."FedEx Password");
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'UserCredential');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'WebAuthenticationDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ClientDetail');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'AccountNumber', Format(SalSetup_PT."FedEx Account Number"));
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'MeterNumber', Format(SalSetup_PT."FedEx Meter Number"));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ClientDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'TransactionDetail');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CustomerTransactionId', 'CreatePendingRequest'); // evtl. ToDo
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'TransactionDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Version');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ServiceId', 'ship');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Major', '23');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Intermediate', '0');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Minor', '0');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Version');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'RequestedShipment');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ShipTimestamp', GetDate(WorkDate())); // ToDo Uhrzeit (Sommerzeit?)
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'DropoffType', 'REGULAR_PICKUP');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ServiceType', 'INTERNATIONAL_PRIORITY');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PackagingType', 'YOUR_PACKAGING'); // beterna BS BC 16.02.21 - YOUR_PACKAGING statt FEDEX_BOX
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Shipper');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PersonName', 'Hagen Loehrmann');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CompanyName', 'FedEx Express');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PhoneNumber', GetPhoneNo('1231231231'));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', 'Hauptstr. 27');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', 'Zimmer 25');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'City', 'Freising');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PostalCode', '85586');
        //ValueNode(Buffer_PTT,'StateOrProvinceCode','');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryCode', 'DE');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Shipper');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Recipient');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PersonName', 'RUDI CARRELL');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CompanyName', 'TEST USA');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PhoneNumber', GetPhoneNo('321321321'));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StreetLines', '85 10TH AVE FLOOR 4"');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'City', 'NEW YORK');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'StateOrProvinceCode', 'NY');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PostalCode', '10011');

        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryCode', 'US');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Address');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Recipient');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ShippingChargesPayment');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PaymentType', 'SENDER');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Payor');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'ResponsibleParty');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'AccountNumber', Format(SalSetup_PT."FedEx Account Number"));
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Contact');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ResponsibleParty');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Payor');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ShippingChargesPayment');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomsClearanceDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'DutiesPayment');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PaymentType', 'RECIPIENT');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'DutiesPayment');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomsValue');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Currency', 'USD');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Amount', ShipAgLabelMgt_LC.DecUsFormat(54));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomsValue');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CommercialInvoice');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'DeclarationStatement', 'I, the exporter of the products covered by this document, declare that, except otherwise clearly indicated, these products are of EC preferential origin.');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Purpose', 'SOLD');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'TermsOfSale', 'DDP');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CommercialInvoice');

        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Commodities');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'NumberOfPieces', '1');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Description', '128 GB SSD');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryOfManufacture', 'US');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Units', 'KG');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Value', ShipAgLabelMgt_LC.DecUsFormat(1));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Quantity', ShipAgLabelMgt_LC.DecUsFormat(2));
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'QuantityUnits', 'UNIT'); // ea = each
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'UnitPrice');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Currency', 'USD');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Amount', ShipAgLabelMgt_LC.DecUsFormat(27));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'UnitPrice');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomsValue');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Currency', 'USD');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Amount', ShipAgLabelMgt_LC.DecUsFormat(54));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomsValue');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Commodities');

        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomsClearanceDetail');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'LabelSpecification');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'LabelFormatType', 'COMMON2D');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'ImageType', Format(SalSetup_PT."FedEx Label File Type"));
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'LabelStockType', 'STOCK_4X6');
        //ValueNode(Buffer_PTT,'LabelPrintingOrientation','TOP_EDGE_OF_TEXT_FIRST');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'LabelSpecification');

        //ValueNode(Buffer_PTT,'RateRequestTypes','LIST');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'PackageCount', '1');

        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'RequestedPackageLineItems');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'InsuredValue');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Currency', 'USD');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Amount', ShipAgLabelMgt_LC.DecUsFormat(0));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'InsuredValue');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Units', 'KG');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Value', ShipAgLabelMgt_LC.DecUsFormat(1));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomerReferences');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CustomerReferenceType', 'CUSTOMER_REFERENCE');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Value', 'Test123'); // ToDo
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomerReferences');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'RequestedPackageLineItems');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'RequestedShipment');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'ProcessShipmentRequest');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'soapenv:Body');
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'soapenv:Envelope');
    end;

    local procedure GetValuesForTagCommodities(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        Item_LT: Record Item;
        PackageLine_LT: Record "BET FN Package Line";
        TempPackageLine_LTT: Record "BET FN Package Line" temporary;
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
        TempPackageLineArchive_LTT: Record "BET FN Package Line Archive" temporary;
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        TempWarehouseShipmentLine_LTT: Record "Warehouse Shipment Line" temporary;
    begin
        case TempSalLine_GTT."Source Document" of
            TempSalLine_GTT."Source Document"::Package:
                begin
                    BuildTagCommoditiesFromPackage(TempBuffer_PTT);
                end;
            TempSalLine_GTT."Source Document"::"Pack. Archive":
                begin
                    BuildTagCommoditiesFromPackageArchive(TempBuffer_PTT);
                end;
            TempSalLine_GTT."Source Document"::"Whse. Shipment":
                begin
                    BuildTagCommoditiesFromWhsShipment(TempBuffer_PTT);
                end;
            TempSalLine_GTT."Source Document"::"Pst. Whse. Shipment":
                begin
                    BuildTagCommoditiesFromPstWhsShipment(TempBuffer_PTT);
                end;
            TempSalLine_GTT."Source Document"::"Sales Order",
            TempSalLine_GTT."Source Document"::"Sales Return Order":
                begin
                    BuildTagCommoditiesFromSalesOrders(TempBuffer_PTT);
                end;
        end;
    end;

    local procedure BuildTagCommoditiesFromPackage(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        Item_LT: Record Item;
        PackageLine_LT: Record "BET FN Package Line";
        TempPackageLine_LTT: Record "BET FN Package Line" temporary;
        SalesLine_LT: Record "Sales Line";
        ItemCategory_LT: Record "Item Category";
    begin
        TempPackageLine_LTT.Reset();
        TempPackageLine_LTT.DeleteAll();

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", TempSalLine_GTT."Source No.");
        if PackageLine_LT.FindSet() then begin
            repeat
                TempPackageLine_LTT.Reset();
                TempPackageLine_LTT.SetRange("Item No.", PackageLine_LT."Item No.");
                if not TempPackageLine_LTT.FindFirst() then begin
                    TempPackageLine_LTT.Init();
                    TempPackageLine_LTT := PackageLine_LT;
                    TempPackageLine_LTT.Insert();
                end else begin
                    TempPackageLine_LTT.Quantity += PackageLine_LT.Quantity;
                    TempPackageLine_LTT.Modify();
                end;
            until PackageLine_LT.Next() = 0;
            TempPackageLine_LTT.Reset();
            if TempPackageLine_LTT.FindSet() then begin
                repeat
                    Item_LT.Get(TempPackageLine_LTT."Item No.");
                    // beterna KWE 09.03.21 ...
                    // if Item_LT."Net Weight" = 0 then begin
                    //     ItemCategory_LT.Get(Item_LT."Item Category Code");
                    //     Item_LT."Net Weight" := ItemCategory_LT."Def. Net Weight (kg)";
                    // end;
                    // ... beterna KWE 09.03.21
                    TempPackageLine_LTT.TestField(Quantity);
                    SalesLine_LT.Get(TempPackageLine_LTT."Source Document", TempPackageLine_LTT."Source No.", TempPackageLine_LTT."Source Line No.");
                    BuildTagCommodities(TempBuffer_PTT,
                                        Item_LT.Description,
                                        Item_LT."Country/Region of Origin Code",
                                        Item_LT."Net Weight" * TempPackageLine_LTT.Quantity / 1000, // Umrechnung von g in kg
                                        TempPackageLine_LTT.Quantity,
                                        SalesLine_LT."Unit Price",
                                        SalesLine_LT."Currency Code",
                                        SalesLine_LT."Unit Price" * TempPackageLine_LTT.Quantity);
                until TempPackageLine_LTT.Next() = 0;
            end;
        end;
    end;

    local procedure BuildTagCommoditiesFromPackageArchive(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        Item_LT: Record Item;
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
        TempPackageLineArchive_LTT: Record "BET FN Package Line Archive" temporary;
        SalesLine_LT: Record "Sales Line";
        ItemCategory_LT: Record "Item Category";
    begin
        TempPackageLineArchive_LTT.Reset();
        TempPackageLineArchive_LTT.DeleteAll();

        PackageLineArchive_LT.Reset();
        PackageLineArchive_LT.SetRange("Document No.", TempSalLine_GTT."Source No.");
        if PackageLineArchive_LT.FindSet() then begin
            repeat
                TempPackageLineArchive_LTT.Reset();
                TempPackageLineArchive_LTT.SetRange("Item No.", PackageLineArchive_LT."Item No.");
                if not TempPackageLineArchive_LTT.FindFirst() then begin
                    TempPackageLineArchive_LTT.Init();
                    TempPackageLineArchive_LTT := PackageLineArchive_LT;
                    TempPackageLineArchive_LTT.Insert();
                end else begin
                    TempPackageLineArchive_LTT.Quantity += PackageLineArchive_LT.Quantity;
                    TempPackageLineArchive_LTT.Modify();
                end;
            until PackageLineArchive_LT.Next() = 0;
            TempPackageLineArchive_LTT.Reset();
            if TempPackageLineArchive_LTT.FindSet() then begin
                repeat
                    Item_LT.Get(TempPackageLineArchive_LTT."Item No.");
                    // beterna KWE 09.03.21 ...
                    // if Item_LT."Net Weight" = 0 then begin
                    //     ItemCategory_LT.Get(Item_LT."Item Category Code");
                    //     Item_LT."Net Weight" := ItemCategory_LT."Def. Net Weight (kg)";
                    // end;
                    // ... beterna KWE 09.03.21
                    TempPackageLineArchive_LTT.TestField(Quantity);
                    SalesLine_LT.Get(TempPackageLineArchive_LTT."Source Document", TempPackageLineArchive_LTT."Source No.", TempPackageLineArchive_LTT."Source Line No.");
                    BuildTagCommodities(TempBuffer_PTT,
                                        Item_LT.Description,
                                        Item_LT."Country/Region of Origin Code",
                                        Item_LT."Net Weight" * TempPackageLineArchive_LTT.Quantity / 1000, // Umrechnung von g in kg
                                        TempPackageLineArchive_LTT.Quantity,
                                        SalesLine_LT."Unit Price",
                                        SalesLine_LT."Currency Code",
                                        SalesLine_LT."Unit Price" * TempPackageLineArchive_LTT.Quantity);
                until TempPackageLineArchive_LTT.Next() = 0;
            end;
        end;
    end;

    local procedure BuildTagCommoditiesFromWhsShipment(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        Item_LT: Record Item;
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        TempWarehouseShipmentLine_LTT: Record "Warehouse Shipment Line" temporary;
        ItemCategory_LT: Record "Item Category";
    begin
        TempWarehouseShipmentLine_LTT.Reset();
        TempWarehouseShipmentLine_LTT.DeleteAll();

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", TempSalLine_GTT."Source No.");
        if WarehouseShipmentLine_LT.FindSet() then begin
            repeat
                TempWarehouseShipmentLine_LTT.Reset();
                TempWarehouseShipmentLine_LTT.SetRange("Item No.", WarehouseShipmentLine_LT."Item No.");
                if not TempWarehouseShipmentLine_LTT.FindFirst() then begin
                    TempWarehouseShipmentLine_LTT.Init();
                    TempWarehouseShipmentLine_LTT := WarehouseShipmentLine_LT;
                    TempWarehouseShipmentLine_LTT.Insert();
                end else begin
                    TempWarehouseShipmentLine_LTT.Quantity += WarehouseShipmentLine_LT.Quantity;
                    TempWarehouseShipmentLine_LTT."BET FN Amount" += WarehouseShipmentLine_LT."BET FN Amount";
                    TempWarehouseShipmentLine_LTT.Modify();
                end;
            until WarehouseShipmentLine_LT.Next() = 0;
            TempWarehouseShipmentLine_LTT.Reset();
            if TempWarehouseShipmentLine_LTT.FindSet() then begin
                repeat
                    Item_LT.Get(TempWarehouseShipmentLine_LTT."Item No.");
                    // beterna KWE 09.03.21 ...
                    // if Item_LT."Net Weight" = 0 then begin
                    //     ItemCategory_LT.Get(Item_LT."Item Category Code");
                    //     Item_LT."Net Weight" := ItemCategory_LT."Def. Net Weight (kg)";
                    // end;
                    // ... beterna KWE 09.03.21
                    TempWarehouseShipmentLine_LTT.TestField(Quantity);
                    BuildTagCommodities(TempBuffer_PTT,
                                        Item_LT.Description,
                                        Item_LT."Country/Region of Origin Code",
                                        Item_LT."Net Weight" * TempWarehouseShipmentLine_LTT.Quantity / 1000, // Umrechnung von g in kg
                                        TempWarehouseShipmentLine_LTT.Quantity,
                                        TempWarehouseShipmentLine_LTT."BET FN Unit Price",
                                        TempWarehouseShipmentLine_LTT."BET FN Currency Code",
                                        TempWarehouseShipmentLine_LTT."BET FN Amount")
                until TempWarehouseShipmentLine_LTT.Next() = 0;
            end;
        end;
    end;

    local procedure BuildTagCommoditiesFromPstWhsShipment(var Buffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        Item_LT: Record Item;
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        TempPostedWhseShipmentLine: Record "Posted Whse. Shipment Line" temporary;
        ItemCategory_LT: Record "Item Category";
    begin
        TempPostedWhseShipmentLine.Reset();
        TempPostedWhseShipmentLine.DeleteAll();

        PostedWhseShipmentLine_LT.Reset();
        PostedWhseShipmentLine_LT.SetRange("No.", TempSalLine_GTT."Source No.");
        if PostedWhseShipmentLine_LT.FindSet() then begin
            repeat
                TempPostedWhseShipmentLine.Reset();
                TempPostedWhseShipmentLine.SetRange("Item No.", PostedWhseShipmentLine_LT."Item No.");
                if not TempPostedWhseShipmentLine.FindFirst() then begin
                    TempPostedWhseShipmentLine.Init();
                    TempPostedWhseShipmentLine := PostedWhseShipmentLine_LT;
                    TempPostedWhseShipmentLine.Insert();
                end else begin
                    TempPostedWhseShipmentLine.Quantity += PostedWhseShipmentLine_LT.Quantity;
                    TempPostedWhseShipmentLine."BET FN Amount" += PostedWhseShipmentLine_LT."BET FN Amount";
                    TempPostedWhseShipmentLine.Modify();
                end;
            until PostedWhseShipmentLine_LT.Next() = 0;
            TempPostedWhseShipmentLine.Reset();
            if TempPostedWhseShipmentLine.FindSet() then begin
                repeat
                    Item_LT.Get(TempPostedWhseShipmentLine."Item No.");
                    // beterna KWE 09.03.21 ...
                    // if Item_LT."Net Weight" = 0 then begin
                    //     ItemCategory_LT.Get(Item_LT."Item Category Code");
                    //     Item_LT."Net Weight" := ItemCategory_LT."Def. Net Weight (kg)";
                    // end;
                    // ... beterna KWE 09.03.21
                    TempPostedWhseShipmentLine.TestField(Quantity);
                    BuildTagCommodities(Buffer_PTT,
                                        Item_LT.Description,
                                        Item_LT."Country/Region of Origin Code",
                                        Item_LT."Net Weight" * TempPostedWhseShipmentLine.Quantity / 1000, // Umrechnung von g in kg
                                        TempPostedWhseShipmentLine.Quantity,
                                        TempPostedWhseShipmentLine."BET FN Unit Price",
                                        TempPostedWhseShipmentLine."BET FN Currency Code",
                                        TempPostedWhseShipmentLine."BET FN Amount")
                until TempPostedWhseShipmentLine.Next() = 0;
            end;
        end;
    end;

    local procedure BuildTagCommoditiesFromSalesOrders(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary)
    var
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        ItemCategory_LT: Record "Item Category";
    begin
        TempSalesLine_LTT.Reset();
        TempSalesLine_LTT.DeleteAll();

        SalesLine_LT.Reset();
        case TempSalLine_GTT."Source Document" of
            TempSalLine_GTT."Source Document"::"Sales Order":
                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
            TempSalLine_GTT."Source Document"::"Sales Return Order":
                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::"Return Order");
        end;
        SalesLine_LT.SetRange("Document No.", TempSalLine_GTT."Source No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if SalesLine_LT.FindSet() then begin
            repeat
                TempSalesLine_LTT.Reset();
                TempSalesLine_LTT.SetRange("No.", SalesLine_LT."No.");
                if not TempSalesLine_LTT.FindFirst() then begin
                    TempSalesLine_LTT.Init();
                    TempSalesLine_LTT := SalesLine_LT;
                    TempSalesLine_LTT.Insert();
                end else begin
                    TempSalesLine_LTT.Quantity += SalesLine_LT.Quantity;
                    TempSalesLine_LTT."Line Amount" += SalesLine_LT."Line Amount";
                    TempSalesLine_LTT.Modify();
                end;
            until SalesLine_LT.Next() = 0;
            TempSalesLine_LTT.Reset();
            if TempSalesLine_LTT.FindSet() then begin
                repeat
                    Item_LT.Get(TempSalesLine_LTT."No.");
                    // beterna KWE 09.03.21 ...
                    // if Item_LT."Net Weight" = 0 then begin
                    //     ItemCategory_LT.Get(Item_LT."Item Category Code");
                    //     Item_LT."Net Weight" := ItemCategory_LT."Def. Net Weight (kg)";
                    // end;
                    // ... beterna KWE 09.03.21
                    TempSalesLine_LTT.TestField(Quantity);
                    BuildTagCommodities(TempBuffer_PTT,
                                        Item_LT.Description,
                                        Item_LT."Country/Region of Origin Code",
                                        Item_LT."Net Weight" * TempSalesLine_LTT.Quantity / 1000, // Umrechnung von g in kg
                                        TempSalesLine_LTT.Quantity,
                                        TempSalesLine_LTT."Unit Price",
                                        TempSalesLine_LTT."Currency Code",
                                        TempSalesLine_LTT."Line Amount") // ToDO
                until TempSalesLine_LTT.Next() = 0;
            end;
        end;
    end;

    local procedure BuildTagCommodities(var TempBuffer_PTT: Record "BET FN Shpg Agt Lbl XML Buf" temporary; Desc_P: Text; Country_P: Text; Weight_P: Decimal; Quantity_P: Decimal; UnitPrice_P: Decimal; Currency_P: Text; Amount_P: Decimal)
    var
        ShipAgLabelMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        UnitPrice_L: Text[20];
        Amount_L: Text[20];
    begin
        GetGLSetup();
        if Currency_P = '' then
            Currency_P := GLSetup_GT."LCY Code";
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Commodities');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'NumberOfPieces', '1');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Description', Desc_P);
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'CountryOfManufacture', Country_P);
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Units', 'KG');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Value', ShipAgLabelMgt_LC.DecUsFormat(Weight_P));
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Weight');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Quantity', ShipAgLabelMgt_LC.DecUsFormat(Quantity_P));
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'QuantityUnits', 'ea'); // ea = each
        ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'UnitPrice');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Currency', Currency_P);
        // beterna BS BC 08.02.21 - Tausendertrennzeichen ...
        // ValueNode(Buffer_PTT,'Amount',ShipAgLabelMgt_LC.DecUsFormat(UnitPrice_P));
        UnitPrice_L := ShipAgLabelMgt_LC.DecUsFormat(UnitPrice_P);
        UnitPrice_L := DelChr(UnitPrice_L, '=', ',');
        ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Amount', UnitPrice_L);
        // ... beterna BS BC 08.02.21 - Tausendertrennzeichen
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'UnitPrice');
        if Quantity_P > 1 then begin
            ShipAgLabelMgt_LC.StartNode(TempBuffer_PTT, 'CustomsValue');
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Currency', Currency_P);
            // beterna BS BC 08.02.21 - Tausendertrennzeichen ...
            //ValueNode(Buffer_PTT,'Amount',ShipAgLabelMgt_LC.DecUsFormat(Amount_P));
            Amount_L := ShipAgLabelMgt_LC.DecUsFormat(Amount_P);
            Amount_L := DelChr(Amount_L, '=', ',');
            ShipAgLabelMgt_LC.ValueNode(TempBuffer_PTT, 'Amount', Amount_L);
            // ... beterna BS BC 08.02.21 - Tausendertrennzeichen
            ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'CustomsValue');
        end;
        ShipAgLabelMgt_LC.EndNode(TempBuffer_PTT, 'Commodities');
    end;

    #endregion

    #region Response

    local procedure SaveResponseToFile(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; FileNamePart_P: Text; ResponseText_P: BigText; MsgType_P: Text) FileName_R: Text
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        TempBlob: Codeunit "Temp Blob";
        XmlDocument_L: XmlDocument;
        InStream_L: InStream;
        OutStream_L: OutStream;
        LabelFileName_L: Text;
        ErrorMsg_L: Text;
        FileAlreadyExistsErr: Label 'File already exists.\\%1', Comment = '%1';
    begin
        FileName_R := '';
        SalSetup_PT.TestField("FedEx Archive Response");
        FileName_R := SalMgt_LC.GetFileName(SalMgt_LC.GetSalUrl(SalSetup_PT."FedEx Archive Response"), FileNamePart_P, '', true);

        case MsgType_P of
            'createShipment':
                LabelFileName_L := FileName_R;
        end;

        FileName_R := FileName_R + '.' + GetFileExt(SalSetup_PT);
        TempBlob.CreateOutStream(OutStream_L);

        SalMgt_LC.DelFromBigText('soap:', ResponseText_P);
        SalMgt_LC.DelFromBigText('env:', ResponseText_P);
        ResponseText_P.Write(OutStream_L);
        case MsgType_P of
            'createShipment': // im XML nach Sendungsverfolungsnr. und Label suchen
                begin
                    TempBlob.CreateInStream(InStream_L);
                    XmlDocument_L := XmlDocument.Create();
                    XmlDocument.ReadFrom(InStream_L, XmlDocument_L);

                    TempSalLine_GTT.Reset();
                    TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
                    TempSalLine_GTT.FindSet(true);
                    GetRespValues_CreateShipment(XmlDocument_L, SalSetup_PT, LabelFileName_L, ErrorMsg_L);
                end;
        end;

        if ErrorMsg_L <> '' then
            Error(ErrorMsg_L);
    end;

    local procedure GetRespValues_GetLabel(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text)
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNode_L: XmlNode;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        xPath_L := '//shipmentNumber[text()=''' + TempSalLine_GTT."Request - Shipment Number" + ''']/following::Labelurl[1]';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNode_L) then begin
            TempSalLine_GTT."Label Url" := XmlNode_L.AsXmlElement().InnerText();
            TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."FedEx Label File Type");
            //  SalMgt_LC.DownloadFile(SalLine_GTT."Label Url",SalLine_GTT."Label Path");
            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT, TempSalLine_GTT."Label Path",
                                    '',
                                    SalSetup_PT."FedEx Label File Type",
                                    SalSetup_PT."Interface Type"::FedEx, false);
        end else
            Message(NodeNotFoundErr, 'Labelurl');
        TempSalLine_GTT.Modify();
    end;

    local procedure GetRespValues_CreateShipment(var XmlDocument_P: XmlDocument; SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; LabelFileName_P: Text; var ErrorMsg_P: Text): Boolean
    var
        TempBETFNShpgAgtLblBufLn: Record "BET FN Shpg Agt Lbl Buf Ln" temporary;
        TempBlob: Codeunit "Temp Blob";
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
        XmlNamespaceManager_L: XmlNamespaceManager;
        XmlNode_L: XmlNode;
        OutStream: OutStream;
        xPath_L: Text;
        NodeNotFoundErr: Label 'Node %1 not found.', Comment = '%1';
    begin
        ErrorMsg_P := '';

        XmlNamespaceManager_L.AddNamespace('fx', 'http://FedEx.com/ws/ship/v23');

        // beterna BS BA 01.10.20..
        xPath_L := '//fx:HighestSeverity';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNamespaceManager_L, XmlNode_L) then begin
            if XmlNode_L.AsXmlElement().InnerText() = 'ERROR' then begin
                xPath_L := '//fx:Message';
                if XmlDocument_P.SelectSingleNode(xPath_L, XmlNamespaceManager_L, XmlNode_L) then
                    ErrorMsg_P := XmlNode_L.AsXmlElement().InnerText()
                else
                    ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'Message');
                exit(ErrorMsg_P = '');
            end;
        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'HighestSeverity');
            exit(ErrorMsg_P = '');
        end;
        // ..beterna BS BA 01.10.20

        xPath_L := '//fx:JobId';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNamespaceManager_L, XmlNode_L) then
            TempSalLine_GTT."Response - Shipment Number" := XmlNode_L.AsXmlElement().InnerText()
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'JobId');
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//fx:TrackingNumber';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNamespaceManager_L, XmlNode_L) then
            TempSalLine_GTT."Response - Tracking-ID" := XmlNode_L.AsXmlElement().InnerText()
        else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'TrackingNumber');
            exit(ErrorMsg_P = '');
        end;

        xPath_L := '//fx:Image';
        if XmlDocument_P.SelectSingleNode(xPath_L, XmlNamespaceManager_L, XmlNode_L) then begin
            if TempSalLine_GTT."Response - Tracking-ID" <> '' then
                TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '_' + TempBETFNShpgAgtLblBufLn."Response - Tracking-ID" + '.' + Format(SalSetup_PT."FedEx Label File Type")
            else
                TempSalLine_GTT."Label Path" := LabelFileName_P + Format(TempSalLine_GTT."Line No.") + '.' + Format(SalSetup_PT."FedEx Label File Type");

            Clear(TempBlob);
            TempBlob.CreateOutStream(OutStream);
            OutStream.WriteText(XmlNode_L.AsXmlElement().InnerText());
            SalMgt_LC.Base64ToFile(TempBlob, TempSalLine_GTT."Label Path", SalSetup_PT."FedEx Label File Type" = SalSetup_PT."FedEx Label File Type"::GIF);
            if TempSalHeader_GTT."Print Label" then
                SalMgt_LC.PrintFile(SalSetup_PT,
                                    TempSalLine_GTT."Label Path",
                                    '',
                                    SalSetup_PT."FedEx Label File Type",
                                    SalSetup_PT."Interface Type"::FedEx, false);

        end else begin
            ErrorMsg_P := StrSubstNo(NodeNotFoundErr, 'Image');
            exit(ErrorMsg_P = '');
        end;

        TempSalLine_GTT.Modify();
        exit(true);
    end;

    #endregion

    #region Misc

    local procedure GetSetup(var SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"; var URL_P: Text)
    var
        ShipAgLabelURL_LT: Record "BET FN Shpg Agt Lbl URL";
    begin
        Clear(URL_P);

        SalSetup_PT.Get();

        if SalSetup_PT."FedEx Test Mode" then begin
            SalSetup_PT.TestField("FedEx Test Account Number");
            SalSetup_PT.TestField("FedEx Test Meter Number");
            //SalSetup_PT.TestField("FedEx Test Office Int. ID"); // beterna BS BA 21.10.20
            SalSetup_PT.TestField("FedEx Test Password");
            //  SalSetup_PT.TestField("FedEx Test Product ID");   // beterna BS BA 21.10.20
            //  SalSetup_PT.TestField("FedEx Test Product Version"); // beterna BS BA 21.10.20
            SalSetup_PT.TestField("FedEx Developer Test Key");
            SalSetup_PT.TestField("FedEx Test URL");

            SalSetup_PT."FedEx Account Number" := SalSetup_PT."FedEx Test Account Number";
            SalSetup_PT."FedEx Meter Number" := SalSetup_PT."FedEx Test Meter Number";
            SalSetup_PT."FedEx Office Integrator ID" := SalSetup_PT."FedEx Test Office Int. ID";
            SalSetup_PT."FedEx Password" := SalSetup_PT."FedEx Test Password";
            SalSetup_PT."FedEx Product ID" := SalSetup_PT."FedEx Test Product ID";
            SalSetup_PT."FedEx Product Version" := SalSetup_PT."FedEx Test Product Version";
            SalSetup_PT."FedEx Key" := SalSetup_PT."FedEx Developer Test Key";
            SalSetup_PT."FedEx URL" := SalSetup_PT."FedEx Test URL";
        end;

        SalSetup_PT.TestField("FedEx Archive Request");
        SalSetup_PT.TestField("FedEx Archive Response");
        SalSetup_PT.TestField("FedEx Account Number");
        SalSetup_PT.TestField("FedEx Meter Number");
        //SalSetup_PT.TestField("FedEx Office Integrator ID"); // beterna BS BA 21.10.20
        SalSetup_PT.TestField("FedEx Password");
        // SalSetup_PT.TestField("FedEx Product ID"); // beterna BS BA 21.10.20
        // SalSetup_PT.TestField("FedEx Product Version"); // beterna BS BA 21.10.20
        SalSetup_PT.TestField("FedEx Key");
        SalSetup_PT.TestField("FedEx URL");

        ShipAgLabelURL_LT.Get(SalSetup_PT."FedEx URL");
        URL_P := ShipAgLabelURL_LT.Url;
    end;

    local procedure GetGLSetup()
    begin
        if not GLSet_G then
            GLSetup_GT.Get();
        GLSet_G := true;
    end;

    local procedure GetFileExt(SalSetup_PT: Record "BET FN Shipping Agt Lbl Setup"): Text
    begin
        exit('xml');
    end;

    local procedure GetDate(Date_P: Date): Text
    var
        DateTime_L: DateTime;
        String_L: Text;
        Pos1_L: Integer;
        Pos2_L: Integer;
        Time_L: Time;
        Zone_L: Decimal;
    begin
        DateTime_L := CurrentDateTime();
        DateTime_L := RoundDateTime(DateTime_L);
        String_L := Format(DateTime_L, 0, 9);
        Pos1_L := StrPos(String_L, 'T');
        Pos2_L := StrPos(String_L, 'Z');
        String_L := CopyStr(String_L, Pos1_L + 1, Pos2_L - Pos1_L - 1);
        Evaluate(Time_L, String_L);
        Zone_L := Round((Time() - Time_L) / 3600000, 1);
        Evaluate(Time_L, Format(Zone_L));
        if Zone_L >= 0 then
            exit(Format(Date_P, 0, '<Year4>-<Month,2>-<Day,2>') + 'T' + Format(Time()) + '+' + Format(Time_L, 0, '<Hours24,2><Filler Character,0>:<Minutes,2>'));
    end;

    local procedure GetPhoneNo(PhoneNo_P: Text[30]): Text
    var
        StartTag_L: Integer;
    begin
        StartTag_L := StrPos(PhoneNo_P, ' ');
        while StartTag_L <> 0 do begin
            PhoneNo_P := DelStr(PhoneNo_P, StartTag_L, 1);
            StartTag_L := StrPos(PhoneNo_P, ' ');
        end;

        StartTag_L := StrPos(PhoneNo_P, '+');
        while StartTag_L <> 0 do begin
            PhoneNo_P := DelStr(PhoneNo_P, StartTag_L, 1);
            if StartTag_L = 1 then
                PhoneNo_P := '0' + PhoneNo_P;
            StartTag_L := StrPos(PhoneNo_P, '+');
        end;

        StartTag_L := StrPos(PhoneNo_P, '(');
        while StartTag_L <> 0 do begin
            PhoneNo_P := DelStr(PhoneNo_P, StartTag_L, 1);
            StartTag_L := StrPos(PhoneNo_P, '(');
        end;

        StartTag_L := StrPos(PhoneNo_P, ')');
        while StartTag_L <> 0 do begin
            PhoneNo_P := DelStr(PhoneNo_P, StartTag_L, 1);
            StartTag_L := StrPos(PhoneNo_P, ')');
        end;

        StartTag_L := StrPos(PhoneNo_P, '-');
        while StartTag_L <> 0 do begin
            PhoneNo_P := DelStr(PhoneNo_P, StartTag_L, 1);
            StartTag_L := StrPos(PhoneNo_P, '-');
        end;

        StartTag_L := StrPos(PhoneNo_P, '/');
        while StartTag_L <> 0 do begin
            PhoneNo_P := DelStr(PhoneNo_P, StartTag_L, 1);
            StartTag_L := StrPos(PhoneNo_P, '/');
        end;
        exit(PhoneNo_P);
    end;

    local procedure GetCustomsValue(var Currency_P: Code[10]; var Amount_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        PackageLine_LT: Record "BET FN Package Line";
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        Currency_P := '';
        Amount_P := 0;
        TempSalLine_GTT.Reset();
        TempSalLine_GTT.SetRange("Entry No.", TempSalHeader_GTT."Entry No.");
        TempSalLine_GTT.FindSet();
        repeat
            case TempSalLine_GTT."Source Document" of
                TempSalLine_GTT."Source Document"::Package:
                    begin
                        PackageLine_LT.Reset();
                        PackageLine_LT.SetRange("Document No.", TempSalLine_GTT."Source No.");
                        if PackageLine_LT.FindSet() then begin
                            repeat
                                SalesLine_LT.Get(PackageLine_LT."Source Document", PackageLine_LT."Source No.", PackageLine_LT."Source Line No.");
                                Amount_P += PackageLine_LT.Quantity * SalesLine_LT."Unit Price";
                                if (Currency_P = '') and (SalesLine_LT."Currency Code" <> '') then
                                    Currency_P := SalesLine_LT."Currency Code";
                            until PackageLine_LT.Next() = 0;
                        end;
                    end;
                TempSalLine_GTT."Source Document"::"Pack. Archive":
                    begin
                        PackageLineArchive_LT.Reset();
                        PackageLineArchive_LT.SetRange("Document No.", TempSalLine_GTT."Source No.");
                        if PackageLineArchive_LT.FindSet() then begin
                            repeat
                                SalesLine_LT.Get(PackageLineArchive_LT."Source Document", PackageLineArchive_LT."Source No.", PackageLineArchive_LT."Source Line No.");
                                Amount_P += PackageLineArchive_LT.Quantity * SalesLine_LT."Unit Price";
                                if (Currency_P = '') and (SalesLine_LT."Currency Code" <> '') then
                                    Currency_P := SalesLine_LT."Currency Code";
                            until PackageLineArchive_LT.Next() = 0;
                        end;
                    end;
                TempSalLine_GTT."Source Document"::"Pst. Whse. Shipment":
                    begin
                        PostedWhseShipmentLine_LT.Reset();
                        PostedWhseShipmentLine_LT.SetRange("No.", TempSalLine_GTT."Source No.");
                        PostedWhseShipmentLine_LT.CalcSums("BET FN Amount");
                        Amount_P += PostedWhseShipmentLine_LT."BET FN Amount";
                        PostedWhseShipmentLine_LT.SetFilter("BET FN Currency Code", '<>%1', '');
                        if Currency_P = '' then
                            if PostedWhseShipmentLine_LT.FindFirst() then
                                Currency_P := WarehouseShipmentLine_LT."BET FN Currency Code";
                    end;
                TempSalLine_GTT."Source Document"::"Whse. Shipment":
                    begin
                        WarehouseShipmentLine_LT.Reset();
                        WarehouseShipmentLine_LT.SetRange("No.", TempSalLine_GTT."Source No.");
                        WarehouseShipmentLine_LT.CalcSums("BET FN Amount");
                        Amount_P += WarehouseShipmentLine_LT."BET FN Amount";
                        WarehouseShipmentLine_LT.SetFilter("BET FN Currency Code", '<>%1', '');
                        if Currency_P = '' then
                            if WarehouseShipmentLine_LT.FindFirst() then
                                Currency_P := WarehouseShipmentLine_LT."BET FN Currency Code";
                    end;
                TempSalLine_GTT."Source Document"::"Sales Order", TempSalLine_GTT."Source Document"::"Sales Return Order":
                    begin
                        SalesLine_LT.Reset();
                        case TempSalLine_GTT."Source Document" of
                            TempSalLine_GTT."Source Document"::"Sales Order":
                                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                            TempSalLine_GTT."Source Document"::"Sales Return Order":
                                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::"Return Order");
                        end;
                        SalesLine_LT.SetRange("Document No.", TempSalLine_GTT."Source No.");
                        SalesLine_LT.CalcSums("Line Amount");
                        Amount_P += SalesLine_LT."Line Amount";
                        SalesLine_LT.SetFilter("Currency Code", '<>%1', '');
                        if Currency_P = '' then
                            if SalesLine_LT.FindFirst() then
                                Currency_P := SalesLine_LT."Currency Code"
                    end;
            end;
        until TempSalLine_GTT.Next() = 0;
        GetGLSetup();
        if Currency_P = '' then
            Currency_P := GLSetup_GT."LCY Code";
    end;

    local procedure CopyLabelBufferToGlobal(var TempSalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var TempSalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        TempSalHeader_GTT.Reset();
        TempSalHeader_GTT.DeleteAll();
        TempSalLine_GTT.Reset();
        TempSalLine_GTT.DeleteAll();

        TempSalHeader_PTT.Reset();
        if TempSalHeader_PTT.FindSet() then
            repeat
                TempSalHeader_GTT.Init();
                TempSalHeader_GTT := TempSalHeader_PTT;
                TempSalHeader_GTT.Insert();
            until TempSalHeader_PTT.Next() = 0;

        TempSalLine_PTT.Reset();
        if TempSalLine_PTT.FindSet() then
            repeat
                TempSalLine_GTT.Init();
                TempSalLine_GTT := TempSalLine_PTT;
                TempSalLine_GTT.Insert();
            until TempSalLine_PTT.Next() = 0;
    end;

    procedure GetResponseLabelBuffer(var TempSalHeader_PTT: Record "BET FN Shpg Agt Lbl Buf Hdr" temporary; var TempSalLine_PTT: Record "BET FN Shpg Agt Lbl Buf Ln" temporary)
    begin
        TempSalHeader_PTT.Reset();
        TempSalHeader_PTT.DeleteAll();
        TempSalLine_PTT.Reset();
        TempSalLine_PTT.DeleteAll();

        TempSalHeader_GTT.Reset();
        if TempSalHeader_GTT.FindSet() then
            repeat
                TempSalHeader_PTT.Init();
                TempSalHeader_PTT := TempSalHeader_GTT;
                TempSalHeader_PTT.Insert();
            until TempSalHeader_GTT.Next() = 0;

        TempSalLine_GTT.Reset();
        if TempSalLine_GTT.FindSet() then
            repeat
                TempSalLine_PTT.Init();
                TempSalLine_PTT := TempSalLine_GTT;
                TempSalLine_PTT.Insert();
            until TempSalLine_GTT.Next() = 0;
    end;

    #endregion

    [IntegrationEvent(false, false)]
    local procedure OnCreateRequest_CreateShipmentBeforeContactHandling(var TempBuffer_PTT: record "BET FN Shpg Agt Lbl XML Buf"; Contact_PT: Record Contact; var IsHandled_P: Boolean)
    begin
    end;
}

