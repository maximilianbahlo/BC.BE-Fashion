/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138723 "Phys. Invt. Order Line Funct."
{
    // beterna CLI 01.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktionen aus TAB5876 "Phys. Invt. Order Line" ausgelagert:
    //                                                             - GetVariant_FN
    //                                                             - CheckChangeOK_FN
    //                                                             - GetEANValues_FN
    //                                                             - CalcCostAmount_FN
    //                                                             - GetEAN_FN
    //                                                        - Kommentare aus TAB5876 "Phys. Invt. Order Line" übernommen:
    //                                                             - BEDAV SF 22.02.16 Zentrale EAN FKT.
    // beterna CLI 19.08.19 Code-Isolierung: FN-Code aus Triggern ausgelagert
    // beterna CLI 21.08.19 Code-Isolierung: FN-Code aus Triggern ausgelagert
    // beterna KWE 05.09.2019 - "OnCreateDim_FN" aus TAB5876 ausgelagert
    // beterna KWE 06.09.2019 - "OnAfterValidateLocationCode_FN" erweitert
    // beterna KWE 06.01.2020 - Event aus bc15cu2 angepasst


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetVariant_FN(var PhysInvOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if (PhysInvOrderLine_PT."Ident Numbers Type" <> PhysInvOrderLine_PT."Ident Numbers Type"::Default) then
            if (PhysInvOrderLine_PT."Item No." <> '') then
                if (PhysInvOrderLine_PT.Colour = '') or (PhysInvOrderLine_PT."Size Run" = '') or (PhysInvOrderLine_PT.Size = '') then begin
                    if PhysInvOrderLine_PT."Variant Code" <> '' then
                        PhysInvOrderLine_PT."Variant Code" := '';
                end else
                    if PhysInvOrderLine_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(PhysInvOrderLine_PT."Item No.", PhysInvOrderLine_PT."Variant Code");
                        PhysInvOrderLine_PT.TestField(Colour, ItemVariant_LT.Colour);
                        PhysInvOrderLine_PT.TestField("Size Run", ItemVariant_LT."Size Run");
                        PhysInvOrderLine_PT.TestField(Size, ItemVariant_LT.Size);
                    end else begin
                        ItemVariant_LT.SetRange("Item No.", PhysInvOrderLine_PT."Item No.");
                        ItemVariant_LT.SetRange(Colour, PhysInvOrderLine_PT.Colour);
                        ItemVariant_LT.SetRange("Size Run", PhysInvOrderLine_PT."Size Run");
                        ItemVariant_LT.SetRange(Size, PhysInvOrderLine_PT.Size);
                        ItemVariant_LT.FindFirst();
                        PhysInvOrderLine_PT."Variant Code" := ItemVariant_LT.Code;
                    end;
    end;

    [Scope('OnPrem')]
    procedure CheckChangeOK_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"; var xPhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if (PhysInvtOrderLine_PT."Qty. Recorded (Base)" <> 0) then
            if (PhysInvtOrderLine_PT.Colour <> xPhysInvtOrderLine_PT.Colour) or (PhysInvtOrderLine_PT."Size Run" <> xPhysInvtOrderLine_PT."Size Run") or (PhysInvtOrderLine_PT.Size <> xPhysInvtOrderLine_PT.Size) then
                Error(AttributeChangeNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure GetEANValues_FN(EAN_P: Code[20]; var PhysInvOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        EAN_LT: Record EAN;
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if EAN_P <> '' then begin
            EAN_LT.Get(EAN_P);
            PhysInvOrderLine_PT."Item No." := EAN_LT."Item No.";
            PhysInvOrderLine_PT.Validate(PhysInvOrderLine_PT."Item No.");
            PhysInvOrderLine_PT."Ident Numbers Type" := PhysInvOrderLine_PT."Ident Numbers Type"::EAN;
            PhysInvOrderLine_PT."EAN-Code" := EAN_P;
            ItemVariant_LT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
            PhysInvOrderLine_PT.Colour := ItemVariant_LT.Colour;
            PhysInvOrderLine_PT."Size Run" := EAN_LT."Size Run";
            PhysInvOrderLine_PT.Validate(PhysInvOrderLine_PT.Size, EAN_LT.Size);
            PhysInvOrderLine_PT."Unit Cost" := EAN_LT."Unit Cost (LCY)";

            PhysInvOrderLine_PT.Validate(Size);
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcCostAmount_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if PhysInvtOrderLine_PT."Unit Cost" = 0 then
            PhysInvtOrderLine_PT."Cost Amount" := 0
        else
            PhysInvtOrderLine_PT."Cost Amount" := (PhysInvtOrderLine_PT."Unit Cost" * PhysInvtOrderLine_PT."Pos. Qty. (Base)") -
                             (PhysInvtOrderLine_PT."Unit Cost" * PhysInvtOrderLine_PT."Neg. Qty. (Base)");
    end;

    [Scope('OnPrem')]
    procedure GetEAN_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"): Boolean
    var
        EAN_LT: Record EAN;
    begin
        // beterna CLI 01.08.19 aus TAB5876 Phys. Invt. Order Line
        if (PhysInvtOrderLine_PT."Ident Numbers Type" <> PhysInvtOrderLine_PT."Ident Numbers Type"::Default) and (PhysInvtOrderLine_PT."Variant Code" = '') then
            exit;

        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", EAN_LT) then
            PhysInvtOrderLine_PT."EAN-Code" := EAN_LT.Code
        // ...BEDAV SF 22.02.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateItemNo(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        Item_LT: Record Item;
        SizeRunAssi_LT: Record "Size Runs Assigned";
        ColourAssi_LT: Record "Colours Assigned";
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" Item No. - OnValidate
        Item_LT.Get(PhysInvtOrderLine_PT."Item No.");
        PhysInvtOrderHeader_LT.Get(PhysInvtOrderLine_PT."Document No.");
        PhysInvtOrderLine_PT.Season := Item_LT.Season;
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."Ident Numbers Type", Item_LT."Ident Numbers Type");
        SizeRunAssi_LT.Reset();
        SizeRunAssi_LT.SetRange("Item No.", PhysInvtOrderLine_PT."Item No.");
        if SizeRunAssi_LT.FindFirst() and (SizeRunAssi_LT.Next() = 0) then
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."Size Run", SizeRunAssi_LT."Size Run");
        ColourAssi_LT.Reset();
        ColourAssi_LT.SetRange("Item No.", PhysInvtOrderLine_PT."Item No.");
        if ColourAssi_LT.FindFirst() and (ColourAssi_LT.Next() = 0) then
            PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT.Colour, ColourAssi_LT."Colour Code");

        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
        PhysInvtOrderLine_PT."Label Price" := Item_LT."Label Price (LCY)";
        PhysInvtOrderLine_PT.Brand := Item_LT.Brand;
        PhysInvtOrderLine_PT.Division := Item_LT.Division;
        PhysInvtOrderLine_PT."Main Waregroup" := Item_LT."Main Waregroup";
        PhysInvtOrderLine_PT."Item Category Code" := Item_LT."Item Category Code";
        PhysInvtOrderLine_PT."No. 2" := Item_LT."No. 2";
        // KONSI BEDAV CZ 14.03.16...
        // Konsignationstyp & ggf. abweichende Buchungsgruppen holen...
        ConsignmentMgt_LC.SetConsignmentValuesOnPhyInventoryOrderLine(PhysInvtOrderLine_PT, PhysInvtOrderLine_PT.FieldNo(PhysInvtOrderLine_PT."Item No."));

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateVariantCode(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        ItemVariant_LT: Record "Item Variant";
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" Variant Code - OnValidate
        ItemVariant_LT.Get(PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code");
        PhysInvtOrderHeader_LT.Get(PhysInvtOrderLine_PT."Document No.");
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT.Colour, ItemVariant_LT.Colour);
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."Size Run", ItemVariant_LT."Size Run");
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT.Size, ItemVariant_LT.Size);

        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
        GetEAN_FN(PhysInvtOrderLine_PT);

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateLocationCode(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" Location Code - OnValidate
        PhysInvtOrderHeader_LT.Get(PhysInvtOrderLine_PT."Document No.");
        PhysInvtOrderLine_PT.Validate(PhysInvtOrderLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", PhysInvtOrderLine_PT."Item No.", PhysInvtOrderLine_PT."Variant Code", PhysInvtOrderLine_PT."Location Code", PhysInvtOrderHeader_LT."Order Date"));
        //--> für Standardartikel
        // DIM vom Lagerort
        PhysInvtOrderLine_PT.CreateDim(Database::Location, PhysInvtOrderLine_PT."Location Code"); // beterna KWE 06.09.2019
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateUnitCost(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 19.08.19 aus TAB5876 "Phys Invt.Order Line" UnitCost - OnValidate
        CalcCostAmount_FN(PhysInvtOrderLine_PT);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidatePosQtyBase(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 21.08.19 aus TAB5876 "Phys Invt.Order Line" Pos. Qty. (Base) - OnValidate
        OnAfterValidateUnitCost(PhysInvtOrderLine_PT);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateNegQtyBase_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // beterna CLI 21.08.19 aus TAB5876 "Phys Invt.Order Line" Neg. Qty. (Base) - OnValidate
        OnAfterValidateUnitCost(PhysInvtOrderLine_PT);
    end;

    [Scope('OnPrem')]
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
}

