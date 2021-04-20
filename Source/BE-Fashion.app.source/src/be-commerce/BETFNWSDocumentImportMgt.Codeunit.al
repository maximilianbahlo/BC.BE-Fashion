/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407552 "BET FN WS Document Import Mgt"
{
    // Fashion [be-commerce]
    // 
    // ####Im Projekt zu klärende Felder###TODO
    //   Customer_LT.Address Part 1 --> Easybox?
    //   Customer_LT.Address Part 2
    //   Customer_LT.Salutation
    //   Customer_LT."Sent to Webshop"
    //   Customer_LT."Created from Webshop"
    //   ShipToAdress_LT.Address Part 1 --> Easybox?
    //   ShipToAdress_LT.Address Part 2
    //   ShipToAdress_LT.Salutation
    //   SalesHeader_PT.TXID -->Transaktionsnr.
    //   Gastauftrag --> für die Verwendung der Kunden im Marketing
    // 
    // TODO Reservierung --> welches Lager soll hier verwendet werden
    // TODO ExtendedWebshopOrderCheck --> Div. Felder + Auftruf in CU414 wenn ManualRelease
    // BEDAV SF 17.04.15 Div. Checks etc., Zuteilen, WA Freigeben
    // BEDAV SF 27.04.15 Check Import deac.
    // BEDAV SF 02.09.15 Validierung bill to Customer vorgezogen
    // BEDAV SF 07.09.15 Erw. Zeilentyp 7-->Textpositionen
    // BEDAV HW 27.10.15 ID(564) Anp. CreateOrderHeader
    // BEDAV USC 02.11.15 Filterbefehle in Fkt. CheckShippingAddress korrigiert, da sonst immer eine neue Lieferadresse eingetragen wird, Bestehende wurden nicht gefunden (ID 568)
    // BEDAV SF 15.02.16 falscher Funktionsaufruf in fkt. CreateChargeFreightCostSlsOrd, in fkt. CreateOrderLines Findset nach SetFilter platziert
    // BEDAV SF 16.02.16 Anp. Whse. Shipment Date Kopf / Zeilen
    // BEDAV SF 16.02.16 Prüfung ob Lieferadresse geändert werden darf  , neue fkt. ChangedFieldsOnShipTo
    // BEDAV SF 16.02.16 CheckWebshopOrderLinesSmall --> Alle Zeilen werden geprüft  --> AM ANFANG   --> Wenn genutzt, dann Verfügbarkeit anpassen
    // BEDAV SF 19.02.16 Kennzeichen Pro Auftrag ein WA
    // BEDAV SF 01.03.16 Frachtkosten
    // BEDAV SF 10.03.16 Im Stapel (aus Übersicht) Webshopverarbeitung anstoßen
    // beterna CLI 05.11.2018 #1084 Anpassung Errortexte
    // beterna CLI 05.08.19 Funktionsaufruf angepasst
    // beterna CLI 06.09.19 #1347 Parameterreihenfolge für Funktionsaufruf in Fkt. CreatePaymentCostSlsOrd korrigiert


    trigger OnRun()
    begin
        ImportWebshopDocuments();
    end;

    var
        TextTxt: Label '%1 %2', Comment = '%1 %2';

    [Scope('OnPrem')]
    procedure ImportWebshopDocuments()
    var
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
    begin
        // Aufträge / Reklamationen importieren
        WebshopDocumentHeader_LT.Reset();
        WebshopDocumentHeader_LT.SetCurrentKey("Document created", "Has Error");
        WebshopDocumentHeader_LT.SetRange("Document created", false);
        WebshopDocumentHeader_LT.SetRange("Has Error", false);

        if not WebshopDocumentHeader_LT.FindSet(true, false) then
            exit;

        repeat
            if WebshopDocumentHeader_LT.Skip then
                ArchiveWebshopDocument(WebshopDocumentHeader_LT)
            else
                ImportWebshopDocument(WebshopDocumentHeader_LT);

            Commit();
        until WebshopDocumentHeader_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure ImportWebshopDocument(WebshopDocumentHeader_PT: Record "BET FN WS Document Header")
    var
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
        OldVersionLbl: Label 'Old Version.';
    begin
        // Definierte Ordertypen prüfen

        if WebshopDocumentHeader_PT.Skip then begin
            if GuiAllowed() then
                Message(OldVersionLbl);
            exit;
        end;

        if CheckOrderTypes(WebshopDocumentHeader_PT) then
            case WebshopDocumentHeader_PT."Order Type" of
                1:
                    ImportWebshopOrder(WebshopDocumentHeader_PT);  // Auftrag
                2:
                    ImportWebshopReturn(WebshopDocumentHeader_PT);  // Reklamation
                3:
                    ImportWebshopReservation(WebshopDocumentHeader_PT);  // Reservierung
            end;

        WebshopChangeMgt_LC.CreateQueue_UpdateWebDocProcessed(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.webshopChannel);
    end;

    [Scope('OnPrem')]
    procedure ImportWebshopOrder(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
        WebshopChannel_LT: Record "BET FN WS Channel";
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        // Auftrag vom Shop prüfen und übernehmen
        if CheckWebshopOrder(WebshopDocumentHeader_PT) then begin
            CheckCustomer(WebshopDocumentHeader_PT);

            CreateOrderHeader(WebshopDocumentHeader_PT, SalesHeader_LT);

            CreateOrderLines(WebshopDocumentHeader_PT, SalesHeader_LT);

            SalesHeader_LT.Find('=');

            // Auftrag freigeben
            WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");
            if WebshopChannel_LT."Release Document" then
                ReleaseSalesDocument_LC.PerformManualRelease(SalesHeader_LT);

            WebshopDocumentHeader_PT."Document Creation Time" := Time();
            WebshopDocumentHeader_PT."Document Creation Date" := WorkDate();
            WebshopDocumentHeader_PT."Document Type" := SalesHeader_LT."Document Type";
            WebshopDocumentHeader_PT."Document No." := SalesHeader_LT."No.";
            WebshopDocumentHeader_PT."Document created" := true;
            WebshopDocumentHeader_PT.Modify();

            // if not WebshopDocumentHeader_PT."Test Order" then begin
            //     /*
            //     //Wenn gewünscht, kann bei direkter Rechnung, diese sofort gebucht werden
            //     IF SalesHeader_LT."Document Type"  = SalesHeader_LT."Document Type" :: Invoice then begin
            //       Clear(SalesPost_LC);
            //       SalesPost_LC.Run(SalesHeader_LT);
            //     end;
            //     */
            // end;

            // zum Schluss archivieren
            ArchiveWebshopDocument(WebshopDocumentHeader_PT);

            //BEDAV SF 17.04.15...
            // Zuteilen und WA erzeugen wenn eingerichtet
            WebshopChannel_LT.Get(SalesHeader_LT."BET FN WS Channel Code");
            if not WebshopDocumentHeader_PT."Test Order" then
                if WebshopChannel_LT."Allocate Orders" then begin
                    Clear(PickingProposalMgt_LC);
                    PickingProposalMgt_LC.CreatePickingPropFromSalesOrder(SalesHeader_LT, false, WebshopChannel_LT."Release Warehouse Shipment", false);  // ShowWhseShipment,ReleaseWhsShipment,AskConfirm
                end;
            exit(true);
            //BEDAV SF 17.04.15...
        end;

        exit(false);

    end;

    [Scope('OnPrem')]
    procedure ImportWebshopReturn(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // Reklamation vom Shop prüfen und übernehmen
        if CheckWebshopReturn(WebshopDocumentHeader_PT) then begin

            CreateReturnHeader(WebshopDocumentHeader_PT, SalesHeader_LT);

            CreateReturnLines(WebshopDocumentHeader_PT, SalesHeader_LT);

            SalesHeader_LT.Find('=');

            // Auftrag freigeben
            /* Kein Release möglich, da Reklamationsgrund noch leer!
            if not WebshopDocumentHeader_PT."Test Order"  THEN
              ReleaseSalesDocument_LC.Run(SalesHeader_LT);
            */

            WebshopDocumentHeader_PT."Document Creation Time" := Time();
            WebshopDocumentHeader_PT."Document Creation Date" := WorkDate();
            WebshopDocumentHeader_PT."Document Type" := SalesHeader_LT."Document Type";
            WebshopDocumentHeader_PT."Document No." := SalesHeader_LT."No.";
            WebshopDocumentHeader_PT."Document created" := true;
            WebshopDocumentHeader_PT.Modify();

            // zum Schluss archivieren
            ArchiveWebshopDocument(WebshopDocumentHeader_PT);
            exit(true);
        end;

        exit(false);

    end;

    [Scope('OnPrem')]
    procedure ImportWebshopReservation(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // Reservierung vom Shop prüfen und übernehmen
        if CheckWebshopReservation(WebshopDocumentHeader_PT) then begin
            CheckCustomer(WebshopDocumentHeader_PT);

            CreateReservationTransferLines(WebshopDocumentHeader_PT);

            Clear(TransferHeader_LT);
            TransferHeader_LT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);
            // TODO TransferHeader_LT.SetRange("Webshop Cahnnel",WebshopDocumentHeader_PT."Webshop Channel")
            TransferHeader_LT.SetRange("BET FN Source Type", Database::"BET FN WS Document Header Arch");
            TransferHeader_LT.SetRange("BET FN Source Subtype", WebshopDocumentHeader_PT."Document Type"::Reservation);
            TransferHeader_LT.SetRange("BET FN Source No", WebshopDocumentHeader_PT."No.");
            TransferHeader_LT.FindSet(true, false);  // muss mindestens einer sein
            repeat
            // Umlagerungen Freigeben
            // if not WebshopDocumentHeader_PT."Test Order"  THEN
            //  Clear(WhseTransferRelease_LC);
            //  WhseTransferRelease_LC.Release(TransferHeader_LT);

            until TransferHeader_LT.Next() = 0;

            WebshopDocumentHeader_PT."Document Creation Time" := Time();
            WebshopDocumentHeader_PT."Document Creation Date" := WorkDate();
            WebshopDocumentHeader_PT."Document Type" := WebshopDocumentHeader_PT."Document Type"::Reservation;
            // TODO WebshopDocumentHeader_PT."Document No." := SalesHeader_LT."No.";
            WebshopDocumentHeader_PT."Document created" := true;
            WebshopDocumentHeader_PT.Modify();

            // if not WebshopDocumentHeader_PT."Test Order" then begin
            /*
            // TODO --> was kann hier geschehen
            */
            // end;

            // zum Schluss archivieren
            ArchiveWebshopDocument(WebshopDocumentHeader_PT);
            exit(true);
        end;

        exit(false);

    end;

    [Scope('OnPrem')]
    procedure BatchImportWebshopDocument(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; AskConfirm_P: Boolean)
    var
        NoFilterValuesErr: Label 'Please enter filter values.';
        CancelledByUserErr: Label 'Canceled by User.';
        StartProcessQst: Label 'Do you want start process for this Documents (No. of %1)?\Continue?', Comment = '%1';
    begin
        //BEDAV SF 10.03.16
        if WebshopDocumentHeader_PT.GetFilters() = '' then
            Error(NoFilterValuesErr);

        if AskConfirm_P then
            if not Confirm(StartProcessQst, true, WebshopDocumentHeader_PT.Count()) then
                Error(CancelledByUserErr);

        WebshopDocumentHeader_PT.FindSet();
        repeat
            ImportWebshopDocument(WebshopDocumentHeader_PT);
        until WebshopDocumentHeader_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckOrderTypes(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    begin
        // Prüfung der definierten Order Typen!
        WebshopDocumentHeader_PT."Has Error" := false;
        WebshopDocumentHeader_PT.Warning := false;
        WebshopDocumentHeader_PT."Error Text" := '';

        if not Evaluate(WebshopDocumentHeader_PT."Order Type", WebshopDocumentHeader_PT.orderType) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(orderType), false);
            exit(false);
        end;

        case WebshopDocumentHeader_PT."Order Type" of
            1:
                WebshopDocumentHeader_PT."Document Type" := WebshopDocumentHeader_PT."Document Type"::Order;
            2:
                WebshopDocumentHeader_PT."Document Type" := WebshopDocumentHeader_PT."Document Type"::"Return Order";
            3:
                WebshopDocumentHeader_PT."Document Type" := WebshopDocumentHeader_PT."Document Type"::Reservation;
            else begin
                    WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("Order Type"), false);
                    exit(false);
                end;
        end;
        WebshopDocumentHeader_PT.Modify();
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckWebshopOrder(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopContact_LT: Record "BET FN WS Contact";
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        WebshopDocumentLineCheck_LT: Record "BET FN WS Document Line";
        WebshopPaymentID_LT: Record "BET FN WS Payment ID";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopSetup_LT: Record "BET FN WS Setup";
        WebshopShippingAgentID_LT: Record "BET FN WS Shipping Agent ID";
        Contact_LT: Record Contact;
        Customer_LT: Record Customer;
        Language_LT: Record Language;
        BETFNWSContactImportMgt: Codeunit "BET FN WS Contact Import Mgt";
        CodeValue_L: Code[10];
        CalcDate_L: Date;
        DateBuffer_L: Date;
        MustBeGreaterErr: Label '%1 > %2', Comment = '%1 %2';
        ChangedValuesOnContactNotAllowedErr: Label 'Changed Values on Contact are not allowed.';
        ChangedValuesOnShipToAddressNotAllowedErr: Label 'Changed Values on Ship-to Adress are not allowed.';
        CouponCashingTooHighErr: Label 'Coupon cashing to high.';
        CreateNewContactNotAllowedErr: Label 'Create New Contact not allowed.';
        ErrorInLinesErr: Label 'Error in Lines';
        FreightChargeInHeaderAndLineErr: Label 'Freight Charge in Header and Line.';
        IncorrectContactChangesErr: Label 'incorrect contact changes exist for contact %1.', Comment = '%1';
        LineTotalDoesNotMatchHeaderAmountErr: Label 'Line total does not match header amount.';
        NoOrderDateAvailableErr: Label 'No order date available.';
        NotProcessedContactChangesExistErr: Label 'not processed contact changes exist for contact %1.', Comment = '%1';
        OrderDateMustNotBeLessThanErr: Label 'Order date %1 must not be less than %2.', Comment = '%1 %2';
        OrderNoCannotBeProcessedErr: Label 'Order number %1 can not be processed. Actual start is Order number %2.', Comment = '%1 %2';
        PaymentCostsInHeaderAndLineErr: Label 'Payment Costs in Header and Line.';
        PaymentTypeSetupIncompleteErr: Label 'Payment Type Setup is incomplete';
        SetupIsNotCorrectErr: Label 'Setup for Country/Region %1 and Webshop Channel %2 not correct.', Comment = '%1 %2';
        SetupDoesNotExistErr: Label 'Setup for Country/Region %1 and Webshop Channel %2 not exists.', Comment = '%1 %2';
        SubtotalDoesNotMatchHeaderAmountErr: Label 'Sub total does not match header amount.';
        TimeBuffer_L: Time;
    begin
        // importierte Daten prüfen
        WebshopDocumentHeader_PT."Has Error" := false;
        WebshopDocumentHeader_PT.Warning := false;
        WebshopDocumentHeader_PT."Error Text" := '';

        WebshopSetup_LT.Get();

        // Webshopkanal mit div. Eigenschaften
        if not WebshopChannel_LT.Get(WebshopDocumentHeader_PT.webshopChannel) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(webshopChannel), false);
            exit(false);
        end;

        //BEDAV SF 27.04.15...
        if WebshopChannel_LT."Import deactivate" then begin
            WriteError(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Import deactivate"), false);
            exit(false);
        end;
        //...BEDAV SF 27.04.15

        //BEDAV SF 17.04.15...
        if WebshopChannel_LT."Check Start With Document No." <> '' then begin
            if WebshopDocumentHeader_PT.orderId < WebshopChannel_LT."Check Start With Document No." then begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(OrderNoCannotBeProcessedErr, WebshopDocumentHeader_PT.orderId, WebshopChannel_LT."Check Start With Document No."), false);
                exit(false);
            end;
        end;

        if not EvaluateDateTime(DateBuffer_L, TimeBuffer_L, WebshopDocumentHeader_PT.orderDate) then begin
            WriteError(WebshopDocumentHeader_PT, NoOrderDateAvailableErr, false);
            exit(false);
        end;

        if Format(WebshopChannel_LT."Doc.Date Retroactive to read") <> '' then begin
            CalcDate_L := CalcDate(WebshopChannel_LT."Doc.Date Retroactive to read", WorkDate());
            if DateBuffer_L < CalcDate_L then begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(OrderDateMustNotBeLessThanErr, DateBuffer_L, CalcDate_L), false);
                exit(false);
            end;
        end;

        //...BEDAV SF 17.04.15

        WebshopDocumentHeader_PT."Webshop Channel Code" := WebshopDocumentHeader_PT.webshopChannel;

        //BEDAV SF 16.02.16...
        if not CheckWebshopOrderLinesSmall(WebshopDocumentHeader_PT) then begin
            WriteError(WebshopDocumentHeader_PT, ErrorInLinesErr, false);
            exit(false);
        end;
        //...BEDAV SF 16.02.16

        if WebshopChannel_LT."Sales Location Code Webshop" = '' then begin
            WriteError(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Sales Location Code Webshop"), false);
            exit(false);
        end;
        if (WebshopChannel_LT."Order Type Webshop" = '') and (WebshopSetup_LT."Order Type Webshop" = '') then begin
            WriteError(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Order Type Webshop"), false);
            exit(false);
        end;
        // Auftragsnummer
        if not Evaluate(WebshopDocumentHeader_PT."Document No.", WebshopDocumentHeader_PT.orderId) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("Document No."), false);
            exit(false);
        end;
        if not CheckOrderNo(WebshopDocumentHeader_PT) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(orderId), false);
            exit(false);
        end;
        // Sprache
        if not Language_LT.Get(WebshopDocumentHeader_PT.language) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(language), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Language Code" := WebshopDocumentHeader_PT.language;


        if not Evaluate(WebshopDocumentHeader_PT."Test Order", WebshopDocumentHeader_PT.testOrder) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(testOrder), false);
            exit(false);
        end;

        if not Evaluate(WebshopDocumentHeader_PT."registered Customer", WebshopDocumentHeader_PT.registeredCustomer) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(registeredCustomer), false);
            exit(false);
        end;

        if not EvaluateDateTime(WebshopDocumentHeader_PT."Order Date", WebshopDocumentHeader_PT."Order Time", WebshopDocumentHeader_PT.orderDate) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(orderDate), false);
            exit(false);
        end;

        //BEDAV SF 16.02.16...
        if WebshopDocumentHeader_PT.warhouseShipmentDate <> '' then begin
            if not EvaluateDateTime(WebshopDocumentHeader_PT."Warhouse Shipment Date", TimeBuffer_L, WebshopDocumentHeader_PT.warhouseShipmentDate) then begin
                WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(warhouseShipmentDate), false);
                exit(false);
            end;

            if WebshopDocumentHeader_PT."Order Date" > WebshopDocumentHeader_PT."Warhouse Shipment Date" then begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(MustBeGreaterErr, WebshopDocumentHeader_PT.FieldCaption("Order Date"), WebshopDocumentHeader_PT.FieldCaption("Warhouse Shipment Date")), false);
                exit(false);
            end;
        end;
        //...BEDAV SF 16.02.16

        // Währung bereits hier prüfen, da in EvaluateValue ein gültiger Währungscode gebraucht wird
        if not EvaluateCurrency(WebshopDocumentHeader_PT.currency, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(currency), false);
            exit(false);
        end;

        // Kontakt prüfen Sell to !!
        if (WebshopDocumentHeader_PT.contactNo = '') or not Contact_LT.Get(WebshopDocumentHeader_PT.contactNo) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(contactNo), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Contact No." := Contact_LT."No.";

        // Importcontainer Kontakte prüfen
        Clear(WebshopContact_LT);
        WebshopContact_LT.SetCurrentKey("Has Error", "Contact Created", Skip);
        WebshopContact_LT.SetRange(Skip, false);
        WebshopContact_LT.SetRange("Contact Created", false);
        WebshopContact_LT.SetRange(contactNo, WebshopDocumentHeader_PT.contactNo);
        if WebshopContact_LT.FindLast() then
            if WebshopContact_LT."Has Error" then begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(IncorrectContactChangesErr, WebshopDocumentHeader_PT.contactNo), false);
                exit(false);
            end else begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(NotProcessedContactChangesExistErr, WebshopDocumentHeader_PT.contactNo), false);
                exit(false);
            end;

        // Debitor prüfen ...
        if WebshopDocumentHeader_PT.customerNo <> '' then begin   // wenn der Shop einen Debitor liefert, muss dieser existieren
            if not Customer_LT.Get(WebshopDocumentHeader_PT.customerNo) then begin
                WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(customerNo), false);
                exit(false);
            end;
        end else begin
            if not FindCustomerFromContact(Contact_LT, Customer_LT) then begin
                WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");
                if not WebshopChannel_LT."Allow Contact Modification" then begin
                    WriteError(WebshopDocumentHeader_PT, CreateNewContactNotAllowedErr, false);
                    exit(false);
                end else begin

                    // Kein Kunden gefunden, muss dieser angelegt werden!!!!
                    // // beterna CLI 05.08.19...xxx
                    // // Contact_LT.SetNoMessage_FN(true);
                    // Contact_LT.SetHideValidationDialog(true);
                    // // ...beterna CLI 05.08.19                    
                    // Contact_LT.CreateCustomer('');
                    Contact_LT.CreateCustomerFromTemplate(BETFNWSContactImportMgt.GetDefCustTemplCodeForWSChannel(WebshopDocumentHeader_PT."Webshop Channel Code"));
                    Contact_LT.Get(Contact_LT."No.");
                    if Contact_LT."BET FN Customer Number" = '' then begin
                        WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(customerNo), false);
                        exit(false);
                    end else
                        Customer_LT.Get(Contact_LT."BET FN Customer Number");
                end;
            end;

            WebshopDocumentHeader_PT.customerNo := Customer_LT."No.";
        end;
        WebshopDocumentHeader_PT."Customer No." := WebshopDocumentHeader_PT.customerNo;
        // ... Debitor prüfen

        if Customer_LT.Blocked <> Customer_LT.Blocked::" " then begin
            WriteError(WebshopDocumentHeader_PT, Customer_LT.FieldCaption(Blocked), false);
            exit(false);
        end;

        // Adresse Sell-to
        if (WebshopDocumentHeader_PT.name = '') or (StrLen(WebshopDocumentHeader_PT.name) > MaxStrLen(Customer_LT.Name)) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(name), false);
            exit(false);
        end;
        if WebshopDocumentHeader_PT.street = '' then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(street), false);
            exit(false);
        end;
        if (StrLen(WebshopDocumentHeader_PT.street + WebshopDocumentHeader_PT.housenumber) + 1) > MaxStrLen(Customer_LT.Address) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(street), false);
            exit(false);
        end;
        if (WebshopDocumentHeader_PT.zip = '') or (StrLen(WebshopDocumentHeader_PT.zip) > MaxStrLen(Customer_LT."Post Code")) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(zip), false);
            exit(false);
        end;
        if (WebshopDocumentHeader_PT.city = '') or (StrLen(WebshopDocumentHeader_PT.city) > MaxStrLen(Customer_LT.City)) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(city), false);
            exit(false);
        end;

        // Adresse Ship-to
        if (WebshopDocumentHeader_PT."name (Shipping)" = '') or (StrLen(WebshopDocumentHeader_PT."name (Shipping)") > MaxStrLen(Customer_LT.Name)) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("name (Shipping)"), false);
            exit(false);
        end;
        if WebshopDocumentHeader_PT."street (Shipping)" = '' then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("street (Shipping)"), false);
            exit(false);
        end;
        if (StrLen(WebshopDocumentHeader_PT."street (Shipping)" + WebshopDocumentHeader_PT."housenumber (Shipping)") + 1) > MaxStrLen(Customer_LT.Address) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("street (Shipping)"), false);
            exit(false);
        end;
        if (WebshopDocumentHeader_PT."zip (Shipping)" = '') or (StrLen(WebshopDocumentHeader_PT."zip (Shipping)") > MaxStrLen(Customer_LT."Post Code")) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("zip (Shipping)"), false);
            exit(false);
        end;
        if (WebshopDocumentHeader_PT."city (Shipping)" = '') or (StrLen(WebshopDocumentHeader_PT."city (Shipping)") > MaxStrLen(Customer_LT.City)) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("city (Shipping)"), false);
            exit(false);
        end;


        // Zusteller ...
        if not Evaluate(CodeValue_L, WebshopDocumentHeader_PT.shippingMethodId) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(shippingMethodId), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Shipping Method ID" := CodeValue_L;
        // zunächst mit Lieferland suchen, dann nur mit Shipping Method ID
        if WebshopShippingAgentID_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code", WebshopDocumentHeader_PT."Shipping Method ID", WebshopDocumentHeader_PT."Ship-to Country/Region Code") then begin
            WebshopDocumentHeader_PT."Shipping Agent Code" := WebshopShippingAgentID_LT."Shipping Agent Code";
            WebshopDocumentHeader_PT."Shipping Agent Service Code" := WebshopShippingAgentID_LT."Shipping Agent Service Code";
        end else
            if WebshopShippingAgentID_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code", WebshopDocumentHeader_PT."Shipping Method ID", '') then begin
                WebshopDocumentHeader_PT."Shipping Agent Code" := WebshopShippingAgentID_LT."Shipping Agent Code";
                WebshopDocumentHeader_PT."Shipping Agent Service Code" := WebshopShippingAgentID_LT."Shipping Agent Service Code";
            end else begin
                WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(shippingMethodId), false);
                exit(false);
            end;
        // ... Zusteller

        // Zahlart ...
        if not Evaluate(CodeValue_L, WebshopDocumentHeader_PT.paymentMethodId) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(paymentMethodId), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Payment Method ID" := CodeValue_L;
        if not WebshopPaymentID_LT.Get(WebshopDocumentHeader_PT."Payment Method ID", WebshopDocumentHeader_PT."Webshop Channel Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(paymentMethodId), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Payment Method Code" := WebshopPaymentID_LT."Payment Methode Code";
        if (WebshopDocumentHeader_PT."Payment Method Code" = '') then begin
            WriteError(WebshopDocumentHeader_PT, PaymentTypeSetupIncompleteErr, false);
            exit(false);
        end;

        // Zahlartkosten über Kopf
        if not EvaluateValue(WebshopDocumentHeader_PT."Payment Cost", WebshopDocumentHeader_PT.paymentCosts, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(paymentCosts), false);
            exit(false);
        end;
        if WebshopDocumentHeader_PT."Payment Cost" > 0 then begin
            // Prüfung Versandkostenkonto / Ressource
            if WebshopPaymentID_LT."Payment Cost Type" = WebshopPaymentID_LT."Payment Cost Type"::" " then begin
                WriteError(WebshopDocumentHeader_PT, WebshopPaymentID_LT.FieldCaption("Payment Cost Type"), false);
                exit(false);
            end;
            if WebshopPaymentID_LT."Payment Cost No." = '' then begin
                WriteError(WebshopDocumentHeader_PT, WebshopPaymentID_LT.FieldCaption("Payment Cost No."), false);
                exit(false);
            end;
            // Wenn im Kopf definiert, dann dürfen die Kosten nicht auch als Zeile kommen
            Clear(WebshopDocumentLineCheck_LT);
            WebshopDocumentLineCheck_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
            WebshopDocumentLineCheck_LT.SetRange(type, '6');
            if not WebshopDocumentLineCheck_LT.IsEmpty() then begin
                WriteError(WebshopDocumentHeader_PT, PaymentCostsInHeaderAndLineErr, false);
                exit(false);
            end;
        end;
        // ... Zahlart

        // Ländereinrichtung / Buchungsgruppen Sell-to
        if not EvaluateCountry(WebshopDocumentHeader_PT."Country/Region Code", WebshopDocumentHeader_PT.iso_country, false) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(iso_country), false);
            exit(false);
        end;
        if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                WebshopDocumentHeader_PT."Webshop Channel Code",
                                                '',
                                                 '',
                                                Database::"Country/Region",
                                                WebshopDocumentHeader_PT."Country/Region Code",
                                                '',
                                                '')
        then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupDoesNotExistErr, WebshopDocumentHeader_PT."Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;
        if (WebshopPropertiesAssigned_LT."Customer Posting Group" = '') or (WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group" = '') or (WebshopPropertiesAssigned_LT."VAT Bus. Posting Group" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupIsNotCorrectErr, WebshopDocumentHeader_PT."Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;

        // Ländereinrichtung / Buchungsgruppen Ship-to
        if not EvaluateCountry(WebshopDocumentHeader_PT."Ship-to Country/Region Code", WebshopDocumentHeader_PT."iso_country (Shipping)", true) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("iso_country (Shipping)"), false);
            exit(false);
        end;
        if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                WebshopDocumentHeader_PT."Webshop Channel Code",
                                                '',
                                                 '',
                                                Database::"Country/Region",
                                                WebshopDocumentHeader_PT."Ship-to Country/Region Code",
                                                '',
                                                '')
        then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupDoesNotExistErr, WebshopDocumentHeader_PT."Ship-to Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;
        if (WebshopPropertiesAssigned_LT."Customer Posting Group" = '') or (WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group" = '') or (WebshopPropertiesAssigned_LT."VAT Bus. Posting Group" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupIsNotCorrectErr, WebshopDocumentHeader_PT."Ship-to Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;

        // Transaktions-ID Zahlungsanbieter
        if not CheckTransactionId(WebshopDocumentHeader_PT."Payment Method Code", WebshopDocumentHeader_PT.transactionId) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(transactionId), false);
            exit(false);
        end;

        // Zeilen
        if not CheckWebshopOrderLines(WebshopDocumentHeader_PT) then  // vor den Wertprüfungen notwendig
            exit(false);

        // Wertprüfungen ...
        // Versandkosten über Kopf
        if not EvaluateValue(WebshopDocumentHeader_PT."Shipping Cost", WebshopDocumentHeader_PT.shippingCosts, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(shippingCosts), false);
            exit(false);
        end;
        if WebshopDocumentHeader_PT."Shipping Cost" > 0 then begin
            //Prüfung Versandkostenkonto / Ressource
            if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                    WebshopDocumentHeader_PT."Webshop Channel Code",
                                                    '',
                                                     '',
                                                    Database::"Country/Region",
                                                    WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                    '',
                                                    '')
            then begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupDoesNotExistErr, WebshopDocumentHeader_PT."Ship-to Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
                exit(false);
            end;
            if WebshopPropertiesAssigned_LT."Freight Charge Type" = WebshopPropertiesAssigned_LT."Freight Charge Type"::" " then begin
                WriteError(WebshopDocumentHeader_PT, WebshopPropertiesAssigned_LT.FieldCaption("Freight Charge Type"), false);
                exit(false);
            end;
            if WebshopPropertiesAssigned_LT."Freight Charge No." = '' then begin
                WriteError(WebshopDocumentHeader_PT, WebshopPropertiesAssigned_LT.FieldCaption("Freight Charge No."), false);
                exit(false);
            end;
            // Wenn im Kopf definiert, dann dürfen die Kosten nicht auch als Zeile kommen
            Clear(WebshopDocumentLineCheck_LT);
            WebshopDocumentLineCheck_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
            WebshopDocumentLineCheck_LT.SetRange(type, '4');
            if not WebshopDocumentLineCheck_LT.IsEmpty() then begin
                WriteError(WebshopDocumentHeader_PT, FreightChargeInHeaderAndLineErr, false);
                exit(false);
            end;
        end;
        // MwSt
        if not EvaluateValue(WebshopDocumentHeader_PT."VAT Amount", WebshopDocumentHeader_PT.tax, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(tax), false);
            exit(false);
        end;
        // zu zahlender Betrag / Summe aller Käufe
        if not EvaluateValue(WebshopDocumentHeader_PT."Sub Total", WebshopDocumentHeader_PT.subtotal, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(subtotal), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT.CalcFields("Lines Total to pay");
        if (WebshopDocumentHeader_PT."Lines Total to pay" + WebshopDocumentHeader_PT."Shipping Cost" + WebshopDocumentHeader_PT."Payment Cost") <>
                                                                        WebshopDocumentHeader_PT."Sub Total" then begin
            WriteError(WebshopDocumentHeader_PT, SubtotalDoesNotMatchHeaderAmountErr, false);
            exit(false);
        end;
        // Gesamtbetrag
        if not EvaluateValue(WebshopDocumentHeader_PT."Total Amount", WebshopDocumentHeader_PT.totalAmount, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(totalAmount), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT.CalcFields("Lines Total");
        if (WebshopDocumentHeader_PT."Lines Total" + WebshopDocumentHeader_PT."Shipping Cost" + WebshopDocumentHeader_PT."Payment Cost") <>
                                                                        WebshopDocumentHeader_PT."Total Amount" then begin
            WriteError(WebshopDocumentHeader_PT, LineTotalDoesNotMatchHeaderAmountErr, false);
            exit(false);
        end;
        // Nicht mehr Gutscheineinlösung als zu zahlender Betrag
        Clear(WebshopDocumentLine_LT);
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
        WebshopDocumentLine_LT.SetRange("Line Type", 5);
        WebshopDocumentLine_LT.CalcSums("Total Line Amount");
        if Abs(WebshopDocumentLine_LT."Total Line Amount") <> 0 then begin
            if Abs(WebshopDocumentLine_LT."Total Line Amount") > WebshopDocumentHeader_PT."Sub Total" then begin
                WriteError(WebshopDocumentHeader_PT, CouponCashingTooHighErr, false);
                exit(false);
            end;
        end;
        // ... Wertprüfungen

        if not CheckBilltoCustomer(WebshopDocumentHeader_PT) then
            exit(false);

        // Prüfung ob Update auf Debitor erlaubt ist und ob überhaupt was geändert wurde
        if not WebshopChannel_LT."Allow Contact Modification" and ChangedFieldsOnCustomer(WebshopDocumentHeader_PT, Customer_LT) then begin
            WriteError(WebshopDocumentHeader_PT, ChangedValuesOnContactNotAllowedErr, false);
            exit(false);
        end;

        //BEDAV SF 16.02.16...
        //Prüfung ob Update auf Ship-to erlaubt ist und ob überhaupt was geändert wurde!
        if not WebshopChannel_LT."Allow Contact Modification" and ChangedFieldsOnShipTo(WebshopDocumentHeader_PT) then begin
            WriteError(WebshopDocumentHeader_PT, ChangedValuesOnShipToAddressNotAllowedErr, false);
            exit(false);
        end;
        //...BEDAV SF 16.02.16


        WebshopDocumentHeader_PT."Only Ressource/Accounts" := CheckOnlyRessourcesAccounts(WebshopDocumentHeader_PT);
        // Möglichkeit direkt eine Rechnung zu erzeugen: Wenn ja, CheckOrderNo Prüfung auf geb. Rechnung anpassen
        /*
        IF WebshopDocumentHeader_PT."Only Ressource/Accounts" THEN
          WebshopDocumentHeader_PT."Document Type" := WebshopDocumentHeader_PT."Document Type" :: Invoice;
        */

        WebshopDocumentHeader_PT.Modify();
        exit(true);

    end;

    [Scope('OnPrem')]
    procedure CheckWebshopOrderLines(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        Customer_LT: Record Customer;
        Location_LT: Record Location;
        WebshopChannel_LT: Record "BET FN WS Channel";
        Locationassigned_LT: Record "BET FN Location Assigned";
        WebshopLineType_LT: Record "BET FN WS Line Type";
        WebshopPaymentID_LT: Record "BET FN WS Payment ID";
        TimeBuffer_L: Time;
        ThereMustBeAtLeastOneOrderLineErr: Label 'There must be at least one order line.';
        InLocationGroupWebshopChannelErr: Label ' %1 in Loc. Group Webshop Central.', Comment = '%1';
        NotInLocationGroupWebshopBranchesErr: Label ' %1 not in Loc. Group Webshop Branches.', Comment = '%1';
        LineTypeDoesNotExistErr: Label 'Line Type %1 does not exist.', Comment = '%1';
        LineTypeNotAllowedErr: Label 'Line Type %1 is not allowed.', Comment = '%1';
        SetupDoesNotExistErr: Label 'Setup for Country/Region %1 and Webshop Channel %2 not exists.', Comment = '%1 %2';
        InLineTypeFieldMayNotBeEmptyErr: Label 'In Line Type %1 field %2 may not be empty.', Comment = '%1 %2';
        FieldIsTooLargeErr: Label 'The Field %1 is to large. Max %2 character are allowed.', Comment = '%1 %2';
        XGreaterThanYErr: Label '%1 > %2', Comment = '%1 %2';
    begin
        WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");

        // Zeilen vorhanden?
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
        if not WebshopDocumentLine_LT.FindSet(true, false) then begin
            WriteError(WebshopDocumentHeader_PT, ThereMustBeAtLeastOneOrderLineErr, false);
            exit(false);
        end;

        Customer_LT.Get(WebshopDocumentHeader_PT."Customer No.");
        repeat
            WebshopDocumentLine_LT."Has Error" := false;
            WebshopDocumentLine_LT."Error Text" := '';
            // Zeilentyp
            if not Evaluate(WebshopDocumentLine_LT."Line Type", WebshopDocumentLine_LT.type) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            // Zeilentyp für diesen Kanal zugelassen
            if not WebshopLineType_LT.Get(WebshopDocumentLine_LT."Line Type") then begin
                WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(LineTypeDoesNotExistErr, WebshopDocumentLine_LT."Line Type"), WebshopDocumentLine_LT, false);
                exit(false);
            end;
            if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                    WebshopDocumentHeader_PT."Webshop Channel Code",
                                                    '',
                                                     '',
                                                    Database::"BET FN WS Line Type",
                                                    WebshopDocumentLine_LT."Line Type",
                                                    '',
                                                    '')
            then begin
                WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(LineTypeNotAllowedErr, WebshopDocumentLine_LT."Line Type"), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            // zulässige Zeilentypen
            if (WebshopDocumentLine_LT."Line Type" < 1) or (WebshopDocumentLine_LT."Line Type" > 7) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            //BEDAV SF 07.09.15 Case
            case true of
                WebshopDocumentLine_LT."Line Type" <> 7:
                    begin
                        //...BEDAV SF 07.09.15

                        // Einzelpreis
                        if not EvaluateValue(WebshopDocumentLine_LT."Unit Price", WebshopDocumentLine_LT.singlePrice, WebshopDocumentHeader_PT."Currency Code") then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(singlePrice), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Menge
                        if not Evaluate(WebshopDocumentLine_LT.Quantity, WebshopDocumentLine_LT.amount) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(amount), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Zeilenrabattbetrag
                        if WebshopDocumentLine_LT.discountAmount <> '' then begin
                            if not EvaluateValue(WebshopDocumentLine_LT."Line Discount Amount", WebshopDocumentLine_LT.discountAmount, WebshopDocumentHeader_PT."Currency Code") then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(discountAmount), WebshopDocumentLine_LT, false);
                                exit(false);
                            end;
                        end else begin
                            WebshopDocumentLine_LT."Line Discount Amount" := 0;
                        end;

                        //BEDAV SF 16.02.16...
                        if WebshopDocumentLine_LT.warhouseShipmentDate <> '' then begin
                            if not EvaluateDateTime(WebshopDocumentLine_LT."Warhouse Shipment Date", TimeBuffer_L, WebshopDocumentLine_LT.warhouseShipmentDate) then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(warhouseShipmentDate), WebshopDocumentLine_LT, false);
                                exit(false);
                            end;

                            if WebshopDocumentHeader_PT."Order Date" > WebshopDocumentLine_LT."Warhouse Shipment Date" then begin
                                WriteError(WebshopDocumentHeader_PT, StrSubstNo(XGreaterThanYErr, WebshopDocumentHeader_PT.FieldCaption("Order Date"), WebshopDocumentLine_LT.FieldCaption("Warhouse Shipment Date")), false);
                                exit(false);
                            end;
                        end;
                        //...BEDAV 16.02.16

                        //BEDAV SF 07.09.15...
                    end;
            end;
            //...BEDAV SF 07.09.15
            WebshopDocumentLine_LT.Validate(Quantity); // wg. Total Line Amount

            // 1: Artikel
            // 2: Gutschein
            // 3: Nachlass
            // 4: Versandkosten
            // 5: Gutscheineinlösung
            // 6: Zahlartkosten
            // 7: Textpositionen //BEDAV SF 07.09.15

            case WebshopDocumentLine_LT."Line Type" of
                1:
                    begin   // Artikel ...
                            // Artikelnummer
                        if not Item_LT.Get(WebshopDocumentLine_LT.itemNumber) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(itemNumber), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Artikel gesperrt?
                        if Item_LT.Blocked then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, Item_LT.FieldCaption(Blocked), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        WebshopDocumentLine_LT."Item No." := Item_LT."No.";
                        WebshopDocumentLine_LT."Item No. 2" := Item_LT."No. 2";
                        // Variante
                        if not ItemVariant_LT.Get(WebshopDocumentLine_LT."Item No.", WebshopDocumentLine_LT.variant) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(variant), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        WebshopDocumentLine_LT."Variant Code" := ItemVariant_LT.Code;
                        // Gutscheincode darf bei Artikelzeilen nicht gefüllt sein
                        if WebshopDocumentLine_LT.voucherCode <> '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(voucherCode), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        // Reservierungslager
                        if WebshopDocumentLine_LT."reservation/requestLocation" <> '' then begin
                            if not Location_LT.Get(WebshopDocumentLine_LT."reservation/requestLocation") then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("reservation/requestLocation"), WebshopDocumentLine_LT, false);
                                exit(false);
                            end;
                            // Darf kein Zentrallager sein
                            if (WebshopChannel_LT."Location Group Webshop" = '') then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Location Group Webshop"), WebshopDocumentLine_LT, false);
                                exit(false);
                            end else begin
                                Clear(Locationassigned_LT);
                                Locationassigned_LT.SetRange("Location Group Code", WebshopChannel_LT."Location Group Webshop");
                                Locationassigned_LT.SetRange("Location Code", Location_LT.Code);
                                if not Locationassigned_LT.IsEmpty() then begin
                                    WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("reservation/requestLocation") + StrSubstNo(InLocationGroupWebshopChannelErr, Location_LT.Code), WebshopDocumentLine_LT, false);
                                    exit(false);
                                end;
                            end;
                            // muss ein hinterlegtes Filiallager sein
                            if (WebshopChannel_LT."Loc. Group Branch Inventory" = '') then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Loc. Group Branch Inventory"), WebshopDocumentLine_LT, false);
                                exit(false);
                            end else begin
                                Clear(Locationassigned_LT);
                                Locationassigned_LT.SetRange("Location Group Code", WebshopChannel_LT."Loc. Group Branch Inventory");
                                Locationassigned_LT.SetRange("Location Code", Location_LT.Code);
                                if Locationassigned_LT.IsEmpty() then begin
                                    WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("reservation/requestLocation") + StrSubstNo(NotInLocationGroupWebshopBranchesErr, Location_LT.Code), WebshopDocumentLine_LT, false);
                                    exit(false);
                                end;
                            end;
                            WebshopDocumentLine_LT."Reservation/Request Location" := WebshopDocumentLine_LT."reservation/requestLocation";
                        end;
                    end;  // ... Artikel

                /*
                // TODO
                2 : BEGIN   // Gutscheinkauf ...
                  // Prüfung Gutscheinkonto oder Ressource
                  if not WebshopPropertiesAssigned_LT.Get(Database::"Webshop Channel",
                                                          WebshopDocumentHeader_PT."Webshop Channel Code",
                                                          '',
                                                          '',
                                                          Database::"Country/Region",
                                                          WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                          '',
                                                          '')
                  then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,StrSubstNo(Text011_L,WebshopDocumentHeader_PT."Ship-to Country/Region Code",WebshopDocumentHeader_PT."Webshop Channel Code"),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Sachkonto / Resource muss in der Einrichtung angegeben sein
                  IF WebshopPropertiesAssigned_LT."Voucher Type" = WebshopPropertiesAssigned_LT."Voucher Type"::" " then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopPropertiesAssigned_LT.FIELDCAPTION("Voucher Type"),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  IF WebshopPropertiesAssigned_LT."Voucher No." = '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopPropertiesAssigned_LT.FIELDCAPTION("Voucher No."),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Artikelnummer darf bei Gutscheinkauf nicht gefüllt sein
                  IF WebshopDocumentLine_LT.itemNumber <> '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(itemNumber),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Varinate darf bei Gutscheinkauf nicht gefüllt sein
                  IF WebshopDocumentLine_LT.variant <> '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(variant),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Gutscheinnummer mus bei Gutscheinkauf gefüllt sein
                  IF WebshopDocumentLine_LT.voucherCode = '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(voucherCode),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Menge muss bei Gutscheinkauf = 1 sein
                  IF WebshopDocumentLine_LT.Quantity <> 1 then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(Quantity),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Preis darf bei Gutscheinkauf nicht negativ sein
                  IF WebshopDocumentLine_LT."Unit Price" <= 0 then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(WebshopDocumentLine_LT.singlePrice),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // verkaufter Gutschein muss im NAV bekannt sein
                  if not Voucher_LT.Get(WebshopDocumentLine_LT.voucherCode) then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(voucherCode),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Gutschein im NAV muss frei, nicht storniert und nicht eingelöst sein
                  IF (Voucher_LT.State <> Voucher_LT.State::frei) OR Voucher_LT.Canceled OR Voucher_LT."Voucher Redeemed" then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(voucherCode),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                end;  // ... Gutscheinkauf
                */

                3:
                    begin   // Nachlass ...
                            // Preis muss bei Nachlass negativ sein
                        if WebshopDocumentLine_LT."Unit Price" >= 0 then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(singlePrice), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Menge muss bei NAchlass = 1 sein
                        if WebshopDocumentLine_LT.Quantity <> 1 then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(Quantity), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        //Prüfung Nachlasskonto oder Ressource in der Einrichtung
                        if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                                WebshopDocumentHeader_PT."Webshop Channel Code",
                                                                '',
                                                                '',
                                                                Database::"Country/Region",
                                                                WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                                '',
                                                                '')
                        then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(SetupDoesNotExistErr, WebshopDocumentHeader_PT."Ship-to Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Sachkonto / Resource muss in der Einrichtung angegeben sein
                        if WebshopPropertiesAssigned_LT."Discount Type" = WebshopPropertiesAssigned_LT."Discount Type"::" " then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopPropertiesAssigned_LT.FieldCaption("Discount Type"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        if WebshopPropertiesAssigned_LT."Discount No." = '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopPropertiesAssigned_LT.FieldCaption("Discount No."), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                    end;        // ... Nachlass

                4:
                    begin   // Versandkosten ...
                            // Preis darf nicht negativ sein
                        if WebshopDocumentLine_LT."Unit Price" <= 0 then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(WebshopDocumentLine_LT.singlePrice), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Menge muss = 1 sein
                        if WebshopDocumentLine_LT.Quantity <> 1 then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(Quantity), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        //Prüfung Versandkostenkonto / Ressource
                        if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                                WebshopDocumentHeader_PT."Webshop Channel Code",
                                                                '',
                                                                '',
                                                                Database::"Country/Region",
                                                                WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                                '',
                                                                '')
                        then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(SetupDoesNotExistErr, WebshopDocumentHeader_PT."Ship-to Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Sachkonto / Resource muss in der Einrichtung angegeben sein
                        if WebshopPropertiesAssigned_LT."Freight Charge Type" = WebshopPropertiesAssigned_LT."Freight Charge Type"::" " then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopPropertiesAssigned_LT.FieldCaption("Freight Charge Type"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        if WebshopPropertiesAssigned_LT."Freight Charge No." = '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopPropertiesAssigned_LT.FieldCaption("Freight Charge No."), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                    end;        // ... Versandkosten

                /*
                // TODO
                5 : BEGIN   // Gutscheineinlösung ...
                  //Prüfung Gutscheinkonto / Ressource
                  if not WebshopPropertiesAssigned_LT.Get(Database::"Webshop Channel",
                                                          WebshopDocumentHeader_PT."Webshop Channel Code",
                                                          '',
                                                          '',
                                                          Database::"Country/Region",
                                                          WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                          '',
                                                          '')
                  then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,StrSubstNo(Text011_L,WebshopDocumentHeader_PT."Ship-to Country/Region Code",WebshopDocumentHeader_PT."Webshop Channel Code"),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Sachkonto / Resource muss in der Einrichtung angegeben sein
                  IF WebshopPropertiesAssigned_LT."Voucher Type" = WebshopPropertiesAssigned_LT."Voucher Type"::" " then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopPropertiesAssigned_LT.FIELDCAPTION("Voucher Type"),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  IF WebshopPropertiesAssigned_LT."Voucher No." = '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopPropertiesAssigned_LT.FIELDCAPTION("Voucher No."),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Artikelnummer darf bei Gutscheineinlösung nicht gefüllt sein
                  IF WebshopDocumentLine_LT.itemNumber <> '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(itemNumber),WebshopDocumentLine_LT,FALSE);
                  end;
                  // Variante darf bei Gutscheineinlösung nicht gefüllt sein
                  IF WebshopDocumentLine_LT.variant <> '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(variant),WebshopDocumentLine_LT,FALSE);
                  end;
                  // Gutschein muss gefüllt sein
                  IF WebshopDocumentLine_LT.voucherCode = '' then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(voucherCode)+Text003_L,WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Menge muss bei Gutscheineinlösung = 1 sein
                  IF WebshopDocumentLine_LT.Quantity <> 1 then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(Quantity),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Gutschein als Nummer vorhanden?
                  if not Voucher_LT.Get(WebshopDocumentLine_LT.voucherCode) then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(voucherCode)+ Text004_L,WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  // Wertprüfung
                  IF (Voucher_LT.State <> Voucher_LT.State::verkauft) OR Voucher_LT.Canceled OR Voucher_LT."Voucher Redeemed" then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(voucherCode),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  IF WebshopDocumentLine_LT."Unit Price" >= 0 then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(WebshopDocumentLine_LT.singlePrice),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                  IF Voucher_LT."Amount left" < ABS(WebshopDocumentLine_LT."Unit Price") then begin
                    WriteErrorLine(WebshopDocumentHeader_PT,WebshopDocumentLine_LT.FIELDCAPTION(voucherCode)+ ' '+Voucher_LT.FIELDCAPTION("Amount left"),WebshopDocumentLine_LT,FALSE);
                    exit(false);
                  end;
                end;    // ... Gutscheineinlösung
                */

                6:
                    begin   // Zahlartkosten ...
                            // Preis darf nicht negativ sein
                        if WebshopDocumentLine_LT."Unit Price" <= 0 then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(WebshopDocumentLine_LT.singlePrice), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Menge muss = 1 sein
                        if WebshopDocumentLine_LT.Quantity <> 1 then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(Quantity), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Einrichtung
                        //Prüfung Versandkostenkonto / Ressource
                        WebshopPaymentID_LT.Get(WebshopDocumentHeader_PT."Payment Method ID", WebshopDocumentHeader_PT."Webshop Channel Code");
                        if WebshopPaymentID_LT."Payment Cost Type" = WebshopPaymentID_LT."Payment Cost Type"::" " then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopPaymentID_LT.FieldCaption("Payment Cost Type"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        if WebshopPaymentID_LT."Payment Cost No." = '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopPaymentID_LT.FieldCaption("Payment Cost No."), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                    end;  // ... Zahlartkosten

                //BEDAV SF 07.09.15 Texte
                7:
                    begin
                        if WebshopDocumentLine_LT.lineDescription = '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(InLineTypeFieldMayNotBeEmptyErr, '7', WebshopDocumentLine_LT.FieldCaption(lineDescription)), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        if StrLen(WebshopDocumentLine_LT.lineDescription) > MaxStrLen(WebshopDocumentLine_LT.Description) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(FieldIsTooLargeErr, WebshopDocumentLine_LT.FieldCaption(lineDescription), MaxStrLen(WebshopDocumentLine_LT.Description)),
                                           WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        if StrLen(WebshopDocumentLine_LT.lineDescription2) > MaxStrLen(WebshopDocumentLine_LT."Description 2") then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(FieldIsTooLargeErr, WebshopDocumentLine_LT.FieldCaption(lineDescription2), MaxStrLen(WebshopDocumentLine_LT."Description 2")),
                                           WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        WebshopDocumentLine_LT.Description := WebshopDocumentLine_LT.lineDescription;
                        WebshopDocumentLine_LT."Description 2" := WebshopDocumentLine_LT.lineDescription2;
                    end;
            //...BEDAV SF 07.09.15

            end;

            if not CheckAvailability(WebshopDocumentLine_LT, WebshopDocumentHeader_PT, WebshopChannel_LT) then
                exit(false);

            WebshopDocumentLine_LT.Modify();
        until WebshopDocumentLine_LT.Next() = 0;

        exit(true);

    end;

    [Scope('OnPrem')]
    procedure CheckWebshopOrderLinesSmall(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopLineType_LT: Record "BET FN WS Line Type";
        Error_L: Boolean;
        TimeBuffer_L: Time;
        ThereMustBeAtLeastOneOrderLineErr: Label 'There must be at least one order line.';
        LineTypeDoesNotExistErr: Label 'Line Type %1 does not exist.', Comment = '%1';
        XGreaterThanYErr: Label '%1 > %2', Comment = '%1 %2';
    begin
        //BEDAV SF 16.02.16 Vorab alle Artikelzeilen prüfen, falls Auftrag mit Fehler stehen bleibt und Verfügbarkeit dagegen gerechnet werden kann
        //Exit(false) am ENDE, damit alle Zeilen geprüft werden

        WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");
        if not WebshopChannel_LT."Start Small Check Lines" then
            exit(true);

        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange(type, '1');
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
        if not WebshopDocumentLine_LT.FindSet(true, false) then begin
            WriteError(WebshopDocumentHeader_PT, ThereMustBeAtLeastOneOrderLineErr, false);
            exit(false);
        end;

        Clear(Error_L);
        repeat
            WebshopDocumentLine_LT."Has Error" := false;
            WebshopDocumentLine_LT."Error Text" := '';
            // Zeilentyp
            if not Evaluate(WebshopDocumentLine_LT."Line Type", WebshopDocumentLine_LT.type) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                Error_L := true;
            end;

            // Zeilentyp für diesen Kanal zugelassen
            if not WebshopLineType_LT.Get(WebshopDocumentLine_LT."Line Type") then begin
                WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(LineTypeDoesNotExistErr, WebshopDocumentLine_LT."Line Type"), WebshopDocumentLine_LT, false);
                Error_L := true;
            end;

            // zulässige Zeilentypen
            if (WebshopDocumentLine_LT."Line Type" < 1) or (WebshopDocumentLine_LT."Line Type" > 7) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                Error_L := true;
            end;


            // 1: Artikel --> für SMALL!
            // 2: Gutschein
            // 3: Nachlass
            // 4: Versandkosten
            // 5: Gutscheineinlösung
            // 6: Zahlartkosten
            // 7: Textpositionen

            case WebshopDocumentLine_LT."Line Type" of
                1:
                    begin   // Artikel ...
                            // Artikelnummer
                        if not Item_LT.Get(WebshopDocumentLine_LT.itemNumber) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(itemNumber), WebshopDocumentLine_LT, false);
                            Error_L := true;
                        end;
                        // Artikel gesperrt?
                        if Item_LT.Blocked then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, Item_LT.FieldCaption(Blocked), WebshopDocumentLine_LT, false);
                            Error_L := true;
                        end;
                        WebshopDocumentLine_LT."Item No." := Item_LT."No.";
                        WebshopDocumentLine_LT."Item No. 2" := Item_LT."No. 2";
                        // Variante
                        if not ItemVariant_LT.Get(WebshopDocumentLine_LT."Item No.", WebshopDocumentLine_LT.variant) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(variant), WebshopDocumentLine_LT, false);
                            Error_L := true;
                        end;
                        WebshopDocumentLine_LT."Variant Code" := ItemVariant_LT.Code;
                        // Gutscheincode darf bei Artikelzeilen nicht gefüllt sein
                        if WebshopDocumentLine_LT.voucherCode <> '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(voucherCode), WebshopDocumentLine_LT, false);
                            Error_L := true;
                        end;

                        // Menge
                        if not Evaluate(WebshopDocumentLine_LT.Quantity, WebshopDocumentLine_LT.amount) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(amount), WebshopDocumentLine_LT, false);
                            Error_L := true;
                        end;

                        //WHS Shipment Date
                        if WebshopDocumentLine_LT.warhouseShipmentDate <> '' then begin
                            if not EvaluateDateTime(WebshopDocumentLine_LT."Warhouse Shipment Date", TimeBuffer_L, WebshopDocumentLine_LT.warhouseShipmentDate) then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(warhouseShipmentDate), WebshopDocumentLine_LT, false);
                                Error_L := true;
                            end;

                            if WebshopDocumentHeader_PT."Order Date" > WebshopDocumentLine_LT."Warhouse Shipment Date" then begin
                                WriteError(WebshopDocumentHeader_PT, StrSubstNo(XGreaterThanYErr, WebshopDocumentHeader_PT.FieldCaption("Order Date"), WebshopDocumentLine_LT.FieldCaption("Warhouse Shipment Date")), false);
                                Error_L := true;
                            end;
                        end;

                        WebshopDocumentLine_LT."Sales Location Code Webshop" := WebshopChannel_LT."Sales Location Code Webshop"; //für Verfügbarkeit auf den zeilen...

                        WebshopDocumentLine_LT.Validate(Quantity); // wg. Total Line Amount

                    end;  // ... Artikel
            end;
            WebshopDocumentLine_LT.Modify();
        until WebshopDocumentLine_LT.Next() = 0;

        if Error_L then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckWebshopReturn(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        Customer_LT: Record Customer;
        Contact_LT: Record Contact;
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        // importierte Daten prüfen
        WebshopDocumentHeader_PT."Has Error" := false;
        WebshopDocumentHeader_PT.Warning := false;
        WebshopDocumentHeader_PT."Error Text" := '';

        if not WebshopChannel_LT.Get(WebshopDocumentHeader_PT.webshopChannel) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(webshopChannel), false);
            exit(false);
        end;

        //BEDAV SF 27.04.15...
        if WebshopChannel_LT."Import deactivate" then begin
            WriteError(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Import deactivate"), false);
            exit(false);
        end;
        //...BEDAV SF 27.04.15

        if not Evaluate(WebshopDocumentHeader_PT."Document No.", WebshopDocumentHeader_PT.orderId) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("Document No."), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Webshop Channel Code" := WebshopDocumentHeader_PT.webshopChannel;

        if not CheckOrderNo(WebshopDocumentHeader_PT) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(orderId), false);
            exit(false);
        end;

        if WebshopChannel_LT."Sales Location Code Webshop" = '' then begin
            WriteError(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Sales Location Code Webshop"), false);
            exit(false);
        end;

        if not Evaluate(WebshopDocumentHeader_PT."Test Order", WebshopDocumentHeader_PT.testOrder) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(testOrder), false);
            exit(false);
        end;

        if not Evaluate(WebshopDocumentHeader_PT."registered Customer", WebshopDocumentHeader_PT.registeredCustomer) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(registeredCustomer), false);
            exit(false);
        end;

        // Order Type:
        // 1: Auftrag
        // 2: Reklamation

        if not EvaluateDateTime(WebshopDocumentHeader_PT."Order Date", WebshopDocumentHeader_PT."Order Time", WebshopDocumentHeader_PT.orderDate) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(orderDate), false);
            exit(false);
        end;
        // Währung bereits hier prüfen, da in EvaluateValue ein gültiger Währungscode gebraucht wird
        if not EvaluateCurrency(WebshopDocumentHeader_PT.currency, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(currency), false);
            exit(false);
        end;

        // Kontakt prüfen
        if (WebshopDocumentHeader_PT.contactNo = '') or not Contact_LT.Get(WebshopDocumentHeader_PT.contactNo) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(contactNo), false);
            exit(false);
        end;

        WebshopDocumentHeader_PT."Contact No." := Contact_LT."No.";

        if WebshopDocumentHeader_PT.customerNo <> '' then begin
            if not Customer_LT.Get(WebshopDocumentHeader_PT.customerNo) then begin
                WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(customerNo), false);
                exit(false);
            end;
        end else begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(customerNo), false);
            exit(false);
        end;

        WebshopDocumentHeader_PT."Customer No." := WebshopDocumentHeader_PT.customerNo;


        if not CheckWebshopReturnLines(WebshopDocumentHeader_PT) then
            exit(false);


        WebshopDocumentHeader_PT.Modify();
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckWebshopReturnLines(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LT: Record "Sales Line";
        ReturnReason_LT: Record "Return Reason";
        WebshopLineType_LT: Record "BET FN WS Line Type";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        OpenReturnQty_L: Decimal;
        ThereMustBeAtLeastOneOrderLineErr: Label 'There must be at least one order line.';
        ReturnedQuantityLbl: Label 'Returned Quantity';
        ShippedOpenQuantityLbl: Label 'Shipped Open Quantity';
        LineTypeDoesNotExistErr: Label 'Line Type %1 does not exist.', Comment = '%1';
        LineTypeIsNotAllowedErr: Label 'Line Type %1 is not allowed.', Comment = '%1';
        FieldMayNotBeEmptyErr: Label 'In Line Type %1 field %2 may not be empty.', Comment = '%1 %2';
        FieldIsTooLargeErr: Label 'The field %1 is to large. Max %2 character are allowed.', Comment = '%1 %2';
    begin
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");

        if not WebshopDocumentLine_LT.FindSet(true, false) then begin
            WriteError(WebshopDocumentHeader_PT, ThereMustBeAtLeastOneOrderLineErr, false);
            exit(false);
        end;

        repeat
            WebshopDocumentLine_LT."Has Error" := false;
            WebshopDocumentLine_LT."Error Text" := '';

            if not Evaluate(WebshopDocumentLine_LT."Line Type", WebshopDocumentLine_LT.type) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            // Zeilentyp für diesen Kanal zugelassen
            if not WebshopLineType_LT.Get(WebshopDocumentLine_LT."Line Type") then begin
                WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(LineTypeDoesNotExistErr, WebshopDocumentLine_LT."Line Type"), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                    WebshopDocumentHeader_PT."Webshop Channel Code",
                                                    '',
                                                     '',
                                                    Database::"BET FN WS Line Type",
                                                    WebshopDocumentLine_LT."Line Type",
                                                    '',
                                                    '')
            then begin
                WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(LineTypeIsNotAllowedErr, WebshopDocumentLine_LT."Line Type"), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            // 1: Artikel
            // 7: Textpositionen
            // Rest nicht definiert!

            if not Evaluate(WebshopDocumentLine_LT."Order No.", WebshopDocumentLine_LT.orderNo) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("Order No."), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if not Evaluate(WebshopDocumentLine_LT."Order Line No.", WebshopDocumentLine_LT.orderLineNo) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("Order Line No."), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if not SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, WebshopDocumentLine_LT."Order No.", WebshopDocumentLine_LT."Order Line No.") then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("Order No."), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if (WebshopDocumentLine_LT."Line Type" < 1) or (WebshopDocumentLine_LT."Line Type" > 7) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            //BEDAV SF 07.09.15 Case
            case true of
                WebshopDocumentLine_LT."Line Type" <> 7:
                    begin
                        //...BEDAV SF 07.09.15
                        if not Evaluate(WebshopDocumentLine_LT.Quantity, WebshopDocumentLine_LT.amount) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(amount), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                    end;
            //BEDAV SF 07.09.15...
            end;
            //...BEDAV SF 07.09.15
            WebshopDocumentLine_LT.Validate(Quantity); // wg. Total Line Amount


            // Nur Artikel können retouniert werden!
            case WebshopDocumentLine_LT."Line Type" of
                1:
                    begin   // Artikel ...
                        if not Item_LT.Get(WebshopDocumentLine_LT.itemNumber) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(itemNumber), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        if Item_LT.Blocked then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, Item_LT.FieldCaption(Blocked), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        WebshopDocumentLine_LT."Item No." := Item_LT."No.";

                        if not ItemVariant_LT.Get(WebshopDocumentLine_LT."Item No.", WebshopDocumentLine_LT.variant) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(variant), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        WebshopDocumentLine_LT."Variant Code" := ItemVariant_LT.Code;

                        if WebshopDocumentLine_LT.voucherCode <> '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(voucherCode), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                    end;  // ... Artikel

                //BEDAV SF 07.09.15 Texte
                7:
                    begin
                        if WebshopDocumentLine_LT.lineDescription = '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(FieldMayNotBeEmptyErr, '7', WebshopDocumentLine_LT.FieldCaption(lineDescription)), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        if StrLen(WebshopDocumentLine_LT.lineDescription) > MaxStrLen(WebshopDocumentLine_LT.Description) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(FieldIsTooLargeErr, WebshopDocumentLine_LT.FieldCaption(lineDescription), MaxStrLen(WebshopDocumentLine_LT.Description)),
                                           WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        if StrLen(WebshopDocumentLine_LT.lineDescription2) > MaxStrLen(WebshopDocumentLine_LT."Description 2") then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(FieldIsTooLargeErr, WebshopDocumentLine_LT.FieldCaption(lineDescription2), MaxStrLen(WebshopDocumentLine_LT."Description 2")),
                                           WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        WebshopDocumentLine_LT.Description := WebshopDocumentLine_LT.lineDescription;
                        WebshopDocumentLine_LT."Description 2" := WebshopDocumentLine_LT.lineDescription2;
                    end;
                //...BEDAV SF 07.09.15

                else begin
                        WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("Line Type"), WebshopDocumentLine_LT, false);
                        exit(false);
                    end;
            end;

            // Prüfung ob es regulär auch noch so viele offene Mengen gibt
            OpenReturnQty_L := GetOpenReturnQty(WebshopDocumentHeader_PT."Customer No.", WebshopDocumentLine_LT."Order No.", WebshopDocumentLine_LT."Order Line No.", WebshopDocumentLine_LT."Item No.", WebshopDocumentLine_LT."Variant Code");
            if WebshopDocumentLine_LT.Quantity > OpenReturnQty_L then begin
                WriteErrorLine(WebshopDocumentHeader_PT, ReturnedQuantityLbl + ' ' + Format(WebshopDocumentLine_LT.Quantity) + ' > ' + ShippedOpenQuantityLbl + ' ' + Format(OpenReturnQty_L), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if WebshopDocumentLine_LT.returnReason <> '' then
                if not ReturnReason_LT.Get(WebshopDocumentLine_LT.returnReason) then begin
                    WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(returnReason), WebshopDocumentLine_LT, false);
                    exit(false);
                end;

            WebshopDocumentLine_LT.Modify();
        until WebshopDocumentLine_LT.Next() = 0;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckWebshopReservation(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopSetup_LT: Record "BET FN WS Setup";
        Contact_LT: Record Contact;
        Customer_LT: Record Customer;
        CustomerTempl: Record "Customer Templ.";
        Language_LT: Record Language;
        BETFNWSContactImportMgt: Codeunit "BET FN WS Contact Import Mgt";
        ChangedValuesOnContactAreNotAllowedErr: Label 'Changed Values on Contact are not allowed.';
        LineTotalDoesNotMatchHeaderAmountErr: Label 'Line total does not match header amount.';
        SetupDoesNotExistErr: Label 'Setup for Country/Region %1 and Webshop Channel %2 does not exist.', Comment = '%1 %2';
        SetupIsNotCorrectErr: Label 'Setup for Country/Region %1 and Webshop Channel %2 not correct.', Comment = '%1 %2';
        SubtotalDoesNotMatchHeaderAmountErr: Label 'Subtotal does not match header amount.';
        MissingCustTemplateErr: Label 'Webshop Channel has no default customer template assigned.';
    begin
        // importierte Daten prüfen
        WebshopDocumentHeader_PT."Has Error" := false;
        WebshopDocumentHeader_PT.Warning := false;
        WebshopDocumentHeader_PT."Error Text" := '';

        WebshopSetup_LT.Get();

        if not WebshopChannel_LT.Get(WebshopDocumentHeader_PT.webshopChannel) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(webshopChannel), false);
            exit(false);
        end;

        // Check customer template
        if WebshopChannel_LT."Customer Templ. Code" = '' then begin
            WriteError(WebshopDocumentHeader_PT, MissingCustTemplateErr, false);
            exit(false);
        end;

        if not Evaluate(WebshopDocumentHeader_PT."Document No.", WebshopDocumentHeader_PT.orderId) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("Document No."), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Webshop Channel Code" := WebshopDocumentHeader_PT.webshopChannel;

        if not CheckOrderNo(WebshopDocumentHeader_PT) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(orderId), false);
            exit(false);
        end;

        if not Language_LT.Get(WebshopDocumentHeader_PT.language) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(language), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Language Code" := WebshopDocumentHeader_PT.language;

        if not Evaluate(WebshopDocumentHeader_PT."Test Order", WebshopDocumentHeader_PT.testOrder) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(testOrder), false);
            exit(false);
        end;

        // Order Type:
        // 1: Auftrag
        // 2: Reklamation
        // 3: Reservierung

        if not EvaluateDateTime(WebshopDocumentHeader_PT."Order Date", WebshopDocumentHeader_PT."Order Time", WebshopDocumentHeader_PT.orderDate) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(orderDate), false);
            exit(false);
        end;

        // Währung bereits hier prüfen, da in EvaluateValue ein gültiger Währungscode gebraucht wird
        if not EvaluateCurrency(WebshopDocumentHeader_PT.currency, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(currency), false);
            exit(false);
        end;

        // Kontakt prüfen Sell-to !
        if (WebshopDocumentHeader_PT.contactNo = '') or not Contact_LT.Get(WebshopDocumentHeader_PT.contactNo) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(contactNo), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Contact No." := Contact_LT."No.";

        // TODO
        // Debitor prüfen ...
        if WebshopDocumentHeader_PT.customerNo <> '' then begin   // wenn der Shop einen Debitor liefert, muss dieser existieren
            if not Customer_LT.Get(WebshopDocumentHeader_PT.customerNo) then begin
                WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(customerNo), false);
                exit(false);
            end;
        end else begin
            if not FindCustomerFromContact(Contact_LT, Customer_LT) then begin
                //Kein Kunden gefunden, muss dieser angelegt werden!!!!
                Contact_LT.CreateCustomerFromTemplate(BETFNWSContactImportMgt.GetDefCustTemplCodeForWSChannel(WebshopDocumentHeader_PT."Webshop Channel Code"));
                Contact_LT.Get(Contact_LT."No.");
                if Contact_LT."BET FN Customer Number" = '' then begin
                    WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(customerNo), false);
                    exit(false);
                end else begin
                    Customer_LT.Get(Contact_LT."BET FN Customer Number");
                end;
            end;

            WebshopDocumentHeader_PT.customerNo := Customer_LT."No.";
        end;
        WebshopDocumentHeader_PT."Customer No." := WebshopDocumentHeader_PT.customerNo;
        // ... Debitor prüfen

        if Customer_LT.Blocked <> Customer_LT.Blocked::" " then begin
            WriteError(WebshopDocumentHeader_PT, Customer_LT.FieldCaption(Blocked), false);
            exit(false);
        end;

        if (StrLen(WebshopDocumentHeader_PT.street + WebshopDocumentHeader_PT.housenumber) + 1) > MaxStrLen(Customer_LT.Address) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(street), false);
            exit(false);
        end;

        if StrLen(WebshopDocumentHeader_PT.city) > MaxStrLen(Customer_LT.City) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(city), false);
            exit(false);
        end;

        if not EvaluateCountry(WebshopDocumentHeader_PT."Country/Region Code", WebshopDocumentHeader_PT.iso_country, false) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(iso_country), false);
            exit(false);
        end;

        // Zeilen
        if not CheckWebshopReservationLines(WebshopDocumentHeader_PT) then // vor den Wertprüfungen notwendig
            exit(false);

        // Wertprüfungen ...
        // MwSt
        if not EvaluateValue(WebshopDocumentHeader_PT."VAT Amount", WebshopDocumentHeader_PT.tax, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(tax), false);
            exit(false);
        end;
        // zu zahlender Betrag / Summe aller Käufe
        if not EvaluateValue(WebshopDocumentHeader_PT."Sub Total", WebshopDocumentHeader_PT.subtotal, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(subtotal), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT.CalcFields("Lines Total to pay");
        if (WebshopDocumentHeader_PT."Lines Total to pay" + WebshopDocumentHeader_PT."Shipping Cost") <> WebshopDocumentHeader_PT."Sub Total" then begin
            WriteError(WebshopDocumentHeader_PT, SubtotalDoesNotMatchHeaderAmountErr, false);
            exit(false);
        end;
        // Gesamtbetrag
        if not EvaluateValue(WebshopDocumentHeader_PT."Total Amount", WebshopDocumentHeader_PT.totalAmount, WebshopDocumentHeader_PT."Currency Code") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption(totalAmount), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT.CalcFields("Lines Total");
        if (WebshopDocumentHeader_PT."Lines Total" + WebshopDocumentHeader_PT."Shipping Cost") <> WebshopDocumentHeader_PT."Total Amount" then begin
            WriteError(WebshopDocumentHeader_PT, LineTotalDoesNotMatchHeaderAmountErr, false);
            exit(false);
        end;
        // ... Wertprüfungen

        // Ländereinrichtung + Buchungsgruppen
        if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                WebshopDocumentHeader_PT."Webshop Channel Code",
                                                '',
                                                 '',
                                                Database::"Country/Region",
                                                WebshopDocumentHeader_PT."Country/Region Code",
                                                '',
                                                '')
        then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupDoesNotExistErr, WebshopDocumentHeader_PT."Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;
        if (WebshopPropertiesAssigned_LT."Customer Posting Group" = '') or (WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group" = '') or (WebshopPropertiesAssigned_LT."VAT Bus. Posting Group" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupIsNotCorrectErr, WebshopDocumentHeader_PT."Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;

        // Prüfung ob Update auf Debitor erlaubt ist und ob überhaupt was geändert wurde
        if not WebshopChannel_LT."Allow Contact Modification" and ChangedFieldsOnCustomer(WebshopDocumentHeader_PT, Customer_LT) then begin
            WriteError(WebshopDocumentHeader_PT, ChangedValuesOnContactAreNotAllowedErr, false);
            exit(false);
        end;

        WebshopDocumentHeader_PT.Modify();
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckWebshopReservationLines(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        WebshopChannel_LT: Record "BET FN WS Channel";
        Locationassigned_LT: Record "BET FN Location Assigned";
        ThereMustBeAtLeastOneOrderLineErr: Label 'There must be at least one order line.';
        InLocationGroupWebshopChannelErr: Label ' %1 in Loc. Group Webshop Central.', Comment = '%1';
        NotInLocationGroupWebshopBranchesErr: Label ' %1 not in Loc. Group Webshop Branches.', Comment = '%1';
    begin
        WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");

        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");

        if not WebshopDocumentLine_LT.FindSet(true, false) then begin
            WriteError(WebshopDocumentHeader_PT, ThereMustBeAtLeastOneOrderLineErr, false);
            exit(false);
        end;

        // TODO Customer_LT.Get(WebshopDocumentHeader_PT."Customer No.");

        repeat
            WebshopDocumentLine_LT."Has Error" := false;
            WebshopDocumentLine_LT."Error Text" := '';

            if not Evaluate(WebshopDocumentLine_LT."Line Type", WebshopDocumentLine_LT.type) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            // 1: Artikel --> Bei Reservierung nur Typ 1 erlaubt
            // 2: Gutschein
            // 3: Nachlass
            // 4: Versandkosten
            // 5: Gutscheineinlösung

            if (WebshopDocumentLine_LT."Line Type" <> 1) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(type), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if not EvaluateValue(WebshopDocumentLine_LT."Unit Price", WebshopDocumentLine_LT.singlePrice, WebshopDocumentHeader_PT."Currency Code") then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(singlePrice), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if not Evaluate(WebshopDocumentLine_LT.Quantity, WebshopDocumentLine_LT.amount) then begin
                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(amount), WebshopDocumentLine_LT, false);
                exit(false);
            end;

            if WebshopDocumentLine_LT.discountAmount <> '' then begin
                if not EvaluateValue(
                          WebshopDocumentLine_LT."Line Discount Amount",
                          WebshopDocumentLine_LT.discountAmount,
                          WebshopDocumentHeader_PT."Currency Code") then begin
                    WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(discountAmount), WebshopDocumentLine_LT, false);
                    exit(false);
                end;
            end else begin
                WebshopDocumentLine_LT."Line Discount Amount" := 0;
            end;

            WebshopDocumentLine_LT.Validate(Quantity); // wg. Total Line Amount

            case WebshopDocumentLine_LT."Line Type" of
                1:
                    begin   // Artikel ...
                        if not Item_LT.Get(WebshopDocumentLine_LT.itemNumber) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(itemNumber), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        if Item_LT.Blocked then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, Item_LT.FieldCaption(Blocked), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        WebshopDocumentLine_LT."Item No." := Item_LT."No.";

                        if not ItemVariant_LT.Get(WebshopDocumentLine_LT."Item No.", WebshopDocumentLine_LT.variant) then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(variant), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        WebshopDocumentLine_LT."Variant Code" := ItemVariant_LT.Code;

                        if WebshopDocumentLine_LT.voucherCode <> '' then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption(voucherCode), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                        // Reservierungslager
                        if not Location_LT.Get(WebshopDocumentLine_LT."reservation/requestLocation") then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("reservation/requestLocation"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;
                        // Darf kein Centrallager sein
                        if (WebshopChannel_LT."Location Group Webshop" = '') then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Location Group Webshop"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end else begin
                            Clear(Locationassigned_LT);
                            Locationassigned_LT.SetRange("Location Group Code", WebshopChannel_LT."Location Group Webshop");
                            Locationassigned_LT.SetRange("Location Code", Location_LT.Code);
                            if not Locationassigned_LT.IsEmpty() then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("reservation/requestLocation") + StrSubstNo(InLocationGroupWebshopChannelErr, Location_LT.Code), WebshopDocumentLine_LT, false);
                                exit(false);
                            end;
                        end;
                        // muss ein hinterlegtes Filiallager sein
                        if (WebshopChannel_LT."Loc. Group Branch Inventory" = '') then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, WebshopChannel_LT.FieldCaption("Loc. Group Branch Inventory"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end else begin
                            Clear(Locationassigned_LT);
                            Locationassigned_LT.SetRange("Location Group Code", WebshopChannel_LT."Loc. Group Branch Inventory");
                            Locationassigned_LT.SetRange("Location Code", Location_LT.Code);
                            if Locationassigned_LT.IsEmpty() then begin
                                WriteErrorLine(WebshopDocumentHeader_PT, WebshopDocumentLine_LT.FieldCaption("reservation/requestLocation") + StrSubstNo(NotInLocationGroupWebshopBranchesErr, Location_LT.Code), WebshopDocumentLine_LT, false);
                                exit(false);
                            end;
                        end;
                        WebshopDocumentLine_LT."Reservation/Request Location" := WebshopDocumentLine_LT."reservation/requestLocation";

                        // TODO --> welchen Lagerort verwenden
                        if (Location_LT."BET FN Advice Location QM" = '') or not Location_LT.Get(Location_LT."BET FN Advice Location QM") then begin
                            WriteErrorLine(WebshopDocumentHeader_PT, Location_LT.FieldCaption("BET FN Advice Location QM"), WebshopDocumentLine_LT, false);
                            exit(false);
                        end;

                    end;  // ... Artikel

            end;

            WebshopDocumentLine_LT.Modify();
        until WebshopDocumentLine_LT.Next() = 0;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckOrderNo(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesHeader_LT: Record "Sales Header";
        TransferHeader_LT: Record "Transfer Header";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        // Überprüfung der OrderNo aus dem Shop
        if WebshopDocumentHeader_PT.orderId = '' then
            exit(false);

        WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");

        case WebshopDocumentHeader_PT."Order Type" of

            1:
                begin
                    SalesHeader_LT.Reset();
                    SalesHeader_LT.SetCurrentKey("Sell-to Customer No.", "External Document No.");
                    SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);

                    if WebshopChannel_LT."Use Origin Document No." then
                        SalesHeader_LT.SetRange("No.", WebshopDocumentHeader_PT.orderId)
                    else
                        SalesHeader_LT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);
                    SalesHeader_LT.SetRange("BET FN WS Channel Code", WebshopDocumentHeader_PT."Webshop Channel Code");
                    if not SalesHeader_LT.IsEmpty() then
                        exit(false);

                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                    if WebshopChannel_LT."Use Origin Document No." then
                        SalesHeaderArchive_LT.SetRange("No.", WebshopDocumentHeader_PT.orderId)
                    else
                        SalesHeaderArchive_LT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);

                    SalesHeaderArchive_LT.SetRange("BET FN WS Channel Code", WebshopDocumentHeader_PT."Webshop Channel Code");
                    if not SalesHeaderArchive_LT.IsEmpty() then
                        exit(false);
                end;
            2:
                begin
                    SalesHeader_LT.Reset();
                    SalesHeader_LT.SetCurrentKey("Sell-to Customer No.", "External Document No.");
                    SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::"Return Order");
                    if WebshopChannel_LT."Use Origin Document No." then
                        SalesHeader_LT.SetRange("No.", WebshopDocumentHeader_PT.orderId)
                    else
                        SalesHeader_LT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);
                    SalesHeader_LT.SetRange("BET FN WS Channel Code", WebshopDocumentHeader_PT."Webshop Channel Code");
                    if not SalesHeader_LT.IsEmpty() then
                        exit(false);

                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::"Return Order");
                    if WebshopChannel_LT."Use Origin Document No." then
                        SalesHeaderArchive_LT.SetRange("No.", WebshopDocumentHeader_PT.orderId)
                    else
                        SalesHeaderArchive_LT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);
                    SalesHeaderArchive_LT.SetRange("BET FN WS Channel Code", WebshopDocumentHeader_PT."Webshop Channel Code");
                    if not SalesHeaderArchive_LT.IsEmpty() then
                        exit(false);
                end;
            3:
                begin
                    // TODO
                    TransferHeader_LT.Reset();
                    TransferHeader_LT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);
                    // TODO TransferHeader_LT.SetRange("Webshop Channel Code",WebshopDocumentHeader_PT."Webshop Channel");
                    TransferHeader_LT.SetRange("BET FN Source Type", Database::"BET FN WS Document Header Arch");
                    TransferHeader_LT.SetRange("BET FN Source Subtype", WebshopDocumentHeader_PT."Document Type"::Reservation);
                    TransferHeader_LT.SetRange("BET FN Source No", WebshopDocumentHeader_PT."No.");
                    if not TransferHeader_LT.IsEmpty() then
                        exit(false);

                    TransferReceiptHeader_LT.Reset();
                    TransferReceiptHeader_LT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);
                    // TODO TransferReceiptHeader_LT.SetRange("Webshop Channel Code",WebshopDocumentHeader_PT."Webshop Channel");
                    // TODO TransferReceiptHeader_LT.SetRange("Source Type",Database::"Webshop Document Header Arch.");
                    // TODO TransferReceiptHeader_LT.SetRange("Source Subtype",WebshopDocumentHeader_PT."Document Type"::Reservation);
                    // TODO TransferReceiptHeader_LT.SetRange("Source No.",WebshopDocumentHeader_PT."No.");
                    if not TransferReceiptHeader_LT.IsEmpty() then
                        exit(false);

                end;
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckCustomer(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header")
    var
        Customer_LT: Record Customer;
        CountryRegion_LT: Record "Country/Region";
        BillCustomer_LT: Record Customer;
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        CustContUpdate_LC: Codeunit "CustCont-Update";
        Address_L: Text[1024];
        BillAddress_L: Text[1024];
    begin
        // Debitor zuordnen und bei Bedarf neu anlegen

        // TODO WebshopSetup_LT.TestField("Default Customer Group");

        CountryRegion_LT.Get(WebshopDocumentHeader_PT."Country/Region Code");  // muss existieren

        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                    WebshopDocumentHeader_PT."Webshop Channel Code",
                                                    '',
                                                    '',
                                                    Database::"Country/Region",
                                                    CountryRegion_LT.Code,
                                                    '',
                                                    '');

        WebshopPropertiesAssigned_LT.TestField("Customer Posting Group");
        WebshopPropertiesAssigned_LT.TestField("Gen. Bus. Posting Group");
        WebshopPropertiesAssigned_LT.TestField("VAT Bus. Posting Group");

        if WebshopDocumentHeader_PT.housenumber <> '' then
            Address_L := StrSubstNo(TextTxt, WebshopDocumentHeader_PT.street, WebshopDocumentHeader_PT.housenumber)
        else
            Address_L := WebshopDocumentHeader_PT.street;

        if WebshopDocumentHeader_PT."housenumber (Billing)" <> '' then
            BillAddress_L := StrSubstNo(TextTxt, WebshopDocumentHeader_PT."street (Billing)", WebshopDocumentHeader_PT."housenumber (Billing)")
        else
            BillAddress_L := WebshopDocumentHeader_PT."street (Billing)";

        if Customer_LT.Get(WebshopDocumentHeader_PT."Customer No.") then begin
            if ChangedFieldsOnCustomer(WebshopDocumentHeader_PT, Customer_LT) then begin
                Customer_LT.Validate(Name, WebshopDocumentHeader_PT.name);
                Customer_LT.Validate("Name 2", WebshopDocumentHeader_PT.name2);
                Customer_LT.Address := Address_L;
                // TODO Customer_LT.Validate("Address Part 1",StoreOrderHeader_PT.street);
                // TODO Customer_LT.Validate("Address Part 2",StoreOrderHeader_PT.housenumber);
                // TODO Customer_LT."Company Name" := StoreOrderHeader_PT.addressSupplement;
                Customer_LT."Post Code" := WebshopDocumentHeader_PT.zip;
                Customer_LT."Country/Region Code" := WebshopDocumentHeader_PT."Country/Region Code";
                Customer_LT.County := WebshopDocumentHeader_PT.state;
                Customer_LT."Phone No." := WebshopDocumentHeader_PT.phone;
                Customer_LT.City := WebshopDocumentHeader_PT.city;
                Customer_LT."Currency Code" := WebshopDocumentHeader_PT."Currency Code";
                Customer_LT."Language Code" := WebshopDocumentHeader_PT."Language Code";
                Customer_LT."E-Mail" := WebshopDocumentHeader_PT.email;
                Customer_LT."Address 2" := WebshopDocumentHeader_PT.addressSecondLine;
                Customer_LT."Customer Posting Group" := WebshopPropertiesAssigned_LT."Customer Posting Group";
                Customer_LT.Validate("Gen. Bus. Posting Group", WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group");


                if Customer_LT."VAT Bus. Posting Group" = '' then
                    Customer_LT.Validate("VAT Bus. Posting Group", WebshopPropertiesAssigned_LT."VAT Bus. Posting Group");

                Customer_LT.Modify(true);

                // Kontakte aktualisieren
                CustContUpdate_LC.OnModify(Customer_LT);
            end;
        end else begin
            // Debitor neu erzeugen
            Customer_LT."No." := WebshopDocumentHeader_PT."Customer No.";
            // TODO Customer_LT.Salutation := StoreOrderHeader_PT.salutation;
            Customer_LT.Validate(Name, WebshopDocumentHeader_PT.name);
            Customer_LT.Validate("Name 2", WebshopDocumentHeader_PT.name2);
            Customer_LT.Address := Address_L;
            // TODO Customer_LT.Validate("Address Part 1",StoreOrderHeader_PT.street);
            // TODO Customer_LT.Validate("Address Part 2",StoreOrderHeader_PT.housenumber);
            // TODO Customer_LT."Company Name" := StoreOrderHeader_PT.addressSupplement;
            Customer_LT."Post Code" := WebshopDocumentHeader_PT.zip;
            Customer_LT."Country/Region Code" := WebshopDocumentHeader_PT."Country/Region Code";
            Customer_LT.County := WebshopDocumentHeader_PT.state;
            Customer_LT."Phone No." := WebshopDocumentHeader_PT.phone;
            Customer_LT.City := WebshopDocumentHeader_PT.city;
            Customer_LT."E-Mail" := WebshopDocumentHeader_PT.email;
            Customer_LT."Currency Code" := WebshopDocumentHeader_PT."Currency Code";
            Customer_LT."Language Code" := WebshopDocumentHeader_PT."Language Code";
            Customer_LT."Address 2" := WebshopDocumentHeader_PT.addressSecondLine;

            Customer_LT."Customer Posting Group" := WebshopPropertiesAssigned_LT."Customer Posting Group";
            Customer_LT.Validate("Gen. Bus. Posting Group", WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group");

            if Customer_LT."VAT Bus. Posting Group" = '' then
                Customer_LT.Validate("VAT Bus. Posting Group", WebshopPropertiesAssigned_LT."VAT Bus. Posting Group");

            Customer_LT."Prices Including VAT" := true;
            // TODO Customer_LT."Created from Webshop" := TRUE;
            // TODO WebshopDocumentHeader_PT."Guest Order" --> Auf Debitor + Kontakt für die Verwendung im Marketing
            Customer_LT.Insert(true);
        end;

        // Bill-to prüfen und anpassen, wenn dieser sich geändert hat.
        if WebshopDocumentHeader_PT."Bill to Customer No." <> '' then begin

            CountryRegion_LT.Get(WebshopDocumentHeader_PT."Bill Country/Region Code");  // muss existieren
            WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                        WebshopDocumentHeader_PT."Webshop Channel Code",
                                                        '',
                                                        '',
                                                        Database::"Country/Region",
                                                        CountryRegion_LT.Code,
                                                        '',
                                                        '');

            WebshopPropertiesAssigned_LT.TestField("Customer Posting Group");
            WebshopPropertiesAssigned_LT.TestField("Gen. Bus. Posting Group");
            WebshopPropertiesAssigned_LT.TestField("VAT Bus. Posting Group");

            if BillCustomer_LT.Get(WebshopDocumentHeader_PT."Bill to Customer No.") then begin
                if ChangedFieldsOnBilltoCustomer(WebshopDocumentHeader_PT, BillCustomer_LT) then begin
                    BillCustomer_LT.Validate(Name, WebshopDocumentHeader_PT."name (Billing)");
                    BillCustomer_LT.Validate("Name 2", WebshopDocumentHeader_PT."name2 (Billing)");
                    // TODO Customer_LT.Validate("Address Part 1",StoreOrderHeader_PT.street);
                    // TODO Customer_LT.Validate("Address Part 2",StoreOrderHeader_PT.housenumber);
                    // TODO Customer_LT."Company Name" := StoreOrderHeader_PT.addressSupplement;

                    BillCustomer_LT."Post Code" := WebshopDocumentHeader_PT."zip (Billing)";
                    BillCustomer_LT."Country/Region Code" := WebshopDocumentHeader_PT."Bill Country/Region Code";
                    BillCustomer_LT.County := WebshopDocumentHeader_PT."state (Billing)";
                    BillCustomer_LT."Phone No." := WebshopDocumentHeader_PT."phone (Billing)";
                    BillCustomer_LT.City := WebshopDocumentHeader_PT."city (Billing)";
                    BillCustomer_LT."Currency Code" := WebshopDocumentHeader_PT."Currency Code";
                    BillCustomer_LT."Language Code" := WebshopDocumentHeader_PT."Language Code";
                    BillCustomer_LT."E-Mail" := WebshopDocumentHeader_PT."email (Billing)";
                    BillCustomer_LT."Address 2" := WebshopDocumentHeader_PT."addressSecondLine (Billing)";
                    BillCustomer_LT."Customer Posting Group" := WebshopPropertiesAssigned_LT."Customer Posting Group";
                    BillCustomer_LT.Validate("Gen. Bus. Posting Group", WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group");
                    BillCustomer_LT.Address := BillAddress_L;
                    if BillCustomer_LT."VAT Bus. Posting Group" = '' then
                        BillCustomer_LT.Validate("VAT Bus. Posting Group", WebshopPropertiesAssigned_LT."VAT Bus. Posting Group");

                    BillCustomer_LT.Modify(true);

                    // Kontakte aktualisieren
                    CustContUpdate_LC.OnModify(BillCustomer_LT);
                end;
            end else begin
                // Debitor neu erzeugen
                BillCustomer_LT."No." := WebshopDocumentHeader_PT."Bill to Customer No.";
                // TODO Customer_LT.Salutation := StoreOrderHeader_PT.salutation;
                BillCustomer_LT.Address := BillAddress_L;
                BillCustomer_LT.Validate(Name, WebshopDocumentHeader_PT."name (Billing)");
                BillCustomer_LT.Validate("Name 2", WebshopDocumentHeader_PT."name2 (Billing)");
                BillCustomer_LT."Post Code" := WebshopDocumentHeader_PT."zip (Billing)";
                BillCustomer_LT."Country/Region Code" := WebshopDocumentHeader_PT."Bill Country/Region Code";
                BillCustomer_LT.County := WebshopDocumentHeader_PT."state (Billing)";
                BillCustomer_LT."Phone No." := WebshopDocumentHeader_PT."phone (Billing)";
                BillCustomer_LT.City := WebshopDocumentHeader_PT."city (Billing)";
                BillCustomer_LT."E-Mail" := WebshopDocumentHeader_PT."email (Billing)";
                BillCustomer_LT."Currency Code" := WebshopDocumentHeader_PT."Currency Code";
                BillCustomer_LT."Language Code" := WebshopDocumentHeader_PT."Language Code";
                BillCustomer_LT."Address 2" := WebshopDocumentHeader_PT."addressSecondLine (Billing)";
                BillCustomer_LT."Customer Posting Group" := WebshopPropertiesAssigned_LT."Customer Posting Group";
                BillCustomer_LT.Validate("Gen. Bus. Posting Group", WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group");

                if BillCustomer_LT."VAT Bus. Posting Group" = '' then
                    BillCustomer_LT.Validate("VAT Bus. Posting Group", WebshopPropertiesAssigned_LT."VAT Bus. Posting Group");

                BillCustomer_LT."Prices Including VAT" := true;
                BillCustomer_LT.Insert(true);
            end;
        end;

        // Debitoren vom Webshop müssen nicht mehr an den Webshop gesendet werden
        Customer_LT.Modify();

        // Lieferadresse evtl. erzeugen und auf Debitor übernehmen
        CheckShippingAddress(WebshopDocumentHeader_PT, Customer_LT);
    end;

    [Scope('OnPrem')]
    procedure CheckShippingAddress(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; Customer_PT: Record Customer)
    var
        ShiptoAddress_LT: Record "Ship-to Address";
        CountryRegion_LT: Record "Country/Region";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        Address_L: Text[1024];
        FormatTxt: Label '%1 %2', Comment = '%1 %2';
    begin
        // Lieferadresse anlegen oder aktualisieren
        Clear(ShiptoAddress_LT);

        if WebshopDocumentHeader_PT."housenumber (Shipping)" <> '' then
            Address_L := StrSubstNo(FormatTxt, WebshopDocumentHeader_PT."street (Shipping)", WebshopDocumentHeader_PT."housenumber (Shipping)")
        else
            Address_L := WebshopDocumentHeader_PT."street (Shipping)";

        if IsShippingAddressDiff(WebshopDocumentHeader_PT) then begin
            // zunächst prüfen ob es die Lieferadresse bereits gibt
            // case-insensitive
            // BEDAV USC 02.11.15 Filterbefehle überarbeitet
            ShiptoAddress_LT.Reset();
            ShiptoAddress_LT.SetRange("Customer No.", WebshopDocumentHeader_PT."Customer No.");

            if WebshopDocumentHeader_PT."name (Shipping)" = '' then
                ShiptoAddress_LT.SetRange(Name, '')
            else
                ShiptoAddress_LT.SetFilter(Name, '%1', '@' + WebshopDocumentHeader_PT."name (Shipping)");

            if WebshopDocumentHeader_PT."name2 (Shipping)" = '' then
                ShiptoAddress_LT.SetRange("Name 2", '')
            else
                ShiptoAddress_LT.SetFilter("Name 2", '%1', '@' + WebshopDocumentHeader_PT."name2 (Shipping)");

            if Address_L = '' then
                ShiptoAddress_LT.SetRange(Address, '')
            else
                ShiptoAddress_LT.SetFilter(Address, '%1', '@' + Address_L);

            // TODO ShiptoAddress_LT.SetFilter(Company,'%1','@' + StoreOrderHeader_PT."addressSupplement (Shipping)");
            if WebshopDocumentHeader_PT."zip (Shipping)" = '' then
                ShiptoAddress_LT.SetRange("Post Code", '')
            else
                ShiptoAddress_LT.SetFilter("Post Code", '%1', '@' + WebshopDocumentHeader_PT."zip (Shipping)");

            if WebshopDocumentHeader_PT."city (Shipping)" = '' then
                ShiptoAddress_LT.SetRange(City, '')
            else
                ShiptoAddress_LT.SetFilter(City, '%1', '@' + WebshopDocumentHeader_PT."city (Shipping)");

            if WebshopDocumentHeader_PT."Ship-to Country/Region Code" = '' then
                ShiptoAddress_LT.SetRange("Country/Region Code", '')
            else
                ShiptoAddress_LT.SetFilter("Country/Region Code", '%1', '@' + WebshopDocumentHeader_PT."Ship-to Country/Region Code");

            if WebshopDocumentHeader_PT."state (Shipping)" = '' then
                ShiptoAddress_LT.SetRange(County, '')
            else
                ShiptoAddress_LT.SetFilter(County, '%1', '@' + WebshopDocumentHeader_PT."state (Shipping)");

            ShiptoAddress_LT.SetRange("Phone No.", WebshopDocumentHeader_PT."phone (Shipping)");

            if WebshopDocumentHeader_PT."state (Shipping)" = '' then
                ShiptoAddress_LT.SetRange("Address 2", '')
            else
                ShiptoAddress_LT.SetFilter("Address 2", '%1', '@' + WebshopDocumentHeader_PT."addressSecondLine (Shipping)");

            // TODO ShiptoAddress_LT.SetFilter("Address Part 2",'%1','@' + StoreOrderHeader_PT."housenumber (Shipping)");

            if not ShiptoAddress_LT.Find('-') then begin
                // neue Adresse anlegen
                Clear(ShiptoAddress_LT);
                ShiptoAddress_LT.Init();
                ShiptoAddress_LT.Code := GetNewShipToAddressCode(WebshopDocumentHeader_PT."Customer No.");
                ShiptoAddress_LT."Customer No." := WebshopDocumentHeader_PT."Customer No.";
                ShiptoAddress_LT.Name := WebshopDocumentHeader_PT."name (Shipping)";
                ShiptoAddress_LT."Name 2" := WebshopDocumentHeader_PT."name2 (Shipping)";

                // TODO ShiptoAddress_LT.Company := StoreOrderHeader_PT."addressSupplement (Shipping)";
                // TODO ShiptoAddress_LT.Salutation := StoreOrderHeader_PT."salutation (Shipping)";
                // TODO ShiptoAddress_LT.Validate("Address Part 1",StoreOrderHeader_PT."street (Shipping)");
                // TODO ShiptoAddress_LT.Validate("Address Part 2",StoreOrderHeader_PT."housenumber (Shipping)");
                ShiptoAddress_LT."Post Code" := WebshopDocumentHeader_PT."zip (Shipping)";
                ShiptoAddress_LT.City := WebshopDocumentHeader_PT."city (Shipping)";
                ShiptoAddress_LT."Country/Region Code" := WebshopDocumentHeader_PT."Ship-to Country/Region Code";
                ShiptoAddress_LT.County := WebshopDocumentHeader_PT."state (Shipping)";
                ShiptoAddress_LT."Phone No." := WebshopDocumentHeader_PT."phone (Shipping)";
                ShiptoAddress_LT.Address := Address_L;
                ShiptoAddress_LT."Address 2" := WebshopDocumentHeader_PT."addressSecondLine (Shipping)";

                CountryRegion_LT.Get(ShiptoAddress_LT."Country/Region Code");
                WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                            WebshopDocumentHeader_PT."Webshop Channel Code",
                                                            '',
                                                             '',
                                                            Database::"Country/Region",
                                                            CountryRegion_LT.Code,
                                                            '',
                                                            '');

                WebshopPropertiesAssigned_LT.TestField("Customer Posting Group");
                WebshopPropertiesAssigned_LT.TestField("Gen. Bus. Posting Group");
                WebshopPropertiesAssigned_LT.TestField("VAT Bus. Posting Group");
                // TODO ShiptoAddress_LT."Customer Posting Group" := WebshopPropertiesAssigned_LT."Customer Posting Group";
                // TODO ShiptoAddress_LT.Validate("Gen. Bus. Posting Group",WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group");  // wg. VAT
                // TODO MwSt
                // TODO ShiptoAddress_LT."Currency Code" := WebshopDocumentHeader_PT."Currency Code";

                ShiptoAddress_LT.Insert();
            end else begin
                CountryRegion_LT.Get(ShiptoAddress_LT."Country/Region Code");  // muss existieren
                WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                            WebshopDocumentHeader_PT."Webshop Channel Code",
                                                            '',
                                                             '',
                                                            Database::"Country/Region",
                                                            CountryRegion_LT.Code,
                                                            '',
                                                            '');

                WebshopPropertiesAssigned_LT.TestField("Customer Posting Group");
                WebshopPropertiesAssigned_LT.TestField("Gen. Bus. Posting Group");
                WebshopPropertiesAssigned_LT.TestField("VAT Bus. Posting Group");

                // Buchungsgruppen abhängig vom Debitor
                // TODO ShiptoAddress_LT."Customer Posting Group" := WebshopPropertiesAssigned_LT."Customer Posting Group";
                // TODO ShiptoAddress_LT.Validate("Gen. Bus. Posting Group",WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group");  // wg. VAT
                // TODO MwSt
                ShiptoAddress_LT.Modify();
            end;
        end;

        WebshopDocumentHeader_PT."Ship-to Code" := ShiptoAddress_LT.Code;
        WebshopDocumentHeader_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CheckOnlyRessourcesAccounts(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
    begin
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
        WebshopDocumentLine_LT.SetFilter("Line Type", '%1', 1); //Artikel
        if WebshopDocumentLine_LT.IsEmpty() then
            exit(true)
        else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure ChangedFieldsOnCustomer(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; Customer_PT: Record Customer): Boolean
    var
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopChannel_LT: Record "BET FN WS Channel";
        Address_L: Text[1024];
        FormatTxt: Label '%1 %2', Comment = '%1 %2';
    begin
        if WebshopDocumentHeader_PT.housenumber <> '' then
            Address_L := StrSubstNo(FormatTxt, WebshopDocumentHeader_PT.street, WebshopDocumentHeader_PT.housenumber)
        else
            Address_L := WebshopDocumentHeader_PT.street;

        WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");
        if not WebshopChannel_LT."Allow Contact Modification" then
            exit(false);

        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                    WebshopDocumentHeader_PT."Webshop Channel Code",
                                                    '',
                                                    '',
                                                    Database::"Country/Region",
                                                    WebshopDocumentHeader_PT."Country/Region Code",
                                                    '',
                                                    '');

        if (UpperCase(Customer_PT.Name) <> UpperCase(WebshopDocumentHeader_PT.name)) or
           (UpperCase(Customer_PT."Name 2") <> UpperCase(WebshopDocumentHeader_PT.name2)) or
           // TODO (UpperCase(Customer_LT.Salutation) <> UpperCase(StoreOrderHeader_PT.salutation)) OR
           (UpperCase(Customer_PT.Address) <> UpperCase(Address_L)) or
           (UpperCase(Customer_PT."Address 2") <> UpperCase(WebshopDocumentHeader_PT.addressSecondLine)) or
           // TODO (UpperCase(Customer_LT."Company Name") <> UpperCase(StoreOrderHeader_PT.addressSupplement)) OR
           (UpperCase(Customer_PT."Post Code") <> UpperCase(WebshopDocumentHeader_PT.zip)) or
           (Customer_PT."Country/Region Code" <> WebshopDocumentHeader_PT."Country/Region Code") or
           (UpperCase(Customer_PT."Phone No.") <> UpperCase(WebshopDocumentHeader_PT.phone)) or
           (UpperCase(Customer_PT.City) <> UpperCase(WebshopDocumentHeader_PT.city)) or
           (Customer_PT."Currency Code" <> WebshopDocumentHeader_PT."Currency Code") or
           (Customer_PT."Language Code" <> WebshopDocumentHeader_PT."Language Code") or
           (UpperCase(Customer_PT."E-Mail") <> UpperCase(WebshopDocumentHeader_PT.email)) or
           (Customer_PT."Customer Posting Group" <> WebshopPropertiesAssigned_LT."Customer Posting Group") or
           (Customer_PT."Gen. Bus. Posting Group" <> WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group")

        then begin
            // TODO (UpperCase(Customer_LT."Address Part 2") <> UpperCase(StoreOrderHeader_PT.housenumber)) OR
            // TODO (UpperCase(Customer_LT."Address 2") <> UpperCase(StoreOrderHeader_PT.adressSecondLine)) OR
            // TODO Customer_LT.Salutation := StoreOrderHeader_PT.salutation;

            exit(true)
        end else begin
            exit(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckBilltoCustomer(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopContact_LT: Record "BET FN WS Contact";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        Contact_LT: Record Contact;
        Customer_LT: Record Customer;
        BETFNWSContactImportMgt: Codeunit "BET FN WS Contact Import Mgt";
        IsEmptyErr: Label '%1 is empty.', Comment = '%1';
        ChangedValuesOnContactNotAllowedErr: Label 'Changed Values on Contact are not allowed.';
        ErrorInDataErr: Label 'Error in the data (%1 : %2  , %3 : %4 )', Comment = '%1 %2 %3 %4';
        IncorrectContactChangesErr: Label 'incorrect contact changes exist for contact %1.', Comment = '%1';
        NotProcessedContactChangesErr: Label 'not processed contact changes exist for contact %1.', Comment = '%1';
        SetupIsNotCorrectErr: Label 'Setup for Country/Region %1 and Webshop Channel %2 not correct.', Comment = '%1 %2';
        SetupDoesNotExistErr: Label 'Setup for Country/Region %1 and Webshop Channel %2 not exists.', Comment = '%1 %2';
    begin
        // Kontakt prüfen Billing to !!
        // wenn kein Bill to Kontakt eingetragen ist, dann müssen die weiteren Felder auch nicht untersucht werden.
        if WebshopDocumentHeader_PT."contactNo (Billing)" = '' then
            exit(true);   // True

        if WebshopDocumentHeader_PT."contactNo (Billing)" = WebshopDocumentHeader_PT.contactNo then
            exit(true);

        if (WebshopDocumentHeader_PT."contactNo (Billing)" = '') or not Contact_LT.Get(WebshopDocumentHeader_PT."contactNo (Billing)") then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("contactNo (Billing)"), false);
            exit(false);
        end;
        WebshopDocumentHeader_PT."Bill to Contact No." := Contact_LT."No.";

        WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");

        // Importcontainer Kontakte prüfen
        Clear(WebshopContact_LT);
        WebshopContact_LT.SetCurrentKey("Has Error", "Contact Created", Skip);
        WebshopContact_LT.SetRange(Skip, false);
        WebshopContact_LT.SetRange("Contact Created", false);
        WebshopContact_LT.SetRange(contactNo, WebshopDocumentHeader_PT."contactNo (Billing)");
        if WebshopContact_LT.FindLast() then begin
            if WebshopContact_LT."Has Error" then begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(NotProcessedContactChangesErr, WebshopDocumentHeader_PT."contactNo (Billing)"), false);
                exit(false);
            end else begin
                WriteError(WebshopDocumentHeader_PT, StrSubstNo(IncorrectContactChangesErr, WebshopDocumentHeader_PT."contactNo (Billing)"), false);
                exit(false);
            end;
        end;

        if WebshopDocumentHeader_PT."customerNo (Billing)" <> '' then begin
            if not Customer_LT.Get(WebshopDocumentHeader_PT."customerNo (Billing)") then begin
                WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("customerNo (Billing)"), false);
                exit(false);
            end;
        end else begin
            if not FindCustomerFromContact(Contact_LT, Customer_LT) then begin
                // Kein Kunden gefunden, muss dieser angelegt werden
                Contact_LT.CreateCustomerFromTemplate(BETFNWSContactImportMgt.GetDefCustTemplCodeForWSChannel(WebshopDocumentHeader_PT."Webshop Channel Code"));
                Contact_LT.Get(Contact_LT."No.");
                if Contact_LT."BET FN Customer Number" = '' then begin
                    WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("customerNo (Billing)"), false);
                    exit(false);
                end else begin
                    Customer_LT.Get(Contact_LT."BET FN Customer Number");
                end;
            end;

            WebshopDocumentHeader_PT."customerNo (Billing)" := Customer_LT."No.";
        end;
        WebshopDocumentHeader_PT."Bill to Customer No." := WebshopDocumentHeader_PT."customerNo (Billing)";

        if Customer_LT.Blocked <> Customer_LT.Blocked::" " then begin
            WriteError(WebshopDocumentHeader_PT, Customer_LT.FieldCaption(Blocked), false);
            exit(false);
        end;

        // Ländereinrichtung / Buchungsgruppen Bill-to
        if not EvaluateCountry(WebshopDocumentHeader_PT."Bill Country/Region Code", WebshopDocumentHeader_PT."iso_country (Billing)", true) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("iso_country (Billing)"), false);
            exit(false);
        end;
        if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                WebshopDocumentHeader_PT."Webshop Channel Code",
                                                '',
                                                 '',
                                                Database::"Country/Region",
                                                WebshopDocumentHeader_PT."Bill Country/Region Code",
                                                '',
                                                '')
        then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupDoesNotExistErr, WebshopDocumentHeader_PT."Bill Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;
        if (WebshopPropertiesAssigned_LT."Customer Posting Group" = '') or (WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group" = '') or (WebshopPropertiesAssigned_LT."VAT Bus. Posting Group" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(SetupIsNotCorrectErr, WebshopDocumentHeader_PT."Ship-to Country/Region Code", WebshopDocumentHeader_PT."Webshop Channel Code"), false);
            exit(false);
        end;

        if (WebshopDocumentHeader_PT."name (Billing)" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(IsEmptyErr, WebshopDocumentHeader_PT.FieldCaption("name (Billing)")), false);
            exit(false);
        end;

        if (WebshopDocumentHeader_PT."street (Billing)" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(IsEmptyErr, WebshopDocumentHeader_PT.FieldCaption("street (Billing)")), false);
            exit(false);
        end;

        if (WebshopDocumentHeader_PT."housenumber (Billing)" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(IsEmptyErr, WebshopDocumentHeader_PT.FieldCaption("housenumber (Billing)")), false);
            exit(false);
        end;

        if (WebshopDocumentHeader_PT."zip (Billing)" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(IsEmptyErr, WebshopDocumentHeader_PT.FieldCaption("zip (Billing)")), false);
            exit(false);
        end;

        if (WebshopDocumentHeader_PT."city (Billing)" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(IsEmptyErr, WebshopDocumentHeader_PT.FieldCaption("city (Billing)")), false);
            exit(false);
        end;

        if (WebshopDocumentHeader_PT."iso_country (Billing)" = '') then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(IsEmptyErr, WebshopDocumentHeader_PT.FieldCaption("iso_country (Billing)")), false);
            exit(false);
        end;

        if not (Customer_LT.Name = WebshopDocumentHeader_PT."name (Billing)") then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(ErrorInDataErr, WebshopDocumentHeader_PT.FieldCaption("iso_country (Billing)"), WebshopDocumentHeader_PT."iso_country (Billing)",
            Customer_LT.FieldCaption(Name), Customer_LT.Name), false);
            exit(false);
        end;

        if not (Customer_LT.Address = WebshopDocumentHeader_PT."street (Billing)") then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(ErrorInDataErr, WebshopDocumentHeader_PT.FieldCaption("street (Billing)"), WebshopDocumentHeader_PT."street (Billing)",
            Customer_LT.FieldCaption(Address), Customer_LT.Address), false);
            exit(false);
        end;

        if not (Customer_LT."Post Code" = WebshopDocumentHeader_PT."zip (Billing)") then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(ErrorInDataErr, WebshopDocumentHeader_PT.FieldCaption("zip (Billing)"), WebshopDocumentHeader_PT."zip (Billing)",
            Customer_LT.FieldCaption("Post Code"), Customer_LT."Post Code"), false);
            exit(false);
        end;

        if not (Customer_LT.City = WebshopDocumentHeader_PT."city (Billing)") then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(ErrorInDataErr, WebshopDocumentHeader_PT.FieldCaption("city (Billing)"), WebshopDocumentHeader_PT."city (Billing)",
            Customer_LT.FieldCaption(City), Customer_LT.City), false);
            exit(false);
        end;

        if not (Customer_LT."Country/Region Code" = WebshopDocumentHeader_PT."iso_country (Billing)") then begin
            WriteError(WebshopDocumentHeader_PT, StrSubstNo(ErrorInDataErr, WebshopDocumentHeader_PT.FieldCaption("iso_country (Billing)"), WebshopDocumentHeader_PT."iso_country (Billing)",
            Customer_LT.FieldCaption("Country/Region Code"), Customer_LT."Country/Region Code"), false);
            exit(false);
        end;

        if (StrLen(WebshopDocumentHeader_PT."street (Billing)" + WebshopDocumentHeader_PT."housenumber (Billing)") + 1) > MaxStrLen(Customer_LT.Address) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("street (Billing)"), false);
            exit(false);
        end;

        if StrLen(WebshopDocumentHeader_PT."city (Billing)") > MaxStrLen(Customer_LT.City) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("city (Billing)"), false);
            exit(false);
        end;

        if not EvaluateCountry(WebshopDocumentHeader_PT."Bill Country/Region Code", WebshopDocumentHeader_PT."iso_country (Billing)", false) then begin
            WriteError(WebshopDocumentHeader_PT, WebshopDocumentHeader_PT.FieldCaption("iso_country (Billing)"), false);
            exit(false);
        end;

        // Prüfung ob Update auf Debitor erlaubt ist und ob überhaupt was geändert wurde
        if not WebshopChannel_LT."Allow Contact Modification" and ChangedFieldsOnBilltoCustomer(WebshopDocumentHeader_PT, Customer_LT) then begin
            WriteError(WebshopDocumentHeader_PT, ChangedValuesOnContactNotAllowedErr, false);
            exit(false);
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ChangedFieldsOnBilltoCustomer(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; Customer_PT: Record Customer): Boolean
    var
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        Address_L: Text[1024];
        FormatTxt: Label '%1 %2', Comment = '%1 %2';
    begin
        if WebshopDocumentHeader_PT."housenumber (Billing)" <> '' then
            Address_L := StrSubstNo(FormatTxt, WebshopDocumentHeader_PT."street (Billing)", WebshopDocumentHeader_PT."housenumber (Billing)")
        else
            Address_L := WebshopDocumentHeader_PT."street (Billing)";

        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                    WebshopDocumentHeader_PT."Webshop Channel Code",
                                                    '',
                                                    '',
                                                    Database::"Country/Region",
                                                    WebshopDocumentHeader_PT."Bill Country/Region Code",
                                                    '',
                                                    '');

        if (UpperCase(Customer_PT.Name) <> UpperCase(WebshopDocumentHeader_PT."name (Billing)")) or
           (UpperCase(Customer_PT."Name 2") <> UpperCase(WebshopDocumentHeader_PT."name2 (Billing)")) or

           // TODO (UpperCase(Customer_LT.Salutation) <> UpperCase(StoreOrderHeader_PT.salutation)) OR
           (UpperCase(Customer_PT.Address) <> UpperCase(Address_L)) or
           (UpperCase(Customer_PT."Address 2") <> UpperCase(WebshopDocumentHeader_PT.addressSecondLine)) or
           // TODO (UpperCase(Customer_LT."Company Name") <> UpperCase(StoreOrderHeader_PT.addressSupplement)) OR
           (UpperCase(Customer_PT."Post Code") <> UpperCase(WebshopDocumentHeader_PT."zip (Billing)")) or
           (Customer_PT."Country/Region Code" <> WebshopDocumentHeader_PT."Bill Country/Region Code") or
           (UpperCase(Customer_PT."Phone No.") <> UpperCase(WebshopDocumentHeader_PT."phone (Billing)")) or
           (UpperCase(Customer_PT.City) <> UpperCase(WebshopDocumentHeader_PT."city (Billing)")) or
           (Customer_PT."Currency Code" <> WebshopDocumentHeader_PT."Currency Code") or
           (Customer_PT."Language Code" <> WebshopDocumentHeader_PT."Language Code") or
           (UpperCase(Customer_PT."E-Mail") <> UpperCase(WebshopDocumentHeader_PT."email (Billing)")) or
           (Customer_PT."Customer Posting Group" <> WebshopPropertiesAssigned_LT."Customer Posting Group") or
           (Customer_PT."Gen. Bus. Posting Group" <> WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group")
        then
            // TODO (UpperCase(Customer_LT."Address Part 2") <> UpperCase(StoreOrderHeader_PT.housenumber)) OR
            // TODO (UpperCase(Customer_LT."Address 2") <> UpperCase(StoreOrderHeader_PT.adressSecondLine)) OR
            // TODO Customer_LT.Salutation := StoreOrderHeader_PT.salutation;

            exit(true)
        else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure CheckAvailability(var WebshopDocumentLine_PT: Record "BET FN WS Document Line"; WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; WebshopChannel_PT: Record "BET FN WS Channel"): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        AvailabilityQty_L: Decimal;
        AvailabilityAndQuantityIsErr: Label 'Availability is %1. The Sale Quantity is %2.', Comment = '%1 %2';
    begin
        if not WebshopChannel_PT."Check Availability On Import" then
            exit(true);

        if WebshopDocumentHeader_PT."Ignore Availability" then
            exit(true);

        // ggfs. die Auftragsart in der Schnittstelle mitgeben und von dort abhängig machen
        if WebshopDocumentHeader_PT."Document Type" <> WebshopDocumentHeader_PT."Document Type"::Order then
            exit(true);

        if WebshopDocumentLine_PT."Line Type" <> 1 then
            exit(true);

        if WebshopDocumentHeader_PT."Has Error" then
            exit(false);

        ItemVariant_LT.Get(WebshopDocumentLine_PT."Item No.", WebshopDocumentLine_PT."Variant Code");
        Clear(AvailabilityCalcMgt_LC);
        AvailabilityQty_L := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_LT,
                                                      WebshopDocumentHeader_PT."Import Date",
                                                      WebshopChannel_PT."Sales Location Code Webshop");

        WebshopDocumentLine_PT."Availability Quantity" := AvailabilityQty_L;
        if WebshopDocumentLine_PT.Quantity > AvailabilityQty_L then begin
            WriteErrorLine(WebshopDocumentHeader_PT, StrSubstNo(AvailabilityAndQuantityIsErr, AvailabilityQty_L, WebshopDocumentLine_PT.Quantity), WebshopDocumentLine_PT, false);
            exit(false);
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CreateOrderHeader(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; var SalesHeader_PT: Record "Sales Header")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopSetup_LT: Record "BET FN WS Setup";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
    begin
        SalesHeader_PT.Init();

        SalesHeader_PT."Document Type" := WebshopDocumentHeader_PT."Document Type";
        SalesHeader_PT."No." := WebshopDocumentHeader_PT.orderId; //BEDAV HW 27.10.15 statt SalesHeader_PT."No." := '';

        WebshopChannel_LT.Get(WebshopDocumentHeader_PT.webshopChannel);
        if not WebshopChannel_LT."Use Origin Document No." then
            SalesHeader_PT."No." := '';

        SalesHeader_PT.SetHideValidationDialog(true);
        SalesHeader_PT.Insert(true);

        // bei mehreren Shops können Sie die Nummern wiederholen, deswegen Kanal und orderID merken und separate Nummer ziehen
        SalesHeader_PT."External Document No." := WebshopDocumentHeader_PT.orderId;
        SalesHeader_PT."BET FN WS Channel Code" := WebshopDocumentHeader_PT."Webshop Channel Code";

        WebshopChannel_LT.Get(WebshopDocumentHeader_PT.webshopChannel);
        WebshopSetup_LT.Get();

        if WebshopChannel_LT."Order Type Webshop" <> '' then
            SalesHeader_PT."BET FN Order Type Variable" := WebshopChannel_LT."Order Type Webshop"
        else
            SalesHeader_PT."BET FN Order Type Variable" := WebshopSetup_LT."Order Type Webshop";

        SalesHeader_PT.Validate("Sell-to Customer No.", WebshopDocumentHeader_PT."Customer No.");

        //BEDAV SF 02.09.15...
        if (WebshopDocumentHeader_PT."Bill to Customer No." <> '') and (SalesHeader_PT."Bill-to Customer No." <> WebshopDocumentHeader_PT."Bill to Customer No.")
        then
            SalesHeader_PT.Validate("Bill-to Customer No.", WebshopDocumentHeader_PT."Bill to Customer No.");
        //...BEDAV SF 02.09.15

        SalesHeader_PT.Validate("Ship-to Code", WebshopDocumentHeader_PT."Ship-to Code");

        if SalesHeader_PT."Sell-to Country/Region Code" <> SalesHeader_PT."Ship-to Country/Region Code" then begin    // Abweichendes Lieferland
            WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                             WebshopDocumentHeader_PT."Webshop Channel Code",
                                             '',
                                              '',
                                             Database::"Country/Region",
                                             WebshopDocumentHeader_PT."Ship-to Country/Region Code",
                                             '',
                                             '');
            SalesHeader_PT.Validate("Customer Posting Group", WebshopPropertiesAssigned_LT."Customer Posting Group");
            SalesHeader_PT.Validate("Gen. Bus. Posting Group", WebshopPropertiesAssigned_LT."Gen. Bus. Posting Group");
            SalesHeader_PT.Validate("VAT Bus. Posting Group", WebshopPropertiesAssigned_LT."VAT Bus. Posting Group");
        end;

        SalesHeader_PT.Validate("Order Date", WebshopDocumentHeader_PT."Order Date");
        SalesHeader_PT.Validate("Requested Delivery Date", WebshopDocumentHeader_PT."Order Date");

        //BEDAV SF 16.02.16...
        if WebshopDocumentHeader_PT."Warhouse Shipment Date" <> 0D then
            SalesHeader_PT.Validate("Shipment Date", WebshopDocumentHeader_PT."Warhouse Shipment Date");
        //...BEDAV SF 16.02.16

        SalesHeader_PT.Validate("Shipping Agent Code", WebshopDocumentHeader_PT."Shipping Agent Code");
        SalesHeader_PT.Validate("Shipping Agent Service Code", WebshopDocumentHeader_PT."Shipping Agent Service Code");
        SalesHeader_PT.Validate("Payment Method Code", WebshopDocumentHeader_PT."Payment Method Code");

        SalesHeader_PT.Validate("Location Code", WebshopChannel_LT."Sales Location Code Webshop");

        SalesHeader_PT.Validate("BET FN Per Order One Whse Shpt", WebshopChannel_LT."Per Order one Whs.Shipment"); //BEDAV SF 19.02.16

        SalesHeader_PT."BET FN Freight Cost From Shop" := WebshopChannel_LT."Freight Cost From Shop"; //BEDAV SF 01.03.16
        //BEDAV SF 02.09.15 ...
        //nach oben verschoben, da sonst durch Bill To Validierung Payment methode unter anderem verloren gehen
        //IF WebshopDocumentHeader_PT."Bill to Customer No." <> '' THEN
        //  SalesHeader_PT.Validate("Bill-to Customer No.",WebshopDocumentHeader_PT."Bill to Customer No.");
        //...BEDAV SF 02.09.15

        // TODO SalesHeader_PT.TXID := StoreOrderHeader_PT.transactionId;
        // TODO SalesHeader_PT."Point Of Sale" := StoreOrderHeader_PT.client;
        SalesHeader_PT.Modify(true);

        if WebshopDocumentHeader_PT.customerComment <> '' then
            CreateSalesComment(SalesHeader_PT, WebshopDocumentHeader_PT.customerComment);
    end;

    [Scope('OnPrem')]
    procedure CreateOrderLines(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; SalesHeader_PT: Record "Sales Header")
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        SalesLine_LT: Record "Sales Line";
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        CouponSaleLbl: Label 'Coupon Sale';
        CouponCashLbl: Label 'Coupon Cash';
    begin
        // Auftragszeilen anlegen
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");

        Customer_LT.Get(WebshopDocumentHeader_PT."Customer No.");

        // WebshopDocumentLine_LT.SetFilter("Line Type",'<>%1',4);  // Versandkosten werden am Ende geprüft, inkl. Kopf
        WebshopDocumentLine_LT.SetFilter("Line Type", '<>%1&<>%2', 4, 6);  // Versandkosten uns Zahlartkosten werden am Ende geprpüft

        //BEDAV SF 15.02.16...Findset unter Setfilter --> Code ware vorher unter Customer_LT.get
        if not WebshopDocumentLine_LT.FindSet(true, false) then
            exit;
        //...BEDAV SF 15.02.16

        repeat
            Clear(SalesLine_LT);
            SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
            SalesLine_LT."Document No." := SalesHeader_PT."No.";
            SalesLine_LT."Line No." := WebshopDocumentLine_LT."Line No.";
            SalesLine_LT.Insert(true);

            // 1: Artikel
            // 2: Gutschein
            // 3: Nachlass
            // 4: Versandkosten
            // 5: Gutscheineinlösung

            // 7: Textpositionen //BEDAV SF 07.09.15

            case WebshopDocumentLine_LT."Line Type" of
                1:
                    begin   // Artikel ...
                        Item_LT.Get(WebshopDocumentLine_LT."Item No.");
                        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.Validate("No.", WebshopDocumentLine_LT."Item No.");
                        SalesLine_LT.Validate("Variant Code", WebshopDocumentLine_LT."Variant Code");

                    end;  // ... Artikel

                2:
                    begin   // Gutscheinkauf ...
                            // Konto finden
                        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                        WebshopDocumentHeader_PT."Webshop Channel Code",
                                                        '',
                                                        '',
                                                        Database::"Country/Region",
                                                        WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                        '',
                                                        '');

                        case WebshopPropertiesAssigned_LT."Voucher Type" of
                            WebshopPropertiesAssigned_LT."Voucher Type"::Resource:
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Resource);
                            WebshopPropertiesAssigned_LT."Voucher Type"::"G/L Account":
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::"G/L Account");
                        end;

                        SalesLine_LT.Validate("No.", WebshopPropertiesAssigned_LT."Voucher No.");
                        SalesLine_LT.Description := CouponSaleLbl;

                        // TODO SalesLine_LT."Coupon Code" := StoreOrderLine_LT.voucherCode;

                    end;    // ... Gutscheinkauf


                3:
                    begin   // Nachlass ...
                            // Konto finden
                        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                        WebshopDocumentHeader_PT."Webshop Channel Code",
                                                        '',
                                                        '',
                                                        Database::"Country/Region",
                                                        WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                        '',
                                                        '');

                        case WebshopPropertiesAssigned_LT."Discount Type" of
                            WebshopPropertiesAssigned_LT."Discount Type"::Resource:
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Resource);
                            WebshopPropertiesAssigned_LT."Discount Type"::"G/L Account":
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::"G/L Account");
                        end;

                        SalesLine_LT.Validate("No.", WebshopPropertiesAssigned_LT."Discount No.");

                    end;        // ... Nachlass

                4:
                    begin   // Versandkosten ...
                            // Konto finden
                        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                        WebshopDocumentHeader_PT."Webshop Channel Code",
                                                        '',
                                                        '',
                                                        Database::"Country/Region",
                                                        WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                        '',
                                                        '');

                        case WebshopPropertiesAssigned_LT."Freight Charge Type" of
                            WebshopPropertiesAssigned_LT."Freight Charge Type"::Resource:
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Resource);
                            WebshopPropertiesAssigned_LT."Freight Charge Type"::"G/L Account":
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::"G/L Account");
                        end;

                        SalesLine_LT.Validate("No.", WebshopPropertiesAssigned_LT."Freight Charge No.");

                    end;        // ... Versandkosten

                5:
                    begin   // Gutscheineinlösung ...
                            // Konto finden
                        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                        WebshopDocumentHeader_PT."Webshop Channel Code",
                                                        '',
                                                        '',
                                                        Database::"Country/Region",
                                                        WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                                        '',
                                                        '');

                        case WebshopPropertiesAssigned_LT."Voucher Type" of
                            WebshopPropertiesAssigned_LT."Voucher Type"::Resource:
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Resource);
                            WebshopPropertiesAssigned_LT."Voucher Type"::"G/L Account":
                                SalesLine_LT.Validate(Type, SalesLine_LT.Type::"G/L Account");
                        end;

                        SalesLine_LT.Validate("No.", WebshopPropertiesAssigned_LT."Voucher No.");
                        SalesLine_LT.Description := CouponCashLbl;

                        // TODO Coupon Sale
                    end;        // ... Gutscheineinlösung

                //BEDAV SF 02.09.15...
                7:
                    begin //TExtpositionen
                        SalesLine_LT.Validate(Type, SalesLine_LT.Type::" ");
                        SalesLine_LT.Validate(Description, WebshopDocumentLine_LT.Description);
                        if WebshopDocumentLine_LT."Description 2" <> '' then
                            SalesLine_LT.Validate("Description 2", WebshopDocumentLine_LT."Description 2");
                    end;
            //...BEDAV SF 02.09.15

            end;

            //BEDAV SF 07.09.15 Case gebaut , damit bei typ 7 (Textbeschreibung kein validate auf Menge etc. gemacht wird.
            case true of
                WebshopDocumentLine_LT."Line Type" <> 7:
                    begin
                        //...BEDAV SF 07.09.15
                        SalesLine_LT.Validate(Quantity, WebshopDocumentLine_LT.Quantity);
                        SalesLine_LT.Validate("Unit Price", WebshopDocumentLine_LT."Unit Price");

                        if WebshopDocumentLine_LT."Line Discount Amount" <> 0 then
                            SalesLine_LT.Validate("Line Discount Amount", WebshopDocumentLine_LT."Line Discount Amount");

                        //BEDAV SF 16.02.16...
                        if WebshopDocumentLine_LT."Warhouse Shipment Date" <> 0D then
                            SalesLine_LT.Validate("Shipment Date", WebshopDocumentLine_LT."Warhouse Shipment Date");
                        //...BEDAV SF 16.02.16

                        //BEDAV SF 07.09.15...
                    end;
            end;
            //...BEDAV SF 07.09.15
            SalesLine_LT.Modify(true);

            WebshopDocumentLine_LT."Document created" := true;
            WebshopDocumentLine_LT.Modify();

        until WebshopDocumentLine_LT.Next() = 0;

        CreateChargeFreightCostSlsOrd(WebshopDocumentHeader_PT, SalesHeader_PT);
        CreatePaymentCostSlsOrd(WebshopDocumentHeader_PT, SalesHeader_PT);
    end;

    [Scope('OnPrem')]
    procedure CreateReturnHeader(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; var SalesHeader_PT: Record "Sales Header")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        SalesHeader_PT.Init();
        SalesHeader_PT."Document Type" := WebshopDocumentHeader_PT."Document Type";
        SalesHeader_PT."No." := '';

        WebshopChannel_LT.Get(WebshopDocumentHeader_PT.webshopChannel);
        if not WebshopChannel_LT."Use Origin Document No." then
            SalesHeader_PT."No." := '';

        SalesHeader_PT.SetHideValidationDialog(true);
        SalesHeader_PT.Insert(true);

        // bei mehreren Shops können Sie die Nummern wiederholen, deswegen Kanal und orderID merken und separate Nummer ziehen
        SalesHeader_PT."External Document No." := WebshopDocumentHeader_PT.orderId;
        SalesHeader_PT."BET FN WS Channel Code" := WebshopDocumentHeader_PT."Webshop Channel Code";

        SalesHeader_PT.Validate("Sell-to Customer No.", WebshopDocumentHeader_PT."Customer No.");
        SalesHeader_PT.Validate("Ship-to Code", WebshopDocumentHeader_PT."Ship-to Code");

        SalesHeader_PT.Validate("Order Date", WebshopDocumentHeader_PT."Order Date");
        SalesHeader_PT.Validate("Requested Delivery Date", WebshopDocumentHeader_PT."Order Date");
        SalesHeader_PT.Validate("Shipping Agent Code", WebshopDocumentHeader_PT."Shipping Agent Code");
        SalesHeader_PT.Validate("Shipping Agent Service Code", WebshopDocumentHeader_PT."Shipping Agent Service Code");
        SalesHeader_PT.Validate("Payment Method Code", WebshopDocumentHeader_PT."Payment Method Code");


        WebshopChannel_LT.Get(WebshopDocumentHeader_PT.webshopChannel);
        SalesHeader_PT.Validate("Location Code", WebshopChannel_LT."Sales Location Code Webshop");

        // TODO SalesHeader_PT.TXID := StoreOrderHeader_PT.transactionId;
        // TODO SalesHeader_PT."Point Of Sale" := StoreOrderHeader_PT.client;
        SalesHeader_PT.Modify(true);

        if WebshopDocumentHeader_PT.customerComment <> '' then
            CreateSalesComment(SalesHeader_PT, WebshopDocumentHeader_PT.customerComment);
    end;

    [Scope('OnPrem')]
    procedure CreateReturnLines(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; SalesHeader_PT: Record "Sales Header")
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        SalesLine_LT: Record "Sales Line";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        QuantityToSet_L: Integer;
    begin
        // Auftragszeilen anlegen
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");

        if not WebshopDocumentLine_LT.FindSet(true, false) then
            exit;

        repeat

            // 1: Artikel
            // 7: Textpositionen
            // mehr nicht definiert
            case WebshopDocumentLine_LT."Line Type" of
                1:
                    begin   // Artikel ...
                            //geb. Rechnungszeilen holen
                        FilterSalesInvoiceLine(SalesHeader_PT."Sell-to Customer No.",
                                               WebshopDocumentLine_LT."Order No.",
                                               WebshopDocumentLine_LT."Order Line No.",
                                               WebshopDocumentLine_LT."Item No.",        //Item kann leer sein, wenn Orderlineno vorhanden
                                               WebshopDocumentLine_LT."Variant Code",    //Variant kann leer sein, wenn Orderlineno vorhanden
                                               SalesInvoiceLine_LT);

                        // geb. Rechnungszeilen in Rechnung kopieren
                        CopyFromSalesInvLine(SalesInvoiceLine_LT, SalesHeader_PT);

                        // Kopieren Sales Line finden, und Menge tatsächliche Menge abtragen
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
                        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
                        SalesLine_LT.SetRange("BET FN Returned Sales Order No", WebshopDocumentLine_LT."Order No.");
                        SalesLine_LT.SetRange("BET FN Retd Sales Ord Ln No", WebshopDocumentLine_LT."Order Line No.");
                        SalesLine_LT.FindSet();

                        QuantityToSet_L := WebshopDocumentLine_LT.Quantity;
                        repeat
                            // Wenn QuantityToSet auf 0 geht, dann die restl. Zeilen auch auf 0 schreiben! Deswegen nicht aus Repeat springen!
                            if SalesLine_LT.Quantity > QuantityToSet_L then begin
                                SalesLine_LT.Validate(Quantity, QuantityToSet_L);
                                QuantityToSet_L := 0;
                            end else
                                QuantityToSet_L := QuantityToSet_L - SalesLine_LT.Quantity;

                            SalesLine_LT.Modify();
                        until SalesLine_LT.Next() = 0;
                    end;  // ... Artikel

                //BEDAV SF 02.09.15...
                7:
                    begin //TExtpositionen
                        SalesLine_LT.Validate(Type, SalesLine_LT.Type::" ");
                        SalesLine_LT.Validate(Description, WebshopDocumentLine_LT.Description);
                        if WebshopDocumentLine_LT."Description 2" <> '' then
                            SalesLine_LT.Validate("Description 2", WebshopDocumentLine_LT."Description 2");
                    end;
            //...BEDAV SF 02.09.15

            end;


            WebshopDocumentLine_LT."Document created" := true;
            WebshopDocumentLine_LT.Modify();

        until WebshopDocumentLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateChargeFreightCostSlsOrd(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; SalesOrderHeader_PT: Record "Sales Header")
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        SalesLine_LT: Record "Sales Line";
        NextLineNo_L: Integer;
    begin
        // Frachtkostenzeile erzeugen


        // Prüfung ob Betrag von Zeile kommt, wenn nicht, vom Kopf anlegen
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
        WebshopDocumentLine_LT.SetRange("Line Type", 4); //Versandkosten!
        if WebshopDocumentLine_LT.FindSet() then begin
            repeat
                CreateSingleChargeFreight(WebshopDocumentHeader_PT, SalesOrderHeader_PT, WebshopDocumentLine_LT."Unit Price", WebshopDocumentLine_LT."Line No.", WebshopDocumentLine_LT.Quantity);//BEDAV SF 15.02.16 Paramter vertauscht
                                                                                                                                                                                                  //STATT:CreateSingleChargeFreight(WebshopDocumentHeader_PT,SalesOrderHeader_PT,WebshopDocumentLine_LT."Line No.",WebshopDocumentLine_LT."Unit Price",WebshopDocumentLine_LT.Quantity);

            until WebshopDocumentLine_LT.Next() = 0
        end else begin

            if (WebshopDocumentHeader_PT."Shipping Cost" > 0) then begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", SalesOrderHeader_PT."Document Type");
                SalesLine_LT.SetRange("Document No.", SalesOrderHeader_PT."No.");
                if SalesLine_LT.FindLast() then
                    NextLineNo_L := SalesLine_LT."Line No." + 10000
                else
                    NextLineNo_L := 10000;

                CreateSingleChargeFreight(WebshopDocumentHeader_PT, SalesOrderHeader_PT, WebshopDocumentHeader_PT."Shipping Cost", NextLineNo_L, 1);

            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateSingleChargeFreight(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; SalesOrderHeader_PT: Record "Sales Header"; TotalFreightCost_P: Decimal; LineNo_P: Integer; Quantity_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
        GenBusPostingGrp_LT: Record "Gen. Business Posting Group";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
    begin
        SalesOrderHeader_PT.TestField("Gen. Bus. Posting Group");
        GenBusPostingGrp_LT.Get(SalesOrderHeader_PT."Gen. Bus. Posting Group");

        SalesLine_LT.Init();
        SalesLine_LT."Document Type" := SalesOrderHeader_PT."Document Type";
        SalesLine_LT."Document No." := SalesOrderHeader_PT."No.";
        SalesLine_LT."Line No." := LineNo_P;

        // Konto finden
        WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                        WebshopDocumentHeader_PT."Webshop Channel Code",
                                        '',
                                        '',
                                        Database::"Country/Region",
                                        WebshopDocumentHeader_PT."Ship-to Country/Region Code",   // Einrichtung vom Lieferland
                                        '',
                                        '');

        case WebshopPropertiesAssigned_LT."Freight Charge Type" of
            WebshopPropertiesAssigned_LT."Freight Charge Type"::Resource:
                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Resource);
            WebshopPropertiesAssigned_LT."Freight Charge Type"::"G/L Account":
                SalesLine_LT.Validate(Type, SalesLine_LT.Type::"G/L Account");
        end;

        SalesLine_LT.Validate("No.", WebshopPropertiesAssigned_LT."Freight Charge No.");

        SalesLine_LT.Validate(Quantity, Quantity_P);
        SalesLine_LT.Validate("Unit Price", TotalFreightCost_P);
        SalesLine_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreatePaymentCostSlsOrd(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; SalesOrderHeader_PT: Record "Sales Header")
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        SalesLine_LT: Record "Sales Line";
        NextLineNo_L: Integer;
    begin
        // Zahlartkostenzeile erzeugen
        // Prüfung ob Betrag von Zeile kommt, wenn nicht, vom Kopf anlegen
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");
        WebshopDocumentLine_LT.SetRange("Line Type", 6); //Zahlartkosten!
        if WebshopDocumentLine_LT.FindSet() then begin
            repeat
                // beterna CLI 06.09.19... #1347
                // statt: CreateSinglePaymentCost(WebshopDocumentHeader_PT,SalesOrderHeader_PT,WebshopDocumentLine_LT."Line No.",WebshopDocumentLine_LT."Unit Price",WebshopDocumentLine_LT.Quantity);
                CreateSinglePaymentCost(WebshopDocumentHeader_PT, SalesOrderHeader_PT, WebshopDocumentLine_LT."Unit Price", WebshopDocumentLine_LT."Line No.", WebshopDocumentLine_LT.Quantity);
            // ...beterna CLI 06.09.19
            until WebshopDocumentLine_LT.Next() = 0
        end else begin

            if (WebshopDocumentHeader_PT."Payment Cost" > 0) then begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", SalesOrderHeader_PT."Document Type");
                SalesLine_LT.SetRange("Document No.", SalesOrderHeader_PT."No.");
                if SalesLine_LT.FindLast() then
                    NextLineNo_L := SalesLine_LT."Line No." + 10000
                else
                    NextLineNo_L := 10000;

                CreateSinglePaymentCost(WebshopDocumentHeader_PT, SalesOrderHeader_PT, WebshopDocumentHeader_PT."Payment Cost", NextLineNo_L, 1);

            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateSinglePaymentCost(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; SalesOrderHeader_PT: Record "Sales Header"; TotalPaymentCost_P: Decimal; LineNo_P: Integer; Quantity_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
        GenBusPostingGrp_LT: Record "Gen. Business Posting Group";
        WebshopPaymentID_LT: Record "BET FN WS Payment ID";
    begin
        SalesOrderHeader_PT.TestField("Gen. Bus. Posting Group");
        GenBusPostingGrp_LT.Get(SalesOrderHeader_PT."Gen. Bus. Posting Group");

        SalesLine_LT.Init();
        SalesLine_LT."Document Type" := SalesOrderHeader_PT."Document Type";
        SalesLine_LT."Document No." := SalesOrderHeader_PT."No.";
        SalesLine_LT."Line No." := LineNo_P;

        // Konto finden
        WebshopPaymentID_LT.Get(WebshopDocumentHeader_PT."Payment Method ID", WebshopDocumentHeader_PT."Webshop Channel Code");
        case WebshopPaymentID_LT."Payment Cost Type" of
            WebshopPaymentID_LT."Payment Cost Type"::Resource:
                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Resource);
            WebshopPaymentID_LT."Payment Cost Type"::"G/L Account":
                SalesLine_LT.Validate(Type, SalesLine_LT.Type::"G/L Account");
        end;

        SalesLine_LT.Validate("No.", WebshopPaymentID_LT."Payment Cost No.");
        SalesLine_LT.Validate(Quantity, Quantity_P);
        SalesLine_LT.Validate("Unit Price", TotalPaymentCost_P);
        SalesLine_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateSalesComment(SalesHeader_PT: Record "Sales Header"; Comment_P: Text[80])
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        LineNo_L: Integer;
    begin
        // Bemerkung anlegen
        SalesCommentLine_LT.Reset();
        SalesCommentLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesCommentLine_LT.SetRange("No.", SalesHeader_PT."No.");

        if SalesCommentLine_LT.Find('+') then
            LineNo_L := SalesCommentLine_LT."Line No." + 10000
        else
            LineNo_L := 10000;

        SalesCommentLine_LT.Reset();
        SalesCommentLine_LT.Init();
        SalesCommentLine_LT."Document Type" := SalesHeader_PT."Document Type";
        SalesCommentLine_LT."No." := SalesHeader_PT."No.";

        SalesCommentLine_LT."Line No." := LineNo_L;
        SalesCommentLine_LT.Date := SalesHeader_PT."Order Date";
        SalesCommentLine_LT.Comment := Comment_P;
        SalesCommentLine_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateOrFindReservationTransferHeader(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; WebshopDocumentLine_PT: Record "BET FN WS Document Line"; var TransferHeader_PT: Record "Transfer Header")
    var
        Location_LT: Record Location;
    begin
        Location_LT.Get(WebshopDocumentLine_PT."Reservation/Request Location");
        Clear(TransferHeader_PT);
        TransferHeader_PT.SetRange("External Document No.", WebshopDocumentHeader_PT.orderId);
        // TODO TransferHeader_PT.SetRange("Webshop Cahnnel",WebshopDocumentHeader_PT."Webshop Channel");
        TransferHeader_PT.SetRange("Transfer-from Code", WebshopDocumentLine_PT."Reservation/Request Location");
        TransferHeader_PT.SetRange(Status, TransferHeader_PT.Status::Open);

        TransferHeader_PT.SetRange("BET FN Source Type", Database::"BET FN WS Document Header Arch");    // Achtung: hier schon die archivierte Tabelle!!!
        TransferHeader_PT.SetRange("BET FN Source Subtype", WebshopDocumentHeader_PT."Document Type"::Reservation);
        TransferHeader_PT.SetRange("BET FN Source No", WebshopDocumentHeader_PT."No.");

        if not TransferHeader_PT.FindSet() then begin
            TransferHeader_PT.Init();
            TransferHeader_PT."No." := '';
            TransferHeader_PT.SetHideValidationDialog(true);
            TransferHeader_PT.Insert(true);
            TransferHeader_PT.Validate("Transfer-from Code", WebshopDocumentLine_PT."Reservation/Request Location");
            TransferHeader_PT.Validate("Transfer-to Code", Location_LT."BET FN Advice Location QM");     // TODO --> welches Lager soll hier verwendet werden
                                                                                                         //bei mehreren Shops können Sie die Nummern wiederholen, deswegen Kanal und orderID merken und separate Nummer ziehen!
            TransferHeader_PT."External Document No." := WebshopDocumentHeader_PT.orderId;
            // TODO TransferHeader_PT."Webshop Cahnnel" := WebshopDocumentHeader_PT."Webshop Channel";
            // TODO Source Type verknüpfen
            TransferHeader_PT."BET FN Source Type" := Database::"BET FN WS Document Header Arch";    // Achtung: hier schon die archivierte Tabelle!!!
            TransferHeader_PT."BET FN Source Subtype" := WebshopDocumentHeader_PT."Document Type"::Reservation.AsInteger();
            TransferHeader_PT."BET FN Source No" := WebshopDocumentHeader_PT."No.";
            TransferHeader_PT.Modify(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateReservationTransferLines(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header")
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        Item_LT: Record Item;
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        NextLineNo_L: Integer;
        LineTypeNotAllowedErr: Label 'Line Type %1 not allowed in Reservation.', Comment = '%1';
    begin
        // Auftragszeilen anlegen
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");

        if not WebshopDocumentLine_LT.FindSet(true, false) then
            exit;

        // TODO Customer_LT.Get(WebshopDocumentHeader_PT."Customer No.");

        WebshopDocumentLine_LT.SetRange("Line Type", 1); //Reservierung nur für Artikel

        repeat

            // Kopf Erstellen oder Finden
            CreateOrFindReservationTransferHeader(WebshopDocumentHeader_PT, WebshopDocumentLine_LT, TransferHeader_LT);

            Clear(TransferLine_LT);
            TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
            if TransferLine_LT.FindLast() then
                NextLineNo_L := TransferLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            TransferLine_LT.Init();
            TransferLine_LT."Document No." := TransferHeader_LT."No.";
            TransferLine_LT."Line No." := NextLineNo_L;
            TransferLine_LT.Insert(true);

            // 1: Artikel
            // 2: Gutschein
            // 3: Nachlass
            // 4: Versandkosten
            // 5: Gutscheineinlösung

            case WebshopDocumentLine_LT."Line Type" of
                1:
                    begin   // Artikel ...
                        Item_LT.Get(WebshopDocumentLine_LT."Item No.");
                        TransferLine_LT.Validate("Item No.", WebshopDocumentLine_LT."Item No.");
                        TransferLine_LT.Validate("Variant Code", WebshopDocumentLine_LT."Variant Code");

                    end;  // ... Artikel
                else
                    Error(LineTypeNotAllowedErr, WebshopDocumentLine_LT."Line Type");
            end;

            TransferLine_LT.Validate(Quantity, WebshopDocumentLine_LT.Quantity);

            TransferLine_LT."BET FN Source Type" := Database::"BET FN WS Document Header Arch";
            TransferLine_LT."BET FN Source Subtype" := WebshopDocumentHeader_PT."Document Type"::Reservation.AsInteger();
            TransferLine_LT."BET FN Source No" := WebshopDocumentLine_LT."Document No.";
            TransferLine_LT."BET FN Source Line No" := WebshopDocumentLine_LT."Line No.";

            TransferLine_LT.Modify(true);

            WebshopDocumentLine_LT."Document created" := true;
            WebshopDocumentLine_LT.Modify();

        until WebshopDocumentLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure WriteError(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; ErrorText_P: Text[1024]; Warning_P: Boolean)
    begin
        // Fehler in Header übernehmen
        if Warning_P then begin
            WebshopDocumentHeader_PT."Has Error" := false;
            WebshopDocumentHeader_PT.Warning := true;
        end else begin
            WebshopDocumentHeader_PT."Has Error" := true;
            WebshopDocumentHeader_PT.Warning := false;
        end;

        // beterna CLI 05.11.2018 #1084...
        //WebshopDocumentHeader_PT."Error Text" := ErrorText_P;
        WebshopDocumentHeader_PT."Error Text" := CopyStr(ErrorText_P, 1, MaxStrLen(WebshopDocumentHeader_PT."Error Text"));
        // ...beterna CLI 05.11.2018
        WebshopDocumentHeader_PT."Document created" := Warning_P;
        WebshopDocumentHeader_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure WriteErrorLine(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; ErrorText_P: Text[1024]; var WebshopDocumentLine_PT: Record "BET FN WS Document Line"; Warning_P: Boolean)
    begin
        // Fehler in Zeile und Header übernehmen
        WriteError(WebshopDocumentHeader_PT, ErrorText_P, Warning_P);

        if Warning_P then begin
            WebshopDocumentLine_PT."Has Error" := false;
            WebshopDocumentLine_PT.Warning := true;
        end else begin
            WebshopDocumentLine_PT."Has Error" := true;
            WebshopDocumentLine_PT.Warning := false;
        end;

        // beterna CLI 05.11.2018 #1084...
        //WebshopDocumentLine_PT."Error Text" := ErrorText_P;
        WebshopDocumentLine_PT."Error Text" := CopyStr(ErrorText_P, 1, MaxStrLen(WebshopDocumentLine_PT."Error Text"));
        // ...beterna CLI 05.11.2018
        WebshopDocumentLine_PT."Document created" := Warning_P;
        WebshopDocumentLine_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure EvaluateValue(var Value_P: Decimal; Text_P: Text[30]; CurrencyCode_P: Code[10]): Boolean
    var
        IntegerValue_L: Integer;
        CurrencyPrecision_L: Decimal;
    begin
        // Behandlung von Wertfeldern
        if not Evaluate(IntegerValue_L, Text_P) then
            exit(false);

        CurrencyPrecision_L := GetCurrencyPrecision(CurrencyCode_P);
        Value_P := IntegerValue_L * CurrencyPrecision_L; // es werden Cent-Beträge geliefert

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure EvaluateDateTime(var Date_P: Date; var Time_P: Time; Text_P: Text[30]): Boolean
    var
        pos_L: Integer;
        DateText_L: Text[30];
        TimeText_L: Text[30];
        Year_L: Integer;
        Month_L: Integer;
        Day_L: Integer;
    begin
        // Behandlung von Datums-/Zeitangaben

        // ISO Datum parsen
        pos_L := StrPos(Text_P, ' ');

        // Leerzeichen muss gefunden werden und darf nicht das erste Zeichen sein
        if pos_L < 2 then
            exit(false);

        DateText_L := CopyStr(Text_P, 1, pos_L - 1);
        TimeText_L := CopyStr(Text_P, pos_L + 1);

        if StrLen(DateText_L) <> 10 then
            exit(false);

        if (not Evaluate(Year_L, CopyStr(DateText_L, 1, 4))) or
           (not Evaluate(Month_L, CopyStr(DateText_L, 6, 2))) or
           (not Evaluate(Day_L, CopyStr(DateText_L, 9))) then
            exit(false);

        // hier müsste noch auf gültiges Datum geprüft werden
        // evtl. später einbauen
        Date_P := DMY2Date(Day_L, Month_L, Year_L);

        if not Evaluate(Time_P, TimeText_L) then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure EvaluateInteger(var Int_P: Integer; Text_P: Text[30]): Boolean
    begin
        // Behandlung von Integerfeldern (leer ist 0)
        if Text_P = '' then begin
            Int_P := 0;
            exit(true);
        end;

        if not Evaluate(Int_P, Text_P) then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure EvaluateCurrency(Currency_P: Text[30]; var CurrencyCode_P: Code[10]): Boolean
    var
        Currency_LT: Record Currency;
        GLSetup_LT: Record "General Ledger Setup";
    begin
        // Währung prüfen
        if not Currency_LT.Get(Currency_P) then begin
            GLSetup_LT.Get();

            // Mandantenwährung beachten
            if (GLSetup_LT."LCY Code" <> '') and (Currency_P = GLSetup_LT."LCY Code") then
                CurrencyCode_P := ''
            else
                exit(false);

        end else
            CurrencyCode_P := Currency_P;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure EvaluateCountry(var Country_P: Code[10]; Text_P: Text[30]; CheckBlocked_P: Boolean): Boolean
    var
        CountryRegion_LT: Record "Country/Region";
    begin
        // Behandlung von Ländercodes
        if Text_P = '' then
            exit(false);
        CountryRegion_LT.Reset();
        CountryRegion_LT.SetRange("ISO Code", Text_P);

        if not CountryRegion_LT.FindFirst() then
            exit(false);

        // bei Bedarf auf Sperrland prüfen
        //IF CheckBlocked_P AND CountryRegion_LT.Blocked then begin
        //  exit(false);
        //end;

        Country_P := CountryRegion_LT.Code;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure FindCustomerFromContact(Contact_PT: Record Contact; var Customer_PT: Record Customer): Boolean
    var
        ContactBusinessRelation_LT: Record "Contact Business Relation";
    begin
        ContactBusinessRelation_LT.Reset();
        ContactBusinessRelation_LT.SetRange("Contact No.", Contact_PT."No.");
        ContactBusinessRelation_LT.SetFilter("No.", '<>%1', '');
        if ContactBusinessRelation_LT.FindFirst() and
           (ContactBusinessRelation_LT.Next() = 0)
        then begin
            Customer_PT.Get(ContactBusinessRelation_LT."No.");
            exit(true);
        end;

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure IsShippingAddressDiff(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    begin
        // Prüfen auf abweichende Lieferadresse (case-insensitive)
        if (UpperCase(WebshopDocumentHeader_PT.name) <> UpperCase(WebshopDocumentHeader_PT."name (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.name2) <> UpperCase(WebshopDocumentHeader_PT."name2 (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.street) <> UpperCase(WebshopDocumentHeader_PT."street (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.housenumber) <> UpperCase(WebshopDocumentHeader_PT."housenumber (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.zip) <> UpperCase(WebshopDocumentHeader_PT."zip (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.city) <> UpperCase(WebshopDocumentHeader_PT."city (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.iso_country) <> UpperCase(WebshopDocumentHeader_PT."iso_country (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.salutation) <> UpperCase(WebshopDocumentHeader_PT."salutation (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.phone) <> UpperCase(WebshopDocumentHeader_PT."phone (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.addressSecondLine) <> UpperCase(WebshopDocumentHeader_PT."addressSecondLine (Shipping)")) or
           (UpperCase(WebshopDocumentHeader_PT.title) <> UpperCase(WebshopDocumentHeader_PT."title (Shipping)")) //OR
           then
            exit(true);

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetNewShipToAddressCode(CustomerNo_P: Code[20]) ReturnCode_R: Code[10]
    var
        ShiptoAddress_LT: Record "Ship-to Address";
        FormatTxt: Label '001';
    begin
        // neuen Code für eine Lieferadresse erzeugen
        ShiptoAddress_LT.Reset();
        ShiptoAddress_LT.SetRange("Customer No.", CustomerNo_P);

        Clear(ReturnCode_R);

        if ShiptoAddress_LT.Find('+') then
            ReturnCode_R := IncStr(ShiptoAddress_LT.Code);

        if ReturnCode_R = '' then
            ReturnCode_R := FormatTxt;
    end;

    [Scope('OnPrem')]
    procedure GetCurrencyPrecision(CurrencyCode_P: Code[10]) ReturnValue_R: Decimal
    var
        Currency_LT: Record Currency;
        GLSetup_LT: Record "General Ledger Setup";
    begin
        // Rundungspräzision für die Betragsübernahme ermitteln
        if Currency_LT.Get(CurrencyCode_P) then
            ReturnValue_R := Currency_LT."Amount Rounding Precision"
        else begin
            GLSetup_LT.Get();
            ReturnValue_R := GLSetup_LT."Amount Rounding Precision";
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckTransactionId(PaymentMethodID_P: Code[10]; TransactionId_P: Text[30]): Boolean
    var
        PaymentMethod_LT: Record "Payment Method";
    begin
        // TransactionID überprüfen
        if not PaymentMethod_LT.Get(PaymentMethodID_P) then
            exit(false);

        /*TODO
        // Bei Kreditkartenzahlung muss eine TransactionID übergeben werden, ansonsten darf sie nicht gefüllt sein
        // IF PaymentMethod_LT."Electronic payment type" AND (TransactionId_P = '') then begin
        IF PaymentMethod_LT."PAYONE payment type" AND (TransactionId_P = '') THEN
          exit(false);
        // END ELSE if not PaymentMethod_LT."Electronic payment type" AND (TransactionId_P <> '') then begin
        END ELSE
          if not PaymentMethod_LT."PAYONE payment type" AND (TransactionId_P <> '') THEN
            exit(false);
          ELSE
            exit(true);
        */
        exit(true);

    end;

    [Scope('OnPrem')]
    procedure ArchiveWebshopDocument(WebshopDocumentHeader_PT: Record "BET FN WS Document Header")
    var
        WebshopDocumentLine_PT: Record "BET FN WS Document Line";
        WebshopDocumentLineArch_LT: Record "BET FN WS Document Line Arch";
        WebshopDocumentHeaderArch_LT: Record "BET FN WS Document Header Arch";
    begin
        // Store Order archivieren

        // Zeilen archivieren
        WebshopDocumentLine_PT.Reset();
        WebshopDocumentLine_PT.SetRange("Document No.", WebshopDocumentHeader_PT."No.");

        if WebshopDocumentLine_PT.FindSet(false, false) then
            repeat
                WebshopDocumentLineArch_LT.TransferFields(WebshopDocumentLine_PT);
                WebshopDocumentLineArch_LT.Insert();
            until WebshopDocumentLine_PT.Next() = 0;

        // Store Order archivieren
        WebshopDocumentHeaderArch_LT.TransferFields(WebshopDocumentHeader_PT);
        WebshopDocumentHeaderArch_LT.Insert(true);

        WebshopDocumentHeader_PT.Find(); // Datensatz neu holen
        WebshopDocumentHeader_PT.Delete(true);
    end;

    [Scope('OnPrem')]
    procedure GetOpenReturnQty(CustomerNo_P: Code[20]; OrderNo_P: Code[20]; OrderLineNo_P: Integer; ItemNo_P: Code[20]; ItemVariant_P: Code[10]): Decimal
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        OpenReturnQty_L: Decimal;
    begin
        Clear(OpenReturnQty_L);
        FilterSalesInvoiceLine(CustomerNo_P, OrderNo_P, OrderLineNo_P, ItemNo_P, ItemVariant_P, SalesInvoiceLine_LT);
        if SalesInvoiceLine_LT.FindSet() then
            repeat
                OpenReturnQty_L += CalcOpenReturnQty(SalesInvoiceLine_LT);
            until SalesInvoiceLine_LT.Next() = 0;

        exit(OpenReturnQty_L);
    end;

    [Scope('OnPrem')]
    procedure FilterSalesInvoiceLine(CustomerNo_P: Code[20]; OrderNo_P: Code[20]; OrderLineNo_P: Integer; ItemNo_P: Code[20]; ItemVariant_P: Code[10]; var SalesInvoiceLine_PT: Record "Sales Invoice Line")
    begin
        SalesInvoiceLine_PT.Reset();
        SalesInvoiceLine_PT.SetRange("Sell-to Customer No.", CustomerNo_P);
        SalesInvoiceLine_PT.SetRange(Type, SalesInvoiceLine_PT.Type::Item);

        if (OrderNo_P <> '') and (OrderLineNo_P > 0)
        then begin
            SalesInvoiceLine_PT.SetRange("Order No.", OrderNo_P);
            SalesInvoiceLine_PT.SetRange("Order Line No.", OrderLineNo_P);

        end else begin
            SalesInvoiceLine_PT.SetRange("No.", ItemNo_P);
            SalesInvoiceLine_PT.SetRange("Variant Code", ItemVariant_P);
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcOpenReturnQty(SalesInvoiceLine_PT: Record "Sales Invoice Line"): Decimal
    var
        SalesLine_LT: Record "Sales Line";
        ShippedQtyNotReturned_L: Decimal;
        RevUnitCostLCY_L: Decimal;
        ExactCostReverse_L: Boolean;
    begin
        //offene Posten
        SalesInvoiceLine_PT.CalcShippedSaleNotReturned(ShippedQtyNotReturned_L,
                                                       RevUnitCostLCY_L,
                                                       ExactCostReverse_L);

        //Ungebuchter Rekl. Beleg
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::"Return Order");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("Sell-to Customer No.", SalesInvoiceLine_PT."Sell-to Customer No.");

        if (SalesInvoiceLine_PT."Order No." <> '') and (SalesInvoiceLine_PT."Order Line No." > 0) then begin
            SalesLine_LT.SetRange("BET FN Returned Sales Order No", SalesInvoiceLine_PT."Order No.");
            SalesLine_LT.SetRange("BET FN Retd Sales Ord Ln No", SalesInvoiceLine_PT."Order Line No.");
        end else begin
            SalesLine_LT.SetRange("No.", SalesInvoiceLine_PT."No.");
            SalesLine_LT.SetRange("Variant Code", SalesInvoiceLine_PT."Variant Code");
        end;

        SalesLine_LT.CalcSums("Outstanding Quantity");

        exit(ShippedQtyNotReturned_L - SalesLine_LT."Outstanding Quantity");
    end;

    [Scope('OnPrem')]
    procedure CopyFromSalesInvLine(var SalesInvoiceLine_PT: Record "Sales Invoice Line"; SalesHeader_PT: Record "Sales Header")
    var
        CopyDocumentMgt_LC: Codeunit "Copy Document Mgt.";
        MissingExCostRevLink_L: Boolean;
        LinesNotCopied_L: Integer;
    begin
        LinesNotCopied_L := 0;
        Clear(MissingExCostRevLink_L);
        CopyDocumentMgt_LC.SetProperties(false, false, false, false, true, true, true);
        CopyDocumentMgt_LC.CopySalesInvLinesToDoc(
          SalesHeader_PT, SalesInvoiceLine_PT, LinesNotCopied_L, MissingExCostRevLink_L);
    end;

    [Scope('OnPrem')]
    procedure ExtendedWebshopOrderCheck(SalesHeader_PT: Record "Sales Header")
    var
        WebshopSetup_LT: Record "BET FN WS Setup";
        SalesLine_LT: Record "Sales Line";
        // WebshopDocumentHeaderArch_LT: Record "Webshop Document Header Arch.";
        WebshopDocumentLineArch_LT: Record "BET FN WS Document Line Arch";
        PaymentMethod_LT: Record "Payment Method";
        DataDifferentQst: Label 'Attention: Item No. and/or Variant Code in Line %1 different from Webshop-Data.\PayOne Capture in this Payment Method not possible.\Continue?', Comment = '%1';
        CancelledByUserErr: Label 'Cancelled by User.';
    begin
        WebshopSetup_LT.Get();
        if SalesHeader_PT."BET FN Order Type Variable" <> WebshopSetup_LT."Order Type Webshop" then
            // TODO oder die Auftragsart am Vertreibskanal
            exit;

        if not WebshopSetup_LT."Extended Webshop Order Check" then
            exit;

        // TODO IF SalesHeader_PT.TXID = '' THEN
        // TODO   exit;

        PaymentMethod_LT.Get(SalesHeader_PT."Payment Method Code");

        // Clear(WebshopDocumentHeaderArch_LT);
        // WebshopDocumentHeaderArch_LT.SetRange("Has Error", false);
        // WebshopDocumentHeaderArch_LT.SetRange("Document No.", SalesHeader_PT."No.");
        // WebshopDocumentHeaderArch_LT.FindFirst();

        Clear(SalesLine_LT);
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter(Type, '%1|%2|%3', SalesLine_LT.Type::Item, SalesLine_LT.Type::"G/L Account", SalesLine_LT.Type::Resource);
        if SalesLine_LT.FindSet() then
            repeat
                // TODO SalesLine_LT.TestField("Line No. Webshop");   // Zeile muss vom Shop kommen


                // TODO
                /*
                WebshopDocumentLineArch_LT.Get(WebshopDocumentHeaderArch_LT."No.",SalesLine_LT."Line No. Webshop");
                SalesLine_LT.TestField("Line Amount",WebshopDocumentLineArch_LT."Total Line Amount");   // Zeilenbetrag muss mit Shop übereinstimmen
                */
                // TODO

                // Artikel müssen übereinstimmen, nur wenn Artikelliste von der Zahlart gefordert
                if (SalesLine_LT.Type = SalesLine_LT.Type::Item)
                //TODO
                /*
                AND (PaymentMethod_LT."Payone Item List required")
                */
                //TODO
                then
                    if (SalesLine_LT."No." <> WebshopDocumentLineArch_LT."Item No.") or (SalesLine_LT."Variant Code" <> WebshopDocumentLineArch_LT."Variant Code") then
                        if not Confirm(StrSubstNo(DataDifferentQst, Format(SalesLine_LT."Line No.")), false) then
                            Error(CancelledByUserErr);

            until SalesLine_LT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure ManuallyArchiveWebshopDocument(WebshopDocumentHeader_LT: Record "BET FN WS Document Header")
    var
        ArchiveWebshopDocumentWithoutProcessQst: Label 'Do you want to Archive this Webshop Document without Process.\Continue?';
        CancelledByUserErr: Label 'Cancelled by User.';
        OrderWasArchivedMsg: Label 'Order was archived.';
    begin
        //BEDAV SF 17.04.15
        WebshopDocumentHeader_LT.TestField("Has Error", true);
        //WebshopDocumentHeader_LT.TestField(Skip,TRUE);
        if not Confirm(ArchiveWebshopDocumentWithoutProcessQst, false) then
            Error(CancelledByUserErr);

        ArchiveWebshopDocument(WebshopDocumentHeader_LT);

        Message(OrderWasArchivedMsg);
    end;

    [Scope('OnPrem')]
    procedure UndoArchive(WebshopDocumentHeaderArch_PT: Record "BET FN WS Document Header Arch")
    var
        WebshopDocumentLineArch_LT: Record "BET FN WS Document Line Arch";
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        TransferOrderBackToSourceContainerMsg: Label 'Transfer order back to an source container.';
    begin
        //BEDAV SF 03.09.15...
        WebshopDocumentHeader_LT.Init();
        WebshopDocumentHeader_LT.TransferFields(WebshopDocumentHeaderArch_PT);
        WebshopDocumentHeader_LT."Document created" := false;
        WebshopDocumentHeader_LT."Document Type" := WebshopDocumentHeader_LT."Document Type"::Quote;
        WebshopDocumentHeader_LT."Document No." := '';
        WebshopDocumentHeader_LT."Document Creation Date" := 0D;
        WebshopDocumentHeader_LT."Document Creation Time" := 0T;
        WebshopDocumentHeader_LT.Skip := false;
        WebshopDocumentHeader_LT."Ignore Availability" := false;
        WebshopDocumentHeader_LT."Ignore Availability at" := 0D;
        WebshopDocumentHeader_LT."Ignore Availability from" := '';
        WebshopDocumentHeader_LT."Error Notification sent" := false;
        WebshopDocumentHeader_LT.Insert();

        WebshopDocumentLineArch_LT.Reset();
        WebshopDocumentLineArch_LT.SetRange("Document No.", WebshopDocumentHeaderArch_PT."No.");
        WebshopDocumentLineArch_LT.FindSet(true, false);
        repeat
            WebshopDocumentLine_LT.Init();
            WebshopDocumentLine_LT.TransferFields(WebshopDocumentLineArch_LT);
            WebshopDocumentLine_LT."Document created" := false;
            WebshopDocumentLine_LT.Insert();

            WebshopDocumentLineArch_LT.Delete(true);
        until WebshopDocumentLineArch_LT.Next() = 0;

        WebshopDocumentHeaderArch_PT.Delete(true);
        Message(TransferOrderBackToSourceContainerMsg);
    end;

    [Scope('OnPrem')]
    procedure ChangedFieldsOnShipTo(var WebshopDocumentHeader_PT: Record "BET FN WS Document Header"): Boolean
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        ShiptoAddress_LT: Record "Ship-to Address";
        Address_L: Text[1024];
        FormatTxt: Label '%1 %2', Comment = '%1 %2';
    begin
        //BEDAV SF 16.02.16
        WebshopChannel_LT.Get(WebshopDocumentHeader_PT."Webshop Channel Code");
        if not WebshopChannel_LT."Allow Contact Modification" then
            exit(false);

        if WebshopDocumentHeader_PT."housenumber (Shipping)" <> '' then
            Address_L := StrSubstNo(FormatTxt, WebshopDocumentHeader_PT."street (Shipping)", WebshopDocumentHeader_PT."housenumber (Shipping)")
        else
            Address_L := WebshopDocumentHeader_PT."street (Shipping)";

        ShiptoAddress_LT.Reset();
        ShiptoAddress_LT.SetRange("Customer No.", WebshopDocumentHeader_PT."Customer No.");

        if WebshopDocumentHeader_PT."name (Shipping)" = '' then
            ShiptoAddress_LT.SetRange(Name, '')
        else
            ShiptoAddress_LT.SetFilter(Name, '%1', '@' + WebshopDocumentHeader_PT."name (Shipping)");

        if WebshopDocumentHeader_PT."name2 (Shipping)" = '' then
            ShiptoAddress_LT.SetRange("Name 2", '')
        else
            ShiptoAddress_LT.SetFilter("Name 2", '%1', '@' + WebshopDocumentHeader_PT."name2 (Shipping)");

        if Address_L = '' then
            ShiptoAddress_LT.SetRange(Address, '')
        else
            ShiptoAddress_LT.SetFilter(Address, '%1', '@' + Address_L);

        if WebshopDocumentHeader_PT."addressSecondLine (Shipping)" = '' then
            ShiptoAddress_LT.SetRange("Address 2", '')
        else
            ShiptoAddress_LT.SetFilter("Address 2", '%1', '@' + WebshopDocumentHeader_PT."addressSecondLine (Shipping)");

        if WebshopDocumentHeader_PT."zip (Shipping)" = '' then
            ShiptoAddress_LT.SetRange("Post Code", '')
        else
            ShiptoAddress_LT.SetFilter("Post Code", '%1', '@' + WebshopDocumentHeader_PT."zip (Shipping)");

        if WebshopDocumentHeader_PT."city (Shipping)" = '' then
            ShiptoAddress_LT.SetRange(City, '')
        else
            ShiptoAddress_LT.SetFilter(City, '%1', '@' + WebshopDocumentHeader_PT."city (Shipping)");

        if WebshopDocumentHeader_PT."Ship-to Country/Region Code" = '' then
            ShiptoAddress_LT.SetRange("Country/Region Code", '')
        else
            ShiptoAddress_LT.SetFilter("Country/Region Code", '%1', '@' + WebshopDocumentHeader_PT."Ship-to Country/Region Code");

        if WebshopDocumentHeader_PT."state (Shipping)" = '' then
            ShiptoAddress_LT.SetRange(County, '')
        else
            ShiptoAddress_LT.SetFilter(County, '%1', '@' + WebshopDocumentHeader_PT."state (Shipping)");

        if WebshopDocumentHeader_PT."phone (Shipping)" = '' then
            ShiptoAddress_LT.SetRange("Phone No.", '')
        else
            ShiptoAddress_LT.SetFilter("Phone No.", '%1', '@' + WebshopDocumentHeader_PT."phone (Shipping)");

        if ShiptoAddress_LT.Find('-') then begin
            if (UpperCase(ShiptoAddress_LT.Name) <> UpperCase(WebshopDocumentHeader_PT."name (Shipping)")) or
               (UpperCase(ShiptoAddress_LT."Name 2") <> UpperCase(WebshopDocumentHeader_PT."name2 (Shipping)")) or
               (UpperCase(ShiptoAddress_LT.Address) <> Address_L) or
               (UpperCase(ShiptoAddress_LT."Post Code") <> UpperCase(WebshopDocumentHeader_PT."zip (Shipping)")) or
               (UpperCase(ShiptoAddress_LT.City) <> UpperCase(WebshopDocumentHeader_PT."city (Shipping)")) or
               (UpperCase(ShiptoAddress_LT."Country/Region Code") <> UpperCase(WebshopDocumentHeader_PT."Ship-to Country/Region Code")) or
               (UpperCase(ShiptoAddress_LT."Phone No.") <> UpperCase(WebshopDocumentHeader_PT."phone (Shipping)")) then begin
                exit(true);
            end else begin
                if WebshopDocumentHeader_PT."state (Shipping)" <> '' then begin
                    if UpperCase(ShiptoAddress_LT.County) <> UpperCase(WebshopDocumentHeader_PT."state (Shipping)") then
                        exit(true)
                    else
                        exit(false);
                end else
                    exit(false);
            end;
        end else begin
            exit(false);
        end;
    end;
}

