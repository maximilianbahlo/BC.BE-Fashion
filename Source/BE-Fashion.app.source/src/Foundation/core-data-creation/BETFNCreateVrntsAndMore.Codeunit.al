/// <summary>
/// [core-data-creation]
/// Modules: 
/// </summary>
codeunit 5079305 "BET FN Create Vrnts And More"
{
    Access = Public;
    TableNo = "Item Journal Line";
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Item Category Size Run" = ri,
                      tabledata "BET FN Item Category Vendor" = ri,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Vendor Colours Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Reference" = ri,
                      tabledata "Item Variant" = ri,
                      tabledata "Vendor" = r;

    trigger OnRun()
    var
        FashSetup_LT: Record "BET FN Fashion Setup";
    begin
        case Rec."BET FN Identification Nos Type" of
            Rec."BET FN Identification Nos Type"::"Single Ident":
                ;
            Rec."BET FN Identification Nos Type"::"Group Ident":
                ;
            Rec."BET FN Identification Nos Type"::EAN, Rec."BET FN Identification Nos Type"::Default:
                begin
                    FashSetup_LT.Get();
                    if FashSetup_LT."Create GTIN automatically" then
                        InsertGTINRecord(Rec);
                end;
        end;
        InsertStatisticRecords(Rec);
    end;

    [Obsolete('#38558: replaced by CreateNewGTIN, switch to the new function immediately.', '26.3')]
    procedure CreateNewEAN(LastEAN_P: Code[12]): Code[13]
    var
        PZ_L: Code[1];
        EANString_L: Code[13];
        IsHandled: Boolean;
    begin
#pragma warning disable AL0432        
        OnBeforeCreateNewEAN(LastEAN_P, EANString_L, IsHandled);
#pragma warning restore AL0432

        if IsHandled then
            exit(EANString_L);

        EANString_L := LastEAN_P;
        while StrLen(EANString_L) < 12 do EANString_L := CopyStr('0' + EANString_L, 1, 13);
        PZ_L := Format(StrCheckSum(CopyStr(EANString_L, 1, 12), '131313131313'));
        EANString_L := CopyStr(EANString_L + PZ_L, 1, 13);
        exit(EANString_L);
    end;

    procedure CreateNewGTIN(LastGTIN_P: Code[12]): Code[13]
    var
        PZ_L: Code[1];
        GTINString_L: Code[13];
        IsHandled: Boolean;
    begin
        IsHandled := false;

        OnBeforeCreateNewGTIN(LastGTIN_P, GTINString_L, IsHandled);

        if IsHandled then
            exit(GTINString_L);

        GTINString_L := LastGTIN_P;
        while StrLen(GTINString_L) < 12 do GTINString_L := CopyStr('0' + GTINString_L, 1, 13);
        PZ_L := Format(StrCheckSum(CopyStr(GTINString_L, 1, 12), '131313131313'));
        GTINString_L := CopyStr(GTINString_L + PZ_L, 1, 13);

        exit(GTINString_L);
    end;

    procedure CreateNewVariant(ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10]) FashNewVariant: Code[10]
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        IsHandled_L: Boolean;
        NextVariantCode: Integer;
        OneOrMoreFieldsAreEmptyErr: Label 'Item No., Colour, Size Run and Size has to be filled in.';
    begin
        IsHandled_L := false;
        OnBeforeCreateNewVariant(ItemNo, ColourCode, SizeRunCode, SizeCode, FashNewVariant, IsHandled_L);
        if IsHandled_L then
            exit;

        if (ItemNo = '') or (ColourCode = '') or (SizeRunCode = '') or (SizeCode = '') then
            Error(OneOrMoreFieldsAreEmptyErr);

        BETFNColoursAssigned.Get(ItemNo, ColourCode);

        // Check if item variant already exists
        if ItemVariantExists(ItemNo, SizeRunCode, ColourCode, SizeCode, ItemVariant) then begin
            FashNewVariant := ItemVariant.Code;
            exit;
        end;

        // Finding next variant code
        NextVariantCode := GetNextVariantCode(ItemNo);
        FashNewVariant := Format(NextVariantCode);

        // Inserting new item variant
        ItemVariant.Init();
        ItemVariant.Validate("Item No.", ItemNo);
        ItemVariant.Validate(Code, FashNewVariant);
        ItemVariant."BET FN Colour" := ColourCode;
        ItemVariant."BET FN Statistic Colour Code" := BETFNColoursAssigned."Statistic Colour Code";
        ItemVariant."BET FN Size Run" := SizeRunCode;
        ItemVariant."BET FN Size" := SizeCode;
        ItemVariant."BET FN Sequence" := NextVariantCode;

        if BETFNSizesAssigned.Get(SizeRunCode, SizeCode) then
            ItemVariant."BET FN Sequence Size" := BETFNSizesAssigned.Sequence;

        // [component-providing]
        Item.Get(ItemNo);
        ItemVariant.Validate("BET FN Net Weight", Item."Net Weight");
        ItemVariant.Validate("BET FN Gross Weight", Item."Gross Weight");

        ItemVariant.Description := Item.Description;
        ItemVariant."Description 2" := Item."Description 2";
        OnBeforeInsertNewVariant(ItemVariant, Item);
        ItemVariant.Insert(true);
        OnAfterInsertNewVariant(ItemVariant, Item);
    end;

    [Obsolete('#38558: replaced by InsertGTINRecord, switch to the new function immediately.', '26.3')]
    procedure InsertEANRecord(ItemJournalLine_PT: Record "Item Journal Line")
    var
