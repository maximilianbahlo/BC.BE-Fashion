/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079407 "BET FN Item Jnl Line Funcs"
{


    /// <summary>
    /// FillFNFieldsInItemJrnlLineFromSalesLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsInItemJrnlLineFromSalesLine(var ItemJournalLine_PT: Record "Item Journal Line"; SalesLine_PT: Record "Sales Line")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Item_LT: Record Item;
    begin
        // beterna CLI 12.10.2018
        //Fill fashion fields inCopyFromSalesLine().
        ItemJournalLine_PT."BET FN VAT Prod Posting Group" := SalesLine_PT."VAT Prod. Posting Group";
        // FN WHS
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then begin
            ItemJournalLine_PT."BET FN Warehouse Source Type" := Database::"Sales Line";
            ItemJournalLine_PT."BET FN Warehouse Source Subt" := SalesLine_PT."Document Type".AsInteger();
            ItemJournalLine_PT."BET FN Warehouse Source No" := SalesLine_PT."Document No.";
            ItemJournalLine_PT."BET FN Warehouse Source Ln No" := SalesLine_PT."Line No.";
            ItemJournalLine_PT."BET FN Warehouse Src Subl No" := 0;
            case SalesLine_PT."Document Type" of
                SalesLine_PT."Document Type"::Order:
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"S. Order";
                SalesLine_PT."Document Type"::Invoice:
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"S. Invoice";
                SalesLine_PT."Document Type"::"Credit Memo":
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"S. Credit Memo";
                SalesLine_PT."Document Type"::"Return Order":
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"S. Return Order";
            end;
        end;
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        ItemJournalLine_PT."BET FN Colour" := SalesLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Statistic Colour Code" := SalesLine_PT."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        ItemJournalLine_PT."BET FN Size Run" := SalesLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := SalesLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Identification Nos Type" := SalesLine_PT."BET FN Identification Nos Type";
        ItemJournalLine_PT."BET FN EAN Code" := SalesLine_PT."BET FN EAN Code";
        ItemJournalLine_PT."BET FN Order Season" := SalesLine_PT."BET FN Order Season";
        Item_LT.Get(SalesLine_PT."No.");
        // BEDAV BL 23.12.2016 statt: "No."
        ItemJournalLine_PT."BET FN Season" := Item_LT."BET FN Season";
        ItemJournalLine_PT."BET FN Brand" := SalesLine_PT."BET FN Brand";
        ItemJournalLine_PT."BET FN Division" := Item_LT."BET FN Division";
        ItemJournalLine_PT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
        ItemJournalLine_PT."BET FN Label Type" := Item_LT."BET FN Label Type";
        ItemJournalLine_PT."BET FN Vendor No" := Item_LT."Vendor No.";
#pragma warning disable AL0432
        ItemJournalLine_PT."BET FN Vendor Item No" := CopyStr(Item_LT."Vendor Item No.", 1, MaxStrLen(ItemJournalLine_PT."BET FN Vendor Item No"));
#pragma warning restore AL0432
        ItemJournalLine_PT."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
        ItemJournalLine_PT."BET FN Agent No" := SalesLine_PT."BET FN Agent No";
        ItemJournalLine_PT."BET FN Order Type Variable" := SalesLine_PT."BET FN Order Type Variable";
        ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := SalesLine_PT."VAT Bus. Posting Group";
        ItemJournalLine_PT."BET FN Retail Consignment Type" := SalesLine_PT."BET FN Retail Consignment Type";
        // BEDAV CZ 12.02.16
        ItemJournalLine_PT."BET FN FDim1" := SalesLine_PT."BET FN FDim1";
        ItemJournalLine_PT."BET FN FDim2" := SalesLine_PT."BET FN FDim2";
        ItemJournalLine_PT."BET FN FDim3" := SalesLine_PT."BET FN FDim3";
        ItemJournalLine_PT."BET FN FDim4" := SalesLine_PT."BET FN FDim4";
        ItemJournalLine_PT."BET FN FDim5" := SalesLine_PT."BET FN FDim5";
        ItemJournalLine_PT."BET FN FDim6" := SalesLine_PT."BET FN FDim6";
        ItemJournalLine_PT."BET FN FDim7" := SalesLine_PT."BET FN FDim7";
        ItemJournalLine_PT."BET FN FDim8" := SalesLine_PT."BET FN FDim8";
        ItemJournalLine_PT."BET FN FDim9" := SalesLine_PT."BET FN FDim9";
        ItemJournalLine_PT."BET FN FDim10" := SalesLine_PT."BET FN FDim10";

        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := SalesLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN Valuation Price" := SalesLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN Label Price LCY" := SalesLine_PT."BET FN Label Price LCY";
        ItemJournalLine_PT."BET FN Is Innercompany Posting" := SalesLine_PT."BET FN Is Innercompany Posting"; //Fashion BEDAV TJ 08.02.17

        ItemJournalLine_PT."BET FN Ship-to Code" := SalesLine_PT."BET FN Ship To Code";
    end;

    /// <summary>
    /// FillFNFieldsInItemJrnlLineFromPurchLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure FillFNFieldsInItemJrnlLineFromPurchLine(var ItemJournalLine_PT: Record "Item Journal Line"; PurchLine_PT: Record "Purchase Line")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
    begin
        // beterna CLI 12.10.2018
        //Fill fashion fields inCopyFromPurchLine().
        ItemJournalLine_PT."BET FN VAT Prod Posting Group" := PurchLine_PT."VAT Prod. Posting Group";
        // FN WHS
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then begin
            ItemJournalLine_PT."BET FN Warehouse Source Type" := Database::"Purchase Line";
            ItemJournalLine_PT."BET FN Warehouse Source Subt" := PurchLine_PT."Document Type".AsInteger();
            ItemJournalLine_PT."BET FN Warehouse Source No" := PurchLine_PT."Document No.";
            ItemJournalLine_PT."BET FN Warehouse Source Ln No" := PurchLine_PT."Line No.";
            ItemJournalLine_PT."BET FN Warehouse Src Subl No" := 0;
            case PurchLine_PT."Document Type" of
                PurchLine_PT."Document Type"::Order:
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"P. Order";
                PurchLine_PT."Document Type"::Invoice:
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"P. Invoice";
                PurchLine_PT."Document Type"::"Credit Memo":
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"P. Credit Memo";
                PurchLine_PT."Document Type"::"Return Order":
                    ItemJournalLine_PT."BET FN Warehouse Source Doc" := ItemJournalLine_PT."BET FN Warehouse Source Doc"::"P. Return Order";
            end;
        end;
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        ItemJournalLine_PT."Item Category Code" := PurchLine_PT."Item Category Code";
        //"Product Group Code" := PurchLine."Product Group Code";  // beterna CLI 09.12.2018
        ItemJournalLine_PT."BET FN Season Type" := PurchLine_PT."BET FN Season Type";
        ItemJournalLine_PT."BET FN Colour" := PurchLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Statistic Colour Code" := PurchLine_PT."BET FN Statistic Colour Code";
        ItemJournalLine_PT."BET FN Size Run" := PurchLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := PurchLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Identification Nos Type" := PurchLine_PT."BET FN Identification Nos Type";
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := PurchLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN Label Price LCY" := PurchLine_PT."BET FN Label Price LCY";
        ItemJournalLine_PT."BET FN Valuation Price" := PurchLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN EAN Code" := PurchLine_PT."BET FN EAN Code";
        ItemJournalLine_PT."BET FN Season" := PurchLine_PT."BET FN Season";
        ItemJournalLine_PT."BET FN Order Season" := PurchLine_PT."BET FN Order Season";
        ItemJournalLine_PT."BET FN Brand" := PurchLine_PT."BET FN Brand";
        ItemJournalLine_PT."BET FN Division" := PurchLine_PT."BET FN Division";
        ItemJournalLine_PT."BET FN Main Waregroup" := PurchLine_PT."BET FN Main Waregroup";
        ItemJournalLine_PT."BET FN Campaign No" := PurchLine_PT."BET FN Campaign No";
        ItemJournalLine_PT."BET FN Label Type" := PurchLine_PT."BET FN Label Type";
#pragma warning disable AL0432
        ItemJournalLine_PT."BET FN Vendor Item No" := CopyStr(PurchLine_PT."Vendor Item No.", 1, MaxStrLen(ItemJournalLine_PT."BET FN Vendor Item No"));
#pragma warning restore AL0432
        ItemJournalLine_PT."BET FN Vendor Item No 50" := PurchLine_PT."Vendor Item No.";
        ItemJournalLine_PT."BET FN Vendor No" := PurchLine_PT."Buy-from Vendor No.";
        ItemJournalLine_PT."BET FN Source Document No" := PurchLine_PT."Document No.";
        ItemJournalLine_PT."BET FN Order Type Variable" := PurchLine_PT."BET FN Order Type Variable";
        ItemJournalLine_PT."BET FN Purchase Type" := PurchLine_PT."BET FN Purchase Type";
        ItemJournalLine_PT."BET FN Sales Zone" := PurchLine_PT."BET FN Sales Zone";
        ItemJournalLine_PT."BET FN FDim1" := PurchLine_PT."BET FN FDim1";
        ItemJournalLine_PT."BET FN FDim2" := PurchLine_PT."BET FN FDim2";
        ItemJournalLine_PT."BET FN FDim3" := PurchLine_PT."BET FN FDim3";
        ItemJournalLine_PT."BET FN FDim4" := PurchLine_PT."BET FN FDim4";
        ItemJournalLine_PT."BET FN FDim5" := PurchLine_PT."BET FN FDim5";
        ItemJournalLine_PT."BET FN FDim6" := PurchLine_PT."BET FN FDim6";
        ItemJournalLine_PT."BET FN FDim7" := PurchLine_PT."BET FN FDim7";
        ItemJournalLine_PT."BET FN FDim8" := PurchLine_PT."BET FN FDim8";
        ItemJournalLine_PT."BET FN FDim9" := PurchLine_PT."BET FN FDim9";
        ItemJournalLine_PT."BET FN FDim10" := PurchLine_PT."BET FN FDim10";
        ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := PurchLine_PT."VAT Bus. Posting Group";
        ItemJournalLine_PT."BET FN Retail Consignment Type" := PurchLine_PT."BET FN Retail Consignment Type";   // BEDAV CZ 12.02.16
        ItemJournalLine_PT."BET FN Is Innercompany Posting" := PurchLine_PT."BET FN Is Innercompany Posting"; //Fashion BEDAV TJ 08.02.17

        if (PurchLine_PT."Document Type" = PurchLine_PT."Document Type"::Order) and PurchLine_PT."BET FN Phys. Inventory" then begin
            ItemJournalLine_PT."Phys. Inventory" := PurchLine_PT."BET FN Phys. Inventory";
            ItemJournalLine_PT."BET FN Physical Invt Doc No" := PurchLine_PT."BET FN Phys. Inv. Doc. No.";
            ItemJournalLine_PT."Qty. (Calculated)" := PurchLine_PT."BET FN Phys. Qty. (Calculated)";
            ItemJournalLine_PT."Qty. (Phys. Inventory)" := PurchLine_PT."BET FN Phys. Qty. (Phys. Inv.)";
            ItemJournalLine_PT."Last Item Ledger Entry No." := PurchLine_PT."BET FN Last Item Ledg. E. No.";
        end;
    end;

    /// <summary>
    /// CopyFromOrigValueEntryToItemJnlLine_FN.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="ValueEntry_PT">Record "Value Entry".</param>
    procedure CopyFromOrigValueEntryToItemJnlLine_FN(var ItemJnlLine_PT: Record "Item Journal Line"; ValueEntry_PT: Record "Value Entry")
    var
        Item_LT: Record Item;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // beterna CLI 03.04.2019
        // FN-Felder füllen
        ItemJnlLine_PT."BET FN Colour" := ValueEntry_PT."BET FN Colour";
        ItemJnlLine_PT."BET FN Size Run" := ValueEntry_PT."BET FN Size Run";
        ItemJnlLine_PT."BET FN Size" := ValueEntry_PT."BET FN Size";
        ItemJnlLine_PT."BET FN Season" := ValueEntry_PT."BET FN Season";
        ItemJnlLine_PT."BET FN Order Season" := ValueEntry_PT."BET FN Order Season";
        ItemJnlLine_PT."BET FN Campaign No" := ValueEntry_PT."BET FN Campaign No";
        ItemLedgerEntry_LT.Get(ValueEntry_PT."Item Ledger Entry No.");
        ItemJnlLine_PT."BET FN EAN Code" := ItemLedgerEntry_LT."BET FN EAN Code";
        ItemJnlLine_PT."BET FN Gross Sales Price LCY" := ValueEntry_PT."BET FN Gross Sales Price LCY";
        ItemJnlLine_PT."BET FN Label Price LCY" := ValueEntry_PT."BET FN Label Price LCY";
        if Item_LT.Get(ItemJnlLine_PT."Item No.") then begin
            ItemJnlLine_PT."BET FN Brand" := Item_LT."BET FN Brand";
            ItemJnlLine_PT."BET FN Identification Nos Type" := Item_LT."BET FN Identification Nos Type";
#pragma warning disable AL0432
            ItemJnlLine_PT."BET FN Vendor Item No" := CopyStr(Item_LT."Vendor Item No.", 1, MaxStrLen(ItemJnlLine_PT."BET FN Vendor Item No"));
#pragma warning restore AL0432
            ItemJnlLine_PT."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
            ItemJnlLine_PT."BET FN Vendor No" := Item_LT."Vendor No.";
            ItemJnlLine_PT."BET FN Division" := Item_LT."BET FN Division";
            ItemJnlLine_PT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
            ItemJnlLine_PT."BET FN FDim1" := Item_LT."BET FN FDim1";
            ItemJnlLine_PT."BET FN FDim2" := Item_LT."BET FN FDim2";
            ItemJnlLine_PT."BET FN FDim3" := Item_LT."BET FN FDim3";
            ItemJnlLine_PT."BET FN FDim4" := Item_LT."BET FN FDim4";
            ItemJnlLine_PT."BET FN FDim5" := Item_LT."BET FN FDim5";
            ItemJnlLine_PT."BET FN FDim6" := Item_LT."BET FN FDim6";
            ItemJnlLine_PT."BET FN FDim7" := Item_LT."BET FN FDim7";
            ItemJnlLine_PT."BET FN FDim8" := Item_LT."BET FN FDim8";
            ItemJnlLine_PT."BET FN FDim9" := Item_LT."BET FN FDim9";
            ItemJnlLine_PT."BET FN FDim10" := Item_LT."BET FN FDim10";
        end;
        ItemJnlLine_PT."BET FN Order Type Variable" := ItemLedgerEntry_LT."BET FN Order Type Variable";
        ItemJnlLine_PT."BET FN Purchase Type" := ValueEntry_PT."BET FN Purchase Type";
        ItemJnlLine_PT."BET FN Sales Zone" := ItemLedgerEntry_LT."BET FN Sales Zone";
        ItemJnlLine_PT."Item Category Code" := ValueEntry_PT."BET FN Item Category Code";
        ItemJnlLine_PT."Salespers./Purch. Code" := ValueEntry_PT."Salespers./Purch. Code";
        ItemJnlLine_PT."BET FN Shipment Posted" := ValueEntry_PT."BET FN Shipment Posted";
        ItemJnlLine_PT."BET FN Ship-to Code" := ValueEntry_PT."BET FN Ship-to Code";
    end;

    /// <summary>
    /// FillFNFieldsInItemJnlLineFromSalesHeader.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure FillFNFieldsInItemJnlLineFromSalesHeader(var ItemJournalLine_PT: Record "Item Journal Line"; SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 24.04.2019
        //Fill fashion fields inCopyFromSalesLine().
        ItemJournalLine_PT."Salespers./Purch. Code" := SalesHeader_PT."Salesperson Code";
        ItemJournalLine_PT."BET FN Contact No" := SalesHeader_PT."Sell-to Contact No.";
        // BEDAV THK 23.04.14
        ItemJournalLine_PT."BET FN Is Intercompany Sale" := SalesHeader_PT."Sell-to IC Partner Code" <> '';


        // beterna KWE 05.08.2019
        // Übernommen aus TAB83 CopyFromSalesHeader()
        //Fashion BEDAV TJ 13.02.17...
        if SalesHeader_PT."BET FN Transfer Order No" <> '' then begin
            ItemJournalLine_PT."Order Type" := ItemJournalLine_PT."Order Type"::Transfer;
            ItemJournalLine_PT."Order No." := SalesHeader_PT."BET FN Transfer Order No";
        end;
        //...Fashion BEDAV TJ 13.02.17
    end;

    /// <summary>
    /// FillFNFieldsInItemJnlLineFromPurchHeader.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure FillFNFieldsInItemJnlLineFromPurchHeader(var ItemJournalLine_PT: Record "Item Journal Line"; PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        ItemJournalLine_PT."BET FN Source Purchaser Code" := PurchHeader_PT."Purchaser Code";
        // BEDAV TJ 13.02.17...
        if PurchHeader_PT."BET FN Transfer Order No" <> '' then begin
            ItemJournalLine_PT."Order Type" := ItemJournalLine_PT."Order Type"::Transfer;
            ItemJournalLine_PT."Order No." := PurchHeader_PT."BET FN Transfer Order No";
        end;

    end;

    /// <summary>
    /// InitFields_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">Record "Item Journal Line".</param>
    procedure InitFields_FN(ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        ItemJournalLine_PT."BET FN Colour" := '';
        ItemJournalLine_PT."BET FN Size Run" := '';
        ItemJournalLine_PT."BET FN Size" := '';
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := 0;
        ItemJournalLine_PT."BET FN Valuation Price" := 0;
        ItemJournalLine_PT."BET FN Label Price LCY" := 0;
        ItemJournalLine_PT."BET FN EAN Code" := '';
        ItemJournalLine_PT."BET FN Season" := '';
        ItemJournalLine_PT."BET FN Brand" := '';
        ItemJournalLine_PT."BET FN Label Type" := '';
        ItemJournalLine_PT."BET FN Vendor No" := '';
        ItemJournalLine_PT."BET FN Statistic Colour Code" := '';
        // BEDAV USC 15.10.15
#pragma warning disable AL0432
        ItemJournalLine_PT."BET FN Vendor Item No" := '';
#pragma warning restore AL0432
        ItemJournalLine_PT."BET FN Vendor Item No 50" := '';
        ItemJournalLine_PT."BET FN Real Gs Sales Pr LCY" := 0;
        ItemJournalLine_PT."BET FN Gross Staff Disc Gr LCY" := 0;
        ItemJournalLine_PT."BET FN Sale Time" := 0T;
        ItemJournalLine_PT."BET FN Cash Register No" := '';
        ItemJournalLine_PT."BET FN Source Document No" := '';
        ItemJournalLine_PT."BET FN Source Purchaser Code" := '';
        ItemJournalLine_PT."BET FN From Import" := false;
        ItemJournalLine_PT."BET FN Staff Discount Pctg" := 0;
        ItemJournalLine_PT."BET FN New Gross Sales Pr LCY" := 0;
        ItemJournalLine_PT."BET FN New Valuation Price" := 0;

    end;

    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="JournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure GetVariant_FN(var JournalLine_PT: Record "Item Journal Line")
    var
        Variant_LT: Record "Item Variant";
        CreateNewVariants_LC: Codeunit "BET FN Create Vrnts And More";
        UnknownVariantErr: Label 'Unknown variant.';
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        Variant_LT.Reset();
        if (JournalLine_PT."BET FN Identification Nos Type" <> JournalLine_PT."BET FN Identification Nos Type"::Default) then
            if (JournalLine_PT."BET FN Colour" = '') or (JournalLine_PT."BET FN Size Run" = '') or (JournalLine_PT."BET FN Size" = '') then begin
                if JournalLine_PT."Variant Code" <> '' then
                    JournalLine_PT."Variant Code" := '';
            end else
                if JournalLine_PT."Variant Code" <> '' then begin
                    JournalLine_PT.TestField("Item No.");
                    Variant_LT.Get(JournalLine_PT."Item No.", JournalLine_PT."Variant Code");
                    JournalLine_PT.TestField("BET FN Colour", Variant_LT."BET FN Colour");
                    JournalLine_PT.TestField("BET FN Size Run", Variant_LT."BET FN Size Run");
                    JournalLine_PT.TestField("BET FN Size", Variant_LT."BET FN Size");
                end else begin
                    Variant_LT.SetRange("Item No.", JournalLine_PT."Item No.");
                    Variant_LT.SetRange("BET FN Colour", JournalLine_PT."BET FN Colour");
                    Variant_LT.SetRange("BET FN Size Run", JournalLine_PT."BET FN Size Run");
                    Variant_LT.SetRange("BET FN Size", JournalLine_PT."BET FN Size");
                    // BEDAV SF 03.02.17 ...
                    if (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::Purchase)
                    //STATT:
                    //if (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::Purchase) OR
                    //   (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::"Positive Adjmt.")
                    // ... BEDAV SF 03.02.17
                    then
                        if Variant_LT.FindFirst() then begin
                            Variant_LT.TestField("BET FN Blocked For Purchase", false);
                            JournalLine_PT.Validate("Variant Code", Variant_LT.Code)
                        end else begin
                            JournalLine_PT."Variant Code" := CreateNewVariants_LC.CreateNewVariant(JournalLine_PT."Item No.",
                                                                                                   JournalLine_PT."BET FN Colour",
                                                                                                   JournalLine_PT."BET FN Size Run",
                                                                                                   JournalLine_PT."BET FN Size");
                            JournalLine_PT.Validate("Variant Code");
                        end
                    else
                        if Variant_LT.FindFirst() then
                            JournalLine_PT.Validate("Variant Code", Variant_LT.Code)
                        else
                            Error(UnknownVariantErr);
                end;
    end;

    /// <summary>
    /// GetEANValues_FN.
    /// </summary>
    /// <param name="EANNo_P">Code[20].</param>
    /// <param name="JournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure GetEANValues_FN(EANNo_P: Code[20]; var JournalLine_PT: Record "Item Journal Line")
    var
        EAN_LT: Record "BET FN EAN";
    begin
        // beterna KWE 05.08.201
        // Übernommen aus TAB83
        if JournalLine_PT."Entry Type" in [JournalLine_PT."Entry Type"::Sale, JournalLine_PT."Entry Type"::"Negative Adjmt."] then
            EAN_LT.Get(EANNo_P);
        if EAN_LT.Get(EANNo_P) then begin
            JournalLine_PT."Item No." := EAN_LT."Item No.";
            JournalLine_PT.Validate(JournalLine_PT."Item No.");
            JournalLine_PT."BET FN EAN Code" := EANNo_P;
            JournalLine_PT.Validate(JournalLine_PT."Variant Code", EAN_LT."Variant Code");
        end;
    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetEAN_FN(var ItemJournalLine_PT: Record "Item Journal Line"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        if (ItemJournalLine_PT."BET FN Identification Nos Type" <> ItemJournalLine_PT."BET FN Identification Nos Type"::Default) and (ItemJournalLine_PT."Variant Code" = '') then
            exit;
        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", EAN_LT) then
            ItemJournalLine_PT."BET FN EAN Code" := EAN_LT.Code

    end;

    /// <summary>
    /// ShowNewDimensions_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure ShowNewDimensions_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83

        ItemJournalLine_PT."Dimension Set ID" :=
          DimensionManagement_LC.EditDimensionSet(
            ItemJournalLine_PT."Dimension Set ID", StrSubstNo('%1 %2 %3', ItemJournalLine_PT."Journal Template Name", ItemJournalLine_PT."Journal Batch Name", ItemJournalLine_PT."Line No."),
            ItemJournalLine_PT."New Shortcut Dimension 1 Code", ItemJournalLine_PT."New Shortcut Dimension 2 Code");
    end;

    /// <summary>
    /// CalcGrossSalesPrices_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPrices_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        // beterna BL 30.07.2018 ...
        if ItemJournalLine_PT."Item No." = '' then
            exit;
        // ... beterna BL 30.07.2018
        ItemJournalLine_PT.Validate(ItemJournalLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", ItemJournalLine_PT."Location Code", ItemJournalLine_PT."Unit of Measure Code", ItemJournalLine_PT."Posting Date"));

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer then
            ItemJournalLine_PT.Validate(ItemJournalLine_PT."BET FN New Gross Sales Pr LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", ItemJournalLine_PT."New Location Code", ItemJournalLine_PT."Unit of Measure Code", ItemJournalLine_PT."Posting Date"));
    end;

    /// <summary>
    /// CreateNewDim_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="Type1">Integer.</param>
    /// <param name="No1">Code[20].</param>
    /// <param name="Type2">Integer.</param>
    /// <param name="No2">Code[20].</param>
    /// <param name="Type3">Integer.</param>
    /// <param name="No3">Code[20].</param>
    /// <param name="Type4">Integer.</param>
    /// <param name="No4">Code[20].</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreateNewDim_FN(var ItemJournalLine_PT: Record "Item Journal Line"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20])
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        ItemJournalLine_PT."New Shortcut Dimension 1 Code" := '';
        ItemJournalLine_PT."New Shortcut Dimension 2 Code" := '';
        ItemJournalLine_PT."New Dimension Set ID" := 0;

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer then begin
            DimensionManagement_LC.AddDimSource(DimSource, Type1, No1, true);
            DimensionManagement_LC.AddDimSource(DimSource, Type2, No2);
            DimensionManagement_LC.AddDimSource(DimSource, Type3, No3);

            // Für DIM vom Lagerort
            DimensionManagement_LC.AddDimSource(DimSource, Type4, No4);

            ItemJournalLine_PT."New Dimension Set ID" :=
                DimensionManagement_LC.GetDefaultDimID(
                    DimSource, ItemJournalLine_PT."Source Code", ItemJournalLine_PT."New Shortcut Dimension 1 Code", ItemJournalLine_PT."New Shortcut Dimension 2 Code", 0, 0);
        end;

    end;

    /// <summary>
    /// ValidateVariantCode.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure ValidateVariantCode(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna CLI 30.10.19
        ItemJnlLine_PT.Validate("Variant Code");
    end;

    /// <summary>
    /// FillFNFieldsInItemJnlLineFromItem.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="Item">Record Item.</param>
    procedure FillFNFieldsInItemJnlLineFromItem(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item);
    var
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
    begin
        // beterna SKe 28.01.2020
        // Fill FN fields
        ItemJournalLine."BET FN Item No 2" := Item."No. 2";
        // BEDAV TK 06.07.2015...
        if Item."VAT Bus. Posting Gr. (Price)" <> '' then
            ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := Item."VAT Bus. Posting Gr. (Price)"
        else begin
            SalesReceivablesSetup_LT.Get();
            ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := SalesReceivablesSetup_LT."VAT Bus. Posting Gr. (Price)";
        end;
        // ...BEDAV TK 06.07.2015
        ItemJournalLine."BET FN VAT Prod Posting Group" := Item."VAT Prod. Posting Group";
        ItemJournalLine."BET FN Season" := Item."BET FN Season";
        ItemJournalLine."BET FN Brand" := Item."BET FN Brand";
        ItemJournalLine."BET FN Division" := Item."BET FN Division";
        ItemJournalLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
        ItemJournalLine.Validate(ItemJournalLine."BET FN Identification Nos Type", Item."BET FN Identification Nos Type");
        // für Standardartikel
        CalcGrossSalesPrices_FN(ItemJournalLine);

        ItemJournalLine."BET FN Valuation Price" := Item."Unit Price";
        ItemJournalLine."BET FN Label Price LCY" := Item."BET FN Label Price LCY";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
#pragma warning disable AL0432
        ItemJournalLine."BET FN Vendor Item No" := CopyStr(Item."Vendor Item No.", 1, MaxStrLen(ItemJournalLine."BET FN Vendor Item No"));
#pragma warning restore AL0432
        ItemJournalLine."BET FN Vendor Item No 50" := Item."Vendor Item No.";
        ItemJournalLine."BET FN Purchase Type" := Item."BET FN Purchase Type";
        ItemJournalLine."BET FN FDim1" := Item."BET FN FDim1";
        ItemJournalLine."BET FN FDim2" := Item."BET FN FDim2";
        ItemJournalLine."BET FN FDim3" := Item."BET FN FDim3";
        ItemJournalLine."BET FN FDim4" := Item."BET FN FDim4";
        ItemJournalLine."BET FN FDim5" := Item."BET FN FDim5";
        ItemJournalLine."BET FN FDim6" := Item."BET FN FDim6";
        ItemJournalLine."BET FN FDim7" := Item."BET FN FDim7";
        ItemJournalLine."BET FN FDim8" := Item."BET FN FDim8";
        ItemJournalLine."BET FN FDim9" := Item."BET FN FDim9";
        ItemJournalLine."BET FN FDim10" := Item."BET FN FDim10";
    end;

    /// <summary>
    /// FillFNFieldsInItemJnlLineFromItemVariant.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure FillFNFieldsInItemJnlLineFromItemVariant(var ItemJournalLine_PT: Record "Item Journal Line"; var xItemJournalLine_PT: Record "Item Journal Line");
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        Item: Record Item;
    begin
        // beterna SKe 28.01.2020
        // Fill FN fields
        if ItemJournalLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Get(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code");
            ItemJournalLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
            ItemJournalLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
            ItemJournalLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";

            if (ItemJournalLine_PT."Item No." <> '') and (ItemJournalLine_PT."BET FN Colour" <> '') then begin
                ColourAssi_LT.Get(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."BET FN Colour");
                ItemJournalLine_PT."BET FN Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";
                // BEDAV USC 15.10.15
                ItemJournalLine_PT."BET FN Colour Description" := ColourAssi_LT."Colour Description";
            end;

            if ItemJournalLine_PT."Variant Code" <> xItemJournalLine_PT."Variant Code" then
                ItemJournalLine_PT."BET FN EAN Code" := '';
            Item.Get(ItemJournalLine_PT."Item No.");
            ItemJournalLine_PT."BET FN Division" := Item."BET FN Division";
            ItemJournalLine_PT."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
            ItemJournalLine_PT."BET FN Brand" := Item."BET FN Brand";
            ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := Item."VAT Bus. Posting Gr. (Price)";
            ItemJournalLine_PT."BET FN Identification Nos Type" := Item."BET FN Identification Nos Type";
            GetEAN_FN(ItemJournalLine_PT);
        end;
    end;

    /// <summary>
    /// CreateFNDimForItemNo.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreateFNDimForItemNo(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if ItemJnlLine_PT."Item No." = '' then begin
#pragma warning disable AL0432
            CreateNewDim_FN(
              ItemJnlLine_PT,
              Database::Item, ItemJnlLine_PT."Item No.",
              Database::"Salesperson/Purchaser", ItemJnlLine_PT."Salespers./Purch. Code",
              Database::"Work Center", ItemJnlLine_PT."Work Center No.",
              Database::Location, ItemJnlLine_PT."New Location Code");
#pragma warning restore AL0432
            exit;
        end;

        if ((not (ItemJnlLine_PT."Order Type" in [ItemJnlLine_PT."Order Type"::Production, ItemJnlLine_PT."Order Type"::Assembly])) or (ItemJnlLine_PT."Order No." = '')) and not ItemJnlLine_PT."Phys. Inventory"
            then
#pragma warning disable AL0432
            CreateNewDim_FN(
              ItemJnlLine_PT,
              Database::Item, ItemJnlLine_PT."Item No.",
              Database::"Salesperson/Purchaser", ItemJnlLine_PT."Salespers./Purch. Code",
              Database::"Work Center", ItemJnlLine_PT."Work Center No.",
              Database::Location, ItemJnlLine_PT."New Location Code");
#pragma warning restore AL0432
    end;

    /// <summary>
    /// FillGenBusPostingGroup.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure FillGenBusPostingGroup(var ItemJnlLine_PT: Record "Item Journal Line");
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 28.01.2020
        // Get() Gen. Bus. Posting Group from Fashion Setup
        if ItemJnlLine_PT."Entry Type" in [ItemJnlLine_PT."Entry Type"::Transfer] then begin
            FashionSetup_LT.Get();
            ItemJnlLine_PT."Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Group Tr.";
        end;
    end;

    /// <summary>
    /// CalcGrossSalesPricesForPostingDate.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForPostingDate(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if xItemJnlLine_PT."Posting Date" <> ItemJnlLine_PT."Posting Date" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    /// <summary>
    /// CalcGrossSalesPricesForLocationCode.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if xItemJnlLine_PT."Location Code" <> ItemJnlLine_PT."Location Code" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    /// <summary>
    /// CalcGrossSalesPricesForNewLocationCode.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForNewLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if xItemJnlLine_PT."New Location Code" <> ItemJnlLine_PT."New Location Code" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    /// <summary>
    /// CalcGrossSalesPricesForUnitOfMeasureCode.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJournalLine">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForUnitOfMeasureCode(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line");
    begin
        if xItemJournalLine."Unit of Measure Code" <> ItemJournalLine."Unit of Measure Code" then
            CalcGrossSalesPrices_FN(ItemJournalLine);
    end;

    /// <summary>
    /// CalcUnitCostConsignment.
    /// </summary>
    /// <param name="ItemJnlLine">VAR Record "Item Journal Line".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure CalcUnitCostConsignment(var ItemJnlLine: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
        // [consignment]
        IsHandled := false;
        if CalcUnitCostConsignment(ItemJnlLine) then
            IsHandled := true;
    end;

    /// <summary>
    /// CalcUnitCostConsignment.
    /// </summary>
    /// <param name="ItemJnlLine">VAR Record "Item Journal Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CalcUnitCostConsignment(var ItemJnlLine: Record "Item Journal Line"): Boolean
    var
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        Item: Record Item;
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        UnitCost: Decimal;
    begin
        // [consignment]
        if (ItemJnlLine."Entry Type" <> ItemJnlLine."Entry Type"::Sale) then
            exit(false);

        if (ItemJnlLine."BET FN Retail Consignment Type" = ItemJnlLine."BET FN Retail Consignment Type"::" ") then
            exit(false);

        Item.Get(ItemJnlLine."Item No.");

        // CalcGrossSalesPrices_FN(ItemJnlLine);
        BETFNConsgtCalcMgtDef.CalcVendorConsignmentCondition(Item."Vendor No.", Item."No.", ItemJnlLine."Posting Date", BETFNVendorConsgtCondition);
        if BETFNVendorConsgtCondition."Margin  %" = 0 then
            exit(false);

        UnitCost := BETFNConsgtCalcMgtDef.CalcPurchasePriceFromSalesPriceInclVAT(Item."Vendor No.", '', ItemJnlLine."Posting Date", ItemJnlLine."BET FN VAT Bus Posting Gr Pr", ItemJnlLine."BET FN VAT Prod Posting Group", ItemJnlLine."BET FN Gross Sales Price LCY", ItemJnlLine."BET FN Real Gs Sales Pr LCY");

        if UnitCost <> 0 then begin
            ItemJnlLine.Validate("Unit Cost", UnitCost);
            exit(true);
        end else
            exit(false);
    end;

    /// <summary>
    /// ClearDiscountAmountGross.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure ClearDiscountAmountGross(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if (ItemJnlLine_PT."BET FN Real Gs Sales Pr LCY" <> 0) and (ItemJnlLine_PT."Entry Type" = ItemJnlLine_PT."Entry Type"::Sale) then
            ItemJnlLine_PT.Validate(ItemJnlLine_PT."BET FN Real Gs Sales Pr LCY")
        else
            ItemJnlLine_PT."BET FN Discount Amount Gs LCY" := 0;
    end;

    /// <summary>
    /// CreateDimensionsForLocation.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreateDimensionsForLocation(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        DefaultDimSource: List of [Dictionary of [Integer, Code[20]]];
    begin

        CreateDefaultDimSourceForLocation(ItemJournalLine_PT, DefaultDimSource, ItemJournalLine_PT."Location Code");
        // beterna SKe 28.01.2020
        ItemJournalLine_PT.CreateDim(DefaultDimSource);

#pragma warning disable AL0432
        CreateNewDim_FN(
          ItemJournalLine_PT,
          Database::Item, ItemJournalLine_PT."Item No.",
          Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
          Database::"Work Center", ItemJournalLine_PT."Work Center No.",
          Database::Location, ItemJournalLine_PT."New Location Code");
#pragma warning restore AL0432
    end;

    /// <summary>
    /// CreateDimensionsForSalespersPurchCode.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreateDimensionsForSalespersPurchCode(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
#pragma warning disable AL0432
        CreateNewDim_FN(
              ItemJournalLine_PT,
              Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
              Database::Item, ItemJournalLine_PT."Item No.",
              Database::"Work Center", ItemJournalLine_PT."Work Center No.",
              Database::Location, ItemJournalLine_PT."New Location Code");
#pragma warning restore AL0432
    end;

    /// <summary>
    /// CreateDimensionsForNewLocation.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreateDimensionsForNewLocation(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        DefaultDimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna SKe 28.01.2020
        // DIM vom Lagerort
        CreateDefaultDimSourceForLocation(ItemJournalLine_PT, DefaultDimSource, ItemJournalLine_PT."Location Code");
        // beterna SKe 28.01.2020
        ItemJournalLine_PT.CreateDim(DefaultDimSource);

#pragma warning disable AL0432
        CreateNewDim_FN(
          ItemJournalLine_PT,
          Database::Item, ItemJournalLine_PT."Item No.",
          Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
          Database::"Work Center", ItemJournalLine_PT."Work Center No.",
          Database::Location, ItemJournalLine_PT."New Location Code");
#pragma warning restore AL0432
    end;

    /// <summary>
    /// CheckIfVariantBlockedForPurchase.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure CheckIfVariantBlockedForPurchase(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 28.01.2020
        if ItemJournalLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Get(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code");
            if not ItemJournalLine_PT."Phys. Inventory" then
                // BEDAV SF 03.02.17 ...
                if ItemJournalLine_PT."Entry Type" in [ItemJournalLine_PT."Entry Type"::Purchase] then
                    //STATT: if "Entry Type" IN ["Entry Type"::Purchase, "Entry Type"::"Positive Adjmt."]  then begin
                    // ... BEDAV SF 03.02.17
                    ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);
        end;
    end;

    /// <summary>
    /// GetZoneCodeForBin.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure GetZoneCodeForBin(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna SKe 28.01.2020
        if Bin_LT.Get(ItemJournalLine_PT."Location Code", ItemJournalLine_PT."Bin Code") then
            ItemJournalLine_PT."BET FN Zone Code" := Bin_LT."Zone Code"
        else
            ItemJournalLine_PT."BET FN Zone Code" := '';
    end;

    /// <summary>
    /// GetNewZoneCodeForNewBin.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure GetNewZoneCodeForNewBin(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna SKe 28.01.2020
        if Bin_LT.Get(ItemJournalLine_PT."New Location Code", ItemJournalLine_PT."New Bin Code") then
            ItemJournalLine_PT."BET FN New Zone Code" := Bin_LT."Zone Code"
        else
            ItemJournalLine_PT."BET FN New Zone Code" := '';
    end;

    /// <summary>
    /// CreateDimensionsForNo.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreateDimensionsForNo(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        if ItemJournalLine_PT."No." = '' then begin
#pragma warning disable AL0432
            CreateNewDim_FN(
            ItemJournalLine_PT,
            Database::"Work Center", ItemJournalLine_PT."Work Center No.",
            Database::Item, ItemJournalLine_PT."Item No.",
            Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
            Database::Location, ItemJournalLine_PT."New Location Code");
            exit;
        end;
        if ItemJournalLine_PT."Work Center No." <> '' then
            CreateNewDim_FN(
             ItemJournalLine_PT,
             Database::"Work Center", ItemJournalLine_PT."Work Center No.",
             Database::Item, ItemJournalLine_PT."Item No.",
             Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
             Database::Location, ItemJournalLine_PT."New Location Code");
#pragma warning restore AL0432
    end;

    /// <summary>
    /// SetUnitCostforSerialNoAndLotNo.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="UnitCost">VAR Decimal.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure SetUnitCostforSerialNoAndLotNo(var ItemJournalLine: Record "Item Journal Line"; var UnitCost: Decimal; var IsHandled: Boolean)
    begin
        if (ItemJournalLine."Serial No." <> '') or (ItemJournalLine."Lot No." <> '') then begin
            UnitCost := ItemJournalLine."Unit Cost";
            IsHandled := true;
        end;
    end;

    /// <summary>
    /// SkipGetUnitAmountForSerialNoAndLotNo.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure SkipGetUnitAmountForSerialNoAndLotNo(var ItemJournalLine: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
        if (ItemJournalLine."Serial No." <> '') or (ItemJournalLine."Lot No." <> '') then
            IsHandled := true;
    end;

    /// <summary>
    /// Replace case for positive adjustment in Table 83 Item Journal Line GetUnitAmount().
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="CalledByFieldNo"></param>
    /// <param name="IsHandled"></param>
    procedure CalcUnitAmountForPositiveAdjustment(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        GLSetup: Record "General Ledger Setup";
        Item: Record Item;
        BETFNKeyDataCalculateMgt: Codeunit "BET FN Key Data Calculate Mgt";
        UnitCost: Decimal;
        UnitCostValue: Decimal;
    begin
        // exit if unit amount calculation already handled by SkipGetUnitAmountForSerialNoAndLotNo();
        // #todo event erweiterung beantragen für Item, GLSetup
        if IsHandled then
            exit;

        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::"Positive Adjmt." then begin
            IsHandled := true;

            // #todo temp bis event da ist ..
            Item.Get(ItemJournalLine."Item No.");
            GLSetup.Get();
            // .. temp

            // BE-terna Fashion ..
            BETFNKeyDataCalculateMgt.GetAverageUnitCostForItemJnlLine(ItemJournalLine, CalledByFieldNo, UnitCost);
            UnitCostValue := UnitCost;
            // .. BE-terna Fashion

            // Cronus
            ItemJournalLine."Unit Amount" :=
              Round(
              ((UnitCostValue - ItemJournalLine."Overhead Rate") * ItemJournalLine."Qty. per Unit of Measure") / (1 + ItemJournalLine."Indirect Cost %" / 100),
                GLSetup."Unit-Amount Rounding Precision");
        end;
    end;

    /// <summary>
    /// UseVendorCurrency.
    /// </summary>
    /// <param name="PriceCalculationBuffer">VAR Record "Price Calculation Buffer".</param>
    /// <param name="ItemJournalLine">Record "Item Journal Line".</param>
    procedure UseVendorCurrency(var PriceCalculationBuffer: Record "Price Calculation Buffer"; ItemJournalLine: Record "Item Journal Line")
    var
        Item: Record Item;
        Vendor: Record Vendor;
    begin
        Item.Get(PriceCalculationBuffer."Asset No.");
        if Item."Vendor No." <> '' then begin
            Vendor.Get(Item."Vendor No.");
            if Vendor."Currency Code" <> '' then
                PriceCalculationBuffer.Validate("Currency Code", Vendor."Currency Code");
        end;
    end;

    local procedure CreateDefaultDimSourceForLocation(var ItemJournalLine: Record "Item Journal Line"; var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; LocationCode: Code[20])
    var
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimensionManagement.AddDimSource(DefaultDimSource, Database::Item, ItemJournalLine."Item No.", false);
        DimensionManagement.AddDimSource(DefaultDimSource, Database::"Salesperson/Purchaser", ItemJournalLine."Salespers./Purch. Code", false);
        DimensionManagement.AddDimSource(DefaultDimSource, Database::"Work Center", ItemJournalLine."Work Center No.", false);
        DimensionManagement.AddDimSource(DefaultDimSource, Database::Location, LocationCode, true);
    end;

    /// <summary>
    /// AddLocation2DefDimSourceItmJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="DefaultDimSource">VAR List of [Dictionary of [Integer, Code[20]]].</param>
    /// <param name="FieldNo">Integer.</param>
    procedure AddLocation2DefDimSourceItmJnlLine(var ItemJournalLine: Record "Item Journal Line"; var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; FieldNo: Integer)
    var
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimensionManagement.AddDimSource(DefaultDimSource, Database::Location, ItemJournalLine."Location Code", ItemJournalLine.FieldNo("Location Code") = FieldNo);
    end;

}

