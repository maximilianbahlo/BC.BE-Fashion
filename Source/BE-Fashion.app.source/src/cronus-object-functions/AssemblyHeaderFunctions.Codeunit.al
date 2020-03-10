codeunit 5138728 "Assembly Header Functions"
{
    // beterna CLI 05.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktionen aus TAB900 "Assembly Header" ausgelagert:
    //                                                                 - VerifyFashionAttributes_FN
    //                                                                 - GetItemVariant_FN
    //                                                                 - GetEAN_FN
    // beterna KWE 23.08.2019 - "OnAfterValidateQuantity_FN", "OnAfterValidateVariantCode_FN" aus TAB900 ausgelagert
    // beterna KWE 02.09.2019 - "OnBeforeReplaceLinesFromBOM_FN", "OnValidateLocationCodeOnBeforeValidateDates_FN",
    //                          "OnValidateVariantCodeOnBeforeValidateDates_FN", "OnValidateVariantCodeOnBeforeUpdateAssemblyLines_FN" angelegt
    // beterna KWE 03.09.2019 - "OnValidateItemNoOnBeforeValidateDates_FN", "OnValidateItemNoOnAfterGetDefaultBin_FN" aus TAB900 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes_FN(var AssemblyHeader_PT: Record "Assembly Header"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 05.08.19 aus TAB900 Assembly Header
        case true of
            CalledByFieldNo_P in [AssemblyHeader_PT.FieldNo("Variant Code")]:
                if AssemblyHeader_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(AssemblyHeader_PT."Item No.", AssemblyHeader_PT."Variant Code");
                    AssemblyHeader_PT."Size Run" := ItemVariant_LT."Size Run";
                    AssemblyHeader_PT.Size := ItemVariant_LT.Size;
                    AssemblyHeader_PT.Colour := ItemVariant_LT.Colour;
                    AssemblyHeader_PT.Validate("Size Run");
                    AssemblyHeader_PT.Validate(Size);
                    AssemblyHeader_PT.Validate(Colour);
                end else begin
                    AssemblyHeader_PT.Validate("Size Run", '');
                    AssemblyHeader_PT.Validate(Size, '');
                    AssemblyHeader_PT.Validate(Colour, '');
                end;
            (CalledByFieldNo_P = AssemblyHeader_PT.FieldNo("Size Run")) or
            (CalledByFieldNo_P = AssemblyHeader_PT.FieldNo(Size)) or
            (CalledByFieldNo_P = AssemblyHeader_PT.FieldNo(Colour)):
                if (AssemblyHeader_PT."Size Run" <> '') and (AssemblyHeader_PT.Size <> '') and (AssemblyHeader_PT.Colour <> '') then begin
                    GetItemVariant_FN(ItemVariant_LT,
                                        AssemblyHeader_PT."Item No.",
                                        AssemblyHeader_PT."Size Run",
                                        AssemblyHeader_PT.Size,
                                        AssemblyHeader_PT.Colour,
                                        true);

                    if ItemVariant_LT.Code <> AssemblyHeader_PT."Variant Code" then
                        AssemblyHeader_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if AssemblyHeader_PT."Variant Code" <> '' then
                        AssemblyHeader_PT.Validate("Variant Code", '');
        end;
    end;

    [Scope('OnPrem')]
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        // beterna CLI 05.08.19 aus TAB900 Assembly Header
        // BEDAV USC 15.10.15 Colour_P Code10 => Code35
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange(Size, SizeCode_P);
        ItemVariant_PT.SetRange(Colour, ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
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
    procedure GetEAN_FN(var AssemblyHeader_PT: Record "Assembly Header")
    var
        EAN_LT: Record EAN;
    begin
        // beterna CLI 05.08.19 aus TAB900 Assembly Header
        if (AssemblyHeader_PT."Variant Code" = '') or (AssemblyHeader_PT."Item No." = '') then
            exit;

        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.", "Variant Code");
        EAN_LT.SetRange("Item No.", AssemblyHeader_PT."Item No.");
        EAN_LT.SetRange("Variant Code", AssemblyHeader_PT."Variant Code");
        if EAN_LT.Find('-') and (EAN_LT.Next() = 0) then
            AssemblyHeader_PT."EAN-Code" := EAN_LT.Code
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateQuantity_FN(var AssemblyHeader_PT: Record "Assembly Header"; var xAssemblyHeader_PT: Record "Assembly Header"; CurrFieldNo_P: Integer)
    begin
        // beterna 23.08.2019
        // Übernommen aus TAB900 "Assembly Header" Quantity - OnValidate().

        with AssemblyHeader_PT do
            if Quantity <> 0 then
                UpdateUnitCost();
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateVariantCode_FN(var AssemblyHeader_PT: Record "Assembly Header"; var xAssemblyHeader_PT: Record "Assembly Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB900 "Assembly Header" Variant Code - OnValidate().

        with AssemblyHeader_PT do begin
            VerifyFashionAttributes_FN(AssemblyHeader_PT, FieldNo("Variant Code"));
            if Quantity <> 0 then
                UpdateUnitCost();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeReplaceLinesFromBOM_FN(var AssemblyHeader_PT: Record "Assembly Header"; var xAssemblyHeader_PT: Record "Assembly Header"; var ReturnValue_P: Boolean; var IsHandled_P: Boolean)
    var
        NoLinesWerePresent_L: Boolean;
        LinesPresent_L: Boolean;
        DeleteLines_L: Boolean;
        VariantPresent_L: Boolean;
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB900 "Assembly Header" ReplaceLinesFromBOM().

        with AssemblyHeader_PT do begin
            NoLinesWerePresent_L := (xAssemblyHeader_PT.Quantity * xAssemblyHeader_PT."Qty. per Unit of Measure" = 0);
            LinesPresent_L := (Quantity * "Qty. per Unit of Measure" <> 0);
            DeleteLines_L := (Quantity = 0);
            VariantPresent_L := "Variant Code" <> '';
        end;

        ReturnValue_P := (NoLinesWerePresent_L and LinesPresent_L and VariantPresent_L) or DeleteLines_L;
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidateLocationCodeOnBeforeValidateDates_FN(var AssemblyHeader_PT: Record "Assembly Header"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB900 "Assembly Header" Location Code - OnValidate().

        with AssemblyHeader_PT do
            ValidateDates(FieldNo("Starting Date"), true);

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidateVariantCodeOnBeforeValidateDates_FN(var AssemblyHeader_PT: Record "Assembly Header"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB900 "Assembly Header" Variant Code - OnValidate().

        with AssemblyHeader_PT do begin
            if "Variant Code" <> '' then
                GetEAN_FN(AssemblyHeader_PT);

            ValidateDates(FieldNo("Starting Date"), true);
        end;

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidateVariantCodeOnBeforeUpdateAssemblyLines_FN(var AssemblyHeader_PT: Record "Assembly Header"; xAssemblyHeader_PT: Record "Assembly Header"; CurrFieldNo_P: Integer; CurrFieldNum_P: Integer; var IsHandled_P: Boolean)
    var
        AssemblyLineMgt_LC: Codeunit "Assembly Line Management";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB900 "Assembly Header" Variant Code - OnValidate().

        with AssemblyHeader_PT do
            AssemblyLineMgt_LC.UpdateAssemblyLines(AssemblyHeader_PT, xAssemblyHeader_PT, FieldNo("Variant Code"), true, CurrFieldNo_P, CurrFieldNum_P);//BEDAV SF 26.03.15 Montagezeilen aufbauen!!!

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidateItemNoOnBeforeValidateDates_FN(var AssemblyHeader_PT: Record "Assembly Header"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 03.09.2019
        // Übernommen aus TAB900 "Assembly Header" Item No. - OnValidate().

        with AssemblyHeader_PT do
            ValidateDates(FieldNo("Starting Date"), true);

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidateItemNoOnAfterGetDefaultBin_FN(var AssemblyHeader_PT: Record "Assembly Header"; Item_PT: Record Item)
    begin
        // beterna KWE 03.09.2019
        // Übernommen aus TAB900 "Assemby Header" Item No. - OnValidate().

        with AssemblyHeader_PT do begin
            "Item No. 2" := Item_PT."No. 2";
            GetEAN_FN(AssemblyHeader_PT);
        end;
    end;
}

