/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138707 "BET FN Requisition Line Funcs"
{


    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="ReqLine_PT">VAR Record "Requisition Line".</param>
    procedure GetVariant_FN(var ReqLine_PT: Record "Requisition Line")
    var
        Variant_LT: Record "Item Variant";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        if (ReqLine_PT."BET FN Identification Nos Type" <> ReqLine_PT."BET FN Identification Nos Type"::Default) then
            if ReqLine_PT."No." <> '' then
                if (ReqLine_PT."BET FN Colour" = '') or (ReqLine_PT."BET FN Size Run" = '') or (ReqLine_PT."BET FN Size" = '') then
                    if ReqLine_PT."Variant Code" <> '' then
                        ReqLine_PT."Variant Code" := ''
                    else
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
        // beterna KWE 05.08.2019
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
    procedure GetEANValues_FN(EANNo_P: Code[20]; var ReqLine_PT: Record "Requisition Line")
    var
        EANCard_LT: Record "BET FN EAN";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        if EANCard_LT.Get(EANNo_P) then begin
            ReqLine_PT."No." := EANCard_LT."Item No.";
            ReqLine_PT.Validate(ReqLine_PT."No.");
            ReqLine_PT."BET FN EAN Code" := EANNo_P;
            ReqLine_PT."BET FN Colour" := EANCard_LT."Colour Code";
            // BEDAV USC 15.10.15
            ReqLine_PT."BET FN Size Run" := EANCard_LT."Size Run";
            ReqLine_PT."BET FN Size" := EANCard_LT.Size;
            ReqLine_PT.Validate(ReqLine_PT."BET FN Size");
            ReqLine_PT."Unit Cost" := EANCard_LT."Unit Cost (LCY)";
            ReqLine_PT."BET FN Identification Nos Type" := ReqLine_PT."BET FN Identification Nos Type"::EAN;
        end;
    end;

    /// <summary>
    /// GetEANCode_FN.
    /// </summary>
    /// <param name="RequisitionLine_PT">VAR Record "Requisition Line".</param>
    procedure GetEANCode_FN(var RequisitionLine_PT: Record "Requisition Line")
    var
        EAN_LT: Record "BET FN EAN";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        EAN_LT.SetCurrentKey("Item No.");
        EAN_LT.SetRange("Item No.", RequisitionLine_PT."No.");
        EAN_LT.SetRange("Size Run", RequisitionLine_PT."BET FN Size Run");
        EAN_LT.SetRange(Size, RequisitionLine_PT."BET FN Size");
        EAN_LT.SetRange("Colour Code", RequisitionLine_PT."BET FN Colour");  // BEDAV USC 15.10.15
        EAN_LT.SetRange("Vendor No.", RequisitionLine_PT."Vendor No.");
        if EAN_LT.FindFirst() then
            RequisitionLine_PT."BET FN EAN Code" := EAN_LT.Code;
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
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        // beterna CLI 22.05.19
        RequisitionLine_PT.Validate("BET FN Identification Nos Type", Item_PT."BET FN Identification Nos Type");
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
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="RequisitionLine_PT">VAR Record "Requisition Line".</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var RequisitionLine_PT: Record "Requisition Line")
    begin
        // beterna KWE 08.08.2019
        // Übernommen aus TAB246 Vendor Item No. - OnValidate().
        RequisitionLine_PT."Vendor Item No." := UpperCase(RequisitionLine_PT."Vendor Item No.");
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
        // beterna KWE 22.08.2019
        // Übernommen aus TAB246 "Requisition Line" Variant Code - OnValidate().
        if RequisitionLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Get(RequisitionLine_PT."No.", RequisitionLine_PT."Variant Code");
            RequisitionLine_PT.Validate(RequisitionLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
            RequisitionLine_PT.Validate(RequisitionLine_PT."BET FN Size Run", ItemVariant_LT."BET FN Size Run");
            RequisitionLine_PT.Validate(RequisitionLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
        end;

        if (RequisitionLine_PT."BET FN Identification Nos Type" = RequisitionLine_PT."BET FN Identification Nos Type"::EAN) and (RequisitionLine_PT."BET FN EAN Code" = '') then
            RequisitionLineFunctions_LC.GetEANCode_FN(RequisitionLine_PT);

    end;
}

