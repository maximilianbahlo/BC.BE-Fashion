/// <summary>
/// Codeunit contains additional functions for Cronus codeunit 730 "BET FN Copy Item".
/// [copy-item]
/// Modules: [fashion-documents]
/// </summary>
#pragma warning disable AA0215
codeunit 5079222 "BET FN Copy Item Mgt"
#pragma warning restore AA0215
{
    Access = Public;
    Permissions = tabledata "BET FN Advanced Text Mgt Hdr" = ri,
                      tabledata "BET FN Advanced Text Mgt Ln" = ri,
                      tabledata "BET FN Colour Position" = ri,
                      tabledata "BET FN Colour Position Matrix" = ri,
                      tabledata "BET FN Colours Assigned" = ri,
#pragma warning disable AL0432
                      tabledata "BET FN Model Procedure Line" = ri,
#pragma warning restore AL0432
                      tabledata "BET FN Model Property" = ri,
                      tabledata "BET FN PDM Setup" = r,
#pragma warning disable AL0432
                      tabledata "BET FN Process Chain Header" = ri,
#pragma warning restore AL0432
                      tabledata "BET FN Size Runs Assigned" = ri,
                      tabledata "BET FN Value Added Serv. Ass." = ri,
                      tabledata "BET FN Washing Labels Assigned" = ri,
                      tabledata "Copy Item Buffer" = rim,
                      tabledata "Inventory Setup" = r,
                      tabledata "Item" = rm,
                      tabledata "Item Variant" = ri,
                      tabledata "Item Reference" = ri,
                      tabledata "No. Series Relationship" = r,
                      tabledata "Price List Line" = rd;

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
    begin
        if CopyItemBuffer."BET FN Copy Only Colours" then begin
            BETFNColoursAssigned.Reset();
            BETFNColoursAssigned.SetRange("Item No.", SourceItem."No.");
            if BETFNColoursAssigned.FindSet(true) then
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
        if CopyItemBuffer."BET FN Copy Fashion Documents" then
            BETFNFashionDocumentMgt.CopyDocumentsEx(
                Database::Item, SourceItem.SystemId,
                Database::Item, TargetItem.SystemId,
                false
            );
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
        TempBETFNColoursAssignedBuffer: Record "BET FN Colours Assigned" temporary;
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        NoVariantsSelErr: Label 'No item variants where selected.', Comment = '%1 %2';
    begin
        IsHandled := true;

        if not CopyItemBuffer."Item Variants" and not CopyItemBuffer."BET FN Copy Selected Variants" then
            exit;

        CopySizeRunsAssigned(FromItemNo, ToItemNo);

        if CopyItemBuffer."BET FN Copy Only Colours" then
            exit;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", FromItemNo);

        if (CopyItemBuffer."BET FN Copy Selected Variants") and (CopyItemBuffer."BET FN Selected Variants Fltr" = '') then
            Error(NoVariantsSelErr);

        if (CopyItemBuffer."BET FN Copy Selected Variants") and (CopyItemBuffer."BET FN Selected Variants Fltr" <> '') then
            ItemVariant.SetFilter(Code, CopyItemBuffer."BET FN Selected Variants Fltr");

        if ItemVariant.FindSet(true) then
            repeat
                // copy assigned colour for variant
                if not TempBETFNColoursAssignedBuffer.Get(ToItemNo, ItemVariant."BET FN Colour") then begin
                    TempBETFNColoursAssignedBuffer.Init();
                    TempBETFNColoursAssignedBuffer."Item No." := ToItemNo;
                    TempBETFNColoursAssignedBuffer."Colour Code" := ItemVariant."BET FN Colour";
                    TempBETFNColoursAssignedBuffer.Insert();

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
    procedure DeleteItemVariantPrices2(CopyItemBuffer: Record "Copy Item Buffer"; FromItemNo: Code[20]; ToItemNo: Code[20])
    var
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        PriceListLine: Record "Price List Line";
    begin
        if not CopyItemBuffer."BET FN Copy Selected Variants" then
            exit;

        if not (CopyItemBuffer."Sales Prices" or CopyItemBuffer."Sales Line Discounts" or CopyItemBuffer."Purchase Prices" or CopyItemBuffer."Purchase Line Discounts") then
            exit;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", FromItemNo);
        if ItemVariant.FindSet(true) then
            repeat
                // Check if target item variant exists
                ItemVariant2.Reset();
                ItemVariant2.SetRange("Item No.", ToItemNo);
                ItemVariant2.SetRange("Code", ItemVariant."Code");
                if ItemVariant2.IsEmpty() then begin
                    PriceListLine.Reset();
                    PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
                    PriceListLine.SetRange("Asset No.", ToItemNo);
                    PriceListLine.SetRange("Variant Code", ItemVariant."Code");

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
        PDMSetup: Record "BET FN PDM Setup";
        InventorySetup: Record "Inventory Setup";
        Item: Record Item;
        NoSeriesRelationship: Record "No. Series Relationship";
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
    /// <param name="BETFNColoursAssigned">source record</param>
    /// <param name="BETFNColoursAssigned2">target record</param>
    local procedure CopyFashionDocumentsForColourAssigned(CopyItemBuffer: Record "Copy Item Buffer"; BETFNColoursAssigned: Record "BET FN Colours Assigned"; BETFNColoursAssigned2: Record "BET FN Colours Assigned")
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
    begin
        if CopyItemBuffer."BET FN Copy Fashion Documents" then
            BETFNFashionDocumentMgt.CopyDocumentsEx(
                Database::"BET FN Colours Assigned", BETFNColoursAssigned.SystemId,
                Database::"BET FN Colours Assigned", BETFNColoursAssigned2.SystemId,
                false
            );
    end;

    /// <summary>
    /// Copy the assigned size runs to the target item.
    /// </summary>
    /// <param name="CopyItemBuffer">buffer table from page copy item</param>
    /// <param name="FromItemNo">source item</param>
    /// <param name="ToItemNo">target item</param>
    local procedure CopySizeRunsAssigned(FromItemNo: Code[20]; ToItemNo: Code[20])
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsAssigned2: Record "BET FN Size Runs Assigned";
    begin
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", FromItemNo);
        if BETFNSizeRunsAssigned.FindSet(true) then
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
        if BETFNWashingLabelsAssignedSource.FindSet(true) then
            repeat
                BETFNWashingLabelsAssignedTarget.Init();
                BETFNWashingLabelsAssignedTarget := BETFNWashingLabelsAssignedSource;
                BETFNWashingLabelsAssignedTarget."Item No." := TargetItem."No.";
                BETFNWashingLabelsAssignedTarget.Insert(true);
            until BETFNWashingLabelsAssignedSource.Next() = 0;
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
        if BETFNModelPropertySource.FindSet(true) then
            repeat
                BETFNModelPropertyTarget.Init();
                BETFNModelPropertyTarget := BETFNModelPropertySource;
                BETFNModelPropertyTarget."Item No." := TargetItem."No.";
                BETFNModelPropertyTarget.Insert(true);
            until BETFNModelPropertySource.Next() = 0;
    end;

    /// <summary>
    /// Copy Process Chain Header and Lines from source item to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table form page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    [Obsolete('#37157 Pending removal - Moved To ProcessChain', '26.0')]
    procedure CopyProcessChain(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; TargetItem: Record Item)
    var
        BETFNProcessChainHdrSource: Record "Process Chain Hdr";
        BETFNProcessChainHdrTarget: Record "Process Chain Hdr";
    begin
        if not CopyItemBuffer."BET FN Copy Process Chain" then
            exit;

        BETFNProcessChainHdrSource.Reset();
        BETFNProcessChainHdrSource.SetRange("Source Type", Database::Item);
        BETFNProcessChainHdrSource.SetRange("Source No.", SourceItem."No.");
        if BETFNProcessChainHdrSource.FindSet(true) then
            repeat
                BETFNProcessChainHdrTarget.Init();
                ;
                BETFNProcessChainHdrTarget := BETFNProcessChainHdrSource;
                BETFNProcessChainHdrTarget."No." := '';
                BETFNProcessChainHdrTarget."Source No." := TargetItem."No.";
                BETFNProcessChainHdrTarget.Insert(true);
#pragma warning disable AL0432
                CopyProcessChainDocumenLines(BETFNProcessChainHdrSource, BETFNProcessChainHdrTarget);
#pragma warning restore AL0432
            until BETFNProcessChainHdrSource.Next() = 0;
    end;

    /// <summary>
    /// Copy Model Procedure Lines from source item to target item.
    /// </summary>
    /// <param name="SourceBETFNProcessChainHeader">Source Process Chain Header</param>
    /// <param name="TargetBETFNProcessChainHeader">Target Process Chain Header</param>

#pragma warning disable AL0432
    [Obsolete('#37157 Pending removal - Moved To ProcessChain', '26.0')]
    local procedure CopyModelProcedureLines(SourceBETFNProcessChainHeader: Record "BET FN Process Chain Header"; TargetBETFNProcessChainHeader: Record "BET FN Process Chain Header")
    var
        BETFNModelProcedureLineSource: Record "BET FN Model Procedure Line";
        BETFNModelProcedureLineTarget: Record "BET FN Model Procedure Line";
    begin
        BETFNModelProcedureLineSource.Reset();
        BETFNModelProcedureLineSource.SetRange("Process Chain No.", SourceBETFNProcessChainHeader."No.");
        BETFNModelProcedureLineSource.SetRange("Item No.", SourceBETFNProcessChainHeader."Item No.");
        if BETFNModelProcedureLineSource.FindSet(true) then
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
#pragma warning restore AL0432

    [Obsolete('#37157 Pending removal - Moved To ProcessChain', '26.0')]
    local procedure CopyProcessChainDocumenLines(BETFNProcessChainHdrSource: Record "Process Chain Hdr"; BETFNProcessChainHdrTarget: Record "Process Chain Hdr")
    var
        BETFNProcessChainLnSource: Record "Process Chain Ln";
        BETFNProcessChainLnTarget: Record "Process Chain Ln";
    begin
        BETFNProcessChainLnSource.Reset();
        BETFNProcessChainLnSource.SetRange("Document No.", BETFNProcessChainHdrSource."No.");
        if BETFNProcessChainLnSource.FindSet(true) then
            repeat
                BETFNProcessChainLnTarget.Init();
                BETFNProcessChainLnTarget := BETFNProcessChainLnSource;
                BETFNProcessChainLnTarget."Document No." := BETFNProcessChainHdrTarget."No.";
                BETFNProcessChainLnTarget."Confirmed Date" := 0D;
                BETFNProcessChainLnTarget."Due Date" := 0D;
                BETFNProcessChainLnTarget."Start Date" := 0D;
                BETFNProcessChainLnTarget.Status := BETFNProcessChainLnTarget.Status::Open;
                BETFNProcessChainLnTarget.Insert(true);
            until BETFNProcessChainLnSource.Next() = 0;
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
        if BETFNColourPositionMatrixSource.FindSet(true) then
            repeat
                if BETFNColoursAssigned.Get(TargetItem."No.", BETFNColourPositionMatrixSource.Colour) then begin
                    BETFNColourPositionMatrixTarget.Init();
                    BETFNColourPositionMatrixTarget := BETFNColourPositionMatrixSource;
                    BETFNColourPositionMatrixTarget.Validate("Item No.", TargetItem."No.");
                    BETFNColourPositionMatrixTarget.Insert(true);
                end;
            until BETFNColourPositionMatrixSource.Next() = 0;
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
        if BETFNColourPositionSource.FindSet(true) then
            repeat
                BETFNColourPositionTarget.Init();
                BETFNColourPositionTarget := BETFNColourPositionSource;
                BETFNColourPositionTarget."Item No." := TargetItem."No.";
                BETFNColourPositionTarget.Insert(true);
            until BETFNColourPositionSource.Next() = 0;
    end;

    /// <summary>
    /// Copy Advanced Item Texts from source to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    procedure CopyAdvancedTexts(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; TargetItem: Record Item)
    var
        FromAdvancedTextHeader: Record "BET FN Advanced Text Mgt Hdr";
        FromAdvancedTextLine: Record "BET FN Advanced Text Mgt Ln";
        ToAdvancedTextHeader: Record "BET FN Advanced Text Mgt Hdr";
        ToAdvancedTextLine: Record "BET FN Advanced Text Mgt Ln";
    begin
        if not CopyItemBuffer."BET FN Copy Advanced Texts" then
            exit;

        FromAdvancedTextHeader.Reset();
        FromAdvancedTextHeader.SetRange("Source Table", Database::Item);
        FromAdvancedTextHeader.SetRange("Source Field 1", SourceItem."No.");
        if FromAdvancedTextHeader.FindSet() then
            repeat
                ToAdvancedTextHeader.Init();
                ToAdvancedTextHeader := FromAdvancedTextHeader;
                ToAdvancedTextHeader."Entry No." := 0;
                ToAdvancedTextHeader."Source Field 1" := TargetItem."No.";
                ToAdvancedTextHeader.Insert(true);

                FromAdvancedTextLine.Reset();
                FromAdvancedTextLine.SetRange("Advanced Text Mgt. No.", FromAdvancedTextHeader."Entry No.");
                if FromAdvancedTextLine.FindSet() then
                    repeat
                        ToAdvancedTextLine.Init();
                        ToAdvancedTextLine := FromAdvancedTextLine;
                        ToAdvancedTextLine."Advanced Text Mgt. No." := ToAdvancedTextHeader."Entry No.";
                        ToAdvancedTextLine.Insert(true);
                    until FromAdvancedTextLine.Next() = 0;
            until FromAdvancedTextHeader.Next() = 0;
    end;

    /// <summary>
    /// Copy Value Added Services from source to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    procedure CopyValueAddedServices(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; TargetItem: Record Item)
    var
        FromValueAddedService: Record "BET FN Value Added Serv. Ass.";
        ToValueAddedService: Record "BET FN Value Added Serv. Ass.";
    begin
        if not CopyItemBuffer."BET FN Copy Value Add Services" then
            exit;

        FromValueAddedService.Reset();
        FromValueAddedService.SetCurrentKey("Source Table", "Source SystemId");
        FromValueAddedService.SetRange("Source Table", Database::Item);
        FromValueAddedService.SetRange("Source SystemId", SourceItem.SystemId);
        if FromValueAddedService.FindSet() then
            repeat
                ToValueAddedService.Init();
                ToValueAddedService := FromValueAddedService;
                ToValueAddedService."Entry No." := 0;
                ToValueAddedService."Source SystemId" := TargetItem.SystemId;
                ToValueAddedService.Insert(true);
            until FromValueAddedService.Next() = 0;
    end;

    /// <summary>
    /// Copy Item References (without GTIN) from source to target item.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    /// <param name="SourceItem">Source item</param>
    /// <param name="TargetItem">Target item</param>
    internal procedure CopyItemReferences(var CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; var TargetItem: Record Item)
    var
        FromItemReference: Record "Item Reference";
        ToItemReference: Record "Item Reference";
    begin
        if not CopyItemBuffer."BET FN Copy Item References" then
            exit;

        FromItemReference.Reset();
        FromItemReference.SetRange("Item No.", SourceItem."No.");
        FromItemReference.SetFilter("Reference Type", '<>%1&<>%2', FromItemReference."Reference Type"::"BET FN GTIN",
                                                                   FromItemReference."Reference Type"::"BET FN Lot GTIN");
        if FromItemReference.FindSet() then
            repeat
                ToItemReference.Init();
                ToItemReference := FromItemReference;
                ToItemReference."Item No." := TargetItem."No.";
                ToItemReference.Insert();
            until FromItemReference.Next() = 0;
    end;

    /// <summary>
    /// Exchange copy of Item References from standard to FN behavior.
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    internal procedure SwitchCopyItemReferences(var CopyItemBuffer: Record "Copy Item Buffer")
    begin
        if CopyItemBuffer."Item References" then begin
            CopyItemBuffer."Item References" := false;
            CopyItemBuffer."BET FN Copy Item References" := true;
        end;
    end;

    /// <summary>
    /// Set copy all information for FN data
    /// </summary>
    /// <param name="CopyItemBuffer">Buffer table from page copy item.</param>
    /// <param name="ShouldCopyAllInfo">Indicates whether all information should be copied.</param>
    internal procedure ValidateShouldCopyAllInformation_FN(var CopyItemBuffer: Record "Copy Item Buffer"; ShouldCopyAllInfo: Boolean)
    begin
        if ShouldCopyAllInfo then begin
            CopyItemBuffer."BET FN Copy Only Colours" := false;
            CopyItemBuffer."BET FN Copy Selected Variants" := false;
            CopyItemBuffer."BET FN Selected Variants Fltr" := '';
        end;

        CopyItemBuffer."BET FN Copy Fashion Documents" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Washing Labels" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Model Property" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Process Chain" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Colour Matrix" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Colour Position" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Advanced Texts" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Value Add Services" := ShouldCopyAllInfo;
        CopyItemBuffer."BET FN Copy Item References" := ShouldCopyAllInfo;
        CopyItemBuffer.Modify();
    end;

}
