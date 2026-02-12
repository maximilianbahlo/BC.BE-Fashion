/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138731 "BET FN Item Variant Functions"
{
    Access = Public;
    Permissions = tabledata "BOM Component" = r,
                      tabledata "Item" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Production BOM Line" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r;

    /// <summary>
    /// CheckAttribChangeOK_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <returns>Return variable Empty of type Boolean.</returns>
    procedure CheckAttribChangeOK_FN(var ItemVariant_PT: Record "Item Variant") Empty: Boolean
    var
        BOMComponent_LT: Record "BOM Component";
        ItemJourn_LT: Record "Item Journal Line";
        ItemEntry_LT: Record "Item Ledger Entry";
        OrderLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
    begin
        Empty := true;
        ItemEntry_LT.Reset();
        ItemEntry_LT.SetCurrentKey("Item No.", "Variant Code");
        ItemEntry_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        ItemEntry_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        if not ItemEntry_LT.IsEmpty() then
            Empty := false;
        if Empty then begin
            ItemJourn_LT.Reset();
            ItemJourn_LT.SetCurrentKey("Item No.", "Variant Code");
            ItemJourn_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
            ItemJourn_LT.SetRange("Variant Code", ItemVariant_PT.Code);
            if not ItemJourn_LT.IsEmpty() then
                Empty := false;
        end;
        if Empty then begin
            OrderLine_LT.Reset();
            OrderLine_LT.SetCurrentKey("No.", "Variant Code");
            OrderLine_LT.SetRange(Type, OrderLine_LT.Type::Item);
            OrderLine_LT.SetRange("No.", ItemVariant_PT."Item No.");
            OrderLine_LT.SetRange("Variant Code", ItemVariant_PT.Code);
            if not OrderLine_LT.IsEmpty() then
                Empty := false;
        end;
        if Empty then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("No.", "Variant Code");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", ItemVariant_PT."Item No.");
            SalesLine_LT.SetRange("Variant Code", ItemVariant_PT.Code);
            if not SalesLine_LT.IsEmpty() then
                Empty := false;
        end;
        if Empty then begin
            BOMComponent_LT.Reset();
            BOMComponent_LT.SetCurrentKey("Parent Item No.", "BET FN Parent Variant Code");
            BOMComponent_LT.SetRange("Parent Item No.", ItemVariant_PT."Item No.");
            BOMComponent_LT.SetRange("BET FN Parent Variant Code", ItemVariant_PT.Code);
            if not BOMComponent_LT.IsEmpty() then
                Empty := false;
        end;
        if Empty then begin
            BOMComponent_LT.Reset();
            BOMComponent_LT.SetCurrentKey(Type, "No.", "Variant Code");
            BOMComponent_LT.SetRange(Type, BOMComponent_LT.Type::Item);
            BOMComponent_LT.SetRange("No.", ItemVariant_PT."Item No.");
            BOMComponent_LT.SetRange("Variant Code", ItemVariant_PT.Code);
            if not BOMComponent_LT.IsEmpty() then
                Empty := false;
        end;

        exit(Empty);
    end;

    /// <summary>
    /// CheckAttributHasVariant_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    procedure CheckAttributHasVariant_FN(var ItemVariant_PT: Record "Item Variant")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        VariantAlreadyExistsErr: Label 'Variant already exists for %1 %2 %3 %4 %5 %6 %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        // Check if variant for size run, size and colour is already existing.
        Item_LT.Get(ItemVariant_PT."Item No.");
        if Item_LT."BET FN Ident Nos Type Enum" = Item_LT."BET FN Ident Nos Type Enum"::Default then
            exit;

        if not BETFNFashionSetup.Get() or not BETFNFashionSetup."Use FN Item Variant" then
            exit;

        ItemVariant_LT.SetCurrentKey("Item No.");
        ItemVariant_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        ItemVariant_LT.SetFilter(Code, '<>%1', ItemVariant_PT.Code);
        ItemVariant_LT.SetRange("BET FN Colour", ItemVariant_PT."BET FN Colour");
        ItemVariant_LT.SetRange("BET FN Size Run", ItemVariant_PT."BET FN Size Run");
        ItemVariant_LT.SetRange("BET FN Size", ItemVariant_PT."BET FN Size");
        if not ItemVariant_LT.IsEmpty() then
            Error(VariantAlreadyExistsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.", ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
            ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour", ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size");
    end;

    /// <summary>
    /// CheckIfDeletionIsAllowed.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    procedure CheckIfDeletionIsAllowed(var ItemVariant_PT: Record "Item Variant")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // Übernommen aus TAB5401
        RecRefToCheck_LTR.GetTable(ItemVariant_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    /// <summary>
    /// CheckIfProdBomLineExists_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    procedure CheckIfProdBomLineExists_FN(var ItemVariant_PT: Record "Item Variant")
    var
        ProdBOMLine_LT: Record "Production BOM Line";
        VariantCodeInUseErr: Label 'You cannot delete item variant %1 because there is at least one %2 that includes this Variant Code.', Comment = '%1 %2';
    begin
        // Übernommen aus TAB5401
        // Check If Prod Bom Line exists
        ProdBOMLine_LT.Reset();
        ProdBOMLine_LT.SetCurrentKey("BET FN Model No");
        ProdBOMLine_LT.SetRange(Type, ProdBOMLine_LT.Type::Item);
        ProdBOMLine_LT.SetRange("BET FN Model No", ItemVariant_PT."Item No.");
        ProdBOMLine_LT.SetRange("BET FN Model Variant", ItemVariant_PT.Code);
        if not ProdBOMLine_LT.IsEmpty() then
            Error(VariantCodeInUseErr, ItemVariant_PT.Code, ProdBOMLine_LT.TableCaption());

    end;

    /// <summary>
    /// RenameIsNotAllowed.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    procedure RenameIsNotAllowed(var ItemVariant_PT: Record "Item Variant")
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        // Rename not allowed
        Error(RenameNotAllowedErr);
    end;
}

