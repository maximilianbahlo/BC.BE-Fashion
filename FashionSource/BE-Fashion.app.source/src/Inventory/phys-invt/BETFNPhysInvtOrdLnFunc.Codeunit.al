/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138723 "BET FN Phys Invt Ord Ln Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Phys. Invt. Order Header" = r,
                      tabledata "Phys. Invt. Order Line" = rim;

    procedure GetVariant_FN(var PhysInvOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if (PhysInvOrderLine_PT."BET FN Ident Nos Type Enum" <> PhysInvOrderLine_PT."BET FN Ident Nos Type Enum"::Default) then
            if (PhysInvOrderLine_PT."Item No." <> '') then
                if (PhysInvOrderLine_PT."BET FN Colour" = '') or (PhysInvOrderLine_PT."BET FN Size Run" = '') or (PhysInvOrderLine_PT."BET FN Size" = '') then begin
                    if PhysInvOrderLine_PT."Variant Code" <> '' then
                        PhysInvOrderLine_PT."Variant Code" := '';
                end else
                    if PhysInvOrderLine_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(PhysInvOrderLine_PT."Item No.", PhysInvOrderLine_PT."Variant Code");
                        PhysInvOrderLine_PT.TestField("BET FN Colour", ItemVariant_LT."BET FN Colour");
                        PhysInvOrderLine_PT.TestField("BET FN Size Run", ItemVariant_LT."BET FN Size Run");
                        PhysInvOrderLine_PT.TestField("BET FN Size", ItemVariant_LT."BET FN Size");
                    end else begin
                        ItemVariant_LT.SetRange("Item No.", PhysInvOrderLine_PT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Colour", PhysInvOrderLine_PT."BET FN Colour");
                        ItemVariant_LT.SetRange("BET FN Size Run", PhysInvOrderLine_PT."BET FN Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", PhysInvOrderLine_PT."BET FN Size");
                        ItemVariant_LT.FindFirst();
                        PhysInvOrderLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end;
    end;

    procedure CheckChangeOK_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"; var xPhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        if (PhysInvtOrderLine_PT."Qty. Recorded (Base)" <> 0) then
            if (PhysInvtOrderLine_PT."BET FN Colour" <> xPhysInvtOrderLine_PT."BET FN Colour") or (PhysInvtOrderLine_PT."BET FN Size Run" <> xPhysInvtOrderLine_PT."BET FN Size Run") or (PhysInvtOrderLine_PT."BET FN Size" <> xPhysInvtOrderLine_PT."BET FN Size") then
                Error(AttributeChangeNotAllowedErr);
    end;

    [Obsolete('#38558: replaced by GetGTINValues. Switch to the new function immediately.', '26.3')]
    procedure GetEANValues_FN(EAN_P: Code[20]; var PhysInvOrderLine_PT: Record "Phys. Invt. Order Line")
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
        ItemVariant_LT: Record "Item Variant";
    begin
        if EAN_P <> '' then begin
            EAN_LT.Get(EAN_P);
            PhysInvOrderLine_PT."Item No." := EAN_LT."Item No.";
            PhysInvOrderLine_PT.Validate(PhysInvOrderLine_PT."Item No.");
            PhysInvOrderLine_PT."BET FN Ident Nos Type Enum" := PhysInvOrderLine_PT."BET FN Ident Nos Type Enum"::GTIN;
            PhysInvOrderLine_PT."BET FN EAN Code" := EAN_P;
            ItemVariant_LT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
            PhysInvOrderLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
            PhysInvOrderLine_PT."BET FN Size Run" := EAN_LT."Size Run";
            PhysInvOrderLine_PT.Validate(PhysInvOrderLine_PT."BET FN Size", EAN_LT.Size);

            PhysInvOrderLine_PT.Validate("BET FN Size");
        end;
    end;

    procedure GetGTINValues(GTIN: Code[50]; var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
    begin
        if GTIN = '' then
            exit;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", GTIN);
        ItemReference.FindFirst();

        PhysInvtOrderLine.Validate(PhysInvtOrderLine."Item No.", ItemReference."Item No.");
        PhysInvtOrderLine."BET FN Ident Nos Type Enum" := PhysInvtOrderLine."BET FN Ident Nos Type Enum"::GTIN;
        PhysInvtOrderLine."BET FN GTIN Code" := GTIN;

        ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
        PhysInvtOrderLine."BET FN Colour" := ItemVariant."BET FN Colour";
        PhysInvtOrderLine."BET FN Size Run" := ItemReference."BET FN Size Run";
        PhysInvtOrderLine.Validate("BET FN Size", ItemReference."BET FN Size");
    end;

    procedure CalcCostAmount_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        if PhysInvtOrderLine_PT."Unit Cost" = 0 then
            PhysInvtOrderLine_PT."BET FN Cost Amount" := 0
        else
            PhysInvtOrderLine_PT."BET FN Cost Amount" := (PhysInvtOrderLine_PT."Unit Cost" * PhysInvtOrderLine_PT."Pos. Qty. (Base)") -
                             (PhysInvtOrderLine_PT."Unit Cost" * PhysInvtOrderLine_PT."Neg. Qty. (Base)");
    end;


    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    procedure GetEAN_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"): Boolean
    var
#pragma warning disable AL0432
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        if (PhysInvtOrderLine_PT."BET FN Ident Nos Type Enum" <> PhysInvtOrderLine_PT."BET FN Ident Nos Type Enum"::Default) and (PhysInvtOrderLine_PT."Variant Code" = '') then
            exit;
        if EAN_LT.GetEAN_FN(PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", EAN_LT) then
            PhysInvtOrderLine_PT."BET FN EAN Code" := EAN_LT.Code
    end;

    procedure GetGTIN(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"): Boolean
    var
        ItemReference: Record "Item Reference";
    begin
        if (PhysInvtOrderLine."BET FN Ident Nos Type Enum" <> PhysInvtOrderLine."BET FN Ident Nos Type Enum"::Default) and (PhysInvtOrderLine."Variant Code" = '') then
            exit;

        if ItemReference.BETFNGetGTIN(PhysInvtOrderLine."Item No.", PhysInvtOrderLine."Variant Code", ItemReference) then
            PhysInvtOrderLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    procedure OnAfterValidateItemNo(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        SizeRunAssi_LT: Record "BET FN Size Runs Assigned";
        Item_LT: Record Item;
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        Item_LT.Get(PhysInvtOrderLine_PT."Item No.");
        PhysInvtOrderHeader_LT.Get(PhysInvtOrderLine_PT."Document No.");
        PhysInvtOrderLine_PT."BET FN Season" := Item_LT."BET FN Season";
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Ident Nos Type Enum", Item_LT."BET FN Ident Nos Type Enum");
        SizeRunAssi_LT.Reset();
        SizeRunAssi_LT.SetRange("Item No.", PhysInvtOrderLine_PT."Item No.");
        if SizeRunAssi_LT.FindSet() and (SizeRunAssi_LT.Next() = 0) then
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Size Run", SizeRunAssi_LT."Size Run");
        ColourAssi_LT.Reset();
        ColourAssi_LT.SetRange("Item No.", PhysInvtOrderLine_PT."Item No.");
        if ColourAssi_LT.FindSet() and (ColourAssi_LT.Next() = 0) then
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Colour", ColourAssi_LT."Colour Code");

        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", '', PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
        PhysInvtOrderLine_PT."BET FN Label Price" := Item_LT."BET FN Label Price LCY";
        PhysInvtOrderLine_PT."BET FN Brand" := Item_LT."BET FN Brand";
        PhysInvtOrderLine_PT."BET FN Division" := Item_LT."BET FN Division";
        PhysInvtOrderLine_PT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
        PhysInvtOrderLine_PT."Item Category Code" := Item_LT."Item Category Code";
        PhysInvtOrderLine_PT."BET FN No 2" := Item_LT."No. 2";
        // Konsignationstyp & ggf. abweichende Buchungsgruppen holen...
        ConsignmentMgt_LC.SetConsignmentValuesOnPhyInventoryOrderLine(PhysInvtOrderLine_PT, PhysInvtOrderLine_PT.FieldNo(PhysInvtOrderLine_PT."Item No."));

    end;

    procedure OnAfterValidateVariantCode(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        Item_LT: Record Item;
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        if PhysInvtOrderLine_PT."BET FN Ident Nos Type Enum" <> PhysInvtOrderLine_PT."BET FN Ident Nos Type Enum"::Default then
            VerifyFashionAttributes(PhysInvtOrderLine_PT, PhysInvtOrderLine_PT.FieldNo("Variant Code"));

        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", '', PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
        GetGTIN(PhysInvtOrderLine_PT);

        //Beschreibung aufgrund Variantenvalidierung leer
        if PhysInvtOrderLine_PT.Description = '' then begin
            Item_LT.Get(PhysInvtOrderLine_PT."Item No.");
            PhysInvtOrderLine_PT.Description := Item_LT.Description;
            PhysInvtOrderLine_PT."Description 2" := Item_LT."Description 2";
        end;
    end;

    procedure OnAfterValidateLocationCode(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        PhysInvtOrderHeader.Get(PhysInvtOrderLine_PT."Document No.");
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Gross Sales Price LCY", BETFNSalesPriceCalcFuncs.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", '', PhysInvtOrderHeader."Order Date"));
        //--> für Standardartikel

        #region [shadow-stock]
        if Location.Get(PhysInvtOrderLine_PT."Location Code") and Location."BET FN Shadow Location" then begin
            BETFNFashionSetup.Get();
            if BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp" = '' then
                Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());

            if PhysInvtOrderLine_PT."Inventory Posting Group" <> BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp" then
                PhysInvtOrderLine_PT."Inventory Posting Group" := BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp";
        end;
        #endregion [shadow-stock]
    end;

    procedure OnAfterValidateUnitCost(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        CalcCostAmount_FN(PhysInvtOrderLine_PT);
    end;

    procedure OnAfterValidatePosQtyBase(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        OnAfterValidateUnitCost(PhysInvtOrderLine_PT);
    end;

    procedure OnAfterValidateNegQtyBase_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        OnAfterValidateUnitCost(PhysInvtOrderLine_PT);
    end;

    procedure ResetOnRecordingLinesSelection(var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ResetQst: Label 'Do you want to reset On Recording Lines for %1 Phys. Invt. Order Lines?', Comment = '%1 = number of Phys. Invt. Order Lines';
    begin
        if ConfirmManagement.GetResponse(StrSubstNo(ResetQst, PhysInvtOrderLine.Count()), false) then begin
            PhysInvtOrderLine.SetRange("No. Finished Rec.-Lines", 0);
            if PhysInvtOrderLine.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(PhysInvtOrderLine.Count(), CopyStr(PhysInvtOrderLine.TableCaption(), 1, 100));
                repeat
                    BETFNDialogMgt.UpdateDialog(1);
                    PhysInvtOrderLine.Validate("On Recording Lines", false);
                    PhysInvtOrderLine.Modify(true);
                until PhysInvtOrderLine.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end
        end;
    end;

    procedure VerifyFashionAttributes(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; CalledByFieldNo: Integer)
    var
        ItemVariant: Record "Item Variant";
        IsHandled: Boolean;
    begin
        // Get() Size Run, Size, Colour, Item Variant for given attributes
        if PhysInvtOrderLine."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo = PhysInvtOrderLine.FieldNo("Variant Code"):
                if PhysInvtOrderLine."Variant Code" = '' then begin
                    PhysInvtOrderLine."BET FN Size Run" := '';
                    PhysInvtOrderLine."BET FN Size" := '';
                    PhysInvtOrderLine."BET FN Colour" := '';
                end
                else begin
                    OnBeforeVerifyFashionAttributes(PhysInvtOrderLine, IsHandled);
                    if not IsHandled then begin
                        ItemVariant.Get(PhysInvtOrderLine."Item No.", PhysInvtOrderLine."Variant Code");
                        PhysInvtOrderLine."BET FN Size Run" := ItemVariant."BET FN Size Run";
                        PhysInvtOrderLine."BET FN Size" := ItemVariant."BET FN Size";
                        PhysInvtOrderLine."BET FN Colour" := ItemVariant."BET FN Colour";
                    end;
                end;
            (CalledByFieldNo = PhysInvtOrderLine.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo = PhysInvtOrderLine.FieldNo("BET FN Size")) or
            (CalledByFieldNo = PhysInvtOrderLine.FieldNo("BET FN Colour")):
                if (PhysInvtOrderLine."BET FN Size Run" <> '') and (PhysInvtOrderLine."BET FN Size" <> '') and (PhysInvtOrderLine."BET FN Colour" <> '') then begin
                    IsHandled := false;
                    OnBeforeGetItemVariant(PhysInvtOrderLine, IsHandled);
                    if not IsHandled then begin
                        GetItemVariant(ItemVariant, PhysInvtOrderLine."Item No.", PhysInvtOrderLine."BET FN Size Run", PhysInvtOrderLine."BET FN Size", PhysInvtOrderLine."BET FN Colour", true);
                        if ItemVariant.Code <> PhysInvtOrderLine."Variant Code" then
                            PhysInvtOrderLine.Validate("Variant Code", ItemVariant.Code);
                    end;
                end
                else
                    if PhysInvtOrderLine."Variant Code" <> '' then begin
                        PhysInvtOrderLine."Variant Code" := '';
                        PhysInvtOrderLine."BET FN GTIN Code" := '';
                    end;
        end;
    end;

    local procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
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

    procedure ValidateIdentNosType_FN(var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        Item: Record Item;
        ItemCat_LT: Record "Item Category";
    begin
        // Sync new Enum field back to old Option field for backward compatibility
#pragma warning disable AL0432
        PhysInvtOrderLine."BET FN Identification Nos Type" := PhysInvtOrderLine."BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432
        if (PhysInvtOrderLine."Item No." <> '') then begin
            if Item."No." <> PhysInvtOrderLine."Item No." then
                Item.Get(PhysInvtOrderLine."Item No.");

            PhysInvtOrderLine.TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
        end else
            if PhysInvtOrderLine."Item Category Code" <> '' then begin
                ItemCat_LT.Get(PhysInvtOrderLine."Item Category Code");
                PhysInvtOrderLine.TestField("BET FN Ident Nos Type Enum", ItemCat_LT."BET FN Def Ident Nos Type Enum");
            end;
    end;

    procedure ValidateSizeRun_FN(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; var xPhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        SizesAssi_LT: Record "BET FN Sizes Assigned";
    begin
        if PhysInvtOrderLine."BET FN Size Run" <> '' then begin
            SizesAssi_LT.Reset();
            SizesAssi_LT.SetRange("Size Run", PhysInvtOrderLine."BET FN Size Run");
            if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                PhysInvtOrderLine.Validate("BET FN Size", SizesAssi_LT.Size);
        end;
        VerifyFashionAttributes(PhysInvtOrderLine, PhysInvtOrderLine.FieldNo("BET FN Size Run"));
        CheckChangeOK_FN(PhysInvtOrderLine, xPhysInvtOrderLine);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeVerifyFashionAttributes(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetItemVariant(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; var IsHandled: Boolean)
    begin
    end;
}

