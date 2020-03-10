codeunit 5079251 "Post Price Management"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 26.06.13 No. des gebuchten Belegs wird als Belegnr. in Posten geschrieben
    // BEDAV THK 27.03.14 - keine Nachrichten/Dialoge in Batchverarbeitungen
    // beterna KWE 09.12.2019 - Fashion Publisher added

    TableNo = "Price Management";

    trigger OnRun()
    begin
        PriceManagement_GT.Copy(Rec);
        Code();
    end;

    var
        PriceManagement_GT: Record "Price Management";

    [Scope('OnPrem')]
    procedure "Code"()
    begin
        PostPriceManagement(PriceManagement_GT);
    end;

    [Scope('OnPrem')]
    procedure PostPriceManagement(var PriceManagement_PT: Record "Price Management")
    var
        FashionSetup_LT: Record "Fashion Setup";
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        PstdPriceManagement_LT: Record "Posted Price Management";
        Item_LT: Record Item;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        VATPostingSetup_LT: Record "VAT Posting Setup";
        Location_LT: Record Location;
        Window_L: Dialog;
        Cnt_L: Integer;
        Total_L: Integer;
        IsHandled: Boolean;
        NothingToPostMsg: Label 'Nothing to post.';
        PostingDocumentTxt: Label 'Posting Document\@1@@@@@@@@@@@@@@@@@@@@@@@@';
        DocumentPostedMsg: Label 'Document is posted.';
    begin
        IsHandled := false;
        OnBeforePostPriceManagement(PriceManagement_PT, IsHandled);
        if IsHandled then
            exit;

        FashionSetup_LT.Get();
        PriceManagement_PT.TestField(Status, PriceManagement_PT.Status::Released);

        PriceManagement_PT.CalcFields("Expected Reduction Amount");
        if PriceManagement_PT."Expected Reduction Amount" = 0 then begin
            if GuiAllowed() then //BEDAV THK 27.03.14
                Message(NothingToPostMsg);
            exit;
        end;
        
        if GuiAllowed() then
            Window_L.Open(PostingDocumentTxt);

        Item_LT.Reset();
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetCurrentKey("Document No.");
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
        ItemLedgerEntry_LT.SetRange(Open, true);

        // locking tables
        Item_LT.LockTable();

        Total_L := PriceManagement_PT.Count();
        Cnt_L := 0;
        if PriceMgtDetailLine_LT.Find('-') then begin

            CreatePostedDocument(PriceManagement_PT, PstdPriceManagement_LT);

            repeat
                ItemLedgerEntry_LT.SetRange("Item No.", PriceMgtDetailLine_LT."Item No.");
                Item_LT.Get(PriceMgtDetailLine_LT."Item No.");

                if (PriceMgtDetailLine_LT."Change Item Cards") and
                  ((Item_LT."Unit Price" <> PriceMgtDetailLine_LT."New Gross Sales Price (LCY)") or
                  (Item_LT."Label Price (LCY)" <> PriceMgtDetailLine_LT."New Label Price (LCY)"))
                then begin
                    if not Item_LT."Price Includes VAT" then begin
                        VATPostingSetup_LT.Get(Item_LT."VAT Bus. Posting Gr. (Price)", Item_LT."VAT Prod. Posting Group");
                        if VATPostingSetup_LT."VAT Calculation Type" = VATPostingSetup_LT."VAT Calculation Type"::"Normal VAT" then
                            Item_LT."Unit Price" := Round(PriceMgtDetailLine_LT."New Gross Sales Price (LCY)" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                    end else
                        Item_LT."Unit Price" := PriceMgtDetailLine_LT."New Gross Sales Price (LCY)";

                    if PriceMgtDetailLine_LT."New Label Price (LCY)" <> 0 then
                        Item_LT."Label Price (LCY)" := PriceMgtDetailLine_LT."New Label Price (LCY)"
                    else
                        Item_LT."Label Price (LCY)" := Item_LT."Unit Price";
                    Item_LT.Modify(true);
                end;

                case PriceMgtDetailLine_LT."Ident Numbers Type" of
                    PriceMgtDetailLine_LT."Ident Numbers Type"::"Single Ident":
                        begin
                            ItemLedgerEntry_LT.SetRange("Variant Code", PriceMgtDetailLine_LT."Variant Code");
                            ItemLedgerEntry_LT.SetRange("Serial No.", PriceMgtDetailLine_LT."Serial No.");
                        end;

                    PriceMgtDetailLine_LT."Ident Numbers Type"::"Group Ident":
                        begin
                            ItemLedgerEntry_LT.SetRange("Variant Code", PriceMgtDetailLine_LT."Variant Code");
                            ItemLedgerEntry_LT.SetRange("Lot No.", PriceMgtDetailLine_LT."Lot No.");
                        end;

                    PriceMgtDetailLine_LT."Ident Numbers Type"::Default, PriceMgtDetailLine_LT."Ident Numbers Type"::EAN:
                        ItemLedgerEntry_LT.SetRange("Variant Code", PriceMgtDetailLine_LT."Variant Code");
                end;

                //IF PriceMgtDetailLine_LT."Customer Price Group" = FashionSetup_LT."Retail Price Group" THEN BEGIN // beterna TK 13.09.2017 #1003 Preisgruppe beim Buchen beachten ...
                if not ItemLedgerEntry_LT.IsEmpty() then begin
                    ItemLedgerEntry_LT.FindSet();
                    repeat
                        // beterna TK 13.09.2017 #1003 Preisgruppe beim Buchen beachten ...
                        //InsertStockValueEntry(ItemLedgerEntry_LT,PriceMgtDetailLine_LT,PstdPriceManagement_LT);  // BEDAV USC 26.06.13 PstdPriceManagement_LT ergänzt
                        //InsertPriceMgtEntries(ItemLedgerEntry_LT,PriceMgtDetailLine_LT,PstdPriceManagement_LT);
                        // statt dessen
                        if Location_LT.Code <> ItemLedgerEntry_LT."Location Code" then
                            Location_LT.Get(ItemLedgerEntry_LT."Location Code");
                        if Location_LT."Location Price Group" = PriceMgtDetailLine_LT."Customer Price Group" then begin
                            InsertStockValueEntry(ItemLedgerEntry_LT, PriceMgtDetailLine_LT, PstdPriceManagement_LT);  // BEDAV USC 26.06.13 PstdPriceManagement_LT ergänzt
                            InsertPriceMgtEntries(ItemLedgerEntry_LT, PriceMgtDetailLine_LT, PstdPriceManagement_LT);
                        end;
                    // ... beterna TK 13.09.2017 #1003
                    until ItemLedgerEntry_LT.Next() = 0;
                end;
                //END; // beterna TK 13.08.2017 #1003 Preisgruppe beim Buchen beachten ...

                PriceMgtDetailLine_LT.Modify();

                CreatePostedDetailLines(PstdPriceManagement_LT, PriceMgtDetailLine_LT);

                Cnt_L := Cnt_L + 1;
                if GuiAllowed() then
                    Window_L.Update(1, Round(Cnt_L / Total_L * 10000, 1));
            until PriceMgtDetailLine_LT.Next() = 0;
        end;

        DeletePriceManagement(PriceManagement_PT);

        if GuiAllowed() then begin
            Window_L.Close();
            Message(DocumentPostedMsg);
        end;

        OnAfterPostPriceManagement(PriceManagement_PT);
    end;

    [Scope('OnPrem')]
    procedure InsertPriceMgtEntries(ItemLedgerEntry_PT: Record "Item Ledger Entry"; PriceMgtDetailLine_PT: Record "Price Management Detail Line"; PostedPriceManagement_PT: Record "Posted Price Management")
    var
        PriceManagementEntry_LT: Record "Price Management Entry";
        NextEntryNo_L: Integer;
    begin
        NextEntryNo_L := 1;
        with PriceManagementEntry_LT do begin
            Reset();
            LockTable();
            if FindLast() then
                NextEntryNo_L := "Entry No." + 1;

            Init();
            "Entry No." := NextEntryNo_L;
            "Item No." := PriceMgtDetailLine_PT."Item No.";
            "Variant Code" := PriceMgtDetailLine_PT."Variant Code";
            "Document No." := PostedPriceManagement_PT."No.";
            "Line No." := PriceMgtDetailLine_PT."Line No.";
            "Posting Date" := PostedPriceManagement_PT."Posting Date";
            "Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
            "Item Ledger Entry Type" := ItemLedgerEntry_PT."Entry Type";
            "Curr. Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";
            "New Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
            "Remaining Quantity" := ItemLedgerEntry_PT."Remaining Quantity";
            "New Inventory Sales Value" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" * ItemLedgerEntry_PT."Remaining Quantity";
            "Reduction Amount" := (PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" - PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)")
                                   * ItemLedgerEntry_PT."Remaining Quantity";
            "Location Code" := ItemLedgerEntry_PT."Location Code";
            "Equation Location Code" := ItemLedgerEntry_PT."Equation Location Code";
            Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreatePostedDocument(var PriceManagement_PT: Record "Price Management"; var PostedPriceManagement_PT: Record "Posted Price Management")
    var
        PriceManagementLine_LT: Record "Price Management Line";
        PostedPriceManagementLine_LT: Record "Posted Price Management Line";
    begin
        PostedPriceManagement_PT.Init();
        PostedPriceManagement_PT.TransferFields(PriceManagement_PT);
        PostedPriceManagement_PT."No." := '';
        PostedPriceManagement_PT."No. Series" := '';
        PostedPriceManagement_PT."Source Document No." := PriceManagement_PT."No.";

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

    [Scope('OnPrem')]
    procedure CreatePostedDetailLines(var PostedPriceManagement_PT: Record "Posted Price Management"; var PriceMgtDetailLine_PT: Record "Price Management Detail Line")
    var
        PstdPriceMgtDetailLine_LT: Record "Pstd. Price Mgt. Detail Line";
    begin
        PstdPriceMgtDetailLine_LT.Init();
        PstdPriceMgtDetailLine_LT.TransferFields(PriceMgtDetailLine_PT);
        PstdPriceMgtDetailLine_LT."Reduction Amount" := PstdPriceMgtDetailLine_LT."Reduction Amount" * -1; //beterna TK 13.09.2017 #1003 Preisgruppe beim Buchen beachten
        PstdPriceMgtDetailLine_LT."Document No." := PostedPriceManagement_PT."No.";
        PstdPriceMgtDetailLine_LT."Line No." := PriceMgtDetailLine_PT."Line No.";
        PstdPriceMgtDetailLine_LT."Source Document No." := PriceMgtDetailLine_PT."Document No.";
        PstdPriceMgtDetailLine_LT."Source Line No." := PriceMgtDetailLine_PT."Line No.";
        PstdPriceMgtDetailLine_LT."Posting Date" := WorkDate();

        OnBeforePstdPriceMgtDetailLineInsert(PstdPriceMgtDetailLine_LT, PriceMgtDetailLine_PT);
        PstdPriceMgtDetailLine_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure InsertStockValueEntry(ItemLedgerEntry_PT: Record "Item Ledger Entry"; var PriceMgtDetailLine_PT: Record "Price Management Detail Line"; PstdPriceManagement_PT: Record "Posted Price Management")
    var
        StockValueEntry_LT: Record "Stock Value Entry";
        StockValueEntriesMgt_LC: Codeunit "Stock Value Entries Mgt.";
        OldValuationPrice_L: Decimal;
        NewValuationPrice_L: Decimal;
    begin
        // BEDAV USC 26.06.13 Parameter PstdPriceManagement_PT ergänzt
        StockValueEntry_LT.Reset();

        StockValueEntry_LT.SetCurrentKey("Item Ledger Entry No.");
        StockValueEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_PT."Entry No.");
        if not StockValueEntry_LT.IsEmpty() then begin
            StockValueEntry_LT.CalcSums("Valuation Price");
            OldValuationPrice_L := StockValueEntry_LT."Valuation Price";
        end else
            Clear(OldValuationPrice_L);

        NewValuationPrice_L := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" - OldValuationPrice_L;

        PriceMgtDetailLine_PT.Quantity := PriceMgtDetailLine_PT.Quantity + ItemLedgerEntry_PT."Remaining Quantity";

        PriceMgtDetailLine_PT."Inventory Sales Value" := PriceMgtDetailLine_PT."Inventory Sales Value"
                                                          + OldValuationPrice_L * ItemLedgerEntry_PT."Remaining Quantity";
        PriceMgtDetailLine_PT."New Inventory Sales Value" := PriceMgtDetailLine_PT."New Inventory Sales Value"
                                                              + (PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" * ItemLedgerEntry_PT."Remaining Quantity");

        PriceMgtDetailLine_PT."Reduction Amount" := PriceMgtDetailLine_PT."Reduction Amount"
                                                    - (NewValuationPrice_L * ItemLedgerEntry_PT."Remaining Quantity");

        if NewValuationPrice_L <> 0 then
            StockValueEntriesMgt_LC.InsertEntriesFromReduction(ItemLedgerEntry_PT, WorkDate(), NewValuationPrice_L, PstdPriceManagement_PT."No.");  // BEDAV USC 26.06.13 anstatt PriceMgtDetailLine_PT."Document No."
    end;

    [Scope('OnPrem')]
    procedure DeletePriceManagement(PriceManagement_PT: Record "Price Management")
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
    begin
        PriceManagement_LT.Reset();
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostPriceManagement(var PriceManagement: Record "Price Management"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostPriceManagement(var PriceManagement: Record "Price Management")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostedPriceManagementInsert(var PriceManagement: Record "Price Management"; var PostedPriceManagement: Record "Posted Price Management")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostedPriceManagementLineInsert(PostedPriceManagementLine: Record "Posted Price Management Line"; var PostedPriceManagement: Record "Posted Price Management")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePstdPriceMgtDetailLineInsert(PstdPriceMgtDetailLine: Record "Pstd. Price Mgt. Detail Line"; var PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;
}

