/// <summary>
/// [item-correction]
/// Modules: 
/// </summary>
codeunit 5079311 "BET FN Correction Mgt Item"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
    ObsoleteTag = '28.2';

    Permissions = tabledata "BET FN Brands Assigned" = ri,
        tabledata "BET FN Correction Entry Item" = rmi,
#pragma warning disable AL0432
        tabledata "BET FN EAN" = m,
#pragma warning restore AL0432
        tabledata "BET FN Identification Card" = m,
        tabledata "BET FN Item Category Vendor" = ri,
        tabledata "BET FN Posted Price Mgt Ln" = m,
        tabledata "BET FN Stocktaking Depr Invt" = m,
        tabledata "BET FN Warehouse Rcpt Ln Mtx" = m,
        tabledata "Field" = r,
        tabledata "Item" = rm,
        tabledata "Item Journal Line" = m,
        tabledata "Item Ledger Entry" = m,
        tabledata "Item Variant" = r,
        tabledata "Nonstock Item" = m,
        tabledata "Phys. Inventory Ledger Entry" = m,
        tabledata "Posted Whse. Receipt Line" = m,
        tabledata "Posted Whse. Shipment Line" = m,
        tabledata "Price List Line" = m,
        tabledata "Purch. Cr. Memo Line" = m,
        tabledata "Purch. Inv. Line" = m,
        tabledata "Purch. Rcpt. Line" = m,
        tabledata "Purchase Line" = m,
        tabledata "Purchase Line Archive" = m,
        tabledata "Requisition Line" = m,
        tabledata "Return Receipt Line" = m,
        tabledata "Return Shipment Line" = m,
        tabledata "Sales Cr.Memo Line" = m,
        tabledata "Sales Invoice Line" = m,
        tabledata "Sales Line" = m,
        tabledata "Sales Line Archive" = m,
        tabledata "Sales Shipment Line" = m,
        tabledata "Stockkeeping Unit" = m,
        tabledata "Transfer Line" = m,
        tabledata "Transfer Receipt Line" = m,
        tabledata "Transfer Shipment Line" = m,
        tabledata "Value Entry" = m,
        tabledata "Warehouse Receipt Line" = m,
        tabledata "Warehouse Shipment Line" = m;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        UpdateTxt: Label 'Update %1', Comment = '%1';

    trigger OnRun()
    begin
        StartItemCorrection('', false);
    end;

    procedure StartItemCorrection(ItemNoFilter_P: Text; AskQuestion_P: Boolean)
    var
        CorrectionEntryItem2_LT: Record "BET FN Correction Entry Item";
        CorrectionEntryItem_LT: Record "BET FN Correction Entry Item";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ItemCorrection_LQ: Query "BET FN Item Correction";
        ContinueQst: Label 'Start Item Correction. Continue?';
        ItemCorrectionSuccessfulMsg: Label 'Item Correction sucessfull.';
        ItemCorrectionTxt: Label 'Item Correction';
    begin
        //       Für MDM folgende Einrichtung:
        //           Tabelle CorrectionEntryItem_LT in die Verteilung übernehmen, ohnei die Felder "Correction Done,"...
        //           Tabelle Artikel, Feld "To Correct" NICHT in MDM Verteilung aufnehmen

        if AskQuestion_P then
            if not ConfirmManagement.GetResponse(ContinueQst, false) then
                exit;

        Clear(ItemCorrection_LQ);
        ItemCorrection_LQ.SetFilter(ItemNo_Filter, ItemNoFilter_P);
        ItemCorrection_LQ.SetRange(CorrectionDone_Filter, false);
        DialogMgt_LC.OpenQueryDialog(ItemCorrectionTxt);
        if ItemCorrection_LQ.Open() then
            while ItemCorrection_LQ.Read() do begin
                DialogMgt_LC.UpdateQueryDialogAsDonut(100);
                CorrectionEntryItem_LT.Reset();
                CorrectionEntryItem_LT.SetCurrentKey("Item No.", "Correction Done");
                CorrectionEntryItem_LT.SetRange("Item No.", ItemCorrection_LQ.ItemNo);
                CorrectionEntryItem_LT.SetRange("Correction Done", false);
                if CorrectionEntryItem_LT.FindSet(true) then
                    repeat
                        CorrectionEntryItem2_LT.Get(CorrectionEntryItem_LT."Entry No.");
                        if StartCorrection(CorrectionEntryItem2_LT) then begin

                            CorrectionEntryItem2_LT."Correction Done" := true;
                            CorrectionEntryItem2_LT."Corrcetion Done From User" := BETFNHelpersGeneral.ReturnUserId();
                            CorrectionEntryItem2_LT."Corrcetion Done Date" := Today();
                            CorrectionEntryItem2_LT."Corrcetion Done Time" := Time();
                            CorrectionEntryItem2_LT.Modify();
                        end;
                    until CorrectionEntryItem_LT.Next() = 0;
                Commit(); // persist the completed correction entries before closing the dialog
            end;
        DialogMgt_LC.CloseQueryDialog();

        if AskQuestion_P then
            Message(ItemCorrectionSuccessfulMsg);
    end;

    procedure CreateEntryLine(var Item_PT: Record Item; FieldNo_P: Integer; OldValue_P: Code[100]; NewValue_P: Code[100])
    var
        CorrectionEntry_LT: Record "BET FN Correction Entry Item";
        Field_LT: Record "Field";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        EntryNo_L: Integer;
        IsHandled: Boolean;
    begin
        OnBeforeCreateEntryLine(Item_PT, FieldNo_P, OldValue_P, NewValue_P, IsHandled);
        if IsHandled then
            exit;

        EntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Correction Entry Item");

        CorrectionEntry_LT.Init();
        CorrectionEntry_LT."Entry No." := EntryNo_L;
        CorrectionEntry_LT."Item No." := Item_PT."No.";
        CorrectionEntry_LT."Change Field" := FieldNo_P;
        CorrectionEntry_LT."Old Value" := OldValue_P;
        CorrectionEntry_LT."New Value" := NewValue_P;

        Field_LT.Reset();
        if Field_LT.Get(27, FieldNo_P) then
            CorrectionEntry_LT.Description := StrSubstNo(UpdateTxt, Field_LT.FieldName);

        CorrectionEntry_LT.Insert(true);

        Item_PT."BET FN To Correct" := true;

        OnAfterCreateEntryLine(Item_PT, FieldNo_P, OldValue_P, NewValue_P);
    end;

    procedure CreateEntryLine(var ItemVariant: Record "Item Variant"; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100])
    var
        BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item";
        FieldTable: Record "Field";
        Item: Record Item;
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        EntryNo: Integer;
        IsHandled: Boolean;
    begin
        OnBeforeCreateItemVariantEntryLine(ItemVariant, FieldNo, OldValue, NewValue, IsHandled);
        if IsHandled then
            exit;

        EntryNo := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Correction Entry Item");

        BETFNCorrectionEntryItem.Init();
        BETFNCorrectionEntryItem."Entry No." := EntryNo;
        BETFNCorrectionEntryItem."Item No." := ItemVariant."Item No.";
        BETFNCorrectionEntryItem."Variant Code" := ItemVariant.Code;
        BETFNCorrectionEntryItem."Change Field" := FieldNo;
        BETFNCorrectionEntryItem."Old Value" := OldValue;
        BETFNCorrectionEntryItem."New Value" := NewValue;

        BETFNCorrectionEntryItem.Reset();
        if FieldTable.Get(Database::"Item Variant", FieldNo) then
            BETFNCorrectionEntryItem.Description := StrSubstNo(UpdateTxt, FieldTable.FieldName);

        BETFNCorrectionEntryItem.Insert(true);

        Item.ReadIsolation := Item.ReadIsolation::UpdLock;
        Item.Get(ItemVariant."Item No.");
        Item."BET FN To Correct" := true;
        Item.Modify();
    end;

    procedure StartCorrection(CorrectionEntry_PT: Record "BET FN Correction Entry Item"): Boolean
    var
        BrandsAssigned_LT: Record "BET FN Brands Assigned";
