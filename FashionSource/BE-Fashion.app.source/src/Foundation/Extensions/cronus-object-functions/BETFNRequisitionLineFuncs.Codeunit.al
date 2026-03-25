/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138707 "BET FN Requisition Line Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r;

    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="ReqLine_PT">VAR Record "Requisition Line".</param>
    procedure GetVariant_FN(var ReqLine_PT: Record "Requisition Line")
    var
        Variant_LT: Record "Item Variant";
    begin
        // Übernommen aus TAB246
        if (ReqLine_PT."BET FN Ident Nos Type Enum" <> ReqLine_PT."BET FN Ident Nos Type Enum"::Default) then
            if ReqLine_PT."No." <> '' then
                if (ReqLine_PT."BET FN Colour" = '') or (ReqLine_PT."BET FN Size Run" = '') or (ReqLine_PT."BET FN Size" = '') then begin
                    if ReqLine_PT."Variant Code" <> '' then
                        ReqLine_PT."Variant Code" := '';
                end else
                    if ReqLine_PT."Variant Code" <> '' then begin
                        Variant_LT.Get(ReqLine_PT."No.", ReqLine_PT."Variant Code");
                        ReqLine_PT.TestField("BET FN Colour", Variant_LT."BET FN Colour");
                        ReqLine_PT.TestField("BET FN Size Run", Variant_LT."BET FN Size Run");
                        ReqLine_PT.TestField("BET FN Size", Variant_LT."BET FN Size");
                    end else begin
                        Variant_LT.SetRange("Item No.", ReqLine_PT."No.");
                        Variant_LT.SetRange("BET FN Colour", ReqLine_PT."BET FN Colour");
                        Variant_LT.SetRange("BET FN Size Run", ReqLine_PT."BET FN Size Run");
                        Variant_LT.SetRange("BET FN Size", ReqLine_PT."BET FN Size");
                        Variant_LT.FindFirst();
                        ReqLine_PT."Variant Code" := Variant_LT.Code;
                    end;
    end;

    /// <summary>
    /// CheckChangeOK_FN.
    /// </summary>
    /// <param name="RequisitionLine_PT">Record "Requisition Line".</param>
    /// <param name="xRequisitionLine_PT">Record "Requisition Line".</param>
    procedure CheckChangeOK_FN(RequisitionLine_PT: Record "Requisition Line"; xRequisitionLine_PT: Record "Requisition Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        // Übernommen aus TAB246
        if (RequisitionLine_PT."Finished Quantity" <> 0) then
            if (RequisitionLine_PT."BET FN Colour" <> xRequisitionLine_PT."BET FN Colour") or (RequisitionLine_PT."BET FN Size Run" <> xRequisitionLine_PT."BET FN Size Run") or (RequisitionLine_PT."BET FN Size" <> xRequisitionLine_PT."BET FN Size") then
                Error(AttributeChangeNotAllowedErr);
    end;

    /// <summary>
    /// GetEANValues_FN.
    /// </summary>
    /// <param name="EANNo_P">Code[20].</param>
    /// <param name="ReqLine_PT">VAR Record "Requisition Line".</param>
    [Obsolete('#38558: replaced by GetGTINValues. Switch to the new function immediately.', '26.3')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var ReqLine_PT: Record "Requisition Line")
    var
#pragma warning disable AL0432
        EANCard_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        // Übernommen aus TAB246
        if EANCard_LT.Get(EANNo_P) then begin
            ReqLine_PT."No." := EANCard_LT."Item No.";
            ReqLine_PT.Validate(ReqLine_PT."No.");
            ReqLine_PT."BET FN EAN Code" := EANNo_P;
            ReqLine_PT."BET FN Colour" := EANCard_LT."Colour Code";
            ReqLine_PT."BET FN Size Run" := EANCard_LT."Size Run";
            ReqLine_PT."BET FN Size" := EANCard_LT.Size;
            ReqLine_PT.Validate(ReqLine_PT."BET FN Size");
            ReqLine_PT."BET FN Ident Nos Type Enum" := ReqLine_PT."BET FN Ident Nos Type Enum"::GTIN;
        end;
    end;

    procedure GetGTINValues(GTIN: Code[50]; var RequisitionLine: Record "Requisition Line")
    var
        ItemReference: Record "Item Reference";
    begin
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", GTIN);

        if ItemReference.FindFirst() then begin
            RequisitionLine."No." := ItemReference."Item No.";
            RequisitionLine.Validate(RequisitionLine."No.");
            RequisitionLine."BET FN GTIN Code" := GTIN;
            RequisitionLine."BET FN Colour" := ItemReference."BET FN Colour";
            RequisitionLine."BET FN Size Run" := ItemReference."BET FN Size Run";
            RequisitionLine."BET FN Size" := ItemReference."BET FN Size";
            RequisitionLine.Validate(RequisitionLine."BET FN Size");
            RequisitionLine."BET FN Ident Nos Type Enum" := RequisitionLine."BET FN Ident Nos Type Enum"::GTIN;
        end;
    end;

    /// <summary>
    /// GetEANCode_FN.
    /// </summary>
    /// <param name="RequisitionLine_PT">VAR Record "Requisition Line".</param>
    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    procedure GetEANCode_FN(var RequisitionLine_PT: Record "Requisition Line")
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        // Übernommen aus TAB246
        EAN_LT.SetCurrentKey("Item No.");
        EAN_LT.SetRange("Item No.", RequisitionLine_PT."No.");
        EAN_LT.SetRange("Size Run", RequisitionLine_PT."BET FN Size Run");
        EAN_LT.SetRange(Size, RequisitionLine_PT."BET FN Size");
        EAN_LT.SetRange("Colour Code", RequisitionLine_PT."BET FN Colour");
        EAN_LT.SetRange("Vendor No.", RequisitionLine_PT."Vendor No.");
        if EAN_LT.FindFirst() then
            RequisitionLine_PT."BET FN EAN Code" := EAN_LT.Code;
    end;

    procedure GetGTIN(var RequisitionLine: Record "Requisition Line")
    var
        ItemReference: Record "Item Reference";
    begin
        ItemReference.SetCurrentKey("Item No.", "Variant Code");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", RequisitionLine."No.");
        ItemReference.SetRange("Variant Code", RequisitionLine."Variant Code");

        if ItemReference.FindFirst() then
            RequisitionLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// FillFNFieldsOnRequLineFromItem.
    /// </summary>
    /// <param name="RequisitionLine_PT">VAR Record "Requisition Line".</param>
    /// <param name="Item_PT">Record Item.</param>
    procedure FillFNFieldsOnRequLineFromItem(var RequisitionLine_PT: Record "Requisition Line"; Item_PT: Record Item)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
    begin
        // Übernommen aus TAB246
        RequisitionLine_PT.Validate("BET FN Ident Nos Type Enum", Item_PT."BET FN Ident Nos Type Enum");
        RequisitionLine_PT."Item Category Code" := Item_PT."Item Category Code";
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", RequisitionLine_PT."No.");
        if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then
            RequisitionLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", RequisitionLine_PT."No.");
        if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
            RequisitionLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");
    end;

    /// <summary>
    /// SetFNAttributesFromItemVariant.
    /// </summary>
    /// <param name="RequisitionLine_PT">VAR Record "Requisition Line".</param>
    /// <param name="xRequisitionLine_PT">VAR Record "Requisition Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetFNAttributesFromItemVariant(var RequisitionLine_PT: Record "Requisition Line"; var xRequisitionLine_PT: Record "Requisition Line"; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
    begin
        // Übernommen aus TAB246 "Requisition Line" Variant Code - OnValidate().
        if RequisitionLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Get(RequisitionLine_PT."No.", RequisitionLine_PT."Variant Code");
            RequisitionLine_PT.Validate(RequisitionLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
            RequisitionLine_PT.Validate(RequisitionLine_PT."BET FN Size Run", ItemVariant_LT."BET FN Size Run");
            RequisitionLine_PT.Validate(RequisitionLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
        end;

        if (RequisitionLine_PT."BET FN Ident Nos Type Enum" = RequisitionLine_PT."BET FN Ident Nos Type Enum"::GTIN) and (RequisitionLine_PT."BET FN GTIN Code" = '') then
            RequisitionLineFunctions_LC.GetGTIN(RequisitionLine_PT);

    end;

    procedure ValidateSizeRun_FN(var ReqLine: Record "Requisition Line"; var xReqLine: Record "Requisition Line")
    var
        SizesAssi_LT: Record "BET FN Sizes Assigned";
    begin
        if ReqLine."BET FN Size Run" <> '' then begin
            SizesAssi_LT.Reset();
            SizesAssi_LT.SetRange("Size Run", ReqLine."BET FN Size Run");
            if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                ReqLine.Validate("BET FN Size", SizesAssi_LT.Size);
        end;
        GetVariant_FN(ReqLine);
        CheckChangeOK_FN(ReqLine, xReqLine);
    end;

    procedure BETFNGetItem(var Item_PT: Record Item; ItemNo_P: Code[20])
    begin
        if ItemNo_P <> '' then
            Item_PT.Get(ItemNo_P);
    end;
}

