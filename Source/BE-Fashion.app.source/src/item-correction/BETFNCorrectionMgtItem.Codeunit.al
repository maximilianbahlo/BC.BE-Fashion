/// <summary>
/// [item-correction]
/// Modules: 
/// </summary>
codeunit 5079311 "BET FN Correction Mgt Item"
{
    // BEDAV MTH 26.04.13 Permission für geb. Belege gesetzt
    // Fashion NOS: C/AL-Code entfernt, da keine Artikel-Änderungen zu übernehmen sind, da diese nicht in den jeweiligen Tabellen stehen
    // FN FL 18.04.16 Artikelkorrektur auf Query umgestellt, so dass diese Fkt. auch in MDM Systemen verwendet werden kann
    // beterna MTH 15.02.17 Ident Card berücksichtigen

    Permissions = TableData "Item Ledger Entry" = rm,
                  TableData "Sales Shipment Line" = rm,
                  TableData "Sales Invoice Line" = rm,
                  TableData "Sales Cr.Memo Line" = rm,
                  TableData "Purch. Rcpt. Line" = rm,
                  TableData "Purch. Inv. Line" = rm,
                  TableData "Purch. Cr. Memo Line" = rm,
                  TableData "Phys. Inventory Ledger Entry" = rm,
                  TableData "Sales Line Archive" = rm,
                  TableData "Purchase Line Archive" = rm,
                  TableData "Transfer Shipment Line" = rm,
                  TableData "Transfer Receipt Line" = rm,
                  TableData "Value Entry" = rm,
                  TableData "Return Shipment Line" = rm,
                  TableData "Return Receipt Line" = rm,
                  TableData "Posted Whse. Shipment Line" = rm;

    trigger OnRun()
    begin
        // FN FL 18.04.16...
        StartItemCorrection('', false);
        // ... FN FL 18.04.16
    end;

    [Scope('OnPrem')]
    procedure StartItemCorrection(ItemNoFilter_P: Text; AskQuestion_P: Boolean)
    var
        CorrectionEntryItem_LT: Record "BET FN Correction Entry Item";
        CorrectionEntryItem2_LT: Record "BET FN Correction Entry Item";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ItemCorrection_LQ: Query "BET FN Item Correction";
        ContinueQst: Label 'Start Item Correction. Continue?';
        ItemCorrectionTxt: Label 'Item Correction';
        ItemCorrectionSuccessfulMsg: Label 'Item Correction sucessfull.';
    begin
        // FN FL 18.04.16...
        // Info:
        //       Für MDM folgende Einrichtung:
        //           Tabelle CorrectionEntryItem_LT in die Verteilung übernehmen, ohnei die Felder "Correction Done,"...
        //           Tabelle Artikel, Feld "To Correct" NICHT in MDM Verteilung aufnehmen

        if AskQuestion_P then
            if not Confirm(ContinueQst, false) then
                exit;

        Clear(ItemCorrection_LQ);
        ItemCorrection_LQ.SetFilter(ItemNo_Filter, ItemNoFilter_P);
        ItemCorrection_LQ.SetRange(CorrectionDone_Filter, false);
        DialogMgt_LC.OpenQueryDialog(ItemCorrectionTxt);
        if ItemCorrection_LQ.Open() then begin
            while ItemCorrection_LQ.Read() do begin
                DialogMgt_LC.UpdateQueryDialogAsDonut(100);
                CorrectionEntryItem_LT.Reset();
                CorrectionEntryItem_LT.SetCurrentKey("Item No.", "Correction Done");
                CorrectionEntryItem_LT.SetRange("Item No.", ItemCorrection_LQ.ItemNo);
                CorrectionEntryItem_LT.SetRange("Correction Done", false);
                if CorrectionEntryItem_LT.FindSet(true, false) then begin
                    repeat
                        CorrectionEntryItem2_LT.Get(CorrectionEntryItem_LT."Entry No.");
                        if StartCorrection(CorrectionEntryItem2_LT) then begin

                            CorrectionEntryItem2_LT."Correction Done" := true;
                            CorrectionEntryItem2_LT."Corrcetion Done From User" := UserId();
                            CorrectionEntryItem2_LT."Corrcetion Done Date" := Today();
                            CorrectionEntryItem2_LT."Corrcetion Done Time" := Time();
                            CorrectionEntryItem2_LT.Modify();
                        end;
                    until CorrectionEntryItem_LT.Next() = 0;
                end;
            end;

            Commit();
        end;
        DialogMgt_LC.CloseQueryDialog();

        if AskQuestion_P then
            Message(ItemCorrectionSuccessfulMsg);
        // ... FN FL 18.04.16
    end;

    [Scope('OnPrem')]
    procedure CreateEntryLine(var Item_PT: Record Item; FieldNo_P: Integer; OldValue_P: Code[50]; NewValue_P: Code[50])
    var
        CorrectionEntry_LT: Record "BET FN Correction Entry Item";
        Field_LT: Record "Field";
        EntryNo_L: Integer;
        UpdateTxt: Label 'Update %1', Comment = '%1';
    begin
        CorrectionEntry_LT.Reset();
        if CorrectionEntry_LT.FindLast() then
            EntryNo_L := CorrectionEntry_LT."Entry No." + 1
        else
            EntryNo_L := 1;

        CorrectionEntry_LT.Init();
        CorrectionEntry_LT."Entry No." := EntryNo_L;
        CorrectionEntry_LT."Item No." := Item_PT."No.";
        CorrectionEntry_LT."Change Field" := FieldNo_P;
        CorrectionEntry_LT."Old Value" := OldValue_P;
        CorrectionEntry_LT."New Value" := NewValue_P;
        CorrectionEntry_LT."Change From User" := UserId();
        CorrectionEntry_LT."Change Date" := WorkDate();
        CorrectionEntry_LT."Change Time" := Time();

        Field_LT.Reset();
        if Field_LT.Get(27, FieldNo_P) then
            CorrectionEntry_LT.Description := StrSubstNo(UpdateTxt, Field_LT.FieldName);

        CorrectionEntry_LT.Insert(true);

        Item_PT."BET FN To Correct" := true;
    end;

    [Scope('OnPrem')]
    procedure StartCorrection(CorrectionEntry_PT: Record "BET FN Correction Entry Item"): Boolean
    var
        Item_LT: Record Item;
        IdentCard_LT: Record "BET FN Identification Card";
        BrandsAssigned_LT: Record "BET FN Brands Assigned";
        ItemCatVendor_LT: Record "BET FN Item Category Vendor";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        SalesLine_LT: Record "Sales Line";
        PurchLine_LT: Record "Purchase Line";
        ItemJnlLine_LT: Record "Item Journal Line";
        SalesShipLine_LT: Record "Sales Shipment Line";
        SalesInvLine_LT: Record "Sales Invoice Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        PurchRecLine_LT: Record "Purch. Rcpt. Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
        PhysInvLedger_LT: Record "Phys. Inventory Ledger Entry";
        SalesLineArchive_LT: Record "Sales Line Archive";
        PurchLineArchive_LT: Record "Purchase Line Archive";
        ValueEntry_LT: Record "Value Entry";
        ReturnShipmLine_LT: Record "Return Shipment Line";
        ReturnRecLine_LT: Record "Return Receipt Line";
        EAN_LT: Record "BET FN EAN";
        RequisitionLine_LT: Record "Requisition Line";
        NonstockItem_LT: Record "Nonstock Item";
        TransferLine_LT: Record "Transfer Line";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        TransferRecLine_LT: Record "Transfer Receipt Line";
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        WhsShipmLine_LT: Record "Warehouse Shipment Line";
        PostedWhsShipmLine_LT: Record "Posted Whse. Shipment Line";
        WhsRecLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        StocktakingDeprInv_LT: Record "BET FN Stocktaking Depr Invt";
        PostedWhsRecLine_LT: Record "Posted Whse. Receipt Line";
        StockkeepingUnit_LT: Record "Stockkeeping Unit";
    begin
        // FN FL 18.04.16...
        Item_LT.Reset();
        Item_LT.LockTable();
        if not Item_LT.Get(CorrectionEntry_PT."Item No.") then
            exit(false);

        Item_LT."BET FN To Correct" := false;
        Item_LT.Modify();
        // ... FN FL 18.04.16

        if (Item_LT."Vendor No." <> '') and
           (Item_LT."BET FN Brand" <> '') and
           not BrandsAssigned_LT.Get(Item_LT."Vendor No.", Item_LT."BET FN Brand")
        then begin
            BrandsAssigned_LT.Init();
            BrandsAssigned_LT.Validate("Vendor No.", Item_LT."Vendor No.");
            BrandsAssigned_LT.Validate("Brand Code", Item_LT."BET FN Brand");
            BrandsAssigned_LT.Insert();
        end;

        if not ItemCatVendor_LT.Get(Item_LT."Item Category Code", Item_LT."Vendor No.") then begin
            ItemCatVendor_LT.Init();
            ItemCatVendor_LT.Validate("Item Category Code", Item_LT."Item Category Code");
            ItemCatVendor_LT.Validate("Vendor No.", Item_LT."Vendor No.");
            ItemCatVendor_LT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
            ItemCatVendor_LT.Division := Item_LT."BET FN Division";
            ItemCatVendor_LT.Insert();
        end;

        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Variant Code");
        ItemLedgerEntry_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            ItemLedgerEntry_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            ItemLedgerEntry_LT.ModifyAll("BET FN Vendor Item No", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            ItemLedgerEntry_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            ItemLedgerEntry_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            ItemLedgerEntry_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            ItemLedgerEntry_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            ItemLedgerEntry_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then begin
            ItemLedgerEntry_LT.ModifyAll("BET FN Season Type", Item_LT."BET FN Season Type");
            ItemLedgerEntry_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
        end;

        SalesLine_LT.SetCurrentKey("No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            SalesLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            SalesLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            SalesLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            SalesLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            SalesLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            SalesLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            SalesLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            SalesLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            SalesLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            SalesLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            SalesLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            SalesLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            SalesLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            SalesLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            SalesLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("No.");
        PurchLine_LT.SetRange("No.", Item_LT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Description) then
            PurchLine_LT.ModifyAll(Description, Item_LT.Description);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            PurchLine_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            PurchLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            PurchLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            PurchLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            PurchLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            PurchLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            PurchLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            PurchLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            PurchLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            PurchLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            PurchLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            PurchLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            PurchLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            PurchLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            PurchLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then begin
            PurchLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
            PurchLine_LT.ModifyAll("BET FN Season Type", Item_LT."BET FN Season Type");
        end;

        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetCurrentKey("Item No.");
        ItemJnlLine_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            ItemJnlLine_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            ItemJnlLine_LT.ModifyAll("BET FN Vendor Item No", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            ItemJnlLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            ItemJnlLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            ItemJnlLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            ItemJnlLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            ItemJnlLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then begin
            ItemJnlLine_LT.ModifyAll("BET FN Season Type", Item_LT."BET FN Season Type");
            ItemJnlLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
        end;

        SalesShipLine_LT.Reset();
        SalesShipLine_LT.SetCurrentKey("No.");
        SalesShipLine_LT.SetRange(Type, SalesShipLine_LT.Type::Item);
        SalesShipLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            SalesShipLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            SalesShipLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            SalesShipLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            SalesShipLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            SalesShipLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            SalesShipLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            SalesShipLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            SalesShipLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            SalesShipLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            SalesShipLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            SalesShipLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            SalesShipLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            SalesShipLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            SalesShipLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            SalesShipLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        SalesInvLine_LT.Reset();
        SalesInvLine_LT.SetCurrentKey("No.");
        SalesInvLine_LT.SetRange(Type, SalesInvLine_LT.Type::Item);
        SalesInvLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            SalesInvLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            SalesInvLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            SalesInvLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            SalesInvLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            SalesInvLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            SalesInvLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            SalesInvLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            SalesInvLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            SalesInvLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            SalesInvLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            SalesInvLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            SalesInvLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            SalesInvLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            SalesInvLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            SalesInvLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetCurrentKey("No.");
        SalesCrMemoLine_LT.SetRange(Type, SalesCrMemoLine_LT.Type::Item);
        SalesCrMemoLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            SalesCrMemoLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            SalesCrMemoLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            SalesCrMemoLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            SalesCrMemoLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            SalesCrMemoLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            SalesInvLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        // Dimensionen beachten!
        PurchRecLine_LT.Reset();
        PurchRecLine_LT.SetCurrentKey(Type, "No.");
        PurchRecLine_LT.SetRange(Type, PurchRecLine_LT.Type::Item);
        PurchRecLine_LT.SetRange("No.", Item_LT."No.");
        PurchRecLine_LT.SetRange(Type, PurchRecLine_LT.Type::Item);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            PurchRecLine_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            PurchRecLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            PurchRecLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            PurchRecLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            PurchRecLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            PurchRecLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            PurchRecLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            PurchRecLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            PurchRecLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            PurchRecLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            PurchRecLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            PurchRecLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            PurchRecLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            PurchRecLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            PurchRecLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            PurchRecLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        // Dimensionen beachten!
        PurchInvLine_LT.Reset();
        PurchInvLine_LT.SetCurrentKey(Type, "No.");
        PurchInvLine_LT.SetRange(Type, PurchInvLine_LT.Type::Item);
        PurchInvLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            PurchInvLine_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            PurchInvLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            PurchInvLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            PurchInvLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            PurchInvLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            PurchInvLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            PurchInvLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            PurchInvLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            PurchInvLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            PurchInvLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            PurchInvLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            PurchInvLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            PurchInvLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            PurchInvLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            PurchInvLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            PurchInvLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        // Dimensionen beachten!
        PurchCrMemoLine_LT.Reset();
        PurchCrMemoLine_LT.SetCurrentKey("No.");
        PurchCrMemoLine_LT.SetRange(Type, PurchCrMemoLine_LT.Type::Item);
        PurchCrMemoLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            PurchCrMemoLine_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            PurchCrMemoLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            PurchCrMemoLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            PurchCrMemoLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            PurchCrMemoLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            PurchCrMemoLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            PurchCrMemoLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        // Dimensionen beachten!
        PhysInvLedger_LT.Reset();
        PhysInvLedger_LT.SetCurrentKey("Item No.");
        PhysInvLedger_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            PhysInvLedger_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            PhysInvLedger_LT.ModifyAll("BET FN Vendor Item No", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            PhysInvLedger_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            PhysInvLedger_LT.ModifyAll("BET FN Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            PhysInvLedger_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            PhysInvLedger_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            PhysInvLedger_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            PhysInvLedger_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        // Dimensionen beachten!
        SalesLineArchive_LT.Reset();
        SalesLineArchive_LT.SetCurrentKey(Type, "No.");
        SalesLineArchive_LT.SetRange(Type, SalesLineArchive_LT.Type::Item);
        SalesLineArchive_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            SalesLineArchive_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            SalesLineArchive_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            SalesLineArchive_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            SalesLineArchive_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            SalesLineArchive_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            SalesLineArchive_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        // Dimensionen beachten!
        PurchLineArchive_LT.Reset();
        PurchLineArchive_LT.SetCurrentKey("No.", Type);
        PurchLineArchive_LT.SetRange("No.", Item_LT."No.");
        PurchLineArchive_LT.SetRange(Type, PurchLineArchive_LT.Type::Item);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            PurchLineArchive_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            PurchLineArchive_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            PurchLineArchive_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            PurchLineArchive_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            PurchLineArchive_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            PurchLineArchive_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            PurchLineArchive_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Item No.", "Posting Date");
        ValueEntry_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            ValueEntry_LT.ModifyAll("BET FN Vendor Item No", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            ValueEntry_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            ValueEntry_LT.ModifyAll("BET FN Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            ValueEntry_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            ValueEntry_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            ValueEntry_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            ValueEntry_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            ValueEntry_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            ValueEntry_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            ValueEntry_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            ValueEntry_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            ValueEntry_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            ValueEntry_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            ValueEntry_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            ValueEntry_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then begin
            ValueEntry_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
            ValueEntry_LT.ModifyAll("BET FN Season Type", Item_LT."BET FN Season Type");
        end;

        ReturnShipmLine_LT.Reset();
        ReturnShipmLine_LT.SetCurrentKey("No.", Type);
        ReturnShipmLine_LT.SetRange("No.", Item_LT."No.");
        ReturnShipmLine_LT.SetRange(Type, ReturnShipmLine_LT.Type::Item);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            ReturnShipmLine_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            ReturnShipmLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            ReturnShipmLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            ReturnShipmLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            ReturnShipmLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            ReturnShipmLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            ReturnShipmLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        ReturnRecLine_LT.Reset();
        ReturnRecLine_LT.SetCurrentKey("No.", Type);
        ReturnRecLine_LT.SetRange(Type, ReturnRecLine_LT.Type::Item);
        ReturnRecLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            ReturnRecLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            ReturnRecLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Main Waregroup") then
            ReturnRecLine_LT.ModifyAll("BET FN Main Waregroup", Item_LT."BET FN Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            ReturnRecLine_LT.ModifyAll("BET FN Division", Item_LT."BET FN Division");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim1", Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim2", Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim3", Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim4", Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim5", Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim6", Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim7", Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim8", Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim9", Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            ReturnRecLine_LT.ModifyAll("BET FN FDim10", Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            ReturnRecLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");

        /*
        Window_G.Update(2,PhysInvOrderLine_LT.TABLECAPTION);
        PhysInvOrderLine_LT.Reset();
        PhysInvOrderLine_LT.SetCurrentKey("Document No.","Item No.");
        PhysInvOrderLine_LT.SetRange("Item No.",Item_LT."No.");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("vendor item no.") THEN
          PhysInvOrderLine_LT.ModifyAll("vendor item no.",Item_LT."vendor item no.");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) THEN
          PhysInvOrderLine_LT.ModifyAll(Brand,Item_LT.Brand);
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") THEN
          PhysInvOrderLine_LT.ModifyAll("Item Category Code",Item_LT."Item Category Code");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") THEN
          PhysInvOrderLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) THEN
          PhysInvOrderLine_LT.ModifyAll(Division,Item_LT.Division);
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Season) THEN
          PhysInvOrderLine_LT.ModifyAll(Season,Item_LT.Season);
        
        Window_G.Update(2,PhysInvRecLine_LT.TABLECAPTION);
        PhysInvRecLine_LT.Reset();
        PhysInvRecLine_LT.SetCurrentKey("Order No.","Item No.");
        PhysInvRecLine_LT.SetRange("Item No.",Item_LT."No.");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("vendor item no.") THEN
          PhysInvRecLine_LT.ModifyAll("vendor item no.",Item_LT."vendor item no.");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) THEN
          PhysInvRecLine_LT.ModifyAll(Brand,Item_LT.Brand);
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") THEN
          PhysInvRecLine_LT.ModifyAll("Item Category Code",Item_LT."Item Category Code");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") THEN
          PhysInvRecLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
        IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) THEN
          PhysInvRecLine_LT.ModifyAll(Division,Item_LT.Division);
        */

        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.");
        EAN_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            EAN_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            EAN_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            EAN_LT.ModifyAll(Brand, Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            EAN_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            EAN_LT.ModifyAll(FDim1, Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            EAN_LT.ModifyAll(FDim2, Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            EAN_LT.ModifyAll(FDim3, Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            EAN_LT.ModifyAll(FDim4, Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            EAN_LT.ModifyAll(FDim5, Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            EAN_LT.ModifyAll(FDim6, Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            EAN_LT.ModifyAll(FDim7, Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            EAN_LT.ModifyAll(FDim8, Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            EAN_LT.ModifyAll(FDim9, Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            EAN_LT.ModifyAll(FDim10, Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            EAN_LT.ModifyAll(Season, Item_LT."BET FN Season");

        //beterna MTH 15.02.17...
        IdentCard_LT.Reset();
        IdentCard_LT.SetCurrentKey("Item No.");
        IdentCard_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Description) then
            IdentCard_LT.ModifyAll(Description, Item_LT.Description);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            IdentCard_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            IdentCard_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
            IdentCard_LT.ModifyAll(Brand, Item_LT."BET FN Brand");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            IdentCard_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim1") then
            IdentCard_LT.ModifyAll(FDim1, Item_LT."BET FN FDim1");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim2") then
            IdentCard_LT.ModifyAll(FDim2, Item_LT."BET FN FDim2");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim3") then
            IdentCard_LT.ModifyAll(FDim3, Item_LT."BET FN FDim3");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim4") then
            IdentCard_LT.ModifyAll(FDim4, Item_LT."BET FN FDim4");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim5") then
            IdentCard_LT.ModifyAll(FDim5, Item_LT."BET FN FDim5");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim6") then
            IdentCard_LT.ModifyAll(FDim6, Item_LT."BET FN FDim6");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim7") then
            IdentCard_LT.ModifyAll(FDim7, Item_LT."BET FN FDim7");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim8") then
            IdentCard_LT.ModifyAll(FDim8, Item_LT."BET FN FDim8");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim9") then
            IdentCard_LT.ModifyAll(FDim9, Item_LT."BET FN FDim9");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN FDim10") then
            IdentCard_LT.ModifyAll(FDim10, Item_LT."BET FN FDim10");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
            IdentCard_LT.ModifyAll(Season, Item_LT."BET FN Season");
        //...beterna MTH 15.02.17

        RequisitionLine_LT.Reset();
        RequisitionLine_LT.SetCurrentKey(Type, "No.", "Variant Code");
        RequisitionLine_LT.SetRange(Type, RequisitionLine_LT.Type::Item);
        RequisitionLine_LT.SetRange("No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            RequisitionLine_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            RequisitionLine_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            RequisitionLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");

        NonstockItem_LT.Reset();
        NonstockItem_LT.SetCurrentKey("Item No.");
        NonstockItem_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            NonstockItem_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            NonstockItem_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");

        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Item No.");
        TransferLine_LT.SetRange("Item No.", Item_LT."No.");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") THEN
        // TransferLine_LT.ModifyAll("Vendor Item No.",Item_LT."Vendor Item No.");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) THEN
        // TransferLine_LT.ModifyAll(Brand,Item_LT.Brand);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            TransferLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") THEN
        // TransferLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) THEN
        // TransferLine_LT.ModifyAll(Division,Item_LT.Division);

        TransferShipmentLine_LT.Reset();
        TransferShipmentLine_LT.SetCurrentKey("Transfer Order No.", "Item No.");
        TransferShipmentLine_LT.SetRange("Item No.", Item_LT."No.");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") THEN
        // TransferShipmentLine_LT.ModifyAll("Vendor Item No.",Item_LT."Vendor Item No.");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) THEN
        // TransferShipmentLine_LT.ModifyAll(Brand,Item_LT.Brand);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            TransferShipmentLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") THEN
        // TransferShipmentLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) THEN
        // TransferShipmentLine_LT.ModifyAll(Division,Item_LT.Division);

        TransferRecLine_LT.Reset();
        TransferRecLine_LT.SetCurrentKey("Transfer Order No.", "Item No.");
        TransferRecLine_LT.SetRange("Item No.", Item_LT."No.");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") THEN
        // TransferRecLine_LT.ModifyAll("Vendor Item No.",Item_LT."Vendor Item No.");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) THEN
        // TransferRecLine_LT.ModifyAll(Brand,Item_LT.Brand);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            TransferRecLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") THEN
        // TransferRecLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
        // IF CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) THEN
        // TransferRecLine_LT.ModifyAll(Division,Item_LT.Division);

        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetCurrentKey("Item No.");
        WhsRecLine_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            WhsRecLine_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            WhsRecLine_LT.ModifyAll("BET FN Vendor Item No", Item_LT."Vendor Item No.");

        WhsShipmLine_LT.Reset();
        WhsShipmLine_LT.SetCurrentKey("Item No.");
        WhsShipmLine_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            WhsShipmLine_LT.ModifyAll("BET FN Item Category Code", Item_LT."Item Category Code");

        PostedWhsShipmLine_LT.Reset();
        PostedWhsShipmLine_LT.SetCurrentKey("Item No.");
        PostedWhsShipmLine_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            PostedWhsShipmLine_LT.ModifyAll("BET FN Item Category Code", Item_LT."Item Category Code");

        WhsRecLineMatrix_LT.Reset();
        WhsRecLineMatrix_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            WhsRecLineMatrix_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");

        StocktakingDeprInv_LT.Reset();
        StocktakingDeprInv_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            StocktakingDeprInv_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
            StocktakingDeprInv_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
            StocktakingDeprInv_LT.ModifyAll(Division, Item_LT."BET FN Division");

        PostedWhsRecLine_LT.Reset();
        PostedWhsRecLine_LT.SetCurrentKey("Item No.");
        PostedWhsRecLine_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            PostedWhsRecLine_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            PostedWhsRecLine_LT.ModifyAll("BET FN Vendor Item No", Item_LT."Vendor Item No.");

        StockkeepingUnit_LT.Reset();
        StockkeepingUnit_LT.SetCurrentKey("Item No.");
        StockkeepingUnit_LT.SetRange("Item No.", Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
            StockkeepingUnit_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            StockkeepingUnit_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");

        // FN FL 18.04.16...
        exit(true);
        // ... FN FL 18.04.16

    end;

    [Scope('OnPrem')]
    procedure UpdateDefaultDimension(Item_PT: Record Item)
    // var
    //     FashionSetup_LT: Record "Fashion Setup";
    //     DefaultDimension_LT: Record "Default Dimension";
    begin
        exit;

        // FashionSetup_LT.Get();

        // DefaultDimension_LT.Reset();
        // DefaultDimension_LT.SetRange("Table ID", Database::Item);
        // DefaultDimension_LT.SetRange("No.", Item_PT."No.");
        // if DefaultDimension_LT.FindSet(true, false) then begin
        //     repeat
        //         case DefaultDimension_LT."Dimension Code" of
        //             FashionSetup_LT.FDim1:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim1;
        //             FashionSetup_LT.FDim2:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim2;
        //             FashionSetup_LT.FDim3:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim3;
        //             FashionSetup_LT.FDim4:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim4;
        //             FashionSetup_LT.FDim5:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim5;
        //             FashionSetup_LT.FDim6:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim6;
        //             FashionSetup_LT.FDim7:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim7;
        //             FashionSetup_LT.FDim8:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim8;
        //             FashionSetup_LT.FDim9:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim9;
        //             FashionSetup_LT.FDim10:
        //                 DefaultDimension_LT."Dimension Value Code" := Item_PT.FDim10;
        //         end;

        //         DefaultDimension_LT.Modify();
        //     until DefaultDimension_LT.Next() = 0;
        // end;
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForDescription(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Description - OnValidate().

        // Fashion Correction..
        if CurrFieldNo_P <> 0 then
            if Item_PT.Description <> xItem_PT.Description then
                CreateEntryLine(Item_PT, Item_PT.FieldNo(Description), xItem_PT.Description, Item_PT.Description)
            else
                if (Item_PT.Description <> xItem_PT.Description) and (xItem_PT.Description <> '') then
                    CreateEntryLine(Item_PT, Item_PT.FieldNo(Description), xItem_PT.Description, Item_PT.Description);
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForVendorItemNo(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Vendor Item No. - OnValidate().

        // Fashion Correction..
        Item_PT."Vendor Item No." := UpperCase(Item_PT."Vendor Item No.");
        if CurrFieldNo_P <> 0 then
            if Item_PT."Vendor Item No." <> xItem_PT."Vendor Item No." then
                CreateEntryLine(Item_PT, Item_PT.FieldNo("Vendor Item No."), xItem_PT."Vendor Item No.", Item_PT."Vendor Item No.")
            else
                if (Item_PT."Vendor Item No." <> xItem_PT."Vendor Item No.") and (xItem_PT."Vendor Item No." <> '') then
                    CreateEntryLine(Item_PT, Item_PT.FieldNo("Vendor Item No."), xItem_PT."Vendor Item No.", Item_PT."Vendor Item No.");
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForSeason(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Season - OnValidate().

        // Fashion Correction..
        if Item_PT."BET FN Season" <> xItem_PT."BET FN Season" then
            CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Season"), xItem_PT."BET FN Season", Item_PT."BET FN Season");
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForBrand(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Brand - OnValidate().

        // Fashion Correction..
        if CurrFieldNo_P <> 0 then
            if Item_PT."BET FN Brand" <> xItem_PT."BET FN Brand" then
                CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Brand"), xItem_PT."BET FN Brand", Item_PT."BET FN Brand")
            else
                if (Item_PT."BET FN Brand" <> xItem_PT."BET FN Brand") and (xItem_PT."BET FN Brand" <> '') then
                    CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Brand"), xItem_PT."BET FN Brand", Item_PT."BET FN Brand");
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForDivision(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        if (Item_PT."BET FN Division" <> xItem_PT."BET FN Division") and (xItem_PT."BET FN Division" <> '') then
            CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Division"), xItem_PT."BET FN Division", Item_PT."BET FN Division");
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForMainWaregroup(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        if (Item_PT."BET FN Main Waregroup" <> xItem_PT."BET FN Main Waregroup") and (xItem_PT."BET FN Main Waregroup" <> '') then
            CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Main Waregroup"), xItem_PT."BET FN Main Waregroup", Item_PT."BET FN Main Waregroup");
    end;
}

