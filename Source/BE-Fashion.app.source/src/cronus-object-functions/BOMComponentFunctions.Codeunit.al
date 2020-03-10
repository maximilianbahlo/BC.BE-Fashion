codeunit 5138710 "BOM Component Functions"
{
    // beterna KWE 26.07.2019 - angelegt
    // beterna KWE 08.08.2019 - SetBOMComponent_FN() angelegt
    // beterna KWE 30.08.2019 - "OnAfterValidateVariantCode_FN" aus TAB90 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes_FN(var BOMComponent_PT: Record "BOM Component"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        ColoursAssigned_LT: Record "Colours Assigned";
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB90
        // Original BEDAV USC 27.07.15
        case true of
            // Component Item
            CalledByFieldNo_P in [BOMComponent_PT.FieldNo("Variant Code")]:
                if BOMComponent_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(BOMComponent_PT."No.", BOMComponent_PT."Variant Code");
                    BOMComponent_PT."Comp. Size Run" := ItemVariant_LT."Size Run";
                    BOMComponent_PT."Comp. Size" := ItemVariant_LT.Size;
                    BOMComponent_PT."Comp. Colour" := ItemVariant_LT.Colour;
                end else begin
                    BOMComponent_PT.Validate("Comp. Size Run", '');
                    BOMComponent_PT.Validate("Comp. Size", '');
                    BOMComponent_PT.Validate("Comp. Colour", '');
                end;
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("Comp. Size Run")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("Comp. Size")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("Comp. Colour")):
                begin
                    if (BOMComponent_PT."Comp. Size Run" <> '') and (BOMComponent_PT."Comp. Size" <> '') and (BOMComponent_PT."Comp. Colour" <> '') then begin
                        GetItemVariant_FN(ItemVariant_LT,
                                          BOMComponent_PT."No.",
                                          BOMComponent_PT."Comp. Size Run",
                                          BOMComponent_PT."Comp. Size",
                                          BOMComponent_PT."Comp. Colour",
                                          true);
                        if ItemVariant_LT.Code <> BOMComponent_PT."Variant Code" then
                            BOMComponent_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if BOMComponent_PT."Variant Code" <> '' then
                            BOMComponent_PT.Validate("Variant Code", '');

                    if CalledByFieldNo_P = BOMComponent_PT.FieldNo("Comp. Colour") then
                        if BOMComponent_PT."Comp. Colour" <> '' then
                            ColoursAssigned_LT.Get(BOMComponent_PT."No.", BOMComponent_PT."Comp. Colour");
                            // BOMComponent_PT."Colour Description" := ColoursAssigned_LT."Colour Text";
                        // end else begin
                        //     // BOMComponent_PT."Colour Description" := '';
                        // end;
                end;

            // Source Item
            CalledByFieldNo_P in [BOMComponent_PT.FieldNo("Parent Variant Code")]:
                if BOMComponent_PT."Parent Variant Code" <> '' then begin
                    ItemVariant_LT.Get(BOMComponent_PT."Parent Item No.", BOMComponent_PT."Parent Variant Code");
                    BOMComponent_PT."Parent Size Run" := ItemVariant_LT."Size Run";
                    BOMComponent_PT."Parent Size" := ItemVariant_LT.Size;
                    BOMComponent_PT."Parent Colour" := ItemVariant_LT.Colour;
                end else begin
                    BOMComponent_PT.Validate("Parent Size Run", '');
                    BOMComponent_PT.Validate("Parent Size", '');
                    BOMComponent_PT.Validate("Parent Colour", '');
                end;
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("Parent Size Run")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("Parent Size")) or
            (CalledByFieldNo_P = BOMComponent_PT.FieldNo("Parent Colour")):
                begin
                    if (BOMComponent_PT."Parent Size Run" <> '') and (BOMComponent_PT."Parent Size" <> '') and (BOMComponent_PT."Parent Colour" <> '') then begin
                        GetItemVariant_FN(ItemVariant_LT,
                                          BOMComponent_PT."Parent Item No.",
                                          BOMComponent_PT."Parent Size Run",
                                          BOMComponent_PT."Parent Size",
                                          BOMComponent_PT."Parent Colour",
                                          true);
                        if ItemVariant_LT.Code <> BOMComponent_PT."Parent Variant Code" then
                            BOMComponent_PT.Validate("Parent Variant Code", ItemVariant_LT.Code);
                    end else
                        if BOMComponent_PT."Parent Variant Code" <> '' then
                            BOMComponent_PT.Validate("Parent Variant Code", '');

                    if CalledByFieldNo_P = BOMComponent_PT.FieldNo("Parent Colour") then
                        if BOMComponent_PT."Parent Colour" <> '' then
                            ColoursAssigned_LT.Get(BOMComponent_PT."Parent Item No.", BOMComponent_PT."Parent Colour");
                        //     // BOMComponent_PT."Parent Colour Description" := ColoursAssigned_LT."Colour Text";
                        // end else begin
                        //     // BOMComponent_PT."Parent Colour Description" := '';
                        // end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %56 %7 %8';
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB90
        // Original BEDAV USC 27.07.15...
        // BEDAV USC 27.10.15 ColourCode_P Code10 => Code35
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange(Size, SizeCode_P);
        ItemVariant_PT.SetRange(Colour, ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("Size Run"), ItemVariant_PT."Size Run",
                  ItemVariant_PT.FieldCaption(Size), ItemVariant_PT.Size,
                  ItemVariant_PT.FieldCaption(Colour), ItemVariant_PT.Colour);
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    [Scope('OnPrem')]
    procedure SetBOMComponent_FN(var BOMComponent_PT: Record "BOM Component"; Item_PT: Record Item)
    begin
        // beterna KWE 08.08.2019
        // Übernommen aus TAB90 CopyFromItem().
        // Fashion BEDAV USC 27.07.15
        BOMComponent_PT."No. 2" := Item_PT."No. 2";
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateVariantCode_FN(var BOMComponent_PT: Record "BOM Component"; var xBOMComponent_PT: Record "BOM Component"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 30.08.2019
        // Übernommen aus TAB90 "BOM Component" Variant Code - OnValidate().
        // Fashion BEDAV USC 27.07.15
        with BOMComponent_PT do
            VerifyFashionAttributes_FN(BOMComponent_PT, FieldNo("Variant Code"));
    end;
}

