/// <summary>
/// Codeunit contains additional functions for Cronus codeunit 730 "Copy Item".
/// [copy-item]
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079222 "BET FN Copy Item Mgt"
{

    /// <summary>
    /// Copy assigned colours from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="SourceItem">source item</param>
    /// <param name="TargetItem">target item</param>
    procedure CopyItemColoursAssigned(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNColoursAssigned2: Record "BET FN Colours Assigned";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
    begin
        if CopyItemBuffer."BET FN Copy Only Colours" then begin
            BETFNColoursAssigned.Reset();
            BETFNColoursAssigned.SetRange("Item No.", SourceItem."No.");
            if BETFNColoursAssigned.FindSet(true, false) then
                repeat
                    CopyColoursAssigned(BETFNColoursAssigned, TargetItem."No.", BETFNColoursAssigned2);

                    // [fashion-documents] Copy fashion documents for assigned colour
                    CopyFashionDocumentsForColourAssigned(CopyItemBuffer, BETFNColoursAssigned, BETFNColoursAssigned2);
                until BETFNColoursAssigned.Next() = 0;
        end;
    end;

    /// <summary>
    /// Copy fashion documents from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="SourceItem">source item</param>
    /// <param name="TargetItem">target item</param>
    procedure CopyItemFashionDocs(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
    begin
        if CopyItemBuffer."BET FN Copy Fashion Documents" then begin
            // [fashion-documents] Copy fashion documents for item
            BETFNFashionDocumentMgt.CopyFashionDocuments(Database::Item, SourceItem."No.", '', '', '',
                                            Database::Item, TargetItem."No.", '', '', '',
                                            false, false);
        end;
    end;

    /// <summary>
    /// Copy the item variants to the target item.
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="FromItemNo">source item no.</param>
    /// <param name="ToItemNo">target item no.</param>
    /// <param name="IsHandled"></param>
    procedure CopyItemVariants(CopyItemBuffer: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNColoursAssigned2: Record "BET FN Colours Assigned";
        BETFNColoursAssignedBuffer: Record "BET FN Colours Assigned" temporary;
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        NoVariantsSelErr: Label 'No item variants where selected.', Comment = '%1 %2';
    begin
        IsHandled := true;

        if not CopyItemBuffer."Item Variants" and not CopyItemBuffer."BET FN Copy Selected Variants" then
            exit;

        CopySizeRunsAssigned(CopyItemBuffer, FromItemNo, ToItemNo);

        if CopyItemBuffer."BET FN Copy Only Colours" then
            exit;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", FromItemNo);

        if (CopyItemBuffer."BET FN Copy Selected Variants") and (CopyItemBuffer."BET FN Selected Variants Fltr" = '') then
            Error(NoVariantsSelErr);

        if (CopyItemBuffer."BET FN Copy Selected Variants") and (CopyItemBuffer."BET FN Selected Variants Fltr" <> '') then
            ItemVariant.Setfilter(Code, CopyItemBuffer."BET FN Selected Variants Fltr");

        if ItemVariant.FindSet(true, false) then
            repeat
                // copy assigned colour for variant
                if not BETFNColoursAssignedBuffer.get(ToItemNo, ItemVariant."BET FN Colour") then begin
                    BETFNColoursAssignedBuffer.Init();
                    BETFNColoursAssignedBuffer."Item No." := ToItemNo;
                    BETFNColoursAssignedBuffer."Colour Code" := ItemVariant."BET FN Colour";
                    BETFNColoursAssignedBuffer.Insert();

                    BETFNColoursAssigned.Get(FromItemNo, ItemVariant."BET FN Colour");
                    CopyColoursAssigned(BETFNColoursAssigned, ToItemNo, BETFNColoursAssigned2);
                end;

                ItemVariant2.Init();
                ItemVariant2.TransferFields(ItemVariant);
                ItemVariant2."Item No." := ToItemNo;
                ItemVariant2.Insert();
            until ItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Delete copied item variant data if only selected variants should be copied
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="FromItemNo">source item no.</param>
    /// <param name="ToItemNo">target item no.</param> 
    [Obsolete('Should be replaced by the new implementation (V16) of price calculation.', '16.0')]
    procedure DeleteItemVariantPrices(CopyItemBuffer: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20])
    var
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        SalesLineDiscount: Record "Sales Line Discount";
        PurchasePrice: Record "Purchase Price";
        PurchLineDiscount: Record "Purchase Line Discount";
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            exit;

        if not CopyItemBuffer."BET FN Copy Selected Variants" then
            exit;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", FromItemNo);
        if ItemVariant.FindSet(true, false) then
            repeat
                // Check if target item variant exists
                ItemVariant2.Reset();
                ItemVariant2.SetRange("Item No.", ToItemNo);
                ItemVariant2.SetRange("Code", ItemVariant."Code");
                if ItemVariant2.IsEmpty then begin
                    if CopyItemBuffer."Sales Prices" then begin
                        SalesPrice.Reset();
                        SalesPrice.SetRange("Item No.", ToItemNo);
                        SalesPrice.SetRange("Variant Code", ItemVariant."Code");
                        SalesPrice.LockTable();
                        if not SalesPrice.IsEmpty() then
                            SalesPrice.DeleteAll();
                    end;
                    if CopyItemBuffer."Sales Line Discounts" then begin
                        SalesLineDiscount.Reset();
                        SalesLineDiscount.SetRange(Type, SalesLineDiscount.Type::Item);
                        SalesLineDiscount.SetRange(Code, ToItemNo);
                        SalesLineDiscount.SetRange("Variant Code", ItemVariant."Code");
                        SalesLineDiscount.LockTable();
                        if not SalesLineDiscount.IsEmpty() then
                            SalesLineDiscount.DeleteAll();
                    end;
                    if CopyItemBuffer."Purchase Prices" then begin
                        PurchasePrice.Reset();
                        PurchasePrice.SetRange("Item No.", ToItemNo);
                        PurchasePrice.SetRange("Variant Code", ItemVariant."Code");
                        PurchasePrice.LockTable();
                        if not PurchasePrice.IsEmpty() then
                            PurchasePrice.DeleteAll();
                    end;
                    if CopyItemBuffer."Purchase Line Discounts" then begin
                        PurchLineDiscount.Reset();
                        PurchLineDiscount.SetRange("Item No.", ToItemNo);
                        PurchLineDiscount.SetRange("Variant Code", ItemVariant."Code");
                        PurchLineDiscount.LockTable();
                        if not PurchLineDiscount.IsEmpty() then
                            PurchLineDiscount.DeleteAll();
                    end;
                end;
            until ItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Delete copied item variant data if only selected variants should be copied
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="FromItemNo">source item no.</param>
    /// <param name="ToItemNo">target item no.</param> 
    procedure DeleteItemVariantPrices2(CopyItemBuffer: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20])
    var
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if not PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            exit;

        if not CopyItemBuffer."BET FN Copy Selected Variants" then
            exit;

        if not (CopyItemBuffer."Sales Prices" or CopyItemBuffer."Sales Line Discounts" or CopyItemBuffer."Purchase Prices" or CopyItemBuffer."Purchase Line Discounts") then
            exit;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", FromItemNo);
        if ItemVariant.FindSet(true, false) then
            repeat
                // Check if target item variant exists
                ItemVariant2.Reset();
                ItemVariant2.SetRange("Item No.", ToItemNo);
                ItemVariant2.SetRange("Code", ItemVariant."Code");
                if ItemVariant2.IsEmpty then begin
                    PriceListLine.Reset();
                    PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
                    PriceListLine.SetRange("Asset No.", ToItemNo);
                    PriceListLine.SetRange("Variant Code", ItemVariant."Code");
                    PriceListLine.LockTable();
                    if not PriceListLine.IsEmpty() then
                        PriceListLine.DeleteAll();
                end;
            until ItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Set FN values on created item.
    /// </summary>
    /// <param name="TargetItem">target item</param>
    procedure SetFNFieldsOnNewItem(var TargetItem: Record Item)
    begin
        TargetItem."BET FN To Correct" := false;
        TargetItem."No. 2" := '';
        TargetItem.Modify();
    end;

    /// <summary>
    /// Delete copied item variant data if only selected variants should be copied
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    procedure SetIngredientNoSeries(var CopyItemBuffer: Record "Copy Item Buffer")
    var
        Item: Record Item;
        PDMSetup: Record "BET FN PDM Setup";
        NoSeriesRelationship: Record "No. Series Relationship";
        InventorySetup: Record "Inventory Setup";
    begin
        Item.Get(CopyItemBuffer."Source Item No.");
        if Item."BET FN Ingredient" then begin
            PDMSetup.Get();
            if PDMSetup.Ingredients <> '' then begin
                // Relationship must exist
                InventorySetup.Get();
                NoSeriesRelationship.Reset();
                NoSeriesRelationship.SetRange(Code, InventorySetup."Item Nos.");
                NoSeriesRelationship.SetRange("Series Code", PDMSetup.Ingredients);
                if not NoSeriesRelationship.IsEmpty() then begin
                    InventorySetup.Get();
                    CopyItemBuffer."Target No. Series" := PDMSetup.Ingredients;
                    CopyItemBuffer.Modify();
                end;
            end;
        end;
    end;

    /// <summary>
    /// Copy colours assigned to a new record that is assigned to another item.
    /// </summary>
    /// <param name="BETFNColoursAssigned">The source record.</param>
    /// <param name="ToItemNo">The new item no.</param>
    /// <param name="BETFNColoursAssigned2">The target record.</param>
    local procedure CopyColoursAssigned(BETFNColoursAssigned: Record "BET FN Colours Assigned"; ToItemNo: Code[20]; var BETFNColoursAssigned2: Record "BET FN Colours Assigned")
    begin
        BETFNColoursAssigned2.TransferFields(BETFNColoursAssigned);
        BETFNColoursAssigned2."Item No." := ToItemNo;
        if BETFNColoursAssigned2."RGB Value" <> 0 then
            BETFNColoursAssigned2.Validate("RGB Value");
        BETFNColoursAssigned2.Insert();
    end;

    /// <summary>
    /// Copy fashion documents for assigned colour.
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="BETFNColoursAssigned">source record</param>
    /// <param name="BETFNColoursAssigned2">target record</param>
    local procedure CopyFashionDocumentsForColourAssigned(CopyItemBuffer: Record "Copy Item Buffer"; BETFNColoursAssigned: Record "BET FN Colours Assigned"; BETFNColoursAssigned2: Record "BET FN Colours Assigned")
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
    begin
        if CopyItemBuffer."BET FN Copy Fashion Documents" then begin
            BETFNFashionDocumentMgt.CopyFashionDocuments(Database::"BET FN Colours Assigned", BETFNColoursAssigned."Item No.", BETFNColoursAssigned."Colour Code", '', '',
                                            Database::"BET FN Colours Assigned", BETFNColoursAssigned2."Item No.", BETFNColoursAssigned2."Colour Code", '', '',
                                            false, false);
        end;
    end;

    /// <summary>
    /// Copy the assigned size runs to the target item.
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="FromItemNo">source item</param>
    /// <param name="ToItemNo">target item</param>
    local procedure CopySizeRunsAssigned(CopyItemBuffer: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20])
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsAssigned2: Record "BET FN Size Runs Assigned";
    begin
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", FromItemNo);
        if BETFNSizeRunsAssigned.FindSet(true, false) then
            repeat
                BETFNSizeRunsAssigned2.Init();
                BETFNSizeRunsAssigned2.TransferFields(BETFNSizeRunsAssigned);
                BETFNSizeRunsAssigned2."Item No." := ToItemNo;
                BETFNSizeRunsAssigned2.Insert();
            until BETFNSizeRunsAssigned.Next() = 0;
    end;

    /// <summary>
    /// Copy Washing Labels from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer_PT">Buffer table from page copy item.</param>
    /// <param name="SourceItem_PT">Source item</param>
    /// <param name="TargetItem_PT">Target item</param>
    procedure CopyWashingLabels(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        BETFNWashingLabelsAssignedSource: Record "BET FN Washing Labels Assigned";
        BETFNWashingLabelsAssignedTarget: Record "BET FN Washing Labels Assigned";
    begin
        if not CopyItemBuffer."BET FN Copy Washing Labels" then
            exit;

        BETFNWashingLabelsAssignedSource.Reset();
        BETFNWashingLabelsAssignedSource.SetRange("Item No.", SourceItem."No.");
        if BETFNWashingLabelsAssignedSource.FindSet(true, false) then begin
            repeat
                BETFNWashingLabelsAssignedTarget.Init();
                BETFNWashingLabelsAssignedTarget := BETFNWashingLabelsAssignedSource;
                BETFNWashingLabelsAssignedTarget."Item No." := TargetItem."No.";
                BETFNWashingLabelsAssignedTarget.Insert(true);
            until BETFNWashingLabelsAssignedSource.Next() = 0;
        end;
    end;

    /// <summary>
    /// Copy Model Properties from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    procedure CopyModelProperty(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        BETFNModelPropertySource: Record "BET FN Model Property";
        BETFNModelPropertyTarget: Record "BET FN Model Property";
    begin
        if not CopyItemBuffer."BET FN Copy Model Property" then
            exit;

        BETFNModelPropertySource.Reset();
        BETFNModelPropertySource.SetRange("Item No.", SourceItem."No.");
        if BETFNModelPropertySource.FindSet(true, false) then begin
            repeat
                BETFNModelPropertyTarget.Init();
                BETFNModelPropertyTarget := BETFNModelPropertySource;
                BETFNModelPropertyTarget."Item No." := TargetItem."No.";
                BETFNModelPropertyTarget.Insert(true);
            until BETFNModelPropertySource.Next() = 0;
        end;
    end;

    /// <summary>
    /// Copy Process Chain Header and Lines from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table form page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    procedure CopyProcessChain(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; TargetItem: Record Item)
    var
        BETFNProcessChainHeaderSource: Record "BET FN Process Chain Header";
        BETFNProcessChainHeaderTarget: Record "BET FN Process Chain Header";
    begin
        if not CopyItemBuffer."BET FN Copy Process Chain" then
            exit;

        BETFNProcessChainHeaderSource.Reset();
        BETFNProcessChainHeaderSource.SetRange("Item No.", SourceItem."No.");
        if BETFNProcessChainHeaderSource.FindSet(true, false) then begin
            repeat
                BETFNProcessChainHeaderTarget.Init();
                ;
                BETFNProcessChainHeaderTarget := BETFNProcessChainHeaderSource;
                BETFNProcessChainHeaderTarget."No." := '';
                BETFNProcessChainHeaderTarget."Item No." := TargetItem."No.";
                BETFNProcessChainHeaderTarget.Insert(true);
                CopyModelProcedureLines(BETFNProcessChainHeaderSource, BETFNProcessChainHeaderTarget);
            until BETFNProcessChainHeaderSource.Next() = 0;
        end;
    end;

    /// <summary>
    /// Copy Model Procedure Lines from source item to target item.
    /// </summary>
    /// <param name="SourceBETFNProcessChainHeader">Source Process Chain Header</param>
    /// <param name="TargetBETFNProcessChainHeader">Target Process Chain Header</param>
    local procedure CopyModelProcedureLines(SourceBETFNProcessChainHeader: Record "BET FN Process Chain Header"; TargetBETFNProcessChainHeader: Record "BET FN Process Chain Header")
    var
        BETFNModelProcedureLineSource: Record "BET FN Model Procedure Line";
        BETFNModelProcedureLineTarget: Record "BET FN Model Procedure Line";
    begin
        BETFNModelProcedureLineSource.Reset();
        BETFNModelProcedureLineSource.SetRange("Process Chain No.", SourceBETFNProcessChainHeader."No.");
        BETFNModelProcedureLineSource.SetRange("Item No.", SourceBETFNProcessChainHeader."Item No.");
        if BETFNModelProcedureLineSource.FindSet(true, false) then begin
            repeat
                BETFNModelProcedureLineTarget.Init();
                BETFNModelProcedureLineTarget := BETFNModelProcedureLineSource;
                BETFNModelProcedureLineTarget."Process Chain No." := TargetBETFNProcessChainHeader."No.";
                BETFNModelProcedureLineTarget."Item No." := TargetBETFNProcessChainHeader."Item No.";
                BETFNModelProcedureLineTarget."Confirmed Date" := 0D;
                BETFNModelProcedureLineTarget."Due Date" := 0D;
                BETFNModelProcedureLineTarget."Start Date" := 0D;
                BETFNModelProcedureLineTarget.Status := BETFNModelProcedureLineTarget.Status::Open;
                BETFNModelProcedureLineTarget.Insert(true);
            until BETFNModelProcedureLineSource.Next() = 0;
        end;
    end;

    /// <summary>
    /// Copy Colour Matrix from source to target.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    procedure CopyColourMatrix(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; TargetItem: Record Item)
    var
        BETFNColourPositionMatrixSource: Record "BET FN Colour Position Matrix";
        BETFNColourPositionMatrixTarget: Record "BET FN Colour Position Matrix";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        if not CopyItemBuffer."BET FN Copy Colour Matrix" then
            exit;

        BETFNColourPositionMatrixSource.Reset();
        BETFNColourPositionMatrixSource.SetRange("Item No.", SourceItem."No.");
        if BETFNColourPositionMatrixSource.FindSet(true, false) then begin
            repeat
                if BETFNColoursAssigned.Get(TargetItem."No.", BETFNColourPositionMatrixSource.Colour) then begin
                    BETFNColourPositionMatrixTarget.Init();
                    BETFNColourPositionMatrixTarget := BETFNColourPositionMatrixSource;
                    BETFNColourPositionMatrixTarget.Validate("Item No.", TargetItem."No.");
                    BETFNColourPositionMatrixTarget.Insert(true);
                end;
            until BETFNColourPositionMatrixSource.Next() = 0;
        end;
    end;

    /// <summary>
    /// Copy Colour Position from source to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    procedure CopyColourPosition(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; TargetItem: Record Item)
    var
        BETFNColourPositionSource: Record "BET FN Colour Position";
        BETFNColourPositionTarget: Record "BET FN Colour Position";
    begin
        BETFNColourPositionSource.Reset();
        BETFNColourPositionSource.SetRange("Item No.", SourceItem."No.");
        if BETFNColourPositionSource.FindSet(true, false) then begin
            repeat
                BETFNColourPositionTarget.Init();
                BETFNColourPositionTarget := BETFNColourPositionSource;
                BETFNColourPositionTarget."Item No." := TargetItem."No.";
                BETFNColourPositionTarget.Insert(true);
            until BETFNColourPositionSource.Next() = 0;
        end;
    end;
}
