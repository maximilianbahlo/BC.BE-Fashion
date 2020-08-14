codeunit 5138669 "Release Sales Document Fcts."
{
    // beterna SKe 21.05.2019 - erstellt.
    // beterna CLI 30.07.19 Code-Isolierung: Funktionsaufruf in Fklt. "UpdateWhseShipment_FN" angepasst


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GeneralFNChecks(SalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 21.05.2019
        // Allgemeine FN Prüfungen
        // Auftragsart (variabel)
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Use Order Type (Variable) Sal." then
                SalesHeader_PT.TestField("Order Type (variable)");
        end;

        // Lagerortpflicht - es gibt keine generelle Lagerortpflicht in FN mehr
        // InventorySetup_LT.GET;
        // InventorySetup_LT.TESTFIELD("Location Mandatory",TRUE);
    end;

    [Scope('OnPrem')]
    procedure CheckExistsNotExplodeCombiItems_FN(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        BOMComponent_LT: Record "BOM Component";
        NoExplodingCombinationExistingErr: Label 'Not exploded combination tem %1 existing in sales order line %2.', Comment = '%1 %2';
    begin
        // Fashion BEDAV USC 27.07.15
        // Prüfung auf nicht aufgelöste Kombiartikel
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if SalesLine_LT.FindSet() then
            repeat
                BOMComponent_LT.Reset();
                BOMComponent_LT.SetRange("Parent Item No.", SalesLine_LT."No.");
                BOMComponent_LT.SetRange("Parent Variant Code", SalesLine_LT."Variant Code");
                if not BOMComponent_LT.IsEmpty() then
                    Error(NoExplodingCombinationExistingErr, SalesLine_LT."No.", SalesLine_LT."Line No.");
            until SalesLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckPriceExists_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        FashionSetup_LT: Record "Fashion Setup";
        NoXForDocumentNoErr: Label 'No %5 for Document No. %1 Line No. %2 (Item No. %3, Variant %4).', Comment = '%1 %2 %3 %4 %5';
    begin
        // beterna SKe 21.05.2019 - aus COD414
        // Prüfen ob alle Verkaufszeilen einen Verkaufspreis enthalten
        if SalesHeader_PT."Created from Commission" then
            exit;

        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Sales Doc. Unit Price" then
            exit;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No."); // CRONUS Key
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
        SalesLine_LT.SetFilter("No.", '<>%1', '');
        SalesLine_LT.SetFilter(Quantity, '<>%1', 0);
        SalesLine_LT.SetFilter("Unit Price", '=%1', 0);
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.FindFirst();
            Error(NoXForDocumentNoErr, SalesLine_LT."Document No.",
                            SalesLine_LT."Line No.",
                            SalesLine_LT."No.",
                            SalesLine_LT."Variant Code",
                            SalesLine_LT.FieldCaption("Unit Price"));
        end;
    end;

    [Scope('OnPrem')]
    procedure SendEdiOUTDocuments_FN(SalesHeader_LT: Record "Sales Header")
    var
        EDIExportHandler_LT: Record "EDI Export Handler";
        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
    begin
        // BEDAV BL 18.03.2016
        // EDI Exportposten erstellen (OUT PRICAT, OUT ORDRSP)
        // OUT PRICAT
        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header",
                                                    SalesHeader_LT."Document Type".AsInteger(),
                                                    SalesHeader_LT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    0);

        // OUT ORDRSP
        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header",
                                                    SalesHeader_LT."Document Type".AsInteger(),
                                                    SalesHeader_LT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    1);
    end;

    [Scope('OnPrem')]
    procedure UpdateWhseShipment_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna SKe 21.05.2019 - aus COD414
        // WA-Zeilen aktualisieren
        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order then
            exit;

        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Source No.", "Source Line No.", "Source Subtype", "Source Type");
        WhseShpmtLine_LT.SetRange("Source Type", Database::"Sales Line");
        WhseShpmtLine_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        WhseShpmtLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
        if WhseShpmtLine_LT.FindSet(true, false) then
            repeat
                SalesLine_LT.Get(WhseShpmtLine_LT."Source Subtype", WhseShpmtLine_LT."Source No.", WhseShpmtLine_LT."Source Line No.");
                // beterna CLI 30.07.19...
                // WhseShpmtLine_LT.FillWhseShpmtLineFields_FN(WhseShpmtLine_LT,SalesLine_LT);
                WhseShptLineFunctions_LC.FillWhseShpmtLineFields_FN(WhseShpmtLine_LT, SalesLine_LT);
                // ...beterna CLI 30.07.19
                WhseShpmtLine_LT.Modify();
            until WhseShpmtLine_LT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure SetStatusOnSalesLinesOnRelease(SalesHeader_PT: Record "Sales Header"; var LinesWereModified_P: Boolean)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 21.05.2019
        // Status auf Sales Lines setzen (Release)
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.ModifyAll(Status, SalesHeader_PT.Status);
        LinesWereModified_P := true;  // BEDAV DAN 18.10.16
    end;

    [Scope('OnPrem')]
    procedure SetStatusOnSalesLinesOnReopen(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 21.05.2019
        // Status auf Sales Lines setzen (Reopen)
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.ModifyAll(Status, SalesHeader_PT.Status);
    end;

    [Scope('OnPrem')]
    procedure SendICSalesOrder(var SalesHeader_PT: Record "Sales Header")
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 20.06.2019
        // IC: Verkaufsauftrag per IC senden bei Freigabe
        ICPostingMgt_LC.SendICSalesOrder(SalesHeader_PT, false);
        CheckItemChargeForIC(SalesHeader_PT, true); // BEDAV THK 17.02.17
    end;

    [Scope('OnPrem')]
    procedure CheckItemChargeForIC(SalesHeader_PT: Record "Sales Header"; Release_P: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // BEDAV THK 17.02.17
        // IC Artikel Zu-/Abschl.-Zuweisung
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) then
            exit;

        if SalesHeader_PT."Sell-to IC Partner Code" = '' then
            exit;

        Clear(ICPostingMgt_LC);
        if Release_P then
            ICPostingMgt_LC.CreateICInboxOutboxItemChargeAss(1, SalesHeader_PT."Document Type".AsInteger(), SalesHeader_PT."No.", 0)
        else
            ICPostingMgt_LC.DeleteICItemChargeAssignment(1, SalesHeader_PT."Document Type".AsInteger(), SalesHeader_PT."No.", 0);
    end;

    [Scope('OnPrem')]
    procedure SetICSourceCompanyInSalesDoc(var SalesHeader_PT: Record "Sales Header")
    var
        ICPartner_LT: Record "IC Partner";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 25.06.2019
        // IC Source Company füllen
        if (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) and
               (SalesHeader_PT."Sell-to IC Partner Code" <> '') then begin
            ICPostingMgt_LC.GetICPartner(SalesHeader_PT."Sell-to IC Partner Code", ICPartner_LT);
            SalesHeader_PT."IC Source Company" := ICPartner_LT."Inbox Details";
            SalesHeader_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure ResetICSourceCompanyInSalesDoc(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 25.06.2019
        // IC Source Company zurücksetzen
        if (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) and
    (SalesHeader_PT."Sell-to IC Partner Code" <> '') then
            SalesHeader_PT."IC Source Company" := '';
        SalesHeader_PT.Modify();

    end;

    [Scope('OnPrem')]
    procedure CheckICDoc_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        ICSetup_LT: Record "IC Setup";
        CannotBeInvoicedIcErr: Label 'Only shipped Items and not shipped G/L Accounts can be invoiced intercompany.';
        OnlyDocumentTypesCanBeTransferredIcErr: Label 'Only document types %1, %2, or %3 can be transferred intercompany.', Comment = '%1 %2 %3';
    begin
        // beterna SKe 26.06.2019
        // IC - Prüfungen. Aus COD 414 Release Sales Document.
        if SalesHeader_PT."Sell-to IC Partner Code" = '' then
            exit;

        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice,
           SalesHeader_PT."Document Type"::"Credit Memo", SalesHeader_PT."Document Type"::Order]) then
            Error(OnlyDocumentTypesCanBeTransferredIcErr,
                Format(SalesHeader_PT."Document Type"::Invoice),
                Format(SalesHeader_PT."Document Type"::"Credit Memo"),
                Format(SalesHeader_PT."Document Type"::Order));

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        // BEDAV THK 17.02.17...
        SalesLine_LT.SetFilter(Type, '%1|%2', SalesLine_LT.Type::Resource, SalesLine_LT.Type::"Fixed Asset");
        //statt:
        //SalesLine_LT.SETFILTER(Type,'%1|%2|%3',SalesLine_LT.Type::Resource,SalesLine_LT.Type::"Fixed Asset",
        //  SalesLine_LT.Type::"Charge (Item)");
        // ...BEDAV THK 17.02.17
        if not SalesLine_LT.IsEmpty() then
            Error(CannotBeInvoicedIcErr);

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Invoice:
                begin

                    ICSetup_LT.Get();
                    if not ICSetup_LT."Allow SalesInv no prev. Shipm." then begin
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.SetRange("Shipment No.", '');
                        if not SalesLine_LT.IsEmpty() then
                            Error(CannotBeInvoicedIcErr);
                    end;

                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::"G/L Account");
                    SalesLine_LT.SetFilter("Shipment No.", '<>%1', '');
                    if not SalesLine_LT.IsEmpty() then
                        Error(CannotBeInvoicedIcErr);
                end;
            SalesHeader_PT."Document Type"::"Credit Memo":
                begin

                    ICSetup_LT.Get();
                    if not ICSetup_LT."Allow SalesCM no prev. RetRec" then begin
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.SetRange("Return Receipt No.", '');
                        if not SalesLine_LT.IsEmpty() then
                            Error(CannotBeInvoicedIcErr);
                    end;

                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::"G/L Account");
                    SalesLine_LT.SetFilter("Return Receipt No.", '<>%1', '');
                    if not SalesLine_LT.IsEmpty() then
                        Error(CannotBeInvoicedIcErr);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckFNPrepayment(SalesHeader_PT: Record "Sales Header")
    var
        Location_LT: Record Location;
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        UnpostedPrepaymentAmountsErr: Label 'There are unposted prepayment amounts on the document of type %1 with the number %2.', Comment = '%1 - Document Type; %2 - Document No.';
    begin
        // beterna SKe 08.07.2019
        // FN Prüfungen für Prepayment
        // beterna MTH 28.08.18...
        if SalesHeader_PT."Location Code" <> '' then begin
            Location_LT.Get(SalesHeader_PT."Location Code");
            if not Location_LT."Require Shipment" then
                if PrepaymentMgt.TestSalesPrepayment(SalesHeader_PT) then
                    Error(UnpostedPrepaymentAmountsErr, SalesHeader_PT."Document Type", SalesHeader_PT."No.");
        end;
        // ...beterna MTH 28.08.18
    end;
}

