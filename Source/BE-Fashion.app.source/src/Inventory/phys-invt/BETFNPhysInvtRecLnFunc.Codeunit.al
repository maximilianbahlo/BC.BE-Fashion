/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138721 "BET FN Phys Invt Rec Ln Func"
{
    Access = Public;

    procedure GetVariant_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        if (PhysInvRecLine_PT."BET FN Identification Nos Type" <> PhysInvRecLine_PT."BET FN Identification Nos Type"::Default) then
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
        GetEAN_FN(PhysInvRecLine_PT);
        ;
    end;

    procedure CheckChangeOK_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line"; xPhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        if (PhysInvRecLine_PT.Quantity <> 0) then
            if (PhysInvRecLine_PT."BET FN Colour" <> xPhysInvRecLine_PT."BET FN Colour") or (PhysInvRecLine_PT."BET FN Size Run" <> xPhysInvRecLine_PT."BET FN Size Run") or (PhysInvRecLine_PT."BET FN Size" <> xPhysInvRecLine_PT."BET FN Size") then
                Error(AttributeChangeNotAllowedErr);
    end;

    procedure GetEANValues_FN(EANNo_P: Code[20]; var PhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        EAN_LT: Record "BET FN EAN";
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
            PhysInvRecLine_PT."BET FN Identification Nos Type" := PhysInvRecLine_PT."BET FN Identification Nos Type"::EAN;
            OnAfterSetEANValues(PhysInvRecLine_PT, EAN_LT);

            PhysInvRecLine_PT.Validate("BET FN Size");
        end;
    end;

    procedure GetEAN_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
    begin
        if (PhysInvRecLine_PT."BET FN Identification Nos Type" <> PhysInvRecLine_PT."BET FN Identification Nos Type"::Default) and (PhysInvRecLine_PT."Variant Code" = '') then
            exit;
        if EAN_LT.GetEAN_FN(PhysInvRecLine_PT."Item No.", PhysInvRecLine_PT."Variant Code", EAN_LT) then
            PhysInvRecLine_PT."BET FN EAN Code" := EAN_LT.Code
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
        PhysInvtRecordLine_PT."BET FN EAN Code Phys Invt File" := TempPhysInvtRecordLine_PT."BET FN EAN Code Phys Invt File";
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
        PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
    end;

    procedure OnAfterValidateVariantCode_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    var
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        if PhysInvtRecordLine_PT."BET FN Identification Nos Type" <> PhysInvtRecordLine_PT."BET FN Identification Nos Type"::Default then begin
            if PhysInvtRecordLine_PT."Variant Code" <> '' then begin
                ItemVariant_LT.Get(PhysInvtRecordLine_PT."Item No.", PhysInvtRecordLine_PT."Variant Code");
                OnBeforeValidateFashionAttributes(PhysInvtRecordLine_PT, ItemVariant_LT, IsHandled);
                if not IsHandled then begin
                    PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
                    PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Size Run", ItemVariant_LT."BET FN Size Run");
                    PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
                end;
            end;
            GetEAN_FN(PhysInvtRecordLine_PT);
        end
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckVariantCode(PhysInvRecLine: Record "Phys. Invt. Record Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetEANValues(var PhysInvRecLine: Record "Phys. Invt. Record Line"; EAN_LT: Record "BET FN EAN")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateFashionAttributes(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line"; ItemVariant_LT: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;
}

