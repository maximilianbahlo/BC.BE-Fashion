/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079407 "BET FN Item Jnl Line Funcs"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    // beterna USC 01.02.2018 - Quellcode aus C22 ausgelagert
    // beterna CLI 12.10.2018 - #1215 MwSt.-Produktbuchungsgruppe in Artikelbuchblatt übernehmen
    // beterna CLI 03.04.2019 - Code-Isolierung: FN-Code aus COD5895 ausgelagert
    // beterna SKe 24.04.2019 - CopyItemJnlLineFromSalesHeader_FN().
    // beterna KWE 05.08.2019 - Fkt. "InitFields_FN", "GetVariant_FN", "GetEANValues_FN", "GetSalesBonus_FN",
    //                          "GetEAN_FN", "ReservationIsDisabled_FN", "ShowNewDimensions_FN", "CalcGrossSalesPrices_FN",
    //                          "CreateNewDim_FN" aus TAB83 ausgelagert
    //                        - "CopyFromPurchLineToItemJrnlLine_FN", "CopyItemJnlLineFromPurchHeader_FN": FN-Code aus TAB83 ausgelagert


    trigger OnRun()
    begin
    end;

    procedure FillFNFieldsInItemJrnlLineFromSalesLine(var ItemJournalLine_PT: Record "Item Journal Line"; SalesLine_PT: Record "Sales Line")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Item_LT: Record Item;
    begin
        // beterna CLI 12.10.2018
        // FN-Felder füllen in CopyFromSalesLine().
        ItemJournalLine_PT."BET FN VAT Prod Posting Group" := SalesLine_PT."VAT Prod. Posting Group";
        ItemJournalLine_PT."BET FN Warehouse Source Code" := SalesLine_PT."Sell-to Customer No.";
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
        ItemJournalLine_PT."BET FN Vendor Item No" := Item_LT."Vendor Item No.";
        ItemJournalLine_PT."BET FN Agent No" := SalesLine_PT."BET FN Agent No";
        ItemJournalLine_PT."BET FN Order Type Fix" := SalesLine_PT."BET FN Order Type Fix";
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
    end;

    procedure FillFNFieldsInItemJrnlLineFromPurchLine(var ItemJournalLine_PT: Record "Item Journal Line"; PurchLine_PT: Record "Purchase Line")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
    begin
        // beterna CLI 12.10.2018
        // FN-Felder füllen in CopyFromPurchLine().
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
            ItemJournalLine_PT."BET FN Warehouse Source Code" := PurchLine_PT."Buy-from Vendor No.";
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
        ItemJournalLine_PT."BET FN Vendor Item No" := PurchLine_PT."Vendor Item No.";
        ItemJournalLine_PT."BET FN Vendor No" := PurchLine_PT."Buy-from Vendor No.";
        ItemJournalLine_PT."BET FN Source Document No" := PurchLine_PT."Document No.";
        ItemJournalLine_PT."BET FN Order Type Fix" := PurchLine_PT."BET FN Order Type Fix";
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
        // BEDAV CZ 12.02.16
        ItemJournalLine_PT."BET FN Is Innercompany Posting" := PurchLine_PT."BET FN Is Innercompany Posting"; //Fashion BEDAV TJ 08.02.17
    end;

    procedure CopyFromOrigValueEntryToItemJnlLine_FN(var ItemJnlLine_PT: Record "Item Journal Line"; ValueEntry_PT: Record "Value Entry")
    begin
        // beterna CLI 03.04.2019
        // FN-Felder füllen
        ItemJnlLine_PT."BET FN Colour" := ValueEntry_PT."BET FN Colour";
        ItemJnlLine_PT."BET FN Size Run" := ValueEntry_PT."BET FN Size Run";
        ItemJnlLine_PT."BET FN Size" := ValueEntry_PT."BET FN Size";
        ItemJnlLine_PT."BET FN Season" := ValueEntry_PT."BET FN Season";
        ItemJnlLine_PT."BET FN Order Season" := ValueEntry_PT."BET FN Order Season";
        ItemJnlLine_PT."BET FN Brand" := ValueEntry_PT."BET FN Brand";
        ItemJnlLine_PT."BET FN Division" := ValueEntry_PT."BET FN Division";
        ItemJnlLine_PT."BET FN Main Waregroup" := ValueEntry_PT."BET FN Main Waregroup";
        ItemJnlLine_PT."BET FN Vendor No" := ValueEntry_PT."BET FN Vendor No";
        ItemJnlLine_PT."BET FN Vendor Item No" := ValueEntry_PT."BET FN Vendor Item No";
        ItemJnlLine_PT."BET FN Statistic Colour Code" := ValueEntry_PT."BET FN Statistic Colour Code";
        ItemJnlLine_PT."BET FN Campaign No" := ValueEntry_PT."BET FN Campaign No";
        ItemJnlLine_PT."BET FN EAN Code" := ValueEntry_PT."BET FN EAN Code";
        ItemJnlLine_PT."BET FN Gross Sales Price LCY" := ValueEntry_PT."BET FN Gross Sales Price LCY";
        ItemJnlLine_PT."BET FN Label Price LCY" := ValueEntry_PT."BET FN Label Price LCY";
        ItemJnlLine_PT."BET FN Identification Nos Type" := ValueEntry_PT."BET FN Identification Nos Type";
        ItemJnlLine_PT."BET FN Order Type Fix" := ValueEntry_PT."BET FN Order Type Fix";
        ItemJnlLine_PT."BET FN Order Type Variable" := ValueEntry_PT."BET FN Order Type Variable";
        ItemJnlLine_PT."BET FN Purchase Type" := ValueEntry_PT."BET FN Purchase Type";
        ItemJnlLine_PT."BET FN Sales Zone" := ValueEntry_PT."BET FN Sales Zone";
        ItemJnlLine_PT."Item Category Code" := ValueEntry_PT."BET FN Item Category Code";
        ItemJnlLine_PT."Salespers./Purch. Code" := ValueEntry_PT."Salespers./Purch. Code";
        ItemJnlLine_PT."BET FN FDim1" := ValueEntry_PT."BET FN FDim1";
        ItemJnlLine_PT."BET FN FDim2" := ValueEntry_PT."BET FN FDim2";
        ItemJnlLine_PT."BET FN FDim3" := ValueEntry_PT."BET FN FDim3";
        ItemJnlLine_PT."BET FN FDim4" := ValueEntry_PT."BET FN FDim4";
        ItemJnlLine_PT."BET FN FDim5" := ValueEntry_PT."BET FN FDim5";
        ItemJnlLine_PT."BET FN FDim6" := ValueEntry_PT."BET FN FDim6";
        ItemJnlLine_PT."BET FN FDim7" := ValueEntry_PT."BET FN FDim7";
        ItemJnlLine_PT."BET FN FDim8" := ValueEntry_PT."BET FN FDim8";
        ItemJnlLine_PT."BET FN FDim9" := ValueEntry_PT."BET FN FDim9";
        ItemJnlLine_PT."BET FN FDim10" := ValueEntry_PT."BET FN FDim10";
        ItemJnlLine_PT."BET FN EAN Code" := ValueEntry_PT."BET FN EAN Code";
        ItemJnlLine_PT."BET FN Shipment Posted" := ValueEntry_PT."BET FN Shipment Posted";

    end;

    procedure FillFNFieldsInItemJnlLineFromSalesHeader(var ItemJournalLine_PT: Record "Item Journal Line"; SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen in CopyFromSalesLine().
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
        ItemJournalLine_PT."BET FN Vendor Item No" := '';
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
                    Variant_LT.Get(Variant_LT."Item No.", JournalLine_PT."Variant Code");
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
                    //IF (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::Purchase) OR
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
        ItemJournalLine_PT.Validate(ItemJournalLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", ItemJournalLine_PT."Location Code", ItemJournalLine_PT."Posting Date"));

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer then
            ItemJournalLine_PT.Validate(ItemJournalLine_PT."BET FN New Gross Sales Pr LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", ItemJournalLine_PT."New Location Code", ItemJournalLine_PT."Posting Date"));

    end;

    procedure CreateNewDim_FN(var ItemJournalLine_PT: Record "Item Journal Line"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20])
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        ItemJournalLine_PT."New Shortcut Dimension 1 Code" := '';
        ItemJournalLine_PT."New Shortcut Dimension 2 Code" := '';
        ItemJournalLine_PT."New Dimension Set ID" := 0;

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer then begin
            TableID[1] := Type1;
            No[1] := No1;
            TableID[2] := Type2;
            No[2] := No2;
            TableID[3] := Type3;
            No[3] := No3;
            // Für DIM vom Lagerort
            TableID[4] := Type4;
            No[4] := No4;

            ItemJournalLine_PT."New Dimension Set ID" :=
              DimensionManagement_LC.GetDefaultDimID(
                TableID, No, ItemJournalLine_PT."Source Code",
                ItemJournalLine_PT."New Shortcut Dimension 1 Code", ItemJournalLine_PT."New Shortcut Dimension 2 Code", 0, 0);
        end;

    end;

    procedure ValidateVariantCode(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna CLI 30.10.19
        ItemJnlLine_PT.Validate("Variant Code");
    end;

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
        ItemJournalLine."BET FN Vendor Item No" := Item."Vendor Item No.";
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

    procedure FillFNFieldsInItemJnlLineFromItemVariant(var ItemJournalLine_PT: Record "Item Journal Line"; var xItemJournalLine_PT: Record "Item Journal Line");
    var
        ItemVariant_LT: Record "Item Variant";
        ColourAssi_LT: Record "BET FN Colours Assigned";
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
            GetEAN_FN(ItemJournalLine_PT);
        end;
    end;

    procedure CreateFNDimForItemNo(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if ItemJnlLine_PT."Item No." = '' then begin
            CreateNewDim_FN(
              ItemJnlLine_PT,
              Database::Item, ItemJnlLine_PT."Item No.",
              Database::"Salesperson/Purchaser", ItemJnlLine_PT."Salespers./Purch. Code",
              Database::"Work Center", ItemJnlLine_PT."Work Center No.",
              Database::Location, ItemJnlLine_PT."New Location Code");
            exit;
        end;

        if ((not (ItemJnlLine_PT."Order Type" in [ItemJnlLine_PT."Order Type"::Production, ItemJnlLine_PT."Order Type"::Assembly])) or (ItemJnlLine_PT."Order No." = '')) and not ItemJnlLine_PT."Phys. Inventory"
            then
            CreateNewDim_FN(
              ItemJnlLine_PT,
              Database::Item, ItemJnlLine_PT."Item No.",
              Database::"Salesperson/Purchaser", ItemJnlLine_PT."Salespers./Purch. Code",
              Database::"Work Center", ItemJnlLine_PT."Work Center No.",
              Database::Location, ItemJnlLine_PT."New Location Code");

    end;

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

    procedure CalcGrossSalesPricesForPostingDate(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if xItemJnlLine_PT."Posting Date" <> ItemJnlLine_PT."Posting Date" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    procedure CalcGrossSalesPricesForLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if xItemJnlLine_PT."Location Code" <> ItemJnlLine_PT."Location Code" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    procedure CalcGrossSalesPricesForNewLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if xItemJnlLine_PT."New Location Code" <> ItemJnlLine_PT."New Location Code" then
            CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    procedure ClearDiscountAmountGross(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        if (ItemJnlLine_PT."BET FN Real Gs Sales Pr LCY" <> 0) and (ItemJnlLine_PT."Entry Type" = ItemJnlLine_PT."Entry Type"::Sale) then
            ItemJnlLine_PT.Validate(ItemJnlLine_PT."BET FN Real Gs Sales Pr LCY")
        else
            ItemJnlLine_PT."BET FN Discount Amount Gs LCY" := 0;
    end;

    procedure CreateDimensionsForLocation(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        ItemJournalLine_PT.CreateDim(
            Database::Item, ItemJournalLine_PT."Item No.",
            Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
            Database::"Work Center", ItemJournalLine_PT."Work Center No.");

        CreateNewDim_FN(
          ItemJournalLine_PT,
          Database::Item, ItemJournalLine_PT."Item No.",
          Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
          Database::"Work Center", ItemJournalLine_PT."Work Center No.",
          Database::Location, ItemJournalLine_PT."New Location Code");

    end;

    procedure CreateDimensionsForSalespersPurchCode(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        CreateNewDim_FN(
              ItemJournalLine_PT,
              Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
              Database::Item, ItemJournalLine_PT."Item No.",
              Database::"Work Center", ItemJournalLine_PT."Work Center No.",
              Database::Location, ItemJournalLine_PT."New Location Code");
    end;

    procedure CreateDimensionsForNewLocation(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        // DIM vom Lagerort
        ItemJournalLine_PT.CreateDim(
            Database::Item, ItemJournalLine_PT."Item No.",
            Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
            Database::"Work Center", ItemJournalLine_PT."Work Center No.");

        CreateNewDim_FN(
          ItemJournalLine_PT,
          Database::Item, ItemJournalLine_PT."Item No.",
          Database::"Salesperson/Purchaser", ItemJournalLine_PT."Salespers./Purch. Code",
          Database::"Work Center", ItemJournalLine_PT."Work Center No.",
          Database::Location, ItemJournalLine_PT."New Location Code");

    end;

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
                    //STATT: IF "Entry Type" IN ["Entry Type"::Purchase, "Entry Type"::"Positive Adjmt."]  then begin
                    // ... BEDAV SF 03.02.17
                    ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);
        end;
    end;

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

    procedure CreateDimensionsForNo(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        if ItemJournalLine_PT."No." = '' then begin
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

    end;

    /// <summary>
    /// Replacement of table 83 "Item Journal Line" GetUnitAmount()
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="CalledByFieldNo"></param>
    /// <param name="IsHandled"></param>
    procedure GetUnitAmount_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        GLSetup: Record "General Ledger Setup";
        Item: Record Item;
        KeyDataCalcMgt_LC: Codeunit "BET FN Key Data Calculate Mgt";
        UOMMgt: Codeunit "Unit of Measure Management";
        UnitCostValue: Decimal;
        UnitCost: Decimal;
        PriceType: Enum "Price Type";
    begin
        // beterna SKe 07.07.2021
        IsHandled := true;
        Item.Get(ItemJournalLine."Item No.");

        // BE-Fashion ...
        // statt: RetrieveCosts();
        RetrieveCosts(ItemJournalLine, UnitCost, Item);
        // ... BE-Fashion
        if (ItemJournalLine."Value Entry Type" <> ItemJournalLine."Value Entry Type"::"Direct Cost") or
           (ItemJournalLine."Item Charge No." <> '')
        then
            exit;

        UnitCostValue := UnitCost;
        if (CalledByFieldNo = ItemJournalLine.FieldNo(ItemJournalLine.Quantity)) and
           (Item."No." <> '') and (Item."Costing Method" <> Item."Costing Method"::Standard)
        then
            UnitCostValue := ItemJournalLine."Unit Cost" / UOMMgt.GetQtyPerUnitOfMeasure(Item, ItemJournalLine."Unit of Measure Code");

        case ItemJournalLine."Entry Type" of
            ItemJournalLine."Entry Type"::Purchase:
                begin
                    ItemJournalLine.ApplyPrice(PriceType::Purchase, CalledByFieldNo);
                    ItemJournalLine.ApplyPrice(PriceType::Sale, CalledByFieldNo);
                end;
            ItemJournalLine."Entry Type"::Sale:
                ItemJournalLine.ApplyPrice(PriceType::Sale, CalledByFieldNo);
            ItemJournalLine."Entry Type"::"Positive Adjmt.":
                begin
                    // BE-Fashion ...
                    KeyDataCalcMgt_LC.GetAverageUnitCostForItemJnlLine(ItemJournalLine, CalledByFieldNo, UnitCost);
                    UnitCostValue := UnitCost;
                    // ... BE-Fashion

                    ItemJournalLine."Unit Amount" :=
                      Round(
                      ((UnitCostValue - ItemJournalLine."Overhead Rate") * ItemJournalLine."Qty. per Unit of Measure") / (1 + ItemJournalLine."Indirect Cost %" / 100),
                        GLSetup."Unit-Amount Rounding Precision");

                    // BE-Fashion ...
                    ItemJournalLine.ApplyPrice(PriceType::Sale, CalledByFieldNo);
                    // ... BE-Fashion
                end;
            ItemJournalLine."Entry Type"::"Negative Adjmt.":
                begin
                    ItemJournalLine."Unit Amount" := UnitCostValue * ItemJournalLine."Qty. per Unit of Measure";
                    // BE-Fashion ...
                    ItemJournalLine.ApplyPrice(PriceType::Sale, CalledByFieldNo);
                    // ... BE-Fashion
                end;
            ItemJournalLine."Entry Type"::Transfer:
                begin
                    ItemJournalLine."Unit Amount" := 0;
                    // BE-Fashion ...
                    ItemJournalLine.ApplyPrice(PriceType::Sale, CalledByFieldNo);
                    // ... BE-Fashion
                end;
        end;
    end;

    /// <summary>
    /// Clone of table 83 "Item Journal Line" RetrieveCosts()
    /// </summary>
    local procedure RetrieveCosts(var ItemJournalLine: Record "Item Journal Line"; var UnitCost: Decimal; Item: Record Item)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        InventorySetup: Record "Inventory Setup";
        SKU: Record "Stockkeeping Unit";
        IsHandled: Boolean;
    begin
        // IsHandled := false;
        // OnBeforeRetrieveCosts(Rec, UnitCost, IsHandled);
        // if IsHandled then
        //     exit;

        if (ItemJournalLine."Value Entry Type" <> ItemJournalLine."Value Entry Type"::"Direct Cost") or
           (ItemJournalLine."Item Charge No." <> '')
        then
            exit;

        //statt: ItemJournalLine.ReadGLSetup;
        GeneralLedgerSetup.Get();

        //statt: ItemJournalLine.GetItem;
        // Item kommt über param

        //statt: UnitCost := ItemJournalLine.FindUnitCost();
        InventorySetup.Get();
        if InventorySetup."Average Cost Calc. Type" = InventorySetup."Average Cost Calc. Type"::Item then
            UnitCost := Item."Unit Cost"
        else
            if SKU.Get(ItemJournalLine."Location Code", ItemJournalLine."Item No.", ItemJournalLine."Variant Code") then
                UnitCost := SKU."Unit Cost"
            else
                UnitCost := Item."Unit Cost";

        // OnRetrieveCostsOnAfterSetUnitCost(Rec, UnitCost, Item);

        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Transfer then
            UnitCost := 0
        else
            if Item."Costing Method" <> Item."Costing Method"::Standard then
                UnitCost := Round(UnitCost, GeneralLedgerSetup."Unit-Amount Rounding Precision");
    end;



}

