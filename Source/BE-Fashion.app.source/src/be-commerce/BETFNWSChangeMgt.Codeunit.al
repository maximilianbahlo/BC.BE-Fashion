/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407547 "BET FN WS Change Mgt"
{

    trigger OnRun()
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        if WebshopChannel_LT.FindSet() then
            repeat
                HandleWebshopChangeQueue(WebshopChannel_LT.Code);
            until WebshopChannel_LT.Next() = 0;

        OnAfterRun();
    end;

    var
        HTTPRequestCommand_GT: Record "BET FN HTTP Request Command";
        HTTPSetup_GT: Record "BET FN HTTP Setup";
        EventJournalMgt_GC: Codeunit "BET FN Event Journal Mgt";
        NotificationSend_G: Boolean;

    #region processing

    /// <summary>
    /// Skip duplicate webshop change queue entries.
    /// </summary>
    procedure SetSkipForDuplicates(var BETFNWSChangeQueue: Record "BET FN WS Change Queue"; ShowNotification: Boolean)
    var
        BETFNWSChangeQueue2: Record "BET FN WS Change Queue";
        MyNotification: Notification;
        DuplicatesMsg: Label 'Skipped unprocessed duplicates.';
    begin
        if WebshopChangeQueueEntryHasDuplicates(BETFNWSChangeQueue) then begin
            BETFNWSChangeQueue2.Reset();
            BETFNWSChangeQueue2.SetFilter("Entry No.", '<>%1', BETFNWSChangeQueue."Entry No.");
            BETFNWSChangeQueue2.setrange("Table ID", BETFNWSChangeQueue."Table ID");
            BETFNWSChangeQueue2.setrange(Code, BETFNWSChangeQueue.Code);
            if BETFNWSChangeQueue."Code 2" <> '' then
                BETFNWSChangeQueue2.setrange("Code 2", BETFNWSChangeQueue."Code 2");
            if BETFNWSChangeQueue."Code 3" <> '' then
                BETFNWSChangeQueue2.setrange("Code 3", BETFNWSChangeQueue."Code 3");
            BETFNWSChangeQueue2.setrange("Webshop Channel Code", BETFNWSChangeQueue."Webshop Channel Code");
            BETFNWSChangeQueue2.setrange(Skip, false);
            BETFNWSChangeQueue2.setrange(Processed, false);
            BETFNWSChangeQueue2.LockTable();

            if not BETFNWSChangeQueue2.IsEmpty then begin
                BETFNWSChangeQueue2.ModifyAll(Skip, true);
                if ShowNotification then begin
                    MyNotification.Message := StrSubstNo(DuplicatesMsg);
                    MyNotification.Send();
                end;
            end;
        end;
    end;

    /// <summary>
    /// Check if webshop change queue entry has duplicates.
    /// </summary>
    /// <param name="BETFNWSChangeQueue"></param>
    /// <returns></returns>
    procedure WebshopChangeQueueEntryHasDuplicates(BETFNWSChangeQueue: Record "BET FN WS Change Queue"): Boolean
    var
        BETFNRemoveWSCQDuplicates: Query "BET FN Remove WS CQ Duplicates";
    begin
        BETFNRemoveWSCQDuplicates.SetRange(TableID, BETFNWSChangeQueue."Table ID");
        BETFNRemoveWSCQDuplicates.SetRange(Code, BETFNWSChangeQueue.Code);
        BETFNRemoveWSCQDuplicates.SetRange(Code2, BETFNWSChangeQueue."Code 2");
        BETFNRemoveWSCQDuplicates.SetRange(Code3, BETFNWSChangeQueue."Code 3");
        BETFNRemoveWSCQDuplicates.SetRange(WebshopChannelCode, BETFNWSChangeQueue."Webshop Channel Code");
        BETFNRemoveWSCQDuplicates.SetRange(Skip, false);
        BETFNRemoveWSCQDuplicates.SetRange(Processed, false);
        BETFNRemoveWSCQDuplicates.Open();
        exit(BETFNRemoveWSCQDuplicates.Read());
    end;

    /// <summary>
    /// Process all open webshop change queue entries.
    /// </summary>
    /// <param name="ProgressBar_P">Specifies if a progress bar will be shown.</param>
    /// <param name="WebshopChannel_P">Specifies the webshop channel and for which the outstanding changes are processed.</param>
    procedure HandleWebshopChangeQueue(WebshopChannel_P: Code[20])
    var
        HTTPSetup_LT: Record "BET FN HTTP Setup";
        WebshopChangeQueue2_LT: Record "BET FN WS Change Queue";
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NoOfRequest_L: Integer;
        NoOfRequestPerChannel_L: Integer;
        MissingHTTPSetupErr: Label 'Missing HTTP Setup for Webshop Channel %1', Comment = '%1';
        SendingRequestsTxt: Label 'Sending requests';
    begin
        if WebshopChannel_P = '' then
            exit;

        if not HTTPSetup_LT.Get(WebshopChannel_P) then
            Error(MissingHTTPSetupErr, WebshopChannel_P);

        if not HTTPSetup_LT."Send HTTP Requests" then
            exit;

        NoOfRequestPerChannel_L := HTTPSetup_LT."Max No. of HTTP Requests";
        NoOfRequest_L := 0;

        if GuiAllowed then
            DialogMgt_LC.OpenDialog(WebshopChangeQueue_LT.Count(), SendingRequestsTxt);

        WebshopChangeQueue_LT.Reset();
        WebshopChangeQueue_LT.SetCurrentKey("No. of HTTP Requests", Skip);
        WebshopChangeQueue_LT.SetRange("No. of HTTP Requests", 0);
        WebshopChangeQueue_LT.SetRange(Skip, false);
        if WebshopChangeQueue_LT.FindSet() then
            repeat
                if GuiAllowed then
                    DialogMgt_LC.UpdateDialog(0);

                if HTTPSetup_LT."Sleep Time between Requests" > 0 then
                    sleep(HTTPSetup_LT."Sleep Time between Requests");

                WebshopChangeQueue2_LT.locktable;
                WebshopChangeQueue2_LT.get(WebshopChangeQueue_LT.Code);
                Process(WebshopChangeQueue_LT, false);

                NoOfRequest_L := NoOfRequest_L + 1;
            until (WebshopChangeQueue_LT.Next() = 0) or (NoOfRequest_L >= NoOfRequestPerChannel_L);

        if GuiAllowed then
            DialogMgt_LC.CloseDialog();
    end;

    /// <summary>
    /// Processes a single webshop change queue entry.
    /// </summary>
    /// <param name="WebshopChangeQueue_PT">Specifies the entry that will be processed.</param>
    procedure Process(WebshopChangeQueue_PT: Record "BET FN WS Change Queue"; ShowNotification: Boolean)
    var
        DynamicAttribute_LT: Record "BET FN Dynamic Attribute";
        TempDynamicAttribute_LTT: Record "BET FN Dynamic Attribute" temporary;
        FreeTextAttribute_LT: Record "BET FN Free Text Attribute";
        TempFreeTextAttribute_LTT: Record "BET FN Free Text Attribute" temporary;
        WebshopAvailability_LT: Record "BET FN WS Availability";
        TempWebshopCategory_LTT: Record "BET FN WS Category" temporary;
        WebshopCategory_LT: Record "BET FN WS Category";
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopDailySalesPrice_LT: Record "BET FN WS Daily Sales Price";
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
        WebshopDocumentHeaderArch_LT: Record "BET FN WS Document Header Arch";
        Contact_LT: Record Contact;
        TempContact_LTT: Record Contact temporary;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        BETFNBrand: Record "BET FN Brand";
        BLOBTextEditMgt_LC: Codeunit "BET FN Blob Text Editor Mgt";
        RecordRef_LRR: RecordRef;
        IsHandled: Boolean;
        Successfull_L: Boolean;
        Code_L: Code[20];
        DateTime_L: DateTime;
        RequestUnknownTxt: Label 'Request %1 is unknown.', Comment = '%1';
        Option_L: Option Angebot,Auftrag,Rechnung,Gutschrift,Rahmenauftrag,Reklamation;
        Response_L: Text[10];
    begin
        //skip duplicates
        SetSkipForDuplicates(WebshopChangeQueue_PT, ShowNotification);

        WebshopChangeQueue_PT.TestField(Request);
        WebshopChangeQueue_PT.TestField(Skip, false);

        // Prüfen und Holen der Daten
        case WebshopChangeQueue_PT."Table ID" of

            // Table ID 14
            Database::Location:
                begin
                    Item_LT.Get(WebshopChangeQueue_PT.Code);
                end;

            // Table ID 27
            Database::Item:
                begin
                    Item_LT.Get(WebshopChangeQueue_PT.Code);  // muss existieren
                end;

            // Table ID 32
            Database::"Item Ledger Entry":
                begin
                    IsHandled := false;
                    OnBeforeFindItemLedgerEntry(WebshopChangeQueue_PT, ItemVariant_LT, IsHandled);
                    If not IsHandled then begin
                        ItemVariant_LT.get(WebshopChangeQueue_PT.Code, WebshopChangeQueue_PT."Code 2")
                    end;
                end;

            // Table ID 36
            Database::"Sales Header":
                begin
                    IsHandled := false;
                    OnBeforeFindSalesHeader(WebshopChangeQueue_PT, SalesHeader_LT, IsHandled);
                    If not IsHandled then begin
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
                end;

            // Table ID 37
            Database::"Sales Line":
                begin
                    IsHandled := false;
                    OnBeforeFindSalesLine(WebshopChangeQueue_PT, SalesLine_LT, IsHandled);
                    If not IsHandled then begin
                        Evaluate(Option_L, WebshopChangeQueue_PT.Code);
                        Evaluate(Code_L, WebshopChangeQueue_PT."Code 2");

                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", Option_L);
                        SalesLine_LT.SetRange("Document No.", Code_L);
                        SalesLine_LT.FindLast();
                    end;
                end;

            // Table ID 5401
            Database::"Item Variant":
                begin
                    ItemVariant_LT.Get(WebshopChangeQueue_PT.Code, WebshopChangeQueue_PT."Code 2");  // muss existieren
                end;
            // Table ID 5407548
            Database::"BET FN Dynamic Attribute":
                begin
                    if DynamicAttribute_LT.Get(WebshopChangeQueue_PT.Code) then begin
                        if not TempDynamicAttribute_LTT.Get(DynamicAttribute_LT.Code) then begin
                            TempDynamicAttribute_LTT.Init();
                            TempDynamicAttribute_LTT.Code := DynamicAttribute_LT.Code;
                            TempDynamicAttribute_LTT.Insert();
                        end;
                    end else begin
                        //Falls Attribut gelöscht wurde, kann kein GET mehr gemacht werden!
                        if not TempDynamicAttribute_LTT.Get(WebshopChangeQueue_PT.Code) then begin
                            TempDynamicAttribute_LTT.Init();
                            TempDynamicAttribute_LTT.Code := WebshopChangeQueue_PT.Code;
                            TempDynamicAttribute_LTT.Insert();
                        end;
                    end;
                end;

            // Table ID 5407552
            Database::"BET FN Free Text Attribute":
                begin
                    if FreeTextAttribute_LT.Get(WebshopChangeQueue_PT.Code) then begin
                        if not TempFreeTextAttribute_LTT.Get(DynamicAttribute_LT.Code) then begin
                            TempFreeTextAttribute_LTT.Init();
                            TempFreeTextAttribute_LTT.Code := FreeTextAttribute_LT.Code;
                            TempFreeTextAttribute_LTT.Insert();
                        end;
                    end else begin
                        //Falls Attribut gelöscht wurde, kann kein GET mehr gemacht werden!
                        if not TempFreeTextAttribute_LTT.Get(WebshopChangeQueue_PT.Code) then begin
                            TempFreeTextAttribute_LTT.Init();
                            TempFreeTextAttribute_LTT.Code := WebshopChangeQueue_PT.Code;
                            TempFreeTextAttribute_LTT.Insert();
                        end;
                    end;
                end;

            // Table ID 5407546
            Database::"BET FN WS Category":
                begin
                    if WebshopCategory_LT.Get(WebshopChangeQueue_PT."Webshop Channel Code", WebshopChangeQueue_PT.Code) then begin
                        if not TempWebshopCategory_LTT.Get(WebshopChangeQueue_PT."Webshop Channel Code", WebshopCategory_LT.Code) then begin
                            TempWebshopCategory_LTT.Init();
                            TempWebshopCategory_LTT."Webshop Channel Code" := WebshopChangeQueue_PT."Webshop Channel Code";
                            TempWebshopCategory_LTT.Code := WebshopCategory_LT.Code;
                            TempWebshopCategory_LTT.Insert();
                        end;
                    end else begin
                        //Falls Marke gelöscht
                        if not TempWebshopCategory_LTT.Get(WebshopChangeQueue_PT."Webshop Channel Code", WebshopChangeQueue_PT.Code) then begin
                            TempWebshopCategory_LTT.Init();
                            TempWebshopCategory_LTT."Webshop Channel Code" := WebshopChangeQueue_PT."Webshop Channel Code";
                            TempWebshopCategory_LTT.Code := WebshopChangeQueue_PT.Code;
                            TempWebshopCategory_LTT.Insert();
                        end;
                    end;
                end;

            // Table ID 5050
            Database::Contact:
                begin
                    if Contact_LT.Get(WebshopChangeQueue_PT.Code) then begin
                        if not TempContact_LTT.Get(Contact_LT."No.") then begin
                            TempContact_LTT.Init();
                            TempContact_LTT."No." := Contact_LT."No.";
                            TempContact_LTT.Insert();
                        end;
                    end else begin
                        // Falls Kontakt gelöscht wurde
                        if not TempContact_LTT.Get(WebshopChangeQueue_PT.Code) then begin
                            TempContact_LTT.Init();
                            Contact_LT.Init();
                            TempContact_LTT."No." := WebshopChangeQueue_PT.Code;
                            TempContact_LTT.Insert();
                        end;
                    end;
                end;

            // Table ID 6661
            Database::"Return Receipt Line":
                begin
                    IsHandled := false;
                    OnBeforeReturnReceiptLine(WebshopChangeQueue_PT, ReturnReceiptLine_LT, IsHandled);
                    If not IsHandled then begin
                        ReturnReceiptLine_LT.Reset();

                        Evaluate(Code_L, WebshopChangeQueue_PT.Code);
                        ReturnReceiptLine_LT.SetRange("Document No.", Code_L);
                        ReturnReceiptLine_LT.SetFilter(Type, '<>%1', ReturnReceiptLine_LT.Type::" ");
                        ReturnReceiptLine_LT.Find('-');
                    end;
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

            // Table ID 115
            Database::"Sales Cr.Memo Line":
                begin
                    IsHandled := false;
                    OnBeforeFindSalesCrMemoLine(WebshopChangeQueue_PT, SalesCrMemoLine_LT, IsHandled);
                    If not IsHandled then begin
                        SalesCrMemoLine_LT.Reset();

                        Evaluate(Code_L, WebshopChangeQueue_PT.Code);
                        SalesCrMemoLine_LT.SetRange("Document No.", Code_L);
                        SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
                        SalesCrMemoLine_LT.FindLast;
                    end;
                end;

            // Table ID 5407558
            Database::"BET FN WS Daily Sales Price":
                begin
                    IsHandled := false;
                    OnBeforeFindDailySalesPrice2(WebshopChangeQueue_PT, WebshopDailySalesPrice_LT, IsHandled);
                    If not IsHandled then begin
                        WebshopDailySalesPrice_LT.Reset();
                        WebshopDailySalesPrice_LT.SetRange("Item No.", WebshopChangeQueue_PT.Code);
                        WebshopDailySalesPrice_LT.SetRange("Webshop Channel Code", WebshopChangeQueue_PT."Webshop Channel Code");
                        OnBeforeFindWebshopDailySalesPrice(WebshopChangeQueue_PT, WebshopDailySalesPrice_LT);
                        WebshopDailySalesPrice_LT.FindSet();
                    end;
                end;

            // Table ID 7323
            Database::"Posted Whse. Shipment Line":
                PostedWhseShipmentHeader_LT.Get(WebshopChangeQueue_PT.Code);

            // Table ID 5407573
            Database::"BET FN WS Availability":
                begin
                    IsHandled := false;
                    OnBeforeFindWSAvailability(WebshopChangeQueue_PT, WebshopAvailability_LT, IsHandled);
                    If not IsHandled then begin
                        WebshopAvailability_LT.Reset();
                        WebshopAvailability_LT.SetRange("Webshop Channel Code", WebshopChangeQueue_PT."Webshop Channel Code");
                        WebshopAvailability_LT.SetRange("Item No.", WebshopChangeQueue_PT.Code);
                        WebshopAvailability_LT.FindSet();
                    end;
                end;

            // Table ID 5407560
            Database::"BET FN WS Document Header":
                if not WebshopDocumentHeader_LT.Get(WebshopChangeQueue_PT.Code) then begin
                    WebshopDocumentHeaderArch_LT.Get(WebshopChangeQueue_PT.Code);
                    WebshopDocumentHeader_LT.TransferFields(WebshopDocumentHeaderArch_LT);
                end;

            // Table ID 113
            Database::"Sales Invoice Line":
                begin
                    IsHandled := false;
                    OnBeforeFindSalesInvoiceLine(WebshopChangeQueue_PT, SalesInvoiceLine_LT, IsHandled);
                    If not IsHandled then begin
                        SalesInvoiceLine_LT.Reset();

                        Evaluate(Code_L, WebshopChangeQueue_PT.Code);
                        SalesInvoiceLine_LT.SetRange("Document No.", Code_L);
                        SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
                        SalesInvoiceLine_LT.FindLast();
                    end;
                end;
            Database::"BET FN Brand":
                begin
                    BETFNBrand.Get(WebshopChangeQueue_PT.Code);
                end;
            else
                OnAfterGetSourceDataForWebshopChangeQueue(WebshopChangeQueue_PT);
        end;

        // Request senden
        HTTPSetup_GT.Get(WebshopChangeQueue_PT."Webshop Channel Code");
        Successfull_L := false;

        case WebshopChangeQueue_PT.Request of
            // Artikel
            HTTPSetup_GT."Update Item Command":
                Successfull_L := Send_UpdateItem(Item_LT, WebshopChangeQueue_PT, Response_L);

            // Bestand
            HTTPSetup_GT."Update Stock Command":
                Successfull_L := Send_UpdateStock(ItemVariant_LT, WebshopChangeQueue_PT, Response_L);

            // Bestand/Verfügbarkeit Dokument
            HTTPSetup_GT."Update Stock Doc. Command":
                Successfull_L := Send_UpdateStockFromDocument(WebshopAvailability_LT, WebshopChangeQueue_PT, Response_L);

            // Preis
            HTTPSetup_GT."Update Price Command":
                Successfull_L := Send_UpdatePrice(WebshopDailySalesPrice_LT, WebshopChangeQueue_PT, Response_L);

            // Dyn. Attribute
            HTTPSetup_GT."Update Dyn.Attribute Command":
                Successfull_L := Send_UpdateDynamicAttribut(TempDynamicAttribute_LTT, WebshopChangeQueue_PT, Response_L);

            // Freitextattribute
            HTTPSetup_GT."Update Freetext Attr. Command":
                Successfull_L := Send_UpdateFreetextAttribut(TempFreeTextAttribute_LTT, WebshopChangeQueue_PT, Response_L);

            // Store Kategorien
            HTTPSetup_GT."Update Shop Category Command":
                Successfull_L := Send_UpdateWebshopCategory(TempWebshopCategory_LTT, WebshopChangeQueue_PT, Response_L);

            // Kontakt
            HTTPSetup_GT."Update Contact Command":
                Successfull_L := Send_UpdateContact(TempContact_LTT, WebshopChangeQueue_PT, Response_L);

            // Verkauf Storno
            HTTPSetup_GT."Update Sale Cancel Command":
                Successfull_L := Send_UpdateSaleCancel(SalesLine_LT, WebshopChangeQueue_PT, Response_L);

            // Verkauf Storno reaktivieren
            HTTPSetup_GT."Update Sale Cancel Res.Command":
                Successfull_L := Send_UpdateSaleCancelReset(SalesLine_LT, WebshopChangeQueue_PT, Response_L);

            // Verkaufsreklamation
            HTTPSetup_GT."Update Sale Return Command":
                Successfull_L := Send_UpdateSaleReturn(ReturnReceiptLine_LT, WebshopChangeQueue_PT, Response_L);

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
                Successfull_L := Send_UpdateCreditMemoPost(SalesCrMemoLine_LT, WebshopChangeQueue_PT, Response_L);

            // Geb. WA
            HTTPSetup_GT."Update Sale Shipped Command":
                Successfull_L := Send_UpdatePostedWhseShipment(PostedWhseShipmentHeader_LT, WebshopChangeQueue_PT, Response_L);

            // Verarbeiteter Beleg
            HTTPSetup_GT."Update Web Doc Process Command":
                Successfull_L := Send_UpdateWebDocProcessed(WebshopDocumentHeader_LT, WebshopChangeQueue_PT, Response_L);

            HTTPSetup_GT."Update Location Command":
                Successfull_L := Send_UpdateLocation(Location_LT, WebshopChangeQueue_PT, Response_L);

            // Geb. Rechnung
            HTTPSetup_GT."Update Sale Invoiced Command":
                Successfull_L := Send_UpdateSalesInvoiced(SalesInvoiceLine_LT, WebshopChangeQueue_PT, Response_L);

            // Marke
            HTTPSetup_GT."Update Brand Command":
                Successfull_L := Send_UpdateBrand(BETFNBrand, WebshopChangeQueue_PT, Response_L);


            // #todo event hier Anpassung bei weiteren Requests

            else
                OnAfterSendRequestType(HTTPSetup_GT, WebshopChangeQueue_PT, Successfull_L)
        end;

        if Successfull_L then
            if (HTTPSetup_GT."Successful Endpoint Response" <> '') and (Response_L <> HTTPSetup_GT."Successful Endpoint Response") then
                Successfull_L := false;

        WebshopChangeQueue_PT."No. of HTTP Requests" := WebshopChangeQueue_PT."No. of HTTP Requests" + 1;

        DateTime_L := CurrentDateTime();
        WebshopChangeQueue_PT."Last Send Date" := DT2Date(DateTime_L);
        WebshopChangeQueue_PT."Last Send Time" := DT2Time(DateTime_L);
        WebshopChangeQueue_PT."Latest Endpoint Response" := Response_L;
        WebshopChangeQueue_PT."Latest Request Successful" := Successfull_L;
        WebshopChangeQueue_PT.Processed := true;
        OnBeforeInsertWebshopChangeQueue(WebshopChangeQueue_PT);
        WebshopChangeQueue_PT.Modify();

        Commit();
    end;

    #endregion processing

    #region create requests

    procedure CreateQueue_UpdateItem(Item_PT: Record Item; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateItem(WebshopChangeQueue_LT, Item_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateStock(ItemLedgerEntry_PT: Record "Item Ledger Entry"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        Item_LT: Record Item;
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        WebshopChangeQueue_LT.Code := ItemLedgerEntry_PT."Item No.";
        WebshopChangeQueue_LT."Code 2" := ItemLedgerEntry_PT."Variant Code";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Stock Command";
        OnBeforeInsertCreateQueueUpdateStock(WebshopChangeQueue_LT, ItemLedgerEntry_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateStockFromInternalWhseMovement(WarehouseJournalLine: Record "Warehouse Journal Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        Item_LT: Record Item;
        HTTPSetup_LT: Record "BET FN HTTP Setup";
    begin
        Item_LT.Get(WarehouseJournalLine."Item No.");
        if not Item_LT."BET FN WS Item" then
            exit;

        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Stock Request" then
            HTTPSetup_LT.TestField("Update Stock Command")
        else
            exit;

        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Warehouse Journal Line";
        WebshopChangeQueue_LT.Code := WarehouseJournalLine."Item No.";
        WebshopChangeQueue_LT."Code 2" := WarehouseJournalLine."Variant Code";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Stock Command";
        OnBeforeInsertCreateQueueUpdateStockFromInternalWhseMovement(WebshopChangeQueue_LT, WarehouseJournalLine, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateSalesPrice(WebshopChannel_P: Code[20]; Item_PT: Record Item)
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateSalesPrice(WebshopChangeQueue_LT, Item_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateWebshopCategory(WebshopCategory_PT: Record "BET FN WS Category")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
    begin
        HTTPSetup_LT.Get(WebshopCategory_PT."Webshop Channel Code");
        if HTTPSetup_LT."Activate ShopCategory Request" then
            HTTPSetup_LT.TestField("Update Shop Category Command")
        else
            exit;

        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN WS Category";
        WebshopChangeQueue_LT.Code := WebshopCategory_PT.Code;
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopCategory_PT."Webshop Channel Code";
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Shop Category Command";
        OnBeforeInsertCreateQueueUpdateWebshopCategory(WebshopChangeQueue_LT, WebshopCategory_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateDynamicAttribute(WebshopChannel_P: Code[20]; DynamicAttribute_PT: Record "BET FN Dynamic Attribute")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateDynamicAttribute(WebshopChangeQueue_LT, DynamicAttribute_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateFreeTextAttribute(WebshopChannel_P: Code[20]; FreeTextAttribute_PT: Record "BET FN Free Text Attribute")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateFreeTextAttribute(WebshopChangeQueue_LT, FreeTextAttribute_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateLocation(WebshopChannel_P: Code[20]; Location_PT: Record Location)
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateLocation(WebshopChangeQueue_LT, Location_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateBrand(WebshopChannel_P: Code[20]; Brand_PT: Record "BET FN Brand")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateBrand(WebshopChangeQueue_LT, Brand_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateContact(WebshopChannel_P: Code[20]; Contact_PT: Record Contact)
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateContact(WebshopChangeQueue_LT, Contact_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateWebDocProcessed(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
    begin
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Web Doc Process Req." then
            HTTPSetup_LT.TestField("Update Web Doc Process Command")
        else
            exit;

        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"BET FN WS Document Header";
        WebshopChangeQueue_LT.Code := WebshopDocumentHeader_PT."No.";
        WebshopChangeQueue_LT."Code 2" := '';
        WebshopChangeQueue_LT."Code 3" := '';
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Web Doc Process Command";
        OnBeforeInsertCreateQueueUpdateWebDocProcessed(WebshopChangeQueue_LT, WebshopDocumentHeader_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;


    procedure CreateQueue_UpdateSalesLineCancel(SalesLine_PT: Record "Sales Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
    begin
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
        OnBeforeInsertCreateQueueUpdateSalesLineCancel(WebshopChangeQueue_LT, SalesLine_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateSalesLineResetCancel(SalesLine_PT: Record "Sales Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateSalesLineResetCancel(WebshopChangeQueue_LT, SalesLine_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateShip(PostedWhseShipmentLine_PT: Record "Posted Whse. Shipment Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateShip(WebshopChangeQueue_LT, PostedWhseShipmentLine_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateInvoice(SalesInvoiceLine_PT: Record "Sales Invoice Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateInvoice(WebshopChangeQueue_LT, SalesInvoiceLine_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateReturn(ReturnReceiptLine_PT: Record "Return Receipt Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
    begin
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
        OnBeforeInsertCreateQueueUpdateReturn(WebshopChangeQueue_LT, ReturnReceiptLine_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateCrMemo(SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; WebshopChannel_P: Code[20])
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateUpdateCrMemo(WebshopChangeQueue_LT, SalesCrMemoLine_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    procedure CreateQueue_UpdateVoucher(WebshopChannel_P: Code[20])
    // var
    //     WebshopChangeQueue_LT: Record "Webshop Change Queue";
    //     HTTPSetup_LT: Record "HTTP Setup";
    begin
        /*
        // todo
        // zweiten Parameter Voucher_PT wieder einbauen
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Voucher Request" then
          HTTPSetup_LT.TestField("Update Voucher Command")
        else
          exit;
        
        
        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::Voucher;
        WebshopChangeQueue_LT.Code := Voucher_PT."Voucher No.";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Voucher Command";
        WebshopChangeQueue_LT.Insert(true);
        */
    end;

    procedure CreateQueue_UpdateDiscountReason(WebshopChannel_P: Code[20])
    // var
    //     WebshopChangeQueue_LT: Record "Webshop Change Queue";
    //     HTTPSetup_LT: Record "HTTP Setup";
    begin
        /*
        // todo
        // zweiten Parameter DiscountReason_PT wieder einbauen
        HTTPSetup_LT.Get(WebshopChannel_P);
        if HTTPSetup_LT."Activate Disc.Reason Request" then
          HTTPSetup_LT.TestField("Update Discount Reason Command")
        else
          exit;        
        
        WebshopChangeQueue_LT.Init();
        WebshopChangeQueue_LT."Table ID" := Database::"Discount Reason";
        WebshopChangeQueue_LT.Code := DiscountReason_PT."Discount Code";
        WebshopChangeQueue_LT."Webshop Channel Code" := WebshopChannel_P;
        WebshopChangeQueue_LT.Request := HTTPSetup_LT."Update Discount Reason Command";
        WebshopChangeQueue_LT.Insert(true);
        */
    end;

    procedure CreateQueue_UpdateStockFromDocument(WebshopAvailability_PT: Record "BET FN WS Availability")
    var
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        Item_LT: Record Item;
        HTTPSetup_LT: Record "BET FN HTTP Setup";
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
        OnBeforeInsertCreateQueueUpdateStockFromDocument(WebshopChangeQueue_LT, WebshopAvailability_PT, HTTPSetup_LT);
        WebshopChangeQueue_LT.Insert(true);
    end;

    #endregion create requests

    #region send requests
    procedure Send_UpdateItem(Item_PT: Record Item; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Item Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Item Command");

        Parameter_L := Item_PT."No.";
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Item Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateStock(ItemVariant: Record "Item Variant"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
        Parameter2_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Stock Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Stock Command");

        Parameter_L := ItemVariant."Item No.";
        Parameter2_L := ItemVariant.Code;
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Stock Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, Parameter2_L, '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdatePrice(WebshopDailySalesPrice_PT: Record "BET FN WS Daily Sales Price"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Price Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Price Command");

        Parameter_L := WebshopDailySalesPrice_PT."Item No.";
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Price Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateDynamicAttribut(DynamicAttribute_PT: Record "BET FN Dynamic Attribute"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Dyn.Attribute Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Dyn.Attribute Command");

        Parameter_L := DynamicAttribute_PT.Code;
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Dyn.Attribute Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateFreetextAttribut(FreeTextAttribute_PT: Record "BET FN Free Text Attribute"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Freetext Attr.Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Freetext Attr. Command");

        Parameter_L := FreeTextAttribute_PT.Code;
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Freetext Attr. Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateWebshopCategory(WebshopCategory_PTT: Record "BET FN WS Category"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate ShopCategory Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Shop Category Command");

        Parameter_L := WebshopCategory_PTT.Code;
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Shop Category Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateContact(Contact_PTT: Record Contact; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Contact Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Contact Command");

        Parameter_L := Contact_PTT."No.";
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Contact Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateBrand(BETFNBrand: Record "BET FN Brand"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Brand Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Brand Command");

        Parameter_L := BETFNBrand.Code;
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Brand Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateLocation(Location_PTT: Record Location temporary; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Location Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Location Command");

        Parameter_L := Location_PTT.Code;
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Location Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateWebDocProcessed(WebshopDocumentHeader_PT: Record "BET FN WS Document Header"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Web Doc Process Req.") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Web Doc Process Command");

        Parameter_L := GetCorrectionSourceNo(WebshopDocumentHeader_PT.orderId);
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Web Doc Process Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateSaleCancel(SalesLine_PT: Record "Sales Line"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Sales Cancel Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Sale Cancel Command");

        Parameter_L := GetCorrectionSourceNo(SalesLine_PT."Document No.");
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Cancel Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateSaleCancelReset(SalesLine_PT: Record "Sales Line"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate SaleCancReset Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Sale Cancel Res.Command");

        Parameter_L := GetCorrectionSourceNo(SalesLine_PT."Document No.");
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Cancel Res.Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateSaleReturn(ReturnReceiptLine_PT: Record "Return Receipt Line"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Sale Return Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Sale Return Command");

        Parameter_L := GetCorrectionSourceNo(ReturnReceiptLine_PT."BET FN Returned Sales Order No");
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Return Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateVoucher(WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        // TODO
        // ersten Parameter Voucher_PT wieder einbauen
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Voucher Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Voucher Command");

        //Parameter_L := Voucher_PT."Voucher No.";
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Voucher Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;


    procedure Send_UpdateDiscountReason(WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Disc.Reason Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Discount Reason Command");

        // Parameter_L := DiscountReason_PT."Discount Code";
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Discount Reason Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateCreditMemoPost(SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Credit Memo Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update CreditMemo Post Command");

        Parameter_L := GetCorrectionSourceNo(SalesCrMemoLine_PT."BET FN Returned Sales Order No");
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update CreditMemo Post Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdatePostedWhseShipment(PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Sale Shipped Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Sale Shipped Command");

        Parameter_L := GetCorrectionSourceNo(PostedWhseShipmentHeader_LT."BET FN Source No");
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Shipped Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateSalesInvoiced(SalesInvoiceLine_PT: Record "Sales Invoice Line"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Sale Invoiced Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Sale Invoiced Command");

        Parameter_L := GetCorrectionSourceNo(SalesInvoiceLine_PT."Order No.");
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Sale Invoiced Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    procedure Send_UpdateStockFromDocument(WebshopAvailability_PT: Record "BET FN WS Availability"; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        HTTPRequestEventJournal_LT: Record "BET FN HTTP Request Entry";
        Parameter_L: Text[250];
    begin
        if (not HTTPSetup_GT."Send HTTP Requests") or (not HTTPSetup_GT."Activate Stock Doc. Request") then begin
            ShowNotificationRequestsDisabled();
            exit(false);
        end;

        HTTPSetup_GT.TestField("HTTP Request URL");
        HTTPSetup_GT.TestField("Update Stock Doc. Command");

        Parameter_L := WebshopAvailability_PT."Item No.";
        HTTPRequestCommand_GT.Get(HTTPSetup_GT."Update Stock Doc. Command");
        exit(Send_Update(HTTPRequestCommand_GT, Parameter_L, '', '', WSChangeQueue_PT, Response_P));
    end;

    #endregion send requests

    #region misc

    procedure CopyHTTPSetupToOtherChannel(SourceHTTPSetup_PT: Record "BET FN HTTP Setup")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        HTTPSetup_LT: Record "BET FN HTTP Setup";
        WebshopChannel_LP: Page "BET FN WS Channels";
        CancelledByUserErr: Label 'Canceled by User.';
        CopySetupQst: Label 'Do you want to copy the HTTP Setup for the marked Webshop Channels %1?.', Comment = '%1';
        CopyingFinishedMsg: Label 'Copying finished.';
    begin
        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter(Code, '<>%1', SourceHTTPSetup_PT."Webshop Channel Code");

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
            HTTPSetup_LT."Webshop Channel Code" := WebshopChannel_LT."Code";
            HTTPSetup_LT.Insert(true);
        until WebshopChannel_LT.Next() = 0;


        Message(CopyingFinishedMsg);
    end;

    procedure SetSkipSignAtChangeQueue(WebshopChangeQueue_PT: Record "BET FN WS Change Queue"; Skip_P: Boolean)
    begin
        WebshopChangeQueue_PT.Skip := Skip_P;
        WebshopChangeQueue_PT.Modify();
    end;

    #endregion misc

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

    procedure Send_Update(HTTPRequestCommand_PT: Record "BET FN HTTP Request Command"; Parameter_P: Text[250]; Parameter2_P: Text[250]; Parameter3_P: Text[250]; WSChangeQueue_PT: Record "BET FN WS Change Queue"; var Response_P: Text[10]): Boolean
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        Success_L: Boolean;
        HttpClient: HttpClient;
        HttpResponseMessage: HttpResponseMessage;
        InStream: InStream;
        InStream_L: InStream;
        Format1Lbl: Label '%1:%2', Locked = true;
        Format2Lbl: Label 'Basic %1', Locked = true;
        OutStream: OutStream;
        Response_L: Text;
        URL_L: Text[250];
        IsHandled_L: Boolean;
    begin
        IsHandled_L := false;
        OnBeforeSendUpdate(HTTPRequestCommand_PT, Parameter_P, Parameter2_P, Parameter3_P, WSChangeQueue_PT, Response_P, IsHandled_L);
        if IsHandled_L then
            exit;

        Clear(Response_P);

        // Damit bekannt ist, welche Request überhaupt gesendet werden sollten
        CommitBeforeSending();

        URL_L := HTTPSetup_GT."HTTP Request URL" + StrSubstNo(HTTPRequestCommand_PT."Request Command", Parameter_P, Parameter2_P, Parameter3_P);

        if HTTPSetup_GT."Basic Auth" then
            if (HTTPSetup_GT."HTTP Request User" <> '') and (HTTPSetup_GT."HTTP Request Password" <> '') then begin
                TempBlob.CreateInStream(InStream);
                TempBlob.CreateOutStream(OutStream);
                OutStream.WriteText(StrSubstNo(Format1Lbl, HTTPSetup_GT."HTTP Request User", HTTPSetup_GT."HTTP Request Password"));
                HttpClient.DefaultRequestHeaders().Add('Authorization', StrSubstNo(Format2Lbl, Base64Convert.ToBase64(InStream)));
            end;

#if ONPREM
        if HTTPSetup_GT."Default Windows Auth" then
            HttpClient.UseDefaultNetworkWindowsAuthentication();
#endif

        if HTTPSetup_GT.Timeout > 0 then
            HttpClient.Timeout(HTTPSetup_GT.Timeout);

        if not HttpClient.Get(URL_L, HttpResponseMessage) then
            Success_L := false;

        if HttpResponseMessage.IsSuccessStatusCode() then begin
            HttpResponseMessage.Content().ReadAs(InStream_L);
            InStream_L.Read(Response_L);
            Response_P := CopyStr(Response_L, 1, 10);
            Success_L := true
        end else
            Success_L := false;

        EventJournalMgt_GC.CreateHTTPRequestEntry(WSChangeQueue_PT, URL_L, Response_P, HttpResponseMessage);

        // Evtl. später auftretende Fehler dürfen das gesendet nicht zurücksetzen
        CommitBeforeSending();

        OnAfterSendUpdate(HTTPRequestCommand_PT, Parameter_P, Parameter2_P, Parameter3_P, WSChangeQueue_PT, Response_P);

        if Success_L then
            exit(true)
        else
            exit(false);
    end;

    local procedure CommitBeforeSending()
    begin
        if HTTPSetup_GT."COMMIT Before Sending" then
            Commit();  // Damit bekannt ist, welche Request überhaupt gesendet werden sollten
    end;

    local procedure ShowNotificationRequestsDisabled()
    var
        MyNotification: Notification;
        RequDisabledMsg: Label 'HTTP Requests are not enabled. Please check the HTTP Setup for this webshop channel.';
    begin
        MyNotification.Message := RequDisabledMsg;
        MyNotification.Scope := NotificationScope::LocalScope;
        MyNotification.Send();
        NotificationSend_G := true;
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterRun()
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterGetSourceDataForWebshopChangeQueue(WebshopChangeQueue: Record "BET FN WS Change Queue")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterSendRequestType(HTTPSetup: Record "BET FN HTTP Setup"; WebshopChangeQueue: Record "BET FN WS Change Queue"; var Successfull: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertWebshopChangeQueue(var WebshopChangeQueue: Record "BET FN WS Change Queue")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateItem(var WebshopChangeQueue: Record "BET FN WS Change Queue"; Item: Record Item; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateStock(var WebshopChangeQueue: Record "BET FN WS Change Queue"; ItemLedgerEntry: Record "Item Ledger Entry"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateStockFromInternalWhseMovement(var WebshopChangeQueue: Record "BET FN WS Change Queue"; WarehouseJournalLine: Record "Warehouse Journal Line"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateSalesPrice(var WebshopChangeQueue: Record "BET FN WS Change Queue"; Item: Record "Item"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateWebshopCategory(var WebshopChangeQueue: Record "BET FN WS Change Queue"; WebshopCategory: Record "BET FN WS Category"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateDynamicAttribute(var WebshopChangeQueue: Record "BET FN WS Change Queue"; DynamicAttribute: Record "BET FN Dynamic Attribute"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)] //
    local procedure OnBeforeInsertCreateQueueUpdateFreeTextAttribute(var WebshopChangeQueue: Record "BET FN WS Change Queue"; FreeTextAttribute: Record "BET FN Free Text Attribute"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateLocation(var WebshopChangeQueue: Record "BET FN WS Change Queue"; Location: Record Location; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateBrand(var WebshopChangeQueue: Record "BET FN WS Change Queue"; Brand: Record "BET FN Brand"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateContact(var WebshopChangeQueue: Record "BET FN WS Change Queue"; Contact: Record Contact; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateWebDocProcessed(var WebshopChangeQueue: Record "BET FN WS Change Queue"; WebshopDocumentHeader: Record "BET FN WS Document Header"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateSalesLineCancel(var WebshopChangeQueue: Record "BET FN WS Change Queue"; SalesLine: Record "Sales Line"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateSalesLineResetCancel(var WebshopChangeQueue: Record "BET FN WS Change Queue"; SalesLine: Record "Sales Line"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateShip(var WebshopChangeQueue: Record "BET FN WS Change Queue"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateInvoice(var WebshopChangeQueue: Record "BET FN WS Change Queue"; SalesInvoiceLine: Record "Sales Invoice Line"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateReturn(var WebshopChangeQueue: Record "BET FN WS Change Queue"; ReturnReceiptLine: Record "Return Receipt Line"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateUpdateCrMemo(var WebshopChangeQueue: Record "BET FN WS Change Queue"; SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertCreateQueueUpdateStockFromDocument(var WebshopChangeQueue: Record "BET FN WS Change Queue"; WebshopAvailability_PT: Record "BET FN WS Availability"; HTTPSetup: Record "BET FN HTTP Setup")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeSendUpdate(HTTPRequestCommand_PT: Record "BET FN HTTP Request Command"; Parameter: Text[250]; Parameter2: Text[250]; Parameter3: Text[250]; WSChangeQueue: Record "BET FN WS Change Queue"; var Response: Text[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterSendUpdate(HTTPRequestCommand_PT: Record "BET FN HTTP Request Command"; Parameter: Text[250]; Parameter2: Text[250]; Parameter3: Text[250]; WSChangeQueue: Record "BET FN WS Change Queue"; var Response: Text[10])
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindItemLedgerEntry(WSChangeQueue: Record "BET FN WS Change Queue"; var ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindSalesHeader(WSChangeQueue: Record "BET FN WS Change Queue"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindSalesLine(WSChangeQueue: Record "BET FN WS Change Queue"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeReturnReceiptLine(WSChangeQueue: Record "BET FN WS Change Queue"; var ReturnReceiptLine: Record "Return Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindSalesCrMemoLine(WSChangeQueue: Record "BET FN WS Change Queue"; var SalesCrMemoLine: Record "Sales Cr.Memo Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindWebshopDailySalesPrice(WSChangeQueue: Record "BET FN WS Change Queue"; var WebshopDailySalesPrice: Record "BET FN WS Daily Sales Price")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindDailySalesPrice2(WSChangeQueue: Record "BET FN WS Change Queue"; var WebshopDailySalesPrice: Record "BET FN WS Daily Sales Price"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindWSAvailability(WSChangeQueue: Record "BET FN WS Change Queue"; var WebshopAvailability: Record "BET FN WS Availability"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeFindSalesInvoiceLine(WSChangeQueue: Record "BET FN WS Change Queue"; var SalesInvoiceLine: Record "Sales Invoice Line"; var IsHandled: Boolean)
    begin
    end;

}

