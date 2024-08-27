/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079447 "BET FN Item Jnl Line Funcs 2"
{


    /// <summary>
    /// OnItemJnlLineBeforeItemNetChange_FN.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure OnItemJnlLineBeforeItemNetChange_FN(var ItemJnlLine_PT: Record "Item Journal Line"; var IsHandled_P: Boolean)
    var
        ItemJnlBatch_LT: Record "Item Journal Batch";
    begin
        if ItemJnlBatch_LT.Get(ItemJnlLine_PT."Journal Template Name", ItemJnlLine_PT."Journal Batch Name") and
           not ItemJnlBatch_LT."BET FN Stockout Warning" then
            IsHandled_P := true;
    end;

    /// <summary>
    /// CheckAvailabilityAfterItemNetChange.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="ItemNetChange_P">Decimal.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure CheckAvailabilityAfterItemNetChange(var ItemJnlLine_PT: Record "Item Journal Line"; var ItemNetChange_P: Decimal; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemJnlBatch_LT: Record "Item Journal Batch";
        SalesLine_LT: Record "Sales Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if ItemJnlBatch_LT.Get(ItemJnlLine_PT."Journal Template Name", ItemJnlLine_PT."Journal Batch Name") and
           not ItemJnlBatch_LT."BET FN Stockout Warning" then begin
            IsHandled_P := true;
            exit;
        end;

        if ItemNetChange_P > 0 then begin
            IsHandled_P := true;
            exit;
        end;

        SalesLine_LT.Init();
        SalesLine_LT.Type := SalesLine_LT.Type::Item;
        SalesLine_LT."No." := ItemJnlLine_PT."Item No.";
        SalesLine_LT."Location Code" := ItemJnlLine_PT."Location Code";
        SalesLine_LT."Shipment Date" := ItemJnlLine_PT."Posting Date";
        SalesLine_LT.Quantity := -ItemNetChange_P;
        SalesLine_LT."Variant Code" := ItemJnlLine_PT."Variant Code";

        FashionSetup_LT.Get();
        if FashionSetup_LT."Check Current Sales Season" then
            if FashionSetup_LT."Current Sales Season" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Current Sales Season"));
        SalesLine_LT."BET FN Order Type Variable" := FashionSetup_LT."Sales Reorder Order Type";

        SalesLine_LT."BET FN Colour" := ItemJnlLine_PT."BET FN Colour";
        SalesLine_LT."BET FN Size Run" := ItemJnlLine_PT."BET FN Size Run";
        SalesLine_LT."BET FN Size" := ItemJnlLine_PT."BET FN Size";
        SalesLine_LT."BET FN Order Season" := FashionSetup_LT."Current Sales Season";
        CheckSalesLineAvailability_FN(SalesLine_LT, SalesLine_LT, true);
    end;

    /// <summary>
    /// CheckSalesLineAvailability_FN.
    /// </summary>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <param name="OldSalesLine_PT">Record "Sales Line".</param>
    /// <param name="SetSalesHeader_P">Boolean.</param>
    procedure CheckSalesLineAvailability_FN(SalesLine_PT: Record "Sales Line"; OldSalesLine_PT: Record "Sales Line"; SetSalesHeader_P: Boolean)
    var
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        OrderType_LT: Record "BET FN Order Type";
        SalesHeader_LT: Record "Sales Header";
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        SlsLineMatrix_LP: Page "BET FN Sales Line Matrix 2";
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        IsHandled_L: Boolean;
        FieldNo_L: Integer;
        Index_L: Integer;
    begin
        OnBeforeCheckSalesLineAvailability_FN(SalesLine_PT, OldSalesLine_PT, SetSalesHeader_P, IsHandled_L);
        if IsHandled_L then
            exit;

        // TK 30.06.2015 Ticket 464
        if not (OrderType_LT.Get(OrderType_LT.Type::Sale, SalesLine_PT."BET FN Order Type Variable")
               and OrderType_LT."Check Availability")
               or (SalesLine_PT."Variant Code" = '')
        then
            exit;
        // Ende

        MatrixMgt_LC.SetNoWindows(true);
        MatrixMgt_LC.SetAttributeFilters(SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SalesLine_PT."BET FN Size");

        if SetSalesHeader_P then begin
            SalesHeader_LT.Init();
            SalesHeader_LT."Location Code" := SalesLine_PT."Location Code";
            SalesHeader_LT."Shipment Date" := SalesLine_PT."Shipment Date";
            MatrixMgt_LC.SetSalesHeader(SalesHeader_LT);
        end;

        MatrixMgt_LC.CreateMatrixFromSalesLine(SalesLine_PT, TempMatrixBuffer_LTT, false, true);

        SlsLineMatrix_LP.SetMatrixBuffer(TempMatrixBuffer_LTT);

        TempMatrixBuffer_LTT.Reset();
        TempMatrixBuffer_LTT.SetRange("Line Type", TempMatrixBuffer_LTT."Line Type"::Size);
        if TempMatrixBuffer_LTT.FindFirst() then begin
            RecRef_LTR.GetTable(TempMatrixBuffer_LTT);
            for Index_L := TempMatrixBuffer_LTT.FieldNo("Field 1") to TempMatrixBuffer_LTT.FieldNo("Field 20") do
                if Format(RecRef_LTR.Field(Index_L)) = SalesLine_PT."BET FN Size" then begin
                    FieldNo_L := Index_L;
                    Index_L := TempMatrixBuffer_LTT.FieldNo("Field 20");
                end;

            TempMatrixBuffer_LTT.Reset();
            TempMatrixBuffer_LTT.SetRange("Line Type", TempMatrixBuffer_LTT."Line Type"::Quantity);
            TempMatrixBuffer_LTT.SetRange("Delivery Date", OldSalesLine_PT."Shipment Date");
            if TempMatrixBuffer_LTT.FindFirst() then begin
                RecRef_LTR.GetTable(TempMatrixBuffer_LTT);
                FieldRef_LFR := RecRef_LTR.Field(FieldNo_L);
                FieldRef_LFR.Value(Format(SalesLine_PT.Quantity));

                if OldSalesLine_PT."Shipment Date" <> SalesLine_PT."Shipment Date" then begin
                    FieldRef_LFR := RecRef_LTR.Field(TempMatrixBuffer_LTT.FieldNo("Delivery Date"));
                    FieldRef_LFR.Value(SalesLine_PT."Shipment Date");
                end;

                RecRef_LTR.Modify();

                TempMatrixBuffer_LTT.Get(TempMatrixBuffer_LTT."Entry No.");
                SlsLineMatrix_LP.CheckAvailability(FieldNo_L, TempMatrixBuffer_LTT, SalesLine_PT, true, TempMatrixBuffer_LTT);
            end;
        end;
    end;

    /// <summary>
    /// OnBeforePostItemJournalLine_FN.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    procedure OnBeforePostItemJournalLine_FN(var ItemJnlLine_PT: Record "Item Journal Line"; TransferLine_PT: Record "Transfer Line")
    var
        Item_LT: Record Item;
    begin
        // beterna CLI 28.06.19
        // aus COD5704 Fkt. PostItem
        // FN Felder auf Item Jnl Line übertragen
        ItemJnlLine_PT."BET FN Colour" := TransferLine_PT."BET FN Colour";
        ItemJnlLine_PT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        ItemJnlLine_PT."BET FN Size" := TransferLine_PT."BET FN Size";
        ItemJnlLine_PT."BET FN EAN Code" := TransferLine_PT."BET FN EAN Code";
        Item_LT.Reset();
        Item_LT.Get(ItemJnlLine_PT."Item No.");
        ItemJnlLine_PT."BET FN Identification Nos Type" := Item_LT."BET FN Identification Nos Type";
        ItemJnlLine_PT."Item Category Code" := Item_LT."Item Category Code";
        ItemJnlLine_PT."BET FN Season" := Item_LT."BET FN Season";
        ItemJnlLine_PT."BET FN Vendor No" := Item_LT."Vendor No.";
        ItemJnlLine_PT."BET FN Label Price LCY" := Item_LT."BET FN Label Price LCY";
        ItemJnlLine_PT."BET FN Division" := Item_LT."BET FN Division";
        ItemJnlLine_PT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
        ItemJnlLine_PT."BET FN Brand" := Item_LT."BET FN Brand";
        ItemJnlLine_PT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        ItemJnlLine_PT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        ItemJnlLine_PT."Gen. Bus. Posting Group" := TransferLine_PT."BET FN General Bus Post Gr";  // BEDAV CZ 22.04.15
        ItemJnlLine_PT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";  // BEDAV CZ 12.02.16
    end;

    /// <summary>
    /// OnAfterCreateItemJnlLine_FN.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    /// <param name="TransferShipmentLine_PT">Record "Transfer Shipment Line".</param>
    procedure OnAfterCreateItemJnlLine_FN(var ItemJournalLine_PT: Record "Item Journal Line"; TransferLine_PT: Record "Transfer Line"; TransferShipmentLine_PT: Record "Transfer Shipment Line")
    begin
        // beterna CLI 28.06.19
        // aus COD5704 Fkt. CreateItemJnlLine
        // FN Felder auf Item Jnl Line übertragen
        ItemJournalLine_PT."New Shortcut Dimension 1 Code" := TransferShipmentLine_PT."BET FN Transit Shc Dim 1 Code";
        ItemJournalLine_PT."New Shortcut Dimension 2 Code" := TransferShipmentLine_PT."BET FN Transit Shc Dim 2 Code";
        ItemJournalLine_PT."New Dimension Set ID" := TransferShipmentLine_PT."BET FN Transit Dim Set ID";
        ItemJournalLine_PT."BET FN New Gross Sales Pr LCY" := TransferLine_PT."BET FN Transit Gs Sales Pr LCY";
        ItemJournalLine_PT."BET FN New Valuation Price" := ItemJournalLine_PT."BET FN New Gross Sales Pr LCY";
    end;

    /// <summary>
    /// InsertFashionFieldsForTransferRcpt_FN.
    /// </summary>
    /// <param name="ItemJnlLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    /// <param name="TransferReceiptLine_PT">Record "Transfer Receipt Line".</param>
    procedure InsertFashionFieldsForTransferRcpt_FN(var ItemJnlLine_PT: Record "Item Journal Line"; TransferLine_PT: Record "Transfer Line"; TransferReceiptLine_PT: Record "Transfer Receipt Line")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 28.06.19
        // FN Felder auf Item Jnl Line übertragen
        // aus COD5705 Fkt. PostItemJnlLine
        ItemJnlLine_PT."Shortcut Dimension 1 Code" := TransferReceiptLine_PT."BET FN Transit Shc Dim 1 Code";
        ItemJnlLine_PT."Shortcut Dimension 2 Code" := TransferReceiptLine_PT."BET FN Transit Shc Dim 2 Code";
        ItemJnlLine_PT."Dimension Set ID" := TransferReceiptLine_PT."BET FN Transit Dim Set ID"; //BEDAV FD 03.08.15
        ItemJnlLine_PT."New Shortcut Dimension 1 Code" := TransferReceiptLine_PT."BET FN New Shortcut Dim 1 Code";
        ItemJnlLine_PT."New Shortcut Dimension 2 Code" := TransferReceiptLine_PT."BET FN New Shortcut Dim 2 Code";
        ItemJnlLine_PT."New Dimension Set ID" := TransferReceiptLine_PT."BET FN New Dim Set ID";
        ItemJnlLine_PT."BET FN New Gross Sales Pr LCY" := TransferLine_PT."BET FN New Gross Sales Pr LCY";
        ItemJnlLine_PT."BET FN New Valuation Price" := ItemJnlLine_PT."BET FN New Gross Sales Pr LCY";
        ItemJnlLine_PT."Gen. Bus. Posting Group" := TransferLine_PT."BET FN General Bus Post Gr";  // BEDAV CZ 22.04.15
        Item_LT.Reset();
        if Item_LT.Get(ItemJnlLine_PT."Item No.") then begin
            ItemJnlLine_PT."BET FN Identification Nos Type" := Item_LT."BET FN Identification Nos Type";
            ItemJnlLine_PT."Item Category Code" := Item_LT."Item Category Code";
            ItemJnlLine_PT."BET FN Season" := Item_LT."BET FN Season";
            ItemJnlLine_PT."BET FN Vendor No" := Item_LT."Vendor No.";
            ItemJnlLine_PT."BET FN Label Price LCY" := Item_LT."BET FN Label Price LCY";
            ItemJnlLine_PT."BET FN Division" := Item_LT."BET FN Division";
            ItemJnlLine_PT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
            ItemJnlLine_PT."BET FN Brand" := Item_LT."BET FN Brand";
        end;
        ItemJnlLine_PT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        ItemJnlLine_PT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        ItemVariant_LT.Reset();
        if ItemVariant_LT.Get(ItemJnlLine_PT."Item No.", ItemJnlLine_PT."Variant Code") then begin
            ItemJnlLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
            ItemJnlLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
            ItemJnlLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
        end;
        ItemJnlLine_PT."BET FN EAN Code" := TransferLine_PT."BET FN EAN Code";
        ItemJnlLine_PT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";  // BEDAV CZ 12.02.16
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSalesLineAvailability_FN(SalesLine_PT: Record "Sales Line"; OldSalesLine_PT: Record "Sales Line"; SetSalesHeader_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;
}