#pragma warning disable AL0432    
        EAN2_LT: Record "BET FN EAN";
#pragma warning restore AL0432
        FashSetup_LT: Record "BET FN Fashion Setup";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        ItemCat_LT: Record "Item Category";
        Vendor_LT: Record Vendor;
    begin
        if (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Purchase) or
          (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::"Positive Adjmt.")
        then begin
            FashSetup_LT.Get();
            if FashSetup_LT."Create EAN card automaticly" then
                if ItemJournalLine_PT."BET FN EAN Code" <> '' then
                    if not EAN2_LT.Get(ItemJournalLine_PT."BET FN EAN Code") then begin
                        ItemJournalLine_PT.TestField("Item No.");
                        ItemJournalLine_PT.TestField("Item Category Code");
                        ItemCat_LT.Get(ItemJournalLine_PT."Item Category Code");
                        ItemJournalLine_PT.TestField("Inventory Posting Group");
                        ItemJournalLine_PT.TestField("Unit Cost");
                        ItemJournalLine_PT.TestField("BET FN Gross Sales Price LCY");
                        ItemJournalLine_PT.TestField("BET FN Label Price LCY");
                        if ItemJournalLine_PT."BET FN Identification Nos Type" <> ItemJournalLine_PT."BET FN Identification Nos Type"::Default then begin
                            ItemJournalLine_PT.TestField("Variant Code");
                            ItemJournalLine_PT.TestField("BET FN Colour");
                            ItemJournalLine_PT.TestField("BET FN Season");
                            ItemJournalLine_PT.TestField("BET FN Size Run");
                            ItemJournalLine_PT.TestField("BET FN Size");
                        end;
                        EAN2_LT.Init();
                        EAN2_LT.Code := ItemJournalLine_PT."BET FN EAN Code";
                        EAN2_LT."Item No." := ItemJournalLine_PT."Item No.";
                        EAN2_LT."Variant Code" := ItemJournalLine_PT."Variant Code";
                        EAN2_LT."Unit of Measure Code" := ItemJournalLine_PT."Unit of Measure Code";
                        EAN2_LT."Label Type" := ItemJournalLine_PT."BET FN Label Type";
                        EAN2_LT."Item Category Code" := ItemJournalLine_PT."Item Category Code";
                        EAN2_LT."Size Run" := ItemJournalLine_PT."BET FN Size Run";
                        EAN2_LT.Size := ItemJournalLine_PT."BET FN Size";
                        EAN2_LT."Colour Code" := ItemJournalLine_PT."BET FN Colour";
                        EAN2_LT."Statistic Colour Code" := ItemJournalLine_PT."BET FN Statistic Colour Code";
                        if Vendor_LT.Get(ItemJournalLine_PT."BET FN Vendor No") and Vendor_LT."BET FN Use Vendor Colours" then begin
                            VendorColoursAssigned_LT.Reset();
                            VendorColoursAssigned_LT.SetRange("Item No.", ItemJournalLine_PT."Item No.");
                            VendorColoursAssigned_LT.SetRange("Colour Code", ItemJournalLine_PT."BET FN Colour");
                            VendorColoursAssigned_LT.SetRange("Vendor No.", ItemJournalLine_PT."BET FN Vendor No");
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                EAN2_LT."Vendor Colour" := VendorColoursAssigned_LT."Vendor Colour Code";
                                EAN2_LT."Vendor Colour Desription" := VendorColoursAssigned_LT."Vendor Colour Description";
                            end;
                        end;
                        EAN2_LT.Season := ItemJournalLine_PT."BET FN Season";
                        EAN2_LT.Description := ItemJournalLine_PT.Description;
                        EAN2_LT."Vendor Item No. 50" := ItemJournalLine_PT."BET FN Vendor Item No 50";
                        EAN2_LT."Vendor No." := ItemJournalLine_PT."Source No.";
                        EAN2_LT."Document No." := ItemJournalLine_PT."Document No.";
                        EAN2_LT."Posting Date" := ItemJournalLine_PT."Posting Date";
                        EAN2_LT.Brand := ItemJournalLine_PT."BET FN Brand";
                        EAN2_LT.FDim1 := ItemJournalLine_PT."BET FN FDim1";
                        EAN2_LT.FDim2 := ItemJournalLine_PT."BET FN FDim2";
                        EAN2_LT.FDim3 := ItemJournalLine_PT."BET FN FDim3";
                        EAN2_LT.FDim4 := ItemJournalLine_PT."BET FN FDim4";
                        EAN2_LT.FDim5 := ItemJournalLine_PT."BET FN FDim5";
                        EAN2_LT.FDim6 := ItemJournalLine_PT."BET FN FDim6";
                        EAN2_LT.FDim7 := ItemJournalLine_PT."BET FN FDim7";
                        EAN2_LT.FDim8 := ItemJournalLine_PT."BET FN FDim8";
                        EAN2_LT.FDim9 := ItemJournalLine_PT."BET FN FDim9";
                        EAN2_LT.FDim10 := ItemJournalLine_PT."BET FN FDim10";
                        EAN2_LT."Manual EAN-Code" := true;
