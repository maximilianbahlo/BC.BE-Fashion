/// <summary>
/// [helper]
/// Modules: 
/// </summary>
/// // TODO: Anpassung für Gutschriftssuche
codeunit 5407520 "BET FN Document Search Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Advice Line" = r,
                      tabledata "BET FN Document Search" = rid,
                      tabledata "BET FN Package Header Archive" = r,
                      tabledata "BET FN Posted Advice Header" = r,
                      tabledata "BET FN Posted Advice Line" = r,
                      tabledata "Customer" = r,
                      tabledata "Posted Whse. Receipt Header" = r,
                      tabledata "Posted Whse. Receipt Line" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Posted Whse. Shipment Line" = r,
                      tabledata "Purch. Cr. Memo Hdr." = r,
                      tabledata "Purch. Cr. Memo Line" = r,
                      tabledata "Purch. Inv. Header" = rid,
                      tabledata "Purch. Inv. Line" = r,
                      tabledata "Purch. Rcpt. Header" = rid,
                      tabledata "Purch. Rcpt. Line" = r,
                      tabledata "Purchase Header" = rid,
                      tabledata "Purchase Header Archive" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Purchase Line Archive" = r,
                      tabledata "Return Receipt Header" = rid,
                      tabledata "Return Receipt Line" = r,
                      tabledata "Return Shipment Header" = r,
                      tabledata "Return Shipment Line" = r,
                      tabledata "Sales Cr.Memo Header" = rid,
                      tabledata "Sales Cr.Memo Line" = r,
                      tabledata "Sales Header" = rid,
                      tabledata "Sales Header Archive" = r,
                      tabledata "Sales Invoice Header" = rid,
                      tabledata "Sales Invoice Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Sales Line Archive" = r,
                      tabledata "Sales Shipment Header" = rid,
                      tabledata "Sales Shipment Line" = r,
                      tabledata "Vendor" = r,
                      tabledata "Warehouse Receipt Header" = rid,
                      tabledata "Warehouse Receipt Line" = r,
                      tabledata "Warehouse Shipment Header" = rid,
                      tabledata "Warehouse Shipment Line" = r;

    var
        InclArchiv_G: Boolean;
        SkipDialogUpdate: Boolean;
        ParaTallSmall_G: Code[10];
        Window_G: Dialog;
        Count_G: Integer;
        Indentation_G: Integer;
        MaxNoOfEntries_G: Integer;
        Total_G: Integer;
        DocumentLbl: Label 'Document';
        FilteringAdvicesNotesLbl: Label 'Filtering Advices';
        FilteringArchivedOrdersLbl: Label 'Filtering Sales Order Archives';
        FilteringArchivedPurchaseOrdersLbl: Label 'Filtering Purchase Order Archives';
        FilteringCreditMemosLbl: Label 'Filtering Sales Credit Memos';
        FilteringInvoicesLbl: Label 'Filtering Sales Invoices';
        FilteringOrdersLbl: Label 'Filtering Sales Orders';
        FilteringPostedAdviceNotesLbl: Label 'Filtering Posted Advices';
        FilteringPostedCreditMemosLbl: Label 'Filtering Posted Credit Memos';
        FilteringPostedInvoicesLbl: Label 'Filtering Posted Invoices';
        FilteringPostedPurchaseCreditMemosLbl: Label 'Filtering Posted Purchase Credit Memos';
        FilteringPostedPurchaseInvoicesLbl: Label 'Filtering Posted Purchase Invoices';
        FilteringPostedWarehouseReceiptsLbl: Label 'Filtering Posted Warehouse Receipts';
        FilteringPostedWarehouseShipmentsLbl: Label 'Filtering Posted Warehouse Shipments';
        FilteringPurchaseCreditMemosLbl: Label 'Filtering Purchase Credit Memos';
        FilteringPurchaseInvoicesLbl: Label 'Filtering Purchase Invoices';
        FilteringPurchaseOrdersLbl: Label 'Filtering Purchase Orders';
        FilteringPurchaseReceiptsLbl: Label 'Filtering Purchase Receipts';
        FilteringSalesShipmentsLbl: Label 'Filtering Sales Shipments';
        FilteringWarehouseReceiptsLbl: Label 'Filtering Warehouse Receipts';
        FilteringWarehouseShipmentsLbl: Label 'Filtering Warehouse Shipments';
        GettingAdviceNotesLbl: Label 'Getting Advices';
        GettingArchivedOrdersLbl: Label 'Getting Sales Header Archives';
        GettingArchivedPurchaseOrdersLbl: Label 'Getting Purchase Order Archives';
        GettingCreditMemosLbl: Label 'Getting Sales Credit Memos';
        GettingInvoicesLbl: Label 'Getting Sales Invoices';
        GettingOrdersLbl: Label 'Getting Sales Orders';
        GettingPostedAdviceNotesLbl: Label 'Getting Posted Advices';
        GettingPostedCreditMemosLbl: Label 'Getting Posted Credit Memos';
        GettingPostedInvoicesLbl: Label 'Getting Posted Sales Invoices';
        GettingPostedPurchaseCreditMemosLbl: Label 'Getting Posted Purchase Credit Memos';
        GettingPostedPurchaseInvoicesLbl: Label 'Getting Posted Purchase Invoices';
        GettingPostedWarehouseReceiptsLbl: Label 'Getting Posted Warehouse Receipts';
        GettingPostedWarehouseShipmentsLbl: Label 'Getting Posted Warehouse Shipments';
        GettingPurchaseCreditMemosLbl: Label 'Getting Purchase Credit Memos';
        GettingPurchaseInvoicesLbl: Label 'Getting Purchase Invoices';
        GettingPurchaseOrdersLbl: Label 'Getting Purchase Orders';
        GettingPurchaseReceiptsLbl: Label 'Getting Purchase Receipts';
        GettingSalesShipmentsLbl: Label 'Getting Sales Shipments';
        GettingWarehouseReceiptsLbl: Label 'Getting Warehouse Receipts';
        GettingWarehouseShipmentsLbl: Label 'Getting Warehouse Shipments';
        StepLbl: Label 'Step';
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";

    /// <summary>
    /// DocumentSearch.
    /// </summary>
    /// <param name="DocumentSearch_PT">VAR Record "BET FN Document Search".</param>
    /// <param name="SearchArea_P">Option Sales,Purchases.</param>
    procedure DocumentSearch(var DocumentSearch_PT: Record "BET FN Document Search"; SearchArea_P: Option Sales,Purchases)
    var
        DocumentSearch_LT: Record "BET FN Document Search";
    begin
        DocumentSearch_LT.Reset();
        DocumentSearch_LT.CopyFilters(DocumentSearch_PT);
        DocumentSearch_LT."Starting Level" := DocumentSearch_PT."Starting Level";
        DocumentSearch_PT.Reset();
        DocumentSearch_PT.DeleteAll();
        DocumentSearch_PT.CopyFilters(DocumentSearch_LT);
        DocumentSearch_PT."Starting Level" := DocumentSearch_LT."Starting Level";

        Window_G.Open('#1##########' + ' ' + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                      '#3##########' + ' ' + '#4##############################');
        Window_G.Update(1, DocumentLbl);
        Window_G.Update(3, StepLbl);

        case SearchArea_P of
            SearchArea_P::Sales:
                PreSearchSalesDocuments(DocumentSearch_PT);
            SearchArea_P::Purchases:
                PreSearchPurchDocuments(DocumentSearch_PT);
        end;
    end;

    #region SetFunctions

    /// <summary>
    /// SetInclArchiv.
    /// </summary>
    /// <param name="InclArchiv_P">Boolean.</param>
    procedure SetInclArchiv(InclArchiv_P: Boolean)
    begin
        InclArchiv_G := InclArchiv_P;
    end;

    /// <summary>
    /// SetSearchOptions.
    /// </summary>
    /// <param name="SearchOption_P">Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen".</param>
    /// <param name="ParaTallSmall_P">Code[10].</param>
    /// <param name="MaxNoOfEntries_P">Integer.</param>
    procedure SetSearchOptions(SearchOption_P: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen"; ParaTallSmall_P: Code[10]; MaxNoOfEntries_P: Integer)
    begin
        SearchOption_G := SearchOption_P;
        ParaTallSmall_G := ParaTallSmall_P;
        MaxNoOfEntries_G := MaxNoOfEntries_P;
    end;

    procedure SetSkipDialogUpdate(Set: Boolean)
    begin
        SkipDialogUpdate := Set;
    end;

    #endregion
    #region DetailSearch

    local procedure DetailSearchAdvice(var DocumentSearch_PT: Record "BET FN Document Search"; AdviceHeader_PT: Record "BET FN Advice Header"): Boolean
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        AdviceLbl: Label 'Advice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            AdviceLine_LT.Reset();
            AdviceLine_LT.SetFilter("Document No.", AdviceHeader_PT."No.");

            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                AdviceLine_LT.SetFilter("Target Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                AdviceLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not AdviceLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingAdviceNotesLbl);

        if Copy_L then begin

            InsertDocumentSearch(AdviceHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::Advice,
                                0,
                                Indentation_G,
                                Database::"BET FN Advice Header",
                                0,
                                AdviceHeader_PT."No.",
                                CopyStr(StrSubstNo(AdviceLbl, AdviceHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                AdviceHeader_PT."Buy-from Vendor No.",
                                AdviceHeader_PT."Buy-from Vend. Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchArchPurchOrders(var DocumentSearch_PT: Record "BET FN Document Search"; PurchaseHeaderArchive_PT: Record "Purchase Header Archive"): Boolean
    var
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        PurchLine_LT: Record "Purchase Line Archive";
        Copy_L: Boolean;
        ArchivedPurchaseOrderLbl: Label 'Purchase Order Archive %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchaseHeaderArchive_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchaseHeaderArchive_PT."No.");
            PurchLine_LT.SetRange("BET FN Last Archived Version", true);
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingArchivedPurchaseOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchaseHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Arch. Purch. Order",
                                 0,
                                 Indentation_G,
                                 Database::"Purchase Header",
                                 PurchaseHeaderArchive_PT."Document Type".AsInteger(),
                                 PurchaseHeaderArchive_PT."No.",
                                 CopyStr(StrSubstNo(ArchivedPurchaseOrderLbl, PurchaseHeaderArchive_PT."No."), 1, 80),
                                 PurchaseHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchaseHeaderArchive_PT."Buy-from Vendor No.",
                                 PurchaseHeaderArchive_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );


            TempPurchHeader_LTT.Init();
            TempPurchHeader_LTT.TransferFields(PurchaseHeaderArchive_PT);
            GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchArchSalesOrders(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeaderArchive_PT: Record "Sales Header Archive"): Boolean
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line Archive";
        Copy_L: Boolean;
        ArchivedOrderLbl: Label 'Sales Order Archive %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeaderArchive_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeaderArchive_PT."No.");
            SalesLine_LT.SetRange("BET FN Last Archived Version", true);
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));
            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindSalesLineArchive(SalesLine_LT, SalesHeaderArchive_PT, DocumentSearch_PT);

            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingArchivedOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeaderArchive_PT."Document Type".AsInteger(),
                                 SalesHeaderArchive_PT."No.",
                                 CopyStr(StrSubstNo(ArchivedOrderLbl, SalesHeaderArchive_PT."No."), 1, 80),
                                 SalesHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeaderArchive_PT."Sell-to Customer No.",
                                 SalesHeaderArchive_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            TempSalesHeader_LTT.Init();
            TempSalesHeader_LTT.TransferFields(SalesHeaderArchive_PT);
            GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedAdvice(var DocumentSearch_PT: Record "BET FN Document Search"; PostedAdviceHeader_PT: Record "BET FN Posted Advice Header"): Boolean
    var
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedAdviceLbl: Label 'Posted Advice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PostedAdviceLine_LT.Reset();
            PostedAdviceLine_LT.SetFilter("Document No.", PostedAdviceHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PostedAdviceLine_LT.SetFilter("Target Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                PostedAdviceLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not PostedAdviceLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedAdviceNotesLbl);

        if Copy_L then begin
            InsertDocumentSearch(PostedAdviceHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Posted Advice",
                                0,
                                Indentation_G,
                                Database::"BET FN Posted Advice Header",
                                0,
                                PostedAdviceHeader_PT."No.",
                                CopyStr(StrSubstNo(PostedAdviceLbl, PostedAdviceHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PostedAdviceHeader_PT."Buy-from Vendor No.",
                                PostedAdviceHeader_PT."Buy-from Vend. Name",
                                true,
                                0,
                                PostedAdviceHeader_PT."Posting Date",
                                DocumentSearch_PT
                                );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedPInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; PurchInvHeader_PT: Record "Purch. Inv. Header"): Boolean
    var
        PurchLine_LT: Record "Purch. Inv. Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedPurchaseInvoiceLbl: Label 'Posted Purchase Invoice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetFilter("Document No.", PurchInvHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedPurchaseInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchInvHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Purch. Invoice",
                                 0,
                                 Indentation_G,
                                 Database::"Purch. Inv. Header",
                                 0,
                                 PurchInvHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedPurchaseInvoiceLbl, PurchInvHeader_PT."No."), 1, 80),
                                 PurchInvHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchInvHeader_PT."Buy-from Vendor No.",
                                 PurchInvHeader_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );
            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedPurchCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr."): Boolean
    var
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
        Copy_L: Boolean;
        PostedPurchaseCreditMemoLbl: Label 'Posted Purchase Invoice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchCrMemoLine_LT.Reset();
            PurchCrMemoLine_LT.SetFilter("Document No.", PurchCrMemoHdr_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchCrMemoLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchCrMemoLine_LT.SetRange(Type, PurchCrMemoLine_LT.Type::Item);
                PurchCrMemoLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchCrMemoLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(PurchCrMemoHdr_PT."No.",
                                DocumentSearch_PT."Document Type"::"Posted Purch. Cr. Memo",
                                0,
                                Indentation_G,
                                Database::"Purch. Cr. Memo Hdr.",
                                0,
                                PurchCrMemoHdr_PT."No.",
                                CopyStr(StrSubstNo(PostedPurchaseCreditMemoLbl, PurchCrMemoHdr_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PurchCrMemoHdr_PT."Buy-from Vendor No.",
                                PurchCrMemoHdr_PT."Buy-from Vendor Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedPurchReturnOrders(var DocumentSearch_PT: Record "BET FN Document Search"; ReturnShipmentHeader_PT: Record "Return Shipment Header"): Boolean
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        Copy_L: Boolean;
        PostedPurchaseReturnOrderLbl: Label 'Posted Purchase Return Shipment %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            ReturnShipmentLine_LT.Reset();
            ReturnShipmentLine_LT.SetFilter("Document No.", ReturnShipmentHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                ReturnShipmentLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                ReturnShipmentLine_LT.SetRange(Type, ReturnShipmentLine_LT.Type::Item);
                ReturnShipmentLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not ReturnShipmentLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(ReturnShipmentHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Posted Purchase Return Order",
                                0,
                                Indentation_G,
                                Database::"Return Shipment Header",
                                0,
                                ReturnShipmentHeader_PT."No.",
                                CopyStr(StrSubstNo(PostedPurchaseReturnOrderLbl, ReturnShipmentHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                ReturnShipmentHeader_PT."Buy-from Vendor No.",
                                ReturnShipmentHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                ReturnShipmentHeader_PT."Posting Date",
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedSalesCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"): Boolean
    var
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedSalesCreditMemoLbl: Label 'Sales Credit Memo %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesCrMemoLine_LT.Reset();
            SalesCrMemoLine_LT.SetFilter("Document No.", SalesCrMemoHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesCrMemoLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesCrMemoLine_LT.SetRange(Type, SalesCrMemoLine_LT.Type::Item);
                SalesCrMemoLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            this.OnBeforeFindPostSalesCrMemoLine(SalesCrMemoLine_LT, SalesCrMemoHeader_PT, DocumentSearch_PT);

            Copy_L := not SalesCrMemoLine_LT.IsEmpty();
        end;

        this.Window_G.Update(4, GettingPostedCreditMemosLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesCrMemoHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Cr. Memo",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Cr.Memo Header",
                                 0,
                                 SalesCrMemoHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedSalesCreditMemoLbl, SalesCrMemoHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesCrMemoHeader_PT."Sell-to Customer No.",
                                 SalesCrMemoHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 SalesCrMemoHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedSalesReturnOrder(var DocumentSearch_PT: Record "BET FN Document Search"; ReturnReceiptHeader_PT: Record "Return Receipt Header"): Boolean
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedReturnOrderLbl: Label 'Posted Sales Return Receipts %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            ReturnReceiptLine_LT.Reset();
            ReturnReceiptLine_LT.SetFilter("Document No.", ReturnReceiptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                ReturnReceiptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                ReturnReceiptLine_LT.SetRange(Type, ReturnReceiptLine_LT.Type::Item);
                ReturnReceiptLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindReturnReceiptLine(ReturnReceiptLine_LT, ReturnReceiptHeader_PT, DocumentSearch_PT);

            Copy_L := not ReturnReceiptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedCreditMemosLbl);

        if Copy_L then begin

            InsertDocumentSearch(ReturnReceiptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Sales Return Order",
                                 0,
                                 Indentation_G,
                                 Database::"Return Receipt Header",
                                 0,
                                 ReturnReceiptHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedReturnOrderLbl, ReturnReceiptHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 ReturnReceiptHeader_PT."Sell-to Customer No.",
                                 ReturnReceiptHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 ReturnReceiptHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedSInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"): Boolean
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedInvoiceLbl: Label 'Posted Sales Invoice %1', Comment = '%1';
    begin
        Copy_L := true;
        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesInvoiceLine_LT.Reset();
            SalesInvoiceLine_LT.SetFilter("Document No.", SalesInvoiceHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesInvoiceLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::Item);
                SalesInvoiceLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            this.OnBeforeFindSalesInvoiceLine(SalesInvoiceLine_LT, SalesInvoiceHeader_PT, DocumentSearch_PT);

            Copy_L := not SalesInvoiceLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesInvoiceHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Invoice",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Invoice Header",
                                 0,
                                 SalesInvoiceHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedInvoiceLbl, SalesInvoiceHeader_PT."No."), 1, 80),
                                 SalesInvoiceHeader_PT."Order No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesInvoiceHeader_PT."Sell-to Customer No.",
                                 SalesInvoiceHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 SalesInvoiceHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if this.GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then begin
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        this.InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        this.GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                        DocumentSearch_PT."Entry No.",
                                                        DocumentSearch_PT,
                                                        RootDocNo_L,
                                                        DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0;
            end else
                if this.GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                    if TempSalesHeader_LTT.Find('-') then
                        repeat
                            this.InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                            this.GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                            DocumentSearch_PT."Entry No.",
                                                            DocumentSearch_PT,
                                                            RootDocNo_L,
                                                            DocumentSearch_PT.Indentation);
                        until TempSalesHeader_LTT.Next() = 0;
        end;

        this.OnAfterInsertSalesInvoice(DocumentSearch_PT, SalesInvoiceHeader_PT, Copy_L, RootDocNo_L);

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedWhseRcpts(var DocumentSearch_PT: Record "BET FN Document Search"; PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"): Boolean
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Vendor_LT: Record Vendor;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedWhseReceiptLbl: Label 'Posted Whse. Receipt %1 (%2)', Comment = '%1 %2';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetFilter("No.", PostedWhseReceiptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PostedWhseReceiptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                PostedWhseReceiptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            OnBeforeFindPostedWhseReceiptLine(PostedWhseReceiptLine_LT, PostedWhseReceiptHeader_PT, DocumentSearch_PT);

            Copy_L := not PostedWhseReceiptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedWarehouseReceiptsLbl);

        if Copy_L then begin
            if Vendor_LT.Get(PostedWhseReceiptHeader_PT."BET FN Vendor No") then;
            InsertDocumentSearch(PostedWhseReceiptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                 0,
                                 Indentation_G,
                                 Database::"Posted Whse. Receipt Header",
                                 0,
                                 PostedWhseReceiptHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseReceiptHeader_PT."No.", PostedWhseReceiptHeader_PT."Whse. Receipt No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PostedWhseReceiptHeader_PT."BET FN Vendor No",
                                 Vendor_LT.Name,
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedWShpts(var DocumentSearch_PT: Record "BET FN Document Search"; PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"): Boolean
    var
        Customer_LT: Record Customer;
        WhseShptLine_LT: Record "Posted Whse. Shipment Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedWhseShipmentLbl: Label 'Posted Whse. Shipment %1', Comment = '%1';
        Name_L: Text;
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            WhseShptLine_LT.Reset();
            WhseShptLine_LT.SetFilter("No.", PostedWhseShipmentHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                WhseShptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                WhseShptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            OnBeforeFindPostedWhseShptLine(WhseShptLine_LT, PostedWhseShipmentHeader_PT, DocumentSearch_PT);

            Copy_L := not WhseShptLine_LT.IsEmpty();
        end;

        if not SkipDialogUpdate then // because of wrapper function
            Window_G.Update(4, GettingPostedWarehouseShipmentsLbl);

        if Copy_L then begin

            Clear(Name_L);
            if Customer_LT.Get(PostedWhseShipmentHeader_PT."BET FN Destination No") then
                Name_L := Customer_LT.Name;

            InsertDocumentSearch(PostedWhseShipmentHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Whse. Shipment",
                                 0,
                                 Indentation_G,
                                 Database::"Posted Whse. Shipment Header",
                                 0,
                                 PostedWhseShipmentHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedWhseShipmentLbl, PostedWhseShipmentHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 PostedWhseShipmentHeader_PT."BET FN Destination No",
                                 Name_L,
                                 true,
                                 0,
                                 PostedWhseShipmentHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
        Copy_L: Boolean;
        PurchaseCreditMemoLbl: Label 'Purchase Credit Memo %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindPurchaseLine(PurchLine_LT, PurchHeader_PT, DocumentSearch_PT);

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(PurchHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Purch. Cr. Memo",
                                0,
                                Indentation_G,
                                Database::"Purchase Header",
                                0,
                                PurchHeader_PT."No.",
                                CopyStr(StrSubstNo(PurchaseCreditMemoLbl, PurchHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PurchHeader_PT."Buy-from Vendor No.",
                                PurchHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        PurchLine_LT: Record "Purchase Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PurchaseInvoiceLbl: Label 'Purchase Invoice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));
            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindPurchaseLine(PurchLine_LT, PurchHeader_PT, DocumentSearch_PT);

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Purch. Invoice",
                                 0,
                                 Indentation_G,
                                 Database::"Purchase Header",
                                 PurchHeader_PT."Document Type".AsInteger(),
                                 PurchHeader_PT."No.",
                                 CopyStr(StrSubstNo(PurchaseInvoiceLbl, PurchHeader_PT."No."), 1, 80),
                                 PurchHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchHeader_PT."Buy-from Vendor No.",
                                 PurchHeader_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );
            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchOrders(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
        Copy_L: Boolean;
        PurchaseOrderLbl: Label 'Purchase Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
            PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            OnBeforeFindPurchaseLine(PurchLine_LT, PurchHeader_PT, DocumentSearch_PT);

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Purch. Order",
                                 0,
                                 Indentation_G,
                                 Database::"Purchase Header",
                                 PurchHeader_PT."Document Type".AsInteger(),
                                 PurchHeader_PT."No.",
                                 CopyStr(StrSubstNo(PurchaseOrderLbl, PurchHeader_PT."No."), 1, 80),
                                 PurchHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchHeader_PT."Buy-from Vendor No.",
                                 PurchHeader_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            GetAssignedPurchDocuments(PurchHeader_PT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchRcpts(var DocumentSearch_PT: Record "BET FN Document Search"; PurchRcptHeader_PT: Record "Purch. Rcpt. Header"): Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PurchaseReceiptLbl: Label 'Purchase Receipt %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetFilter("Document No.", PurchRcptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchRcptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));
            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchRcptLine_LT.SetRange(Type, PurchRcptLine_LT.Type::Item);
                PurchRcptLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindPurchaseRcptLine(PurchRcptLine_LT, PurchRcptHeader_PT, DocumentSearch_PT);

            Copy_L := not PurchRcptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseReceiptsLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchRcptHeader_PT."No.",
                               DocumentSearch_PT."Document Type"::"Purch. Receipt",
                               0,
                               Indentation_G,
                               Database::"Purch. Rcpt. Header",
                               0,
                               PurchRcptHeader_PT."No.",
                               CopyStr(StrSubstNo(PurchaseReceiptLbl, PurchRcptHeader_PT."No."), 1, 80),
                               PurchRcptHeader_PT."Order No.",
                               DocumentSearch_PT."Destination Type"::Vendor,
                               PurchRcptHeader_PT."Buy-from Vendor No.",
                               PurchRcptHeader_PT."Buy-from Vendor Name",
                               true,
                               0,
                               0D,
                               DocumentSearch_PT
                               );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchReturnOrders(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
        Copy_L: Boolean;
        PurchaseReturnOrderLbl: Label 'Purchase Return Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindPurchaseLine(PurchLine_LT, PurchHeader_PT, DocumentSearch_PT);

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(PurchHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Purchase Return Order",
                                0,
                                Indentation_G,
                                Database::"Purchase Header",
                                PurchHeader_PT."Document Type".AsInteger(),
                                PurchHeader_PT."No.",
                                CopyStr(StrSubstNo(PurchaseReturnOrderLbl, PurchHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PurchHeader_PT."Buy-from Vendor No.",
                                PurchHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    local procedure DetailSearchSalesCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        CreditMemoLbl: Label 'Sales Credit Memo %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindSalesLine(SalesLine_LT, SalesHeader_PT, DocumentSearch_PT);

            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingOrdersLbl);

        if Copy_L then begin
            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Cr. Memo",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(CreditMemoLbl, SalesHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;


        exit(Copy_L);
    end;

    local procedure DetailSearchSalesInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        InvoiceLbl: Label 'Sales Invoice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindSalesLine(SalesLine_LT, SalesHeader_PT, DocumentSearch_PT);

            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::Invoice,
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(InvoiceLbl, SalesHeader_PT."No."), 1, 80),
                                 SalesHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then begin
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0;
            end else
                if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                    if TempSalesHeader_LTT.Find('-') then
                        repeat
                            InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                            GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                      DocumentSearch_PT."Entry No.",
                                                      DocumentSearch_PT,
                                                      RootDocNo_L,
                                                      DocumentSearch_PT.Indentation);
                        until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchSalesOrders(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        Copy_L: Boolean;
        OrderLbl: Label 'Sales Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindSalesLine(SalesLine_LT, SalesHeader_PT, DocumentSearch_PT);

            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(OrderLbl, SalesHeader_PT."No."), 1, 80),
                                 SalesHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            GetAssignedSalesDocuments(SalesHeader_PT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchSalesReturnOrder(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        SalesReturnOrderLbl: Label 'Sales Return Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindSalesLine(SalesLine_LT, SalesHeader_PT, DocumentSearch_PT);

            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingCreditMemosLbl);

        if Copy_L then begin
            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Return Order",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(SalesReturnOrderLbl, SalesHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then begin
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
            end else
                if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                    if TempSalesHeader_LTT.Find('-') then
                        repeat
                            InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                            GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                      DocumentSearch_PT."Entry No.",
                                                      DocumentSearch_PT,
                                                      RootDocNo_L,
                                                      DocumentSearch_PT.Indentation);
                        until TempSalesHeader_LTT.Next() = 0;
        end;


        exit(Copy_L);
    end;

    local procedure DetailSearchSalesShpts(var DocumentSearch_PT: Record "BET FN Document Search"; SalesShipmentHeader_PT: Record "Sales Shipment Header"): Boolean
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        ShipmentLbl: Label 'Sales Shipment %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesShipmentLine_LT.Reset();
            SalesShipmentLine_LT.SetFilter("Document No.", SalesShipmentHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesShipmentLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesShipmentLine_LT.SetRange(Type, SalesShipmentLine_LT.Type::Item);
                SalesShipmentLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            OnBeforeFindSalesShipmentLine(SalesShipmentLine_LT, SalesShipmentHeader_PT, DocumentSearch_PT);

            Copy_L := not SalesShipmentLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingSalesShipmentsLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesShipmentHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Shipment",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Shipment Header",
                                 0,
                                 SalesShipmentHeader_PT."No.",
                                 CopyStr(StrSubstNo(ShipmentLbl, SalesShipmentHeader_PT."No."), 1, 80),
                                 SalesShipmentHeader_PT."Order No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesShipmentHeader_PT."Sell-to Customer No.",
                                 SalesShipmentHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 SalesShipmentHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then begin
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
            end else
                if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                    if TempSalesHeader_LTT.Find('-') then
                        repeat
                            InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                            GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                      DocumentSearch_PT."Entry No.",
                                                      DocumentSearch_PT,
                                                      RootDocNo_L,
                                                      DocumentSearch_PT.Indentation);
                        until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchWhseRcpts(var DocumentSearch_PT: Record "BET FN Document Search"; WhseRcptHeader_PT: Record "Warehouse Receipt Header"): Boolean
    var
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Vendor_LT: Record Vendor;
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        WhseReceiptLbl: Label 'Warehouse Receipt %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            WhseRcptLine_LT.Reset();
            WhseRcptLine_LT.SetFilter("No.", WhseRcptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                WhseRcptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                WhseRcptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            OnBeforeFindWhseRcptLine(WhseRcptLine_LT, WhseRcptHeader_PT, DocumentSearch_PT);

            Copy_L := not WhseRcptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingWarehouseReceiptsLbl);

        if Copy_L then begin
            if Vendor_LT.Get(WhseRcptHeader_PT."BET FN Vendor No") then;

            InsertDocumentSearch(WhseRcptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                 0,
                                 Indentation_G,
                                 Database::"Warehouse Receipt Header",
                                 0,
                                 WhseRcptHeader_PT."No.",
                                 CopyStr(StrSubstNo(WhseReceiptLbl, WhseRcptHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 WhseRcptHeader_PT."BET FN Vendor No",
                                 Vendor_LT.Name,
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT) then begin
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
            end else
                if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT) then
                    if TempPurchHeader_LTT.Find('-') then
                        repeat
                            InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                            GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                      DocumentSearch_PT."Entry No.",
                                                      DocumentSearch_PT,
                                                      RootDocNo_L,
                                                      DocumentSearch_PT.Indentation);
                        until TempPurchHeader_LTT.Next() = 0
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchWShpts(var DocumentSearch_PT: Record "BET FN Document Search"; WhseShptHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        Customer_LT: Record Customer;
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        WhseShipmentLbl: Label 'Warehouse Shipment %1', Comment = '%1';
        Name_L: Text;
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            WhseShptLine_LT.Reset();
            WhseShptLine_LT.SetFilter("No.", WhseShptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                WhseShptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                WhseShptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            OnBeforeFindWhseShptLine(WhseShptLine_LT, WhseShptHeader_PT, DocumentSearch_PT);

            Copy_L := not WhseShptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingWarehouseShipmentsLbl);

        if Copy_L then begin

            Clear(Name_L);
            if Customer_LT.Get(WhseShptHeader_PT."BET FN Destination No") then
                Name_L := Customer_LT.Name;

            InsertDocumentSearch(WhseShptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Whse. Shipment",
                                 0,
                                 Indentation_G,
                                 Database::"Warehouse Shipment Header",
                                 0,
                                 WhseShptHeader_PT."No.",
                                 CopyStr(StrSubstNo(WhseShipmentLbl, WhseShptHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 WhseShptHeader_PT."BET FN Destination No",
                                 Name_L,
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT) then begin
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
            end else
                if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT) then
                    if TempSalesHeader_LTT.Find('-') then
                        repeat
                            InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                            GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                      DocumentSearch_PT."Entry No.",
                                                      DocumentSearch_PT,
                                                      RootDocNo_L,
                                                      DocumentSearch_PT.Indentation);
                        until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    #endregion
    #region GetDocuments

    local procedure GetAssignedPurchDocuments(var PurchHeader_PT: Record "Purchase Header" temporary; LastEntry_P: Integer; var DocumentSearch_PT: Record "BET FN Document Search"; RootDocNo_P: Code[20]; Indentation_P: Integer)
    var
        TempAdviceHeader_LTT: Record "BET FN Advice Header" temporary;
        AdviceLine_LT: Record "BET FN Advice Line";
        PostedAdviceHeader_LT: Record "BET FN Posted Advice Header";
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
        PostedWhseRcptLine2_LT: Record "Posted Whse. Receipt Line";
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        TempPurchInvoiceHeader_LTT: Record "Purch. Inv. Header" temporary;
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
        PurchaseLine_LT: Record "Purchase Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        TempWhseRcptHeader_LTT: Record "Warehouse Receipt Header" temporary;
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        BelongsToRoot_L: Boolean;
        OriginalSearched_L: Boolean;
        i: Integer;
        j: Integer;
        LastAttachedToEntryNo_L: Integer;
        NextEntryNo_L: Integer;
        AdviceLbl: Label 'Advice %1', Comment = '%1';
        PostedAdviceLbl: Label 'Posted Advice %1', Comment = '%1';
        PostedPurchaseInvoiceLbl: Label 'Posted Purchase Invoice %1', Comment = '%1';
        PostedWhseReceiptLbl: Label 'Posted Warehouse Receipt %1 (%2)', Comment = '%1 %2';
        PurchaseInvoiceLbl: Label 'Purchase Invoice %1', Comment = '%1';
        PurchaseShipmentLbl: Label 'Purchase Receipt %1', Comment = '%1';
        SalesOrderLbl: Label 'Sales Order (special) %1', Comment = '%1';
        WhseReceiptLbl: Label 'Warehouse Receipt %1', Comment = '%1';
    begin
        NextEntryNo_L := LastEntry_P;

        //zugehörige Aufträge (Special)
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Special Order", true);
        SalesLine_LT.SetRange("Special Order Purchase No.", PurchHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = PurchHeader_PT."No.");
                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Sales Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(SalesOrderLbl, SalesLine_LT."Document No."), 1, 80),
                                         PurchHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );
                end;
            until SalesLine_LT.Next() = 0;

        //zugehörige Aufträge (Direkt)
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Drop Shipment", true);
        SalesLine_LT.SetRange("Purchase Order No.", PurchHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = PurchHeader_PT."No.");
                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Sales Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(SalesOrderLbl, SalesLine_LT."Document No."), 1, 80),
                                         PurchHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );
                end;
            until SalesLine_LT.Next() = 0;

        //WE pro Bestellung
        TempWhseRcptHeader_LTT.Reset();
        TempWhseRcptHeader_LTT.DeleteAll();

        WhseRcptLine_LT.Reset();
        WhseRcptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        WhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
        WhseRcptLine_LT.SetRange("Source Subtype", PurchHeader_PT."Document Type");
        WhseRcptLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
        if WhseRcptLine_LT.Find('-') then
            repeat
                if not TempWhseRcptHeader_LTT.Get(WhseRcptLine_LT."No.") then begin
                    WhseRcptHeader_LT.Get(WhseRcptLine_LT."No.");
                    TempWhseRcptHeader_LTT.Init();
                    TempWhseRcptHeader_LTT."No." := WhseRcptLine_LT."No.";
                    TempWhseRcptHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = WhseRcptLine_LT."Source No.");
                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Warehouse Receipt Header",
                                         0,
                                         WhseRcptHeader_LT."No.",
                                         CopyStr(StrSubstNo(WhseReceiptLbl, WhseRcptHeader_LT."No."), 1, 80),
                                         WhseRcptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Vendor,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );
                end;
            until WhseRcptLine_LT.Next() = 0;

        //Gebuchte WE
        PostedWhseRcptLine_LT.Reset();
        PostedWhseRcptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        PostedWhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
        PostedWhseRcptLine_LT.SetRange("Source Subtype", PurchHeader_PT."Document Type");
        PostedWhseRcptLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
        if PostedWhseRcptLine_LT.Find('-') then
            repeat
                BelongsToRoot_L := false;

                TempPurchInvoiceHeader_LTT.Reset();
                TempPurchInvoiceHeader_LTT.DeleteAll();
                TempPurchRcptHeader_LTT.Reset();
                TempPurchRcptHeader_LTT.DeleteAll();
                TempAdviceHeader_LTT.Reset();
                TempAdviceHeader_LTT.DeleteAll();

                if not TempWhseRcptHeader_LTT.Get(PostedWhseRcptLine_LT."No.") then begin
                    TempWhseRcptHeader_LTT.Init();
                    TempWhseRcptHeader_LTT."No." := PostedWhseRcptLine_LT."No.";
                    TempWhseRcptHeader_LTT.Insert();

                    NextEntryNo_L += 1;

                    BelongsToRoot_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                       (RootDocNo_P = PostedWhseRcptLine_LT."Whse. Receipt No.") or
                                       (RootDocNo_P = PostedWhseRcptLine_LT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Posted Whse. Receipt Header",
                                         0,
                                         PostedWhseRcptLine_LT."No.",
                                         CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseRcptLine_LT."No.", PostedWhseRcptLine_LT."Whse. Receipt No."), 1, 80),
                                         PostedWhseRcptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Vendor,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         BelongsToRoot_L,
                                         LastEntry_P,
                                         PostedWhseRcptLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                    LastAttachedToEntryNo_L := DocumentSearch_PT."Entry No.";

                    //Avis
                    AdviceLine_LT.Reset();
                    AdviceLine_LT.SetCurrentKey("Source No.");
                    AdviceLine_LT.SetRange("Posted Whse. Receipt No.", PostedWhseRcptLine_LT."No.");
                    AdviceLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
                    if AdviceLine_LT.FindSet() then
                        repeat
                            if not TempAdviceHeader_LTT.Get(AdviceLine_LT."Document No.") then begin
                                TempAdviceHeader_LTT.Init();
                                TempAdviceHeader_LTT."No." := AdviceLine_LT."Document No.";
                                TempAdviceHeader_LTT.Insert();

                                NextEntryNo_L += 1;

                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::Advice,
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"BET FN Advice Header",
                                                     0,
                                                     AdviceLine_LT."Document No.",
                                                     CopyStr(StrSubstNo(AdviceLbl, AdviceLine_LT."Document No."), 1, 80),
                                                     AdviceLine_LT."Source No.",
                                                     DocumentSearch_PT."Destination Type"::Vendor,
                                                     PurchHeader_PT."Buy-from Vendor No.",
                                                     PurchHeader_PT."Buy-from Vendor Name",
                                                     BelongsToRoot_L,
                                                     LastAttachedToEntryNo_L,
                                                     AdviceLine_LT."Posting Date",
                                                     DocumentSearch_PT
                                                     );

                                j := DocumentSearch_PT."Entry No.";

                                // WE zu Avis
                                WhseRcptLine_LT.Reset();
                                WhseRcptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                                WhseRcptLine_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                                WhseRcptLine_LT.SetRange("Source Subtype", 0);
                                WhseRcptLine_LT.SetRange("Source No.", TempAdviceHeader_LTT."No.");

                                if WhseRcptLine_LT.Find('-') then
                                    repeat
                                        if not TempWhseRcptHeader_LTT.Get(WhseRcptLine_LT."No.") then begin
                                            WhseRcptHeader_LT.Get(WhseRcptLine_LT."No.");
                                            TempWhseRcptHeader_LTT.Init();
                                            TempWhseRcptHeader_LTT."No." := WhseRcptLine_LT."No.";
                                            TempWhseRcptHeader_LTT.Insert();

                                            NextEntryNo_L += 1;

                                            OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                                                  (RootDocNo_P = WhseRcptLine_LT."Source No.");

                                            InsertDocumentSearch(RootDocNo_P,
                                                                 DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                                                 NextEntryNo_L,
                                                                 Indentation_P + 3,
                                                                 Database::"Warehouse Receipt Header",
                                                                 0,
                                                                 WhseRcptHeader_LT."No.",
                                                                 CopyStr(StrSubstNo(WhseReceiptLbl, WhseRcptHeader_LT."No."), 1, 80),
                                                                 WhseRcptLine_LT."Source No.",
                                                                 DocumentSearch_PT."Destination Type"::Vendor,
                                                                 PurchHeader_PT."Buy-from Vendor No.",
                                                                 PurchHeader_PT."Buy-from Vendor Name",
                                                                 OriginalSearched_L,
                                                                 j,
                                                                 0D,
                                                                 DocumentSearch_PT
                                                                 );
                                        end;
                                    until WhseRcptLine_LT.Next() = 0;

                                //Geb. WE zu offenem Avis
                                PostedWhseRcptLine2_LT.Reset();
                                PostedWhseRcptLine2_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                                PostedWhseRcptLine2_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                                PostedWhseRcptLine2_LT.SetRange("Source Subtype", 0);
                                PostedWhseRcptLine2_LT.SetRange("Source No.", TempAdviceHeader_LTT."No.");

                                if PostedWhseRcptLine2_LT.Find('-') then
                                    repeat
                                        if not TempWhseRcptHeader_LTT.Get(PostedWhseRcptLine2_LT."No.") then begin
                                            TempWhseRcptHeader_LTT.Init();
                                            TempWhseRcptHeader_LTT."No." := PostedWhseRcptLine2_LT."No.";
                                            TempWhseRcptHeader_LTT.Insert();

                                            NextEntryNo_L += 1;

                                            BelongsToRoot_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                                               (RootDocNo_P = PostedWhseRcptLine2_LT."Whse. Receipt No.") or
                                                               (RootDocNo_P = PostedWhseRcptLine2_LT."Source No.");

                                            InsertDocumentSearch(RootDocNo_P,
                                                                 DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                                                 NextEntryNo_L,
                                                                 Indentation_P + 3,
                                                                 Database::"Posted Whse. Receipt Header",
                                                                 0,
                                                                 PostedWhseRcptLine2_LT."No.",
                                                                 CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseRcptLine2_LT."No.", PostedWhseRcptLine2_LT."Whse. Receipt No."), 1, 80),
                                                                 PostedWhseRcptLine2_LT."Source No.",
                                                                 DocumentSearch_PT."Destination Type"::Vendor,
                                                                 PurchHeader_PT."Buy-from Vendor No.",
                                                                 PurchHeader_PT."Buy-from Vendor Name",
                                                                 BelongsToRoot_L,
                                                                 j,
                                                                 PostedWhseRcptLine2_LT."Posting Date",
                                                                 DocumentSearch_PT
                                                                 );
                                        end;
                                    until PostedWhseRcptLine2_LT.Next() = 0;
                            end;
                        until AdviceLine_LT.Next() = 0
                    else begin
                        //Geb. Avis
                        PostedAdviceLine_LT.Reset();
                        PostedAdviceLine_LT.SetCurrentKey("Source No.");
                        PostedAdviceLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
                        PostedAdviceLine_LT.SetRange("Posted Whse. Receipt No.", PostedWhseRcptLine_LT."No.");
                        PostedAdviceLine_LT.SetRange(Finished, false);
                        if PostedAdviceLine_LT.FindSet() then
                            repeat
                                if not TempAdviceHeader_LTT.Get(PostedAdviceLine_LT."Document No.") then begin
                                    TempAdviceHeader_LTT.Init();
                                    TempAdviceHeader_LTT."No." := PostedAdviceLine_LT."Document No.";
                                    TempAdviceHeader_LTT.Insert();

                                    NextEntryNo_L += 1;

                                    InsertDocumentSearch(RootDocNo_P,
                                                        DocumentSearch_PT."Document Type"::"Posted Advice",
                                                        NextEntryNo_L,
                                                        Indentation_P + 2,
                                                        Database::"BET FN Posted Advice Header",
                                                        0,
                                                        PostedAdviceLine_LT."Document No.",
                                                        CopyStr(StrSubstNo(PostedAdviceLbl, PostedAdviceLine_LT."Document No."), 1, 80),
                                                        PostedAdviceLine_LT."Source No.",
                                                        DocumentSearch_PT."Destination Type"::Vendor,
                                                        PurchHeader_PT."Buy-from Vendor No.",
                                                        PurchHeader_PT."Buy-from Vendor Name",
                                                        BelongsToRoot_L,
                                                        LastAttachedToEntryNo_L,
                                                        PostedAdviceLine_LT."Posting Date",
                                                        DocumentSearch_PT
                                                        );
                                    i := DocumentSearch_PT."Entry No.";

                                    //Geb. WE zu Avis
                                    PostedAdviceHeader_LT.Get(PostedAdviceLine_LT."Document No.");
                                    PostedWhseRcptLine2_LT.Reset();
                                    PostedWhseRcptLine2_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                                    PostedWhseRcptLine2_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                                    PostedWhseRcptLine2_LT.SetRange("Source No.", PostedAdviceHeader_LT."Source Advice No.");
                                    PostedWhseRcptLine2_LT.SetRange("Posted Source No.", PostedAdviceHeader_LT."No.");
                                    if PostedWhseRcptLine2_LT.Find('-') then
                                        repeat
                                            if not TempWhseRcptHeader_LTT.Get(PostedWhseRcptLine2_LT."No.") then begin
                                                TempWhseRcptHeader_LTT.Init();
                                                TempWhseRcptHeader_LTT."No." := PostedWhseRcptLine2_LT."No.";
                                                TempWhseRcptHeader_LTT.Insert();

                                                NextEntryNo_L += 1;

                                                InsertDocumentSearch(RootDocNo_P,
                                                                      DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                                                      NextEntryNo_L,
                                                                      Indentation_P + 3,
                                                                      Database::"Posted Whse. Receipt Header",
                                                                      0,
                                                                      PostedWhseRcptLine2_LT."No.",
                                                                      CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseRcptLine2_LT."No.", PostedWhseRcptLine2_LT."Whse. Receipt No."), 1, 80),
                                                                      PostedWhseRcptLine2_LT."Source No.",
                                                                      DocumentSearch_PT."Destination Type"::Vendor,
                                                                      PurchHeader_PT."Buy-from Vendor No.",
                                                                      PurchHeader_PT."Buy-from Vendor Name",
                                                                      BelongsToRoot_L,
                                                                      i,
                                                                      PostedWhseRcptLine2_LT."Posting Date",
                                                                      DocumentSearch_PT
                                                                      );
                                            end;
                                        until PostedWhseRcptLine2_LT.Next() = 0;
                                end;
                            until PostedAdviceLine_LT.Next() = 0;
                    end;


                    //Lieferung
                    if PurchRcptHeader_LT.Get(PostedWhseRcptLine_LT."Posted Source No.") then
                        if not TempPurchRcptHeader_LTT.Get(PurchRcptHeader_LT."No.") then begin
                            TempPurchRcptHeader_LTT.Init();
                            TempPurchRcptHeader_LTT."No." := PurchRcptHeader_LT."No.";
                            TempPurchRcptHeader_LTT.Insert();

                            NextEntryNo_L += 1;

                            InsertDocumentSearch(RootDocNo_P,
                                                DocumentSearch_PT."Document Type"::"Purch. Receipt",
                                                NextEntryNo_L,
                                                Indentation_P + 2,
                                                Database::"Purch. Rcpt. Header",
                                                0,
                                                PurchRcptHeader_LT."No.",
                                                CopyStr(StrSubstNo(PurchaseShipmentLbl, PurchRcptHeader_LT."No."), 1, 80),
                                                PurchRcptHeader_LT."Order No.",
                                                DocumentSearch_PT."Destination Type"::Vendor,
                                                PurchHeader_PT."Buy-from Vendor No.",
                                                PurchHeader_PT."Buy-from Vendor Name",
                                                BelongsToRoot_L,
                                                LastAttachedToEntryNo_L,
                                                PurchRcptHeader_LT."Posting Date",
                                                DocumentSearch_PT
                                                );
                        end;

                    //ungeb. Rechnung je WE
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetCurrentKey("Receipt No.", "Receipt Line No.", "Document No.", "Document Type", "Line No.");
                    PurchaseLine_LT.SetRange("Receipt No.", PostedWhseRcptLine_LT."Posted Source No.");
                    PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Invoice);

                    if PurchaseLine_LT.FindSet() then
                        repeat
                            if not TempPurchInvoiceHeader_LTT.Get(PurchaseLine_LT."Document No.") then begin
                                TempPurchInvoiceHeader_LTT.Init();
                                TempPurchInvoiceHeader_LTT."No." := PurchaseLine_LT."Document No.";
                                TempPurchInvoiceHeader_LTT.Insert();

                                NextEntryNo_L += 1;

                                InsertDocumentSearch(RootDocNo_P,
                                                    DocumentSearch_PT."Document Type"::"Purch. Invoice",
                                                    NextEntryNo_L,
                                                    Indentation_P + 2,
                                                    Database::"Purchase Header",
                                                    PurchaseLine_LT."Document Type".AsInteger(),
                                                    PurchaseLine_LT."Document No.",
                                                    CopyStr(StrSubstNo(PurchaseInvoiceLbl, PurchaseLine_LT."Document No."), 1, 80),
                                                    PurchaseLine_LT."Order No.",
                                                    DocumentSearch_PT."Destination Type"::Vendor,
                                                    PurchHeader_PT."Buy-from Vendor No.",
                                                    PurchHeader_PT."Buy-from Vendor Name",
                                                    BelongsToRoot_L,
                                                    LastAttachedToEntryNo_L,
                                                    0D,
                                                    DocumentSearch_PT
                                                    );
                            end;
                        until PurchaseLine_LT.Next() = 0;

                    //Rechnungen je WE
                    PurchInvoiceLine_LT.Reset();
                    PurchInvoiceLine_LT.SetCurrentKey("Order No.");
                    PurchInvoiceLine_LT.SetRange("Order No.", PurchHeader_PT."No.");
                    PurchInvoiceLine_LT.SetRange("Receipt No.", PostedWhseRcptLine_LT."Posted Source No.");
                    if PurchInvoiceLine_LT.FindSet() then
                        repeat
                            if not TempPurchInvoiceHeader_LTT.Get(PurchInvoiceLine_LT."Document No.") then begin
                                TempPurchInvoiceHeader_LTT.Init();
                                TempPurchInvoiceHeader_LTT."No." := PurchInvoiceLine_LT."Document No.";
                                TempPurchInvoiceHeader_LTT.Insert();

                                NextEntryNo_L += 1;

                                InsertDocumentSearch(RootDocNo_P,
                                                    DocumentSearch_PT."Document Type"::"Posted Purch. Invoice",
                                                    NextEntryNo_L,
                                                    Indentation_P + 2,
                                                    Database::"Purch. Inv. Header",
                                                    0,
                                                    PurchInvoiceLine_LT."Document No.",
                                                    CopyStr(StrSubstNo(PostedPurchaseInvoiceLbl, PurchInvoiceLine_LT."Document No."), 1, 80),
                                                    PurchInvoiceLine_LT."Order No.",
                                                    DocumentSearch_PT."Destination Type"::Vendor,
                                                    PurchHeader_PT."Buy-from Vendor No.",
                                                    PurchHeader_PT."Buy-from Vendor Name",
                                                    BelongsToRoot_L,
                                                    LastAttachedToEntryNo_L,
                                                    PurchInvoiceLine_LT."Posting Date",
                                                    DocumentSearch_PT
                                                    );
                            end;
                        until PurchInvoiceLine_LT.Next() = 0;
                end;
            until PostedWhseRcptLine_LT.Next() = 0;

        //if not POSTED BY WAREHOUSE RECEIPT
        /*
        if not Found_L then begin
          //Receipt
          PurchRcptHeader_LT.Reset();
          PurchRcptHeader_LT.SetRange("Order No.",PurchHeader_PT."No.");
          if PurchRcptHeader_LT.Find('-') then begin
            repeat
              NextEntryNo_L += 1;
              DocumentSearch_PT.Init();
              DocumentSearch_PT."Document No." := RootDocNo_P;
              DocumentSearch_PT."Document Type" := DocumentSearch_PT."Document Type"::"Purch. Receipt";
              DocumentSearch_PT."Entry No." := NextEntryNo_L;
              DocumentSearch_PT.Indentation := Indentation_P + 1;
              DocumentSearch_PT."Source Type" := Database::"Purch. Rcpt. Header";
              DocumentSearch_PT."Source Subtype" := 0;
              DocumentSearch_PT."Source No." := PurchRcptHeader_LT."No.";
              DocumentSearch_PT.Description := CopyStr(StrSubstNo(Text005_L,PurchRcptHeader_LT."No."),1,80);
              DocumentSearch_PT."Order No." := PurchRcptHeader_LT."Order No.";
              DocumentSearch_PT."Destination Type" := DocumentSearch_PT."Destination Type"::Vendor;
              DocumentSearch_PT."Destination No." := PurchHeader_PT."Buy-from Vendor No.";
              DocumentSearch_PT."Destination Name" := PurchHeader_PT."Buy-from Vendor Name";
              DocumentSearch_PT."Attached To Entry No." := LastEntry_P;
              DocumentSearch_PT."Posting Date" := PurchRcptHeader_LT."Posting Date";
              DocumentSearch_PT."Originally Searched" := (RootDocNo_P = DocumentSearch_PT."Source No.") OR
                                                      (RootDocNo_P = PurchRcptHeader_LT."Order No.");
              DocumentSearch_PT.Insert();
            until PurchRcptHeader_LT.Next() = 0;
          end;
        
          //Invoice
          PurchInvoiceHeader_LT.Reset();
          PurchInvoiceHeader_LT.SetRange("Order No.",PurchHeader_PT."No.");
          if PurchInvoiceHeader_LT.Find('-') then begin
            repeat
              NextEntryNo_L += 1;
              DocumentSearch_PT.Init();
              DocumentSearch_PT."Document No." := RootDocNo_P;
              DocumentSearch_PT."Document Type" := DocumentSearch_PT."Document Type"::"Posted Purch. Invoice";
              DocumentSearch_PT."Entry No." := NextEntryNo_L;
              DocumentSearch_PT.Indentation := Indentation_P + 1;
              DocumentSearch_PT."Source Type" := Database::"Purch. Inv. Header";
              DocumentSearch_PT."Source Subtype" := 0;
              DocumentSearch_PT."Source No." := PurchInvoiceHeader_LT."No.";
              DocumentSearch_PT.Description := CopyStr(StrSubstNo(Text004_L,PurchInvoiceLine_LT."Document No."),1,80);
              DocumentSearch_PT."Order No." := PurchInvoiceHeader_LT."Order No.";
              DocumentSearch_PT."Destination Type" := DocumentSearch_PT."Destination Type"::Vendor;
              DocumentSearch_PT."Destination No." := PurchHeader_PT."Buy-from Vendor No.";
              DocumentSearch_PT."Destination Name" := PurchHeader_PT."Buy-from Vendor Name";
              DocumentSearch_PT."Attached To Entry No." := LastEntry_P;
              DocumentSearch_PT."Posting Date" := PurchInvoiceHeader_LT."Posting Date";
              DocumentSearch_PT."Originally Searched" := (RootDocNo_P = DocumentSearch_PT."Source No.") OR
                                                      (RootDocNo_P = PurchInvoiceHeader_LT."Order No.");
              DocumentSearch_PT.Insert();
            until PurchInvoiceHeader_LT.Next() = 0;
          end;
        end;
        */

    end;

    local procedure GetAssignedSalesDocuments(var SalesHeader_PT: Record "Sales Header" temporary; LastEntry_P: Integer; var DocumentSearch_PT: Record "BET FN Document Search"; RootDocNo_P: Code[20]; Indentation_P: Integer)
    var
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShptLine_LT: Record "Posted Whse. Shipment Line";
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        PurchaseLine_LT: Record "Purchase Line";
        TempReturnReceiptHeader_LTT: Record "Return Receipt Header" temporary;
        TempSalesCrMemoHeader_LTT: Record "Sales Cr.Memo Header" temporary;
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        TempSalesInvoiceHeader_LTT: Record "Sales Invoice Header" temporary;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        TempSalesShptHeader_LTT: Record "Sales Shipment Header" temporary;
        TempWhseShptHeader_LTT: Record "Warehouse Shipment Header" temporary;
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        BelongsToRoot_L: Boolean;
        OriginalSearched_L: Boolean;
        LastAttachedToEntryNo_L: Integer;
        NextEntryNo_L: Integer;
        InvoiceLbl: Label 'Sales Invoice %1', Comment = '%1';
        PackageArchiveLbl: Label 'Package Archive %1', Comment = '%1';
        PostedInvoiceLbl: Label 'Posted Sales Invoice %1', Comment = '%1';
        PostedSalesShipmentLbl: Label 'Posted Warehouse Shipment %1 (%2)', Comment = '%1 %2';
        PurchaseSpecialLbl: Label 'Purchase Order (special) %1', Comment = '%1';
        SalesShipmentLbl: Label 'Warehouse Shipment %1', Comment = '%1';
        ShipmentLbl: Label 'Sales Shipment %1', Comment = '%1';
        TempSalesShptHeaderByWhseShip: List of [Code[20]];
    begin
        NextEntryNo_L := LastEntry_P;

        // Purchase Orders (Special)
        TempPurchaseHeader_LTT.Reset();
        TempPurchaseHeader_LTT.DeleteAll();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Special Order", true);
        PurchaseLine_LT.SetRange("Special Order Sales No.", SalesHeader_PT."No.");
        if PurchaseLine_LT.FindSet() then
            repeat
                if not TempPurchaseHeader_LTT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.") then begin
                    TempPurchaseHeader_LTT.Init();
                    TempPurchaseHeader_LTT."Document Type" := PurchaseLine_LT."Document Type";
                    TempPurchaseHeader_LTT."No." := PurchaseLine_LT."Document No.";
                    TempPurchaseHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = SalesHeader_PT."No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Purch. Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Purchase Header",
                                         PurchaseLine_LT."Document Type".AsInteger(),
                                         PurchaseLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PurchaseSpecialLbl, PurchaseLine_LT."Document No."), 1, 80),
                                         SalesHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );

                end;
            until PurchaseLine_LT.Next() = 0;

        // Purchase Orders (Direct)
        //TempPurchaseHeader_LTT.Reset();
        //TempPurchaseHeader_LTT.DeleteAll();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Drop Shipment", true);
        PurchaseLine_LT.SetRange("Sales Order No.", SalesHeader_PT."No.");
        if PurchaseLine_LT.FindSet() then
            repeat
                if not TempPurchaseHeader_LTT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.") then begin
                    TempPurchaseHeader_LTT.Init();
                    TempPurchaseHeader_LTT."Document Type" := PurchaseLine_LT."Document Type";
                    TempPurchaseHeader_LTT."No." := PurchaseLine_LT."Document No.";
                    TempPurchaseHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = SalesHeader_PT."No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Purch. Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Purchase Header",
                                         PurchaseLine_LT."Document Type".AsInteger(),
                                         PurchaseLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PurchaseSpecialLbl, PurchaseLine_LT."Document No."), 1, 80),
                                         SalesHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );
                end;
            until PurchaseLine_LT.Next() = 0;

        // Warehouse Shipments per Sales Order
        TempWhseShptHeader_LTT.Reset();
        TempWhseShptHeader_LTT.DeleteAll();

        WhseShptLine_LT.Reset();
        WhseShptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        WhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
        WhseShptLine_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        WhseShptLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
        if WhseShptLine_LT.Find('-') then
            repeat
                if not TempWhseShptHeader_LTT.Get(WhseShptLine_LT."No.") then begin
                    WhseShptHeader_LT.Get(WhseShptLine_LT."No.");
                    TempWhseShptHeader_LTT.Init();
                    TempWhseShptHeader_LTT."No." := WhseShptLine_LT."No.";
                    TempWhseShptHeader_LTT.Insert();

                    NextEntryNo_L += 1;

                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = WhseShptLine_LT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Whse. Shipment",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Warehouse Shipment Header",
                                         0,
                                         WhseShptHeader_LT."No.",
                                         CopyStr(StrSubstNo(SalesShipmentLbl, WhseShptHeader_LT."No."), 1, 80),
                                         WhseShptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         0,
                                         0D,
                                         DocumentSearch_PT
                                         );
                end;
            until WhseShptLine_LT.Next() = 0;

        // Posted Warehouse Shipments
        PostedWhseShptLine_LT.Reset();
        PostedWhseShptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        PostedWhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
        PostedWhseShptLine_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        PostedWhseShptLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
        if PostedWhseShptLine_LT.Find('-') then
            repeat
                BelongsToRoot_L := false;

                TempSalesInvoiceHeader_LTT.Reset();
                TempSalesInvoiceHeader_LTT.DeleteAll();
                TempSalesShptHeader_LTT.Reset();
                TempSalesShptHeader_LTT.DeleteAll();
                TempSalesHeader_LTT.Reset();
                TempSalesHeader_LTT.DeleteAll();
                TempSalesCrMemoHeader_LTT.Reset();
                TempSalesCrMemoHeader_LTT.DeleteAll();
                TempReturnReceiptHeader_LTT.Reset();
                TempReturnReceiptHeader_LTT.DeleteAll();

                if not TempWhseShptHeader_LTT.Get(PostedWhseShptLine_LT."No.") then begin
                    TempWhseShptHeader_LTT.Init();
                    TempWhseShptHeader_LTT."No." := PostedWhseShptLine_LT."No.";
                    TempWhseShptHeader_LTT.Insert();

                    NextEntryNo_L += 1;


                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = PostedWhseShptLine_LT."Whse. Shipment No.") or
                                          (RootDocNo_P = PostedWhseShptLine_LT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Whse. Shipment",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Posted Whse. Shipment Header",
                                         0,
                                         PostedWhseShptLine_LT."No.",
                                         CopyStr(StrSubstNo(PostedSalesShipmentLbl, PostedWhseShptLine_LT."Whse. Shipment No.", PostedWhseShptLine_LT."No."), 1, 80),
                                         PostedWhseShptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         PostedWhseShptLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );


                    LastAttachedToEntryNo_L := DocumentSearch_PT."Entry No.";

                    //Pakete
                    PackageHeaderArchive_LT.Reset();
                    PackageHeaderArchive_LT.SetCurrentKey("Posted Ship. No.");
                    PackageHeaderArchive_LT.SetRange("Posted Ship. No.", PostedWhseShptLine_LT."No.");
                    if PackageHeaderArchive_LT.FindSet() then
                        repeat
                            NextEntryNo_L += 1;

                            InsertDocumentSearch(RootDocNo_P,
                                                 DocumentSearch_PT."Document Type"::"Package Archive",
                                                 NextEntryNo_L,
                                                 Indentation_P + 2,
                                                 Database::"BET FN Package Header Archive",
                                                 0,
                                                 PackageHeaderArchive_LT."No.",
                                                 CopyStr(StrSubstNo(PackageArchiveLbl, PackageHeaderArchive_LT."No."), 1, 80),
                                                 PostedWhseShptLine_LT."Source No.",
                                                 DocumentSearch_PT."Destination Type"::Customer,
                                                 SalesHeader_PT."Sell-to Customer No.",
                                                 SalesHeader_PT."Sell-to Customer Name",
                                                 BelongsToRoot_L,
                                                 LastAttachedToEntryNo_L,
                                                 PostedWhseShptLine_LT."Posting Date",
                                                 DocumentSearch_PT
                                                 );

                        until PackageHeaderArchive_LT.Next() = 0;

                    // Sales Shipments
                    if SalesShptHeader_LT.Get(PostedWhseShptLine_LT."Posted Source No.") then
                        if not TempSalesShptHeader_LTT.Get(SalesShptHeader_LT."No.") then begin
                            TempSalesShptHeader_LTT.Init();
                            TempSalesShptHeader_LTT."No." := SalesShptHeader_LT."No.";
                            TempSalesShptHeader_LTT.Insert();

                            // collect all sales shipment headers based on warehouse shipment. List is later used to exclude the already found sales shipments to not show them twice.
                            if not TempSalesShptHeaderByWhseShip.Contains(SalesShptHeader_LT."No.") then
                                TempSalesShptHeaderByWhseShip.Add(SalesShptHeader_LT."No.");

                            NextEntryNo_L += 1;
                            InsertDocumentSearch(RootDocNo_P,
                                                 DocumentSearch_PT."Document Type"::"Sales Shipment",
                                                 NextEntryNo_L,
                                                 Indentation_P + 2,
                                                 Database::"Sales Shipment Header",
                                                 0,
                                                 SalesShptHeader_LT."No.",
                                                 CopyStr(StrSubstNo(ShipmentLbl, SalesShptHeader_LT."No."), 1, 80),
                                                 SalesShptHeader_LT."Order No.",
                                                 DocumentSearch_PT."Destination Type"::Customer,
                                                 SalesHeader_PT."Sell-to Customer No.",
                                                 SalesHeader_PT."Sell-to Customer Name",
                                                 BelongsToRoot_L,
                                                 LastAttachedToEntryNo_L,
                                                 PostedWhseShptLine_LT."Posting Date",
                                                 DocumentSearch_PT
                                                 );

                            // unposted Sales Invoices
                            SalesLine_LT.Reset();
                            SalesLine_LT.SetCurrentKey("Document Type", "Shipment No.", "Shipment Line No.");
                            SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Invoice);
                            SalesLine_LT.SetRange("Shipment No.", SalesShptHeader_LT."No.");
                            if SalesLine_LT.FindSet() then
                                repeat

                                    if not TempSalesInvoiceHeader_LTT.Get(SalesLine_LT."Document No.") then begin
                                        TempSalesInvoiceHeader_LTT.Init();
                                        TempSalesInvoiceHeader_LTT."No." := SalesLine_LT."Document No.";
                                        TempSalesInvoiceHeader_LTT.Insert();

                                        NextEntryNo_L += 1;
                                        OriginalSearched_L := BelongsToRoot_L or
                                                              (RootDocNo_P = DocumentSearch_PT."Source No.");

                                        InsertDocumentSearch(RootDocNo_P,
                                                             DocumentSearch_PT."Document Type"::Invoice,
                                                             NextEntryNo_L,
                                                             Indentation_P + 2,
                                                             Database::"Sales Header",
                                                             SalesLine_LT."Document Type".AsInteger(),
                                                             SalesLine_LT."Document No.",
                                                             CopyStr(StrSubstNo(InvoiceLbl, SalesLine_LT."Document No."), 1, 80),
                                                             SalesShptHeader_LT."Order No.",
                                                             DocumentSearch_PT."Destination Type"::Customer,
                                                             SalesHeader_PT."Sell-to Customer No.",
                                                             SalesHeader_PT."Sell-to Customer Name",
                                                             OriginalSearched_L,
                                                             LastAttachedToEntryNo_L,
                                                             SalesLine_LT."Posting Date",
                                                             DocumentSearch_PT
                                                             );
                                    end;
                                until SalesLine_LT.Next() = 0;

                        end;

                    // Posted Sales Invoices per Sales Shipment
                    SalesInvoiceLine_LT.Reset();
                    SalesInvoiceLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
                    SalesInvoiceLine_LT.SetRange("Shipment No.", SalesShptHeader_LT."No.");
                    if SalesInvoiceLine_LT.FindSet() then
                        repeat
                            if not TempSalesInvoiceHeader_LTT.Get(SalesInvoiceLine_LT."Document No.") then begin
                                TempSalesInvoiceHeader_LTT.Init();
                                TempSalesInvoiceHeader_LTT."No." := SalesInvoiceLine_LT."Document No.";
                                TempSalesInvoiceHeader_LTT.Insert();

                                NextEntryNo_L += 1;
                                OriginalSearched_L := BelongsToRoot_L or
                                                      (RootDocNo_P = DocumentSearch_PT."Source No.");

                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::"Posted Invoice",
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"Sales Invoice Header",
                                                     0,
                                                     SalesInvoiceLine_LT."Document No.",
                                                     CopyStr(StrSubstNo(PostedInvoiceLbl, SalesInvoiceLine_LT."Document No."), 1, 80),
                                                     SalesInvoiceLine_LT."Order No.",
                                                     DocumentSearch_PT."Destination Type"::Customer,
                                                     SalesHeader_PT."Sell-to Customer No.",
                                                     SalesHeader_PT."Sell-to Customer Name",
                                                     OriginalSearched_L,
                                                     LastAttachedToEntryNo_L,
                                                     SalesInvoiceLine_LT."Posting Date",
                                                     DocumentSearch_PT
                                                     );

                                LastAttachedToEntryNo_L := DocumentSearch_PT."Entry No.";
                            end;
                        until SalesInvoiceLine_LT.Next() = 0;
                end;
            until PostedWhseShptLine_LT.Next() = 0;

        // TODO: Muss angepasst werden
        /*
        // Sales Return Orders
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::"Return Order");
        SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
        SalesLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Sales Return Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(CreditMemoLbl, SalesLine_LT."Document No."), 1, 80),
                                         SalesLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         SalesLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                    // Warehouse Receipts & // Posted Warehouse Receipts
                    WarehouseReceiptLine_LT.Reset();
                    WarehouseReceiptLine_LT.SetCurrentKey("No.", "Source Document", "Source No.");
                    WarehouseReceiptLine_LT.SetRange("Source Document", WarehouseReceiptLine_LT."Source Document"::"Sales Return Order");
                    WarehouseReceiptLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                    if WarehouseReceiptLine_LT.FindSet() then
                        repeat
                            // Warehouse Receipts
                            if not TempWarehouseReceiptHeader_LTT.Get(WarehouseReceiptLine_LT."No.") and WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.") then begin
                                TempWarehouseReceiptHeader_LTT.Init();
                                TempWarehouseReceiptHeader_LTT."No." := WarehouseReceiptLine_LT."No.";
                                TempWarehouseReceiptHeader_LTT.Insert();

                                NextEntryNo_L += 1;
                                OriginalSearched_L := BelongsToRoot_L or
                                                      (RootDocNo_P = DocumentSearch_PT."Source No.");


                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"Warehouse Receipt Header",
                                                     0,
                                                     WarehouseReceiptLine_LT."No.",
                                                     CopyStr(StrSubstNo(WarehouseReceiptLineLbl, WarehouseReceiptLine_LT."No."), 1, 80),
                                                     WarehouseReceiptLine_LT."BET FN Order No",
                                                     DocumentSearch_PT."Destination Type"::Customer,
                                                     WarehouseReceiptHeader_LT."BET FN Destination No",
                                                     WarehouseReceiptHeader_LT."BET FN Destination Name",
                                                     OriginalSearched_L,
                                                     LastAttachedToEntryNo_L,
                                                     WarehouseReceiptHeader_LT."Posting Date",
                                                     DocumentSearch_PT
                                                    );
                            end;
                        until WarehouseReceiptLine_LT.Next() = 0;

                    // Posted Warehouse Receipts
                    PostedWhseReceiptLine_LT.Reset();
                    PostedWhseReceiptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.", "Posted Source Document", "Posted Source No.");
                    PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Sales Return Order");
                    PostedWhseReceiptLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                    if PostedWhseReceiptLine_LT.FindSet() then
                        repeat
                            if not TempPostedWhseReceiptHeader_LTT.Get(PostedWhseReceiptLine_LT."No.") and PostedWhseReceiptHeader_LT.Get(PostedWhseReceiptLine_LT."No.") then begin
                                TempPostedWhseReceiptHeader_LTT.Init();
                                TempPostedWhseReceiptHeader_LTT."No." := PostedWhseReceiptLine_LT."No.";
                                TempPostedWhseReceiptHeader_LTT.Insert();

                                NextEntryNo_L += 1;
                                OriginalSearched_L := BelongsToRoot_L or
                                                      (RootDocNo_P = DocumentSearch_PT."Source No.");

                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"Posted Whse. Receipt Header",
                                                     0,
                                                     PostedWhseReceiptHeader_LT."No.",
                                                     CopyStr(StrSubstNo(PostedWhseReceiptHeaderLbl, PostedWhseReceiptHeader_LT."No."), 1, 80),
                                                     SalesLine_LT."BET FN Returned Sales Order No",
                                                     DocumentSearch_PT."Destination Type"::Customer,
                                                     PostedWhseReceiptHeader_LT."BET FN Destination No",
                                                     PostedWhseReceiptHeader_LT."BET FN Destination Name",
                                                     OriginalSearched_L,
                                                     LastAttachedToEntryNo_L,
                                                     PostedWhseReceiptHeader_LT."Posting Date",
                                                     DocumentSearch_PT
                                                    );
                            end;
                        until PostedWhseReceiptLine_LT.Next() = 0;
                end;
            until SalesLine_LT.Next() = 0;

        // Posted Return Receipts
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
        ReturnReceiptLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if ReturnReceiptLine_LT.FindSet() then
            repeat
                if not TempReturnReceiptHeader_LTT.Get(ReturnReceiptLine_LT."Document No.") then begin
                    TempReturnReceiptHeader_LTT.Init();
                    TempReturnReceiptHeader_LTT."No." := ReturnReceiptLine_LT."Document No.";
                    TempReturnReceiptHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Sales Return Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Return Receipt Header",
                                         0,
                                         ReturnReceiptLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PostedReturnOrderLbl, ReturnReceiptLine_LT."Document No."), 1, 80),
                                         ReturnReceiptLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         ReturnReceiptLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                end;

            until ReturnReceiptLine_LT.Next() = 0;

        // Unposted Sales Credit Memos
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::"Credit Memo");
        SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
        SalesLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Cr. Memo",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(CreditMemoLbl, SalesLine_LT."Document No."), 1, 80),
                                         SalesLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         SalesLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );
                end;
            until SalesLine_LT.Next() = 0;

        // Posted Sales Credit Memos
        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
        SalesCrMemoLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if SalesCrMemoLine_LT.FindSet() then
            repeat
                if not TempSalesCrMemoHeader_LTT.Get(SalesCrMemoLine_LT."Document No.") then begin
                    TempSalesCrMemoHeader_LTT.Init();
                    TempSalesCrMemoHeader_LTT."No." := SalesCrMemoLine_LT."Document No.";
                    TempSalesCrMemoHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Cr. Memo",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Cr.Memo Header",
                                         0,
                                         SalesCrMemoLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PostedCreditMemoLbl, SalesCrMemoLine_LT."Document No."), 1, 80),
                                         SalesCrMemoLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         SalesCrMemoLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                end;

            until SalesCrMemoLine_LT.Next() = 0;
        */

        //if not POSTED BY WAREHOUSE SHIPMENT
        // Sales Shipments 
        SalesShptHeader_LT.Reset();
        SalesShptHeader_LT.SetRange("Order No.", SalesHeader_PT."No.");
        if SalesShptHeader_LT.FindSet() then
            repeat
                if not TempSalesShptHeaderByWhseShip.Contains(SalesShptHeader_LT."No.") then begin // exclude sales shipments created b warehouse shipments
                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = SalesShptHeader_LT."Order No.");

                    InsertDocumentSearch(RootDocNo_P,
                                          DocumentSearch_PT."Document Type"::"Sales Shipment",
                                          NextEntryNo_L,
                                          Indentation_P + 1,
                                          Database::"Sales Shipment Header",
                                          0,
                                          SalesShptHeader_LT."No.",
                                          CopyStr(StrSubstNo(ShipmentLbl, SalesShptHeader_LT."No."), 1, 80),
                                          SalesShptHeader_LT."Order No.",
                                          DocumentSearch_PT."Destination Type"::Customer,
                                          SalesHeader_PT."Sell-to Customer No.",
                                          SalesHeader_PT."Sell-to Customer Name",
                                          OriginalSearched_L,
                                          LastEntry_P,
                                          SalesShptHeader_LT."Posting Date",
                                          DocumentSearch_PT
                                          );
                end;
            until SalesShptHeader_LT.Next() = 0;

        // Posted Sales Invoice
        SalesInvoiceHeader_LT.Reset();
        SalesInvoiceHeader_LT.SetRange("Order No.", SalesHeader_PT."No."); // posted sales invoices created by warehouse shipments do have an empty order no.
        if SalesInvoiceHeader_LT.FindSet() then
            repeat
                NextEntryNo_L += 1;

                OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                      (RootDocNo_P = SalesInvoiceHeader_LT."Order No.");

                InsertDocumentSearch(RootDocNo_P,
                                     DocumentSearch_PT."Document Type"::"Posted Invoice",
                                     NextEntryNo_L,
                                     Indentation_P + 1,
                                     Database::"Sales Invoice Header",
                                     0,
                                     SalesInvoiceHeader_LT."No.",
                                     CopyStr(StrSubstNo(PostedInvoiceLbl, SalesInvoiceHeader_LT."No."), 1, 80),
                                     SalesInvoiceHeader_LT."Order No.",
                                     DocumentSearch_PT."Destination Type"::Customer,
                                     SalesHeader_PT."Sell-to Customer No.",
                                     SalesHeader_PT."Sell-to Customer Name",
                                     OriginalSearched_L,
                                     LastEntry_P,
                                     SalesInvoiceLine_LT."Posting Date",
                                     DocumentSearch_PT
                                     );
            until SalesInvoiceHeader_LT.Next() = 0;

        this.OnAfterGetAssignedSalesDocument(SalesHeader_PT, LastEntry_P, DocumentSearch_PT, RootDocNo_P, Indentation_P, NextEntryNo_L);
    end;

    local procedure GetFilterString(FilterString_P: Text): Text[1024]
    begin
        if FilterString_P <> '' then
            case SearchOption_G of
                0:
                    exit(ParaTallSmall_G + FilterString_P);
                1:
                    exit(ParaTallSmall_G + FilterString_P + '*');
                2:
                    exit(ParaTallSmall_G + '*' + FilterString_P + '*');
            end;
    end;

    local procedure GetPurchHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var PurchHeaderTemp_PT: Record "Purchase Header" temporary): Boolean
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
    begin
        PurchHeaderTemp_PT.Reset();
        PurchHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Purch. Order":
                exit(true);
            DocumentSearch_PT."Document Type"::"Purch. Invoice":
                begin
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    PurchLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchLine_LT.SetFilter("Receipt No.", '<>%1', '');
                    if PurchLine_LT.Find('-') then
                        repeat
                            if PurchRcptHeader_LT.Get(PurchLine_LT."Receipt No.") then
                                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PurchRcptHeader_LT."Order No.") and
                                   not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                        until PurchLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Purch. Invoice":
                begin
                    PurchInvoiceLine_LT.Reset();
                    PurchInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchInvoiceLine_LT.SetFilter(Type, '<>%1', PurchInvoiceLine_LT.Type::" ");
                    if PurchInvoiceLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PurchInvoiceLine_LT."Order No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PurchInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Purch. Receipt":
                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, DocumentSearch_PT."Order No.") and
                    not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                then begin
                    PurchHeaderTemp_PT.Init();
                    PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                    PurchHeaderTemp_PT.Insert();
                end;

            DocumentSearch_PT."Document Type"::"Whse. Receipt":
                begin
                    WhseRcptLine_LT.Reset();
                    WhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    WhseRcptLine_LT.SetRange("Source Subtype", WhseRcptLine_LT."Source Subtype"::"1");
                    if WhseRcptLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, WhseRcptLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until WhseRcptLine_LT.Next() = 0
                    else begin
                        WhseRcptLine_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                        WhseRcptLine_LT.SetRange("Source Subtype");
                        if WhseRcptLine_LT.Find('-') then
                            repeat
                                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, WhseRcptLine_LT."BET FN Order No") and
                                   not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                            until WhseRcptLine_LT.Next() = 0
                        else
                            exit(false);
                    end;
                end;

            DocumentSearch_PT."Document Type"::"Posted Whse. Receipt":
                begin
                    PostedWhseRcptLine_LT.Reset();
                    PostedWhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    PostedWhseRcptLine_LT.SetRange("Source Subtype", PostedWhseRcptLine_LT."Source Subtype"::"1");
                    if PostedWhseRcptLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PostedWhseRcptLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseRcptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::Advice:
                begin
                    AdviceLine_LT.Reset();
                    AdviceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    if AdviceLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, AdviceLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until AdviceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Advice":
                begin
                    PostedAdviceLine_LT.Reset();
                    PostedAdviceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    if PostedAdviceLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PostedAdviceLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PostedAdviceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
        end;

        exit(not PurchHeaderTemp_PT.IsEmpty());
    end;

    local procedure GetPurchHeaderArchive(var DocumentSearch_PT: Record "BET FN Document Search"; var PurchHeaderTemp_PT: Record "Purchase Header" temporary): Boolean
    var
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchHeaderArchive_LT: Record "Purchase Header Archive";
        PurchLine_LT: Record "Purchase Line";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
    begin
        PurchHeaderTemp_PT.Reset();
        PurchHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Purch. Order":
                exit(true);
            DocumentSearch_PT."Document Type"::"Purch. Invoice":
                begin
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    PurchLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchLine_LT.SetFilter("Receipt No.", '<>%1', '');
                    if PurchLine_LT.Find('-') then
                        repeat
                            if PurchRcptHeader_LT.Get(PurchLine_LT."Receipt No.") then begin
                                PurchHeaderArchive_LT.Reset();
                                PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                                PurchHeaderArchive_LT.SetRange("No.", PurchRcptHeader_LT."Order No.");
                                PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                                if PurchHeaderArchive_LT.FindFirst() and
                                   not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                            end;
                        until PurchLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Purch. Invoice":
                begin
                    PurchInvoiceLine_LT.Reset();
                    PurchInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchInvoiceLine_LT.SetFilter(Type, '<>%1', PurchInvoiceLine_LT.Type::" ");
                    if PurchInvoiceLine_LT.Find('-') then
                        repeat
                            PurchHeaderArchive_LT.Reset();
                            PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                            PurchHeaderArchive_LT.SetRange("No.", PurchInvoiceLine_LT."Order No.");
                            PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if PurchHeaderArchive_LT.FindFirst() and
                               not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PurchInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Purch. Receipt":
                begin
                    PurchHeaderArchive_LT.Reset();
                    PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                    PurchHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Order No.");
                    PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                    if PurchHeaderArchive_LT.FindFirst() and
                       not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                    then begin
                        PurchHeaderTemp_PT.Init();
                        PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                        PurchHeaderTemp_PT.Insert();
                    end;
                end;

            DocumentSearch_PT."Document Type"::"Whse. Receipt":
                begin
                    WhseRcptLine_LT.Reset();
                    WhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    WhseRcptLine_LT.SetRange("Source Subtype", WhseRcptLine_LT."Source Subtype"::"1");
                    if WhseRcptLine_LT.Find('-') then
                        repeat
                            PurchHeaderArchive_LT.Reset();
                            PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                            PurchHeaderArchive_LT.SetRange("No.", WhseRcptLine_LT."Source No.");
                            PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if PurchHeaderArchive_LT.FindFirst() and
                               not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until WhseRcptLine_LT.Next() = 0
                    else begin
                        WhseRcptLine_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                        WhseRcptLine_LT.SetRange("Source Subtype");
                        if WhseRcptLine_LT.Find('-') then
                            repeat
                                PurchHeaderArchive_LT.Reset();
                                PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                                PurchHeaderArchive_LT.SetRange("No.", WhseRcptLine_LT."BET FN Order No");
                                PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                                if PurchHeaderArchive_LT.FindFirst() and
                                   not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                            until WhseRcptLine_LT.Next() = 0
                        else
                            exit(false);
                    end;
                end;

            DocumentSearch_PT."Document Type"::"Posted Whse. Receipt":
                begin
                    PostedWhseRcptLine_LT.Reset();
                    PostedWhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    PostedWhseRcptLine_LT.SetRange("Source Subtype", PostedWhseRcptLine_LT."Source Subtype"::"1");
                    if PostedWhseRcptLine_LT.Find('-') then
                        repeat
                            PurchHeaderArchive_LT.Reset();
                            PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                            PurchHeaderArchive_LT.SetRange("No.", PostedWhseRcptLine_LT."Source No.");
                            PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if PurchHeaderArchive_LT.FindFirst() and
                               not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseRcptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
        end;

        exit(not PurchHeaderTemp_PT.IsEmpty());
    end;

    local procedure GetSalesHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var SalesHeaderTemp_PT: Record "Sales Header" temporary): Boolean
    var
        PostedWhseShptLine_LT: Record "Posted Whse. Shipment Line";
        SalesHeader2_LT: Record "Sales Header";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
    begin
        SalesHeaderTemp_PT.Reset();
        SalesHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Sales Order":
                exit(true);
            DocumentSearch_PT."Document Type"::Invoice:
                if SalesHeader2_LT.Get(Enum::"Sales Document Type".FromInteger(DocumentSearch_PT."Source Subtype"), DocumentSearch_PT."Source No.") then begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", Enum::"Sales Document Type".FromInteger(DocumentSearch_PT."Source Subtype"));
                    SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesLine_LT.SetFilter("Shipment No.", '<>%1', '');
                    if SalesLine_LT.Find('-') then
                        repeat
                            if SalesShptHeader_LT.Get(SalesLine_LT."Shipment No.") then
                                if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesShptHeader_LT."Order No.") and
                                    not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                                then begin
                                    SalesHeaderTemp_PT.Init();
                                    SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                    SalesHeaderTemp_PT.Insert();
                                end;
                        until SalesLine_LT.Next() = 0
                    else
                        exit(false);
                end else
                    exit(false);
            DocumentSearch_PT."Document Type"::"Posted Invoice":
                begin
                    SalesInvoiceLine_LT.Reset();
                    SalesInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
                    if SalesInvoiceLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesInvoiceLine_LT."Order No.") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until SalesInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Sales Shipment":
                if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, DocumentSearch_PT."Order No.") and
                    not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                then begin
                    SalesHeaderTemp_PT.Init();
                    SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                    SalesHeaderTemp_PT.Insert();
                end;
            DocumentSearch_PT."Document Type"::"Whse. Shipment":
                begin
                    WhseShptLine_LT.Reset();
                    WhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    WhseShptLine_LT.SetRange("Source Subtype", WhseShptLine_LT."Source Subtype"::"1");
                    if WhseShptLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, WhseShptLine_LT."Source No.") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until WhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Whse. Shipment":
                begin
                    PostedWhseShptLine_LT.Reset();
                    PostedWhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    PostedWhseShptLine_LT.SetRange("Source Subtype", PostedWhseShptLine_LT."Source Subtype"::"1");
                    if PostedWhseShptLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, PostedWhseShptLine_LT."Source No.") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;

        // TODO: Muss angepasst werden
        /*
        DocumentSearch_PT."Document Type"::"Cr. Memo", DocumentSearch_PT."Document Type"::"Sales Return Order":
            if SalesHeader2_LT.Get(DocumentSearch_PT."Source Subtype", DocumentSearch_PT."Source No.") then begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
                SalesLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                if SalesLine_LT.Find('-') then
                    repeat
                        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesLine_LT."BET FN Returned Sales Order No") and
                           not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                        then begin
                            SalesHeaderTemp_PT.Init();
                            SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                            SalesHeaderTemp_PT.Insert();
                        end;
                    until SalesLine_LT.Next() = 0
                else
                    exit(false);
            end else
                exit(false);

        DocumentSearch_PT."Document Type"::"Posted Cr. Memo":
            begin

                SalesCrMemoLine_LT.Reset();
                SalesCrMemoLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
                SalesCrMemoLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                if SalesCrMemoLine_LT.Find('-') then
                    repeat
                        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesCrMemoLine_LT."BET FN Returned Sales Order No") and
                           not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                        then begin
                            SalesHeaderTemp_PT.Init();
                            SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                            SalesHeaderTemp_PT.Insert();
                        end;
                    until SalesCrMemoLine_LT.Next() = 0
                else
                    exit(false);
            end;

        DocumentSearch_PT."Document Type"::"Posted Sales Return Order":
            begin

                ReturnReceiptLine_LT.Reset();
                ReturnReceiptLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                ReturnReceiptLine_LT.SetFilter(Type, '<>%1', ReturnReceiptLine_LT.Type::" ");
                ReturnReceiptLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                if ReturnReceiptLine_LT.Find('-') then
                    repeat
                        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, ReturnReceiptLine_LT."BET FN Returned Sales Order No") and
                           not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                        then begin
                            SalesHeaderTemp_PT.Init();
                            SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                            SalesHeaderTemp_PT.Insert();
                        end;
                    until ReturnReceiptLine_LT.Next() = 0
                else
                    exit(false);
            end;
        */
        end;

        exit(not SalesHeaderTemp_PT.IsEmpty());
    end;

    local procedure GetSalesHeaderArchive(var DocumentSearch_PT: Record "BET FN Document Search"; var SalesHeaderTemp_PT: Record "Sales Header" temporary): Boolean
    var
        PostedWhseShptLine_LT: Record "Posted Whse. Shipment Line";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
    begin
        SalesHeaderTemp_PT.Reset();
        SalesHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Sales Order":
                exit(true);
            DocumentSearch_PT."Document Type"::Invoice:
                begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesLine_LT.SetFilter("Shipment No.", '<>%1', '');
                    if SalesLine_LT.Find('-') then
                        repeat
                            if SalesShptHeader_LT.Get(SalesLine_LT."Shipment No.") then begin
                                SalesHeaderArchive_LT.Reset();
                                SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                                SalesHeaderArchive_LT.SetRange("No.", SalesShptHeader_LT."Order No.");
                                SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                                if SalesHeaderArchive_LT.FindFirst() and
                                   not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                                then begin
                                    SalesHeaderTemp_PT.Init();
                                    SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                    SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                    SalesHeaderTemp_PT.Insert();
                                end;
                            end;
                        until SalesLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Invoice":
                begin
                    SalesInvoiceLine_LT.Reset();
                    SalesInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
                    if SalesInvoiceLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", SalesInvoiceLine_LT."Order No.");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until SalesInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Sales Shipment":
                begin
                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                    SalesHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Order No.");
                    SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                    if SalesHeaderArchive_LT.FindFirst() and
                       not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                    then begin
                        SalesHeaderTemp_PT.Init();
                        SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                        SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                        SalesHeaderTemp_PT.Insert();
                    end;
                end;
            DocumentSearch_PT."Document Type"::"Whse. Shipment":
                begin
                    WhseShptLine_LT.Reset();
                    WhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    WhseShptLine_LT.SetRange("Source Subtype", WhseShptLine_LT."Source Subtype"::"1");
                    if WhseShptLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", WhseShptLine_LT."Source No.");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until WhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Whse. Shipment":
                begin
                    PostedWhseShptLine_LT.Reset();
                    PostedWhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    PostedWhseShptLine_LT.SetRange("Source Subtype", PostedWhseShptLine_LT."Source Subtype"::"1");
                    if PostedWhseShptLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", PostedWhseShptLine_LT."Source No.");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;

        // TODO: Muss angepasst werden
        /*
        DocumentSearch_PT."Document Type"::"Cr. Memo", DocumentSearch_PT."Document Type"::"Sales Return Order":
            begin

                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
                SalesLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                if SalesLine_LT.Find('-') then
                    repeat
                        SalesHeaderArchive_LT.Reset();
                        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                        SalesHeaderArchive_LT.SetRange("No.", SalesLine_LT."BET FN Returned Sales Order No");
                        SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                        if SalesHeaderArchive_LT.FindFirst() and
                           not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                        then begin
                            SalesHeaderTemp_PT.Init();
                            SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                            SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                            SalesHeaderTemp_PT.Insert();
                        end;
                    until SalesLine_LT.Next() = 0
                else
                    exit(false);
            end;

        DocumentSearch_PT."Document Type"::"Posted Cr. Memo":
            begin

                SalesCrMemoLine_LT.Reset();
                SalesCrMemoLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
                SalesCrMemoLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                if SalesCrMemoLine_LT.Find('-') then
                    repeat
                        SalesHeaderArchive_LT.Reset();
                        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                        SalesHeaderArchive_LT.SetRange("No.", SalesCrMemoLine_LT."BET FN Returned Sales Order No");
                        SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                        if SalesHeaderArchive_LT.FindFirst() and
                           not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                        then begin
                            SalesHeaderTemp_PT.Init();
                            SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                            SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                            SalesHeaderTemp_PT.Insert();
                        end;

                    until SalesCrMemoLine_LT.Next() = 0
                else
                    exit(false);
            end;

        DocumentSearch_PT."Document Type"::"Posted Sales Return Order":
            begin

                ReturnReceiptLine_LT.Reset();
                ReturnReceiptLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                ReturnReceiptLine_LT.SetFilter(Type, '<>%1', ReturnReceiptLine_LT.Type::" ");
                ReturnReceiptLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                if ReturnReceiptLine_LT.Find('-') then
                    repeat
                        SalesHeaderArchive_LT.Reset();
                        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                        SalesHeaderArchive_LT.SetRange("No.", ReturnReceiptLine_LT."BET FN Returned Sales Order No");
                        SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                        if SalesHeaderArchive_LT.FindFirst() and
                           not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                        then begin
                            SalesHeaderTemp_PT.Init();
                            SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                            SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                            SalesHeaderTemp_PT.Insert();
                        end;
                    until ReturnReceiptLine_LT.Next() = 0
                else
                    exit(false);
            end;
        */
        end;

        exit(not SalesHeaderTemp_PT.IsEmpty());
    end;

    #endregion
    #region InsertProcedures
    local procedure InsertDocumentSearch(DocumentNo_P: Code[20]; DocumentType_P: Option; EntryNo_P: Integer; Indentation_P: Integer; SourceType_P: Integer; SourceSubtype_P: Option; SourceNo_P: Code[20]; Description_P: Text; OrderNo_P: Code[20]; DestinationType_P: Option; DestinationNo_P: Code[20]; DestinationName_P: Text; OriginallySearched_P: Boolean; AttachedToEntryNo_P: Integer; PostingDate_P: Date; var DocumentSearch_PT: Record "BET FN Document Search")
    begin
        DocumentSearch_PT.Init();
        DocumentSearch_PT."Document No." := DocumentNo_P;
        DocumentSearch_PT."Document Type" := DocumentType_P;
        DocumentSearch_PT."Entry No." := EntryNo_P;
        DocumentSearch_PT.Indentation := Indentation_P;
        DocumentSearch_PT."Source Type" := SourceType_P;
        DocumentSearch_PT."Source Subtype" := SourceSubtype_P;
        DocumentSearch_PT."Source No." := SourceNo_P;
        DocumentSearch_PT.Description := CopyStr(Description_P, 1, MaxStrLen(DocumentSearch_PT.Description));
        DocumentSearch_PT."Order No." := OrderNo_P;
        DocumentSearch_PT."Destination Type" := DestinationType_P;
        DocumentSearch_PT."Destination No." := DestinationNo_P;
        DocumentSearch_PT."Destination Name" := CopyStr(DestinationName_P, 1, MaxStrLen(DocumentSearch_PT."Destination Name"));
        DocumentSearch_PT."Originally Searched" := OriginallySearched_P;
        DocumentSearch_PT."Attached To Entry No." := AttachedToEntryNo_P;
        DocumentSearch_PT."Posting Date" := PostingDate_P;

        OnBeforeInsertDocumentSearch(DocumentSearch_PT);

        DocumentSearch_PT.Insert();
    end;

    local procedure InsertPurchHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var PurchHeaderTemp_PT: Record "Purchase Header" temporary; RootDocNo_P: Code[20]; IsArchive_P: Boolean)
    var
        ArchivedPurchaseOrderLbl: Label 'Purchase Order Archive %1', Comment = '%1';
        PurchaseOrderLbl: Label 'Purchase Order %1', Comment = '%1';
    begin
        DocumentSearch_PT.Init();
        DocumentSearch_PT."Document No." := RootDocNo_P;
        DocumentSearch_PT."Document Type" := DocumentSearch_PT."Document Type"::"Purch. Order";
        DocumentSearch_PT."Entry No." := DocumentSearch_PT."Entry No." + 1;
        DocumentSearch_PT.Indentation := Indentation_G + 1;
        DocumentSearch_PT."Source Type" := Database::"Purchase Header";
        DocumentSearch_PT."Source Subtype" := PurchHeaderTemp_PT."Document Type".AsInteger();
        DocumentSearch_PT."Source No." := PurchHeaderTemp_PT."No.";
        if not IsArchive_P then
            DocumentSearch_PT.Description := CopyStr(StrSubstNo(PurchaseOrderLbl, PurchHeaderTemp_PT."No."), 1, 80)
        else
            DocumentSearch_PT.Description := CopyStr(StrSubstNo(ArchivedPurchaseOrderLbl, PurchHeaderTemp_PT."No."), 1, 80);
        DocumentSearch_PT."Order No." := PurchHeaderTemp_PT."No.";
        DocumentSearch_PT."Destination Type" := DocumentSearch_PT."Destination Type"::Vendor;
        DocumentSearch_PT."Destination No." := PurchHeaderTemp_PT."Buy-from Vendor No.";
        DocumentSearch_PT."Destination Name" := PurchHeaderTemp_PT."Buy-from Vendor Name";
        DocumentSearch_PT."Attached To Entry No." := 0;

        OnBeforeInsertPurchHeader(DocumentSearch_PT);

        DocumentSearch_PT.Insert();
    end;

    local procedure InsertSalesHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var SalesHeaderTemp_PT: Record "Sales Header" temporary; RootDocNo_P: Code[20]; IsArchive_P: Boolean)
    var
        ArchivedOrderLbl: Label 'Sales Order Archive %1', Comment = '%1';
        OrderLbl: Label 'Sales Order %1', Comment = '%1';
    begin
        if not IsArchive_P then
            InsertDocumentSearch(RootDocNo_P,
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 DocumentSearch_PT."Entry No." + 1,
                                 Indentation_G + 1,
                                 Database::"Sales Header", //!!!
                                 SalesHeaderTemp_PT."Document Type".AsInteger(),
                                 SalesHeaderTemp_PT."No.",
                                 CopyStr(StrSubstNo(OrderLbl, SalesHeaderTemp_PT."No."), 1, 80), //!!!
                                 SalesHeaderTemp_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeaderTemp_PT."Sell-to Customer No.",
                                 SalesHeaderTemp_PT."Sell-to Customer Name",
                                 false,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 )
        else
            InsertDocumentSearch(RootDocNo_P,
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 DocumentSearch_PT."Entry No." + 1,
                                 Indentation_G + 1,
                                 Database::"Sales Header Archive",
                                 SalesHeaderTemp_PT."Document Type".AsInteger(),
                                 SalesHeaderTemp_PT."No.",
                                 CopyStr(StrSubstNo(ArchivedOrderLbl, SalesHeaderTemp_PT."No."), 1, 80), //!!!
                                 SalesHeaderTemp_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeaderTemp_PT."Sell-to Customer No.",
                                 SalesHeaderTemp_PT."Sell-to Customer Name",
                                 false,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );
    end;

    #endregion
    #region PreSearch

    local procedure PreSearchPurchDocuments(var DocumentSearch_PT: Record "BET FN Document Search")
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        PostedAdviceHeader_LT: Record "BET FN Posted Advice Header";
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        PurchCrMemoHeader_LT: Record "Purch. Cr. Memo Hdr.";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchHeader_LT: Record "Purchase Header";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        Found_L: Boolean;
        MaxCount_L: Integer;
    begin

        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Order);
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then // ML THK 17.04.12
            PurchHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then // ML THK 17.04.12
            PurchHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPurchaseOrdersLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchOrders(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if InclArchiv_G then begin
            PurchaseHeaderArchive_LT.Reset();
            PurchaseHeaderArchive_LT.SetRange("Document Type", PurchaseHeaderArchive_LT."Document Type"::Order);
            PurchaseHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
                PurchHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

            if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
                PurchHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

            Window_G.Update(4, FilteringArchivedPurchaseOrdersLbl);
            if PurchaseHeaderArchive_LT.FindSet() then begin
                Total_G := PurchaseHeaderArchive_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(PurchaseHeaderArchive_LT."No.", 0) then
                        if DetailSearchArchPurchOrders(DocumentSearch_PT, PurchaseHeaderArchive_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (PurchaseHeaderArchive_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Invoice);
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPurchaseInvoicesLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchInvoices(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PurchInvHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchInvHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchInvHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchInvHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchInvHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PurchInvHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPostedPurchaseInvoicesLbl);
        if PurchInvHeader_LT.FindSet() then begin
            Total_G := PurchInvHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchInvHeader_LT."No.", 0) then
                    if DetailSearchPostedPInvoices(DocumentSearch_PT, PurchInvHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchInvHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PurchRcptHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("BET FN Vendor Invoice No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPurchaseReceiptsLbl);
        if PurchRcptHeader_LT.FindSet() then begin
            Total_G := PurchRcptHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchRcptHeader_LT."No.", 0) then
                    if DetailSearchPurchRcpts(DocumentSearch_PT, PurchRcptHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchRcptHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        WhseRcptHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("BET FN Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("BET FN Vendor No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("BET FN Vendor Invoice No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringWarehouseReceiptsLbl);
        if WhseRcptHeader_LT.FindSet() then begin
            Total_G := WhseRcptHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(WhseRcptHeader_LT."No.", 0) then
                    if DetailSearchWhseRcpts(DocumentSearch_PT, WhseRcptHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (WhseRcptHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PostedWhseRcptHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then begin
            PostedWhseRcptHeader_LT.SetFilter("Whse. Receipt No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));
            if PostedWhseRcptHeader_LT.IsEmpty() then begin
                PostedWhseRcptHeader_LT.SetRange("Whse. Receipt No.");
                PostedWhseRcptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));
            end;
        end;
        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("BET FN Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("BET FN Vendor No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("BET FN Vendor Invoice No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPostedWarehouseReceiptsLbl);
        if PostedWhseRcptHeader_LT.FindSet() then begin
            Total_G := PostedWhseRcptHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PostedWhseRcptHeader_LT."No.", 0) then
                    if DetailSearchPostedWhseRcpts(DocumentSearch_PT, PostedWhseRcptHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PostedWhseRcptHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        AdviceHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            AdviceHeader_LT.SetFilter("Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
            AdviceHeader_LT.SetFilter("Target Location Code", DocumentSearch_PT.GetFilter("Location Filter"));
        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringAdvicesNotesLbl);
        if AdviceHeader_LT.FindSet() then begin
            Total_G := AdviceHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(AdviceHeader_LT."No.", 0) then
                    if DetailSearchAdvice(DocumentSearch_PT, AdviceHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (AdviceHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PostedAdviceHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));


        if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Target Location Code", DocumentSearch_PT.GetFilter("Location Filter"));

        Window_G.Update(4, FilteringPostedAdviceNotesLbl);
        if PostedAdviceHeader_LT.FindSet() then begin
            Total_G := PostedAdviceHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PostedAdviceHeader_LT."No.", 0) then
                    if DetailSearchPostedAdvice(DocumentSearch_PT, PostedAdviceHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PostedAdviceHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::"Return Order");
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPurchaseCreditMemosLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchReturnOrders(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        ReturnShipmentHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPostedPurchaseCreditMemosLbl);
        if ReturnShipmentHeader_LT.FindSet() then begin
            Total_G := ReturnShipmentHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(ReturnShipmentHeader_LT."No.", 0) then
                    if DetailSearchPostedPurchReturnOrders(DocumentSearch_PT, ReturnShipmentHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (ReturnShipmentHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::"Credit Memo");
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPurchaseCreditMemosLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchCrMemos(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        Found_L := false;
        PurchCrMemoHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPostedPurchaseCreditMemosLbl);
        if PurchCrMemoHeader_LT.FindSet() then begin
            Total_G := PurchCrMemoHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchCrMemoHeader_LT."No.", 0) then
                    if DetailSearchPostedPurchCrMemos(DocumentSearch_PT, PurchCrMemoHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchCrMemoHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        Window_G.Close();

    end;

    local procedure PreSearchSalesDocuments(var DocumentSearch_PT: Record "BET FN Document Search")
    var
        PostedWhseShptHeader_LT: Record "Posted Whse. Shipment Header";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        Found_L: Boolean;
        MaxCount_L: Integer;
    begin
        Indentation_G := 0;

        Found_L := false;
        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::Order] then begin
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            OnBeforeFindSalesHeader(SalesHeader_LT, DocumentSearch_PT);

            Total_G := 0;
            Window_G.Update(4, FilteringOrdersLbl);
            if SalesHeader_LT.FindSet(false) then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;
                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesOrders(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;

            if InclArchiv_G then begin
                SalesHeaderArchive_LT.Reset();
                SalesHeaderArchive_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
                SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

                if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("External Document No.",
                                                    GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

                if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

                if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

                if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

                OnBeforeFindSalesHeaderArchive(SalesHeaderArchive_LT, DocumentSearch_PT);

                Total_G := 0;
                Window_G.Update(4, FilteringArchivedOrdersLbl);
                if SalesHeaderArchive_LT.FindSet(false) then begin
                    Total_G := SalesHeaderArchive_LT.Count();
                    Count_G := 0;

                    repeat
                        if not DocumentSearch_PT.Get(SalesHeaderArchive_LT."No.", 0) then
                            if DetailSearchArchSalesOrders(DocumentSearch_PT, SalesHeaderArchive_LT) then begin
                                MaxCount_L += 1;
                                if not Found_L then
                                    Found_L := true;
                            end;
                        Count_G += 1;
                        Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                    until (SalesHeaderArchive_LT.Next() = 0) or
                          ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
                end;

                if Found_L then begin
                    Window_G.Close();
                    exit;
                end;
            end;
        end;


        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::Invoice] then begin
            Found_L := false;
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Invoice);
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));


            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            OnBeforeFindSalesHeader(SalesHeader_LT, DocumentSearch_PT);

            Total_G := 0;
            Window_G.Update(4, FilteringInvoicesLbl);
            if SalesHeader_LT.FindSet(false) then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesInvoices(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;


        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted Invoice"] then begin
            Found_L := false;
            SalesInvoiceHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            OnBeforeFindSalesInvoiceHeader(SalesInvoiceHeader_LT, DocumentSearch_PT);

            Total_G := 0;
            Window_G.Update(4, FilteringPostedInvoicesLbl);
            if SalesInvoiceHeader_LT.FindSet(false) then begin
                Total_G := SalesInvoiceHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesInvoiceHeader_LT."No.", 0) then
                        if DetailSearchPostedSInvoices(DocumentSearch_PT, SalesInvoiceHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesInvoiceHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted W. Shipment"] then begin
            Found_L := false;
            SalesShptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesShptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesShptHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesShptHeader_LT.SetFilter("Shipment Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesShptHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesShptHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Total_G := 0;
            Window_G.Update(4, FilteringSalesShipmentsLbl);
            if SalesShptHeader_LT.FindSet(false) then begin
                Total_G := SalesShptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesShptHeader_LT."No.", 0) then
                        if DetailSearchSalesShpts(DocumentSearch_PT, SalesShptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesShptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Whse. Shipment"] then begin
            Found_L := false;
            WhseShptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                WhseShptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                WhseShptHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                WhseShptHeader_LT.SetFilter("Shipment Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then begin
                WhseShptHeader_LT.SetRange("BET FN Destination Type", WhseShptHeader_LT."BET FN Destination Type"::Customer);
                WhseShptHeader_LT.SetFilter("BET FN Destination No", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));
            end;

            Window_G.Update(4, FilteringWarehouseShipmentsLbl);
            if WhseShptHeader_LT.FindSet() then begin
                Total_G := WhseShptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(WhseShptHeader_LT."No.", 0) then
                        if DetailSearchWShpts(DocumentSearch_PT, WhseShptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (WhseShptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted W. Shipment"] then begin
            Found_L := false;
            PostedWhseShptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then begin
                PostedWhseShptHeader_LT.SetFilter("Whse. Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));
                if PostedWhseShptHeader_LT.IsEmpty() then begin
                    PostedWhseShptHeader_LT.SetRange("Whse. Shipment No.");
                    PostedWhseShptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));
                end
            end;

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                PostedWhseShptHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                PostedWhseShptHeader_LT.SetFilter("Shipment Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then begin
                PostedWhseShptHeader_LT.SetRange("BET FN Destination Type", PostedWhseShptHeader_LT."BET FN Destination Type"::Customer);
                PostedWhseShptHeader_LT.SetFilter("BET FN Destination No", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));
            end;

            Total_G := 0;
            Window_G.Update(4, FilteringPostedWarehouseShipmentsLbl);
            if PostedWhseShptHeader_LT.FindSet(false) then begin
                Total_G := PostedWhseShptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(PostedWhseShptHeader_LT."No.", 0) then
                        if DetailSearchPostedWShpts(DocumentSearch_PT, PostedWhseShptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (PostedWhseShptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            OnAfterDocumentSearchPostedWhseShptHeader(DocumentSearch_PT, PostedWhseShptHeader_LT, MaxNoOfEntries_G, Found_L);

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Cr. Memo"] then begin
            Found_L := false;
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::"Credit Memo");
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringCreditMemosLbl);
            if SalesHeader_LT.FindSet() then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesCrMemos(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted Cr. Memo"] then begin
            Found_L := false;
            SalesCrMemoHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringPostedCreditMemosLbl);
            if SalesCrMemoHeader_LT.FindSet() then begin
                Total_G := SalesCrMemoHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesCrMemoHeader_LT."No.", 0) then
                        if DetailSearchPostedSalesCrMemos(DocumentSearch_PT, SalesCrMemoHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesCrMemoHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Return Order"] then begin
            Found_L := false;
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::"Return Order");
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringCreditMemosLbl);
            if SalesHeader_LT.FindSet() then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesReturnOrder(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted Return Order"] then begin
            Found_L := false;
            ReturnReceiptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringPostedCreditMemosLbl);
            if ReturnReceiptHeader_LT.FindSet() then begin
                Total_G := ReturnReceiptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(ReturnReceiptHeader_LT."No.", 0) then
                        if DetailSearchPostedSalesReturnOrder(DocumentSearch_PT, ReturnReceiptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (ReturnReceiptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
        end;


        Window_G.Close();
    end;

    #endregion
    #region Wrapper Functions

    procedure CallInsertDocumentSearch(DocumentNo: Code[20]; DocumentType: Option; EntryNo: Integer; Indentation: Integer; SourceType: Integer; SourceSubtype: Option; SourceNo: Code[20]; Description: Text; OrderNo: Code[20]; DestinationType: Option; DestinationNo: Code[20]; DestinationName: Text; OriginallySearched: Boolean; AttachedToEntryNo: Integer; PostingDate: Date; var TempDocumentSearch: Record "BET FN Document Search")
    begin
        InsertDocumentSearch(DocumentNo, DocumentType, EntryNo, Indentation, SourceType, SourceSubtype, SourceNo, Description, OrderNo, DestinationType, DestinationNo, DestinationName, OriginallySearched, AttachedToEntryNo, PostingDate, TempDocumentSearch);
    end;

    procedure CallGetSalesHeader(var TempDocumentSearch: Record "BET FN Document Search"; var TempSalesHeader: Record "Sales Header" temporary): Boolean
    begin
        exit(GetSalesHeader(TempDocumentSearch, TempSalesHeader));
    end;

    procedure CallInsertSalesHeader(var TempDocumentSearch: Record "BET FN Document Search"; var TempSalesHeader: Record "Sales Header" temporary; RootDocNo: Code[20]; IsArchive: Boolean)
    begin
        InsertSalesHeader(TempDocumentSearch, TempSalesHeader, RootDocNo, IsArchive);
    end;

    procedure CallGetAssignedSalesDocuments(var TempSalesHeader: Record "Sales Header" temporary; LastEntry: Integer; var TempDocumentSearch: Record "BET FN Document Search"; RootDocNo: Code[20]; Indentation: Integer)
    begin
        GetAssignedSalesDocuments(TempSalesHeader, LastEntry, TempDocumentSearch, RootDocNo, Indentation);
    end;

    procedure CallGetSalesHeaderArchive(var TempDocumentSearch: Record "BET FN Document Search"; var TempSalesHeader: Record "Sales Header" temporary): Boolean
    begin
        exit(GetSalesHeaderArchive(TempDocumentSearch, TempSalesHeader));
    end;

    procedure CallGetFilterString(FilterString_P: Text): Text[1024]
    begin
        exit(GetFilterString(FilterString_P));
    end;

    procedure CallDetailSearchPostedWShpts(var TempDocumentSearch: Record "BET FN Document Search"; PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"): Boolean
    var
        Result: Boolean;
    begin
        SetSkipDialogUpdate(true);
        Result := DetailSearchPostedWShpts(TempDocumentSearch, PostedWhseShipmentHeader);
        SetSkipDialogUpdate(false);
        exit(Result);
    end;

    #endregion
    #region IntegrationEvents

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDocumentSearch(var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchHeader(var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSalesHeader(var SalesHeader: Record "Sales Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSalesHeaderArchive(var SalesHeaderArchive: Record "Sales Header Archive"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSalesLine(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSalesLineArchive(var SalesLineArchive: Record "Sales Line Archive"; SalesHeaderArchive: Record "Sales Header Archive"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSalesInvoiceHeader(var SalesInvoiceHeader: Record "Sales Invoice Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSalesInvoiceLine(var SalesInvoiceLine: Record "Sales Invoice Line"; SalesInvoiceHeader: Record "Sales Invoice Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindReturnReceiptLine(var ReturnReceiptLine: Record "Return Receipt Line"; ReturnReceiptHeader: Record "Return Receipt Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPostedWhseReceiptLine(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPostedWhseShptLine(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPurchaseLine(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPurchaseRcptLine(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSalesShipmentLine(var SalesShipmentLine: Record "Sales Shipment Line"; SalesShipmentHeader: Record "Sales Shipment Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindWhseRcptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; WhseRcptHeader: Record "Warehouse Receipt Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindWhseShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WhseShptHeader: Record "Warehouse Shipment Header"; var BETFNDocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertSalesInvoice(var DocumentSearch: Record "BET FN Document Search"; SalesInvoiceHeader: Record "Sales Invoice Header"; var Copy: Boolean; RootDocNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterDocumentSearchPostedWhseShptHeader(var DocumentSearch: Record "BET FN Document Search"; var PostedWhseShptHeader: Record "Posted Whse. Shipment Header"; MaxNoOfEntries: Integer; var Found: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPostSalesCrMemoLine(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var DocumentSearch: Record "BET FN Document Search")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetAssignedSalesDocument(var TempSalesHeader: Record "Sales Header" temporary; LastEntry: Integer; var DocumentSearch: Record "BET FN Document Search"; RootDocNo: Code[20]; Indentation: Integer; var NextEntryNo: Integer)
    begin
    end;

    #endregion

}