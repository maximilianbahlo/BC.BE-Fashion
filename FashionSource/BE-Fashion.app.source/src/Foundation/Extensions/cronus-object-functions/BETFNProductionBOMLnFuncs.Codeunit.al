/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232585 "BET FN Production BOM Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Prod BOM Colour Mtx" = rd,
                      tabledata "BET FN Prod BOM Consump" = rd,
                      tabledata "BET FN Prod BOM Size Mtx" = rd,
                      tabledata "Extended Text Line" = r,
                      tabledata "Item Category" = r,
                      tabledata "Production BOM Comment Line" = ri,
                      tabledata "Production BOM Header" = r,
                      tabledata "Production BOM Line" = rd;

    /// <summary>
    /// DeleteAssignedData.
    /// </summary>
    /// <param name="Rec">VAR Record "Production BOM Line".</param>
    /// <param name="RunTrigger">Boolean.</param>
    procedure DeleteAssignedData(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        ProdBOMColour_LT: Record "BET FN Prod BOM Colour Mtx";
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        ProdBOMSize_LT: Record "BET FN Prod BOM Size Mtx";
        ProdBOMLine_LT: Record "Production BOM Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB99000772 "Production BOM Line" - OnDelete()).
        ProdBOMSize_LT.Reset();
        ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
        ProdBOMSize_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProdBOMSize_LT.SetRange("Prod. BOM Line No. Base", Rec."Line No.");
        if not ProdBOMSize_LT.IsEmpty() then
            ProdBOMSize_LT.DeleteAll(true);

        ProdBOMColour_LT.Reset();
        ProdBOMColour_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
        ProdBOMColour_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProdBOMColour_LT.SetRange("Prod. BOM Line No. Base", Rec."Line No.");
        if not ProdBOMColour_LT.IsEmpty() then
            ProdBOMColour_LT.DeleteAll(true);

        ProdBOMConsumption_LT.Reset();
        ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
        ProdBOMConsumption_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", Rec."Line No.");
        if not ProdBOMConsumption_LT.IsEmpty() then
            ProdBOMConsumption_LT.DeleteAll(true);

        if Rec."BET FN Base BOM" then begin
            ProdBOMLine_LT.Reset();
            ProdBOMLine_LT.SetCurrentKey("Production BOM No.", "BET FN Prod BOM Ln No Base");
            ProdBOMLine_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
            ProdBOMLine_LT.SetRange("BET FN Prod BOM Ln No Base", Rec."Line No.");
            if not ProdBOMLine_LT.IsEmpty() then
                ProdBOMLine_LT.DeleteAll(true);
        end;

    end;

    /// <summary>
    /// CheckProductionBOMNo.
    /// </summary>
    /// <param name="Rec">VAR Record "Production BOM Line".</param>
    /// <param name="RunTrigger">Boolean.</param>
    procedure CheckProductionBOMNo(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB99000772 "Production BOM Line" - OnInsert().
        Rec.TestField(Rec."Production BOM No.");
    end;

    /// <summary>
    /// OnAfterInsert_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Production BOM Line".</param>
    /// <param name="RunTrigger">Boolean.</param>
    procedure OnAfterInsert_FN(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        ProdBOMHeader_LT: Record "Production BOM Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Übernommen aus TAB 99000772 "Production BOM Line" - OnInsert().
        if not RunTrigger then
            exit;

        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        CopyExternalTextLines_FN(Rec);

        ProdBOMHeader_LT.Get(Rec."Production BOM No.");
        Rec."BET FN Model No" := ProdBOMHeader_LT."BET FN Model No";
        Rec."BET FN Model No 2" := ProdBOMHeader_LT."BET FN Model No 2";
    end;

    /// <summary>
    /// OnBeforeValidateNo_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Production BOM Line".</param>
    procedure OnBeforeValidateNo_FN(var Rec: Record "Production BOM Line")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ProductionBOMColourMatrix_LT: Record "BET FN Prod BOM Colour Mtx";
        ProductionBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        ProductionBOMSizeMatrix_LT: Record "BET FN Prod BOM Size Mtx";
        UpdateNotAllowedErr: Label 'Update not allowed, colour-/size matrix already exists.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB99000772 "Production BOM Line" - No. - OnValidate().
        ProductionBOMColourMatrix_LT.Reset();
        ProductionBOMColourMatrix_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProductionBOMColourMatrix_LT.SetRange("Prod. BOM Line No. Base", Rec."Line No.");
        if not ProductionBOMColourMatrix_LT.IsEmpty() then
            Error(UpdateNotAllowedErr);

        ProductionBOMSizeMatrix_LT.Reset();
        ProductionBOMSizeMatrix_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProductionBOMSizeMatrix_LT.SetRange("Prod. BOM Line No. Base", Rec."Line No.");
        if not ProductionBOMSizeMatrix_LT.IsEmpty() then
            Error(UpdateNotAllowedErr);

        ProductionBOMConsumption_LT.Reset();
        ProductionBOMConsumption_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProductionBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", Rec."Line No.");
        if not ProductionBOMConsumption_LT.IsEmpty() then
            Error(UpdateNotAllowedErr);

    end;

    /// <summary>
    /// OnValidateNoOnAfterAssignItemFields_FN.
    /// </summary>
    /// <param name="ProductionBOMLine">VAR Record "Production BOM Line".</param>
    /// <param name="Item">Record Item.</param>
    procedure OnValidateNoOnAfterAssignItemFields_FN(var ProductionBOMLine: Record "Production BOM Line"; Item: Record Item)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemCat_LT: Record "Item Category";
    begin
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB99000772 "Production BOM Line" - No. - OnValidate().
        if FashionSetup_LT."Use Item Category" then
            ItemCat_LT.Get(Item."Item Category Code");
        ProductionBOMLine."BET FN Item Category Code" := Item."Item Category Code";
        ProductionBOMLine."BET FN Ingredient Vendor No" := Item."Vendor No.";
        ProductionBOMLine."BET FN Ingredient Vend Item No" := Item."Vendor Item No.";
        ProductionBOMLine."BET FN Description 2" := Item."Description 2";
        ProductionBOMLine."BET FN Description 3" := Item."BET FN Description 3";
        ProductionBOMLine."BET FN No 2" := Item."No. 2";
        CopyExternalTextLines_FN(ProductionBOMLine);

    end;

    /// <summary>
    /// CopyExternalTextLines_FN.
    /// </summary>
    /// <param name="ProductionBOMLine_PT">Record "Production BOM Line".</param>
    procedure CopyExternalTextLines_FN(ProductionBOMLine_PT: Record "Production BOM Line")
    var
        ExtendedTextLine_LT: Record "Extended Text Line";
        ProductionBOMCommentLine_LT: Record "Production BOM Comment Line";
        NextCounter_L: Integer;
    begin
        // Übernommen aus TAB99000772 "Production BOM Line"
        if (ProductionBOMLine_PT.Type <> ProductionBOMLine_PT.Type::Item) or (ProductionBOMLine_PT."No." = '') or
         (ProductionBOMLine_PT."Line No." = 0)
        then
            exit;

        ProductionBOMCommentLine_LT.Reset();
        ProductionBOMCommentLine_LT.SetRange("Production BOM No.", ProductionBOMLine_PT."Production BOM No.");
        ProductionBOMCommentLine_LT.SetRange("BOM Line No.", ProductionBOMLine_PT."Line No.");
        ProductionBOMCommentLine_LT.SetRange("Version Code", ProductionBOMLine_PT."Version Code");
        if ProductionBOMCommentLine_LT.FindLast() then
            NextCounter_L := ProductionBOMCommentLine_LT."Line No." + 10000
        else
            NextCounter_L := 10000;

        ExtendedTextLine_LT.Reset();
        ExtendedTextLine_LT.SetRange("Table Name", ExtendedTextLine_LT."Table Name"::Item);
        ExtendedTextLine_LT.SetRange("No.", ProductionBOMLine_PT."No.");
        ExtendedTextLine_LT.SetRange("Language Code", '');
        if ExtendedTextLine_LT.Find('-') then
            repeat
                Clear(ProductionBOMCommentLine_LT);
                ProductionBOMCommentLine_LT.Init();
                ProductionBOMCommentLine_LT."Production BOM No." := ProductionBOMLine_PT."Production BOM No.";
                ProductionBOMCommentLine_LT."BOM Line No." := ProductionBOMLine_PT."Line No.";
                ProductionBOMCommentLine_LT."Version Code" := ProductionBOMLine_PT."Version Code";
                ProductionBOMCommentLine_LT."Line No." := NextCounter_L;
                NextCounter_L += 10000;
                ProductionBOMCommentLine_LT.Comment := CopyStr(ExtendedTextLine_LT.Text, 1, MaxStrLen(ProductionBOMCommentLine_LT.Comment));
                ProductionBOMCommentLine_LT.Insert();
            until ExtendedTextLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CalculateAmounts_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Production BOM Line".</param>
    procedure CalculateAmounts_FN(var Rec: Record "Production BOM Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB99000772 "Production BOM Line"
        Rec."BET FN Amount" := Rec.Quantity * Rec."BET FN Factor" * Rec."BET FN Calculate Price";
    end;

    procedure ValidateModelNo_FN(var ProductionBOMLine: Record "Production BOM Line")
    var
        Item_LT: Record Item;
    begin
        if Item_LT.Get(ProductionBOMLine."BET FN Model No") then
            ProductionBOMLine."BET FN Model No 2" := Item_LT."No. 2"
        else
            ProductionBOMLine."BET FN Model No 2" := '';
    end;

    procedure LookupNo2_FN(var ProductionBOMLine: Record "Production BOM Line")
    var
        Item_LT: Record Item;
    begin
        case ProductionBOMLine.Type of
            ProductionBOMLine.Type::Item:
                begin
                    if ProductionBOMLine."No." <> '' then
                        Item_LT.Get(ProductionBOMLine."No.");
                    if Page.RunModal(Page::"BET FN Ingredient List", Item_LT) = Action::LookupOK then
                        ProductionBOMLine.Validate("BET FN No 2", Item_LT."No. 2");
                end;
        end;
    end;

    procedure ValidateNo2_FN(var ProductionBOMLine: Record "Production BOM Line")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No.2 not unique.';
    begin
        case ProductionBOMLine.Type of
            ProductionBOMLine.Type::Item:
                if ProductionBOMLine."BET FN No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", ProductionBOMLine."BET FN No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        ProductionBOMLine.Validate("No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
        end;
    end;

    procedure LookupModelNo2_FN(var ProductionBOMLine: Record "Production BOM Line")
    var
        Item_LT: Record Item;
    begin
        case ProductionBOMLine.Type of
            ProductionBOMLine.Type::Item:
                begin
                    if ProductionBOMLine."BET FN Model No" <> '' then
                        Item_LT.Get(ProductionBOMLine."BET FN Model No");
                    if Page.RunModal(Page::"BET FN Model List", Item_LT) = Action::LookupOK then
                        ProductionBOMLine.Validate("BET FN Model No 2", Item_LT."No. 2");
                end;
        end;
    end;

    procedure ValidateModelNo2_FN(var ProductionBOMLine: Record "Production BOM Line")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No.2 not unique.';
    begin
        case ProductionBOMLine.Type of
            ProductionBOMLine.Type::Item:
                if ProductionBOMLine."BET FN Model No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", ProductionBOMLine."BET FN Model No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        ProductionBOMLine.Validate("BET FN Model No", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
        end;
    end;

    procedure UpdateWillBeProvided_FN(var ProdBOMLine: Record "Production BOM Line")
    var
        ProductionBOMLine_LT: Record "Production BOM Line";
    begin
        ProdBOMLine.TestField(Type, ProdBOMLine.Type::Item);

        if ProdBOMLine."BET FN Base BOM" then begin
            ProductionBOMLine_LT.Reset();
            ProductionBOMLine_LT.SetRange("Production BOM No.", ProdBOMLine."Production BOM No.");
            ProductionBOMLine_LT.SetRange("Version Code", ProdBOMLine."Version Code");
            ProductionBOMLine_LT.SetRange("BET FN Prod BOM Ln No Base", ProdBOMLine."Line No.");
            ProductionBOMLine_LT.SetRange("BET FN Base BOM", false);
            if not ProductionBOMLine_LT.IsEmpty() then
                ProductionBOMLine_LT.ModifyAll("BET FN Will Be Provided", ProdBOMLine."BET FN Will Be Provided");
        end;
    end;
}
