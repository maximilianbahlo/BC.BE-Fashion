codeunit 5138721 "Phys. Invt. Record Line Func."
{
    // beterna CLI 31.07.19 Objekt angelegt, COde-Isolierung: - FN-Funktionen aus TAB5878 "Phys. Invt. Record Line" ausgelagert, Funktionsaufrufe angepasst:
    //                                                             - GetVariant_FN
    //                                                             - CheckChangeOK_FN
    //                                                             - GetEANValues_FN
    //                                                             - GetEAN_FN
    //                                                        - Kommentare aus TAB5878 "Phys. Invt. Record Line" übernommen:
    //                                                             - BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    //                                                             - BEDAV SF 22.02.16 Zentrale EAN FKT.
    // beterna CLI 23.08.19 Code-Isolierung: - FN-Code aus TAB5878 "Phys. Invt. Record Line" ausgelagert
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetVariant_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 31.07.19 aus TAB5878 Phys. Invt. Record Line
        if (PhysInvRecLine_PT."Ident Numbers Type" <> PhysInvRecLine_PT."Ident Numbers Type"::Default) then
            if (PhysInvRecLine_PT."Item No." <> '') then
                if (PhysInvRecLine_PT.Colour = '') or (PhysInvRecLine_PT."Size Run" = '') or (PhysInvRecLine_PT.Size = '') then
                    if PhysInvRecLine_PT."Variant Code" <> '' then
                        PhysInvRecLine_PT."Variant Code" := ''
                    else
                        if PhysInvRecLine_PT."Variant Code" <> '' then begin
                            ItemVariant_LT.Get(PhysInvRecLine_PT."Item No.", PhysInvRecLine_PT."Variant Code");
                            PhysInvRecLine_PT.TestField(Colour, ItemVariant_LT.Colour);
                            PhysInvRecLine_PT.TestField("Size Run", ItemVariant_LT."Size Run");
                            PhysInvRecLine_PT.TestField(Size, ItemVariant_LT.Size);
                        end else begin
                            ItemVariant_LT.SetRange("Item No.", PhysInvRecLine_PT."Item No.");
                            ItemVariant_LT.SetRange(Colour, PhysInvRecLine_PT.Colour);
                            ItemVariant_LT.SetRange("Size Run", PhysInvRecLine_PT."Size Run");
                            ItemVariant_LT.SetRange(Size, PhysInvRecLine_PT.Size);
                            ItemVariant_LT.FindFirst();
                            PhysInvRecLine_PT."Variant Code" := ItemVariant_LT.Code;
                        end;
        GetEAN_FN(PhysInvRecLine_PT);
        ;
    end;

    [Scope('OnPrem')]
    procedure CheckChangeOK_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line"; xPhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        // beterna CLI 31.07.19 aus TAB5878 Phys. Invt. Record Line
        if (PhysInvRecLine_PT.Quantity <> 0) then
            if (PhysInvRecLine_PT.Colour <> xPhysInvRecLine_PT.Colour) or (PhysInvRecLine_PT."Size Run" <> xPhysInvRecLine_PT."Size Run") or (PhysInvRecLine_PT.Size <> xPhysInvRecLine_PT.Size) then
                Error(AttributeChangeNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var PhysInvRecLine_PT: Record "Phys. Invt. Record Line")
    var
        EAN_LT: Record EAN;
    begin
        // beterna CLI 31.07.19 aus TAB5878 Phys. Invt. Record Line
        if EANNo_P <> '' then begin
            EAN_LT.Get(EANNo_P);
            PhysInvRecLine_PT."Item No." := EAN_LT."Item No.";
            PhysInvRecLine_PT.Validate(PhysInvRecLine_PT."Item No.");
            PhysInvRecLine_PT."EAN-Code" := EANNo_P;
            PhysInvRecLine_PT.Colour := EAN_LT."Colour Code";
            // BEDAV USC 15.10.15
            PhysInvRecLine_PT."Statistic Colour Code" := EAN_LT."Statistic Colour Code";
            // BEDAV USC 15.10.15
            PhysInvRecLine_PT."Size Run" := EAN_LT."Size Run";
            PhysInvRecLine_PT.Size := EAN_LT.Size;
            PhysInvRecLine_PT."Ident Numbers Type" := PhysInvRecLine_PT."Ident Numbers Type"::EAN;

            PhysInvRecLine_PT.Validate(Size);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetEAN_FN(var PhysInvRecLine_PT: Record "Phys. Invt. Record Line"): Boolean
    var
        EAN_LT: Record EAN;
    begin
        // beterna CLI 31.07.19 aus TAB5878 Phys. Invt. Record Line
        if (PhysInvRecLine_PT."Ident Numbers Type" <> PhysInvRecLine_PT."Ident Numbers Type"::Default) and (PhysInvRecLine_PT."Variant Code" = '') then
            exit;

        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(PhysInvRecLine_PT."Item No.", PhysInvRecLine_PT."Variant Code", EAN_LT) then
            PhysInvRecLine_PT."EAN-Code" := EAN_LT.Code
        // ...BEDAV SF 22.02.16
    end;

    [Scope('OnPrem')]
    procedure OnBeforeInsert_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    begin
        // beterna CLI 23.08.19 aus TAB5878 "Phys. Invt. Record Line" OnInsert
        PhysInvtRecordLine_PT."Created from User" := UserId();
        PhysInvtRecordLine_PT."Date Recorded" := WorkDate();
        PhysInvtRecordLine_PT."Time Recorded" := Time();

    end;

    [Scope('OnPrem')]
    procedure OnValidateItemNoOnAfterInitFromTempRecord_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line"; TempPhysInvtRecordLine_PT: Record "Phys. Invt. Record Line" temporary)
    begin
        // beterna CLI 23.08.19 aus TAB 5878 "Phys. Invt. Record Line" Item No. OnValidate
        PhysInvtRecordLine_PT."Loc. Code (Phys. Invt. File)" := TempPhysInvtRecordLine_PT."Loc. Code (Phys. Invt. File)";
        PhysInvtRecordLine_PT."Quantity (Phys. Invt. File)" := TempPhysInvtRecordLine_PT."Quantity (Phys. Invt. File)";
        PhysInvtRecordLine_PT."EAN-Code (Phys. Invt. File)" := TempPhysInvtRecordLine_PT."EAN-Code (Phys. Invt. File)";
        PhysInvtRecordLine_PT."Inventory Zone" := TempPhysInvtRecordLine_PT."Inventory Zone";
        PhysInvtRecordLine_PT."Import Type" := TempPhysInvtRecordLine_PT."Import Type";
        PhysInvtRecordLine_PT."Source Type" := TempPhysInvtRecordLine_PT."Source Type";
        PhysInvtRecordLine_PT."Source Subtype" := TempPhysInvtRecordLine_PT."Source Subtype";
        PhysInvtRecordLine_PT."Source No." := TempPhysInvtRecordLine_PT."Source No.";
        PhysInvtRecordLine_PT."Source Line No." := TempPhysInvtRecordLine_PT."Source Line No.";
        PhysInvtRecordLine_PT."Source Subline No." := TempPhysInvtRecordLine_PT."Source Subline No.";

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateItemNo_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    var
        Item_LT: Record Item;
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna CLI 23.08.19 aus TAB 5878 "Phys. Invt. Record Line" Item No. OnValidate
        Item_LT.Get(PhysInvtRecordLine_PT."Item No.");
        PhysInvtRecordLine_PT."Item Category Code" := Item_LT."Item Category Code";
        PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."Ident Numbers Type", Item_LT."Ident Numbers Type");
        // KONSI BEDAV CZ 14.03.16...
        // Konsignationstyp & ggf. abweichende Buchungsgruppen holen...
        ConsignmentMgt_LC.SetConsignmentValuesOnPhyInventoryRecordingOrderLine(PhysInvtRecordLine_PT, PhysInvtRecordLine_PT.FieldNo("Item No."));

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateVariantCode_FN(var PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 23.08.19 aus TAB 5878 "Phys. Invt. Record Line" Variant Code OnValidate
        ItemVariant_LT.Get(PhysInvtRecordLine_PT."Item No.", PhysInvtRecordLine_PT."Variant Code");
        PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT.Colour, ItemVariant_LT.Colour);
        PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT."Size Run", ItemVariant_LT."Size Run");
        PhysInvtRecordLine_PT.Validate(PhysInvtRecordLine_PT.Size, ItemVariant_LT.Size);
        GetEAN_FN(PhysInvtRecordLine_PT);

    end;
}

