/// <summary>
/// [core-data-creation]
/// Modules: 
/// </summary>
codeunit 5079305 "BET FN Create Vrnts And More"
{
    // //NL130408 Fehler bei Darstellung
    // 
    // BEDAV USC 03.11.15 Anpassung an neues Farbdatenmodell  => NOCH NICHT FERTIG
    // BEDAV CLI 02.02.16 Fkt. Code128 eingefügt
    // beterna MTH 15.02.17 Statistikfarbe auf Variante schreiben
    // beterna MTH 27.07.18 #1158 Gewichte von Artikelvariante
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert

    TableNo = "Item Journal Line";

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
                    if FashSetup_LT."Create EAN card automaticly" then
                        InsertEANRecord(Rec);
                end;
        end;
        InsertStatisticRecords(Rec);
    end;

    procedure CreateNewEAN(LastEAN_P: Code[12]): Code[13]
    var
        EANString_L: Code[20];
        PZ_L: Code[1];
    begin
        EANString_L := LastEAN_P;
        while StrLen(EANString_L) < 12 do EANString_L := '0' + EANString_L;
        PZ_L := Format(StrCheckSum(CopyStr(EANString_L, 1, 12), '131313131313'));
        EANString_L := EANString_L + PZ_L;
        exit(EANString_L);
    end;

    procedure CreateNewVariant(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]) FashNewVariant: Code[10]
    var
        Item_LT: Record Item;
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        Variant_LT: Record "Item Variant";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        IsHandled_L: Boolean;
        Sequence: Integer;
        OneOrMoreFieldsAreEmptyErr: Label 'Item No., Colour, Size Run and Size has to be filled in.';
    begin
        IsHandled_L := false;
        OnBeforeCreateNewVariant(ItemNo_P, ColourCode_P, SizeRunCode_P, SizeCode_P, FashNewVariant, IsHandled_L);
        if IsHandled_L then
            exit;

        if (ItemNo_P = '') or (ColourCode_P = '') or (SizeRunCode_P = '') or (SizeCode_P = '') then
            Error(OneOrMoreFieldsAreEmptyErr);

        ColoursAssigned_LT.Get(ItemNo_P, ColourCode_P);
        SizeRunsAssigned_LT.Get(SizeRunCode_P, ItemNo_P);
        SizesAssigned_LT.Get(SizeRunCode_P, SizeCode_P);

        Variant_LT.Reset();
        Variant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        Variant_LT.SetRange("Item No.", ItemNo_P);
        Variant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        Variant_LT.SetRange("BET FN Size", SizeCode_P);
        Variant_LT.SetRange("BET FN Colour", ColourCode_P);
        if Variant_LT.FindFirst() then begin
            FashNewVariant := Variant_LT.Code;
            exit;
        end;

        // Variant_LT.Reset();
        // Variant_LT.SetRange("Item No.", ItemNo_P);
        // if Variant_LT.Find('+') then
        //     FashNewVariant := IncStr(Variant_LT.Code)
        // else
        //     FashNewVariant := '1';

        Variant_LT.Reset();
        Variant_LT.setcurrentkey("Item No.", "BET FN Sequence");
        Variant_LT.SetRange("Item No.", ItemNo_P);
        if Variant_LT.Findlast() then
            Sequence := Variant_LT."BET FN Sequence" + 1
        else
            Sequence := 1;
        FashNewVariant := format(Sequence);

        Variant_LT.Init();
        Variant_LT.Validate("Item No.", ItemNo_P);
        Variant_LT.Validate(Code, FashNewVariant);
        Variant_LT."BET FN Colour" := ColourCode_P;
        Variant_LT."BET FN Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";   //beterna MTH 15.02.17
        Variant_LT."BET FN Size Run" := SizeRunCode_P;
        Variant_LT."BET FN Size" := SizeCode_P;
        Variant_LT."BET FN Sequence" := Sequence;

        if SizesAssi_LT.Get(SizeRunCode_P, SizeCode_P) then
            Variant_LT."BET FN Sequence Size" := SizesAssi_LT.Sequence;

        // beterna MTH 27.07.18...
        Item_LT.Get(ItemNo_P);
        Variant_LT.Validate("BET FN Net Weight", Item_LT."Net Weight");
        Variant_LT.Validate("BET FN Gross Weight", Item_LT."Gross Weight");
        // ...beterna MTH 27.07.18

        Variant_LT.Description := Item_LT.Description;
        Variant_LT."Description 2" := Item_LT."Description 2";
        OnBeforeInsertNewVariant(Variant_LT, Item_LT);
        Variant_LT.Insert(true);
        OnAfterInsertNewVariant(Variant_LT, Item_LT);
    end;

    procedure InsertEANRecord(ItemJournalLine_PT: Record "Item Journal Line")
    var
        EAN2_LT: Record "BET FN EAN";
        FashSetup_LT: Record "BET FN Fashion Setup";
        ItemCat_LT: Record "Item Category";
        Vendor_LT: Record Vendor;
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
    begin
        if (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Purchase) or
          (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::"Positive Adjmt.")
        then begin
            FashSetup_LT.Get();
            if FashSetup_LT."Create EAN card automaticly" then
                if ItemJournalLine_PT."BET FN EAN Code" <> '' then begin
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
                        //EAN2_LT."Product Group Code" := ItemJournalLine_PT."Product Group Code";  // beterna CLI 09.12.2018
                        EAN2_LT."Item Category Code" := ItemJournalLine_PT."Item Category Code";
                        EAN2_LT."Size Run" := ItemJournalLine_PT."BET FN Size Run";
                        EAN2_LT.Size := ItemJournalLine_PT."BET FN Size";
                        // BEDAV USC 15.10.15...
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
                        // ...BEDAV USC 15.10.15
                        EAN2_LT.Season := ItemJournalLine_PT."BET FN Season";
                        EAN2_LT.Description := ItemJournalLine_PT.Description;
                        EAN2_LT."Vendor Item No." := ItemJournalLine_PT."BET FN Vendor Item No";
                        EAN2_LT."Vendor No." := ItemJournalLine_PT."Source No.";
                        EAN2_LT."Unit Cost (LCY)" := ItemJournalLine_PT."Unit Cost";
                        EAN2_LT."Gross Sales Price (LCY)" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
                        EAN2_LT."Label Price (LCY)" := ItemJournalLine_PT."BET FN Label Price LCY";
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
                        OnBeforeInsertEANRecord(EAN2_LT, ItemJournalLine_PT);
                        EAN2_LT.Insert();
                    end;
                end;
        end;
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

    procedure CreateVariantsPerSizeOrColour(ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; ColourCode_P: Code[35]; SizeCode_P: Code[10])
    var
        Item_LT: Record Item;
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        VariantCodeInt_L: Integer;
    begin
        // BEDAV USC 03.11.15 ColourCode_P Code 10=>Code35
        Item_LT.Get(ItemNo_P);
        SizeRunsAssigned_LT.Get(SizeRunCode_P, ItemNo_P);
        case true of
            ColourCode_P <> '':
                begin
                    ColoursAssigned_LT.Get(ItemNo_P, ColourCode_P);
                    SizesAssigned_LT.Reset();
                    SizesAssigned_LT.SetRange("Size Run", SizeRunCode_P);
                    SizesAssigned_LT.FindFirst();
                    repeat
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                        ItemVariant_LT.SetRange("BET FN Colour", ColourCode_P);
                        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
                        ItemVariant_LT.SetRange("BET FN Size", SizesAssigned_LT.Size);
                        if not ItemVariant_LT.FindFirst() then begin
                            Clear(VariantCodeInt_L);
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                            if ItemVariant_LT.Find('+') then
                                if Evaluate(VariantCodeInt_L, ItemVariant_LT.Code) then;

                            ItemVariant_LT.Init();
                            ItemVariant_LT.Code := Format(VariantCodeInt_L + 1);
                            ItemVariant_LT."Item No." := ItemNo_P;
                            ItemVariant_LT."BET FN Colour" := ColourCode_P;
                            ItemVariant_LT."BET FN Size Run" := SizeRunCode_P;
                            ItemVariant_LT."BET FN Size" := SizesAssigned_LT.Size;
                            ItemVariant_LT."BET FN Sequence Size" := SizesAssigned_LT.Sequence;
                            ItemVariant_LT.Description := Item_LT.Description;
                            ItemVariant_LT."Description 2" := Item_LT."Description 2";
                            ItemVariant_LT.Insert(true);
                        end;
                    until SizesAssigned_LT.Next() = 0;
                end;
            SizeCode_P <> '':
                begin
                    SizesAssigned_LT.Get(SizeRunCode_P, SizeCode_P);
                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.SetRange("Item No.", ItemNo_P);
                    ColoursAssigned_LT.FindFirst();
                    repeat
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                        ItemVariant_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
                        ItemVariant_LT.SetRange("BET FN Size", SizeCode_P);
                        if not ItemVariant_LT.FindFirst() then begin
                            Clear(VariantCodeInt_L);
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                            if ItemVariant_LT.Find('+') then
                                if Evaluate(VariantCodeInt_L, ItemVariant_LT.Code) then;

                            ItemVariant_LT.Init();
                            ItemVariant_LT.Code := Format(VariantCodeInt_L + 1);
                            ItemVariant_LT."Item No." := ItemNo_P;
                            ItemVariant_LT."BET FN Colour" := ColoursAssigned_LT."Colour Code";
                            ItemVariant_LT."BET FN Size Run" := SizeRunCode_P;
                            ItemVariant_LT."BET FN Size" := SizeCode_P;
                            ItemVariant_LT."BET FN Sequence Size" := SizesAssigned_LT.Sequence;
                            ItemVariant_LT.Description := Item_LT.Description;
                            ItemVariant_LT."Description 2" := Item_LT."Description 2";
                            ItemVariant_LT.Insert(true);
                        end;
                    until ColoursAssigned_LT.Next() = 0;
                end;
        end;
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeCreateNewVariant(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; FashNewVariant: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertNewVariant(Variant_PT: Record "Item Variant"; Item_PT: Record "Item")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterInsertNewVariant(Variant_PT: Record "Item Variant"; Item_PT: Record "Item")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertEANRecord(EAN_PT: Record "BET FN EAN"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
    end;
}

