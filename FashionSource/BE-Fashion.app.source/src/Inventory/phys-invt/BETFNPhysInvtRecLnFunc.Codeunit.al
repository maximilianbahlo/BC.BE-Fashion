/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138721 "BET FN Phys Invt Rec Ln Func"
{
    Access = Public;
    Permissions = tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r;

    procedure GetVariant_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        if (PhysInvRecLine_PT."BET FN Ident Nos Type Enum" <> PhysInvRecLine_PT."BET FN Ident Nos Type Enum"::Default) then
            if (PhysInvRecLine_PT."Item No." <> '') then
                if (PhysInvRecLine_PT."BET FN Colour" = '') or (PhysInvRecLine_PT."BET FN Size Run" = '') or (PhysInvRecLine_PT."BET FN Size" = '') then begin
                    OnBeforeCheckVariantCode(PhysInvRecLine_PT, IsHandled);
                    if not IsHandled then
                        if PhysInvRecLine_PT."Variant Code" <> '' then
                            PhysInvRecLine_PT."Variant Code" := ''
                end else
                    if PhysInvRecLine_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(PhysInvRecLine_PT."Item No.", PhysInvRecLine_PT."Variant Code");
                        PhysInvRecLine_PT.TestField("BET FN Colour", ItemVariant_LT."BET FN Colour");
                        PhysInvRecLine_PT.TestField("BET FN Size Run", ItemVariant_LT."BET FN Size Run");
                        PhysInvRecLine_PT.TestField("BET FN Size", ItemVariant_LT."BET FN Size");
                    end else begin
                        ItemVariant_LT.SetRange("Item No.", PhysInvRecLine_PT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Colour", PhysInvRecLine_PT."BET FN Colour");
                        ItemVariant_LT.SetRange("BET FN Size Run", PhysInvRecLine_PT."BET FN Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", PhysInvRecLine_PT."BET FN Size");
                        ItemVariant_LT.FindFirst();
                        PhysInvRecLine_PT."Variant Code" := ItemVariant_LT.Code;
                    end;

        GetGTIN(PhysInvRecLine_PT);
    end;

    procedure CheckChangeOK_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line"; xPhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        if (PhysInvRecLine_PT.Quantity <> 0) then
            if (PhysInvRecLine_PT."BET FN Colour" <> xPhysInvRecLine_PT."BET FN Colour") or (PhysInvRecLine_PT."BET FN Size Run" <> xPhysInvRecLine_PT."BET FN Size Run") or (PhysInvRecLine_PT."BET FN Size" <> xPhysInvRecLine_PT."BET FN Size") then
                Error(AttributeChangeNotAllowedErr);
    end;

    [Obsolete('#38558: replaced by GetGTINValues. Switch to the new function immediately.', '26.3')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var PhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
#pragma warning disable AL0432
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        if EANNo_P <> '' then begin
            EAN_LT.Get(EANNo_P);
            PhysInvRecLine_PT."Item No." := EAN_LT."Item No.";
            PhysInvRecLine_PT.Validate(PhysInvRecLine_PT."Item No.");
            PhysInvRecLine_PT."BET FN EAN Code" := EANNo_P;
            PhysInvRecLine_PT."BET FN Colour" := EAN_LT."Colour Code";
            PhysInvRecLine_PT."BET FN Statistic Colour Code" := EAN_LT."Statistic Colour Code";
            PhysInvRecLine_PT."BET FN Size Run" := EAN_LT."Size Run";
            PhysInvRecLine_PT."BET FN Size" := EAN_LT.Size;
            PhysInvRecLine_PT."BET FN Ident Nos Type Enum" := PhysInvRecLine_PT."BET FN Ident Nos Type Enum"::GTIN;
#pragma warning disable AL0432            
            OnAfterSetEANValues(PhysInvRecLine_PT, EAN_LT);
#pragma warning restore AL0432

            PhysInvRecLine_PT.Validate("BET FN Size");
        end;
    end;

    procedure GetGTINValues(GTIN: Code[50]; var PhysInvtRecordLine: Record "Phys. Invt. Record Line")
    var
        ItemReference: Record "Item Reference";
    begin
        if GTIN = '' then
            exit;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", GTIN);
        ItemReference.FindFirst(); // must exist

        PhysInvtRecordLine.Validate("Item No.", ItemReference."Item No.");
        PhysInvtRecordLine."BET FN GTIN Code" := GTIN;
        PhysInvtRecordLine."BET FN Colour" := ItemReference."BET FN Colour";
        PhysInvtRecordLine."BET FN Size Run" := ItemReference."BET FN Size Run";
        PhysInvtRecordLine."BET FN Size" := ItemReference."BET FN Size";
        PhysInvtRecordLine."BET FN Ident Nos Type Enum" := PhysInvtRecordLine."BET FN Ident Nos Type Enum"::GTIN;

        OnAfterSetGTINValues(PhysInvtRecordLine, ItemReference);

        PhysInvtRecordLine.Validate("BET FN Size");
    end;

    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    procedure GetEAN_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line"): Boolean
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        if (PhysInvRecLine_PT."BET FN Ident Nos Type Enum" <> PhysInvRecLine_PT."BET FN Ident Nos Type Enum"::Default) and (PhysInvRecLine_PT."Variant Code" = '') then
            exit;
        if EAN_LT.GetEAN_FN(PhysInvRecLine_PT."Item No.", PhysInvRecLine_PT."Variant Code", EAN_LT) then
            PhysInvRecLine_PT."BET FN EAN Code" := EAN_LT.Code
    end;

    procedure GetGTIN(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"): Boolean
    var
        ItemReference: Record "Item Reference";
    begin
        if (PhysInvtRecordLine."BET FN Ident Nos Type Enum" <> PhysInvtRecordLine."BET FN Ident Nos Type Enum"::Default) and (PhysInvtRecordLine."Variant Code" = '') then
            exit;

        if ItemReference.BETFNGetGTIN(PhysInvtRecordLine."Item No.", PhysInvtRecordLine."Variant Code", ItemReference) then
            PhysInvtRecordLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    procedure FillFNFielsOnPhysInvtRecordLine(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    begin
        PhysInvtRecordLine_PT."Date Recorded" := WorkDate();
        PhysInvtRecordLine_PT."Time Recorded" := Time();
    end;

    procedure FillFNFielsOnPhysInvtRecordLineFromTempRec(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line"; TempPhysInvtRecordLine_PT: Record "Phys. Invt. Record Line" temporary)
    begin
        PhysInvtRecordLine_PT."BET FN Loc Code Phys Invt File" := TempPhysInvtRecordLine_PT."BET FN Loc Code Phys Invt File";
        PhysInvtRecordLine_PT."BET FN Quantity Phys Invt File" := TempPhysInvtRecordLine_PT."BET FN Quantity Phys Invt File";
        PhysInvtRecordLine_PT."BET FN GTIN Code Phys Inv File" := TempPhysInvtRecordLine_PT."BET FN GTIN Code Phys Inv File";
        PhysInvtRecordLine_PT."BET FN Inventory Zone" := TempPhysInvtRecordLine_PT."BET FN Inventory Zone";
        PhysInvtRecordLine_PT."BET FN Import Type" := TempPhysInvtRecordLine_PT."BET FN Import Type";
        PhysInvtRecordLine_PT."BET FN Source Type" := TempPhysInvtRecordLine_PT."BET FN Source Type";
        PhysInvtRecordLine_PT."BET FN Source Subtype" := TempPhysInvtRecordLine_PT."BET FN Source Subtype";
        PhysInvtRecordLine_PT."BET FN Source No" := TempPhysInvtRecordLine_PT."BET FN Source No";
        PhysInvtRecordLine_PT."BET FN Source Line No" := TempPhysInvtRecordLine_PT."BET FN Source Line No";
        PhysInvtRecordLine_PT."BET FN Source Subline No" := TempPhysInvtRecordLine_PT."BET FN Source Subline No";
    end;

    procedure OnAfterValidateItemNo_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Get(PhysInvtRecordLine_PT."Item No.");
        PhysInvtRecordLine_PT."BET FN Item Category Code" := Item_LT."Item Category Code";
        PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Ident Nos Type Enum", Item_LT."BET FN Ident Nos Type Enum");
    end;

    procedure OnAfterValidateVariantCode_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    var
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        if PhysInvtRecordLine_PT."BET FN Ident Nos Type Enum" <> PhysInvtRecordLine_PT."BET FN Ident Nos Type Enum"::Default then begin
            if PhysInvtRecordLine_PT."Variant Code" <> '' then begin
                ItemVariant_LT.Get(PhysInvtRecordLine_PT."Item No.", PhysInvtRecordLine_PT."Variant Code");
                OnBeforeValidateFashionAttributes(PhysInvtRecordLine_PT, ItemVariant_LT, IsHandled);
                if not IsHandled then begin
                    PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
                    PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Size Run", ItemVariant_LT."BET FN Size Run");
                    PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
                end;
            end;
            GetGTIN(PhysInvtRecordLine_PT);
        end
    end;

    procedure ValidateIdentNosType_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    var
        Item: Record Item;
        ItemCat_LT: Record "Item Category";
    begin
        if (PhysInvtRecordLine_PT."Item No." <> '') then begin
            if Item."No." <> PhysInvtRecordLine_PT."Item No." then
                Item.Get(PhysInvtRecordLine_PT."Item No.");

            PhysInvtRecordLine_PT.TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
        end else
            if PhysInvtRecordLine_PT."BET FN Item Category Code" <> '' then begin
                ItemCat_LT.Get(PhysInvtRecordLine_PT."BET FN Item Category Code");
                PhysInvtRecordLine_PT.TestField("BET FN Ident Nos Type Enum", ItemCat_LT."BET FN Def Ident Nos Type Enum");
            end;
    end;

    procedure ValidateSizeRun_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line"; var xPhysInvtRecordLine_PT: Record "Phys. Invt. Record Line"; CurrFieldNo: Integer)
    var
        SizesAssi_LT: Record "BET FN Sizes Assigned";
    begin
        if (CurrFieldNo = PhysInvtRecordLine_PT.FieldNo("BET FN Size Run")) and (PhysInvtRecordLine_PT."BET FN Size Run" <> xPhysInvtRecordLine_PT."BET FN Size Run") then begin
            PhysInvtRecordLine_PT.TestField("Lot No.", '');
            PhysInvtRecordLine_PT.TestField("Serial No.", '');
            PhysInvtRecordLine_PT.TestField("BET FN GTIN Code", '');
        end;

        if PhysInvtRecordLine_PT."BET FN Size Run" <> '' then begin
            SizesAssi_LT.Reset();
            SizesAssi_LT.SetRange("Size Run", PhysInvtRecordLine_PT."BET FN Size Run");
            if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                PhysInvtRecordLine_PT.Validate("BET FN Size", SizesAssi_LT.Size);
        end;
        GetVariant_FN(PhysInvtRecordLine_PT);
        CheckChangeOK_FN(PhysInvtRecordLine_PT, xPhysInvtRecordLine_PT);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckVariantCode(PhysInvRecLine: Record "Phys. Invt. Record Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#38558: replaced by OnAfterSetGTINValues. Switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnAfterSetEANValues(var PhysInvRecLine: Record "Phys. Invt. Record Line"; EAN_LT: Record "BET FN EAN")
#pragma warning restore AL0432    
    begin
    end;

    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnAfterSetGTINValues(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; ItemReference: Record "Item Reference")
#pragma warning restore AL0432    
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateFashionAttributes(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line"; ItemVariant_LT: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;
}

