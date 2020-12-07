/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079443 "BET FN Item Jnl Post Ln Funcs"
{
    // beterna SKe 30.04.2019 - erstellt.
    // beterna KWE 19.07.2019 - Fkt. "SetCommit_FN" angelegt
    // beterna KWE 26.07.2019 - CheckBeforePostItemJnlLine_FN, FillFNFieldsInInsertValueEntry --> LocationFunctions_LC eingebaut


    trigger OnRun()
    begin
    end;

    var
        SalesBonus_LT: Record "BET FN Sales Bonus";

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertCapValueEntry(var ValueEntry_PT: Record "Value Entry"; ItemJnlLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 30.04.2019
        // FN-Felder füllen in InsertCapValueEntry().
        ValueEntry_PT."Location Code" := ItemJnlLine_PT."Location Code";
        if ItemJnlLine_PT."Entry Type" = ItemJnlLine_PT."Entry Type"::Sale then begin
            ValueEntry_PT."BET FN Sale Time" := ItemJnlLine_PT."BET FN Sale Time";
            ValueEntry_PT."BET FN Cash Register No" := ItemJnlLine_PT."BET FN Cash Register No";
        end;
        if (ItemJnlLine_PT."Entry Type" = ItemJnlLine_PT."Entry Type"::Transfer) then
            if (ValueEntry_PT."Location Code" <> ItemJnlLine_PT."New Location Code") then
                ValueEntry_PT."BET FN Equation Location Code" := ItemJnlLine_PT."New Location Code"
            else
                ValueEntry_PT."BET FN Equation Location Code" := ItemJnlLine_PT."Location Code";

    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInApplyItemLedgEntry(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; var OldItemLedgerEntry_PT: Record "Item Ledger Entry")
    begin
        // beterna SKe 02.05.2019
        // FN-Felder füllen in FillFNFieldsOnApplyItemLedgEntry().
        if not ItemLedgerEntry_PT.Positive then begin
            ItemLedgerEntry_PT."BET FN Source Purchaser Code" := OldItemLedgerEntry_PT."BET FN Source Purchaser Code";
            ItemLedgerEntry_PT."BET FN Source Purchase Date" := OldItemLedgerEntry_PT."BET FN Source Purchase Date";
            ItemLedgerEntry_PT."BET FN Vendor Item No" := OldItemLedgerEntry_PT."BET FN Vendor Item No";
            ItemLedgerEntry_PT."BET FN Season" := OldItemLedgerEntry_PT."BET FN Season";
            ItemLedgerEntry_PT."BET FN Campaign Code" := OldItemLedgerEntry_PT."BET FN Campaign Code";
        end else
            if (ItemLedgerEntry_PT."BET FN Identification Nos Type" <> ItemLedgerEntry_PT."BET FN Identification Nos Type"::"Single Ident") and
              (ItemLedgerEntry_PT."BET FN Identification Nos Type" <> ItemLedgerEntry_PT."BET FN Identification Nos Type"::"Group Ident")
            then begin
                OldItemLedgerEntry_PT."BET FN Source Purchaser Code" := ItemLedgerEntry_PT."BET FN Source Purchaser Code";
                OldItemLedgerEntry_PT."BET FN Source Purchase Date" := ItemLedgerEntry_PT."BET FN Source Purchase Date";
                OldItemLedgerEntry_PT."BET FN Vendor Item No" := ItemLedgerEntry_PT."BET FN Vendor Item No";
                OldItemLedgerEntry_PT."BET FN Season" := ItemLedgerEntry_PT."BET FN Season";
                OldItemLedgerEntry_PT."BET FN Campaign Code" := ItemLedgerEntry_PT."BET FN Campaign Code";
            end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfNegativInventoryallowed(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; ItemJournalLine_PT: Record "Item Journal Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
        ItemTrackingCode_LT: Record "Item Tracking Code";
        ItemTrackingSerialNoCannotBeAppliedErr: Label 'Item Tracking Serial No. %1 Lot No. %2 for Item No. %3 Variant %4 cannot be fully applied.', Comment = '%1 %2 %3 %4';
    begin
        // beterna SKe 02.05.2019
        // Negative Bestandsprüfung für Artikel mit Item Tracking Code
        if ItemLedgerEntry_PT.Open then
            if not ((ItemJournalLine_PT."Document Type" in [ItemJournalLine_PT."Document Type"::"Purchase Return Shipment", ItemJournalLine_PT."Document Type"::"Purchase Receipt"]) and
                    (ItemJournalLine_PT."Job No." <> ''))
            then begin
                FashionSetup_LT.Get();
                Item_LT.Get(ItemLedgerEntry_PT."Item No.");
                if Item_LT."Item Tracking Code" <> '' then
                    ItemTrackingCode_LT.Get(Item_LT."Item Tracking Code")
                else
                    ItemTrackingCode_LT.Init();
                if (ItemLedgerEntry_PT.Quantity < 0) and
                   (not FashionSetup_LT."Negativ Inventory allowed") and
                   (ItemTrackingCode_LT."SN Specific Tracking" or ItemTrackingCode_LT."Lot Specific Tracking")
                then
                    Error(ItemTrackingSerialNoCannotBeAppliedErr, ItemJournalLine_PT."Serial No.", ItemJournalLine_PT."Lot No.", ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code");
            end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertPhysInventoryEntry(var PhysInvtLedgEntry_PT: Record "Phys. Inventory Ledger Entry"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 03.05.2019
        // FN-Felder füllen in InsertPhysInventoryEntry().
        // EDI / KONSI
        PhysInvtLedgEntry_PT."BET FN Retail Consignment Type" := ItemJournalLine_PT."BET FN Retail Consignment Type";
        // KONSI BEDAV CZ 12.02.16
        // BEDAV CZ 11.03.16 ...
        if ItemJournalLine_PT."BET FN Physical Invt Doc No" <> '' then
            PhysInvtLedgEntry_PT."Document No." := ItemJournalLine_PT."BET FN Physical Invt Doc No";
        // ... BEDAV CZ 11.03.16
        // FN Datenmodell
        PhysInvtLedgEntry_PT."BET FN Colour" := ItemJournalLine_PT."BET FN Colour";
        PhysInvtLedgEntry_PT."BET FN Size Run" := ItemJournalLine_PT."BET FN Size Run";
        PhysInvtLedgEntry_PT."BET FN Size" := ItemJournalLine_PT."BET FN Size";
        PhysInvtLedgEntry_PT."BET FN Season" := ItemJournalLine_PT."BET FN Season";
        PhysInvtLedgEntry_PT."BET FN Brand" := ItemJournalLine_PT."BET FN Brand";
        PhysInvtLedgEntry_PT."BET FN Division" := ItemJournalLine_PT."BET FN Division";
        PhysInvtLedgEntry_PT."BET FN Main Waregroup" := ItemJournalLine_PT."BET FN Main Waregroup";
        PhysInvtLedgEntry_PT."BET FN Vendor No" := ItemJournalLine_PT."BET FN Vendor No";
        PhysInvtLedgEntry_PT."BET FN Vendor Item No" := ItemJournalLine_PT."BET FN Vendor Item No";
        PhysInvtLedgEntry_PT."BET FN Statistic Colour Code" := ItemJournalLine_PT."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        PhysInvtLedgEntry_PT."BET FN EAN Code" := ItemJournalLine_PT."BET FN EAN Code";
        PhysInvtLedgEntry_PT."Inventory Posting Group" := ItemJournalLine_PT."Inventory Posting Group";
        PhysInvtLedgEntry_PT."BET FN Gross Sales Price LCY" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
        PhysInvtLedgEntry_PT."BET FN Identification Nos Type" := ItemJournalLine_PT."BET FN Identification Nos Type";
        PhysInvtLedgEntry_PT."BET FN Item Category Code" := ItemJournalLine_PT."Item Category Code";
        //PhysInvtLedgEntry_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        PhysInvtLedgEntry_PT."Salespers./Purch. Code" := ItemJournalLine_PT."Salespers./Purch. Code";
        // FN Dimensionen
        PhysInvtLedgEntry_PT."BET FN FDim1" := ItemJournalLine_PT."BET FN FDim1";
        PhysInvtLedgEntry_PT."BET FN FDim2" := ItemJournalLine_PT."BET FN FDim2";
        PhysInvtLedgEntry_PT."BET FN FDim3" := ItemJournalLine_PT."BET FN FDim3";
        PhysInvtLedgEntry_PT."BET FN FDim4" := ItemJournalLine_PT."BET FN FDim4";
        PhysInvtLedgEntry_PT."BET FN FDim5" := ItemJournalLine_PT."BET FN FDim5";
        PhysInvtLedgEntry_PT."BET FN FDim6" := ItemJournalLine_PT."BET FN FDim6";
        PhysInvtLedgEntry_PT."BET FN FDim7" := ItemJournalLine_PT."BET FN FDim7";
        PhysInvtLedgEntry_PT."BET FN FDim8" := ItemJournalLine_PT."BET FN FDim8";
        PhysInvtLedgEntry_PT."BET FN FDim9" := ItemJournalLine_PT."BET FN FDim9";
        PhysInvtLedgEntry_PT."BET FN FDim10" := ItemJournalLine_PT."BET FN FDim10";

        PhysInvtLedgEntry_PT."BET FN Journal Template Name" := ItemJournalLine_PT."Journal Template Name";
        PhysInvtLedgEntry_PT."BET FN Journal Line No" := ItemJournalLine_PT."Line No.";
        PhysInvtLedgEntry_PT."BET FN Workdate" := WorkDate();
        PhysInvtLedgEntry_PT."BET FN Worktime" := Time();
        PhysInvtLedgEntry_PT."User ID" := UserId();

    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertApplEntry(var ItemApplnEntry_PT: Record "Item Application Entry"; ItemLedgEntry_PT: Record "Item Ledger Entry"; OldItemLedgEntry_PT: Record "Item Ledger Entry")
    begin
        // beterna SKe 03.05.2019
        // FN-Felder füllen in InsertApplEntry().
        // BruttoLagerwert bei Umlagerung
        if (ItemLedgEntry_PT."Entry Type" = ItemLedgEntry_PT."Entry Type"::Transfer) and
          (ItemApplnEntry_PT.Quantity > 0) then
            ItemApplnEntry_PT."BET FN Fashion Old Entry No" := OldItemLedgEntry_PT."Entry No.";
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInitValueEntry(var ValueEntry_PT: Record "Value Entry"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 03.05.2019
        // FN-Felder füllen in InitValueEntry().
        ValueEntry_PT."BET FN Contact No" := ValueEntry_PT."BET FN Contact No";  // beterna USC 10.11.17 #1012
    end;

    [Scope('OnPrem')]
    procedure CheckItemTrackingInfo_FN(var ItemJnlLine_PT: Record "Item Journal Line"; var TrackingSpecification_PT: Record "Tracking Specification"; SNInfoRequired_P: Boolean; LotInfoRequired_P: Boolean)
    begin
        // beterna SKe 03.05.2019
        // zusätzliche FN-Prüfungen in CheckItemTrackingInfo().
        if SNInfoRequired_P then begin
            CheckInsertSNLotInfo_FN(ItemJnlLine_PT."Item No.", ItemJnlLine_PT."Variant Code", TrackingSpecification_PT."Serial No.", '', ItemJnlLine_PT.Description);
            if TrackingSpecification_PT."New Serial No." <> '' then
                CheckInsertSNLotInfo_FN(ItemJnlLine_PT."Item No.", ItemJnlLine_PT."Variant Code", TrackingSpecification_PT."New Serial No.", '', ItemJnlLine_PT.Description);
        end;
        if LotInfoRequired_P then begin
            CheckInsertSNLotInfo_FN(ItemJnlLine_PT."Item No.", ItemJnlLine_PT."Variant Code", '', TrackingSpecification_PT."Lot No.", ItemJnlLine_PT.Description);
            if TrackingSpecification_PT."New Lot No." <> '' then
                CheckInsertSNLotInfo_FN(ItemJnlLine_PT."Item No.", ItemJnlLine_PT."Variant Code", '', TrackingSpecification_PT."New Lot No.", ItemJnlLine_PT.Description);
        end
    end;

    local procedure CheckInsertSNLotInfo_FN(ItemNo_P: Code[20]; VariantCode_P: Code[10]; SerialNo_P: Code[20]; LotNo_P: Code[20]; Description_P: Text[50])
    var
        SerialNoInformation_LT: Record "Serial No. Information";
        LotNoInformation_LT: Record "Lot No. Information";
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 03.05.2019
        // ausgelagert aus COD22.
        // Seriennr.-Information anlegen
        FashionSetup_LT.Get();
        if (SerialNo_P <> '') and FashionSetup_LT."Save Serial-No.-Info-Record" then
            if not SerialNoInformation_LT.Get(ItemNo_P, VariantCode_P, SerialNo_P) then begin
                SerialNoInformation_LT.Init();
                SerialNoInformation_LT."Item No." := ItemNo_P;
                SerialNoInformation_LT."Variant Code" := VariantCode_P;
                SerialNoInformation_LT."Serial No." := SerialNo_P;
                SerialNoInformation_LT.Description := Description_P;
                SerialNoInformation_LT.Insert();
            end;

        if (LotNo_P <> '') and FashionSetup_LT."Save Lot-No.-Info-Record" then
            if not LotNoInformation_LT.Get(ItemNo_P, VariantCode_P, LotNo_P) then begin
                LotNoInformation_LT.Init();
                LotNoInformation_LT."Item No." := ItemNo_P;
                LotNoInformation_LT."Variant Code" := VariantCode_P;
                LotNoInformation_LT."Lot No." := LotNo_P;  //beterna TSC 13.09.2017
                                                           //beterna TSC 13.09.2017 LotNoInformation_LT."Lot No." := SerialNo_P;
                LotNoInformation_LT.Description := Description_P;
                LotNoInformation_LT.Insert();
            end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertValueEntry(var ValueEntry_PT: Record "Value Entry"; ItemJournalLine_PT: Record "Item Journal Line"; var ItemLedgerEntry_PT: Record "Item Ledger Entry")
    begin
        // beterna SKe 03.05.2019
        // FN-Felder füllen in FillFNFieldsOnInsertValueEntry().
        ValueEntry_PT."BET FN Colour" := ItemLedgerEntry_PT."BET FN Colour";
        ValueEntry_PT."BET FN Size Run" := ItemLedgerEntry_PT."BET FN Size Run";
        ValueEntry_PT."BET FN Size" := ItemLedgerEntry_PT."BET FN Size";
        ValueEntry_PT."BET FN Season" := ItemLedgerEntry_PT."BET FN Season";
        ValueEntry_PT."BET FN Order Season" := ItemJournalLine_PT."BET FN Order Season";
        ValueEntry_PT."BET FN Brand" := ItemLedgerEntry_PT."BET FN Brand";
        ValueEntry_PT."BET FN Division" := ItemLedgerEntry_PT."BET FN Division";
        ValueEntry_PT."BET FN Main Waregroup" := ItemLedgerEntry_PT."BET FN Main Waregroup";
        ValueEntry_PT."BET FN Agent No" := ItemLedgerEntry_PT."BET FN Agent No";

        ValueEntry_PT."BET FN Season Type" := ItemLedgerEntry_PT."BET FN Season Type";
        ValueEntry_PT."BET FN Vendor No" := ItemLedgerEntry_PT."BET FN Vendor No";
        ValueEntry_PT."BET FN Statistic Colour Code" := ItemLedgerEntry_PT."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        ValueEntry_PT."BET FN Vendor Item No" := ItemLedgerEntry_PT."BET FN Vendor Item No";

        ValueEntry_PT."BET FN Campaign No" := ItemLedgerEntry_PT."BET FN Campaign Code";
        ValueEntry_PT."BET FN EAN Code" := ItemLedgerEntry_PT."BET FN EAN Code";
        ValueEntry_PT."Inventory Posting Group" := ItemLedgerEntry_PT."BET FN Inventory Posting Group";
        ValueEntry_PT."Gen. Prod. Posting Group" := ItemLedgerEntry_PT."BET FN General Prod Post Gr";

        ValueEntry_PT."BET FN Gross Sales Price LCY" := ItemLedgerEntry_PT."BET FN Gross Sales Price LCY";
        ValueEntry_PT."BET FN Label Price LCY" := ItemLedgerEntry_PT."BET FN Label Price LCY";

        ValueEntry_PT."BET FN Identification Nos Type" := ItemLedgerEntry_PT."BET FN Identification Nos Type";
        ValueEntry_PT."BET FN Order Type Fix" := ItemLedgerEntry_PT."BET FN Order Type Fix";
        ValueEntry_PT."BET FN Order Type Variable" := ItemLedgerEntry_PT."BET FN Order Type Variable";

        ValueEntry_PT."BET FN Purchase Type" := ItemLedgerEntry_PT."BET FN Purchase Type";
        ValueEntry_PT."BET FN Sales Zone" := ItemLedgerEntry_PT."BET FN Sales Zone";

        ValueEntry_PT."BET FN Item Category Code" := ItemLedgerEntry_PT."Item Category Code";
        //ValueEntry_PT."Product Group Code" := ItemLedgerEntry_PT."Product Group Code";  // beterna CLI 09.12.2018
        ValueEntry_PT."Salespers./Purch. Code" := ItemLedgerEntry_PT."BET FN Salesperson Purchr Code";
        // FN Dimensionen
        ValueEntry_PT."BET FN FDim1" := ItemLedgerEntry_PT."BET FN FDim1";
        ValueEntry_PT."BET FN FDim2" := ItemLedgerEntry_PT."BET FN FDim2";
        ValueEntry_PT."BET FN FDim3" := ItemLedgerEntry_PT."BET FN FDim3";
        ValueEntry_PT."BET FN FDim4" := ItemLedgerEntry_PT."BET FN FDim4";
        ValueEntry_PT."BET FN FDim5" := ItemLedgerEntry_PT."BET FN FDim5";
        ValueEntry_PT."BET FN FDim6" := ItemLedgerEntry_PT."BET FN FDim6";
        ValueEntry_PT."BET FN FDim7" := ItemLedgerEntry_PT."BET FN FDim7";
        ValueEntry_PT."BET FN FDim8" := ItemLedgerEntry_PT."BET FN FDim8";
        ValueEntry_PT."BET FN FDim9" := ItemLedgerEntry_PT."BET FN FDim9";
        ValueEntry_PT."BET FN FDim10" := ItemLedgerEntry_PT."BET FN FDim10";
        // EDI / KONSI
        ValueEntry_PT."BET FN Retail Consignment Type" := ItemJournalLine_PT."BET FN Retail Consignment Type";
        // KONSI BEDAV CZ 12.02.16
        // KONSI BEDAV CZ 26.05.16 ...
        if ValueEntry_PT."BET FN Retail Consignment Type" in [ValueEntry_PT."BET FN Retail Consignment Type"::"Consignment (Inventory)", ValueEntry_PT."BET FN Retail Consignment Type"::"Consignment (No Inventory)"] then begin
            ValueEntry_PT."BET FN VAT Bus Posting Gr Pr" := ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr";
            ValueEntry_PT."BET FN VAT Prod Posting Group" := ItemJournalLine_PT."BET FN VAT Prod Posting Group";
        end;
        // ... KONSI BEDAV CZ 26.05.16
        if ItemJournalLine_PT."BET FN Real Gs Sales Pr LCY" <> 0 then
            ValueEntry_PT."BET FN Real Gs Sales Pr LCY" := ItemJournalLine_PT."BET FN Real Gs Sales Pr LCY"
        else
            ValueEntry_PT."BET FN Real Gs Sales Pr LCY" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Sale then begin
            //analog ILE
            ValueEntry_PT."BET FN Sale Time" := ItemLedgerEntry_PT."BET FN Sale Time";
            ValueEntry_PT."BET FN Cash Register No" := ItemLedgerEntry_PT."BET FN Cash Register No";
        end;
        //analog ILE
        ValueEntry_PT."BET FN Serial No" := ItemLedgerEntry_PT."Serial No.";
        ValueEntry_PT."BET FN Lot No" := ItemLedgerEntry_PT."Lot No.";
        if (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer) then
            if (ValueEntry_PT."Location Code" <> ItemJournalLine_PT."New Location Code") then
                ValueEntry_PT."BET FN Equation Location Code" := ItemJournalLine_PT."New Location Code"
            else
                ValueEntry_PT."BET FN Equation Location Code" := ItemJournalLine_PT."Location Code";

        ValueEntry_PT."BET FN Valuation Price" := ItemJournalLine_PT."BET FN Valuation Price";
        ValueEntry_PT."BET FN Contact No" := ItemLedgerEntry_PT."BET FN Contact No";
        ValueEntry_PT."BET FN Is Intercompany Sale" := ItemJournalLine_PT."BET FN Is Intercompany Sale";
        ValueEntry_PT."BET FN Is Innercompany Posting" := ItemJournalLine_PT."BET FN Is Innercompany Posting";
        // FN BEDAV 08.02.17
        if ValueEntry_PT."Item Ledger Entry Type" = ValueEntry_PT."Item Ledger Entry Type"::Sale then
            ValueEntry_PT."BET FN Discount Amount Gs LCY" := -ItemJournalLine_PT."BET FN Discount Amount Gs LCY"
        else
            ValueEntry_PT."BET FN Discount Amount Gs LCY" := 0;
        if (ItemJournalLine_PT."Value Entry Type" = ItemJournalLine_PT."Value Entry Type"::Revaluation) or
          (ItemJournalLine_PT."Value Entry Type" = ItemJournalLine_PT."Value Entry Type"::"Indirect Cost")
        then
            ValueEntry_PT."BET FN Gross Sales Price LCY" := 0;

        if ValueEntry_PT."Entry Type" <> ValueEntry_PT."Entry Type"::Rounding then
            if (((ItemJournalLine_PT.Quantity <> 0) and not ValueEntry_PT.Adjustment) or
               (ItemJournalLine_PT."BET FN Shipment Posted" and ValueEntry_PT.Adjustment))
            then
                ValueEntry_PT."BET FN Shipment Posted" := true
            else
                ValueEntry_PT."BET FN Shipment Posted" := ItemJournalLine_PT."BET FN Shipment Posted";

        ValueEntry_PT."BET FN Realized Gs Sales Amt" :=
          ValueEntry_PT."BET FN Real Gs Sales Pr LCY" * ValueEntry_PT."Item Ledger Entry Quantity";

        case ValueEntry_PT."Document Type" of
            ValueEntry_PT."Document Type"::"Sales Invoice", ValueEntry_PT."Document Type"::"Sales Credit Memo", ValueEntry_PT."Document Type"::" ":
                ValueEntry_PT."BET FN Realized Gs Sales Amt" := ValueEntry_PT."BET FN Real Gs Sales Pr LCY" * ValueEntry_PT."Invoiced Quantity";
            ValueEntry_PT."Document Type"::"Sales Return Receipt", ValueEntry_PT."Document Type"::"Sales Shipment":
                ValueEntry_PT."BET FN Realized Gs Sales Amt" := 0;
        end;
        // Netto-Verkaufswert
        if ItemJournalLine_PT."Entry Type" in [ItemJournalLine_PT."Entry Type"::Purchase, ItemJournalLine_PT."Entry Type"::"Positive Adjmt."] then
            ValueEntry_PT."BET FN Real Net Sales Amt LCY" :=
              CalcSalesAmountOfPurchase_FN(ItemJournalLine_PT, ValueEntry_PT."BET FN Realized Gs Sales Amt");

        ValueEntry_PT."BET FN Fashion Quantity" := 0;

        if ValueEntry_PT."Entry Type" = ValueEntry_PT."Entry Type"::"Direct Cost" then begin
            ValueEntry_PT."BET FN Gross Sales Price LCY" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
            ValueEntry_PT."BET FN Gross Sales Amount LCY" := ValueEntry_PT."BET FN Gross Sales Price LCY" *
                                                     ValueEntry_PT."Item Ledger Entry Quantity";
            ValueEntry_PT."BET FN Discount Amount Gs LCY" := -ItemJournalLine_PT."BET FN Discount Amount Gs LCY";
            ValueEntry_PT."BET FN Real Gs Sales Pr LCY" := ItemJournalLine_PT."BET FN Real Gs Sales Pr LCY";
            ValueEntry_PT."BET FN Realized Gs Sales Amt" := ValueEntry_PT."BET FN Real Gs Sales Pr LCY" *
                                                        ValueEntry_PT."Item Ledger Entry Quantity";

            case ValueEntry_PT."Document Type" of
                ValueEntry_PT."Document Type"::"Sales Invoice", ValueEntry_PT."Document Type"::"Sales Credit Memo", ValueEntry_PT."Document Type"::" ":
                    ValueEntry_PT."BET FN Realized Gs Sales Amt" := ValueEntry_PT."BET FN Real Gs Sales Pr LCY" * ValueEntry_PT."Invoiced Quantity";
                ValueEntry_PT."Document Type"::"Sales Return Receipt", ValueEntry_PT."Document Type"::"Sales Shipment":
                    ValueEntry_PT."BET FN Realized Gs Sales Amt" := 0;
            end;
        end;

        ValueEntry_PT."BET FN Cost Amount LCY" := ValueEntry_PT."Cost Amount (Expected)" + ValueEntry_PT."Cost Amount (Actual)";
        ValueEntry_PT."BET FN Physical Inventory" := ItemLedgerEntry_PT."BET FN Physical Inventory";
        // POS
        ValueEntry_PT."BET FN POS Process No" := ItemLedgerEntry_PT."BET FN POS Process No";
        ValueEntry_PT."BET FN Receipt No" := ItemLedgerEntry_PT."BET FN Receipt No";
        ValueEntry_PT."BET FN Receipt Line No" := ItemLedgerEntry_PT."BET FN Receipt Line No";
        // BEDAV FL 20.04.16...
        // Prüfung dass es zu jedem Zugang einen Einstandspreis gibt. ToDo: Prüfen ob andere Stelle besser für Test
        CheckValueEntryWithoutCostAmount(ValueEntry_PT);
        // ..BEDAV FL 20.04.16
        // Verkaufsprämienposten buchen
        InsertStockValueEntry(ValueEntry_PT, ItemJournalLine_PT, ItemLedgerEntry_PT);

    end;

    local procedure InsertStockValueEntry(var ValueEntry_PT: Record "Value Entry"; ItemJournalLine_PT: Record "Item Journal Line"; var ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        SalesBonusEntry_LT: Record "BET FN Sales Bonus Entry";
        NextEntryNo_L: Integer;
    begin
        // beterna SKe 03.05.2019
        // Verkaufsprämienposten buchen
        if (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Sale) and (ItemJournalLine_PT."BET FN Sales Bonus" <> '') and (ItemJournalLine_PT.Quantity <> 0) then begin
            SalesBonusEntry_LT.Reset();
            SalesBonusEntry_LT.LockTable();
            if SalesBonusEntry_LT.FindLast() then
                NextEntryNo_L := SalesBonusEntry_LT."Line No" + 1
            else
                NextEntryNo_L := 1;

            SalesBonusEntry_LT.Init();
            SalesBonusEntry_LT."Line No" := NextEntryNo_L;
            SalesBonusEntry_LT."Item No." := ItemJournalLine_PT."Item No.";
            SalesBonusEntry_LT."Posting Date" := ItemJournalLine_PT."Posting Date";
            SalesBonusEntry_LT."Document No." := ItemJournalLine_PT."Document No.";
            SalesBonusEntry_LT."Location Code" := ItemJournalLine_PT."Location Code";
            SalesBonusEntry_LT."Salespers./Purch. Code" := ItemJournalLine_PT."Salespers./Purch. Code";
            SalesBonusEntry_LT."User ID" := UserId();
            SalesBonusEntry_LT."External Document No." := ItemJournalLine_PT."External Document No.";
            SalesBonusEntry_LT."Serial No." := ValueEntry_PT."BET FN Serial No";
            // beterna DAN 06.04.16 vom Wertposten
            SalesBonusEntry_LT."Lot No." := ValueEntry_PT."BET FN Lot No";
            // beterna DAN 06.04.16 vom Wertposten
            SalesBonusEntry_LT."Bonus Code" := ItemJournalLine_PT."BET FN Sales Bonus";
            SalesBonusEntry_LT.Quantity := ItemJournalLine_PT.Quantity;
            if SalesBonus_LT.Get(SalesBonusEntry_LT."Bonus Code") then begin
                SalesBonusEntry_LT.Description := SalesBonus_LT.Description;
                if SalesBonus_LT.Type = SalesBonus_LT.Type::Amount then
                    // Abs.Amount
                    SalesBonusEntry_LT.Amount := ItemJournalLine_PT.Quantity * SalesBonus_LT.Amount
                else
                    // Percent
                    SalesBonusEntry_LT.Amount := ValueEntry_PT."BET FN Realized Gs Sales Amt" * SalesBonus_LT.Amount / 100
            end;
            SalesBonusEntry_LT."Item Ledger Entry No." := ValueEntry_PT."Item Ledger Entry No.";
            SalesBonusEntry_LT."Value Entry No." := ValueEntry_PT."Entry No.";
            SalesBonusEntry_LT."Realized Gross Sales Amount" := ValueEntry_PT."BET FN Realized Gs Sales Amt";
            SalesBonusEntry_LT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcSalesAmountOfPurchase_FN(ItemJournalLine_PT: Record "Item Journal Line"; GrossAmount_P: Decimal) ExpSalesAmountNet: Decimal
    var
        Item_LT: Record Item;
        VATPostingSetup_LT: Record "VAT Posting Setup";
    begin
        // beterna SKe 03.05.2019
        // Für die Berechnung des Einkaufs-DB wird Netto-Verkaufswert benötigt
        ExpSalesAmountNet := 0;
        if Item_LT.Get(ItemJournalLine_PT."Item No.") then begin
            VATPostingSetup_LT.Get(Item_LT."VAT Bus. Posting Gr. (Price)", Item_LT."VAT Prod. Posting Group");
            if VATPostingSetup_LT."VAT Calculation Type" = VATPostingSetup_LT."VAT Calculation Type"::"Normal VAT" then
                ExpSalesAmountNet := Round(GrossAmount_P / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertCorrValueEntry(var NewValueEntry_PT: Record "Value Entry"; OldValueEntry_PT: Record "Value Entry")
    var
        Sign_L: Integer;
    begin
        // beterna SKe 02.05.2019
        // FN-Felder füllen in InsertCorrValueEntry().
        // BEDAV DAN 10.10.16
        // Ermittlung von Sign, da Wert nicht übergeben wird..
        case true of
            OldValueEntry_PT."Valued Quantity" <> 0:
                Sign_L := NewValueEntry_PT."Valued Quantity" / OldValueEntry_PT."Valued Quantity";
            (OldValueEntry_PT."Cost Amount (Actual)" + OldValueEntry_PT."Cost Amount (Expected)") <> 0:
                Sign_L := (NewValueEntry_PT."Cost Amount (Actual)" + NewValueEntry_PT."Cost Amount (Expected)") / (OldValueEntry_PT."Cost Amount (Actual)" + OldValueEntry_PT."Cost Amount (Expected)")
        end;
        // ..BEDAV DAN 10.10.16

        NewValueEntry_PT."BET FN Cost Amount LCY" := 0;
        NewValueEntry_PT."BET FN Fashion Quantity" := 0;

        if not NewValueEntry_PT."Expected Cost" then begin
            NewValueEntry_PT."BET FN Realized Gs Sales Amt" := Sign_L * OldValueEntry_PT."BET FN Realized Gs Sales Amt";
            NewValueEntry_PT."BET FN Real Net Sales Amt LCY" := Sign_L * OldValueEntry_PT."BET FN Real Net Sales Amt LCY";
            NewValueEntry_PT."BET FN Gross Sales Amount LCY" := Sign_L * OldValueEntry_PT."BET FN Gross Sales Amount LCY";
        end else begin
            NewValueEntry_PT."BET FN Cost Amount LCY" := Sign_L * OldValueEntry_PT."BET FN Cost Amount LCY";
            NewValueEntry_PT."BET FN Fashion Quantity" := Sign_L * OldValueEntry_PT."BET FN Fashion Quantity";
            NewValueEntry_PT."BET FN Realized Gs Sales Amt" := Sign_L * OldValueEntry_PT."BET FN Realized Gs Sales Amt";
            NewValueEntry_PT."BET FN Real Net Sales Amt LCY" := Sign_L * OldValueEntry_PT."BET FN Real Net Sales Amt LCY";
            NewValueEntry_PT."BET FN Gross Sales Amount LCY" := Sign_L * OldValueEntry_PT."BET FN Gross Sales Amount LCY";
        end;
    end;

    /// <summary>
    /// FN-Felder füllen in InitItemLedgEntry().
    /// </summary>
    /// <param name="NewItemLedgEntry_PT"></param>
    /// <param name="ItemJournalLine_PT"></param>
    [Scope('OnPrem')]
    procedure FillFNFieldsInInitItemLedgEntry(var NewItemLedgEntry_PT: Record "Item Ledger Entry"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
        if (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer) then
            if (NewItemLedgEntry_PT."Location Code" <> ItemJournalLine_PT."New Location Code") then
                NewItemLedgEntry_PT."BET FN Equation Location Code" := ItemJournalLine_PT."New Location Code"
            else
                NewItemLedgEntry_PT."BET FN Equation Location Code" := ItemJournalLine_PT."Location Code";

        NewItemLedgEntry_PT."BET FN Colour" := ItemJournalLine_PT."BET FN Colour";
        NewItemLedgEntry_PT."BET FN Size Run" := ItemJournalLine_PT."BET FN Size Run";
        NewItemLedgEntry_PT."BET FN Size" := ItemJournalLine_PT."BET FN Size";
        NewItemLedgEntry_PT."BET FN Season" := ItemJournalLine_PT."BET FN Season";
        NewItemLedgEntry_PT."BET FN Order Season" := ItemJournalLine_PT."BET FN Order Season";
        NewItemLedgEntry_PT."BET FN Brand" := ItemJournalLine_PT."BET FN Brand";
        NewItemLedgEntry_PT."BET FN Division" := ItemJournalLine_PT."BET FN Division";
        NewItemLedgEntry_PT."BET FN Main Waregroup" := ItemJournalLine_PT."BET FN Main Waregroup";
        NewItemLedgEntry_PT."BET FN Agent No" := ItemJournalLine_PT."BET FN Agent No";
        NewItemLedgEntry_PT."BET FN Season Type" := ItemJournalLine_PT."BET FN Season Type";
        NewItemLedgEntry_PT."BET FN Vendor No" := ItemJournalLine_PT."BET FN Vendor No";
        NewItemLedgEntry_PT."BET FN Vendor Item No" := ItemJournalLine_PT."BET FN Vendor Item No";
        NewItemLedgEntry_PT."BET FN Statistic Colour Code" := ItemJournalLine_PT."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        NewItemLedgEntry_PT."BET FN Campaign Code" := ItemJournalLine_PT."BET FN Campaign No";
        NewItemLedgEntry_PT."BET FN EAN Code" := ItemJournalLine_PT."BET FN EAN Code";

        ItemJournalLine_PT.TestField(ItemJournalLine_PT."Inventory Posting Group");
        NewItemLedgEntry_PT."BET FN Inventory Posting Group" := ItemJournalLine_PT."Inventory Posting Group";
        NewItemLedgEntry_PT."BET FN General Prod Post Gr" := ItemJournalLine_PT."Gen. Prod. Posting Group";

        NewItemLedgEntry_PT."BET FN Gross Sales Price LCY" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
        NewItemLedgEntry_PT."BET FN Label Price LCY" := ItemJournalLine_PT."BET FN Label Price LCY";
        NewItemLedgEntry_PT."BET FN Identification Nos Type" := ItemJournalLine_PT."BET FN Identification Nos Type";
        NewItemLedgEntry_PT."BET FN Order Type Fix" := ItemJournalLine_PT."BET FN Order Type Fix";
        NewItemLedgEntry_PT."BET FN Order Type Variable" := ItemJournalLine_PT."BET FN Order Type Variable";

        NewItemLedgEntry_PT."BET FN Purchase Type" := ItemJournalLine_PT."BET FN Purchase Type";
        NewItemLedgEntry_PT."BET FN Sales Zone" := ItemJournalLine_PT."BET FN Sales Zone";

        NewItemLedgEntry_PT."Item Category Code" := ItemJournalLine_PT."Item Category Code";
        //NewItemLedgEntry_PT."Product Group Code" := "Product Group Code";  // beterna CLI 09.12.2018
        NewItemLedgEntry_PT."BET FN Salesperson Purchr Code" := ItemJournalLine_PT."Salespers./Purch. Code";

        NewItemLedgEntry_PT."BET FN Source Supplier Code" := ItemJournalLine_PT."BET FN Vendor No";
        NewItemLedgEntry_PT."BET FN Source Document No" := ItemJournalLine_PT."BET FN Source Document No";
        NewItemLedgEntry_PT."BET FN Source Purchaser Code" := ItemJournalLine_PT."BET FN Source Purchaser Code";
        NewItemLedgEntry_PT."BET FN Source Purchase Date" := ItemJournalLine_PT."Posting Date";

        NewItemLedgEntry_PT."BET FN Real Gs Sales Pr LCY" := ItemJournalLine_PT."BET FN Real Gs Sales Pr LCY";
        if NewItemLedgEntry_PT."Entry Type" = NewItemLedgEntry_PT."Entry Type"::Sale then begin
            NewItemLedgEntry_PT."BET FN Cash Register No" := ItemJournalLine_PT."BET FN Cash Register No";
            NewItemLedgEntry_PT."BET FN Sale Time" := ItemJournalLine_PT."BET FN Sale Time";
        end;
        NewItemLedgEntry_PT."BET FN FDim1" := ItemJournalLine_PT."BET FN FDim1";
        NewItemLedgEntry_PT."BET FN FDim2" := ItemJournalLine_PT."BET FN FDim2";
        NewItemLedgEntry_PT."BET FN FDim3" := ItemJournalLine_PT."BET FN FDim3";
        NewItemLedgEntry_PT."BET FN FDim4" := ItemJournalLine_PT."BET FN FDim4";
        NewItemLedgEntry_PT."BET FN FDim5" := ItemJournalLine_PT."BET FN FDim5";
        NewItemLedgEntry_PT."BET FN FDim6" := ItemJournalLine_PT."BET FN FDim6";
        NewItemLedgEntry_PT."BET FN FDim7" := ItemJournalLine_PT."BET FN FDim7";
        NewItemLedgEntry_PT."BET FN FDim8" := ItemJournalLine_PT."BET FN FDim8";
        NewItemLedgEntry_PT."BET FN FDim9" := ItemJournalLine_PT."BET FN FDim9";
        NewItemLedgEntry_PT."BET FN FDim10" := ItemJournalLine_PT."BET FN FDim10";

        NewItemLedgEntry_PT."BET FN Retail Consignment Type" := ItemJournalLine_PT."BET FN Retail Consignment Type";
        // KONSI BEDAV CZ 12.02.16
        // KONSI BEDAV CZ 26.05.16 ...
        if NewItemLedgEntry_PT."BET FN Retail Consignment Type" in [NewItemLedgEntry_PT."BET FN Retail Consignment Type"::"Consignment (Inventory)", NewItemLedgEntry_PT."BET FN Retail Consignment Type"::"Consignment (No Inventory)"] then begin
            NewItemLedgEntry_PT."BET FN VAT Bus Posting Gr Pr" := ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr";
            NewItemLedgEntry_PT."BET FN VAT Prod Posting Group" := ItemJournalLine_PT."BET FN VAT Prod Posting Group";
        end;
        // ... KONSI BEDAV CZ 26.05.16
        // BEDAV SF 10.03.16 ... LDIFF Lieferdifferenzen
        NewItemLedgEntry_PT."BET FN Receipt Correction" := ItemJournalLine_PT."BET FN Receipt Correction";
        NewItemLedgEntry_PT."BET FN Origin Purchase Ord No" := ItemJournalLine_PT."BET FN Origin Purchase Ord No";
        // ... BEDAV SF 10.03.16
        NewItemLedgEntry_PT."BET FN Valuation Price" := ItemJournalLine_PT."BET FN Valuation Price";
        NewItemLedgEntry_PT."BET FN Contact No" := ItemJournalLine_PT."BET FN Contact No";
        NewItemLedgEntry_PT."BET FN Physical Inventory" := ItemJournalLine_PT."Phys. Inventory";
        NewItemLedgEntry_PT."BET FN Is Intercompany Sale" := ItemJournalLine_PT."BET FN Is Intercompany Sale";
        NewItemLedgEntry_PT."BET FN Is Innercompany Posting" := ItemJournalLine_PT."BET FN Is Innercompany Posting"; //FN BEDAV 08.02.17
    end;

    /// <summary>
    /// FN-Prüfungen vor Buchung einer Item Journal Line
    /// </summary>
    /// <param name="ItemJournalLine_PT"></param>
    [Scope('OnPrem')]
    procedure CheckBeforePostItemJnlLine_FN(ItemJournalLine_PT: Record "Item Journal Line")
    begin
        CheckPostingNotAllowed(ItemJournalLine_PT."Location Code");
        CheckPostingNotAllowed(ItemJournalLine_PT."New Location Code");
        // Prüfen, ob Lagerort zum Mandanten gehört
        CheckCompanyLocation(ItemJournalLine_PT."Location Code");
        if ItemJournalLine_PT."New Location Code" <> '' then
            CheckCompanyLocation(ItemJournalLine_PT."New Location Code");

    end;

    [Scope('OnPrem')]
    procedure CreateEDIExportEntriesFromItemLedgerEntry(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; var ItemJournalLine_PT: Record "Item Journal Line")
    var
        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
        OUTINVRPTMgt_LC: Codeunit "BET FN OUT INVRPT Mgt";
    begin
        // beterna SKe 03.05.2019
        // Errichten von EDI Export Entries bei Buchung eines Artikelpostens
        // BEDAV CZ 08.03.16 ...
        Clear(OUTSLSRPTMgt_LC);
        OUTSLSRPTMgt_LC.CreateOutSlsrptEntryFromItemLedgerEntry(ItemLedgerEntry_PT, ItemJournalLine_PT);

        Clear(OUTINVRPTMgt_LC);
        OUTINVRPTMgt_LC.CreateOutInvrptEntryTransferFromItemLedgerEntry(ItemLedgerEntry_PT);
        // ... BEDAV CZ 08.03.16

        //beterna TSC 21.08.2017...
        Clear(OUTINVRPTMgt_LC);
        OUTINVRPTMgt_LC.CreateOutInvrptEntryAdjustmentFromItemLedgerEntry(ItemLedgerEntry_PT);
        //...beterna TSC 21.08.2017
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertTransferEntry(var NewItemLedgerEntry_PT: Record "Item Ledger Entry"; OldItemLedgerEntry_PT: Record "Item Ledger Entry"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 03.05.2019
        //TODO: Auskommentierte Zeilen sind doppelte Zuweisungen (Bereits in FillFNFieldsOnInitItemLedgEntry() enthalten)
        //  NewItemLedgerEntry_PT.Colour := Colour;
        //  NewItemLedgerEntry_PT."Size Run" := "Size Run";
        //  NewItemLedgerEntry_PT.Size := Size;
        //  NewItemLedgerEntry_PT.Season := Season;
        //  NewItemLedgerEntry_PT."Order Season" := "Order Season";
        //  NewItemLedgerEntry_PT.Brand := Brand;
        //  NewItemLedgerEntry_PT.Division := Division;
        //  NewItemLedgerEntry_PT."Main Waregroup" := "Main Waregroup";
        //  NewItemLedgerEntry_PT."Agent No." := "Agent No.";
        //  NewItemLedgerEntry_PT."Season Type" :=  "Season Type";
        NewItemLedgerEntry_PT."BET FN Vendor No" := OldItemLedgerEntry_PT."BET FN Vendor No";
        NewItemLedgerEntry_PT."BET FN Vendor Item No" := OldItemLedgerEntry_PT."BET FN Vendor Item No";
        NewItemLedgerEntry_PT."BET FN Statistic Colour Code" := OldItemLedgerEntry_PT."BET FN Statistic Colour Code";
        // BEDAV USC 16.10.15
        NewItemLedgerEntry_PT."BET FN Campaign Code" := OldItemLedgerEntry_PT."BET FN Campaign Code";
        //  NewItemLedgerEntry_PT."EAN-Code" := "EAN-Code";
        //  TESTFIELD("Inventory Posting Group");
        //  NewItemLedgerEntry_PT."Inventory Posting Group" := "Inventory Posting Group";
        //  NewItemLedgerEntry_PT."Gen. Prod. Posting Group" := "Gen. Prod. Posting Group";
        //  NewItemLedgerEntry_PT."Gross Sales Price (LCY)" := "Gross Sales Price (LCY)";
        if NewItemLedgerEntry_PT."BET FN Gross Sales Price LCY" = 0 then
            NewItemLedgerEntry_PT."BET FN Gross Sales Price LCY" := OldItemLedgerEntry_PT."BET FN Gross Sales Price LCY";
        //  NewItemLedgerEntry_PT."Label Price (LCY)" := "Label Price (LCY)";
        //  NewItemLedgerEntry_PT."Ident Numbers Type" := "Ident Numbers Type";
        //  NewItemLedgerEntry_PT."Order Type (fix)" := "Order Type (fix)";
        //  NewItemLedgerEntry_PT."Order Type (variable)" := "Order Type (variable)";
        //  NewItemLedgerEntry_PT."Purchase Type" := "Purchase Type";
        //  NewItemLedgerEntry_PT."Item Category Code" :=  "Item Category Code";
        //  NewItemLedgerEntry_PT."Product Group Code" := "Product Group Code";
        //  NewItemLedgerEntry_PT."Salespers./Purch. Code" := "Salespers./Purch. Code";
        NewItemLedgerEntry_PT."BET FN Source Supplier Code" := OldItemLedgerEntry_PT."BET FN Source Supplier Code";
        NewItemLedgerEntry_PT."BET FN Source Document No" := OldItemLedgerEntry_PT."BET FN Source Document No";
        NewItemLedgerEntry_PT."BET FN Source Purchaser Code" := OldItemLedgerEntry_PT."BET FN Source Purchaser Code";
        NewItemLedgerEntry_PT."BET FN Source Purchase Date" := OldItemLedgerEntry_PT."BET FN Source Purchase Date";
        NewItemLedgerEntry_PT."BET FN Sales Zone" := OldItemLedgerEntry_PT."BET FN Sales Zone";
        //  NewItemLedgerEntry_PT.FDim1 := FDim1;
        //  NewItemLedgerEntry_PT.FDim2 := FDim2;
        //  NewItemLedgerEntry_PT.FDim3 := FDim3;
        //  NewItemLedgerEntry_PT.FDim4 := FDim4;
        //  NewItemLedgerEntry_PT.FDim5 := FDim5;
        //  NewItemLedgerEntry_PT.FDim6 := FDim6;
        //  NewItemLedgerEntry_PT.FDim7 := FDim7;
        //  NewItemLedgerEntry_PT.FDim8 := FDim8;
        //  NewItemLedgerEntry_PT.FDim9 := FDim9;
        //  NewItemLedgerEntry_PT.FDim10 := FDim10;
        //  NewItemLedgerEntry_PT."Retail Consigment Type" := "Retail Consigment Type";  // KONSI BEDAV CZ 12.02.16
        //  // KONSI BEDAV CZ 26.05.16 ...
        //  IF NewItemLedgerEntry_PT."Retail Consigment Type" IN [NewItemLedgerEntry_PT."Retail Consigment Type"::"Consignment (Inventory)",NewItemLedgerEntry_PT."Retail Consigment Type"::"Consignment (No Inventory)"] then begin
        //    NewItemLedgerEntry_PT."VAT Bus. Posting Gr. (Price)" := "VAT Bus. Posting Gr. (Price)";
        //    NewItemLedgerEntry_PT."VAT Prod. Posting Group" := "VAT Prod. Posting Group";
        //  end;
        //  // ... KONSI BEDAV CZ 26.05.16
        //TODO: kann ggf. wegfallen, da in OnAfterInitItemLedgEntry_FN bereits behandelt
        if (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer) then
            NewItemLedgerEntry_PT."BET FN Equation Location Code" := ItemJournalLine_PT."Location Code";
        //  NewItemLedgerEntry_PT."Is IC Sale" := "Is IC Sale";
        NewItemLedgerEntry_PT."BET FN Gross Sales Price LCY" := ItemJournalLine_PT."BET FN New Gross Sales Pr LCY";
        NewItemLedgerEntry_PT."BET FN Valuation Price" := ItemJournalLine_PT."BET FN New Valuation Price";

    end;

    [Scope('OnPrem')]
    procedure SetCommit_FN()
    begin
        // beterna KWE 19.07.2019
        // Commit nach Buchung setzen
        // Ursprünglich aus COD242 "Item Jnl.-Post+Print" Code()
        // Ursprünglich aus COD244 "Item Jnl.-B.Post+Print" Code()
        Commit(); //BEDAV TK 16.10.2016 Ticket 559
    end;

    [Scope('OnPrem')]
    procedure CheckValueEntryWithoutCostAmount(ValueEntry_PT: Record "Value Entry")
    var
        Location_LT: Record Location;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemNo_L: Code[20];
        UnitCostZeroErr: Label 'Unit Cost for Item %1, Variant Code %2 ((%4 - %5 - %6 - %7) , Location Code %3 is Zero.', Comment = '%1 %2 %3 %4 %5 %6 %7';
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14
        // BEDAV FL 20.04.16.
        // Kennzeichen je Lagerort
        // nur für den Notfall im Rahmen z. Bsp. des Go-Live um auch einmal im Ausnahmefall eine Buchung ohne Einstandspreis buchen zu können

        if ValueEntry_PT."Item Ledger Entry Quantity" <= 0 then
            exit;

        if ValueEntry_PT."Cost Amount (Actual)" + ValueEntry_PT."Cost Amount (Expected)" <> 0 then
            exit;

        if not Location_LT.Get(ValueEntry_PT."Location Code") then
            exit;

        if Location_LT."BET FN No Check Unit Cost Nec" then
            exit;

        // beterna USC 21.06.17 Prüfung Einstandspreis Umlagerung (#922)...
        if ValueEntry_PT."Item Ledger Entry Type" = ValueEntry_PT."Item Ledger Entry Type"::Transfer then
            exit;
        // ...beterna USC 21.06.17

        if not Item_LT.Get(ValueEntry_PT."Item No.") then
            Clear(Item_LT);

        // Fashion beterna SFI 11.06.18...
        if Item_LT."BET FN No Check Unit Cost Nec" then
            exit;
        // ... Fashion beterna SFI 11.06.18

        if not ItemVariant_LT.Get(ValueEntry_PT."Item No.", ValueEntry_PT."Variant Code") then
            Clear(ItemVariant_LT);
        ItemVariant_LT.CalcFields("BET FN Colour Description");

        if Item_LT."No. 2" <> '' then
            ItemNo_L := Item_LT."No. 2"
        else
            ItemNo_L := ValueEntry_PT."Item No.";

        Error(UnitCostZeroErr, ItemNo_L,
                        ValueEntry_PT."Variant Code",
                        ValueEntry_PT."Location Code",
                        ValueEntry_PT."BET FN Colour",
                        ItemVariant_LT."BET FN Colour Description",
                        ValueEntry_PT."BET FN Size Run",
                        ValueEntry_PT."BET FN Size");
    end;


    [Scope('OnPrem')]
    procedure CheckPostingNotAllowed(LocationCode_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14

        if not Location_LT.Get(LocationCode_P) then
            exit;

        Location_LT.TestField("BET FN Posting Not Allowed", false);
    end;

    [Scope('OnPrem')]
    procedure CheckCompanyLocation(Location_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14
        // Buchung nur für Lagerorte in dennen der gleiche Mandant wie der aktuell ausgewählte oder LEER (für IC Lagerorte) enhalten ist
        if Location_P = '' then
            exit;

        Location_LT.Get(Location_P);
        if Location_LT."BET FN Attached To Company" <> '' then
            Location_LT.TestField("BET FN Attached To Company", CompanyName());
    end;
}

