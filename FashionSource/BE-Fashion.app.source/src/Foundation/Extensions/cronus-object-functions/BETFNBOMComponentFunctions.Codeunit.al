/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138710 "BET FN BOM Component Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item Variant" = r;

    /// <summary>
    /// VerifyFashionAttributes_FN.
    /// </summary>
    /// <param name="BOMComponent_PT">VAR Record "BOM Component".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    procedure VerifyFashionAttributes_FN(var BOMComponent_PT: Record "BOM Component"; CalledByFieldNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB90
        case true of
            // Component Item
            CalledByFieldNo_P in [BOMComponent_PT.FieldNo("Variant Code")]:
                if BOMComponent_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(BOMComponent_PT."No.", BOMComponent_PT."Variant Code");
                    BOMComponent_PT."BET FN Component Size Run" := ItemVariant_LT."BET FN Size Run";
                    BOMComponent_PT."BET FN Component Size" := ItemVariant_LT."BET FN Size";
                    BOMComponent_PT."BET FN Component Colour" := ItemVariant_LT."BET FN Colour";
                end else begin
                    BOMComponent_PT.Validate("BET FN Component Size Run", '');
                    BOMComponent_PT.Validate("BET FN Component Size", '');
                    BOMComponent_PT.Validate("BET FN Component Colour", '');
                end;
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Component Size Run")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Component Size")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Component Colour")):
                begin
                    if (BOMComponent_PT."BET FN Component Size Run" <> '') and (BOMComponent_PT."BET FN Component Size" <> '') and (BOMComponent_PT."BET FN Component Colour" <> '') then begin
                        GetItemVariant_FN(ItemVariant_LT,
                                          BOMComponent_PT."No.",
                                          BOMComponent_PT."BET FN Component Size Run",
                                          BOMComponent_PT."BET FN Component Size",
                                          BOMComponent_PT."BET FN Component Colour",
                                          true);
                        if ItemVariant_LT.Code <> BOMComponent_PT."Variant Code" then
                            BOMComponent_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if BOMComponent_PT."Variant Code" <> '' then
                            BOMComponent_PT.Validate("Variant Code", '');

                    if CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Component Colour") then
                        if BOMComponent_PT."BET FN Component Colour" <> '' then
                            ColoursAssigned_LT.Get(BOMComponent_PT."No.", BOMComponent_PT."BET FN Component Colour");
                end;

            // Source Item
            CalledByFieldNo_P in [BOMComponent_PT.FieldNo("BET FN Parent Variant Code")]:
                if BOMComponent_PT."BET FN Parent Variant Code" <> '' then begin
                    ItemVariant_LT.Get(BOMComponent_PT."Parent Item No.", BOMComponent_PT."BET FN Parent Variant Code");
                    BOMComponent_PT."BET FN Parent Size Run" := ItemVariant_LT."BET FN Size Run";
                    BOMComponent_PT."BET FN Parent Size" := ItemVariant_LT."BET FN Size";
                    BOMComponent_PT."BET FN Parent Colour" := ItemVariant_LT."BET FN Colour";
                end else begin
                    BOMComponent_PT.Validate("BET FN Parent Size Run", '');
                    BOMComponent_PT.Validate("BET FN Parent Size", '');
                    BOMComponent_PT.Validate("BET FN Parent Colour", '');
                end;
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Parent Size Run")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Parent Size")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Parent Colour")):
                begin
                    if (BOMComponent_PT."BET FN Parent Size Run" <> '') and (BOMComponent_PT."BET FN Parent Size" <> '') and (BOMComponent_PT."BET FN Parent Colour" <> '') then begin
                        GetItemVariant_FN(ItemVariant_LT,
                                          BOMComponent_PT."Parent Item No.",
                                          BOMComponent_PT."BET FN Parent Size Run",
                                          BOMComponent_PT."BET FN Parent Size",
                                          BOMComponent_PT."BET FN Parent Colour",
                                          true);
                        if ItemVariant_LT.Code <> BOMComponent_PT."BET FN Parent Variant Code" then
                            BOMComponent_PT.Validate("BET FN Parent Variant Code", ItemVariant_LT.Code);
                    end else
                        if BOMComponent_PT."BET FN Parent Variant Code" <> '' then
                            BOMComponent_PT.Validate("BET FN Parent Variant Code", '');

                    if CalledByFieldNo_P = BOMComponent_PT.FieldNo("BET FN Parent Colour") then
                        if BOMComponent_PT."BET FN Parent Colour" <> '' then
                            ColoursAssigned_LT.Get(BOMComponent_PT."Parent Item No.", BOMComponent_PT."BET FN Parent Colour");
                end;
        end;
    end;

    /// <summary>
    /// GetItemVariant_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %56 %7 %8';
    begin
        // Übernommen aus TAB90
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    /// <summary>
    /// SetBOMComponent_FN.
    /// </summary>
    /// <param name="BOMComponent_PT">VAR Record "BOM Component".</param>
    /// <param name="Item_PT">Record Item.</param>
    procedure SetBOMComponent_FN(var BOMComponent_PT: Record "BOM Component"; Item_PT: Record Item)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit;

        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB90 CopyFromItem().
        BOMComponent_PT."BET FN No 2" := Item_PT."No. 2";
    end;

    /// <summary>
    /// LookupNo2_FN.
    /// </summary>
    /// <param name="BOMComponent"></param>
    procedure LookupNo2_FN(var BOMComponent: Record "BOM Component")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        if (BOMComponent."No." <> '') then
            Item_LT.Get(BOMComponent."No.");
        if Page.RunModal(0, Item_LT) = Action::LookupOK then
            BOMComponent.Validate("BET FN No 2", Item_LT."No. 2");
    end;

    /// <summary>
    /// ValidateNo2_FN.
    /// </summary>
    /// <param name="BOMComponent"></param>
    procedure ValidateNo2_FN(var BOMComponent: Record "BOM Component")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if BOMComponent."BET FN No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", BOMComponent."BET FN No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                BOMComponent.Validate("No.", Item_LT."No.")
            else
                Error(NoIsNotUniqueErr);
        end;
    end;
}

