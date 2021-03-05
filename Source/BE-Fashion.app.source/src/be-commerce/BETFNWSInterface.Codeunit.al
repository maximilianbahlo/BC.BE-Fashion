/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407542 "BET FN WS Interface"
{
    // [be-commerce]
    // BEDAV BC CW 11.05.15 WebshopChannel ducrchweg auf Code20

    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        ExportNotAllowedErr: Label 'Export not Allowed.';

    [Scope('OnPrem')]
    procedure ItemExport(WebshopChannel_P: Code[20]; ItemNo_P: Code[20]; Incremental_P: Boolean; var ItemExport_PX: XMLport "BET FN Item Export")
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Artikelexport - Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);

        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Webshop Item", "Sent to Webshop", "Changed for Webshop at");
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if ItemNo_P <> '' then
            WebshopItemSelection_LT.SetRange("Source Code 1", ItemNo_P)
        else
            if Incremental_P then
                WebshopItemSelection_LT.SetRange("Sent to Webshop", false);
        ItemExport_PX.SetCalledFromWebservice(true);
        ItemExport_PX.SetWebshopChannel(WebshopChannel_P);
        ItemExport_PX.SetTableView(WebshopItemSelection_LT);
    end;

    [Scope('OnPrem')]
    procedure ItemListExport(WebshopChannel_P: Code[20]; ChangedSince_P: DateTime; var ItemListExport_PX: XMLport "BET FN Item List Export")
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Artikellistenexport - Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);

        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Webshop Item", "Sent to Webshop", "Changed for Webshop at");
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        WebshopItemSelection_LT.SetFilter("Changed for Webshop at", '>=%1', ChangedSince_P);
        ItemListExport_PX.SetWebshopChannel(WebshopChannel_P);  // BEDAV [be-commerce] CW 08.01.15
        ItemListExport_PX.SetTableView(WebshopItemSelection_LT);
    end;

    [Scope('OnPrem')]
    procedure InventoryExport(WebshopChannel_P: Code[20]; ChangedSince_P: DateTime; ItemNo_P: Code[20]; Incremental_P: Boolean; var InventoryExport_PX: XMLport "BET FN Inventory Export")
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Bestandsexport - Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Webshop Item", "Inventory Sent to Webshop", "Last Stock Change at");
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if ChangedSince_P <> 0DT then begin
            WebshopItemSelection_LT.SetFilter("Last Stock Change at", '>=%1', ChangedSince_P);
        end else begin
            if ItemNo_P <> '' then begin
                WebshopItemSelection_LT.SetRange(WebshopItemSelection_LT."Source Code 1", ItemNo_P);
            end else begin
                if Incremental_P then begin
                    WebshopItemSelection_LT.SetRange("Inventory Sent to Webshop", false);
                end;
            end;
        end;

        InventoryExport_PX.SetCalledFromWebservice(true);
        InventoryExport_PX.SetWebshopChannel(WebshopChannel_P);

        // Verfügb. vom Container, wenn Incremental und Artikelnr. leer ist, sonst wird immer akt. gerechnet!
        InventoryExport_PX.SetAvailabilityFromContainer((not Incremental_P) and (ItemNo_P = ''));

        InventoryExport_PX.SetTableView(WebshopItemSelection_LT);
    end;

    [Scope('OnPrem')]
    procedure BranchInventoryExport(WebshopChannel_P: Code[20]; ItemNo_P: Code[20]; var BranchInventoryExport_PX: XMLport "BET FN Branch Inventory Export")
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // FilialBestandsexport - Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Webshop Item", "Inventory Sent to Webshop", "Last Stock Change at");
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if ItemNo_P <> '' then
            WebshopItemSelection_LT.SetRange(WebshopItemSelection_LT."Source Code 1", ItemNo_P);
        BranchInventoryExport_PX.SetWebshopChannel(WebshopChannel_P);

        // Verfügb. vom Container, Artikelnr. leer ist, sonst wird immer akt. gerechnet!
        BranchInventoryExport_PX.SetAvailabilityFromContainer(ItemNo_P = '');

        BranchInventoryExport_PX.SetTableView(WebshopItemSelection_LT);
    end;

    [Scope('OnPrem')]
    procedure PriceExport(WebshopChannel_P: Code[20]; ChangedSince_P: DateTime; ItemNo_P: Code[20]; Incremental_P: Boolean; var PriceExport_PX: XMLport "BET FN Price Export")
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Preisexport - Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Webshop Item", "Sales Prices Sent to Webshop", "Last Sales Price Change at");
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if ChangedSince_P <> 0DT then begin
            WebshopItemSelection_LT.SetFilter("Last Sales Price Change at", '>=%1', ChangedSince_P);
        end else begin
            if ItemNo_P <> '' then begin
                WebshopItemSelection_LT.SetRange(WebshopItemSelection_LT."Source Code 1", ItemNo_P);
            end else begin
                if Incremental_P then begin
                    WebshopItemSelection_LT.SetRange("Sales Prices Sent to Webshop", false);
                end;
            end;
        end;

        PriceExport_PX.SetCalledFromWebservice(true);
        PriceExport_PX.SetWebshopChannel(WebshopChannel_P);
        PriceExport_PX.SetTableView(WebshopItemSelection_LT);
    end;

    [Scope('OnPrem')]
    procedure CategoryExport(WebshopChannel_P: Code[20]; CategoryCode_P: Code[10]; var CategoryExport_PX: XMLport "BET FN Category Export")
    var
        WebshopCategory_LT: Record "BET FN WS Category";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Kategorieexport - Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);

        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        WebshopCategory_LT.Reset();
        WebshopCategory_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
        if CategoryCode_P <> '' then
            WebshopCategory_LT.SetRange(Code, CategoryCode_P);
        CategoryExport_PX.SetWebshopChannel(WebshopChannel_P);
        CategoryExport_PX.SetTableView(WebshopCategory_LT);
    end;

    [Scope('OnPrem')]
    procedure DynamicAttributeExport(WebshopChannel_P: Code[20]; AttributeCode_P: Code[10]; var DynamicAttributeExport_PX: XMLport "BET FN Dynamic Attribute Expt")
    var
        DynamicAttribute_LT: Record "BET FN Dynamic Attribute";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Attributexport - Export erfolgt automatisch beim Verlassen der Funktion
        // WebshopChannel_P ist für die den Shop zugeordneten Sprachen notwendig
        WebshopChannel_LT.Get(WebshopChannel_P);

        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        if AttributeCode_P <> '' then
            DynamicAttribute_LT.SetRange(Code, AttributeCode_P);
        DynamicAttributeExport_PX.SetWebshopChannel(WebshopChannel_P);
        DynamicAttributeExport_PX.SetTableView(DynamicAttribute_LT);
    end;

    [Scope('OnPrem')]
    procedure FreeTextAttributeExport(WebshopChannel_P: Code[20]; FreeTextAttributeCode_P: Code[10]; var FreeTextAttributeExport_PX: XMLport "BET FN Free Text Attr Expt")
    var
        FreeTextAttribute_LT: Record "BET FN Free Text Attribute";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Freitextattributexport - Export erfolgt automatisch beim Verlassen der Funktion
        // WebshopChannel_P ist für die den Shop zugeordneten Sprachen notwendig
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        if FreeTextAttributeCode_P <> '' then
            FreeTextAttribute_LT.SetRange(Code, FreeTextAttributeCode_P);
        FreeTextAttributeExport_PX.SetWebshopChannel(WebshopChannel_P);
        FreeTextAttributeExport_PX.SetTableView(FreeTextAttribute_LT);
    end;

    [Scope('OnPrem')]
    procedure VendorExport(WebshopChannel_P: Code[20]; VendorNo_P: Code[20]; ExportVendor_PX: XMLport "BET FN Vendor Export")
    var
        Vendor_LT: Record Vendor;
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Lieferantenexport - Export erfolgt automatisch beim Verlassen der Funktion
        // WebshopChannel_P ist nur wichtig um zu wissen, wer die Schnittstelle aufgerufen hat, keine Auswirkung auf die Stammdaten
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        if VendorNo_P <> '' then
            Vendor_LT.SetRange("No.", VendorNo_P);
        ExportVendor_PX.SetWebshopChannel(WebshopChannel_P);
        ExportVendor_PX.SetTableView(Vendor_LT);
    end;

    [Scope('OnPrem')]
    procedure BrandExport(WebshopChannel_P: Code[20]; BrandCode_P: Code[20]; var BrandExport_PX: XMLport "BET FN Brand Export")
    var
        Brand_LT: Record "BET FN Brand";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Markenexport - Export erfolgt automatisch beim Verlassen der Funktion
        // WebshopChannel_P ist nur wichtig um zu wissen, wer die Schnittstelle aufgerufen hat, keine Auswirkung auf die Stammdaten
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        if BrandCode_P <> '' then
            Brand_LT.SetRange(Code, BrandCode_P);
        BrandExport_PX.SetWebshopChannel(WebshopChannel_P);
        BrandExport_PX.SetTableView(Brand_LT);
    end;

    [Scope('OnPrem')]
    procedure VoucherExport(WebshopChannel_P: Code[20]; VoucherNo_P: Code[20])
    // var
    //     WebshopChannel_LT: Record "Webshop Channel";
    begin
        /*
        VoucherExport_PX --> diese Variable wieder rein nehmen, wenn Schnittstelle benötigt wird
        // Gutscheinexportexport - Export erfolgt automatisch beim Verlassen der Funktion
        // WebshopChannel_P ist nur wichtig um zu wissen, wer die Schnittstelle aufgerufen hat, keine Auswirkung auf die Stammdaten
        WebshopChannel_LT.Get(WebshopChannel_P);
        IF VoucherNo_P <> '' then begin
          Voucher_LT.SetRange(Voucher_LT."Voucher No.",VoucherNo_P);
        end;
        VoucherExport_PX.SetWebshopChannel(WebshopChannel_P);
        VoucherExport_PX.SETTABLEVIEW(Voucher_LT);
        */

    end;

    [Scope('OnPrem')]
    procedure ContactExport(WebshopChannel_P: Code[20]; ContactNo_P: Code[20]; Incremental_P: Boolean; var ContactExport_PX: XMLport "BET FN Contact Export")
    var
        Contact_LT: Record Contact;
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Kontaktexport - Export erfolgt automatisch beim Verlassen der Funktion
        // WebshopChannel_P ist nur wichtig um zu wissen, wer die Schnittstelle aufgerufen hat, keine Auswirkung auf die Stammdaten
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        Contact_LT.Reset();
        if ContactNo_P <> '' then begin
            Contact_LT.SetRange("No.", ContactNo_P);
        end else begin
            if Incremental_P then begin
                // todo Contact_LT.SETRANGE("Sent to Webshop",FALSE);
            end;
        end;
        ContactExport_PX.SetWebshopChannel(WebshopChannel_P);
        ContactExport_PX.SetTableView(Contact_LT);
    end;

    [Scope('OnPrem')]
    procedure OrderHistoryExport(WebshopChannel_P: Code[20]; ChangedSince_P: DateTime; OrderNo_P: Code[20]; var OrderHistoryExport_PX: XMLport "BET FN Order History Export")
    var
        WebshopOrderHistoryHeader_LT: Record "BET FN WS Order History Header";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Export Auftragshistorie
        // Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        WebshopOrderHistoryHeader_LT.Reset();
        WebshopOrderHistoryHeader_LT.SetCurrentKey("Webshop Channel Code", "Webshop Order No.", "Created at");
        WebshopOrderHistoryHeader_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
        if OrderNo_P <> '' then
            WebshopOrderHistoryHeader_LT.SetRange("Webshop Order No.", OrderNo_P);

        if ChangedSince_P <> 0DT then
            WebshopOrderHistoryHeader_LT.SetFilter("Created at", '>%1', ChangedSince_P);

        OrderHistoryExport_PX.SetWebshopChannel(WebshopChannel_P);
        OrderHistoryExport_PX.SetTableView(WebshopOrderHistoryHeader_LT);
    end;

    [Scope('OnPrem')]
    procedure DocumentStatusExport(WebshopChannel_P: Code[20]; OrderType: Integer; OrderNo_P: Code[20]; var Errortext_P: Text[80]): Boolean
    var
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
        WebshopDocumentHeaderArch_LT: Record "BET FN WS Document Header Arch";
        WebshopEventJournal_LT: Record "BET FN WS Event Journal";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        DocumentNotFoundErr: Label 'Document not found.';
    begin
        // Export Status ob Auftrag / Reklamation erfolgreich importiert wurde oder nicht. Rückgabewert True oder False, und als Var Parameter ein Fehlertext!
        // 1 : Auftrag
        // 2 : Reklamation
        // 3 : Reservierung
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        Clear(WebshopEventJournal_LT);
        WebshopMgt_LC.CreateWebshopEventJournalEntry(WebshopEventJournal_LT, false, 1, Database::"BET FN WS Document Header", WebshopChannel_P);

        // Container prüfen
        WebshopDocumentHeader_LT.Reset();
        WebshopDocumentHeader_LT.SetRange("Order Type", OrderType);
        WebshopDocumentHeader_LT.SetRange(orderId, OrderNo_P);
        WebshopDocumentHeader_LT.SetRange(webshopChannel, WebshopChannel_P);
        if WebshopDocumentHeader_LT.FindFirst() then begin
            Errortext_P := WebshopDocumentHeader_LT."Error Text";
            WebshopEventJournal_LT.Filter := WebshopDocumentHeader_LT.GetFilters();
            WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
            exit(WebshopDocumentHeader_LT."Document created");
        end;

        // Container Archive prüfen
        WebshopDocumentHeaderArch_LT.Reset();
        WebshopDocumentHeaderArch_LT.SetRange("Order Type", OrderType);
        WebshopDocumentHeaderArch_LT.SetRange(orderId, OrderNo_P);
        WebshopDocumentHeaderArch_LT.SetRange(webshopChannel, WebshopChannel_P);
        if WebshopDocumentHeaderArch_LT.FindLast() then begin
            Errortext_P := WebshopDocumentHeaderArch_LT."Error Text";
            WebshopEventJournal_LT.Filter := WebshopDocumentHeader_LT.GetFilters();
            WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
            exit(WebshopDocumentHeaderArch_LT."Document created");
        end;

        Errortext_P := DocumentNotFoundErr;
        WebshopEventJournal_LT.Filter := WebshopDocumentHeader_LT.GetFilters();
        WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
        exit(false);
    end;

    [Scope('OnPrem')]
    procedure ContactStatusExport(WebshopChannel_P: Code[20]; ContactNo_P: Code[20]; EMail_P: Text[50]; var Errortext_P: Text[80]): Code[20]
    var
        WebshopContact_LT: Record "BET FN WS Contact";
        Contact_LT: Record Contact;
        WebshopEventJournal_LT: Record "BET FN WS Event Journal";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopChannelEmptyErr: Label 'Webshop Channel empty.';
        ContactNoAndEmailEmptyErr: Label 'Contact No. and eMail empty.';
        ChangeNotProcessedErr: Label 'Current Change not processed.';
        NoInfoFoundErr: Label 'No Info found.';
        EmailNotUniqueErr: Label 'eMail not unique.';
    begin
        // Export Status ob Kontakt angelegt/modifiziert wurde
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        Clear(WebshopEventJournal_LT);
        WebshopMgt_LC.CreateWebshopEventJournalEntry(WebshopEventJournal_LT, false, 1, Database::"BET FN WS Contact", WebshopChannel_P);

        if WebshopChannel_P = '' then begin
            Errortext_P := WebshopChannelEmptyErr;
            WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
            WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
            exit('');
        end;
        if (ContactNo_P = '') and (EMail_P = '') then begin
            Errortext_P := ContactNoAndEmailEmptyErr;
            WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
            WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
            exit('');
        end;

        Clear(WebshopContact_LT);
        WebshopContact_LT.SetCurrentKey("Import Date", "Import Time", contactNo, contactEmail, "Contact Created", "Has Error", Skip);
        WebshopContact_LT.SetRange(Skip, false);
        WebshopContact_LT.SetRange("Contact Created", false);
        if (ContactNo_P <> '') then
            WebshopContact_LT.SetRange(contactNo, ContactNo_P);
        if EMail_P <> '' then
            WebshopContact_LT.SetRange(contactEmail, EMail_P);

        if WebshopContact_LT.FindLast() then begin
            if WebshopContact_LT."Has Error" then begin
                Errortext_P := WebshopContact_LT."Error Text";
                WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
                WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
                exit('');
            end else begin
                Errortext_P := ChangeNotProcessedErr;
                WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
                WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');

                exit('');
            end;
        end else begin
            // es gibt keinen nicht verarbeiteten Eintrag --> Kontaktnummer vom letzten verarbeiteten
            WebshopContact_LT.SetRange("Contact Created", true);
            if WebshopContact_LT.FindLast() and Contact_LT.Get(WebshopContact_LT."Contact No.") then begin
                Errortext_P := '';
                WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
                WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');

                exit(Contact_LT."No.");
            end;
        end;

        // in den echten Daten Suchen? oder wenn später archiviert wird, im Archiv suchen // TODO

        if Contact_LT.Get(ContactNo_P) then begin
            Errortext_P := '';
            WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
            WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
            exit(Contact_LT."No.");
        end;

        Clear(Contact_LT);
        Contact_LT.SetCurrentKey("Search E-Mail");
        Contact_LT.SetRange("Search E-Mail", UpperCase(EMail_P));
        if Contact_LT.FindFirst() then begin
            if Contact_LT.Next() = 0 then begin
                Errortext_P := '';
                WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
                WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');

                exit(Contact_LT."No.");
            end else begin
                Errortext_P := EmailNotUniqueErr;
                WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
                WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');

                exit('');
            end;
        end;

        Errortext_P := NoInfoFoundErr;
        WebshopEventJournal_LT.Filter := WebshopContact_LT.GetFilters();
        WebshopMgt_LC.FinishWebshopEventJournalEntry(WebshopEventJournal_LT, false, '');
        exit('');
    end;

    [Scope('OnPrem')]
    procedure LocationExport(WebshopChannel_P: Code[20]; var LocationBranchExport_PX: XMLport "BET FN Location Branch Export")
    var
        Location_LT: Record Location;
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        LocationFilter_L: Text[1024];
    begin
        // Export Lagerorte / Filialen, die für den Channel relevant sind
        // Export erfolgt automatisch beim Verlassen der Funktion
        WebshopChannel_LT.Get(WebshopChannel_P);
        //BEDAV bg SF 23.04.15...
        Clear(WebshopMgt_LC);
        if not WebshopMgt_LC.CheckWebshopChannelExport(WebshopChannel_P) then
            Error(ExportNotAllowedErr);
        //...BEDAV bg SF 23.04.15

        LocationFilter_L := WebshopMgt_LC.GetLocationFilterByWebshopChannel(WebshopChannel_P, true, true);
        LocationBranchExport_PX.SetWebshopChannel(WebshopChannel_P);
        if LocationFilter_L <> '' then
            Location_LT.SetFilter(Code, LocationFilter_L)
        else
            Location_LT.SetRange(Code, '');  // Wenn kein Filter für den Kanal gefunden, sollen nicht alle Lagerorte exportiert werden
        LocationBranchExport_PX.SetTableView(Location_LT);
    end;

    [Scope('OnPrem')]
    procedure OrderImport(WebshopChannel_P: Code[20]; WebshopOrderImport_PX: XMLport "BET FN WS Order Import")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        // Auftragsimport
        WebshopChannel_LT.Get(WebshopChannel_P);
        WebshopOrderImport_PX.SetWebshopChannel(WebshopChannel_P);
        WebshopOrderImport_PX.Import();
    end;

    [Scope('OnPrem')]
    procedure ReturnImport(WebshopChannel_P: Code[20]; WebshopReturnImport_PX: XMLport "BET FN WS Return Import")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        // Retourenimport
        WebshopChannel_LT.Get(WebshopChannel_P);
        WebshopReturnImport_PX.SetWebshopChannel(WebshopChannel_P);
        WebshopReturnImport_PX.Import();
    end;

    [Scope('OnPrem')]
    procedure CreateOrUpdateSingleContact(WebshopChannel_P: Code[20]; WebshopContactImport_PX: XMLport "BET FN WS Contact Import"): Text[80]
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        // Kontaktimport
        WebshopChannel_LT.Get(WebshopChannel_P);
        WebshopContactImport_PX.SetWebshopChannel(WebshopChannel_P);
        WebshopContactImport_PX.Import();
    end;

    [Scope('OnPrem')]
    procedure ReservationImport(WebshopChannel_P: Code[20]; WebshopReservationImport_PX: XMLport "BET FN WS Reservatio Import")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        // Filialreservierungsimport
        WebshopChannel_LT.Get(WebshopChannel_P);
        WebshopReservationImport_PX.SetWebshopChannel(WebshopChannel_P);
        WebshopReservationImport_PX.Import();
    end;
}

