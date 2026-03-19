/// <summary>
/// [cronus-object-functions]
/// Codeunit contains functions that are related to table "Assembly Header".
/// Modules: 
/// </summary>
codeunit 5138728 "BET FN Assembly Header Funcs"
{
    Access = Public;
    Permissions = tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r;

    /// <summary>
    /// Set size run, size and colour on the assembly header.
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="CalledByFieldNo_P"></param>
    procedure VerifyFashionAttributes_FN(var AssemblyHeader_PT: Record "Assembly Header"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        case true of
            CalledByFieldNo_P in [AssemblyHeader_PT.FieldNo("Variant Code")]:
                if AssemblyHeader_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(AssemblyHeader_PT."Item No.", AssemblyHeader_PT."Variant Code");
                    AssemblyHeader_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                    AssemblyHeader_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
                    AssemblyHeader_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                    AssemblyHeader_PT.Validate("BET FN Size Run");
                    AssemblyHeader_PT.Validate("BET FN Size");
                    AssemblyHeader_PT.Validate("BET FN Colour");
                end else begin
                    AssemblyHeader_PT.Validate("BET FN Size Run", '');
                    AssemblyHeader_PT.Validate("BET FN Size", '');
                    AssemblyHeader_PT.Validate("BET FN Colour", '');
                end;
            (CalledByFieldNo_P = AssemblyHeader_PT.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo_P = AssemblyHeader_PT.FieldNo("BET FN Size")) or
            (CalledByFieldNo_P = AssemblyHeader_PT.FieldNo("BET FN Colour")):
                if (AssemblyHeader_PT."BET FN Size Run" <> '') and (AssemblyHeader_PT."BET FN Size" <> '') and (AssemblyHeader_PT."BET FN Colour" <> '') then begin
                    GetItemVariant_FN(ItemVariant_LT,
                                        AssemblyHeader_PT."Item No.",
                                        AssemblyHeader_PT."BET FN Size Run",
                                        AssemblyHeader_PT."BET FN Size",
                                        AssemblyHeader_PT."BET FN Colour",
                                        true);

                    if ItemVariant_LT.Code <> AssemblyHeader_PT."Variant Code" then
                        AssemblyHeader_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if AssemblyHeader_PT."Variant Code" <> '' then
                        AssemblyHeader_PT.Validate("Variant Code", '');
        end;
    end;

    /// <summary>
    /// Return an item variant for the given parameters.
    /// </summary>
    /// <param name="ItemVariant_PT"></param>
    /// <param name="ItemNo_P"></param>
    /// <param name="SizeRunCode_P"></param>
    /// <param name="SizeCode_P"></param>
    /// <param name="ColourCode_P"></param>
    /// <param name="ThrowError_P"></param>
    /// <returns></returns>
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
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
    /// Returns an EAN for the item no. and variant code of the assembly header.
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    [Obsolete('#38558: replaced by GetGTIN, switch to the new function immediately.', '26.3')]
    procedure GetEAN_FN(var AssemblyHeader_PT: Record "Assembly Header")
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        if (AssemblyHeader_PT."Variant Code" = '') or (AssemblyHeader_PT."Item No." = '') then
            exit;

        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.", "Variant Code");
        EAN_LT.SetRange("Item No.", AssemblyHeader_PT."Item No.");
        EAN_LT.SetRange("Variant Code", AssemblyHeader_PT."Variant Code");
        if EAN_LT.Find('-') and (EAN_LT.Next() = 0) then
            AssemblyHeader_PT."BET FN EAN Code" := EAN_LT.Code
    end;

    procedure GetGTIN(var AssemblyHeader: Record "Assembly Header")
    var
        ItemReference: Record "Item Reference";
    begin
        if (AssemblyHeader."Variant Code" = '') or (AssemblyHeader."Item No." = '') then
            exit;

        ItemReference.Reset();
        ItemReference.SetCurrentKey("Item No.", "Variant Code");
        ItemReference.SetRange("Item No.", AssemblyHeader."Item No.");
        ItemReference.SetRange("Variant Code", AssemblyHeader."Variant Code");
        ItemReference.BETFNSetGTINReferenceTypeFilter();

        if ItemReference.Find('-') and (ItemReference.Next() = 0) then
            AssemblyHeader."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// Übernommen aus TAB900 "Assembly Header" Quantity - OnValidate().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="xAssemblyHeader_PT"></param>
    /// <param name="CurrFieldNo_P"></param>
    procedure CallUpdateUnitCost(var AssemblyHeader_PT: Record "Assembly Header"; var xAssemblyHeader_PT: Record "Assembly Header"; CurrFieldNo_P: Integer)
    begin
        if AssemblyHeader_PT.Quantity <> 0 then
            AssemblyHeader_PT.UpdateUnitCost();
    end;

    /// <summary>
    /// Übernommen aus TAB900 "Assembly Header" Variant Code - OnValidate().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="xAssemblyHeader_PT"></param>
    /// <param name="CurrFieldNo_P"></param>
    procedure OnAfterValidateVariantCode_FN(var AssemblyHeader_PT: Record "Assembly Header"; var xAssemblyHeader_PT: Record "Assembly Header"; CurrFieldNo_P: Integer)
    begin
        VerifyFashionAttributes_FN(AssemblyHeader_PT, AssemblyHeader_PT.FieldNo(AssemblyHeader_PT."Variant Code"));
        if AssemblyHeader_PT.Quantity <> 0 then
            AssemblyHeader_PT.UpdateUnitCost();

    end;

    /// <summary>
    /// Übernommen aus TAB900 "Assembly Header" ReplaceLinesFromBOM().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="xAssemblyHeader_PT"></param>
    /// <param name="ReturnValue_P"></param>
    /// <param name="IsHandled_P"></param>
    procedure OnBeforeReplaceLinesFromBOM_FN(var AssemblyHeader_PT: Record "Assembly Header"; var xAssemblyHeader_PT: Record "Assembly Header"; var ReturnValue_P: Boolean; var IsHandled_P: Boolean)
    var
        DeleteLines_L: Boolean;
        LinesPresent_L: Boolean;
        NoLinesWerePresent_L: Boolean;
        VariantPresent_L: Boolean;
    begin
        NoLinesWerePresent_L := (xAssemblyHeader_PT.Quantity * xAssemblyHeader_PT."Qty. per Unit of Measure" = 0);
        LinesPresent_L := (AssemblyHeader_PT.Quantity * AssemblyHeader_PT."Qty. per Unit of Measure" <> 0);
        DeleteLines_L := (AssemblyHeader_PT.Quantity = 0);
        VariantPresent_L := AssemblyHeader_PT."Variant Code" <> '';


        ReturnValue_P := (NoLinesWerePresent_L and LinesPresent_L and VariantPresent_L) or DeleteLines_L;
        IsHandled_P := true;
    end;

    /// <summary>
    /// Übernommen aus TAB900 "Assembly Header" Variant Code - OnValidate().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="IsHandled_P"></param>
    procedure OnValidateVariantCodeOnBeforeValidateDates_FN(var AssemblyHeader_PT: Record "Assembly Header"; var IsHandled_P: Boolean)
    begin
        if AssemblyHeader_PT."Variant Code" <> '' then
            GetGTIN(AssemblyHeader_PT);

        AssemblyHeader_PT.ValidateDates(AssemblyHeader_PT.FieldNo(AssemblyHeader_PT."Starting Date"), true);


        IsHandled_P := true;
    end;

    /// <summary>
    /// Übernommen aus TAB900 "Assembly Header" Variant Code - OnValidate().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="xAssemblyHeader_PT"></param>
    /// <param name="CurrFieldNo_P"></param>
    /// <param name="CurrFieldNum_P"></param>
    /// <param name="IsHandled_P"></param>
    procedure OnValidateVariantCodeOnBeforeUpdateAssemblyLines_FN(var AssemblyHeader_PT: Record "Assembly Header"; xAssemblyHeader_PT: Record "Assembly Header"; CurrFieldNo_P: Integer; CurrFieldNum_P: Integer; var IsHandled_P: Boolean)
    var
        AssemblyLineMgt_LC: Codeunit "Assembly Line Management";
    begin
        AssemblyLineMgt_LC.UpdateAssemblyLines(AssemblyHeader_PT, xAssemblyHeader_PT, AssemblyHeader_PT.FieldNo(AssemblyHeader_PT."Variant Code"), true, CurrFieldNo_P, CurrFieldNum_P);

        IsHandled_P := true;
    end;

    /// <summary>
    /// Übernommen aus TAB900 "Assembly Header" Item No. - OnValidate().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="IsHandled_P"></param>
    procedure OnValidateItemNoOnBeforeValidateDates_FN(var AssemblyHeader_PT: Record "Assembly Header"; var IsHandled_P: Boolean)
    begin
        AssemblyHeader_PT.ValidateDates(AssemblyHeader_PT.FieldNo(AssemblyHeader_PT."Starting Date"), true);
        IsHandled_P := true;
    end;

    /// <summary>
    /// Übernommen aus TAB900 "Assemby Header" Item No. - OnValidate().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="Item_PT"></param>
    procedure OnValidateItemNoOnAfterGetDefaultBin_FN(var AssemblyHeader_PT: Record "Assembly Header"; Item_PT: Record Item)
    begin
        AssemblyHeader_PT."BET FN Item No 2" := Item_PT."No. 2";
        GetGTIN(AssemblyHeader_PT);
    end;

    /// <summary>
    /// ValidateGTINCode.
    /// </summary>
    /// <param name="AssemblyHeader"></param>
    /// <param name="xAssemblyHeader"></param>
    procedure ValidateGTINCode(var AssemblyHeader: Record "Assembly Header"; var xAssemblyHeader: Record "Assembly Header")
    var
        AssemblyHeader_LT: Record "Assembly Header";
        ItemReference: Record "Item Reference";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        if (AssemblyHeader."BET FN GTIN Code" <> '') and (AssemblyHeader."BET FN GTIN Code" <> xAssemblyHeader."BET FN GTIN Code") then begin
            BETFNFashionCheckMgt.CheckGTINCode(AssemblyHeader."BET FN GTIN Code", true);

            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", AssemblyHeader."BET FN GTIN Code");
            ItemReference.FindFirst();

            case ItemReference."Reference Type" of
                "Item Reference Type"::"BET FN GTIN":
                    begin
                        AssemblyHeader_LT := AssemblyHeader;
                        AssemblyHeader.Validate("No.", ItemReference."Item No.");
                        AssemblyHeader.Validate("Variant Code", ItemReference."Variant Code");
                        AssemblyHeader."BET FN GTIN Code" := AssemblyHeader_LT."BET FN GTIN Code";
                    end;
            end;
        end;
    end;

    /// <summary>
    /// LookupItemNo2_FN.
    /// </summary>
    /// <param name="AssemblyHeader"></param>
    procedure LookupItemNo2_FN(var AssemblyHeader: Record "Assembly Header")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        if AssemblyHeader."Item No." <> '' then
            Item_LT.Get(AssemblyHeader."Item No.");
        if Page.RunModal(0, Item_LT) = Action::LookupOK then
            AssemblyHeader.Validate("BET FN Item No 2", Item_LT."No. 2");
    end;

    /// <summary>
    /// ValidateItemNo2_FN.
    /// </summary>
    /// <param name="AssemblyHeader"></param>
    procedure ValidateItemNo2_FN(var AssemblyHeader: Record "Assembly Header")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if AssemblyHeader."BET FN Item No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", AssemblyHeader."BET FN Item No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                AssemblyHeader.Validate("Item No.", Item_LT."No.")
            else
                Error(NoIsNotUniqueErr);
        end;
    end;
}