#pragma warning disable AL0432                        
                        OnBeforeInsertEANRecord(EAN2_LT, ItemJournalLine_PT);
#pragma warning restore AL0432
                        EAN2_LT.Insert();
                    end;
        end;
    end;

    procedure InsertGTINRecord(ItemJournalLine: Record "Item Journal Line")
    var
        ItemReference: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not (ItemJournalLine."Entry Type" in [ItemJournalLine."Entry Type"::Purchase, ItemJournalLine."Entry Type"::"Positive Adjmt."]) then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Create GTIN automatically" then
            exit;

        if ItemJournalLine."BET FN GTIN Code" = '' then
            exit;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", ItemJournalLine."BET FN GTIN Code");

        if not ItemReference.IsEmpty() then
            exit;

        ItemJournalLine.TestField("Item No.");
        ItemJournalLine.TestField("Item Category Code");
        ItemJournalLine.TestField("Inventory Posting Group");
        ItemJournalLine.TestField("Unit Cost");
        ItemJournalLine.TestField("BET FN Gross Sales Price LCY");
        ItemJournalLine.TestField("BET FN Label Price LCY");

        if ItemJournalLine."BET FN Identification Nos Type" <> ItemJournalLine."BET FN Identification Nos Type"::Default then begin
            ItemJournalLine.TestField("Variant Code");
            ItemJournalLine.TestField("BET FN Colour");
            ItemJournalLine.TestField("BET FN Season");
            ItemJournalLine.TestField("BET FN Size Run");
            ItemJournalLine.TestField("BET FN Size");
        end;

        ItemReference.Init();
        ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
        ItemReference."Reference No." := ItemJournalLine."BET FN GTIN Code";
        ItemReference."Item No." := ItemJournalLine."Item No.";
        ItemReference."Variant Code" := ItemJournalLine."Variant Code";
        ItemReference."Unit of Measure" := ItemJournalLine."Unit of Measure Code";
        ItemReference."BET FN Size Run" := ItemJournalLine."BET FN Size Run";
        ItemReference."BET FN Size" := ItemJournalLine."BET FN Size";
        ItemReference."BET FN Colour" := ItemJournalLine."BET FN Colour";
        ItemReference.Description := ItemJournalLine.Description;

        OnBeforeInsertGTINRecord(ItemReference, ItemJournalLine);

        ItemReference.Insert();
    end;

    procedure InsertStatisticRecords(ItemJournalLine_PT: Record "Item Journal Line")
    var
        WareGroupSizeRuns_LT: Record "BET FN Item Category Size Run";
        ItemCategoryVendor_LT: Record "BET FN Item Category Vendor";
    begin
        if not WareGroupSizeRuns_LT.Get(ItemJournalLine_PT."Item Category Code", ItemJournalLine_PT."BET FN Size Run") then begin
            WareGroupSizeRuns_LT.Init();
            WareGroupSizeRuns_LT.Validate("Item Category Code", ItemJournalLine_PT."Item Category Code");
            WareGroupSizeRuns_LT.Validate("Size Run", ItemJournalLine_PT."BET FN Size Run");
            WareGroupSizeRuns_LT.Insert();
        end;

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Purchase then
            if not ItemCategoryVendor_LT.Get(ItemJournalLine_PT."Item Category Code", ItemJournalLine_PT."Source No.") then begin
                ItemCategoryVendor_LT.Init();
                ItemCategoryVendor_LT.Validate("Item Category Code", ItemJournalLine_PT."Item Category Code");
                ItemCategoryVendor_LT.Validate("Vendor No.", ItemJournalLine_PT."Source No.");
                ItemCategoryVendor_LT.Insert();
            end;
    end;

    procedure CreateVariantsPerSizeOrColour(ItemNo: Code[20]; SizeRunCode: Code[10]; ColourCode: Code[35]; SizeCode: Code[10])
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        SizesAssigned: Record "BET FN Sizes Assigned";
        Item: Record Item;
    begin
        Item.Get(ItemNo);
        BETFNSizeRunsAssigned.Get(SizeRunCode, ItemNo);

        if ((SizeRunCode = '') and (SizeCode = '') and (ColourCode = '')) or (ItemNo = '') then
            exit;

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", ItemNo);
        BETFNColoursAssigned.SetFilter("Colour Code", ColourCode);
        if BETFNColoursAssigned.FindSet() then
            repeat
                BETFNSizeRunsAssigned.Reset();
                BETFNSizeRunsAssigned.SetRange("Item No.", ItemNo);
                BETFNSizeRunsAssigned.SetFilter("Size Run", SizeRunCode);
                if BETFNSizeRunsAssigned.FindSet() then
                    repeat
                        SizesAssigned.Reset();
                        SizesAssigned.SetFilter("Size Run", SizeRunCode);
                        SizesAssigned.SetFilter(Size, SizeCode);
                        if SizesAssigned.FindSet() then
                            repeat
                                CreateNewVariant(ItemNo, BETFNColoursAssigned."Colour Code", SizesAssigned."Size Run", SizesAssigned.Size);
                            until SizesAssigned.Next() = 0;
                    until BETFNSizeRunsAssigned.Next() = 0;
            until BETFNColoursAssigned.Next() = 0;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <returns>Next free variant code.</returns>
    procedure GetNextVariantCode(ItemNo: Code[20]) VariantCodeInt: Integer
    var
        ItemVariant: Record "Item Variant";
    begin
        VariantCodeInt := 0;
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Sequence"); // sort by sequence (integer) instead of PK (code) to find the highest integer.
        ItemVariant.SetRange("Item No.", ItemNo);
        if ItemVariant.FindLast() then
            Evaluate(VariantCodeInt, ItemVariant.Code);


        exit(VariantCodeInt + 1);
    end;

    /// <summary>
    /// Checks if an item variant for this size run, size and colour exists.
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="SizeRunCode"></param>
    /// <param name="ColourCode"></param>
    /// <param name="SizeCode"></param>
    /// <param name="ItemVariant">Found item variant record.</param>
    /// <returns>true, if item variant exists.</returns>
    procedure ItemVariantExists(ItemNo: Code[20]; SizeRunCode: Code[10]; ColourCode: Code[35]; SizeCode: Code[10]; var ItemVariant: Record "Item Variant"): Boolean
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange("BET FN Colour", ColourCode);
        ItemVariant.SetRange("BET FN Size Run", SizeRunCode);
        ItemVariant.SetRange("BET FN Size", SizeCode);
        if ItemVariant.FindFirst() then
            exit(true);

        exit(false);
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeCreateNewVariant(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; FashNewVariant: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertNewVariant(Variant_PT: Record "Item Variant"; Item_PT: Record Item)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterInsertNewVariant(Variant_PT: Record "Item Variant"; Item_PT: Record Item)
    begin
    end;

    [Obsolete('#38558: replaced by OnBeforeInsertGTINRecord, switch to the new event immediately.', '26.3')]
    [IntegrationEvent(true, false)]
#pragma warning disable AL0432
    local procedure OnBeforeInsertEANRecord(EAN_PT: Record "BET FN EAN"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertGTINRecord(var ItemReference: Record "Item Reference"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
    end;

    [Obsolete('#38558: replaced by OnBeforeCreateNewGTIN, switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewEAN(LastEAN: Code[12]; var EANString: Code[13]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewGTIN(LastGTIN: Code[12]; var GTINString: Code[13]; var IsHandled: Boolean)
    begin
    end;
}

