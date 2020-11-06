/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079447 "Item Jnl. Line Functions"
{
    // beterna CLI 09.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD311 ausgelagert
    // beterna CLI 28.06.19 Code-Isolierung: FN-Code ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnItemJnlLineBeforeItemNetChange_FN(var ItemJnlLine_PT: Record "Item Journal Line"; var IsHandled_P: Boolean)
    var
        ItemJnlBatch_LT: Record "Item Journal Batch";
    begin
        if ItemJnlBatch_LT.Get(ItemJnlLine_PT."Journal Template Name", ItemJnlLine_PT."Journal Batch Name") and
           not ItemJnlBatch_LT."Stockout Warning" then
            IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckAvailabilityAfterItemNetChange(var ItemJnlLine_PT: Record "Item Journal Line"; var ItemNetChange_P: Decimal; var IsHandled_P: Boolean)
    var
        SalesLine_LT: Record "Sales Line";
        FashionSetup_LT: Record "Fashion Setup";
        ItemJnlBatch_LT: Record "Item Journal Batch";
    begin
        if ItemJnlBatch_LT.Get(ItemJnlLine_PT."Journal Template Name", ItemJnlLine_PT."Journal Batch Name") and
           not ItemJnlBatch_LT."Stockout Warning" then begin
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
        FashionSetup_LT.TestField("Current Sales Season");  // BEDAV USC 22.09.15 Ticket 539
        SalesLine_LT."Order Type (variable)" := FashionSetup_LT."Sales Reorder Order Type";

        SalesLine_LT.Colour := ItemJnlLine_PT.Colour;
        SalesLine_LT."Size Run" := ItemJnlLine_PT."Size Run";
        SalesLine_LT.Size := ItemJnlLine_PT.Size;
        SalesLine_LT."Order Season" := FashionSetup_LT."Current Sales Season";
        CheckSalesLineAvailability_FN(SalesLine_LT, SalesLine_LT, true);
    end;

    [Scope('OnPrem')]
    procedure CheckSalesLineAvailability_FN(SalesLine_PT: Record "Sales Line"; OldSalesLine_PT: Record "Sales Line"; SetSalesHeader_P: Boolean)
    var
        SalesHeader_LT: Record "Sales Header";
        TempMatrixBuffer_LTT: Record "Matrix Buffer" temporary;
        OrderType_LT: Record "Order Type";
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
        SlsLineMatrix_LP: Page "Sls. Line Matrix";
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        FieldNo_L: Integer;
        IsHandled_L: Boolean;
    begin
        OnBeforeCheckSalesLineAvailability_FN(SalesLine_PT, OldSalesLine_PT, SetSalesHeader_P, IsHandled_L);
        if IsHandled_L then
            exit;

        // TK 30.06.2015 Ticket 464
        if not (OrderType_LT.Get(OrderType_LT.Type::Sale, SalesLine_PT."Order Type (variable)")
               and OrderType_LT."Check Availability")
               or (SalesLine_PT."Variant Code" = '')
        then
            exit;
        // Ende

        MatrixMgt_LC.SetNoWindows(true);
        MatrixMgt_LC.SetAttributeFilters(SalesLine_PT.Colour, SalesLine_PT."Size Run", SalesLine_PT.Size);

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
                if Format(RecRef_LTR.Field(Index_L)) = SalesLine_PT.Size then begin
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

    [Scope('OnPrem')]
    procedure OnBeforePostItemJournalLine_FN(var ItemJnlLine_PT: Record "Item Journal Line"; TransferLine_PT: Record "Transfer Line")
    var
        Item_LT: Record Item;
    begin
        // beterna CLI 28.06.19
        // aus COD5704 Fkt. PostItem
        // FN Felder auf Item Jnl Line übertragen
        ItemJnlLine_PT.Colour := TransferLine_PT.Colour;
        ItemJnlLine_PT."Size Run" := TransferLine_PT."Size Run";
        ItemJnlLine_PT.Size := TransferLine_PT.Size;
        ItemJnlLine_PT."EAN-Code" := TransferLine_PT."EAN-Code";
        Item_LT.Reset();
        Item_LT.Get(ItemJnlLine_PT."Item No.");
        ItemJnlLine_PT."Ident Numbers Type" := Item_LT."Ident Numbers Type";
        ItemJnlLine_PT."Item Category Code" := Item_LT."Item Category Code";
        ItemJnlLine_PT.Season := Item_LT.Season;
        ItemJnlLine_PT."Vendor No." := Item_LT."Vendor No.";
        ItemJnlLine_PT."Label Price (LCY)" := Item_LT."Label Price (LCY)";
        ItemJnlLine_PT.Division := Item_LT.Division;
        ItemJnlLine_PT."Main Waregroup" := Item_LT."Main Waregroup";
        ItemJnlLine_PT.Brand := Item_LT.Brand;
        ItemJnlLine_PT."VAT Bus. Posting Gr. (Price)" := TransferLine_PT."VAT Bus. Posting Gr. (Price)";
        ItemJnlLine_PT."VAT Prod. Posting Group" := TransferLine_PT."VAT Prod. Posting Group";
        ItemJnlLine_PT."Gen. Bus. Posting Group" := TransferLine_PT."Gen. Bus. Posting Group";  // BEDAV CZ 22.04.15
        ItemJnlLine_PT."Retail Consigment Type" := TransferLine_PT."Retail Consigment Type";  // BEDAV CZ 12.02.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterCreateItemJnlLine_FN(var ItemJournalLine_PT: Record "Item Journal Line"; TransferLine_PT: Record "Transfer Line"; TransferShipmentLine_PT: Record "Transfer Shipment Line")
    begin
        // beterna CLI 28.06.19
        // aus COD5704 Fkt. CreateItemJnlLine
        // FN Felder auf Item Jnl Line übertragen
        ItemJournalLine_PT."New Shortcut Dimension 1 Code" := TransferShipmentLine_PT."Transit Shortcut Dim. 1 Code";
        ItemJournalLine_PT."New Shortcut Dimension 2 Code" := TransferShipmentLine_PT."Transit Shortcut Dim. 2 Code";
        ItemJournalLine_PT."New Dimension Set ID" := TransferShipmentLine_PT."Transit Dimension Set ID";
        ItemJournalLine_PT."New Gross Sales Price (LCY)" := TransferLine_PT."Tran. Gross Sales Price (LCY)";
        ItemJournalLine_PT."New Valuation Price" := ItemJournalLine_PT."New Gross Sales Price (LCY)";
    end;

    [Scope('OnPrem')]
    procedure InsertFashionFieldsForTransferRcpt_FN(var ItemJnlLine_PT: Record "Item Journal Line"; TransferLine_PT: Record "Transfer Line"; TransferReceiptLine_PT: Record "Transfer Receipt Line")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 28.06.19
        // FN Felder auf Item Jnl Line übertragen
        // aus COD5705 Fkt. PostItemJnlLine
        ItemJnlLine_PT."Shortcut Dimension 1 Code" := TransferReceiptLine_PT."Transit Shortcut Dim. 1 Code";
        ItemJnlLine_PT."Shortcut Dimension 2 Code" := TransferReceiptLine_PT."Transit Shortcut Dim. 2 Code";
        ItemJnlLine_PT."Dimension Set ID" := TransferReceiptLine_PT."Transit Dimension Set ID"; //BEDAV FD 03.08.15
        ItemJnlLine_PT."New Shortcut Dimension 1 Code" := TransferReceiptLine_PT."New Shortcut Dimension 1 Code";
        ItemJnlLine_PT."New Shortcut Dimension 2 Code" := TransferReceiptLine_PT."New Shortcut Dimension 2 Code";
        ItemJnlLine_PT."New Dimension Set ID" := TransferReceiptLine_PT."New Dimension Set ID";
        ItemJnlLine_PT."New Gross Sales Price (LCY)" := TransferLine_PT."New Gross Sales Price (LCY)";
        ItemJnlLine_PT."New Valuation Price" := ItemJnlLine_PT."New Gross Sales Price (LCY)";
        ItemJnlLine_PT."Gen. Bus. Posting Group" := TransferLine_PT."Gen. Bus. Posting Group";  // BEDAV CZ 22.04.15
        Item_LT.Reset();
        if Item_LT.Get(ItemJnlLine_PT."Item No.") then begin
            ItemJnlLine_PT."Ident Numbers Type" := Item_LT."Ident Numbers Type";
            ItemJnlLine_PT."Item Category Code" := Item_LT."Item Category Code";
            ItemJnlLine_PT.Season := Item_LT.Season;
            ItemJnlLine_PT."Vendor No." := Item_LT."Vendor No.";
            ItemJnlLine_PT."Label Price (LCY)" := Item_LT."Label Price (LCY)";
            ItemJnlLine_PT.Division := Item_LT.Division;
            ItemJnlLine_PT."Main Waregroup" := Item_LT."Main Waregroup";
            ItemJnlLine_PT.Brand := Item_LT.Brand;
        end;
        ItemJnlLine_PT."VAT Bus. Posting Gr. (Price)" := TransferLine_PT."VAT Bus. Posting Gr. (Price)";
        ItemJnlLine_PT."VAT Prod. Posting Group" := TransferLine_PT."VAT Prod. Posting Group";
        ItemVariant_LT.Reset();
        if ItemVariant_LT.Get(ItemJnlLine_PT."Item No.", ItemJnlLine_PT."Variant Code") then begin
            ItemJnlLine_PT.Colour := ItemVariant_LT.Colour;
            ItemJnlLine_PT."Size Run" := ItemVariant_LT."Size Run";
            ItemJnlLine_PT.Size := ItemVariant_LT.Size;
        end;
        ItemJnlLine_PT."EAN-Code" := TransferLine_PT."EAN-Code";
        ItemJnlLine_PT."Retail Consigment Type" := TransferLine_PT."Retail Consigment Type";  // BEDAV CZ 12.02.16
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSalesLineAvailability_FN(SalesLine_PT: Record "Sales Line"; OldSalesLine_PT: Record "Sales Line"; SetSalesHeader_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;
}

