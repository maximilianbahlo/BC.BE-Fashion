/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407547 "BET FN WS Change Mgt"
{
    // Fashion [be-commerce]
    // // TODO nach Einbau BE.Pos() die Funktionen, die mit Voucher und DiscountReason arbeiten, wieder aktivieren
    // BEDAV BC CW  11.05.15 WebshopChannel durchweg auf Code20
    // BEDAV SF 22.03.16 Senden optimieren (Sperren)
    // beterna KWE 06.06.19 - Code-Isolierung: HTTPHelperFunctions ersetzt
    // beterna KWE 11.07.19 - .NET Codeunit entfernt


    trigger OnRun()
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        // HandleWebshopChangeQueue(true);   // für NAS
        if WebshopChannel_LT.FindSet() then
            repeat
                if HTTPSetup_LT.Get(WebshopChannel_LT.Code) and HTTPSetup_LT."Send HTTP-Requests" then
                    HandleWebshopChangeQueue(true, HTTPSetup_LT.Code);   // für NAS
            until WebshopChannel_LT.Next() = 0;
    end;

    var
        HTTPRequestCommand_GT: Record "BET FN Http Request Command";
        HTTPSetup_GT: Record "BET FN Http Setup";
        EventJournalMgt_GC: Codeunit "BET FN Event Journal Mgt";
        WebRequestErr: Label 'The web request has returned an error.';

    [Scope('OnPrem')]
    procedure HandleWebshopChangeQueue(ProgressBar_P: Boolean; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NoOfRequest_L: Integer;
        NoOfRequestPerChannel_L: Integer;
        IntegerInMS_L: Integer;
        BreakTime_L: Time;
        FilterDateTimeBreak_L: DateTime;
        SendingRequestsTxt: Label 'Sending requests';
    begin
        // offene Queue Einträge abarbeiten
        WebshopChangeQueue_LT.Reset();
        WebshopChangeQueue_LT.SetCurrentKey("Sent Count", Skip);
        WebshopChangeQueue_LT.SetRange("Sent Count", 0);
        WebshopChangeQueue_LT.SetRange(Skip, false);

        if WebshopChannel_P <> '' then
            WebshopChangeQueue_LT.SetRange("Webshop Channel Code", WebshopChannel_P);

        if HTTPSetup_LT.Get(WebshopChannel_P) then begin
            NoOfRequestPerChannel_L := HTTPSetup_LT."Max No.of http request channel";

            //BEDAV SF 22.03.16...Nicht die neu geschriebenen DS senden...
            if HTTPSetup_LT."Sleep Time between requests" > 0 then begin

                BreakTime_L := 000000T + HTTPSetup_LT."Sleep Time between requests";    //neue Zeit in Integer

                IntegerInMS_L := Time() - BreakTime_L;       //aktuelle Zeit minus Pause abziehen
                BreakTime_L := 000000T + IntegerInMS_L;    //neue Zeit

                FilterDateTimeBreak_L := CreateDateTime(WorkDate(), BreakTime_L);
                WebshopChangeQueue_LT.SetFilter("Date Time", '..%1', FilterDateTimeBreak_L);
            end;
            //...BEDAV SF 22.03.16

        end;
        NoOfRequest_L := 0;

        if not WebshopChangeQueue_LT.FindSet() then
            exit;

        if ProgressBar_P then
            DialogMgt_LC.OpenDialog(WebshopChangeQueue_LT.Count(), SendingRequestsTxt);

        repeat
            if ProgressBar_P then
                DialogMgt_LC.UpdateDialog(0);
            Process(WebshopChangeQueue_LT);
            NoOfRequest_L += 1;
        until (WebshopChangeQueue_LT.Next() = 0) or (NoOfRequest_L >= NoOfRequestPerChannel_L);

        if ProgressBar_P then
            DialogMgt_LC.CloseDialog();
    end;

    [Scope('OnPrem')]
    procedure Process(WebshopChangeQueue_PT: Record "BET FN WS Change Queue")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        Item_LT: Record Item;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLine_LT: Record "Sales Line";
        ItemVariant_LT: Record "Item Variant";
        DynamicAttribute_LT: Record "BET FN Dynamic Attribute";
        TempDynamicAttribute_LTT: Record "BET FN Dynamic Attribute" temporary;
        WebshopCategory_LT: Record "BET FN WS Category";
        TempWebshopCategory_LTT: Record "BET FN WS Category" temporary;
        Contact_LT: Record Contact;
        TempContact_LTT: Record Contact temporary;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        WebshopDailySalesPrice_LT: Record "BET FN WS Daily Sales Price";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WebshopAvailability_LT: Record "BET FN WS Availability";
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
        WebshopDocumentHeaderArch_LT: Record "BET FN WS Document Header Arch";
        Location_LT: Record Location;
        FreeTextAttribute_LT: Record "BET FN Free Text Attribute";
        TempFreeTextAttribute_LTT: Record "BET FN Free Text Attribute" temporary;
        WebshopChannel_LT: Record "BET FN WS Channel";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        BLOBTextEditMgt_LC: Codeunit "BET FN Blob Text Editor Mgt";
        RecordRef_LRR: RecordRef;
        Response_L: BigText;
        Option_L: Option Angebot,Auftrag,Rechnung,Gutschrift,Rahmenauftrag,Reklamation;
        Code_L: Code[20];
        DateTime_L: DateTime;
        Successfull_L: Boolean;
        ResponseText_L: Text[10];
        RequestUnknownTxt: Label 'Request %1 is unknown.', Comment = '%1';
    begin
        // todo Successfull_L := VERARBEITUNG(WebshopChangeQueue_PT);
        // Request senden
        HTTPSetup_GT.Get(WebshopChangeQueue_PT."Webshop Channel Code");
        // STATT:HTTPSetup_GT.GET;

        Clear(WebshopChangeQueue_LT);

        // if HTTPSetup_GT."Sleep Time between requests" <= 0 then begin //BEDAv SF 22.03.16
        //     WebshopChangeQueue_LT.LockTable();
        //     WebshopChangeQueue_LT.FindLast();
        // end; //BEDAV SF 22.03.16

        WebshopChangeQueue_PT.Get(WebshopChangeQueue_PT."Entry No.");
        WebshopChangeQueue_PT.TestField(Request);
        WebshopChangeQueue_PT.TestField(Skip, false);

        // Prüfen und Holen der Daten
        case WebshopChangeQueue_PT."Table ID" of
            // 14
            Database::Location:
                Item_LT.Get(WebshopChangeQueue_PT.Code);
            // 27
            Database::Item:
                Item_LT.Get(WebshopChangeQueue_PT.Code);  // muss existieren
            // 32
            Database::"Item Ledger Entry":
                begin
                    ItemLedgerEntry_LT.Reset();
                    Evaluate(ItemLedgerEntry_LT."Entry No.", WebshopChangeQueue_PT.Code);
                    ItemLedgerEntry_LT.Find('=');  // muss existieren
                end;
            // 36
            Database::"Sales Header":
                begin
                    SalesHeader_LT.Reset();
                    Evaluate(SalesHeader_LT."Document Type", WebshopChangeQueue_PT.Code);
                    SalesHeader_LT."No." := WebshopChangeQueue_PT."Code 2";

                    if not SalesHeader_LT.Find('=') then begin
                        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
                        SalesHeaderArchive_LT.SetRange("No.", SalesHeader_LT."No.");

                        SalesHeaderArchive_LT.FindLast(); // muss existieren
                        SalesHeader_LT.TransferFields(SalesHeaderArchive_LT);
                    end;
                end;
            // 37
            Database::"Sales Line":
                begin

                    Evaluate(Option_L, WebshopChangeQueue_PT.Code);
                    Evaluate(Code_L, WebshopChangeQueue_PT."Code 2");

                    SalesLine_LT.SetRange("Document Type", Option_L);
                    SalesLine_LT.SetRange("Document No.", Code_L);
                    SalesLine_LT.Find('-');
                end;
            // 5401
            Database::"Item Variant":
                ItemVariant_LT.Get(WebshopChangeQueue_PT.Code, WebshopChangeQueue_PT."Code 2");  // muss existieren

            Database::"BET FN Dynamic Attribute":
                if DynamicAttribute_LT.Get(WebshopChangeQueue_PT.Code) then
                    if not TempDynamicAttribute_LTT.Get(DynamicAttribute_LT.Code) then begin
                        TempDynamicAttribute_LTT.Init();
                        TempDynamicAttribute_LTT.Code := DynamicAttribute_LT.Code;
                        TempDynamicAttribute_LTT.Insert();
                    end
                    else
                        //Falls Attribut gelöscht wurde, kann kein GET mehr gemacht werden!
                        if not TempDynamicAttribute_LTT.Get(WebshopChangeQueue_PT.Code) then begin
                            TempDynamicAttribute_LTT.Init();
                            TempDynamicAttribute_LTT.Code := WebshopChangeQueue_PT.Code;
                            TempDynamicAttribute_LTT.Insert();
                        end;

            Database::"BET FN Free Text Attribute":
                if FreeTextAttribute_LT.Get(WebshopChangeQueue_PT.Code) then
                    if not TempFreeTextAttribute_LTT.Get(DynamicAttribute_LT.Code) then begin
                        TempFreeTextAttribute_LTT.Init();
                        TempFreeTextAttribute_LTT.Code := FreeTextAttribute_LT.Code;
                        TempFreeTextAttribute_LTT.Insert();
                    end
                    else
                        //Falls Attribut gelöscht wurde, kann kein GET mehr gemacht werden!
                        if not TempFreeTextAttribute_LTT.Get(WebshopChangeQueue_PT.Code) then begin
                            TempFreeTextAttribute_LTT.Init();
                            TempFreeTextAttribute_LTT.Code := WebshopChangeQueue_PT.Code;
                            TempFreeTextAttribute_LTT.Insert();
                        end;

            Database::"BET FN WS Category":
                if WebshopCategory_LT.Get(WebshopChangeQueue_PT."Webshop Channel Code", WebshopChangeQueue_PT.Code) then
                    if not TempWebshopCategory_LTT.Get(WebshopChangeQueue_PT."Webshop Channel Code", WebshopCategory_LT.Code) then begin
                        TempWebshopCategory_LTT.Init();
                        TempWebshopCategory_LTT."Webshop Channel Code" := WebshopChangeQueue_PT."Webshop Channel Code";
                        TempWebshopCategory_LTT.Code := WebshopCategory_LT.Code;
                        TempWebshopCategory_LTT.Insert();
                    end
                    else
                        //Falls Marke gelöscht
                        if not TempWebshopCategory_LTT.Get(WebshopChangeQueue_PT."Webshop Channel Code", WebshopChangeQueue_PT.Code) then begin
                            TempWebshopCategory_LTT.Init();
                            TempWebshopCategory_LTT."Webshop Channel Code" := WebshopChangeQueue_PT."Webshop Channel Code";
                            TempWebshopCategory_LTT.Code := WebshopChangeQueue_PT.Code;
                            TempWebshopCategory_LTT.Insert();
                        end;

            Database::Contact:
                if Contact_LT.Get(WebshopChangeQueue_PT.Code) then
                    if not TempContact_LTT.Get(Contact_LT."No.") then begin
                        TempContact_LTT.Init();
                        TempContact_LTT."No." := Contact_LT."No.";
                        TempContact_LTT.Insert();
                    end
                    else
                        // Falls Kontakt gelöscht wurde
                        if not TempContact_LTT.Get(WebshopChangeQueue_PT.Code) then begin
                            TempContact_LTT.Init();
                            Contact_LT.Init();
                            TempContact_LTT."No." := WebshopChangeQueue_PT.Code;
                            TempContact_LTT.Insert();
                        end;

            Database::"Return Receipt Line":
                begin
                    ReturnReceiptLine_LT.Reset();

                    Evaluate(Code_L, WebshopChangeQueue_PT.Code);
                    ReturnReceiptLine_LT.SetRange("Document No.", Code_L);
                    ReturnReceiptLine_LT.SetFilter(Type, '<>%1', ReturnReceiptLine_LT.Type::" ");
                    ReturnReceiptLine_LT.Find('-');
                end;

            /*
            // TODO
            Database::Voucher: BEGIN
              Voucher_LT.Get(WebshopChangeQueue_PT.Code);
            end;

            Database::"Discount Reason": BEGIN
              DiscountReason_LT.Get(WebshopChangeQueue_PT.Code);
            end;
            */

            Database::"Sales Cr.Memo Line":
                begin
                    SalesCrMemoLine_LT.Reset();

                    Evaluate(Code_L, WebshopChangeQueue_PT.Code);
                    SalesCrMemoLine_LT.SetRange("Document No.", Code_L);
                    SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
                    SalesCrMemoLine_LT.Find('-');
                end;

            Database::"BET FN WS Daily Sales Price":
                begin
                    // EVALUATE(PriceOption_L, WebshopChangeQueue_PT."Code 2");
                    WebshopDailySalesPrice_LT.Reset();
                    WebshopDailySalesPrice_LT.SetRange("Item No.", WebshopChangeQueue_PT.Code);
                    WebshopDailySalesPrice_LT.SetRange("Webshop Channel Code", WebshopChangeQueue_PT."Webshop Channel Code");
                    // WebshopDailySalesPrice_LT.SetRange("Sales Type",PriceOption_L);
                    // WebshopDailySalesPrice_LT.SetRange("Sales Code",WebshopChangeQueue_PT."Code 3");
                    WebshopDailySalesPrice_LT.FindSet();
                end;

            // Gebuchter WA
            Database::"Posted Whse. Shipment Line":
                PostedWhseShipmentHeader_LT.Get(WebshopChangeQueue_PT.Code);

            Database::"BET FN WS Availability":
                begin
                    WebshopAvailability_LT.Reset();
                    WebshopAvailability_LT.SetRange("Webshop Channel Code", WebshopChangeQueue_PT."Webshop Channel Code");
                    WebshopAvailability_LT.SetRange("Item No.", WebshopChangeQueue_PT.Code);
                    WebshopAvailability_LT.FindSet();
                end;

            Database::"BET FN WS Document Header":
                if not WebshopDocumentHeader_LT.Get(WebshopChangeQueue_PT.Code) then begin
                    WebshopDocumentHeaderArch_LT.Get(WebshopChangeQueue_PT.Code);
                    WebshopDocumentHeader_LT.TransferFields(WebshopDocumentHeaderArch_LT);
                end;

            //BEDAV bf SF 11.09.15...
            Database::"Sales Invoice Line":
                begin
                    SalesInvoiceLine_LT.Reset();

                    Evaluate(Code_L, WebshopChangeQueue_PT.Code);
                    SalesInvoiceLine_LT.SetRange("Document No.", Code_L);
                    SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
                    SalesInvoiceLine_LT.Find('-');
                end;
        //...BEDAv bf SF 11.09.15

        // hier weitere Prüfungen
        end;


        // Request senden
        HTTPSetup_GT.Get(WebshopChangeQueue_PT."Webshop Channel Code");
        //STATT:HTTPSetup_GT.GET;

        Successfull_L := false;

        case WebshopChangeQueue_PT.Request of
            // Artikel
            HTTPSetup_GT."Update Item Command":
                Successfull_L := Send_UpdateItem(Item_LT, Response_L);
            // Bestand
            HTTPSetup_GT."Update Stock Command":
                Successfull_L := Send_UpdateStock(ItemLedgerEntry_LT, Response_L);

            // Bestand/Verfüg Dokument
            HTTPSetup_GT."Update Stock Doc. Command":
                Successfull_L := Send_UpdateStockFromDocument(WebshopAvailability_LT, Response_L);

            // Preis
            HTTPSetup_GT."Update Price Command":
                Successfull_L := Send_UpdatePrice(WebshopDailySalesPrice_LT, Response_L);

            // Dyn. Attribute
            HTTPSetup_GT."Update Dyn.Attribute Command":
                Successfull_L := Send_UpdateDynamicAttribut(TempDynamicAttribute_LTT, Response_L);

            // Freitextattribute
            HTTPSetup_GT."Update Freetext Attr. Command":
                Successfull_L := Send_UpdateFreetextAttribut(TempFreeTextAttribute_LTT, Response_L);

            // Store Kategorien
            HTTPSetup_GT."Update Store Category Command":
                Successfull_L := Send_UpdateWebshopCategory(TempWebshopCategory_LTT, Response_L);

            // Kontakt
            HTTPSetup_GT."Update Contact Command":
                Successfull_L := Send_UpdateContact(TempContact_LTT, Response_L);

            // Verkauf Storno
            HTTPSetup_GT."Update Sale Cancel Command":
                Successfull_L := Send_UpdateSaleCancel(SalesLine_LT, Response_L);

            // Verkauf Storno reaktivieren
            HTTPSetup_GT."Update Sale Cancel Res.Command":
                Successfull_L := Send_UpdateSaleCancelReset(SalesLine_LT, Response_L);

            // Verkaufsreklamation
            HTTPSetup_GT."Update Sale Return Command":
                Successfull_L := Send_UpdateSaleReturn(ReturnReceiptLine_LT, Response_L);

            /*
            // TODO
            // Gutschein
            HTTPSetup_GT."Update Voucher Command": BEGIN
              Successfull_L := Send_UpdateVoucher(Voucher_LT,Response_L);
            end;

            // Rabatt
            HTTPSetup_GT."Update Discount Reason Command": BEGIN
              Successfull_L := Send_UpdateDiscountReason(DiscountReason_LT,Response_L);
            end;
            */

            // Gutschriftsbuchung
            HTTPSetup_GT."Update CreditMemo Post Command":
                Successfull_L := Send_UpdateCreditMemoPost(SalesCrMemoLine_LT, Response_L);

            // geb. WA
            HTTPSetup_GT."Update Sale Shipped Command":
                Successfull_L := Send_UpdatePostedWhseShipment(PostedWhseShipmentHeader_LT, Response_L);

            // verarbeiteter Beleg
            HTTPSetup_GT."Update Web Doc Process Command":
                Successfull_L := Send_UpdateWebDocProcessed(WebshopDocumentHeader_LT, Response_L);

            HTTPSetup_GT."Update Location Command":
                Successfull_L := Send_UpdateLocation(Location_LT, Response_L);

            //BEDAV bf SF 11.09.15...
            // geb. Rechnung
            HTTPSetup_GT."Update Sale Invoiced Command":
                Successfull_L := Send_UpdateSalesInvoiced(SalesInvoiceLine_LT, Response_L);
            //...BEDAV bf SF 11.09.15


            // hier Anpassung bei weiteren Requests

            else
                Error(RequestUnknownTxt, WebshopChangeQueue_PT.Request);
        end;


        if Successfull_L then begin
            // erfolgreiche Verarbeitung festhalten

            //Wenn Shop eine Response zurück schickt, welche am Kanal übereinstimmt, dann wird die Erfolgsmeldung geschrieben
            WebshopChannel_LT.Get(WebshopChangeQueue_PT."Webshop Channel Code");
            Response_L.GetSubText(ResponseText_L, 1, MaxStrLen(WebshopChannel_LT."Successful Response"));
            if (WebshopChannel_LT."Successful Response" = ResponseText_L) or (WebshopChannel_LT."Successful Response" = '') then begin

                WebshopChangeQueue_PT."Sent Count" := WebshopChangeQueue_PT."Sent Count" + 1;
                DateTime_L := CurrentDateTime();
                WebshopChangeQueue_PT."Last Date Sent" := DT2Date(DateTime_L);
                WebshopChangeQueue_PT."Last Time Sent" := DT2Time(DateTime_L);
            end;

            // Response vermerken
            RecordRef_LRR.GetTable(WebshopChangeQueue_PT);
            BLOBTextEditMgt_LC.TextToBlob(RecordRef_LRR, WebshopChangeQueue_PT.FieldNo(Response), Response_L, false, true);
            RecordRef_LRR.SetTable(WebshopChangeQueue_PT);

            WebshopChangeQueue_PT.Modify();
        end;

        Commit();

    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateItem(Item_PT: Record Item; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Item Request" then
            HTTPSetup_LT.TestField("Update Item Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::Item;
        WebshopChangeQueue_LT.Code := Item_PT."No.";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Item Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateStock(ItemLedgerEntry_PT: Record "Item Ledger Entry"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        Item_LT: Record Item;
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        Item_LT.Get(ItemLedgerEntry_PT."Item No.");
        if not Item_LT."BET FN WS Item" then
            exit;

        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Stock Request" then
            HTTPSetup_LT.TestField("Update Stock Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Item Ledger Entry";
        WebshopChangeQueue_LT.Code := Format(ItemLedgerEntry_PT."Entry No.");
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Stock Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateSalesPrice(WebshopChannel_P: Code[20]; Item_PT: Record Item)
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Price Request" then
            HTTPSetup_LT.TestField("Update Price Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN WS Daily Sales Price";
        WebshopChangeQueue_LT.Code := Item_PT."No.";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Price Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateWebshopCategory(WebshopCategory_PT: Record "BET FN WS Category")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopCategory_PT."Webshop Channel Code");
        if HTTPSetup_LT."Activate StoreCategory Request" then
            HTTPSetup_LT.TestField("Update Store Category Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN WS Category";
        WebshopChangeQueue_LT.Code := WebshopCategory_PT.Code;
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopCategory_PT."Webshop Channel Code";
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Store Category Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateDynamicAttribute(WebshopChannel_P: Code[20]; DynamicAttribute_PT: Record "BET FN Dynamic Attribute")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Dyn.Attribute Request" then
            HTTPSetup_LT.TestField("Update Dyn.Attribute Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN Dynamic Attribute";
        WebshopChangeQueue_LT.Code := DynamicAttribute_PT.Code;
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Dyn.Attribute Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateFreeTextAttribute(WebshopChannel_P: Code[20]; FreeTextAttribute_PT: Record "BET FN Free Text Attribute")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Freetext Attr.Request" then
            HTTPSetup_LT.TestField("Update Freetext Attr. Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN Free Text Attribute";
        WebshopChangeQueue_LT.Code := FreeTextAttribute_PT.Code;
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Freetext Attr. Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateLocation(WebshopChannel_P: Code[20]; Location_PT: Record Location)
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Location Request" then
            HTTPSetup_LT.TestField("Update Location Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::Location;
        WebshopChangeQueue_LT.Code := Location_PT.Code;
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Location Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateBrand(WebshopChannel_P: Code[20]; Brand_PT: Record "BET FN Brand")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Brand Request" then
            HTTPSetup_LT.TestField("Update Brand Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN Brand";
        WebshopChangeQueue_LT.Code := Brand_PT.Code;
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Brand Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateContact(WebshopChannel_P: Code[20]; Contact_PT: Record Contact)
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Contact Request" then
            HTTPSetup_LT.TestField("Update Contact Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::Contact;
        WebshopChangeQueue_LT.Code := Contact_PT."No.";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Contact Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateWebDocProcessed(WebshopDocumentHeader_LT: Record "BET FN WS Document Header"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        // todo
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Web Doc Process Req." then
            HTTPSetup_LT.TestField("Update Web Doc Process Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN WS Document Header";
        WebshopChangeQueue_LT.Code := WebshopDocumentHeader_LT."No.";
        WebshopChangeQueue_LT."Code 2" := '';
        WebshopChangeQueue_LT."Code 3" := '';
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Web Doc Process Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateSalesLineCancel(SalesLine_PT: Record "Sales Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        // todo
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Sales Cancel Request" then
            HTTPSetup_LT.TestField("Update Sale Cancel Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Sales Line";
        WebshopChangeQueue_LT.Code := Format(SalesLine_PT."Document Type");
        WebshopChangeQueue_LT."Code 2" := SalesLine_PT."Document No.";
        // WebshopChangeQueue_LT."Code 3" := Format(SalesLine_PT."Line No.");   // je nach dem auf Welcher Ebene der Webshop informiert werden soll
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Sale Cancel Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateSalesLineResetCancel(SalesLine_PT: Record "Sales Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        // todo        // Trennung zu Cancel über Sendeart
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate SaleCancReset Request" then
            HTTPSetup_LT.TestField("Update Sale Cancel Res.Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Sales Line";
        WebshopChangeQueue_LT.Code := Format(SalesLine_PT."Document Type");
        WebshopChangeQueue_LT."Code 2" := SalesLine_PT."Document No.";
        // WebshopChangeQueue_LT."Code 3" := Format(SalesLine_PT."Line No.");   // je nach dem auf Welcher Ebene der Webshop informiert werden soll
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Sale Cancel Res.Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateShip(PostedWhseShipmentLine_PT: Record "Posted Whse. Shipment Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        // todo
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Sale Shipped Request" then
            HTTPSetup_LT.TestField("Update Sale Shipped Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Posted Whse. Shipment Line";
        WebshopChangeQueue_LT.Code := PostedWhseShipmentLine_PT."No.";
        // WebshopChangeQueue_LT."Code 2" := Format(PostedWhseShipmentLine_PT."Line No.");   // je nach dem auf Welcher Ebene der Webshop informiert werden soll
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Sale Shipped Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateInvoice(SalesInvoiceLine_PT: Record "Sales Invoice Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        //BEDAV bf SF 11.09.15
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Sale Invoiced Request" then
            HTTPSetup_LT.TestField("Update Sale Invoiced Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Sales Invoice Line";
        WebshopChangeQueue_LT.Code := SalesInvoiceLine_PT."Document No.";
        // WebshopChangeQueue_LT."Code 2" := Format(SalesInvoiceLine_PT."Line No.");   // je nach dem auf Welcher Ebene der Webshop informiert werden soll
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Sale Invoiced Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateReturn(ReturnReceiptLine_PT: Record "Return Receipt Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        // todo
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Sale Return Request" then
            HTTPSetup_LT.TestField("Update Sale Return Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Return Receipt Line";
        WebshopChangeQueue_LT.Code := ReturnReceiptLine_PT."Document No.";
        // WebshopChangeQueue_LT."Code 2" := Format(ReturnReceiptLine_PT."Line No.");   // je nach dem auf Welcher Ebene der Webshop informiert werden soll
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Sale Return Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateCrMemo(SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        // todo
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Credit Memo Request" then
            HTTPSetup_LT.TestField("Update CreditMemo Post Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Sales Cr.Memo Line";
        WebshopChangeQueue_LT.Code := SalesCrMemoLine_PT."Document No.";
        // WebshopChangeQueue_LT."Code 2" := Format(SalesCrMemoLine_PT."Line No.");   // je nach dem auf Welcher Ebene der Webshop informiert werden soll
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update CreditMemo Post Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateVoucher(WebshopChannel_P: Code[20])
    // var
    //     WebshopChangeQueue_LT: Record "Webshop Change Queue";
    //     HTTPSetup_LT: Record "HTTP Setup";
    begin
        /*
        // todo
        // zweiten Parameter Voucher_PT wieder einbauen
        HTTPSetup_LT.Get(WebshopChannel_P);
        IF HTTPSetup_LT."Activate Voucher Request" THEN
          HTTPSetup_LT.TestField("Update Voucher Command")
        ELSE
          exit;
        
        
        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::Voucher;
        WebshopChangeQueue_LT.Code := Voucher_PT."Voucher No.";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Voucher Command";
        WebshopChangeQueue_LT.Insert(true);
        */

    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateDiscountReason(WebshopChannel_P: Code[20])
    // var
    //     WebshopChangeQueue_LT: Record "Webshop Change Queue";
    //     HTTPSetup_LT: Record "HTTP Setup";
    begin
        /*
        // todo
        // zweiten Parameter DiscountReason_PT wieder einbauen
        HTTPSetup_LT.Get(WebshopChannel_P);
        IF HTTPSetup_LT."Activate Disc.Reason Request" THEN
          HTTPSetup_LT.TestField("Update Discount Reason Command")
        ELSE
          exit;
        
        
        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Discount Reason";
        WebshopChangeQueue_LT.Code := DiscountReason_PT."Discount Code";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Discount Reason Command";
        WebshopChangeQueue_LT.Insert(true);
        */

    end;

    [Scope('OnPrem')]
    procedure CreateQueue_UpdateStockFromDocument(WebshopAvailability_PT: Record "BET FN WS Availability")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        Item_LT: Record Item;
        HTTPSetup_LT: Record "BET FN Http Setup";
    begin
        Item_LT.Get(WebshopAvailability_PT."Item No.");

        if not Item_LT."BET FN WS Item" then
            exit;

        HTTPSetup_LT.Get(WebshopAvailability_PT."Webshop Channel Code");
        if HTTPSetup_LT."Activate Stock Doc. Request" then
            HTTPSetup_LT.TestField("Update Stock Doc. Command")
        else
            exit;


        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN WS Availability";
        WebshopChangeQueue_LT.Code := WebshopAvailability_PT."Item No.";
        // WebshopChangeQueue_LT."Code 2" := WebshopAvailability_PT."Item Variant";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopAvailability_PT."Webshop Channel Code";
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Stock Doc. Command";
        WebshopChangeQueue_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateItem(Item_PT: Record Item; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Clear(Response_P);
        Parameter_L := Item_PT."No.";
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT, HTTPSetup_GT, HTTPSetup_GT."Update Item Command", Parameter_L);
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Item Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Item Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Item Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateStock(ItemLedgerEntry_PT: Record "Item Ledger Entry"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Clear(Response_P);
        Parameter_L := ItemLedgerEntry_PT."Item No.";
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT, HTTPSetup_GT, HTTPSetup_GT."Update Stock Command", Parameter_L);
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Stock Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Stock Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Stock Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdatePrice(WebshopDailySalesPrice_PT: Record "BET FN WS Daily Sales Price"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        Parameter_L: Text[1024];
    begin
        Clear(Response_P);
        Parameter_L := WebshopDailySalesPrice_PT."Item No.";
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT, HTTPSetup_GT, HTTPSetup_GT."Update Price Command", Parameter_L);
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Price Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Price Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Price Command");


        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateDynamicAttribut(DynamicAttribute_PT: Record "BET FN Dynamic Attribute"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Clear(Response_P);
        Parameter_L := DynamicAttribute_PT.Code;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT, HTTPSetup_GT, HTTPSetup_GT."Update Dyn.Attribute Command", Parameter_L);
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Dyn.Attribute Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and HTTPSetup_GT."Activate Dyn.Attribute Request"

        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField(HTTPSetup_GT."Update Freetext Attr. Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateFreetextAttribut(FreeTextAttribute_PT: Record "BET FN Free Text Attribute"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Clear(Response_P);
        Parameter_L := FreeTextAttribute_PT.Code;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT, HTTPSetup_GT, HTTPSetup_GT."Update Freetext Attr. Command", Parameter_L);
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Freetext Attr. Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Freetext Attr.Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Freetext Attr. Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateWebshopCategory(WebshopCategory_PTT: Record "BET FN WS Category"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Clear(Response_P);
        Parameter_L := WebshopCategory_PTT.Code;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT, HTTPSetup_GT, HTTPSetup_GT."Update Store Category Command", Parameter_L);
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Store Category Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate StoreCategory Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Store Category Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateContact(Contact_PTT: Record Contact; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Parameter_L := Contact_PTT."No.";/*'/Contact/' +*/

        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Contact Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Contact Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();     //Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Contact Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Contact Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);

    end;

    [Scope('OnPrem')]
    procedure Send_UpdateLocation(Location_PTT: Record Location temporary; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Parameter_L := Location_PTT.Code;/*'/Contact/' +*/

        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Location Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Location Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Contact Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Location Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);

    end;

    [Scope('OnPrem')]
    procedure Send_UpdateWebDocProcessed(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        // Parameter_L := '/Order_LineNo_Cancel/' + SalesLine_PT."Document No." + Format(SalesLine_PT."Line No.") ; //OrderNo,LineNo,Qty,CancelReason,Date
        //Parameter_L := WebshopDocumentHeader_PT.orderId;
        Parameter_L := GetCorrectionSourceNo(WebshopDocumentHeader_PT.orderId);
        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Web Doc Process Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Web Doc Process Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Web Doc Process Req."
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Web Doc Process Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateSaleCancel(SalesLine_PT: Record "Sales Line"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        // Parameter_L := '/Order_LineNo_Cancel/' + SalesLine_PT."Document No." + Format(SalesLine_PT."Line No.") ;  // OrderNo,LineNo,Qty,CancelReason,Date
        //Parameter_L := SalesLine_PT."Document No.";   //
        Parameter_L := GetCorrectionSourceNo(SalesLine_PT."Document No.");
        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Sale Cancel Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Cancel Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Sales Cancel Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Sale Cancel Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateSaleCancelReset(SalesLine_PT: Record "Sales Line"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        // Parameter_L := '/Order_LineNo_Cancel/' + SalesLine_PT."Document No." + Format(SalesLine_PT."Line No.") ; //OrderNo,LineNo,Qty,CancelReason,Date
        //Parameter_L := SalesLine_PT."Document No.";
        Parameter_L := GetCorrectionSourceNo(SalesLine_PT."Document No.");
        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Sale Cancel Res.Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Cancel Res.Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate SaleCancReset Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Sale Cancel Res.Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateSaleShipped(SalesLine_PT: Record "Sales Line"; var Response_P: BigText): Boolean
    // var
    //     HTTPRequestEventJournal_LT: Record "HTTP Request Event Journal";
    //     HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
    //     InStream_L: InStream;
    //     Parameter_L: Text[1024];
    begin
        Error('wird nicht mehr verwendet, da Request pro GWA versendet wird.');
        // Parameter_L := '/Order_LineNo_Shipped/' + SalesLine_PT."Document No." + Format(SalesLine_PT."Line No."); //OrderNo,LineNo,Qty,Tracking No., Rechnungsnr.

        // // HTTPSetup_GT.GET;
        // EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
        //                                                   HTTPSetup_GT,
        //                                                   HTTPSetup_GT."Update Sale Shipped Command",
        //                                                   Parameter_L);

        // HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Shipped Command");

        // if HTTPSetup_GT."COMMIT Befor Send" then
        //     Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        // if HTTPSetup_GT."Send HTTP-Requests" and
        //    HTTPSetup_GT."Activate Sale Shipped Request"
        // then begin

        //     HTTPSetup_GT.TestField("HTTP-Request Url");
        //     HTTPSetup_GT.TestField("Update Sale Shipped Command");

        //     HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
        //     HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
        //     HttpWebRequestMgt_LC.SetMethod('GET');
        //     HttpWebRequestMgt_LC.CreateInstream(InStream_L);
        //     if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
        //         Error(WebRequestErr);
        //     InStream_L.Read(Response_P);
        // end;

        // EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        // if HTTPSetup_GT."COMMIT Befor Send" then
        //     Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        // exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateSaleReturn(ReturnReceiptLine_PT: Record "Return Receipt Line"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        // Parameter_L := '/Order_LineNo_Return/' + ReturnReceiptLine_PT."Document No." + Format(ReturnReceiptLine_PT."Line No.") ;  // OrderNo,LineNo,Qty,Tracking No., Rechnungsnr.
        //Parameter_L := ReturnReceiptLine_PT."Returned Sales Order No.";
        Parameter_L := GetCorrectionSourceNo(ReturnReceiptLine_PT."BET FN Returned Sales Order No");
        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Sale Return Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Return Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Sale Return Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Sale Return Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateVoucher(var Response_P: BigText): Boolean
    // var
    //     HttpMethod_L: Option GET,POST;
    //     HTTPRequestEventJournal_LT: Record "HTTP Request Event Journal";
    //     Parameter_L: Text[1024];
    //     ErrorText_L: Text[250];
    begin
        /*
        // TODO
        // ersten Parameter Voucher_PT wieder einbauen
        Parameter_L := {'/Voucher/' +} Voucher_PT."Voucher No.";
        
        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Voucher Command",
                                                          Parameter_L);
        
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Voucher Command");
        
        IF HTTPSetup_GT."COMMIT Befor Send" THEN
          Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten
        
        IF HTTPSetup_GT."Send HTTP-Requests" AND
           HTTPSetup_GT."Activate Voucher Request"
        then begin
        
          HTTPSetup_GT.TestField("HTTP-Request Url");
          HTTPSetup_GT.TestField("Update Voucher Command");
        
          HttpHelperFunctions_GC.SendHttpRequestDotNet(HTTPSetup_GT."HTTP-Request Url"
                                                       + HTTPRequestCommand_GT."Request Command"
                                                       + Parameter_L
                                                       ,Response_P
                                                       ,HTTPSetup_GT."HTTP-Request User"
                                                       ,HTTPSetup_GT."HTTP-Request Password"
                                                       ,HTTPSetup_GT."HTTP-Request BasicAuth"
                                                       ,HttpMethod_L::GET);
        end;
        
        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);
        
        IF HTTPSetup_GT."COMMIT Befor Send" THEN
          Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen
        
        exit(true);
        */

    end;

    [Scope('OnPrem')]
    procedure Send_UpdateDiscountReason(var Response_P: BigText): Boolean
    // var
    //     HttpMethod_L: Option GET,POST;
    //     HTTPRequestEventJournal_LT: Record "HTTP Request Event Journal";
    //     Parameter_L: Text[1024];
    //     ErrorText_L: Text[250];
    begin
        /*
        // TODO
        // ersten Parameter DiscountReason_PT wieder einbauen
        Parameter_L := {'/DiscountReason/' +} DiscountReason_PT."Discount Code";
        
        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Discount Reason Command",
                                                          Parameter_L);
        
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Discount Reason Command");
        
        IF HTTPSetup_GT."COMMIT Befor Send" THEN
          Commit();   //  Damit bekannt ist, welche Request überhaupt gesendet werden sollten
        
        IF HTTPSetup_GT."Send HTTP-Requests" AND
           HTTPSetup_GT."Activate Disc.Reason Request"
        then begin
        
          HTTPSetup_GT.TestField("HTTP-Request Url");
          HTTPSetup_GT.TestField("Update Discount Reason Command");
        
          HttpHelperFunctions_GC.SendHttpRequestDotNet(HTTPSetup_GT."HTTP-Request Url"
                                                       + HTTPRequestCommand_GT."Request Command"
                                                       + Parameter_L
                                                       ,Response_P
                                                       ,HTTPSetup_GT."HTTP-Request User"
                                                       ,HTTPSetup_GT."HTTP-Request Password"
                                                       ,HTTPSetup_GT."HTTP-Request BasicAuth"
                                                       ,HttpMethod_L::GET);
        end;
        
        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);
        
        IF HTTPSetup_GT."COMMIT Befor Send" THEN
          Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen
        
        exit(true);
        */

    end;

    [Scope('OnPrem')]
    procedure Send_UpdateCreditMemoPost(SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        // Parameter_L := '/Order_LineNo_creditMemp/' + SalesCrMemoLine_PT."Document No." + Format(SalesCrMemoLine_PT."Line No.") ; // OrderNo,LineNo,Qty,Tracking No., Rechnungsnr.
        //Parameter_L := SalesCrMemoLine_PT."Returned Sales Order No.";
        Parameter_L := GetCorrectionSourceNo(SalesCrMemoLine_PT."BET FN Returned Sales Order No");

        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update CreditMemo Post Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update CreditMemo Post Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Credit Memo Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update CreditMemo Post Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdatePostedWhseShipment(PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        // Parameter_L := '/Order_LineNo_Shipped/' + PostedWhseShipmentHeader_LT."Source No.";
        //Parameter_L := PostedWhseShipmentHeader_LT."Source No.";
        Parameter_L := GetCorrectionSourceNo(PostedWhseShipmentHeader_LT."BET FN Source No");
        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Sale Shipped Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Shipped Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Sale Shipped Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Sale Shipped Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateSalesInvoiced(SalesInvoiceLine_PT: Record "Sales Invoice Line"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        //BEDAV bf SF 11.09.15
        Parameter_L := GetCorrectionSourceNo(SalesInvoiceLine_PT."Order No.");

        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Sale Invoiced Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Invoiced Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Sale Invoiced Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Sale Invoiced Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure Send_UpdateStockFromDocument(WebshopAvailability_PT: Record "BET FN WS Availability"; var Response_P: BigText): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
        InStream_L: InStream;
        Parameter_L: Text[1024];
    begin
        Parameter_L := WebshopAvailability_PT."Item No."; /*'/artnum_Stock/' +*/

        // HTTPSetup_GT.GET;
        EventJournalMgt_GC.CreateHTTPRequestEventJnlEntry(HTTPRequestEventJournal_LT,
                                                          HTTPSetup_GT,
                                                          HTTPSetup_GT."Update Stock Doc. Command",
                                                          Parameter_L);

        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Stock Doc. Command");

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten

        if HTTPSetup_GT."Send HTTP-Requests" and
           HTTPSetup_GT."Activate Stock Doc. Request"
        then begin

            HTTPSetup_GT.TestField("HTTP-Request Url");
            HTTPSetup_GT.TestField("Update Stock Doc. Command");

            HttpWebRequestMgt_LC.Initialize(HTTPSetup_GT."HTTP-Request Url" + HTTPRequestCommand_GT."Request Command" + Parameter_L);
            HttpWebRequestMgt_LC.AddBasicAuthentication(HTTPSetup_GT."HTTP-Request User", HTTPSetup_GT."HTTP-Request Password");
            HttpWebRequestMgt_LC.SetMethod('GET');
            HttpWebRequestMgt_LC.CreateInstream(InStream_L);
            if not HttpWebRequestMgt_LC.GetResponseStream(InStream_L) then
                Error(WebRequestErr);
            InStream_L.Read(Response_P);
        end;

        EventJournalMgt_GC.SetHTTPRequestSent(HTTPRequestEventJournal_LT);

        if HTTPSetup_GT."COMMIT Befor Send" then
            Commit();   // evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen

        exit(true);

    end;

    [Scope('OnPrem')]
    procedure CopyHTTPSetupToOtherChannel(SourceHTTPSetup_PT: Record "BET FN Http Setup")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        HTTPSetup_LT: Record "BET FN Http Setup";
        WebshopChannel_LP: Page "BET FN WS Channel";
        CancelledByUserErr: Label 'Canceled by User.';
        CopySetupQst: Label 'Do you want to copy the http Setup for the marked Webshopchannels %1?\Continue.', Comment = '%1';
        CopyingFinishedMsg: Label 'Copying finished.';
    begin
        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter(Code, '<>%1', SourceHTTPSetup_PT.Code);

        Clear(WebshopChannel_LP);
        WebshopChannel_LP.LookupMode(true);
        WebshopChannel_LP.SetTableView(WebshopChannel_LT);
        if not (WebshopChannel_LP.RunModal() = Action::LookupOK) then
            Error(CancelledByUserErr);

        WebshopChannel_LP.SetSelection(WebshopChannel_LT);

        if not Confirm(CopySetupQst, true, WebshopChannel_LT.Count()) then
            Error(CancelledByUserErr);


        WebshopChannel_LT.FindSet();
        repeat
            if HTTPSetup_LT.Get(WebshopChannel_LT.Code) then
                HTTPSetup_LT.Delete(true);

            HTTPSetup_LT.Init();
            HTTPSetup_LT.TransferFields(SourceHTTPSetup_PT);
            HTTPSetup_LT.Code := WebshopChannel_LT.Code;
            HTTPSetup_LT.Insert(true);
        until WebshopChannel_LT.Next() = 0;


        Message(CopyingFinishedMsg);
    end;

    [Scope('OnPrem')]
    procedure ShowHTTPResponse(WebshopChangeQueue_PT: Record "BET FN WS Change Queue")
    var
        BLOBTextEditMgt_LC: Codeunit "BET FN Blob Text Editor Mgt";
        BigtextDialog_LP: Page "BET FN BigText Dialog";
        RecRef_LRR: RecordRef;
        BigText_L: BigText;
    begin
        RecRef_LRR.GetTable(WebshopChangeQueue_PT);
        BLOBTextEditMgt_LC.BLOBtoText(BigText_L, RecRef_LRR, WebshopChangeQueue_PT.FieldNo(Response), false);
        BigtextDialog_LP.AddBigText(BigText_L);
        if BigtextDialog_LP.RunModal() = Action::OK then
            BigtextDialog_LP.GetBigText(BigText_L);
    end;

    [Scope('OnPrem')]
    procedure ShowRequestsSentFromItem(ItemNo_P: Code[20])
    var
        HTTPSetup_LT: Record "BET FN Http Setup";
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        TempHTTPRequestCommand_LTT: Record "BET FN Http Request Command" temporary;
        HTTPRequestEventJournal_LP: Page "BET FN Http Request Event Jnl";
        Filter_L: Text;
        TextTxt: Label '%1|%2', Comment = '%1 %2';
    begin
        Clear(HTTPSetup_LT);
        if HTTPSetup_LT.FindSet() then
            repeat
                if HTTPSetup_LT."Update Item Command" <> '' then
                    if not TempHTTPRequestCommand_LTT.Get(HTTPSetup_LT."Update Item Command") then begin
                        TempHTTPRequestCommand_LTT.Init();
                        TempHTTPRequestCommand_LTT.Request := HTTPSetup_LT."Update Item Command";
                        TempHTTPRequestCommand_LTT.Insert();
                    end;
                if HTTPSetup_LT."Update Price Command" <> '' then
                    if not TempHTTPRequestCommand_LTT.Get(HTTPSetup_LT."Update Price Command") then begin
                        TempHTTPRequestCommand_LTT.Init();
                        TempHTTPRequestCommand_LTT.Request := HTTPSetup_LT."Update Price Command";
                        TempHTTPRequestCommand_LTT.Insert();
                    end;
            until HTTPSetup_LT.Next() = 0;

        if TempHTTPRequestCommand_LTT.FindSet() then
            repeat
                if StrLen(Filter_L + TempHTTPRequestCommand_LTT.Request) < 1024 then
                    if Filter_L <> '' then
                        Filter_L := StrSubstNo(TextTxt, Filter_L, TempHTTPRequestCommand_LTT.Request)
                    else
                        Filter_L := TempHTTPRequestCommand_LTT.Request;
            until TempHTTPRequestCommand_LTT.Next() = 0;

        if Filter_L <> '' then begin
            Clear(HTTPRequestEventJournal_LT);
            HTTPRequestEventJournal_LT.SetFilter(Request, Filter_L);
            HTTPRequestEventJournal_LT.SetRange(Parameter, ItemNo_P);

            Clear(HTTPRequestEventJournal_LP);
            HTTPRequestEventJournal_LP.Editable(false);
            HTTPRequestEventJournal_LP.SetTableView(HTTPRequestEventJournal_LT);
            HTTPRequestEventJournal_LP.Run();
        end;
    end;

    [Scope('OnPrem')]
    procedure SetSkipSignAtChangeQueue(WebshopChangeQueue_PT: Record "BET FN WS Change Queue"; Skip_P: Boolean)
    begin
        WebshopChangeQueue_PT.Skip := Skip_P;
        WebshopChangeQueue_PT.Modify();
    end;

    local procedure GetCorrectionSourceNo(SalesOrderNo_P: Code[20]): Code[20]
    var
        SalesHeader_LT: Record "Sales Header";
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        //BEDAV bf SF 11.09.15
        //Prüfung, wenn Webshopauftrag mit Nummer aus NAV angelegt wird, dann muss beim Ping versenden, die externe Belegnr. raus gegeben werden.
        if not SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesOrderNo_P) then
            exit(SalesOrderNo_P);

        if not WebshopChannel_LT.Get(SalesHeader_LT."BET FN WS Channel Code") then
            exit(SalesOrderNo_P);

        if WebshopChannel_LT."Use Origin Document No." then
            exit(SalesOrderNo_P);

        if SalesHeader_LT."External Document No." <> '' then
            exit(SalesHeader_LT."External Document No.");

        exit(SalesOrderNo_P);
    end;
}

