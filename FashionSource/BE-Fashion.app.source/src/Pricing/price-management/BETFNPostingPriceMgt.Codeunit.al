/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
codeunit 5079251 "BET FN Posting Price Mgt"
{

    TableNo = "BET FN Price Mgt Header";
    Access = Public;
    Permissions = tabledata "BET FN Posted Price Mgt Dtl Ln" = ri,
                      tabledata "BET FN Posted Price Mgt Header" = ri,
                      tabledata "BET FN Posted Price Mgt Ln" = ri,
                      tabledata "BET FN Price Mgt Detail Line" = rmd,
                      tabledata "BET FN Price Mgt Entry" = ri,
                      tabledata "BET FN Price Mgt Header" = rd,
                      tabledata "BET FN Price Mgt Line" = rd,
                      tabledata "Item" = rm,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Location" = r,
                      tabledata "VAT Posting Setup" = r;

    trigger OnRun()
    var
        PriceManagement_LT: Record "BET FN Price Mgt Header";
    begin
        PriceManagement_LT.Copy(Rec);
        Code(PriceManagement_LT);
    end;

    local procedure "Code"(PriceManagement_PT: Record "BET FN Price Mgt Header")
    begin
        PostPriceManagement(PriceManagement_PT);
    end;

    local procedure PostPriceManagement(var PriceManagement_PT: Record "BET FN Price Mgt Header")
    var
        PstdPriceManagement_LT: Record "BET FN Posted Price Mgt Header";
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        Item_LT: Record Item;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        VATPostingSetup_LT: Record "VAT Posting Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        StockValueEntriesMgt_LC: Codeunit "BET FN Stock Value Entries Mgt";
        BETFNPriceMgt: Codeunit "BET FN Price Mgt";
        IsHandled: Boolean;
        DocumentPostedMsg: Label 'Document is posted.';
        PostingDocumentTxt: Label 'Posting Price Mangement';
    begin
        // Post price management
        IsHandled := false;
        OnBeforePostPriceManagement(PriceManagement_PT, IsHandled);
        if IsHandled then
            exit;

        PriceManagement_PT.TestField(Status, PriceManagement_PT.Status::Released);

        // this must be possible if the price in all customer price groups is reduced an the items are not in any store with a specific customer price group
        /*
        PriceManagement_PT.CalcFields("Expected Reduction Amount");
        if PriceManagement_PT."Expected Reduction Amount" = 0 then begin
            if GuiAllowed() then
                Error(NothingToPostMsg);
            exit;
        end;
        */

        if GuiAllowed() then
            DialogMgt_LC.OpenDialog(PriceMgtDetailLine_LT.Count(), PostingDocumentTxt);

        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");

        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
        ItemLedgerEntry_LT.SetRange(Open, true);

        if PriceMgtDetailLine_LT.FindSet(true) then begin

            CreatePostedDocument(PriceManagement_PT, PstdPriceManagement_LT);

            repeat
                BETFNPriceMgt.CheckStockValueEntryPriceMgtDetailLine(PriceManagement_PT, PriceMgtDetailLine_LT);
                ItemLedgerEntry_LT.SetRange("Item No.", PriceMgtDetailLine_LT."Item No.");

                // Update unit price on item
                if (PriceMgtDetailLine_LT."Change Item Cards") and
                  ((Item_LT."Unit Price" <> PriceMgtDetailLine_LT."New Gross Sales Price (LCY)") or
                  (Item_LT."BET FN Label Price LCY" <> PriceMgtDetailLine_LT."New Label Price (LCY)"))
                then begin
                    Item_LT.ReadIsolation := Item_LT.ReadIsolation::UpdLock;
                    Item_LT.Get(PriceMgtDetailLine_LT."Item No.");
                    if not Item_LT."Price Includes VAT" then begin
                        VATPostingSetup_LT.Get(Item_LT."VAT Bus. Posting Gr. (Price)", Item_LT."VAT Prod. Posting Group");
                        if VATPostingSetup_LT."VAT Calculation Type" = VATPostingSetup_LT."VAT Calculation Type"::"Normal VAT" then
                            Item_LT."Unit Price" := Round(PriceMgtDetailLine_LT."New Gross Sales Price (LCY)" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                    end else
                        Item_LT."Unit Price" := PriceMgtDetailLine_LT."New Gross Sales Price (LCY)";

                    if PriceMgtDetailLine_LT."New Label Price (LCY)" <> 0 then
                        Item_LT."BET FN Label Price LCY" := PriceMgtDetailLine_LT."New Label Price (LCY)"
                    else
                        if PriceMgtDetailLine_LT."Label Price (LCY)" <> 0 then
                            Item_LT."BET FN Label Price LCY" := PriceMgtDetailLine_LT."Label Price (LCY)"
                        else
                            Item_LT."BET FN Label Price LCY" := Item_LT."Unit Price";

                    Item_LT.Modify(true);
                end;

                case PriceMgtDetailLine_LT."Ident Numbers Type Enum" of
                    PriceMgtDetailLine_LT."Ident Numbers Type Enum"::"Single Ident":
                        begin
                            ItemLedgerEntry_LT.SetRange("Variant Code", PriceMgtDetailLine_LT."Variant Code");
                            ItemLedgerEntry_LT.SetFilter("Serial No.", PriceMgtDetailLine_LT."Serial No.");
                        end;

                    PriceMgtDetailLine_LT."Ident Numbers Type Enum"::"Group Ident":
                        begin
                            ItemLedgerEntry_LT.SetRange("Variant Code", PriceMgtDetailLine_LT."Variant Code");
                            ItemLedgerEntry_LT.SetFilter("Lot No.", PriceMgtDetailLine_LT."Lot No.");
                        end;

                    PriceMgtDetailLine_LT."Ident Numbers Type Enum"::Default, PriceMgtDetailLine_LT."Ident Numbers Type Enum"::GTIN:
                        ItemLedgerEntry_LT.SetRange("Variant Code", PriceMgtDetailLine_LT."Variant Code");
                end;

                // Insert entries
                if ItemLedgerEntry_LT.FindSet() then
                    repeat
                        if Location_LT.Code <> ItemLedgerEntry_LT."Location Code" then
                            Location_LT.Get(ItemLedgerEntry_LT."Location Code");
                        if Location_LT."BET FN Location Price Group" = PriceMgtDetailLine_LT."Customer Price Group" then begin
                            StockValueEntriesMgt_LC.InsertStockValueEntryForPriceMgtDetailLine(ItemLedgerEntry_LT, PriceMgtDetailLine_LT, PstdPriceManagement_LT);
                            InsertPriceMgtEntries(ItemLedgerEntry_LT, PriceMgtDetailLine_LT, PstdPriceManagement_LT);
                        end;
                    until ItemLedgerEntry_LT.Next() = 0;

                PriceMgtDetailLine_LT.Modify();
                BETFNPriceMgt.UpdateStatisticTable(PriceMgtDetailLine_LT);
                CreatePostedDetailLines(PstdPriceManagement_LT, PriceMgtDetailLine_LT);

                if GuiAllowed() then
                    DialogMgt_LC.UpdateDialog(10);
            until PriceMgtDetailLine_LT.Next() = 0;
        end;

        DeletePriceManagement(PriceManagement_PT);

        if GuiAllowed() then begin
            DialogMgt_LC.CloseDialog();

            IsHandled := false;
            OnBeforeDocumentWasPostedMessage(PriceManagement_PT, PstdPriceManagement_LT, IsHandled);

            if not IsHandled then
                Message(DocumentPostedMsg);
        end;

        OnAfterPostPriceManagement(PriceManagement_PT);
    end;

    local procedure InsertPriceMgtEntries(ItemLedgerEntry_PT: Record "Item Ledger Entry"; PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; PostedPriceManagement_PT: Record "BET FN Posted Price Mgt Header")
    var
        PriceManagementEntry_LT: Record "BET FN Price Mgt Entry";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
    begin
        // Create price management entries
        PriceManagementEntry_LT.Init();
        PriceManagementEntry_LT."Entry No." := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Price Mgt Entry");
        PriceManagementEntry_LT."Item No." := PriceMgtDetailLine_PT."Item No.";
        PriceManagementEntry_LT."Variant Code" := PriceMgtDetailLine_PT."Variant Code";
        PriceManagementEntry_LT."Document No." := PostedPriceManagement_PT."No.";
        PriceManagementEntry_LT."Line No." := PriceMgtDetailLine_PT."Line No.";
        PriceManagementEntry_LT."Posting Date" := PostedPriceManagement_PT."Posting Date";
        PriceManagementEntry_LT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
        PriceManagementEntry_LT."Item Ledger Entry Type" := ItemLedgerEntry_PT."Entry Type";
        PriceManagementEntry_LT."Curr. Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";
        PriceManagementEntry_LT."New Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
        PriceManagementEntry_LT."Remaining Quantity" := ItemLedgerEntry_PT."Remaining Quantity";
        PriceManagementEntry_LT."New Inventory Sales Value" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" * ItemLedgerEntry_PT."Remaining Quantity";
        PriceManagementEntry_LT."Reduction Amount" := (PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" - PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)")
                               * ItemLedgerEntry_PT."Remaining Quantity";
        PriceManagementEntry_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
        PriceManagementEntry_LT."Equation Location Code" := ItemLedgerEntry_PT."BET FN Equation Location Code";
        PriceManagementEntry_LT."Price Correction" := PostedPriceManagement_PT."Price Correction";
        PriceManagementEntry_LT.Insert();

    end;

    local procedure CreatePostedDocument(var PriceManagement_PT: Record "BET FN Price Mgt Header"; var PostedPriceManagement_PT: Record "BET FN Posted Price Mgt Header")
    var
        PostedPriceManagementLine_LT: Record "BET FN Posted Price Mgt Ln";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
    begin
        // Create posted price management
        PostedPriceManagement_PT.Init();
        PostedPriceManagement_PT.TransferFields(PriceManagement_PT);
        PostedPriceManagement_PT."No." := '';
        PostedPriceManagement_PT."No. Series" := '';
        PostedPriceManagement_PT."Source Document No." := PriceManagement_PT."No.";
        PostedPriceManagement_PT."Price Correction" := PriceManagement_PT."Price Correction";

        OnBeforePostedPriceManagementInsert(PriceManagement_PT, PostedPriceManagement_PT);
        PostedPriceManagement_PT.Insert(true);

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        if PriceManagementLine_LT.FindSet() then
            repeat
                PostedPriceManagementLine_LT.Init();
                PostedPriceManagementLine_LT.TransferFields(PriceManagementLine_LT);
                PostedPriceManagementLine_LT."Document No." := PostedPriceManagement_PT."No.";
                PostedPriceManagementLine_LT."Source Document No." := PriceManagement_PT."No.";
                PostedPriceManagementLine_LT."Source Line No." := PriceManagementLine_LT."Line No.";
                PostedPriceManagementLine_LT."Posting Date" := PostedPriceManagement_PT."Posting Date";

                OnBeforePostedPriceManagementLineInsert(PostedPriceManagementLine_LT, PostedPriceManagement_PT);
                PostedPriceManagementLine_LT.Insert();
            until PriceManagementLine_LT.Next() = 0;
    end;

    local procedure CreatePostedDetailLines(var PostedPriceManagement_PT: Record "BET FN Posted Price Mgt Header"; var PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line")
    var
        PstdPriceMgtDetailLine_LT: Record "BET FN Posted Price Mgt Dtl Ln";
    begin
        // Create posted detail lines
        PstdPriceMgtDetailLine_LT.Init();
        PstdPriceMgtDetailLine_LT.TransferFields(PriceMgtDetailLine_PT);
        PstdPriceMgtDetailLine_LT."Reduction Amount" := PstdPriceMgtDetailLine_LT."Reduction Amount" * -1;
        PstdPriceMgtDetailLine_LT."Document No." := PostedPriceManagement_PT."No.";
        PstdPriceMgtDetailLine_LT."Line No." := PriceMgtDetailLine_PT."Line No.";
        PstdPriceMgtDetailLine_LT."Source Document No." := PriceMgtDetailLine_PT."Document No.";
        PstdPriceMgtDetailLine_LT."Source Line No." := PriceMgtDetailLine_PT."Line No.";
        PstdPriceMgtDetailLine_LT."Posting Date" := WorkDate();

        OnBeforePstdPriceMgtDetailLineInsert(PstdPriceMgtDetailLine_LT, PriceMgtDetailLine_PT);
        PstdPriceMgtDetailLine_LT.Insert();
    end;

    local procedure DeletePriceManagement(PriceManagement_PT: Record "BET FN Price Mgt Header")
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        PriceManagement_LT: Record "BET FN Price Mgt Header";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
    begin
        // Delete price management document
        PriceManagement_LT.Get(PriceManagement_PT."No.");
        if PriceManagement_LT.HasLinks() then
            PriceManagement_LT.DeleteLinks();
        PriceManagement_LT.Delete();

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        if not PriceManagementLine_LT.IsEmpty() then
            PriceManagementLine_LT.DeleteAll();

        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        if not PriceMgtDetailLine_LT.IsEmpty() then
            PriceMgtDetailLine_LT.DeleteAll();
    end;

    [Obsolete('#38796 Pending removal - not needed anymore after refactoring to sequnce no mgt call in init', '26.4')]
    local procedure GetLastPriceMgtEntryNo(): Integer
    var
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
    begin
        exit(SequenceNoMgt.GetNextSeqNo(Database::"BET FN Price Mgt Entry"));
    end;

    [Obsolete('#38796 Pending removal - not needed anymore after refactoring to sequnce no mgt call in init', '26.4')]
    local procedure GetLastEntryNosAndLockTables(var NextPriceMgtEntryNo_P: Integer; var NextStockValueEntryNo_P: Integer)
    var
        StockValueEntriesMgt_LC: Codeunit "BET FN Stock Value Entries Mgt";
    begin
#pragma warning disable AA0248
#pragma warning disable AL0432
        NextPriceMgtEntryNo_P := GetLastPriceMgtEntryNo();
#pragma warning restore AL0432
#pragma warning restore AA0248
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostPriceManagement(var PriceManagement: Record "BET FN Price Mgt Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostPriceManagement(var PriceManagement: Record "BET FN Price Mgt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostedPriceManagementInsert(var PriceManagement: Record "BET FN Price Mgt Header"; var PostedPriceManagement: Record "BET FN Posted Price Mgt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostedPriceManagementLineInsert(PostedPriceManagementLine: Record "BET FN Posted Price Mgt Ln"; var PostedPriceManagement: Record "BET FN Posted Price Mgt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePstdPriceMgtDetailLineInsert(PstdPriceMgtDetailLine: Record "BET FN Posted Price Mgt Dtl Ln"; var PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDocumentWasPostedMessage(BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header"; var IsHandled: Boolean)
    begin
    end;
}