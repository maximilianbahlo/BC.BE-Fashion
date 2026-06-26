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
        tabledata "Item" = r,
        tabledata "Item Reference" = ri,
        tabledata "Item Variant" = ri;

    trigger OnRun()
    var
        FashSetup_LT: Record "BET FN Fashion Setup";
    begin
        case Rec."BET FN Ident Nos Type Enum" of
            Rec."BET FN Ident Nos Type Enum"::"Single Ident":
                ;
            Rec."BET FN Ident Nos Type Enum"::"Group Ident":
                ;
            Rec."BET FN Ident Nos Type Enum"::GTIN, Rec."BET FN Ident Nos Type Enum"::Default:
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

        if ItemJournalLine."BET FN Ident Nos Type Enum" <> ItemJournalLine."BET FN Ident Nos Type Enum"::Default then begin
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

        ItemReference.Insert(true);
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

    /// <summary>
    /// Shows the size fields on the UI based on the size run assigned to the item.
    /// It also fills an array with the size values for the variant creation process.
    /// </summary>
    /// <param name="BETFNCreateVariants"></param>
    /// <param name="SizeCaption_G"></param>
    procedure ShowSize(BETFNCreateVariants: Record "BET FN Create Variants"; var SizeCaption_G: array[40] of Code[30])
    begin
        Clear(SizeCaption_G);
        SizeCaption_G[1] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '1' + ',' + BETFNCreateVariants."Size 1";
        SizeCaption_G[2] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '2' + ',' + BETFNCreateVariants."Size 2";
        SizeCaption_G[3] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '3' + ',' + BETFNCreateVariants."Size 3";
        SizeCaption_G[4] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '4' + ',' + BETFNCreateVariants."Size 4";
        SizeCaption_G[5] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '5' + ',' + BETFNCreateVariants."Size 5";
        SizeCaption_G[6] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '6' + ',' + BETFNCreateVariants."Size 6";
        SizeCaption_G[7] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '7' + ',' + BETFNCreateVariants."Size 7";
        SizeCaption_G[8] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '8' + ',' + BETFNCreateVariants."Size 8";
        SizeCaption_G[9] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '9' + ',' + BETFNCreateVariants."Size 9";
        SizeCaption_G[10] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '10' + ',' + BETFNCreateVariants."Size 10";
        SizeCaption_G[11] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '11' + ',' + BETFNCreateVariants."Size 11";
        SizeCaption_G[12] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '12' + ',' + BETFNCreateVariants."Size 12";
        SizeCaption_G[13] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '13' + ',' + BETFNCreateVariants."Size 13";
        SizeCaption_G[14] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '14' + ',' + BETFNCreateVariants."Size 14";
        SizeCaption_G[15] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '15' + ',' + BETFNCreateVariants."Size 15";
        SizeCaption_G[16] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '16' + ',' + BETFNCreateVariants."Size 16";
        SizeCaption_G[17] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '17' + ',' + BETFNCreateVariants."Size 17";
        SizeCaption_G[18] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '18' + ',' + BETFNCreateVariants."Size 18";
        SizeCaption_G[19] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '19' + ',' + BETFNCreateVariants."Size 19";
        SizeCaption_G[20] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '20' + ',' + BETFNCreateVariants."Size 20";
        SizeCaption_G[21] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '21' + ',' + BETFNCreateVariants."Size 21";
        SizeCaption_G[22] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '22' + ',' + BETFNCreateVariants."Size 22";
        SizeCaption_G[23] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '23' + ',' + BETFNCreateVariants."Size 23";
        SizeCaption_G[24] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '24' + ',' + BETFNCreateVariants."Size 24";
        SizeCaption_G[25] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '25' + ',' + BETFNCreateVariants."Size 25";
        SizeCaption_G[26] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '26' + ',' + BETFNCreateVariants."Size 26";
        SizeCaption_G[27] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '27' + ',' + BETFNCreateVariants."Size 27";
        SizeCaption_G[28] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '28' + ',' + BETFNCreateVariants."Size 28";
        SizeCaption_G[29] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '29' + ',' + BETFNCreateVariants."Size 29";
        SizeCaption_G[30] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '30' + ',' + BETFNCreateVariants."Size 30";
        SizeCaption_G[31] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '31' + ',' + BETFNCreateVariants."Size 31";
        SizeCaption_G[32] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '32' + ',' + BETFNCreateVariants."Size 32";
        SizeCaption_G[33] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '33' + ',' + BETFNCreateVariants."Size 33";
        SizeCaption_G[34] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '34' + ',' + BETFNCreateVariants."Size 34";
        SizeCaption_G[35] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '35' + ',' + BETFNCreateVariants."Size 35";
        SizeCaption_G[36] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '36' + ',' + BETFNCreateVariants."Size 36";
        SizeCaption_G[37] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '37' + ',' + BETFNCreateVariants."Size 37";
        SizeCaption_G[38] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '38' + ',' + BETFNCreateVariants."Size 38";
        SizeCaption_G[39] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '39' + ',' + BETFNCreateVariants."Size 39";
        SizeCaption_G[40] := '11,' + ConvertStr(BETFNCreateVariants."Size Run", ',', '.') + ',' + '40' + ',' + BETFNCreateVariants."Size 40";
    end;

    /// <summary>
    /// Checks if a variant with the same item number, size run, size and colour already exists to avoid creating duplicates.
    ///  The function is used in the variant creation process to fill the "Create Variant Size" fields
    ///  which are used as a reference when creating the variants to decide whether a variant should be created or not.
    /// </summary>
    /// <param name="ItemNo_P"></param>
    /// <param name="SizeRunCode_P"></param>
    /// <param name="SizeCode_P"></param>
    /// <param name="ColourCode_P"></param>
    /// <returns></returns>
    procedure CheckIfVariantExists(ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_LT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_LT.SetRange("BET FN Colour", ColourCode_P);
        exit(not ItemVariant_LT.IsEmpty());
    end;

    /// <summary>
    /// Creates the records in the "BET FN Create Variants" table based on the colours and size runs assigned to the item.
    /// </summary>
    /// <param name="BETFNCreateVariants"></param>
    /// <param name="ItemNo_G"></param>
    procedure CreateTable(var BETFNCreateVariants: Record "BET FN Create Variants"; ItemNo_G: Code[20])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        SizeArray_L: array[40] of Code[10];
        FieldNo_L: Integer;
        Index_L: Integer;
    begin
        BETFNCreateVariants.Reset();
        BETFNCreateVariants.SetRange("Item No.", ItemNo_G);
        BETFNCreateVariants.DeleteAll();

        BETFNCreateVariants.FilterGroup(2);
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetCurrentKey("Item No.");
        SizeRunsAssigned_LT.SetRange("Item No.", ItemNo_G);
        if SizeRunsAssigned_LT.Find('-') then
            repeat
                Clear(SizeArray_L);
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssigned_LT.Find('-') then begin
                    Index_L := 1;
                    repeat
                        SizeArray_L[Index_L] := SizesAssigned_LT.Size;
                        Index_L := Index_L + 1;
                    until SizesAssigned_LT.Next() = 0;
                end;

                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetRange("Item No.", ItemNo_G);
                if ColoursAssigned_LT.Find('-') then
                    repeat
                        BETFNCreateVariants.Init();
                        BETFNCreateVariants."Item No." := ItemNo_G;
                        BETFNCreateVariants."Size Run" := SizeRunsAssigned_LT."Size Run";
                        BETFNCreateVariants.Colour := ColoursAssigned_LT."Colour Code";
                        BETFNCreateVariants."Colour Description" := ColoursAssigned_LT."Colour Description";

                        RecRef_LTR.GetTable(BETFNCreateVariants);
                        Index_L := 1;
                        for FieldNo_L := BETFNCreateVariants.FieldNo("Size 1") to BETFNCreateVariants.FieldNo("Size 40") do begin
                            FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                            FieldRef_L.Value(SizeArray_L[Index_L]);

                            FieldRef_L := RecRef_LTR.Field(FieldNo_L + (BETFNCreateVariants.FieldNo("Create Variant Size 1") - BETFNCreateVariants.FieldNo("Size 1")));
                            FieldRef_L.Value(CheckIfVariantExists(BETFNCreateVariants."Item No.", SizeRunsAssigned_LT."Size Run",
                              SizeArray_L[Index_L], ColoursAssigned_LT."Colour Code"));
                            Index_L := Index_L + 1;
                        end;
                        RecRef_LTR.Insert();
                    until ColoursAssigned_LT.Next() = 0;
            until SizeRunsAssigned_LT.Next() = 0;
    end;

    /// <summary>
    /// Deletes the records in the "BET FN Create Variants" table for the given item number. This is used to clear the selections after the variant creation process is completed or when the user decides to cancel the process.
    /// </summary>
    /// <param name="BETFNCreateVariants"></param>
    procedure DeleteTable(var BETFNCreateVariants: Record "BET FN Create Variants")
    begin
        BETFNCreateVariants.Reset();
        BETFNCreateVariants.SetRange("Item No.", BETFNCreateVariants."Item No.");
        BETFNCreateVariants.DeleteAll();
    end;

    /// <summary>
    /// Updates the item variants based on the records in the "BET FN Create Variants" table.
    /// </summary>
    /// <param name="BETFNCreateVariants"></param>
    /// <returns></returns>
    procedure UpdateItemVariants(var BETFNCreateVariants: Record "BET FN Create Variants"): Boolean
    var
        CreateVariants_LT: Record "BET FN Create Variants";
        ItemVariant_LT: Record "Item Variant";
        CreateVariants_LC: Codeunit "BET FN Create Vrnts And More";
        ConfirmManagement: Codeunit "Confirm Management";
        RecRef_LTR: RecordRef;
        CreateVariantForSize_L: Boolean;
        CreatedVariantCode_L: Code[10];
        SizeCode_L: Code[10];
        CreatedVariants_L: Integer;
        DeletedVariants_L: Integer;
        FieldNo_L: Integer;
        MultipleVariantsFoundErr: Label 'Multiple variants found.';
        UpdateItemVariantsQst: Label 'Update item variants?';
        VariantsCreatedDeletedMsg: Label '%1 variant(s) created, %2 variant(s) deleted.', Comment = '%1 %2';
    begin
        if not ConfirmManagement.GetResponse(UpdateItemVariantsQst, false) then
            exit(false);

        CreateVariants_LT.Reset();
        CreateVariants_LT.SetRange("Item No.", BETFNCreateVariants."Item No.");
        if CreateVariants_LT.Find('-') then
            repeat
                RecRef_LTR.GetTable(CreateVariants_LT);
                for FieldNo_L := BETFNCreateVariants.FieldNo("Create Variant Size 1") to BETFNCreateVariants.FieldNo("Create Variant Size 40") do begin
                    //statt:for FieldNo_L := FieldNo("Create Variant Size 1") to FieldNo("Create Variant Size 20") do begin
                    Evaluate(CreateVariantForSize_L, Format(RecRef_LTR.Field(FieldNo_L)));
                    SizeCode_L := Format(RecRef_LTR.Field(FieldNo_L - (BETFNCreateVariants.FieldNo("Create Variant Size 1") - BETFNCreateVariants.FieldNo("Size 1"))));
                    if CreateVariantForSize_L then begin
                        if not CreateVariants_LC.CheckIfVariantExists(CreateVariants_LT."Item No.", CreateVariants_LT."Size Run", SizeCode_L,
                           CreateVariants_LT.Colour)
                        then begin
                            CreatedVariantCode_L := CreateVariants_LC.CreateNewVariant(CreateVariants_LT."Item No.", CreateVariants_LT.Colour,
                              CreateVariants_LT."Size Run", SizeCode_L);
                            CreatedVariants_L := CreatedVariants_L + 1;

                            // check if prices should be added
                            CheckIfPurchasePriceExists(CreateVariants_LT."Item No.", CreatedVariantCode_L);
                            CheckIfSalesPriceExists(CreateVariants_LT."Item No.", CreatedVariantCode_L);
                        end;
                    end else begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", CreateVariants_LT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Colour", CreateVariants_LT.Colour);
                        ItemVariant_LT.SetRange("BET FN Size Run", CreateVariants_LT."Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", SizeCode_L);
                        if ItemVariant_LT.FindFirst() then begin
                            ItemVariant_LT.Delete(true);
                            if not ItemVariant_LT.IsEmpty() then
                                Error(MultipleVariantsFoundErr);
                            DeletedVariants_L := DeletedVariants_L + 1;
                        end;
                    end;
                end;
            until CreateVariants_LT.Next() = 0;

        Commit(); // preserve all variant changes
        Message(VariantsCreatedDeletedMsg, CreatedVariants_L, DeletedVariants_L);
        exit(true);
    end;

    /// <summary>
    /// Sets the "Create Variant Size" fields in the "BET FN Create Variants" table which are used as a reference during the variant creation process to decide whether a variant should be created or not based on whether a variant with the same item number, size run, size and colour already exists.
    /// </summary>
    /// <param name="BETFNCreateVariants"></param>
    procedure SetSelectionsAsCurrentColour(var BETFNCreateVariants: Record "BET FN Create Variants")
    var
        CreateVariants_LT: Record "BET FN Create Variants";
        RecRef_LTR: RecordRef;
        RecRefCurrentColour_LTR: RecordRef;
        FieldRef_L: FieldRef;
        CreateVariantForSize_L: Boolean;
        FieldNo_L: Integer;
    begin
        CreateVariants_LT.Reset();
        CreateVariants_LT.SetRange("Item No.", BETFNCreateVariants."Item No.");
        CreateVariants_LT.SetRange("Size Run", BETFNCreateVariants."Size Run");
        if CreateVariants_LT.Find('-') then
            repeat
                RecRef_LTR.GetTable(CreateVariants_LT);
                RecRefCurrentColour_LTR.GetTable(BETFNCreateVariants);
                for FieldNo_L := BETFNCreateVariants.FieldNo("Create Variant Size 1") to BETFNCreateVariants.FieldNo("Create Variant Size 40") do begin
                    //statt:for FieldNo_L := FieldNo("Create Variant Size 1") to FieldNo("Create Variant Size 20") do begin
                    FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                    Evaluate(CreateVariantForSize_L, Format(RecRefCurrentColour_LTR.Field(FieldNo_L)));
                    FieldRef_L.Value(CreateVariantForSize_L);
                end;
                RecRef_LTR.Modify();
            until CreateVariants_LT.Next() = 0;
    end;


    /// <summary>
    /// Create notification if item variant has no sales price.
    /// </summary>
    /// <param name="ItemNo">item no.</param>
    /// <param name="VariantCode">variant code</param>
    internal procedure CheckIfSalesPriceExists(ItemNo: Code[20]; VariantCode: Code[10])
    var
        SPNotification: Notification;
        NoSalesPriceMsg: Label 'Item %1 is using variant-dependent sales prices. For variant %2 a price may have to be added.', Comment = '%1: Item no., %2: Variant code';
    begin
        if VariantPriceListLineExists(Enum::"Price Type"::Sale) then begin
            SPNotification.Scope := SPNotification.Scope::LocalScope;
            SPNotification.Message := StrSubstNo(NoSalesPriceMsg, ItemNo, VariantCode);
            SPNotification.Send();
        end;
    end;

    /// <summary>
    /// Create notification if item variant has no purchase price.
    /// </summary>
    /// <param name="ItemNo">item no.</param>
    /// <param name="VariantCode">variant code</param>
    internal procedure CheckIfPurchasePriceExists(ItemNo: Code[20]; VariantCode: Code[10])
    var
        SPNotification: Notification;
        NoSalesPriceMsg: Label 'Item %1 is using variant-dependent purchases prices. For variant %2 a price may have to be added.', Comment = '%1: Item no., %2: Variant code';
    begin
        if VariantPriceListLineExists(Enum::"Price Type"::Purchase) then begin
            SPNotification.Scope := SPNotification.Scope::LocalScope;
            SPNotification.Message := StrSubstNo(NoSalesPriceMsg, ItemNo, VariantCode);
            SPNotification.Send();
        end;
    end;

    /// <summary>
    /// Find price list line for the given parameters.
    /// </summary>
    /// <param name="PriceType">Price Type</param>
    /// <returns>true if price list line exists</returns>
    internal procedure VariantPriceListLineExists(PriceType: Enum "Price Type"): Boolean
    var
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange(Status, PriceListLine.Status::Active);
        PriceListLine.SetRange("Price Type", PriceType);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Any);
        PriceListLine.SetFilter("Ending Date", '%1|>=%2', 0D, WorkDate());
        PriceListLine.SetFilter("Variant Code", '<>%1', '');
        exit(not PriceListLine.IsEmpty());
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

    /// <summary>
    /// Selects all size-colour combinations for variant creation.
    /// Sets all "Create Variant Size" fields to true for all records with the same item number, but only where a size is defined.
    /// </summary>
    /// <param name="CreateVariants_P"></param>
    procedure SelectAllVariants(var CreateVariants_P: Record "BET FN Create Variants")
    var
        CreateVariants: Record "BET FN Create Variants";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        SizeCode: Code[10];
        FieldNo: Integer;
    begin
        CreateVariants.Reset();
        CreateVariants.SetRange("Item No.", CreateVariants_P."Item No.");
        if CreateVariants.FindSet(true) then
            repeat
                RecRef.GetTable(CreateVariants);
                for FieldNo := CreateVariants_P.FieldNo("Create Variant Size 1") to CreateVariants_P.FieldNo("Create Variant Size 40") do begin
                    SizeCode := Format(RecRef.Field(FieldNo - (CreateVariants_P.FieldNo("Create Variant Size 1") - CreateVariants_P.FieldNo("Size 1"))));
                    if SizeCode <> '' then begin
                        FieldRef := RecRef.Field(FieldNo);
                        FieldRef.Value(true);
                    end;
                end;
                RecRef.Modify();
            until CreateVariants.Next() = 0;
    end;

    /// <summary>
    /// Resets all selections to the original state (same as when opening the page).
    /// Re-checks for each size-colour combination whether a variant already exists.
    /// </summary>
    /// <param name="BETFNCreateVariants"></param>
    procedure ResetToOriginalState(var BETFNCreateVariants: Record "BET FN Create Variants")
    var
        CreateVariants: Record "BET FN Create Variants";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        SizeCode: Code[10];
        FieldNo: Integer;
    begin
        CreateVariants.Reset();
        CreateVariants.SetRange("Item No.", BETFNCreateVariants."Item No.");
        if CreateVariants.FindSet(true) then
            repeat
                RecRef.GetTable(CreateVariants);
                for FieldNo := BETFNCreateVariants.FieldNo("Create Variant Size 1") to BETFNCreateVariants.FieldNo("Create Variant Size 40") do begin
                    SizeCode := Format(RecRef.Field(FieldNo - (BETFNCreateVariants.FieldNo("Create Variant Size 1") - BETFNCreateVariants.FieldNo("Size 1"))));
                    FieldRef := RecRef.Field(FieldNo);
                    FieldRef.Value(CheckIfVariantExists(CreateVariants."Item No.", CreateVariants."Size Run", SizeCode, CreateVariants.Colour));
                end;
                RecRef.Modify();
            until CreateVariants.Next() = 0;
    end;
}

