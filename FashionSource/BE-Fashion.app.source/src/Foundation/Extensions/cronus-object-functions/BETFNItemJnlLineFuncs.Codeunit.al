/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079407 "BET FN Item Jnl Line Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Order Type" = r,
        tabledata "Bin" = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r,
        tabledata "Item Ledger Entry" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Sales & Receivables Setup" = r,
        tabledata "Vendor" = r;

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
        //Fill fashion fields inCopyFromSalesLine().
        ItemJournalLine_PT."BET FN VAT Prod Posting Group" := SalesLine_PT."VAT Prod. Posting Group";
        if not BEWarehouseSetup_LT.Get() then
            exit;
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
        // Übernommen aus TAB83
        ItemJournalLine_PT."BET FN Colour" := SalesLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Statistic Colour Code" := SalesLine_PT."BET FN Statistic Colour Code";
        ItemJournalLine_PT."BET FN Size Run" := SalesLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := SalesLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Ident Nos Type Enum" := SalesLine_PT."BET FN Ident Nos Type Enum";
        ItemJournalLine_PT."BET FN GTIN Code" := SalesLine_PT."BET FN GTIN Code";
        ItemJournalLine_PT."BET FN Order Season" := SalesLine_PT."BET FN Order Season";
        Item_LT.Get(SalesLine_PT."No.");
        ItemJournalLine_PT."BET FN Season" := Item_LT."BET FN Season";
        ItemJournalLine_PT."BET FN Brand" := SalesLine_PT."BET FN Brand";
        ItemJournalLine_PT."BET FN Division" := Item_LT."BET FN Division";
        ItemJournalLine_PT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
        ItemJournalLine_PT."BET FN Label Type" := Item_LT."BET FN Label Type";
        ItemJournalLine_PT."BET FN Vendor No" := Item_LT."Vendor No.";
        ItemJournalLine_PT."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
        ItemJournalLine_PT."BET FN Agent No" := SalesLine_PT."BET FN Agent No";
        ItemJournalLine_PT."BET FN Order Type Variable" := SalesLine_PT."BET FN Order Type Variable";
        ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := SalesLine_PT."VAT Bus. Posting Group";
        ItemJournalLine_PT."BET FN Retail Consignment Type" := SalesLine_PT."BET FN Retail Consignment Type";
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
        ItemJournalLine_PT."BET FN Is Innercompany Posting" := SalesLine_PT."BET FN Is Innercompany Posting";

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
        //Fill fashion fields inCopyFromPurchLine().
        ItemJournalLine_PT."BET FN VAT Prod Posting Group" := PurchLine_PT."VAT Prod. Posting Group";
        if not BEWarehouseSetup_LT.Get() then
            exit;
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
        // Übernommen aus TAB83
        ItemJournalLine_PT."Item Category Code" := PurchLine_PT."Item Category Code";
        ItemJournalLine_PT.Validate("BET FN SeasonType", PurchLine_PT."BET FN SeasonType");
        ItemJournalLine_PT."BET FN Colour" := PurchLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Statistic Colour Code" := PurchLine_PT."BET FN Statistic Colour Code";
        ItemJournalLine_PT."BET FN Size Run" := PurchLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := PurchLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Ident Nos Type Enum" := PurchLine_PT."BET FN Ident Nos Type Enum";
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := PurchLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN Label Price LCY" := PurchLine_PT."BET FN Label Price LCY";
        ItemJournalLine_PT."BET FN Valuation Price" := PurchLine_PT."BET FN Gross Sales Price LCY";
        ItemJournalLine_PT."BET FN GTIN Code" := PurchLine_PT."BET FN GTIN Code";
        ItemJournalLine_PT."BET FN Season" := PurchLine_PT."BET FN Season";
        ItemJournalLine_PT."BET FN Order Season" := PurchLine_PT."BET FN Order Season";
        ItemJournalLine_PT."BET FN Brand" := PurchLine_PT."BET FN Brand";
        ItemJournalLine_PT."BET FN Division" := PurchLine_PT."BET FN Division";
        ItemJournalLine_PT."BET FN Main Waregroup" := PurchLine_PT."BET FN Main Waregroup";
        ItemJournalLine_PT."BET FN Campaign No" := PurchLine_PT."BET FN Campaign No";
        ItemJournalLine_PT."BET FN Label Type" := PurchLine_PT."BET FN Label Type";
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
        ItemJournalLine_PT."BET FN Retail Consignment Type" := PurchLine_PT."BET FN Retail Consignment Type";
        ItemJournalLine_PT."BET FN Is Innercompany Posting" := PurchLine_PT."BET FN Is Innercompany Posting";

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
        // FN-Felder füllen
        ItemJnlLine_PT."BET FN Colour" := ValueEntry_PT."BET FN Colour";
        ItemJnlLine_PT."BET FN Size Run" := ValueEntry_PT."BET FN Size Run";
        ItemJnlLine_PT."BET FN Size" := ValueEntry_PT."BET FN Size";
        ItemJnlLine_PT."BET FN Season" := ValueEntry_PT."BET FN Season";
        ItemJnlLine_PT."BET FN Order Season" := ValueEntry_PT."BET FN Order Season";
        ItemJnlLine_PT."BET FN Campaign No" := ValueEntry_PT."BET FN Campaign No";
        ItemLedgerEntry_LT.Get(ValueEntry_PT."Item Ledger Entry No.");
        ItemJnlLine_PT."BET FN GTIN Code" := ItemLedgerEntry_LT."BET FN GTIN Code";
        ItemJnlLine_PT."BET FN Gross Sales Price LCY" := ValueEntry_PT."BET FN Gross Sales Price LCY";
        ItemJnlLine_PT."BET FN Label Price LCY" := ValueEntry_PT."BET FN Label Price LCY";
        if Item_LT.Get(ItemJnlLine_PT."Item No.") then begin
            ItemJnlLine_PT."BET FN Brand" := Item_LT."BET FN Brand";
            ItemJnlLine_PT."BET FN Ident Nos Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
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
        //Fill fashion fields inCopyFromSalesLine().
        ItemJournalLine_PT."Salespers./Purch. Code" := SalesHeader_PT."Salesperson Code";
        ItemJournalLine_PT."BET FN Contact No" := SalesHeader_PT."Sell-to Contact No.";
        ItemJournalLine_PT."BET FN Is Intercompany Sale" := SalesHeader_PT."Sell-to IC Partner Code" <> '';
        // Übernommen aus TAB83 CopyFromSalesHeader()
        if SalesHeader_PT."BET FN Transfer Order No" <> '' then begin
            ItemJournalLine_PT."Order Type" := ItemJournalLine_PT."Order Type"::Transfer;
            ItemJournalLine_PT."Order No." := SalesHeader_PT."BET FN Transfer Order No";
        end;
    end;

    /// <summary>
    /// FillFNFieldsInItemJnlLineFromPurchHeader.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure FillFNFieldsInItemJnlLineFromPurchHeader(var ItemJournalLine_PT: Record "Item Journal Line"; PurchHeader_PT: Record "Purchase Header")
    begin
        // Übernommen aus TAB83
        ItemJournalLine_PT."BET FN Source Purchaser Code" := PurchHeader_PT."Purchaser Code";
        if PurchHeader_PT."BET FN Transfer Order No" <> '' then begin
            ItemJournalLine_PT."Order Type" := ItemJournalLine_PT."Order Type"::Transfer;
            ItemJournalLine_PT."Order No." := PurchHeader_PT."BET FN Transfer Order No";
        end;

    end;

    /// <summary>
    /// InitFields_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">Record "Item Journal Line".</param>
    [Obsolete('#38946 Pending removal - Parameter must be "var", replaced by procedure ClearFields_FN', '26.3')]
    procedure InitFields_FN(ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // Übernommen aus TAB83
        ItemJournalLine_PT."BET FN Colour" := '';
        ItemJournalLine_PT."BET FN Size Run" := '';
        ItemJournalLine_PT."BET FN Size" := '';
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := 0;
        ItemJournalLine_PT."BET FN Valuation Price" := 0;
        ItemJournalLine_PT."BET FN Label Price LCY" := 0;
        ItemJournalLine_PT."BET FN GTIN Code" := '';
        ItemJournalLine_PT."BET FN Season" := '';
        ItemJournalLine_PT."BET FN Brand" := '';
        ItemJournalLine_PT."BET FN Label Type" := '';
        ItemJournalLine_PT."BET FN Vendor No" := '';
        ItemJournalLine_PT."BET FN Statistic Colour Code" := '';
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

    internal procedure ClearFields_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        ItemJournalLine_PT."BET FN Colour" := '';
        ItemJournalLine_PT."BET FN Size Run" := '';
        ItemJournalLine_PT."BET FN Size" := '';
        ItemJournalLine_PT."BET FN Gross Sales Price LCY" := 0;
        ItemJournalLine_PT."BET FN Valuation Price" := 0;
        ItemJournalLine_PT."BET FN Label Price LCY" := 0;
        ItemJournalLine_PT."BET FN GTIN Code" := '';
        ItemJournalLine_PT."BET FN Season" := '';
        ItemJournalLine_PT."BET FN Brand" := '';
        ItemJournalLine_PT."BET FN Label Type" := '';
        ItemJournalLine_PT."BET FN Vendor No" := '';
        ItemJournalLine_PT."BET FN Statistic Colour Code" := '';
        ItemJournalLine_PT."BET FN Vendor Item No 50" := '';
        ItemJournalLine_PT."BET FN Real Gs Sales Pr LCY" := 0;
        ItemJournalLine_PT."BET FN Gross Staff Disc Gr LCY" := 0;
#pragma warning disable AL0432
        ItemJournalLine_PT."BET FN Sale Time" := 0T;
        ItemJournalLine_PT."BET FN Cash Register No" := '';
#pragma warning restore AL0432
        ItemJournalLine_PT."BET FN Source Document No" := '';
        ItemJournalLine_PT."BET FN Source Purchaser Code" := '';
        ItemJournalLine_PT."BET FN From Import" := false;
        ItemJournalLine_PT."BET FN Staff Discount Pctg" := 0;
        ItemJournalLine_PT."BET FN New Gross Sales Pr LCY" := 0;
        ItemJournalLine_PT."BET FN New Valuation Price" := 0;
        ItemJournalLine_PT."BET FN Colour Description" := '';
    end;

    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="JournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure GetVariant_FN(var JournalLine_PT: Record "Item Journal Line")
    var
        Variant_LT: Record "Item Variant";
        CreateNewVariants_LC: Codeunit "BET FN Create Vrnts And More";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        UnknownVariantErr: Label 'Unknown variant.';
    begin
        // Übernommen aus TAB83
        Variant_LT.Reset();
        if (JournalLine_PT."BET FN Ident Nos Type Enum" <> JournalLine_PT."BET FN Ident Nos Type Enum"::Default) then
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
                    if (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::Purchase)
                    //STATT:
                    //if (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::Purchase) OR
                    //   (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::"Positive Adjmt.")
                    then
                        if Variant_LT.FindFirst() then begin
                            if BETFNFeatureKeyMgt.IsPurchasingBlockedEnabled() then
                                Variant_LT.TestField("Purchasing Blocked", false)
                            else
#pragma warning disable AL0432
                        Variant_LT.TestField("BET FN Blocked For Purchase", false);
#pragma warning restore AL0432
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
    /// GetSingleFashionAttributes_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure GetSingleFashionAttributes_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        // Get() item variant, size run, size or colour if only one of them exists for the item
        if ItemJournalLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", ItemJournalLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            ItemJournalLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", ItemJournalLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                ItemJournalLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", ItemJournalLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                ItemJournalLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssigned_LT.Find('-') and (SizesAssigned_LT.Next() = 0) then
                    ItemJournalLine_PT.Validate("BET FN Size", SizesAssigned_LT.Size);
            end;
        end;
    end;

    /// <summary>
    /// GetEANValues_FN.
    /// </summary>
    /// <param name="EANNo_P">Code[20].</param>
    /// <param name="JournalLine_PT">VAR Record "Item Journal Line".</param>
    [Obsolete('#38558: replaced by GetGTINValues. Switch to the new function immediately.', '26.3')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var JournalLine_PT: Record "Item Journal Line")
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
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

    procedure GetGTINValues(GTIN_P: Code[50]; var ItemJournalLine: Record "Item Journal Line")
    var
        ItemReference: Record "Item Reference";
    begin
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", GTIN_P);
        ItemReference.FindFirst();  // must exist

        ItemJournalLine."Item No." := ItemReference."Item No.";
        ItemJournalLine.Validate(ItemJournalLine."Item No.");
        ItemJournalLine."BET FN GTIN Code" := GTIN_P;
        ItemJournalLine.Validate(ItemJournalLine."Variant Code", ItemReference."Variant Code");
    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    procedure GetEAN_FN(var ItemJournalLine_PT: Record "Item Journal Line"): Boolean
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        // Übernommen aus TAB83
        if (ItemJournalLine_PT."BET FN Ident Nos Type Enum" <> ItemJournalLine_PT."BET FN Ident Nos Type Enum"::Default) and (ItemJournalLine_PT."Variant Code" = '') then
            exit;
        if EAN_LT.GetEAN_FN(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", EAN_LT) then
            ItemJournalLine_PT."BET FN EAN Code" := EAN_LT.Code
    end;

    procedure GetGTIN(var ItemJournalLine: Record "Item Journal Line"): Boolean
    var
        ItemReference: Record "Item Reference";
    begin
        // Übernommen aus TAB83
        if (ItemJournalLine."BET FN Ident Nos Type Enum" <> ItemJournalLine."BET FN Ident Nos Type Enum"::Default) and (ItemJournalLine."Variant Code" = '') then
            exit;

        if ItemReference.BETFNGetGTIN(ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemReference) then
            ItemJournalLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// ShowNewDimensions_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure ShowNewDimensions_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
    begin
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
        // Übernommen aus TAB83
        if ItemJournalLine_PT."Item No." = '' then
            exit;
        ItemJournalLine_PT.Validate(ItemJournalLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", ItemJournalLine_PT."Location Code", ItemJournalLine_PT."Unit of Measure Code", ItemJournalLine_PT."Posting Date"));

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer then
            ItemJournalLine_PT.Validate(ItemJournalLine_PT."BET FN New Gross Sales Pr LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", ItemJournalLine_PT."New Location Code", ItemJournalLine_PT."Unit of Measure Code", ItemJournalLine_PT."Posting Date"));
    end;

    /// <summary>
    /// ValidateVariantCode.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure ValidateVariantCode(var ItemJnlLine_PT: Record "Item Journal Line")
    begin
        ItemJnlLine_PT.Validate("Variant Code");
    end;

    /// <summary>
    /// FillFNFieldsInItemJnlLineFromItem.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="Item">Record Item.</param>
    procedure FillFNFieldsInItemJnlLineFromItem(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item)
    var
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
    begin
        // Fill FN fields
        ItemJournalLine."BET FN Item No 2" := Item."No. 2";
        if Item."VAT Bus. Posting Gr. (Price)" <> '' then
            ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := Item."VAT Bus. Posting Gr. (Price)"
        else begin
            SalesReceivablesSetup_LT.Get();
            ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := SalesReceivablesSetup_LT."VAT Bus. Posting Gr. (Price)";
        end;
        ItemJournalLine."BET FN VAT Prod Posting Group" := Item."VAT Prod. Posting Group";
        ItemJournalLine."BET FN Season" := Item."BET FN Season";
        ItemJournalLine."BET FN Brand" := Item."BET FN Brand";
        ItemJournalLine."BET FN Division" := Item."BET FN Division";
        ItemJournalLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
        ItemJournalLine.Validate(ItemJournalLine."BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
        // für Standardartikel
        CalcGrossSalesPrices_FN(ItemJournalLine);

        ItemJournalLine."BET FN Valuation Price" := Item."Unit Price";
        ItemJournalLine."BET FN Label Price LCY" := Item."BET FN Label Price LCY";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."BET FN Vendor Item No 50" := Item."Vendor Item No.";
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
    procedure FillFNFieldsInItemJnlLineFromItemVariant(var ItemJournalLine_PT: Record "Item Journal Line"; var xItemJournalLine_PT: Record "Item Journal Line")
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        Item: Record Item;
    begin
        // Fill FN fields
        if ItemJournalLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Get(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code");
            ItemJournalLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
            ItemJournalLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
            ItemJournalLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";

            if (ItemJournalLine_PT."Item No." <> '') and (ItemJournalLine_PT."BET FN Colour" <> '') then begin
                ColourAssi_LT.Get(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."BET FN Colour");
                ItemJournalLine_PT."BET FN Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";
                ItemJournalLine_PT."BET FN Colour Description" := ColourAssi_LT."Colour Description";
            end;

            if ItemJournalLine_PT."Variant Code" <> xItemJournalLine_PT."Variant Code" then
                ItemJournalLine_PT."BET FN GTIN Code" := '';

            Item.Get(ItemJournalLine_PT."Item No.");
            ItemJournalLine_PT."BET FN Division" := Item."BET FN Division";
            ItemJournalLine_PT."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
            ItemJournalLine_PT."BET FN Brand" := Item."BET FN Brand";
            ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := Item."VAT Bus. Posting Gr. (Price)";
            ItemJournalLine_PT."BET FN Ident Nos Type Enum" := Item."BET FN Ident Nos Type Enum";
            GetGTIN(ItemJournalLine_PT);
        end;
    end;

    /// <summary>
    /// FillGenBusPostingGroup.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure FillGenBusPostingGroup(var ItemJnlLine_PT: Record "Item Journal Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        // Get() Gen. Bus. Posting Group from Fashion Setup
        if ItemJnlLine_PT."Entry Type" in [ItemJnlLine_PT."Entry Type"::Transfer] then
            ItemJnlLine_PT."Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Group Tr.";

        if (ItemJnlLine_PT."Phys. Inventory" or ItemJnlLine_PT."Warehouse Adjustment") and (ItemJnlLine_PT."Gen. Bus. Posting Group" = '') then
            if FashionSetup_LT."Gen. Bus. Posting Gr. P. Inv." <> '' then
                ItemJnlLine_PT."Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Gr. P. Inv.";
    end;

    /// <summary>
    /// CalcGrossSalesPricesForPostingDate.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForPostingDate(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line")
    begin
        if xItemJnlLine_PT."Posting Date" <> ItemJnlLine_PT."Posting Date" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    /// <summary>
    /// CalcGrossSalesPricesForLocationCode.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line")
    begin
        if xItemJnlLine_PT."Location Code" <> ItemJnlLine_PT."Location Code" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    /// <summary>
    /// CalcGrossSalesPricesForNewLocationCode.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForNewLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line")
    begin
        if xItemJnlLine_PT."New Location Code" <> ItemJnlLine_PT."New Location Code" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    /// <summary>
    /// CalcGrossSalesPricesForUnitOfMeasureCode.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJournalLine">VAR Record "Item Journal Line".</param>
    procedure CalcGrossSalesPricesForUnitOfMeasureCode(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line")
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
    procedure ClearDiscountAmountGross(var ItemJnlLine_PT: Record "Item Journal Line")
    begin
        if (ItemJnlLine_PT."BET FN Real Gs Sales Pr LCY" <> 0) and (ItemJnlLine_PT."Entry Type" = ItemJnlLine_PT."Entry Type"::Sale) then
            ItemJnlLine_PT.Validate(ItemJnlLine_PT."BET FN Real Gs Sales Pr LCY")
        else
            ItemJnlLine_PT."BET FN Discount Amount Gs LCY" := 0;
    end;

    /// <summary>
    /// CheckIfVariantBlockedForPurchase.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    procedure CheckIfVariantBlockedForPurchase(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if ItemJournalLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Get(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code");
            if not ItemJournalLine_PT."Phys. Inventory" then
                if ItemJournalLine_PT."Entry Type" in [ItemJournalLine_PT."Entry Type"::Purchase] then
                    ItemVariant_LT.TestField("Purchasing Blocked", false);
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
        if Bin_LT.Get(ItemJournalLine_PT."New Location Code", ItemJournalLine_PT."New Bin Code") then
            ItemJournalLine_PT."BET FN New Zone Code" := Bin_LT."Zone Code"
        else
            ItemJournalLine_PT."BET FN New Zone Code" := '';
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
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNKeyDataCalculateMgt: Codeunit "BET FN Key Data Calculate Mgt";
        UnitCost: Decimal;
        UnitCostValue: Decimal;
    begin
        OnBeforeCalcUnitAmountForPositiveAdjustment(ItemJournalLine, CalledByFieldNo, IsHandled);

        // exit if unit amount calculation already handled by SkipGetUnitAmountForSerialNoAndLotNo();
        // #todo event erweiterung beantragen für Item, GLSetup
        if IsHandled then
            exit;

        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::"Positive Adjmt." then begin
            IsHandled := true;

            // #todo temp bis event da ist ..
            GeneralLedgerSetup.Get();
            // .. temp

            BETFNKeyDataCalculateMgt.GetAverageUnitCostForItemJnlLine(ItemJournalLine, CalledByFieldNo, UnitCost);
            UnitCostValue := UnitCost;

            // Cronus
            ItemJournalLine."Unit Amount" :=
              Round(
              ((UnitCostValue - ItemJournalLine."Overhead Rate") * ItemJournalLine."Qty. per Unit of Measure") / (1 + ItemJournalLine."Indirect Cost %" / 100),
                GeneralLedgerSetup."Unit-Amount Rounding Precision");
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

    /// <summary>
    /// ValidateShadowStockLocation to verify if the selected "Location Code" or "New Location Code" is a Shadow Location and needs special Posting Groups.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="xItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    internal procedure ValidateShadowStock(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        Location: Record Location;
        NewLocation: Record Location;
        FashionSetup: Record "BET FN Fashion Setup";
        ShadowTransferErr: Label 'Both locations "%1" and "%2" must be of the same type of shadow location.', Comment = '%1="Location Code" %2="New Location Code"';
    begin
        // Check only if manually changed in Item Journal Line
        // Attention: Posting Groups will not change if the "Location Code" is changed back from a Shadow Location to a normal Location.
        if CurrFieldNo = 0 then
            exit;

        if not (ItemJournalLine."Entry Type" in [ItemJournalLine."Entry Type"::"Positive Adjmt.", ItemJournalLine."Entry Type"::"Negative Adjmt.", ItemJournalLine."Entry Type"::Transfer, ItemJournalLine."Entry Type"::Sale]) then
            exit;

        case ItemJournalLine."Entry Type" of
            ItemJournalLine."Entry Type"::"Positive Adjmt.", ItemJournalLine."Entry Type"::"Negative Adjmt.", ItemJournalLine."Entry Type"::Sale:
                if not Location.Get(ItemJournalLine."Location Code") or not Location."BET FN Shadow Location" then
                    exit;
            ItemJournalLine."Entry Type"::Transfer:
                if not Location.Get(ItemJournalLine."Location Code") or not NewLocation.Get(ItemJournalLine."New Location Code") or
                   not (Location."BET FN Shadow Location" or NewLocation."BET FN Shadow Location") then
                    exit;
        end;

        FashionSetup.ReadIsolation(IsolationLevel::ReadUncommitted);
        FashionSetup.Get();
        FashionSetup.TestField("Transfer Shadow Inv.PostingGrp");
        FashionSetup.TestField("Pos.Adj.Shadow Inv.PostingGrp");
        FashionSetup.TestField("Neg.Adj.Shadow Inv.PostingGrp");

        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Transfer then begin
            if Location."BET FN Shadow Location" <> NewLocation."BET FN Shadow Location" then
                Error(ShadowTransferErr, Location.Code, NewLocation.Code);

            ItemJournalLine."Inventory Posting Group" := FashionSetup."Transfer Shadow Inv.PostingGrp";
            ItemJournalLine."Gen. Bus. Posting Group" := FashionSetup."Transfer Shadow Posting Group";
        end else
            case ItemJournalLine."Entry Type" of
                ItemJournalLine."Entry Type"::"Positive Adjmt.", ItemJournalLine."Entry Type"::Sale:
                    if Location."BET FN Shadow Location" then begin
                        ItemJournalLine."Inventory Posting Group" := FashionSetup."Pos.Adj.Shadow Inv.PostingGrp";
                        ItemJournalLine."Gen. Bus. Posting Group" := FashionSetup."Pos.Adj.Shadow Posting Group";
                    end;
                ItemJournalLine."Entry Type"::"Negative Adjmt.":
                    if Location."BET FN Shadow Location" then begin
                        ItemJournalLine."Inventory Posting Group" := FashionSetup."Neg.Adj.Shadow Inv.PostingGrp";
                        ItemJournalLine."Gen. Bus. Posting Group" := FashionSetup."Neg.Adj.Shadow Posting Group";
                    end;
            end;
    end;

    /// <summary>
    /// UpdateColour_FN.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    procedure UpdateColour_FN(var ItemJournalLine: Record "Item Journal Line")
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
    begin
        if ItemJournalLine."BET FN Colour" <> '' then
            if ItemJournalLine."BET FN Ident Nos Type Enum" = ItemJournalLine."BET FN Ident Nos Type Enum"::Default then
                Error(IdentNoTypeDefaultNotAllowedErr);
        if (ItemJournalLine."Item No." <> '') and (ItemJournalLine."BET FN Colour" <> '') then begin
            ColourAssi_LT.Get(ItemJournalLine."Item No.", ItemJournalLine."BET FN Colour");
            ItemJournalLine."BET FN Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";
            ItemJournalLine."BET FN Colour Description" := ColourAssi_LT."Colour Description";
        end;
    end;

    /// <summary>
    /// UpdateVendorItemNo50_FN.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    procedure UpdateVendorItemNo50_FN(var ItemJournalLine: Record "Item Journal Line")
    var
        Item_LT: Record Item;
        ItemHasVendorItemNoErr: Label 'Item %1 has a Vendor Item No. %2, and not %3.', Comment = '%1, %2, %3';
    begin
        if ItemJournalLine."BET FN Vendor Item No 50" <> '' then begin
            if ItemJournalLine."Item No." <> '' then begin
                Item_LT.Get(ItemJournalLine."Item No.");
                if ItemJournalLine."BET FN Vendor Item No 50" <> Item_LT."Vendor Item No." then
                    Error(ItemHasVendorItemNoErr, ItemJournalLine."Item No.", Item_LT."Vendor Item No.", ItemJournalLine."BET FN Vendor Item No 50");
            end;
            Item_LT.SetCurrentKey("Vendor Item No.");
            Item_LT.SetRange("Vendor Item No.", ItemJournalLine."BET FN Vendor Item No 50");
            if ItemJournalLine."BET FN Vendor No" <> '' then
                Item_LT.SetRange("Vendor No.", ItemJournalLine."BET FN Vendor No");
            if Item_LT.Find('-') then
                if Item_LT.Next() = 0 then
                    ItemJournalLine.Validate("Item No.", Item_LT."No.")
                else
                    if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                        ItemJournalLine.Validate("Item No.", Item_LT."No.");
        end;
    end;

    /// <summary>
    /// CheckSeason_FN.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="xItemJournalLine"></param>
    procedure CheckSeason_FN(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line")
    var
        Item: Record Item;
        ItemIsRelatedToSeasonErr: Label 'Item %1 is related to Season %2.', Comment = '%1, %2';
    begin
        if Item."No." <> ItemJournalLine."Item No." then
            Item.Get(ItemJournalLine."Item No.");

        if (ItemJournalLine."BET FN Season" <> xItemJournalLine."BET FN Season") and
           (ItemJournalLine."Item No." <> '') and
           (Item."BET FN Season" <> ItemJournalLine."BET FN Season")
        then
            Error(ItemIsRelatedToSeasonErr, Item."No.", Item."BET FN Season");
    end;

    /// <summary>
    /// UpdateGrossSalesPriceLCY_FN.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="xItemJournalLine"></param>
    procedure UpdateGrossSalesPriceLCY_FN(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line")
    var
        Item_LT: Record Item;
        ItemCat_LT: Record "Item Category";
        VATPostingSetup_LT: Record "VAT Posting Setup";
        BETFNItemJnlLineFunctions: Codeunit "BET FN Item Jnl Line Funcs";
        IsHandled: Boolean;
        YouCannotChangeErr: Label 'You cannot change %1 when %2 is %3.', Comment = '%1, %2, %3';
    begin
        BETFNOnBeforeValidateGrossSalesPriceLCY(ItemJournalLine, IsHandled);
        if IsHandled then
            exit;

        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale then begin
            Item_LT.Get(ItemJournalLine."Item No.");
            Item_LT.TestField(Blocked, false);

            ItemJournalLine.TestField("BET FN VAT Prod Posting Group");
            ItemJournalLine.TestField("BET FN VAT Bus Posting Gr Pr");
            VATPostingSetup_LT.Get(ItemJournalLine."BET FN VAT Bus Posting Gr Pr", ItemJournalLine."BET FN VAT Prod Posting Group");

            case VATPostingSetup_LT."VAT Calculation Type" of
                VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                    VATPostingSetup_LT."VAT %" := 0;
                VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                    Error(YouCannotChangeErr,
                        ItemJournalLine.FieldCaption("BET FN Gross Sales Price LCY"),
                        VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                        VATPostingSetup_LT."VAT Calculation Type");
            end;
            ItemJournalLine."Unit Amount" := Round(ItemJournalLine."BET FN Gross Sales Price LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);

            if ItemCat_LT.Get(ItemJournalLine."Item Category Code") then
                if (ItemCat_LT."BET FN Def Calculation Pctg" <> 0) and
                  (ItemJournalLine."BET FN Ident Nos Type Enum" = ItemJournalLine."BET FN Ident Nos Type Enum"::Default)
                then
                    ItemJournalLine."Unit Cost" := Round((ItemJournalLine."BET FN Gross Sales Price LCY" / ((1 + ItemCat_LT."BET FN Def Calculation Pctg" / 100))));
        end;
        if (ItemJournalLine."BET FN Real Gs Sales Pr LCY" = 0) and (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale) then
            ItemJournalLine."BET FN Real Gs Sales Pr LCY" := ItemJournalLine."BET FN Gross Sales Price LCY";
        if (ItemJournalLine."BET FN Real Gs Sales Pr LCY" <> 0) and (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale) then
            ItemJournalLine.Validate(ItemJournalLine."BET FN Real Gs Sales Pr LCY")
        else
            ItemJournalLine."BET FN Discount Amount Gs LCY" := 0;

        ItemJournalLine."BET FN Valuation Price" := ItemJournalLine."BET FN Gross Sales Price LCY";

        // [consignment]
        if (ItemJournalLine."BET FN Gross Sales Price LCY" <> xItemJournalLine."BET FN Gross Sales Price LCY") then
            BETFNItemJnlLineFunctions.CalcUnitCostConsignment(ItemJournalLine);
    end;

    // UpdateRealGrossSalesPriceLCY_FN.
    procedure UpdateRealGrossSalesPriceLCY_FN(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        Item_LT: Record Item;
        ItemCat_LT: Record "Item Category";
        VATPostingSetup_LT: Record "VAT Posting Setup";
        BETFNItemJnlLineFunctions: Codeunit "BET FN Item Jnl Line Funcs";
        NewUnitPrice_L: Decimal;
        OldUnitPrice_L: Decimal;
        IsHandled: Boolean;
        YouCannotChangeErr: Label 'You cannot change %1 when %2 is %3.', Comment = '%1, %2, %3';
    begin
        BETFNOnBeforeValidateRealGsSalesPrLCY(ItemJournalLine, IsHandled);
        if IsHandled then
            exit;

        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale then begin
            Item_LT.Get(ItemJournalLine."Item No.");
            Item_LT.TestField(Blocked, false);

            ItemJournalLine.TestField("BET FN VAT Prod Posting Group");
            ItemJournalLine.TestField("BET FN VAT Bus Posting Gr Pr");
            VATPostingSetup_LT.Get(ItemJournalLine."BET FN VAT Bus Posting Gr Pr", ItemJournalLine."BET FN VAT Prod Posting Group");

            case VATPostingSetup_LT."VAT Calculation Type" of
                VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                    VATPostingSetup_LT."VAT %" := 0;
                VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                    Error(YouCannotChangeErr,
                        ItemJournalLine.FieldCaption("BET FN Real Gs Sales Pr LCY"),
                        VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                        VATPostingSetup_LT."VAT Calculation Type");
            end;
            if (CurrFieldNo = ItemJournalLine.FieldNo("BET FN Real Gs Sales Pr LCY")) and
               (ItemJournalLine."BET FN Gross Sales Price LCY" = 0)
            then begin
                ItemJournalLine."BET FN Gross Sales Price LCY" := ItemJournalLine."BET FN Real Gs Sales Pr LCY";
                ItemJournalLine."BET FN Valuation Price" := ItemJournalLine."BET FN Gross Sales Price LCY";
            end;
            OldUnitPrice_L := Round(ItemJournalLine."BET FN Gross Sales Price LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
            ItemJournalLine."Unit Amount" := OldUnitPrice_L;

            if (ItemJournalLine."BET FN Real Gs Sales Pr LCY" <> ItemJournalLine."BET FN Gross Sales Price LCY") then begin

                NewUnitPrice_L := Round(ItemJournalLine."BET FN Real Gs Sales Pr LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                ItemJournalLine."Unit Amount" := NewUnitPrice_L;
                ItemJournalLine."BET FN Discount Amount Gs LCY" := ItemJournalLine.Quantity * (ItemJournalLine."BET FN Gross Sales Price LCY" - ItemJournalLine."BET FN Real Gs Sales Pr LCY");
                ItemJournalLine."Discount Amount" := Round(ItemJournalLine."BET FN Discount Amount Gs LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
            end else begin
                ItemJournalLine."BET FN Discount Amount Gs LCY" := 0;
                ItemJournalLine."Discount Amount" := 0;
            end;

            if (ItemJournalLine."Item No." = ItemJournalLine."Item Category Code") and ItemCat_LT.Get(ItemJournalLine."Item Category Code") then
                if (ItemCat_LT."BET FN Def Calculation Pctg" <> 0) and
                   (ItemJournalLine."BET FN Ident Nos Type Enum" = ItemJournalLine."BET FN Ident Nos Type Enum"::Default)
                then
                    ItemJournalLine."Unit Cost" := Round((ItemJournalLine."BET FN Gross Sales Price LCY" / ((1 + ItemCat_LT."BET FN Def Calculation Pctg" / 100))));

            ItemJournalLine.Validate("Unit Amount");
        end;

        // [consignment]
        // the recalculation must be done always since the unit cost may have been changed even if the realized gross sales price did not change.
        //if (ItemJournalLine."BET FN Real Gs Sales Pr LCY" <> xItemJournalLine."BET FN Real Gs Sales Pr LCY") then
        BETFNItemJnlLineFunctions.CalcUnitCostConsignment(ItemJournalLine);
    end;

    /// <summary>
    /// UpdateDiscountAmountGrossLCY_FN.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="xItemJournalLine"></param>
    procedure UpdateDiscountAmountGrossLCY_FN(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line")
    var
        Item_LT: Record Item;
        VATPostingSetup_LT: Record "VAT Posting Setup";
        GrossDiscount_L: Decimal;
        GrossReduceMustNotBeLargerThanErr: Label 'Gross Reduce must not be larger than %1.', Comment = '%1';
        YouCannotChangeErr: Label 'You cannot change %1 when %2 is %3.', Comment = '%1, %2, %3';
    begin
        GrossDiscount_L := (ItemJournalLine.Quantity * ItemJournalLine."BET FN Gross Sales Price LCY") -
                           (ItemJournalLine.Quantity * ItemJournalLine."BET FN Real Gs Sales Pr LCY");
        if ItemJournalLine."BET FN Discount Amount Gs LCY" > GrossDiscount_L then
            Error(GrossReduceMustNotBeLargerThanErr, GrossDiscount_L);
        Item_LT.Get(ItemJournalLine."Item No.");
        if ItemJournalLine."BET FN Real Gs Sales Pr LCY" <> 0 then
            Item_LT.TestField("Price Includes VAT", true);
        Item_LT.TestField(Blocked, false);
        if Item_LT."Price Includes VAT" then begin
            ItemJournalLine.TestField("BET FN VAT Prod Posting Group");
            VATPostingSetup_LT.Get(ItemJournalLine."BET FN VAT Bus Posting Gr Pr", ItemJournalLine."BET FN VAT Prod Posting Group");
            case VATPostingSetup_LT."VAT Calculation Type" of
                VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                    VATPostingSetup_LT."VAT %" := 0;
                VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                    Error(YouCannotChangeErr,
                        ItemJournalLine.FieldCaption("BET FN Discount Amount Gs LCY"),
                        VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                        VATPostingSetup_LT."VAT Calculation Type");
            end;
            ItemJournalLine."Discount Amount" := Round(ItemJournalLine."BET FN Discount Amount Gs LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
        end else
            ItemJournalLine."Discount Amount" := ItemJournalLine."Discount Amount";
    end;

    /// <summary>
    /// UpdateItemNo2_FN.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="xItemJournalLine"></param>
    procedure UpdateItemNo2_FN(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if ItemJournalLine."BET FN Item No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", ItemJournalLine."BET FN Item No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                ItemJournalLine.Validate("Item No.", Item_LT."No.")
            else
                Error(NoIsNotUniqueErr);
        end;
    end;

    /// <summary>
    /// LookupItemNo2_FN.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    procedure LookupItemNo2_FN(var ItemJournalLine: Record "Item Journal Line")
    var
        Item_LT: Record Item;
    begin
        if ItemJournalLine."Item No." <> '' then
            Item_LT.Get(ItemJournalLine."Item No.");

        if Page.RunModal(0, Item_LT) = Action::LookupOK then
            ItemJournalLine.Validate("BET FN Item No 2", Item_LT."No. 2");
    end;

    procedure ValidateLocationCode_FN(var ItemJournalBatch: Record "Item Journal Batch")
    var
        ItemJournalBatch_LT: Record "Item Journal Batch";
        ItemJournalTemplate_LT: Record "Item Journal Template";
        RecordAlreadyExistingErr: Label '%1 %2 for %3 %4 is already existing.', Comment = '%1, %2, %3, %4';
    begin
        if ItemJournalBatch."BET FN Location Code" <> '' then begin
            ItemJournalTemplate_LT.Reset();
            ItemJournalTemplate_LT.SetRange(Type, ItemJournalTemplate_LT.Type::"Phys. Inventory");
            if ItemJournalTemplate_LT.Find('-') then
                repeat
                    ItemJournalBatch_LT.Reset();
                    ItemJournalBatch_LT.SetRange("Journal Template Name", ItemJournalTemplate_LT.Name);
                    ItemJournalBatch_LT.SetRange("BET FN Location Code", ItemJournalBatch."BET FN Location Code");
                    ItemJournalBatch_LT.SetFilter(Name, '<>%1', ItemJournalBatch.Name);
                    if ItemJournalBatch_LT.FindFirst() then
                        Error(RecordAlreadyExistingErr, ItemJournalBatch_LT.TableCaption(), ItemJournalBatch_LT.Name, ItemJournalBatch.FieldCaption("BET FN Location Code"), ItemJournalBatch."BET FN Location Code");
                until ItemJournalTemplate_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CheckAvailabilityAfterItemNetChange.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="ItemNetChange">Decimal.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
#pragma warning disable AA0150
    procedure CheckAvailabilityAfterItemNetChange(var ItemJournalLine: Record "Item Journal Line"; var ItemNetChange: Decimal; var IsHandled: Boolean)
#pragma warning restore AA0150
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        SalesLine: Record "Sales Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if ItemNetChange > 0 then begin
            IsHandled := true;
            exit;
        end;

        SalesLine.Init();
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := ItemJournalLine."Item No.";
        SalesLine."Location Code" := ItemJournalLine."Location Code";
        SalesLine."Shipment Date" := ItemJournalLine."Posting Date";
        SalesLine.Quantity := -ItemNetChange;
        SalesLine."Variant Code" := ItemJournalLine."Variant Code";

        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Check Current Sales Season" then
            if BETFNFashionSetup."Current Sales Season" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Current Sales Season"));
        SalesLine."BET FN Order Type Variable" := BETFNFashionSetup."Sales Reorder Order Type";

        SalesLine."BET FN Colour" := ItemJournalLine."BET FN Colour";
        SalesLine."BET FN Size Run" := ItemJournalLine."BET FN Size Run";
        SalesLine."BET FN Size" := ItemJournalLine."BET FN Size";
        SalesLine."BET FN Order Season" := BETFNFashionSetup."Current Sales Season";
        CheckSalesLineAvailability_FN(SalesLine, SalesLine, true);
    end;

    /// <summary>
    /// CheckSalesLineAvailability_FN.
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="OldSalesLine">Record "Sales Line".</param>
    /// <param name="SetSalesHeader">Boolean.</param>
    procedure CheckSalesLineAvailability_FN(SalesLine: Record "Sales Line"; OldSalesLine: Record "Sales Line"; SetSalesHeader: Boolean)
    var
        TempBETFNMatrixBuffer: Record "BET FN Matrix Buffer" temporary;
        BETFNOrderType: Record "BET FN Order Type";
        SalesHeader: Record "Sales Header";
        BETFNMatrixMgt: Codeunit "BET FN Matrix Mgt";
#pragma warning disable AL0432
        BETFNItemJnlLineFuncs2: Codeunit "BET FN Item Jnl Line Funcs 2";
#pragma warning restore AL0432
        BETFNSalesLineMatrix2: Page "BET FN Sales Line Matrix 2";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        IsHandled: Boolean;
        FieldNo: Integer;
        Index: Integer;
    begin
        OnBeforeCheckSalesLineAvailability_FN(SalesLine, OldSalesLine, SetSalesHeader, IsHandled);

        if IsHandled then
            exit;

        IsHandled := false;
        // Raised via codeunit 5079447 so its existing subscriber contract keeps firing.
        BETFNItemJnlLineFuncs2.RaiseOnBeforeCheckSalesLineAvailability_FN(SalesLine, OldSalesLine, SetSalesHeader, IsHandled);
        if IsHandled then
            exit;

        // TK 30.06.2015 Ticket 464
        if not (BETFNOrderType.Get(BETFNOrderType.Type::Sale, SalesLine."BET FN Order Type Variable")
               and BETFNOrderType."Check Availability")
               or (SalesLine."Variant Code" = '')
        then
            exit;
        // Ende

        BETFNMatrixMgt.SetNoWindows(true);
        BETFNMatrixMgt.SetAttributeFilters(SalesLine."BET FN Colour", SalesLine."BET FN Size Run", SalesLine."BET FN Size");

        if SetSalesHeader then begin
            SalesHeader.Init();
            SalesHeader."Location Code" := SalesLine."Location Code";
            SalesHeader."Shipment Date" := SalesLine."Shipment Date";
            BETFNMatrixMgt.SetSalesHeader(SalesHeader);
        end;

        BETFNMatrixMgt.CreateMatrixFromSalesLine(SalesLine, TempBETFNMatrixBuffer, false, true);

        BETFNSalesLineMatrix2.SetMatrixBuffer(TempBETFNMatrixBuffer);

        TempBETFNMatrixBuffer.Reset();
        TempBETFNMatrixBuffer.SetRange("Line Type", TempBETFNMatrixBuffer."Line Type"::Size);
        if TempBETFNMatrixBuffer.FindFirst() then begin
            RecordRef.GetTable(TempBETFNMatrixBuffer);
            for Index := TempBETFNMatrixBuffer.FieldNo("Field 1") to TempBETFNMatrixBuffer.FieldNo("Field 20") do
                if Format(RecordRef.Field(Index)) = SalesLine."BET FN Size" then begin
                    FieldNo := Index;
                    Index := TempBETFNMatrixBuffer.FieldNo("Field 20");
                end;

            TempBETFNMatrixBuffer.Reset();
            TempBETFNMatrixBuffer.SetRange("Line Type", TempBETFNMatrixBuffer."Line Type"::Quantity);
            TempBETFNMatrixBuffer.SetRange("Delivery Date", OldSalesLine."Shipment Date");
            if TempBETFNMatrixBuffer.FindFirst() then begin
                RecordRef.GetTable(TempBETFNMatrixBuffer);
                FieldRef := RecordRef.Field(FieldNo);
                FieldRef.Value(Format(SalesLine.Quantity));

                if OldSalesLine."Shipment Date" <> SalesLine."Shipment Date" then begin
                    FieldRef := RecordRef.Field(TempBETFNMatrixBuffer.FieldNo("Delivery Date"));
                    FieldRef.Value(SalesLine."Shipment Date");
                end;

                RecordRef.Modify();

                TempBETFNMatrixBuffer.Get(TempBETFNMatrixBuffer."Entry No.");
                BETFNSalesLineMatrix2.CheckAvailability(FieldNo, TempBETFNMatrixBuffer, SalesLine, true, TempBETFNMatrixBuffer);
            end;
        end;
    end;

    /// <summary>
    /// OnBeforePostItemJournalLine_FN.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="TransferLine">Record "Transfer Line".</param>
    procedure OnBeforePostItemJournalLine_FN(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line")
    var
        Item: Record Item;
    begin
        // aus COD5704 Fkt. PostItem
        // FN Felder auf Item Jnl Line übertragen
        ItemJournalLine."BET FN Colour" := TransferLine."BET FN Colour";
        ItemJournalLine."BET FN Size Run" := TransferLine."BET FN Size Run";
        ItemJournalLine."BET FN Size" := TransferLine."BET FN Size";
        ItemJournalLine."BET FN GTIN Code" := TransferLine."BET FN GTIN Code";
        Item.Reset();
        Item.Get(ItemJournalLine."Item No.");
        ItemJournalLine."BET FN Ident Nos Type Enum" := Item."BET FN Ident Nos Type Enum";
        ItemJournalLine."Item Category Code" := Item."Item Category Code";
        ItemJournalLine."BET FN Season" := Item."BET FN Season";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."BET FN Label Price LCY" := Item."BET FN Label Price LCY";
        ItemJournalLine."BET FN Division" := Item."BET FN Division";
        ItemJournalLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
        ItemJournalLine."BET FN Brand" := Item."BET FN Brand";
        ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := TransferLine."BET FN VAT Bus Posting Gr Pr";
        ItemJournalLine."BET FN VAT Prod Posting Group" := TransferLine."BET FN VAT Prod Posting Group";
        ItemJournalLine."Gen. Bus. Posting Group" := TransferLine."BET FN General Bus Post Gr";
        ItemJournalLine."BET FN Retail Consignment Type" := TransferLine."BET FN Retail Consignment Type";
    end;

    /// <summary>
    /// OnAfterCreateItemJnlLine_FN.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="TransferLine">Record "Transfer Line".</param>
    /// <param name="TransferShipmentLine">Record "Transfer Shipment Line".</param>
    procedure OnAfterCreateItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    begin
        // aus COD5704 Fkt. CreateItemJnlLine
        // FN Felder auf Item Jnl Line übertragen
        ItemJournalLine."New Shortcut Dimension 1 Code" := TransferShipmentLine."BET FN Transit Shc Dim 1 Code";
        ItemJournalLine."New Shortcut Dimension 2 Code" := TransferShipmentLine."BET FN Transit Shc Dim 2 Code";
        ItemJournalLine."New Dimension Set ID" := TransferShipmentLine."BET FN Transit Dim Set ID";
        ItemJournalLine."BET FN New Gross Sales Pr LCY" := TransferLine."BET FN Transit Gs Sales Pr LCY";
        ItemJournalLine."BET FN New Valuation Price" := ItemJournalLine."BET FN New Gross Sales Pr LCY";
    end;

    /// <summary>
    /// InsertFashionFieldsForTransferRcpt_FN.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="TransferLine">Record "Transfer Line".</param>
    /// <param name="TransferReceiptLine">Record "Transfer Receipt Line".</param>
    procedure InsertFashionFieldsForTransferRcpt_FN(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferReceiptLine: Record "Transfer Receipt Line")
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        // FN Felder auf Item Jnl Line übertragen
        // aus COD5705 Fkt. PostItemJnlLine
        ItemJournalLine."Shortcut Dimension 1 Code" := TransferReceiptLine."BET FN Transit Shc Dim 1 Code";
        ItemJournalLine."Shortcut Dimension 2 Code" := TransferReceiptLine."BET FN Transit Shc Dim 2 Code";
        ItemJournalLine."Dimension Set ID" := TransferReceiptLine."BET FN Transit Dim Set ID";
        ItemJournalLine."New Shortcut Dimension 1 Code" := TransferReceiptLine."BET FN New Shortcut Dim 1 Code";
        ItemJournalLine."New Shortcut Dimension 2 Code" := TransferReceiptLine."BET FN New Shortcut Dim 2 Code";
        ItemJournalLine."New Dimension Set ID" := TransferReceiptLine."BET FN New Dim Set ID";
        ItemJournalLine."BET FN New Gross Sales Pr LCY" := TransferLine."BET FN New Gross Sales Pr LCY";
        ItemJournalLine."BET FN New Valuation Price" := ItemJournalLine."BET FN New Gross Sales Pr LCY";
        ItemJournalLine."Gen. Bus. Posting Group" := TransferLine."BET FN General Bus Post Gr";
        Item.Reset();
        if Item.Get(ItemJournalLine."Item No.") then begin
            ItemJournalLine."BET FN Ident Nos Type Enum" := Item."BET FN Ident Nos Type Enum";
            ItemJournalLine."Item Category Code" := Item."Item Category Code";
            ItemJournalLine."BET FN Season" := Item."BET FN Season";
            ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
            ItemJournalLine."BET FN Label Price LCY" := Item."BET FN Label Price LCY";
            ItemJournalLine."BET FN Division" := Item."BET FN Division";
            ItemJournalLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
            ItemJournalLine."BET FN Brand" := Item."BET FN Brand";
        end;
        ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := TransferLine."BET FN VAT Bus Posting Gr Pr";
        ItemJournalLine."BET FN VAT Prod Posting Group" := TransferLine."BET FN VAT Prod Posting Group";
        ItemVariant.Reset();
        if ItemVariant.Get(ItemJournalLine."Item No.", ItemJournalLine."Variant Code") then begin
            ItemJournalLine."BET FN Colour" := ItemVariant."BET FN Colour";
            ItemJournalLine."BET FN Size Run" := ItemVariant."BET FN Size Run";
            ItemJournalLine."BET FN Size" := ItemVariant."BET FN Size";
        end;
        ItemJournalLine."BET FN GTIN Code" := TransferLine."BET FN GTIN Code";
        ItemJournalLine."BET FN Retail Consignment Type" := TransferLine."BET FN Retail Consignment Type";
    end;

    /// <summary>
    /// Fill FN fields on item journal line when undoing posted transfer shipment line.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="TransferShipmentLine">Record "Transfer Shipemt Line".</param>
    procedure FillFashionFieldsFromUndoTransShpt(var ItemJournalLine: Record "Item Journal Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    var
        Item: Record Item;
    begin
        Item.Get(TransferShipmentLine."Item No.");
        ItemJournalLine."Item Category Code" := TransferShipmentLine."Item Category Code";
        ItemJournalLine."BET FN Colour" := TransferShipmentLine."BET FN Colour";
        ItemJournalLine."BET FN Size Run" := TransferShipmentLine."BET FN Size Run";
        ItemJournalLine."BET FN Size" := TransferShipmentLine."BET FN Size";
        ItemJournalLine."BET FN Ident Nos Type Enum" := TransferShipmentLine."BET FN Ident Nos Type Enum";
        ItemJournalLine."BET FN GTIN Code" := TransferShipmentLine."BET FN GTIN Code";
        ItemJournalLine."BET FN Season" := Item."BET FN Season";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."BET FN Brand" := Item."BET FN Brand";
        ItemJournalLine."BET FN Division" := Item."BET FN Division";
        ItemJournalLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
        ItemJournalLine."BET FN Source Document No" := TransferShipmentLine."Document No.";
        ItemJournalLine."BET FN VAT Bus Posting Gr Pr" := TransferShipmentLine."BET FN VAT Bus Posting Gr Pr";
        ItemJournalLine."BET FN VAT Prod Posting Group" := TransferShipmentLine."BET FN VAT Prod Posting Group";
        ItemJournalLine."Gen. Bus. Posting Group" := TransferShipmentLine."BET FN General Bus Post Gr";
        ItemJournalLine."BET FN Retail Consignment Type" := TransferShipmentLine."BET FN Retail Consignment Type";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcUnitAmountForPositiveAdjustment(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateGrossSalesPriceLCY(var ItemJournalLine_PT: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateRealGsSalesPrLCY(var ItemJournalLine_PT: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSalesLineAvailability_FN(SalesLine_PT: Record "Sales Line"; OldSalesLine_PT: Record "Sales Line"; SetSalesHeader_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;
}

