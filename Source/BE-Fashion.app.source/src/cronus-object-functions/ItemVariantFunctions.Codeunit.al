codeunit 5138731 "Item Variant Functions"
{
    // beterna CLI 05.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktionen aus TAB5401 "Item Variant" ausgelagert:
    //                                                                 - CheckAttribChangeOK_FN
    //                                                                 - CheckAttributHasVariant_FN
    // beterna KWE 16.08.2019 - Fkt. "OnBeforeInsert_FN", "OnBeforeModify_FN", "OnBeforeDelete_FN", "OnAfterDelete_FN"
    //                          "OnBeforeRename_FN" aus TAB5401 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckAttribChangeOK_FN(var ItemVariant_PT: Record "Item Variant") Empty: Boolean
    var
        ItemEntry_LT: Record "Item Ledger Entry";
        ItemJourn_LT: Record "Item Journal Line";
        OrderLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        BOMComponent_LT: Record "BOM Component";
    begin
        // beterna CLI 05.08.19 aus TAB5401 Item Variant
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
            BOMComponent_LT.SetCurrentKey("Parent Item No.", "Parent Variant Code");
            BOMComponent_LT.SetRange("Parent Item No.", ItemVariant_PT."Item No.");
            BOMComponent_LT.SetRange("Parent Variant Code", ItemVariant_PT.Code);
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

    [Scope('OnPrem')]
    procedure CheckAttributHasVariant_FN(var ItemVariant_PT: Record "Item Variant")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        VariantAlreadyExistsErr: Label 'Variant already exists for %1 %2 %3 %4 %5 %6 %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        // beterna CLI 05.08.19 aus TAB5401 Item Variant
        // Check if variant for size run, size and colour is already existing.
        Item_LT.Get(ItemVariant_PT."Item No.");
        if Item_LT."Ident Numbers Type" = Item_LT."Ident Numbers Type"::Default then
            exit;

        ItemVariant_LT.SetCurrentKey("Item No.");
        ItemVariant_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        ItemVariant_LT.SetFilter(Code, '<>%1', ItemVariant_PT.Code);
        ItemVariant_LT.SetRange(Colour, ItemVariant_PT.Colour);
        ItemVariant_LT.SetRange("Size Run", ItemVariant_PT."Size Run");
        ItemVariant_LT.SetRange(Size, ItemVariant_PT.Size);
        if not ItemVariant_LT.IsEmpty() then
            Error(VariantAlreadyExistsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.", ItemVariant_PT.FieldCaption("Size Run"), ItemVariant_PT."Size Run",
              ItemVariant_PT.FieldCaption(Colour), ItemVariant_PT.Colour, ItemVariant_PT.FieldCaption(Size), ItemVariant_PT.Size);
    end;

    [Scope('OnPrem')]
    procedure CheckIfDeletionIsAllowed(var ItemVariant_PT: Record "Item Variant")
    var
        FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB5401
        RecRefToCheck_LTR.GetTable(ItemVariant_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    [Scope('OnPrem')]
    procedure CheckIfProdBomLineExists_FN(var ItemVariant_PT: Record "Item Variant")
    var
        ProdBOMLine_LT: Record "Production BOM Line";
        VariantCodeInUseErr: Label 'You cannot delete item variant %1 because there is at least one %2 that includes this Variant Code.', Comment = '%1 %2';
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB5401
        // Check If Prod Bom Line exists
        with ItemVariant_PT do begin
            ProdBOMLine_LT.Reset();
            ProdBOMLine_LT.SetCurrentKey("Model No.");
            ProdBOMLine_LT.SetRange(Type, ProdBOMLine_LT.Type::Item);
            ProdBOMLine_LT.SetRange("Model No.", "Item No.");
            ProdBOMLine_LT.SetRange("Model Variant", Code);
            if not ProdBOMLine_LT.IsEmpty() then
                Error(VariantCodeInUseErr, Code, ProdBOMLine_LT.TableCaption());
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteKeepInStockQuantities(var ItemVariant_PT: Record "Item Variant")
    var
        KeepInStockQuantities_LT: Record "Keep in Stock Quantities";
    begin
        // beterna KWE 16.08.2019
        // Delete keep in stock quantities for item variant
        with ItemVariant_PT do begin
            KeepInStockQuantities_LT.Reset();
            KeepInStockQuantities_LT.SetCurrentKey("Variant Code", "Item No.");
            KeepInStockQuantities_LT.SetRange("Variant Code", Code);
            KeepInStockQuantities_LT.SetRange("Item No.", "Item No.");
            if not KeepInStockQuantities_LT.IsEmpty() then
                KeepInStockQuantities_LT.DeleteAll();
        end;
    end;

    [Scope('OnPrem')]
    procedure RenameIsNotAllowed(var ItemVariant_PT: Record "Item Variant")
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        // beterna KWE 16.08.2019
        // Rename not allowed
        Error(RenameNotAllowedErr);
    end;
}

