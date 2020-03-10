codeunit 5232564 "Item Copy Functions"
{
    // beterna CLI 28.10.19 Objekt angelegt, Code-Isolierung: - FN-Code aus REP11511 "Copy Item" ausgelagert

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterCopyItem_FN(var SourceItem_PT: Record Item; var TargetItem_PT: Record Item; CopyFashionDoc_P: Boolean; CopyOnlyColours_P: Boolean)
    begin
        // beterna CLI 28.10.19
        if not TargetItem_PT.IsTemporary() then begin
            HandleNewItem_FN(SourceItem_PT, TargetItem_PT);
            CopyItemFashionDocs_FN(SourceItem_PT, TargetItem_PT, CopyFashionDoc_P);
            CopyItemColoursAssigned_FN(SourceItem_PT."No.", TargetItem_PT."No.", CopyOnlyColours_P);
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeSetTargetItemNo_FN(var NewNoSeries_P: Code[20]; NewItemNo_P: Code[20]; SourceItem_PT: Record Item)
    var
        PDMSetup_LT: Record "PDM Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        // beterna CLI 29.10.19 aus Report 11511 Fkt.
        // BEDAV TK 13.05.16 Ticket 571
        if NewItemNo_P = '' then
            if SourceItem_PT.Ingredient and
               (NewNoSeries_P = '') and
               PDMSetup_LT.Get() and
               (PDMSetup_LT.Ingredients <> '')
               then begin
                NoSeriesMgt_LC.TestSeries(PDMSetup_LT.Ingredients, PDMSetup_LT.Ingredients);
                NewNoSeries_P := PDMSetup_LT.Ingredients;
            end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeCopyVariants_FN(FromItemNo_P: Code[20]; ToItemNo_P: Code[20]; CopyVariants_P: Boolean; CopySelectVariants_P: Boolean; CopyOnlyColours_P: Boolean; var IsHandled_P: Boolean);
    var
        ItemVariant_LT: Record "Item Variant";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        ColoursAssigned_LT: Record "Colours Assigned";
        ItemCopy_LR: Report "Item Copy";
        TextItemVariantsLbl: Label 'Item variants';
    begin
        // beterna CLI 29.10.19 aus Fkt. CopyItemVariants
        if not CopyVariants_P and not CopySelectVariants_P then begin // Fashion and not CopySelectVariants_G       
            IsHandled_P := true;
            exit;
        end;

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", FromItemNo_P);
        if SizeRunsAssigned_LT.Find('-') then
            repeat
                SizeRunsAssigned_LT."Item No." := ToItemNo_P;
                SizeRunsAssigned_LT.Insert();
                SizeRunsAssigned_LT."Item No." := FromItemNo_P;
            until SizeRunsAssigned_LT.Next() = 0;

        ItemVariant_LT.SetRange("Item No.", FromItemNo_P);

        if CopySelectVariants_P then
            ItemVariant_LT.SetRange(Selected, true);

        if ItemVariant_LT.FindSet() then begin
            ItemCopy_LR.InitDialog(TextItemVariantsLbl);
            repeat
                if not ColoursAssigned_LT.Get(ToItemNo_P, ItemVariant_LT.Colour) then begin
                    ColoursAssigned_LT.Get(FromItemNo_P, ItemVariant_LT.Colour);
                    ColoursAssigned_LT."Item No." := ToItemNo_P;
                    ColoursAssigned_LT.Insert();
                    ColoursAssigned_LT.Validate("RGB Value");  // BEDAV USC 08.06.16
                    ColoursAssigned_LT.Modify();  // BEDAV USC 08.06.16
                end;
                ItemVariant_LT."Item No." := ToItemNo_P;
                ItemVariant_LT.Insert();
                ItemVariant_LT."Item No." := FromItemNo_P;
                ItemCopy_LR.UpdateDialog();
            until ItemVariant_LT.Next() = 0;
            if CopySelectVariants_P then begin
                ItemVariant_LT.SetFilter("Item No.", '%1|%2', FromItemNo_P, ToItemNo_P);
                ItemVariant_LT.ModifyAll(Selected, false);
            end;
            ItemCopy_LR.EndDialog();

            // BEDAV DAN 22.11.16 Farben anlegen, wenn keine Varianten existieren..
            if CopyVariants_P and not CopyOnlyColours_P then
                CopyItemColoursAssigned_FN(FromItemNo_P, ToItemNo_P, CopyOnlyColours_P);  // beterna USC 12.07.18
            //..BEDAV DAN 22.11.16
        end;
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnCopyItemSalesPrice_FN(var SalesPrice_PT: Record "Sales Price"; FromItemNo_P: Code[20]; ToItemNo_P: Code[20]; var IsHandled_P: Boolean)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 29.10.19
        if SalesPrice_PT."Variant Code" <> '' then
            if ItemVariant_LT.Get(FromItemNo_P, SalesPrice_PT."Variant Code") then begin
                SalesPrice_PT."Item No." := ToItemNo_P;
                SalesPrice_PT.Insert();
                SalesPrice_PT."Item No." := FromItemNo_P;
                IsHandled_P := true;
            end;
    end;

    [Scope('OnPrem')]
    procedure OnCopySalesLineDiscounts_FN(var SalesLineDiscount_PT: Record "Sales Line Discount"; FromItemNo_P: Code[20]; ToItemNo_P: Code[20]; var IsHandled_P: Boolean)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 29.10.19
        if SalesLineDiscount_PT."Variant Code" <> '' then
            if ItemVariant_LT.Get(FromItemNo_P, SalesLineDiscount_PT."Variant Code") then begin
                SalesLineDiscount_PT.Code := ToItemNo_P;
                SalesLineDiscount_PT.Insert();
                SalesLineDiscount_PT.Code := FromItemNo_P;
                IsHandled_P := true;
            end;
    end;

    [Scope('OnPrem')]
    procedure OnCopyPurchasePrices_FN(var PurchasePrice_PT: Record "Purchase Price"; FromItemNo_P: Code[20]; ToItemNo_P: Code[20]; var IsHandled_P: Boolean)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 30.10.19
        if PurchasePrice_PT."Variant Code" <> '' then
            if ItemVariant_LT.Get(FromItemNo_P, PurchasePrice_PT."Variant Code") then begin
                PurchasePrice_PT."Item No." := ToItemNo_P;
                PurchasePrice_PT.Insert();
                PurchasePrice_PT."Item No." := FromItemNo_P;
                IsHandled_P := true;
            end;
    end;

    [Scope('OnPrem')]
    procedure OnCopyPurchaseLineDiscounts_FN(var PurchLineDiscount_PT: Record "Purchase Line Discount"; FromItemNo_P: Code[20]; ToItemNo_P: Code[20]; var IsHandled_P: Boolean)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 30.10.19
        if PurchLineDiscount_PT."Variant Code" <> '' then
            if ItemVariant_LT.Get(FromItemNo_P, PurchLineDiscount_PT."Variant Code") then begin
                PurchLineDiscount_PT."Item No." := ToItemNo_P;
                PurchLineDiscount_PT.Insert();
                PurchLineDiscount_PT."Item No." := FromItemNo_P;
                IsHandled_P := true;
            end;
    end;

    local procedure HandleNewItem_FN(var SourceItem_PT: Record Item; var TargetItem_PT: Record Item)
    begin
        // beterna CLI 28.10.19
        TargetItem_PT."To Correct" := false;
        TargetItem_PT."No. 2" := '';
        TargetItem_PT.Modify();
    end;

    local procedure CopyItemFashionDocs_FN(SourceItem_PT: Record Item; TargetItem_PT: Record Item; CopyFashionDoc_P: Boolean)
    var
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
    begin
        // beterna CLI 28.10.19
        if CopyFashionDoc_P then
            //BEDAV DAN 18.11.16 komplette Ersetzung durch eigene Funktion für Kopieren externer Dokumente
            FashionDocumentMgt_LC.CopyFashionDocuments(Database::Item, SourceItem_PT."No.", '', '', '',
                                                       Database::Item, TargetItem_PT."No.", '', '', '',
                                                       false, true);
    end;

    local procedure CopyItemColoursAssigned_FN(SourceItemNo_P: Code[20]; TargetItemNo_P: Code[20]; CopyOnlyColours_P: Boolean)
    var
        ColoursAssigned_LT: Record "Colours Assigned";
    begin
        // beterna CLI 28.10.19
        if CopyOnlyColours_P then begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", SourceItemNo_P);
            if ColoursAssigned_LT.Find('-') then
                repeat
                    ColoursAssigned_LT."Item No." := TargetItemNo_P;
                    ColoursAssigned_LT.Insert();
                    ColoursAssigned_LT.Validate("RGB Value");  // BEDAV USC 08.06.16
                    ColoursAssigned_LT.Modify();  // BEDAV USC 08.06.16
                    ColoursAssigned_LT."Item No." := SourceItemNo_P;
                until ColoursAssigned_LT.Next() = 0;
        end;
    end;
}
