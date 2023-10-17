/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138723 "BET FN Phys Invt Ord Ln Func"
{
    // CLI 01.08.2019 - Objekt angelegt, Code-Isolierung: - FN-Funktionen aus TAB5876 "Phys. Invt. Order Line" ausgelagert:
    //                                                    - GetVariant_FN
    //                                                    - CheckChangeOK_FN
    //                                                    - GetEANValues_FN
    //                                                    - CalcCostAmount_FN
    //                                                    - GetEAN_FN
    //                                                    - Kommentare aus TAB5876 "Phys. Invt. Order Line" übernommen:
    //                                                    - BEDAV SF 22.02.16 Zentrale EAN FKT.
    // CLI 19.08.2019 - Code-Isolierung: FN-Code aus Triggern ausgelagert.
    // CLI 21.08.2019 - Code-Isolierung: FN-Code aus Triggern ausgelagert.
    // KWE 05.09.2019 - "OnCreateDim_FN" aus TAB5876 ausgelagert.
    // KWE 06.09.2019 - "OnAfterValidateLocationCode_FN" erweitert.
    // KWE 06.01.2020 - Event aus bc15cu2 angepasst.
    // FD  16.07.2021 - #14998 Setzen der Description nach Variantenvalidierung in OnAfterValidateVariantCode().


    trigger OnRun()
    begin
    end;

    procedure GetVariant_FN(var PhysInvOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if (PhysInvOrderLine_PT."BET FN Identification Nos Type" <> PhysInvOrderLine_PT."BET FN Identification Nos Type"::Default) then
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
                        PhysInvOrderLine_PT."Variant Code" := ItemVariant_LT.Code;
                    end;
    end;

    procedure CheckChangeOK_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"; var xPhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if (PhysInvtOrderLine_PT."Qty. Recorded (Base)" <> 0) then
            if (PhysInvtOrderLine_PT."BET FN Colour" <> xPhysInvtOrderLine_PT."BET FN Colour") or (PhysInvtOrderLine_PT."BET FN Size Run" <> xPhysInvtOrderLine_PT."BET FN Size Run") or (PhysInvtOrderLine_PT."BET FN Size" <> xPhysInvtOrderLine_PT."BET FN Size") then
                Error(AttributeChangeNotAllowedErr);
    end;

    procedure GetEANValues_FN(EAN_P: Code[20]; var PhysInvOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        EAN_LT: Record "BET FN EAN";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if EAN_P <> '' then begin
            EAN_LT.Get(EAN_P);
            PhysInvOrderLine_PT."Item No." := EAN_LT."Item No.";
            PhysInvOrderLine_PT.Validate(PhysInvOrderLine_PT."Item No.");
            PhysInvOrderLine_PT."BET FN Identification Nos Type" := PhysInvOrderLine_PT."BET FN Identification Nos Type"::EAN;
            PhysInvOrderLine_PT."BET FN EAN Code" := EAN_P;
            ItemVariant_LT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
            PhysInvOrderLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
            PhysInvOrderLine_PT."BET FN Size Run" := EAN_LT."Size Run";
            PhysInvOrderLine_PT.Validate(PhysInvOrderLine_PT."BET FN Size", EAN_LT.Size);
            PhysInvOrderLine_PT."Unit Cost" := EAN_LT."Unit Cost (LCY)";

            PhysInvOrderLine_PT.Validate("BET FN Size");
        end;
    end;

    procedure CalcCostAmount_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if PhysInvtOrderLine_PT."Unit Cost" = 0 then
            PhysInvtOrderLine_PT."BET FN Cost Amount" := 0
        else
            PhysInvtOrderLine_PT."BET FN Cost Amount" := (PhysInvtOrderLine_PT."Unit Cost" * PhysInvtOrderLine_PT."Pos. Qty. (Base)") -
                             (PhysInvtOrderLine_PT."Unit Cost" * PhysInvtOrderLine_PT."Neg. Qty. (Base)");
    end;

    procedure GetEAN_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if (PhysInvtOrderLine_PT."BET FN Identification Nos Type" <> PhysInvtOrderLine_PT."BET FN Identification Nos Type"::Default) and (PhysInvtOrderLine_PT."Variant Code" = '') then
            exit;

        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", EAN_LT) then
            PhysInvtOrderLine_PT."BET FN EAN Code" := EAN_LT.Code
        // ...BEDAV SF 22.02.16
    end;

    procedure OnAfterValidateItemNo(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        Item_LT: Record Item;
        SizeRunAssi_LT: Record "BET FN Size Runs Assigned";
        ColourAssi_LT: Record "BET FN Colours Assigned";
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" Item No. - OnValidate
        Item_LT.Get(PhysInvtOrderLine_PT."Item No.");
        PhysInvtOrderHeader_LT.Get(PhysInvtOrderLine_PT."Document No.");
        PhysInvtOrderLine_PT."BET FN Season" := Item_LT."BET FN Season";
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
        SizeRunAssi_LT.Reset();
        SizeRunAssi_LT.SetRange("Item No.", PhysInvtOrderLine_PT."Item No.");
        if SizeRunAssi_LT.FindFirst() and (SizeRunAssi_LT.Next() = 0) then
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Size Run", SizeRunAssi_LT."Size Run");
        ColourAssi_LT.Reset();
        ColourAssi_LT.SetRange("Item No.", PhysInvtOrderLine_PT."Item No.");
        if ColourAssi_LT.FindFirst() and (ColourAssi_LT.Next() = 0) then
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Colour", ColourAssi_LT."Colour Code");

        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
        PhysInvtOrderLine_PT."BET FN Label Price" := Item_LT."BET FN Label Price LCY";
        PhysInvtOrderLine_PT."BET FN Brand" := Item_LT."BET FN Brand";
        PhysInvtOrderLine_PT."BET FN Division" := Item_LT."BET FN Division";
        PhysInvtOrderLine_PT."BET FN Main Waregroup" := Item_LT."BET FN Main Waregroup";
        PhysInvtOrderLine_PT."Item Category Code" := Item_LT."Item Category Code";
        PhysInvtOrderLine_PT."BET FN No 2" := Item_LT."No. 2";
        // [consignment] BEDAV CZ 14.03.16...
        // Konsignationstyp & ggf. abweichende Buchungsgruppen holen...
        ConsignmentMgt_LC.SetConsignmentValuesOnPhyInventoryOrderLine(PhysInvtOrderLine_PT, PhysInvtOrderLine_PT.FieldNo(PhysInvtOrderLine_PT."Item No."));

    end;

    procedure OnAfterValidateVariantCode(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record "Item";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" Variant Code - OnValidate
        if PhysInvtOrderLine_PT."BET FN Identification Nos Type" <> PhysInvtOrderLine_PT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Get(PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code");
            PhysInvtOrderHeader_LT.Get(PhysInvtOrderLine_PT."Document No.");
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Size Run", ItemVariant_LT."BET FN Size Run");
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
        end;

        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
        GetEAN_FN(PhysInvtOrderLine_PT);

        //Beschreibung aufgrund Variantenvalidierung leer
        if PhysInvtOrderLine_PT.Description = '' then begin
            Item_LT.Get(PhysInvtOrderLine_PT."Item No.");
            PhysInvtOrderLine_PT.Description := Item_LT.Description;
            PhysInvtOrderLine_PT."Description 2" := Item_LT."Description 2";
        end;
    end;

    procedure OnAfterValidateLocationCode(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" Location Code - OnValidate
        PhysInvtOrderHeader_LT.Get(PhysInvtOrderLine_PT."Document No.");
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."BET FN Gross Sales Price LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
    end;

    procedure OnAfterValidateUnitCost(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" UnitCost - OnValidate
        CalcCostAmount_FN(PhysInvtOrderLine_PT);
    end;

    procedure OnAfterValidatePosQtyBase(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 21.08.19 aus TAB5876 "Phys Invt.Order Line" Pos. Qty. (Base) - OnValidate
        OnAfterValidateUnitCost(PhysInvtOrderLine_PT);
    end;

    procedure OnAfterValidateNegQtyBase_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 21.08.19 aus TAB5876 "Phys Invt.Order Line" Neg. Qty. (Base) - OnValidate
        OnAfterValidateUnitCost(PhysInvtOrderLine_PT);
    end;

    [Obsolete('#27354 Pending removal - Replaced by procedure OnAfterInitDefaultDimensionSources_FN() in codeunit Phys. Invt. Order Line Functions', '22.5')]
    procedure OnAfterCreateDimTableIDs(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"; CurrentFieldID_P: Integer; var TableID_P: array[10] of Integer; var No_P: array[10] of Code[20])
    begin
        // beterna KWE 05.09.2019
        // Übernommen aus TAB5876 "Phys. Invt. Order Line" CreateDim().
        case TableID_P[1] of
            Database::Item:
                begin
                    TableID_P[2] := Database::Location;
                    No_P[2] := PhysInvtOrderLine_PT."Location Code";
                    TableID_P[3] := 0;
                    No_P[3] := '';
                end;
            Database::Location:
                begin
                    TableID_P[2] := Database::Item;
                    No_P[2] := PhysInvtOrderLine_PT."Item No.";
                    TableID_P[3] := 0;
                    No_P[3] := '';
                end;
        end;
    end;

    procedure ResetOnRecordingLinesSelection(var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ResetQst: Label 'Do you want to reset On Recording Lines for %1 Phys. Invt. Order Lines?', Comment = '%1 = number of Phys. Invt. Order Lines';
    begin
        if Confirm(ResetQst, false, PhysInvtOrderLine.Count()) then begin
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
}

