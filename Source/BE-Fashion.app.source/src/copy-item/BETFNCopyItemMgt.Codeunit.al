/// <summary>
/// [copy-item]
/// Modules: 
/// </summary>
codeunit 5079222 "BET FN Copy Item Mgt"
{
    // Codeunit contains additional functions for Cronus codeunit 730 "Copy Item".

    // [copy-item]

    /// <summary>
    /// Copy fashion documents from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer_PT">buffer table from page copy item</param>
    /// <param name="SourceItem_PT">source item</param>
    /// <param name="TargetItem_PT">target item</param>
    procedure CopyItemFashionDocs(CopyItemBuffer_PT: Record "Copy Item Buffer"; SourceItem_PT: Record Item; var TargetItem_PT: Record Item)
    var
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
    begin
        if CopyItemBuffer_PT."BET FN Copy Fashion Documents" then
            FashionDocumentMgt_LC.CopyFashionDocuments(Database::Item, SourceItem_PT."No.", '', '', '',
                                            Database::Item, TargetItem_PT."No.", '', '', '',
                                            false, false);
    end;

    /// <summary>
    /// Copy assigned colours from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer_PT">buffer table from page copy item</param>
    /// <param name="SourceItem_PT">source item</param>
    /// <param name="TargetItem_PT">target item</param>
    procedure CopyItemColoursAssigned(CopyItemBuffer_PT: Record "Copy Item Buffer"; SourceItem_PT: Record Item; var TargetItem_PT: Record Item)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ColoursAssigned2_LT: Record "BET FN Colours Assigned";
    begin
        if CopyItemBuffer_PT."BET FN Copy Only Colours" then begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");
            if ColoursAssigned_LT.FindSet(true, false) then
                repeat
                    ColoursAssigned2_LT.Init();
                    ColoursAssigned2_LT.TransferFields(ColoursAssigned_LT);
                    ColoursAssigned2_LT."Item No." := TargetItem_PT."No.";
                    if ColoursAssigned2_LT."RGB Value" <> 0 then
                        ColoursAssigned2_LT.validate("RGB Value");
                    ColoursAssigned2_LT.Insert();
                until ColoursAssigned_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// Copy the item variants to the target item.
    /// </summary>
    /// <param name="CopyItemBuffer_PT">buffer table from page copy item</param>
    /// <param name="FromItemNo">source item no.</param>
    /// <param name="ToItemNo">target item no.</param>
    /// <param name="IsHandled"></param>
    procedure CopyItemVariants(CopyItemBuffer_PT: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    var
        ItemVariant_LT: Record "Item Variant";
        ItemVariant2_LT: Record "Item Variant";
        NoVariantsSelErr: Label 'No item variants where selected.', Comment = '%1 %2';
    begin
        IsHandled := true;

        if not CopyItemBuffer_PT."Item Variants" and not CopyItemBuffer_PT."BET FN Copy Selected Variants" then
            exit;

        CopySizeRunsAssigned(CopyItemBuffer_PT, FromItemNo, ToItemNo);

        if CopyItemBuffer_PT."BET FN Copy Only Colours" then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", FromItemNo);

        if (CopyItemBuffer_PT."BET FN Copy Selected Variants") and (CopyItemBuffer_PT."BET FN Selected Variants Fltr" = '') then
            Error(NoVariantsSelErr);

        if (CopyItemBuffer_PT."BET FN Copy Selected Variants") and (CopyItemBuffer_PT."BET FN Selected Variants Fltr" <> '') then
            ItemVariant_LT.Setfilter(Code, CopyItemBuffer_PT."BET FN Selected Variants Fltr");

        if ItemVariant_LT.FindSet(true, false) then
            repeat
                ItemVariant2_LT.Init();
                ItemVariant2_LT.TransferFields(ItemVariant_LT);
                ItemVariant2_LT."Item No." := ToItemNo;
                ItemVariant2_LT.Insert();
            until ItemVariant_LT.Next() = 0;
    end;

    /// <summary>
    /// Copy the assigned size runs to the target item.
    /// </summary>
    /// <param name="CopyItemBuffer_PT">buffer table from page copy item</param>
    /// <param name="SourceItem_PT">source item</param>
    /// <param name="TargetItem_PT">target item</param>
    local procedure CopySizeRunsAssigned(CopyItemBuffer_PT: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20])
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizeRunsAssigned2_LT: Record "BET FN Size Runs Assigned";
    begin
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", FromItemNo);
        if SizeRunsAssigned_LT.FindSet(true, false) then
            repeat
                SizeRunsAssigned2_LT.Init();
                SizeRunsAssigned2_LT.TransferFields(SizeRunsAssigned_LT);
                SizeRunsAssigned2_LT."Item No." := ToItemNo;
                SizeRunsAssigned2_LT.Insert();
            until SizeRunsAssigned_LT.Next() = 0;
    end;

    /// <summary>
    /// Set FN values on created item.
    /// </summary>
    /// <param name="CopyItemBuffer_PT">buffer table from page copy item</param>
    /// <param name="SourceItem_PT">source item</param>
    /// <param name="TargetItem_PT">target item</param>
    procedure SetFNFieldsOnNewItem(var TargetItem_PT: Record Item)
    begin
        TargetItem_PT."BET FN To Correct" := FALSE;
        TargetItem_PT."No. 2" := '';
        TargetItem_PT.Modify();
    end;

    /// <summary>
    /// Delete copied item variant data if only selected variants should be copied
    /// </summary>
    /// <param name="CopyItemBuffer_PT">buffer table from page copy item</param>
    /// <param name="FromItemNo">source item no.</param>
    /// <param name="ToItemNo">target item no.</param> 
    [Obsolete('Should be replaced by the new implementation (V16) of price calculation.', '16.0')]
    local procedure DeleteItemVariantData(CopyItemBuffer_PT: Record "Copy Item Buffer"; SourceItem_PT: Record Item; var TargetItem_PT: Record Item)
    var
        ItemVariant_LT: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        SalesLineDiscount: Record "Sales Line Discount";
        PurchasePrice: Record "Purchase Price";
        PurchLineDiscount: Record "Purchase Line Discount";
    begin
        if not CopyItemBuffer_PT."Item Variants" or (not CopyItemBuffer_PT."BET FN Copy Selected Variants") then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", SourceItem_PT."No.");
        if ItemVariant_LT.FindSet(true, false) then
            repeat
                if CopyItemBuffer_PT."Sales Prices" then begin
                    SalesPrice.Reset();
                    SalesPrice.SetRange("Item No.", TargetItem_PT."No.");
                    SalesPrice.SetRange("Variant Code", ItemVariant_LT.Code);
                    SalesPrice.LockTable();
                    if not SalesPrice.IsEmpty() then
                        SalesPrice.DeleteAll();
                end;
                if CopyItemBuffer_PT."Sales Line Discounts" then begin
                    SalesLineDiscount.Reset();
                    SalesLineDiscount.SetRange(Type, SalesLineDiscount.Type::Item);
                    SalesLineDiscount.SetRange(Code, TargetItem_PT."No.");
                    SalesLineDiscount.SetRange("Variant Code", ItemVariant_LT.Code);
                    SalesLineDiscount.LockTable();
                    if not SalesLineDiscount.IsEmpty() then
                        SalesLineDiscount.DeleteAll();
                end;
                if CopyItemBuffer_PT."Purchase Prices" then begin
                    PurchasePrice.Reset();
                    PurchasePrice.SetRange("Item No.", TargetItem_PT."No.");
                    PurchasePrice.SetRange("Variant Code", ItemVariant_LT.Code);
                    PurchasePrice.LockTable();
                    if not PurchasePrice.IsEmpty() then
                        PurchasePrice.DeleteAll();
                end;
                if CopyItemBuffer_PT."Purchase Line Discounts" then begin
                    PurchLineDiscount.Reset();
                    PurchLineDiscount.SetRange("Item No.", TargetItem_PT."No.");
                    PurchLineDiscount.SetRange("Variant Code", ItemVariant_LT.Code);
                    PurchLineDiscount.LockTable();
                    if not PurchLineDiscount.IsEmpty() then
                        PurchLineDiscount.DeleteAll();
                end;
            until ItemVariant_LT.Next() = 0;
    end;

    /// <summary>
    /// Use ingredient no. series if the source item is an ingredient.
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    procedure SetIngredientNoSeries(var CopyItemBuffer_PT: Record "Copy Item Buffer")
    var
        Item_LT: Record Item;
        PDMSetup_LT: Record "BET FN PDM Setup";
        NoSeriesRelationship_LT: Record "No. Series Relationship";
        InventorySetup_LT: Record "Inventory Setup";
    begin
        Item_LT.Get(CopyItemBuffer_PT."Source Item No.");
        if Item_LT."BET FN Ingredient" then begin
            PDMSetup_LT.Get();
            if PDMSetup_LT.Ingredients <> '' then begin
                // Relationship must exist
                InventorySetup_LT.Get();
                NoSeriesRelationship_LT.Reset();
                NoSeriesRelationship_LT.SetRange(Code, InventorySetup_LT."Item Nos.");
                NoSeriesRelationship_LT.SetRange("Series Code", PDMSetup_LT.Ingredients);
                if not NoSeriesRelationship_LT.IsEmpty() then begin
                    InventorySetup_LT.Get();
                    CopyItemBuffer_PT."Target No. Series" := PDMSetup_LT.Ingredients;
                    CopyItemBuffer_PT.Modify();
                end;
            end;
        end;
    end;

}