#pragma warning disable AL0432        
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
        IdentCard_LT: Record "BET FN Identification Card";
        ItemCatVendor_LT: Record "BET FN Item Category Vendor";
        StocktakingDeprInv_LT: Record "BET FN Stocktaking Depr Invt";
        WhsRecLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        Item_LT: Record Item;
        ItemJnlLine_LT: Record "Item Journal Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ItemVariant: Record "Item Variant";
        NonstockItem_LT: Record "Nonstock Item";
        PhysInvLedger_LT: Record "Phys. Inventory Ledger Entry";
        PostedWhsRecLine_LT: Record "Posted Whse. Receipt Line";
        PostedWhsShipmLine_LT: Record "Posted Whse. Shipment Line";
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        PurchRecLine_LT: Record "Purch. Rcpt. Line";
        PurchLine_LT: Record "Purchase Line";
        PurchLineArchive_LT: Record "Purchase Line Archive";
        RequisitionLine_LT: Record "Requisition Line";
        ReturnRecLine_LT: Record "Return Receipt Line";
        ReturnShipmLine_LT: Record "Return Shipment Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        SalesInvLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        SalesLineArchive_LT: Record "Sales Line Archive";
        SalesShipLine_LT: Record "Sales Shipment Line";
        StockkeepingUnit_LT: Record "Stockkeeping Unit";
        TransferLine_LT: Record "Transfer Line";
        TransferRecLine_LT: Record "Transfer Receipt Line";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        ValueEntry_LT: Record "Value Entry";
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        WhsShipmLine_LT: Record "Warehouse Shipment Line";
        PriceListLine: Record "Price List Line";
        BETFNPostedPriceMgtLn: Record "BET FN Posted Price Mgt Ln";
        IsHandled: Boolean;
    begin
        Item_LT.Reset();
        Item_LT.ReadIsolation := Item_LT.ReadIsolation::UpdLock;

        if not Item_LT.Get(CorrectionEntry_PT."Item No.") then
            exit(false);

        if (CorrectionEntry_PT."Variant Code" <> '') and (not ItemVariant.Get(CorrectionEntry_PT."Item No.", CorrectionEntry_PT."Variant Code")) then
            exit(false);

        Item_LT."BET FN To Correct" := false;
        Item_LT.Modify();

        if (Item_LT."Vendor No." <> '') and
           (Item_LT."BET FN Brand" <> '') and
           not BrandsAssigned_LT.Get(Item_LT."Vendor No.", Item_LT."BET FN Brand")
        then begin
            BrandsAssigned_LT.Init();
            BrandsAssigned_LT.Validate("Vendor No.", Item_LT."Vendor No.");
            BrandsAssigned_LT.Validate("Brand Code", Item_LT."BET FN Brand");
            BrandsAssigned_LT.Insert();
        end;

        if (Item_LT."Item Category Code" <> '') and
           (Item_LT."Vendor No." <> '') and
           not ItemCatVendor_LT.Get(Item_LT."Item Category Code", Item_LT."Vendor No.")
        then begin
            ItemCatVendor_LT.Init();
            ItemCatVendor_LT.Validate("Item Category Code", Item_LT."Item Category Code");
            ItemCatVendor_LT.Validate("Vendor No.", Item_LT."Vendor No.");
            ItemCatVendor_LT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
            ItemCatVendor_LT.Division := Item_LT."BET FN Division";
            ItemCatVendor_LT.Insert();
        end;

        IsHandled := false;
        OnBeforeCorrectItemLedgerEntry(CorrectionEntry_PT, ItemLedgerEntry_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Variant Code");
            ItemLedgerEntry_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                ItemLedgerEntry_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
                ItemLedgerEntry_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
            OnAfterCorrectItemLedgerEntry(CorrectionEntry_PT, ItemLedgerEntry_LT, Item_LT, ItemVariant);
        end;


        IsHandled := false;
        OnBeforeCorrectSalesLine(CorrectionEntry_PT, SalesLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            SalesLine_LT.SetCurrentKey("No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                SalesLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                SalesLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    SalesLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectSalesLine(CorrectionEntry_PT, SalesLine_LT, Item_LT, ItemVariant);
        end;


        IsHandled := false;
        OnBeforeCorrectPurchaseLine(CorrectionEntry_PT, PurchLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetCurrentKey("No.");
            PurchLine_LT.SetRange("No.", Item_LT."No.");
            PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                PurchLine_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                PurchLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                PurchLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    PurchLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
#pragma warning disable AL0432
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then begin
                PurchLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
                PurchLine_LT.ModifyAll("BET FN SeasonType", Item_LT."BET FN SeasonType");
                PurchLine_LT.ModifyAll("BET FN Season Type", Item_LT."BET FN Season Type");
            end;
#pragma warning restore AL0432
            OnAfterCorrectPurchaseLine(CorrectionEntry_PT, PurchLine_LT, Item_LT, ItemVariant);
        end;


        // Item Variant Description
        IsHandled := false;
        OnBeforeCorrectPurchaseLineItemVariantDesc(CorrectionEntry_PT, PurchLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            PurchLine_LT.SetRange("Variant Code", ItemVariant.Code);
            if CorrectionEntry_PT."Change Field" = ItemVariant.FieldNo(Description) then
                PurchLine_LT.ModifyAll(Description, ItemVariant.Description);
            if CorrectionEntry_PT."Change Field" = ItemVariant.FieldNo("Description 2") then
                PurchLine_LT.ModifyAll("Description 2", ItemVariant."Description 2");
            OnAfterCorrectPurchaseLineItemVariantDesc(CorrectionEntry_PT, PurchLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectItemJnlLine(CorrectionEntry_PT, ItemJnlLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            ItemJnlLine_LT.Reset();
            ItemJnlLine_LT.SetCurrentKey("Item No.");
            ItemJnlLine_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                ItemJnlLine_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                ItemJnlLine_LT.ModifyAll("BET FN Vendor Item No 50", Item_LT."Vendor Item No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                ItemJnlLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                ItemJnlLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    ItemJnlLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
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
#pragma warning disable AL0432
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then begin
                ItemJnlLine_LT.ModifyAll("BET FN SeasonType", Item_LT."BET FN SeasonType");
                ItemJnlLine_LT.ModifyAll("BET FN Season Type", Item_LT."BET FN Season Type");
                ItemJnlLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
            end;
#pragma warning restore AL0432
            OnAfterCorrectItemJnlLine(CorrectionEntry_PT, ItemJnlLine_LT, Item_LT, ItemVariant);
        end;


        IsHandled := false;
        OnBeforeCorrectSalesShipLine(CorrectionEntry_PT, SalesShipLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            SalesShipLine_LT.Reset();
            SalesShipLine_LT.SetCurrentKey("No.");
            SalesShipLine_LT.SetRange(Type, SalesShipLine_LT.Type::Item);
            SalesShipLine_LT.SetRange("No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                SalesShipLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                SalesShipLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    SalesShipLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectSalesShipLine(CorrectionEntry_PT, SalesShipLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectSalesInvLine(CorrectionEntry_PT, SalesInvLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            SalesInvLine_LT.Reset();
            SalesInvLine_LT.SetCurrentKey("No.");
            SalesInvLine_LT.SetRange(Type, SalesInvLine_LT.Type::Item);
            SalesInvLine_LT.SetRange("No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                SalesInvLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                SalesInvLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    SalesInvLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectSalesInvLine(CorrectionEntry_PT, SalesInvLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectSalesCrMemoLine(CorrectionEntry_PT, SalesCrMemoLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            SalesCrMemoLine_LT.Reset();
            SalesCrMemoLine_LT.SetCurrentKey("No.");
            SalesCrMemoLine_LT.SetRange(Type, SalesCrMemoLine_LT.Type::Item);
            SalesCrMemoLine_LT.SetRange("No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                SalesCrMemoLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                SalesCrMemoLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    SalesCrMemoLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
                SalesCrMemoLine_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
            OnAfterCorrectSalesCrMemoLine(CorrectionEntry_PT, SalesCrMemoLine_LT, Item_LT, ItemVariant);
        end;

        // Dimensionen beachten!
        IsHandled := false;
        OnBeforeCorrectPurchRecLine(CorrectionEntry_PT, PurchRecLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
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
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    PurchRecLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectPurchRecLine(CorrectionEntry_PT, PurchRecLine_LT, Item_LT, ItemVariant);
        end;


        // Dimensionen beachten!
        IsHandled := false;
        OnBeforeCorrectPurchInvLine(CorrectionEntry_PT, PurchInvLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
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
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    PurchInvLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectPurchInvLine(CorrectionEntry_PT, PurchInvLine_LT, Item_LT, ItemVariant);
        end;


        // Dimensionen beachten!
        IsHandled := false;
        OnBeforeCorrectPurchCrMemoLine(CorrectionEntry_PT, PurchCrMemoLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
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
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    PurchCrMemoLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectPurchCrMemoLine(CorrectionEntry_PT, PurchCrMemoLine_LT, Item_LT, ItemVariant);
        end;

        // Dimensionen beachten!
        IsHandled := false;
        OnBeforeCorrectPhysInvLedger(CorrectionEntry_PT, PhysInvLedger_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            PhysInvLedger_LT.Reset();
            PhysInvLedger_LT.SetCurrentKey("Item No.");
            PhysInvLedger_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                PhysInvLedger_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                PhysInvLedger_LT.ModifyAll("BET FN Vendor Item No 50", Item_LT."Vendor Item No.");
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
            OnAfterCorrectPhysInvLedger(CorrectionEntry_PT, PhysInvLedger_LT, Item_LT, ItemVariant);
        end;

        // Dimensionen beachten!
        IsHandled := false;
        OnBeforeCorrectSalesLineArchive(CorrectionEntry_PT, SalesLineArchive_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            SalesLineArchive_LT.Reset();
            SalesLineArchive_LT.SetCurrentKey(Type, "No.");
            SalesLineArchive_LT.SetRange(Type, SalesLineArchive_LT.Type::Item);
            SalesLineArchive_LT.SetRange("No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                SalesLineArchive_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                SalesLineArchive_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    SalesLineArchive_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectSalesLineArchive(CorrectionEntry_PT, SalesLineArchive_LT, Item_LT, ItemVariant);
        end;

        // Dimensionen beachten!
        IsHandled := false;
        OnBeforeCorrectPurchLineArchive(CorrectionEntry_PT, PurchLineArchive_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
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
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    PurchLineArchive_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectPurchLineArchive(CorrectionEntry_PT, PurchLineArchive_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectValueEntry(CorrectionEntry_PT, ValueEntry_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Posting Date");
            ValueEntry_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                ValueEntry_LT.ModifyAll("BET FN Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Season") then
                ValueEntry_LT.ModifyAll("BET FN Season", Item_LT."BET FN Season");
            OnAfterCorrectValueEntry(CorrectionEntry_PT, ValueEntry_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectReturnShipmLine(CorrectionEntry_PT, ReturnShipmLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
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
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    ReturnShipmLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectReturnShipmLine(CorrectionEntry_PT, ReturnShipmLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectReturnRecLine(CorrectionEntry_PT, ReturnRecLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            ReturnRecLine_LT.Reset();
            ReturnRecLine_LT.SetCurrentKey("No.", Type);
            ReturnRecLine_LT.SetRange(Type, ReturnRecLine_LT.Type::Item);
            ReturnRecLine_LT.SetRange("No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Brand") then
                ReturnRecLine_LT.ModifyAll("BET FN Brand", Item_LT."BET FN Brand");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                ReturnRecLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    ReturnRecLine_LT.ModifyAll("BET FN No 2", Item_LT."No. 2");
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
            OnAfterCorrectReturnRecLine(CorrectionEntry_PT, ReturnRecLine_LT, Item_LT, ItemVariant);
        end;

        /*
        Window_G.Update(2,PhysInvOrderLine_LT.TableCaption());
        PhysInvOrderLine_LT.Reset();
        PhysInvOrderLine_LT.SetCurrentKey("Document No.","Item No.");
        PhysInvOrderLine_LT.SetRange("Item No.",Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("vendor item no.") then
          PhysInvOrderLine_LT.ModifyAll("vendor item no.",Item_LT."vendor item no.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) then
          PhysInvOrderLine_LT.ModifyAll(Brand,Item_LT.Brand);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
          PhysInvOrderLine_LT.ModifyAll("Item Category Code",Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") then
          PhysInvOrderLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) then
          PhysInvOrderLine_LT.ModifyAll(Division,Item_LT.Division);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Season) then
          PhysInvOrderLine_LT.ModifyAll(Season,Item_LT.Season);

        Window_G.Update(2,PhysInvRecLine_LT.TableCaption());
        PhysInvRecLine_LT.Reset();
        PhysInvRecLine_LT.SetCurrentKey("Order No.","Item No.");
        PhysInvRecLine_LT.SetRange("Item No.",Item_LT."No.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("vendor item no.") then
          PhysInvRecLine_LT.ModifyAll("vendor item no.",Item_LT."vendor item no.");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) then
          PhysInvRecLine_LT.ModifyAll(Brand,Item_LT.Brand);
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
          PhysInvRecLine_LT.ModifyAll("Item Category Code",Item_LT."Item Category Code");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") then
          PhysInvRecLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
        if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) then
          PhysInvRecLine_LT.ModifyAll(Division,Item_LT.Division);
        */

#pragma warning disable AL0432
        IsHandled := false;
        OnBeforeCorrectEAN(CorrectionEntry_PT, EAN_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            EAN_LT.Reset();
            EAN_LT.SetCurrentKey("Item No.");
            EAN_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                EAN_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                EAN_LT.ModifyAll("Vendor Item No. 50", Item_LT."Vendor Item No.");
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
            OnAfterCorrectEAN(CorrectionEntry_PT, EAN_LT, Item_LT, ItemVariant);
        end;
#pragma warning restore AL0432        

        IsHandled := false;
        OnBeforeCorrectIdentCard(CorrectionEntry_PT, IdentCard_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            IdentCard_LT.Reset();
            IdentCard_LT.SetCurrentKey("Item No.");
            IdentCard_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                IdentCard_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                IdentCard_LT.ModifyAll("Vendor Item No. 50", Item_LT."Vendor Item No.");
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
            OnAfterCorrectIdentCard(CorrectionEntry_PT, IdentCard_LT, Item_LT, ItemVariant);
        end;

        // Item Variant Description
        IsHandled := false;
        OnBeforeCorrectIdentCardItemVariant(CorrectionEntry_PT, IdentCard_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            IdentCard_LT.SetRange("Variant Code", ItemVariant.Code);
            if CorrectionEntry_PT."Change Field" = ItemVariant.FieldNo(Description) then
                IdentCard_LT.ModifyAll(Description, ItemVariant.Description);
            if CorrectionEntry_PT."Change Field" = ItemVariant.FieldNo("Description 2") then
                IdentCard_LT.ModifyAll(Description, ItemVariant."Description 2");
            OnAfterCorrectIdentCardItemVariant(CorrectionEntry_PT, IdentCard_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectRequisitionLine(CorrectionEntry_PT, RequisitionLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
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
            OnAfterCorrectRequisitionLine(CorrectionEntry_PT, RequisitionLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectNonstockItem(CorrectionEntry_PT, NonstockItem_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            NonstockItem_LT.Reset();
            NonstockItem_LT.SetCurrentKey("Item No.");
            NonstockItem_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                NonstockItem_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                NonstockItem_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
            OnAfterCorrectNonstockItem(CorrectionEntry_PT, NonstockItem_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectTransferLine(CorrectionEntry_PT, TransferLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            TransferLine_LT.Reset();
            TransferLine_LT.SetCurrentKey("Item No.");
            TransferLine_LT.SetRange("Item No.", Item_LT."No.");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            // TransferLine_LT.ModifyAll("Vendor Item No.",Item_LT."Vendor Item No.");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) then
            // TransferLine_LT.ModifyAll(Brand,Item_LT.Brand);
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                TransferLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    TransferLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") then
            // TransferLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) then
            // TransferLine_LT.ModifyAll(Division,Item_LT.Division);
            OnAfterCorrectTransferLine(CorrectionEntry_PT, TransferLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectTransferShipmentLine(CorrectionEntry_PT, TransferShipmentLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            TransferShipmentLine_LT.Reset();
            TransferShipmentLine_LT.SetCurrentKey("Transfer Order No.", "Item No.");
            TransferShipmentLine_LT.SetRange("Item No.", Item_LT."No.");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            // TransferShipmentLine_LT.ModifyAll("Vendor Item No.",Item_LT."Vendor Item No.");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) then
            // TransferShipmentLine_LT.ModifyAll(Brand,Item_LT.Brand);
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                TransferShipmentLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    TransferShipmentLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") then
            // TransferShipmentLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) then
            // TransferShipmentLine_LT.ModifyAll(Division,Item_LT.Division);
            OnAfterCorrectTransferShipmentLine(CorrectionEntry_PT, TransferShipmentLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectTransferRecLine(CorrectionEntry_PT, TransferRecLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            TransferRecLine_LT.Reset();
            TransferRecLine_LT.SetCurrentKey("Transfer Order No.", "Item No.");
            TransferRecLine_LT.SetRange("Item No.", Item_LT."No.");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
            // TransferRecLine_LT.ModifyAll("Vendor Item No.",Item_LT."Vendor Item No.");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Brand) then
            // TransferRecLine_LT.ModifyAll(Brand,Item_LT.Brand);
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                TransferRecLine_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    TransferRecLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Main Waregroup") then
            // TransferRecLine_LT.ModifyAll("Main Waregroup",Item_LT."Main Waregroup");
            // if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Division) then
            // TransferRecLine_LT.ModifyAll(Division,Item_LT.Division);
            OnAfterCorrectTransferRecLine(CorrectionEntry_PT, TransferRecLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectWhsRecLine(CorrectionEntry_PT, WhsRecLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            WhsRecLine_LT.Reset();
            WhsRecLine_LT.SetCurrentKey("Item No.");
            WhsRecLine_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                WhsRecLine_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                WhsRecLine_LT.ModifyAll("BET FN Vendor Item No 50", Item_LT."Vendor Item No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    WhsRecLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
            OnAfterCorrectWhsRecLine(CorrectionEntry_PT, WhsRecLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectWhsShipmLine(CorrectionEntry_PT, WhsShipmLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            WhsShipmLine_LT.Reset();
            WhsShipmLine_LT.SetCurrentKey("Item No.");
            WhsShipmLine_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                WhsShipmLine_LT.ModifyAll("BET FN Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    WhsShipmLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
            OnAfterCorrectWhsShipmLine(CorrectionEntry_PT, WhsShipmLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectPostedWhsShipmLine(CorrectionEntry_PT, PostedWhsShipmLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            PostedWhsShipmLine_LT.Reset();
            PostedWhsShipmLine_LT.SetCurrentKey("Item No.");
            PostedWhsShipmLine_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                PostedWhsShipmLine_LT.ModifyAll("BET FN Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    PostedWhsShipmLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
            OnAfterCorrectPostedWhsShipmLine(CorrectionEntry_PT, PostedWhsShipmLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectWhsRecLineMatrix(CorrectionEntry_PT, WhsRecLineMatrix_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            WhsRecLineMatrix_LT.Reset();
            WhsRecLineMatrix_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                WhsRecLineMatrix_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            OnAfterCorrectWhsRecLineMatrix(CorrectionEntry_PT, WhsRecLineMatrix_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectStocktakingDeprInv(CorrectionEntry_PT, StocktakingDeprInv_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            StocktakingDeprInv_LT.Reset();
            StocktakingDeprInv_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                StocktakingDeprInv_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Item Category Code") then
                StocktakingDeprInv_LT.ModifyAll("Item Category Code", Item_LT."Item Category Code");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("BET FN Division") then
                StocktakingDeprInv_LT.ModifyAll(Division, Item_LT."BET FN Division");
            OnAfterCorrectStocktakingDeprInv(CorrectionEntry_PT, StocktakingDeprInv_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectPostedWhsRecLine(CorrectionEntry_PT, PostedWhsRecLine_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            PostedWhsRecLine_LT.Reset();
            PostedWhsRecLine_LT.SetCurrentKey("Item No.");
            PostedWhsRecLine_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                PostedWhsRecLine_LT.ModifyAll("BET FN Vendor No", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                PostedWhsRecLine_LT.ModifyAll("BET FN Vendor Item No 50", Item_LT."Vendor Item No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    PostedWhsRecLine_LT.ModifyAll("BET FN Item No 2", Item_LT."No. 2");
            OnAfterCorrectPostedWhsRecLine(CorrectionEntry_PT, PostedWhsRecLine_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectStockkeepingUnit(CorrectionEntry_PT, StockkeepingUnit_LT, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            StockkeepingUnit_LT.Reset();
            StockkeepingUnit_LT.SetCurrentKey("Item No.");
            StockkeepingUnit_LT.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor No.") then
                StockkeepingUnit_LT.ModifyAll("Vendor No.", Item_LT."Vendor No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("Vendor Item No.") then
                StockkeepingUnit_LT.ModifyAll("Vendor Item No.", Item_LT."Vendor Item No.");
            OnAfterCorrectStockkeepingUnit(CorrectionEntry_PT, StockkeepingUnit_LT, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectPriceListLine(CorrectionEntry_PT, PriceListLine, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            PriceListLine.Reset();
            PriceListLine.SetCurrentKey("Asset Type", "Asset No.", "Source Type", "Source No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
            PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
            PriceListLine.SetRange("Asset No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Description) then
                PriceListLine.ModifyAll(Description, Item_LT.Description);
            OnAfterCorrectPriceListLine(CorrectionEntry_PT, PriceListLine, Item_LT, ItemVariant);
        end;

        IsHandled := false;
        OnBeforeCorrectPostedPriceMgtLine(CorrectionEntry_PT, BETFNPostedPriceMgtLn, Item_LT, ItemVariant, IsHandled);
        if not IsHandled then begin
            BETFNPostedPriceMgtLn.Reset();
            BETFNPostedPriceMgtLn.SetCurrentKey("Item No.");
            BETFNPostedPriceMgtLn.SetRange("Item No.", Item_LT."No.");
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo(Description) then
                BETFNPostedPriceMgtLn.ModifyAll(Description, Item_LT.Description);
            if CorrectionEntry_PT."Change Field" = Item_LT.FieldNo("No. 2") then
                if Item_LT."No. 2" <> '' then
                    BETFNPostedPriceMgtLn.ModifyAll("Item No. 2", Item_LT."No. 2");
            OnAfterCorrectPostedPriceMgtLine(CorrectionEntry_PT, BETFNPostedPriceMgtLn, Item_LT, ItemVariant);
        end;

        exit(true);
    end;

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
        // if DefaultDimension_LT.FindSet(true) then begin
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

    procedure CreateCorrectionEntryLineForDescription(var ItemVariant: Record "Item Variant"; var xItemVariant: Record "Item Variant"; CurrFieldNo: Integer)
    begin
        if ItemVariant.Description <> xItemVariant.Description then
            CreateEntryLine(ItemVariant, ItemVariant.FieldNo(Description), xItemVariant.Description, ItemVariant.Description)
    end;

    procedure CreateCorrectionEntryLineForDescription2(var ItemVariant: Record "Item Variant"; var xItemVariant: Record "Item Variant"; CurrFieldNo: Integer)
    begin
        if ItemVariant."Description 2" <> xItemVariant."Description 2" then
            CreateEntryLine(ItemVariant, ItemVariant.FieldNo("Description 2"), xItemVariant."Description 2", ItemVariant."Description 2")
    end;

    procedure CreateCorrectionEntryLineForVendorItemNo(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // Fashion Correction..
        if CurrFieldNo_P <> 0 then
            if Item_PT."Vendor Item No." <> xItem_PT."Vendor Item No." then
                CreateEntryLine(Item_PT, Item_PT.FieldNo("Vendor Item No."), xItem_PT."Vendor Item No.", Item_PT."Vendor Item No.")
            else
                if (Item_PT."Vendor Item No." <> xItem_PT."Vendor Item No.") and (xItem_PT."Vendor Item No." <> '') then
                    CreateEntryLine(Item_PT, Item_PT.FieldNo("Vendor Item No."), xItem_PT."Vendor Item No.", Item_PT."Vendor Item No.");
    end;

    procedure CreateCorrectionEntryLineForNo2(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // Fashion Correction..
        if (Item_PT."No. 2" <> xItem_PT."No. 2") then
            CreateEntryLine(Item_PT, Item_PT.FieldNo("No. 2"), xItem_PT."No. 2", Item_PT."No. 2");
    end;

    procedure CreateCorrectionEntryLineForSeason(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // Fashion Correction..
        if Item_PT."BET FN Season" <> xItem_PT."BET FN Season" then
            CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Season"), xItem_PT."BET FN Season", Item_PT."BET FN Season");
    end;

    procedure CreateCorrectionEntryLineForBrand(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // Fashion Correction..
        if CurrFieldNo_P <> 0 then
            if Item_PT."BET FN Brand" <> xItem_PT."BET FN Brand" then
                CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Brand"), xItem_PT."BET FN Brand", Item_PT."BET FN Brand")
            else
                if (Item_PT."BET FN Brand" <> xItem_PT."BET FN Brand") and (xItem_PT."BET FN Brand" <> '') then
                    CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Brand"), xItem_PT."BET FN Brand", Item_PT."BET FN Brand");
    end;

    procedure CreateCorrectionEntryLineForDivision(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        if (Item_PT."BET FN Division" <> xItem_PT."BET FN Division") and (xItem_PT."BET FN Division" <> '') then
            CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Division"), xItem_PT."BET FN Division", Item_PT."BET FN Division");
    end;

    procedure CreateCorrectionEntryLineForMainWaregroup(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        if (Item_PT."BET FN Main Waregroup" <> xItem_PT."BET FN Main Waregroup") and (xItem_PT."BET FN Main Waregroup" <> '') then
            CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN Main Waregroup"), xItem_PT."BET FN Main Waregroup", Item_PT."BET FN Main Waregroup");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectItemLedgerEntry(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; ItemLedgerEntry: Record "Item Ledger Entry"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectItemLedgerEntry(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var ItemLedgerEntry: Record "Item Ledger Entry"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectSalesLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; SalesLine: Record "Sales Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectSalesLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var SalesLine: Record "Sales Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPurchaseLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PurchaseLine: Record "Purchase Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPurchaseLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PurchaseLine: Record "Purchase Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPurchaseLineItemVariantDesc(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PurchaseLine: Record "Purchase Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateEntryLine(var Item: Record Item; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateItemVariantEntryLine(var ItemVariant: Record "Item Variant"; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPurchaseLineItemVariantDesc(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PurchaseLine: Record "Purchase Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectItemJnlLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; ItemJournalLine: Record "Item Journal Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectItemJnlLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var ItemJournalLine: Record "Item Journal Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectSalesShipLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; SalesShipmentLine: Record "Sales Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectSalesShipLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var SalesShipmentLine: Record "Sales Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectSalesInvLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; SalesInvoiceLine: Record "Sales Invoice Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectSalesInvLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var SalesInvoiceLine: Record "Sales Invoice Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectSalesCrMemoLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectSalesCrMemoLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var SalesCrMemoLine: Record "Sales Cr.Memo Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPurchRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PurchRcptLine: Record "Purch. Rcpt. Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPurchRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PurchRcptLine: Record "Purch. Rcpt. Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPurchInvLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PurchInvLine: Record "Purch. Inv. Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPurchInvLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PurchInvLine: Record "Purch. Inv. Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPurchCrMemoLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PurchCrMemoLine: Record "Purch. Cr. Memo Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPurchCrMemoLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPhysInvLedger(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPhysInvLedger(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectSalesLineArchive(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; SalesLineArchive: Record "Sales Line Archive"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectSalesLineArchive(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var SalesLineArchive: Record "Sales Line Archive"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPurchLineArchive(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PurchaseLineArchive: Record "Purchase Line Archive"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPurchLineArchive(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PurchaseLineArchive: Record "Purchase Line Archive"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectValueEntry(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; ValueEntry: Record "Value Entry"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectValueEntry(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var ValueEntry: Record "Value Entry"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectReturnShipmLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; ReturnShipmentLine: Record "Return Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectReturnShipmLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var ReturnShipmentLine: Record "Return Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectReturnRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; ReturnReceiptLine: Record "Return Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectReturnRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var ReturnReceiptLine: Record "Return Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

#pragma warning disable AL0432
    [Obsolete('#38558: EAN will be removed from item correction since it is replaced by Item Reference. There are no fields to correct on the table Item Reference.', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectEAN(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; BETFNEAN: Record "BET FN EAN"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#38558: EAN will be removed from item correction since it is replaced by Item Reference. There are no fields to correct on the table Item Reference.', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectEAN(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var BETFNEAN: Record "BET FN EAN"; Item: Record Item; ItemVariant: Record "Item Variant");
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectIdentCard(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; BETFNIdentificationCard: Record "BET FN Identification Card"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectIdentCard(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var BETFNIdentificationCard: Record "BET FN Identification Card"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectIdentCardItemVariant(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; BETFNIdentificationCard: Record "BET FN Identification Card"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectIdentCardItemVariant(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var BETFNIdentificationCard: Record "BET FN Identification Card"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectRequisitionLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; RequisitionLine: Record "Requisition Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectRequisitionLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var RequisitionLine: Record "Requisition Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectNonstockItem(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; NonstockItem: Record "Nonstock Item"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectNonstockItem(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var NonstockItem: Record "Nonstock Item"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectTransferLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; TransferLine: Record "Transfer Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectTransferLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var TransferLine: Record "Transfer Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectTransferShipmentLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; TransferShipmentLine: Record "Transfer Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectTransferShipmentLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var TransferShipmentLine: Record "Transfer Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectTransferRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; TransferReceiptLine: Record "Transfer Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectTransferRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var TransferReceiptLine: Record "Transfer Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectWhsRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; WarehouseReceiptLine: Record "Warehouse Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectWhsRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectWhsShipmLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectWhsShipmLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPostedWhsShipmLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPostedWhsShipmLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectWhsRecLineMatrix(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; BETFNWarehouseRcptLnMtx: Record "BET FN Warehouse Rcpt Ln Mtx"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectWhsRecLineMatrix(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var BETFNWarehouseRcptLnMtx: Record "BET FN Warehouse Rcpt Ln Mtx"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectStocktakingDeprInv(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; BETFNStocktakingDeprInvt: Record "BET FN Stocktaking Depr Invt"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectStocktakingDeprInv(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var BETFNStocktakingDeprInvt: Record "BET FN Stocktaking Depr Invt"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPostedWhsRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPostedWhsRecLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectStockkeepingUnit(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; StockkeepingUnit: Record "Stockkeeping Unit"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectStockkeepingUnit(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var StockkeepingUnit: Record "Stockkeeping Unit"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPriceListLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; PriceListLine: Record "Price List Line"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPriceListLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var PriceListLine: Record "Price List Line"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCorrectPostedPriceMgtLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; BETFNPostedPriceMgtLn: Record "BET FN Posted Price Mgt Ln"; Item: Record Item; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCorrectPostedPriceMgtLine(BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item"; var BETFNPostedPriceMgtLn: Record "BET FN Posted Price Mgt Ln"; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateEntryLine(var Item_PT: Record Item; FieldNo_P: Integer; OldValue_P: Code[100]; NewValue_P: Code[100])
    begin
    end;
}
