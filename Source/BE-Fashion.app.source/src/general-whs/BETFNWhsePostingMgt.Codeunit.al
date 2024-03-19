/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
codeunit 5232651 "BET FN Whse Posting Mgt"
{


    procedure SalesHeaderCheckBinMandantoryLocation(SalesHeader_PT: Record "Sales Header")
    var
    // SalesLine_LT: Record "Sales Line";
    // WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    // LocationBinMandantory_L: Code[100];
    // CouldNotPostDocumentErr: Label 'Document %1 with line %2 could not be posted. Bin is mandatory for location.', Comment = '%1 %2';
    begin
        //prüfen, dass keine Rechnung/Gutschrift/Retoure direkt auf Stellplatz Mengen bucht...

        // Sinn nicht klar: Reklamationen mit Lagerplätzen müssen über WE gebucht werden, da Buchung immer "bin mandatory" am Lagerort prüft.
        exit;

        // if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice,
        //                                           SalesHeader_PT."Document Type"::"Credit Memo",
        //                                           SalesHeader_PT."Document Type"::"Return Order"])
        // then
        //     exit;

        // LocationBinMandantory_L := WHSGoodDataMgt_LC.GetLocationsBinMandantory();

        // // BEDAV USC 03.11.14...
        // if LocationBinMandantory_L = '' then
        //     exit;
        // // ... BEDAV USC 03.11.14

        // case SalesHeader_PT."Document Type" of
        //     SalesHeader_PT."Document Type"::Invoice:
        //         begin
        //             if not SalesHeader_PT.Ship then
        //                 exit;
        //             SalesLine_LT.Reset();
        //             SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        //             SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        //             SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        //             SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        //             SalesLine_LT.SetFilter("Location Code", LocationBinMandantory_L);
        //             SalesLine_LT.SetRange("Shipment No.", '');
        //             SalesLine_LT.SetFilter(Quantity, '<>%1', 0);
        //             if not SalesLine_LT.IsEmpty() then begin
        //                 SalesLine_LT.FindFirst();
        //                 Error(CouldNotPostDocumentErr, SalesLine_LT."Document No.", SalesLine_LT."Line No.");
        //             end;
        //         end;

        //     SalesHeader_PT."Document Type"::"Credit Memo":
        //         begin
        //             if not SalesHeader_PT.Receive then
        //                 exit;
        //             SalesLine_LT.Reset();
        //             SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        //             SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        //             SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        //             SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        //             SalesLine_LT.SetFilter("Location Code", LocationBinMandantory_L);
        //             SalesLine_LT.SetRange("Return Receipt No.", '');
        //             SalesLine_LT.SetFilter(Quantity, '<>%1', 0);
        //             if not SalesLine_LT.IsEmpty() then begin
        //                 SalesLine_LT.FindFirst();
        //                 Error(CouldNotPostDocumentErr, SalesLine_LT."Document No.", SalesLine_LT."Line No.");
        //             end;
        //         end;

        //     SalesHeader_PT."Document Type"::"Return Order":
        //         begin
        //             SalesLine_LT.Reset();
        //             SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        //             SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        //             SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        //             SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        //             SalesLine_LT.SetFilter("Location Code", LocationBinMandantory_L);
        //             SalesLine_LT.SetFilter(Quantity, '<>%1', 0);
        //             if not SalesLine_LT.IsEmpty() then begin
        //                 SalesLine_LT.FindFirst();
        //                 Error(CouldNotPostDocumentErr, SalesLine_LT."Document No.", SalesLine_LT."Line No.");
        //             end;
        //         end;
        // end;
    end;

    procedure PurchaseHeaderCheckBinMandantoryLocation(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
        LocationBinMandantory_L: Code[100];
        DocumentCouldNotBePostedErr: Label 'Document %1 with line %2 could not be posted. Bin is mandatory for location.', Comment = '%1 %2';
    begin
        //!! prüfen, dass keine Rechnung/Gutschrift/Retoure direkt auf Stellplatz Mengen bucht...
        if not (PurchHeader_PT."Document Type" in [PurchHeader_PT."Document Type"::Invoice,
                                                  PurchHeader_PT."Document Type"::"Credit Memo",
                                                  PurchHeader_PT."Document Type"::"Return Order"])
        then
            exit;

        LocationBinMandantory_L := WHSGoodDataMgt_LC.GetLocationsBinMandantory();

        // BEDAV USC 03.11.14...
        if LocationBinMandantory_L = '' then
            exit;
        // ... BEDAV USC 03.11.14

        case PurchHeader_PT."Document Type" of
            PurchHeader_PT."Document Type"::Invoice:
                begin
                    if not PurchHeader_PT.Receive then
                        exit;
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                    PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
                    PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
                    PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                    PurchLine_LT.SetFilter("Location Code", LocationBinMandantory_L);
                    PurchLine_LT.SetRange("Receipt No.", '');
                    PurchLine_LT.SetFilter(Quantity, '<>%1', 0);
                    if not PurchLine_LT.IsEmpty() then begin
                        PurchLine_LT.FindFirst();
                        Error(DocumentCouldNotBePostedErr, PurchLine_LT."Document No.", PurchLine_LT."Line No.");
                    end;
                end;

            PurchHeader_PT."Document Type"::"Credit Memo":
                begin
                    if not PurchHeader_PT.Ship then
                        exit;
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                    PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
                    PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
                    PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                    PurchLine_LT.SetFilter("Location Code", LocationBinMandantory_L);
                    PurchLine_LT.SetRange("Return Shipment No.", '');
                    PurchLine_LT.SetFilter(Quantity, '<>%1', 0);
                    if not PurchLine_LT.IsEmpty() then begin
                        PurchLine_LT.FindFirst();
                        Error(DocumentCouldNotBePostedErr, PurchLine_LT."Document No.", PurchLine_LT."Line No.");
                    end;
                end;

            PurchHeader_PT."Document Type"::"Return Order":
                begin
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                    PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
                    PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
                    PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                    PurchLine_LT.SetFilter("Location Code", LocationBinMandantory_L);
                    PurchLine_LT.SetFilter(Quantity, '<>%1', 0);
                    if not PurchLine_LT.IsEmpty() then begin
                        PurchLine_LT.FindFirst();
                        Error(DocumentCouldNotBePostedErr, PurchLine_LT."Document No.", PurchLine_LT."Line No.");
                    end;
                end;
        end;
    end;

    procedure TransOrdPostShptPreparePosting(var TransferHeader_PT: Record "Transfer Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangePostingDateQst: Label 'Should the Posting Date be changed to Workdate?';
    begin
        // BEDAV USC 04.12.14 ...
        if GuiAllowed() then
            if TransferHeader_PT."Posting Date" <> WorkDate() then
                if ConfirmManagement.GetResponse(ChangePostingDateQst, false) then begin
                    // ...BEDAV USC 04.12.14
                    TransferHeader_PT.Validate("Posting Date", WorkDate());
                    TransferHeader_PT.Modify();
                end;  // BEDAV USC 04.12.14

        // woher die Liefermengen eingetragen werden ist im Projekt zu definieren / zu programmieren
        /*
        
        //zu Liefernmengen IMMER auf Null am Anfang!
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.",TransferHeader_PT."No.");
        TransferLine_LT.SetRange("Derived From Line No.",0);
        TransferLine_LT.SetFilter(Quantity,'<>0');
        if TransferLine_LT.FindSet(true,false) then
          repeat
            TransferLine_LT.Validate("Qty. to Ship",0);
            TransferLine_LT.Modify();
          until TransferLine_LT.Next() = 0;
        
        // "zu Liefernmengen" eintragen
           //TBD...
        */

    end;

    procedure TransOrdPostRcptPreparePosting(var TransferHeader_PT: Record "Transfer Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangePostingDateQst: Label 'Should the Posting Date be changed to Workdate?';
    begin
        // BEDAV USC 04.12.14 ...
        if GuiAllowed() then
            if TransferHeader_PT."Posting Date" <> WorkDate() then
                if ConfirmManagement.GetResponse(ChangePostingDateQst, false) then begin
                    // ...BEDAV USC 04.12.14
                    TransferHeader_PT.Validate("Posting Date", WorkDate());
                    TransferHeader_PT.Modify();
                end;  // BEDAV USC 04.12.14

        // woher die Liefermengen eingetragen werden ist im Projekt zu definieren / zu programmieren
        /*
        
        //zu Liefernmengen IMMER auf Null am Anfang!
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.",TransferHeader_PT."No.");
        TransferLine_LT.SetRange("Derived From Line No.",0);
        TransferLine_LT.SetFilter(Quantity,'<>0');
        if TransferLine_LT.FindSet(true,false) then
          repeat
            TransferLine_LT.Validate("Qty. to Receive",0);
            TransferLine_LT.Modify();
          until TransferLine_LT.Next() = 0;
        
        // "zu Liefernmengen" eintragen
           //TBD...
        */

    end;

    procedure TransOrderPostWithoutTransPreparePosting(var TransferHeader_PT: Record "Transfer Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        ChangePostingDateQst: Label 'Should the Posting Date be changed to Workdate?';
    begin
        IsHandled := false;
        OnBeforeTransOrderPostWithoutTransPreparePosting(TransferHeader_PT, IsHandled);

        if IsHandled then
            exit;

        // BEDAV USC 04.12.14 ...
        if GuiAllowed() then
            if TransferHeader_PT."Posting Date" <> WorkDate() then
                if ConfirmManagement.GetResponse(ChangePostingDateQst, false) then begin
                    // ...BEDAV USC 04.12.14
                    TransferHeader_PT.Validate("Posting Date", WorkDate());
                    TransferHeader_PT.Modify();
                end;  // BEDAV USC 04.12.14

        // woher die Liefermengen eingetragen werden ist im Projekt zu definieren / zu programmieren
        /*
        
        //zu Liefernmengen IMMER auf Null am Anfang!
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.",TransferHeader_PT."No.");
        TransferLine_LT.SetRange("Derived From Line No.",0);
        TransferLine_LT.SetFilter(Quantity,'<>0');
        if TransferLine_LT.FindSet(true,false) then
          repeat
            TransferLine_LT.Validate("Qty. to Ship",0);
            TransferLine_LT.Validate("Qty. to Receive",0);
            TransferLine_LT.Modify();
          until TransferLine_LT.Next() = 0;
        
        // "zu Liefernmengen" eintragen
           //TBD...
        
        */

    end;

    procedure AdvicePostingPreparePosting(var AdviceHeader_PT: Record "BET FN Advice Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangePostingDateQst: Label 'Should the Posting Date be changed to Workdate?';
    begin
        // BEDAV USC 04.12.14 ...
        if GuiAllowed() then
            if AdviceHeader_PT."Posting Date" <> WorkDate() then
                if ConfirmManagement.GetResponse(ChangePostingDateQst, false) then begin //BEDAV CLI 05.10.15 Ticket #552
                                                                                         // ...BEDAV USC 04.12.14
                    AdviceHeader_PT.Validate("Posting Date", WorkDate());
                    AdviceHeader_PT.Modify();
                end;  // BEDAV USC 04.12.14

        // woher die Liefermengen eingetragen werden ist im Projekt zu definieren / zu programmieren
        /*
        
        //zunächst in allen Zeilen die Menge auf Null setzen
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.",AdviceHeader_PT."No.");
        if AdviceLine_LT.FindSet(true,false) then
          repeat
            AdviceLine_LT.Validate("Qty. to Ship Part 2. Quality",0);
            AdviceLine_LT.Validate("Qty. to Ship Total",0);
            AdviceLine_LT.Modify();
          until AdviceLine_LT.Next() = 0;
        
        // "zu Liefernmengen" eintragen
           //TBD...
        
        */

    end;

    procedure WhseTemplateSelectionFromBatch(var ItemJnlBatch: Record "Warehouse Journal Batch")
    var
        ItemJnlLine: Record "Warehouse Journal Line";
        ItemJnlTemplate: Record "Warehouse Journal Template";
        OpenFromBatch: Boolean;
    begin
        OpenFromBatch := true;
        ItemJnlTemplate.Get(ItemJnlBatch."Journal Template Name");
        ItemJnlTemplate.TestField("Page ID");
        ItemJnlBatch.TestField(Name);

        //ItemJnlLine.FilterGroup(2);
        ItemJnlLine.SetRange("Journal Template Name", ItemJnlTemplate.Name);
        ItemJnlLine.SetRange("Journal Batch Name", ItemJnlBatch.Name);
        ItemJnlLine.SetRange("Location Code", ItemJnlBatch."Location Code");
        //ItemJnlLine.FilterGroup(0);

        //ItemJnlLine."Journal Template Name" := ItemJnlBatch."Journal Template Name";
        ItemJnlLine."Journal Batch Name" := ItemJnlBatch.Name;
        ItemJnlLine."Location Code" := ItemJnlBatch."Location Code";
        Page.Run(ItemJnlTemplate."Page ID", ItemJnlLine);
    end;

    procedure FillInvJournalLineFromAdjBins(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        Item_LT: Record Item;
        TempItem_LTT: Record Item temporary;
        ItemJournalBatch_LT: Record "Item Journal Batch";
        Location_LT: Record Location;
        WarehouseEntry_LT: Record "Warehouse Entry";
        ConfirmManagement: Codeunit "Confirm Management";
        CalcQtyOnHand: Report "Calculate Inventory";
        Window_L: Dialog;
        a: Integer;
        Count1: Integer;
        Count2: Integer;
        GetItemsFromAssignedBinQst: Label 'Get Items from Assigned Bin?';
        ItemPreparationLbl: Label 'Preparation\item #1######## @2@@@@@@@@@@@@@@@@@@\line   #3######## @4@@@@@@@@@@@@@@@@@@', Comment = '%1 %2 %3 %4';
        JournalLineNotEmptyErr: Label 'Journal Line not empty.';
    begin
        if not ConfirmManagement.GetResponse(GetItemsFromAssignedBinQst, false) then
            exit;

        if not ItemJournalLine_PT.IsEmpty() then
            Error(JournalLineNotEmptyErr);

        ItemJournalBatch_LT.Get(ItemJournalLine_PT."Journal Template Name", ItemJournalLine_PT."Journal Batch Name");
        Location_LT.Get(ItemJournalBatch_LT."BET FN Location Code");
        Location_LT.TestField("Bin Mandatory", true);
        Location_LT.TestField("Adjustment Bin Code");

        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SetRange("Bin Code", Location_LT."Adjustment Bin Code");
        WarehouseEntry_LT.SetFilter("BET FN Remaining Quantity", '<> 0');
        Window_L.Open(ItemPreparationLbl);
        Count1 := WarehouseEntry_LT.Count();
        Count2 := Count1 div 100;
        if Count2 = 0 then
            Count2 := 1;
        a := 0;
        if WarehouseEntry_LT.Find('-') then
            repeat
                a += 1;
                if a mod Count2 = 0 then begin
                    Window_L.Update(1, WarehouseEntry_LT."Item No.");
                    Window_L.Update(2, Round(a / Count1 * 9999, 1));
                end;

                if not TempItem_LTT.Get(WarehouseEntry_LT."Item No.") then begin
                    TempItem_LTT."No." := WarehouseEntry_LT."Item No.";
                    TempItem_LTT.Insert();
                end;
            until WarehouseEntry_LT.Next() = 0;

        TempItem_LTT.Reset();
        Count1 := TempItem_LTT.Count();
        Count2 := Count1 div 100;
        if Count2 = 0 then
            Count2 := 1;
        a := 0;
        if TempItem_LTT.Find('-') then
            repeat
                a += 1;
                if a mod Count2 = 0 then begin
                    Window_L.Update(3, TempItem_LTT."No.");
                    Window_L.Update(4, Round(a / Count1 * 9999, 1));
                end;

                Clear(CalcQtyOnHand);
                CalcQtyOnHand.SetItemJnlLine(ItemJournalLine_PT);

                Clear(Item_LT);
                Item_LT.SetFilter("Location Filter", ItemJournalBatch_LT."BET FN Location Code");
                Item_LT.SetFilter("Date Filter", '..%1', ItemJournalBatch_LT."BET FN Inventory To Date");
                Item_LT.SetFilter("No.", TempItem_LTT."No.");
                // beterna FD 16.07.2021...
                // beterna SKe 11.02.2020 .. not supported in AL #todo
                // CalcQtyOnHand.SetPostingDateDocumentNo_FN(ItemJournalBatch_LT."Posting Date", ItemJournalBatch_LT."Document No.");
                // CalcQtyOnHand.SetZeroQty_FN(false);
                // CalcQtyOnHand.SetDontCreateLinesWithNoInv_FN(false);
                //Error('Not supported in BC/AL');
                // .. beterna SKe 11.02.2020
                CalcQtyOnHand.SetTableView(Item_LT);
                CalcQtyOnHand.InitializeRequest(ItemJournalBatch_LT."BET FN Posting Date", ItemJournalBatch_LT."BET FN Document No", true, false); // beterna FD 16.07.2021
                CalcQtyOnHand.UseRequestPage(false); // beterna FD 16.07.2021 TRUE
                CalcQtyOnHand.RunModal();
                Clear(CalcQtyOnHand);
            // ...beterna FD 16.07.2021
            until TempItem_LTT.Next() = 0;
        Window_L.Close();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransOrderPostWithoutTransPreparePosting(var TransferHeader: Record "Transfer Header"; var IsHandled: Boolean)
    begin
    end;
}

