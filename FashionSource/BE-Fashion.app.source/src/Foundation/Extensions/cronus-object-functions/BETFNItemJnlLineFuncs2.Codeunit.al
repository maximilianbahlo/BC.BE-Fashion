/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079447 "BET FN Item Jnl Line Funcs 2"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal - all procedures moved to codeunit "BET FN Item Jnl Line Funcs" (5079407), use that codeunit instead (will be removed in version 30.3)';
    ObsoleteTag = '28.3';
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Order Type" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r;

    /// <summary>
    /// OnItemJnlLineBeforeItemNetChange_FN.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    [Obsolete('Pending removal - attention: code in procedure already removed (will be removed in version 30.5)', '27.5')]
    procedure OnItemJnlLineBeforeItemNetChange_FN(var ItemJournalLine: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// CheckAvailabilityAfterItemNetChange.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="ItemNetChange">Decimal.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    [Obsolete('Pending removal - moved to codeunit "BET FN Item Jnl Line Funcs" (5079407), use that procedure instead (will be removed in version 30.3)', '28.3')]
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
#pragma warning disable AL0432
        CheckSalesLineAvailability_FN(SalesLine, SalesLine, true);
#pragma warning restore AL0432
    end;

    /// <summary>
    /// CheckSalesLineAvailability_FN.
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="OldSalesLine">Record "Sales Line".</param>
    /// <param name="SetSalesHeader">Boolean.</param>
    [Obsolete('Pending removal - moved to codeunit "BET FN Item Jnl Line Funcs" (5079407), use that procedure instead (will be removed in version 30.3)', '28.3')]
    procedure CheckSalesLineAvailability_FN(SalesLine: Record "Sales Line"; OldSalesLine: Record "Sales Line"; SetSalesHeader: Boolean)
    var
        TempBETFNMatrixBuffer: Record "BET FN Matrix Buffer" temporary;
        BETFNOrderType: Record "BET FN Order Type";
        SalesHeader: Record "Sales Header";
        BETFNMatrixMgt: Codeunit "BET FN Matrix Mgt";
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
    [Obsolete('Pending removal - moved to codeunit "BET FN Item Jnl Line Funcs" (5079407), use that procedure instead (will be removed in version 30.3)', '28.3')]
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
    [Obsolete('Pending removal - moved to codeunit "BET FN Item Jnl Line Funcs" (5079407), use that procedure instead (will be removed in version 30.3)', '28.3')]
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
    [Obsolete('Pending removal - moved to codeunit "BET FN Item Jnl Line Funcs" (5079407), use that procedure instead (will be removed in version 30.3)', '28.3')]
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
    [Obsolete('Pending removal - moved to codeunit "BET FN Item Jnl Line Funcs" (5079407), use that procedure instead (will be removed in version 30.3)', '28.3')]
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

    /// <summary>
    /// Raises OnBeforeCheckSalesLineAvailability_FN so existing subscribers of this codeunit keep firing after callers moved to codeunit "BET FN Item Jnl Line Funcs" (5079407).
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="OldSalesLine">Record "Sales Line".</param>
    /// <param name="SetSalesHeader">Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    internal procedure RaiseOnBeforeCheckSalesLineAvailability_FN(SalesLine: Record "Sales Line"; OldSalesLine: Record "Sales Line"; SetSalesHeader: Boolean; var IsHandled: Boolean)
    begin
        OnBeforeCheckSalesLineAvailability_FN(SalesLine, OldSalesLine, SetSalesHeader, IsHandled);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSalesLineAvailability_FN(SalesLine_PT: Record "Sales Line"; OldSalesLine_PT: Record "Sales Line"; SetSalesHeader_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;
}

