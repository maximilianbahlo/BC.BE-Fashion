/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138707 "Requisition Line Functions"
{
    // beterna KWE 05.08.2019 - angelegt
    // beterna KWE 08.08.2019 - "SetRequisitionLine_FN" angelegt
    // beterna KWE 22.08.2019 - "OnAfterValidateVariantCode_FN" aus TAB246 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetVariant_FN(var ReqLine_PT: Record "Requisition Line")
    var
        Variant_LT: Record "Item Variant";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        if (ReqLine_PT."Ident Numbers Type" <> ReqLine_PT."Ident Numbers Type"::Default) then
            if ReqLine_PT."No." <> '' then
                if (ReqLine_PT.Colour = '') or (ReqLine_PT."Size Run" = '') or (ReqLine_PT.Size = '') then
                    if ReqLine_PT."Variant Code" <> '' then
                        ReqLine_PT."Variant Code" := ''
                    else
                        if ReqLine_PT."Variant Code" <> '' then begin
                            Variant_LT.Get(ReqLine_PT."No.", ReqLine_PT."Variant Code");
                            ReqLine_PT.TestField(Colour, Variant_LT.Colour);
                            ReqLine_PT.TestField("Size Run", Variant_LT."Size Run");
                            ReqLine_PT.TestField(Size, Variant_LT.Size);
                        end else begin
                            Variant_LT.SetRange("Item No.", ReqLine_PT."No.");
                            Variant_LT.SetRange(Colour, ReqLine_PT.Colour);
                            Variant_LT.SetRange("Size Run", ReqLine_PT."Size Run");
                            Variant_LT.SetRange(Size, ReqLine_PT.Size);
                            Variant_LT.FindFirst();
                            ReqLine_PT."Variant Code" := Variant_LT.Code;
                        end;
    end;

    [Scope('OnPrem')]
    procedure CheckChangeOK_FN(RequisitionLine_PT: Record "Requisition Line"; xRequisitionLine_PT: Record "Requisition Line")
    var
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        if (RequisitionLine_PT."Finished Quantity" <> 0) then
            if (RequisitionLine_PT.Colour <> xRequisitionLine_PT.Colour) or (RequisitionLine_PT."Size Run" <> xRequisitionLine_PT."Size Run") or (RequisitionLine_PT.Size <> xRequisitionLine_PT.Size) then
                Error(AttributeChangeNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var ReqLine_PT: Record "Requisition Line")
    var
        EANCard_LT: Record EAN;
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        if EANCard_LT.Get(EANNo_P) then begin
            ReqLine_PT."No." := EANCard_LT."Item No.";
            ReqLine_PT.Validate(ReqLine_PT."No.");
            ReqLine_PT."EAN-Code" := EANNo_P;
            ReqLine_PT.Colour := EANCard_LT."Colour Code";
            // BEDAV USC 15.10.15
            ReqLine_PT."Size Run" := EANCard_LT."Size Run";
            ReqLine_PT.Size := EANCard_LT.Size;
            ReqLine_PT.Validate(ReqLine_PT.Size);
            ReqLine_PT."Unit Cost" := EANCard_LT."Unit Cost (LCY)";
            ReqLine_PT."Ident Numbers Type" := ReqLine_PT."Ident Numbers Type"::EAN;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetEANCode_FN(var RequisitionLine_PT: Record "Requisition Line")
    var
        EAN_LT: Record EAN;
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        EAN_LT.SetCurrentKey("Item No.");
        EAN_LT.SetRange("Item No.", RequisitionLine_PT."No.");
        EAN_LT.SetRange("Size Run", RequisitionLine_PT."Size Run");
        EAN_LT.SetRange(Size, RequisitionLine_PT.Size);
        EAN_LT.SetRange("Colour Code", RequisitionLine_PT.Colour);  // BEDAV USC 15.10.15
        EAN_LT.SetRange("Vendor No.", RequisitionLine_PT."Vendor No.");
        if EAN_LT.FindFirst() then
            RequisitionLine_PT."EAN-Code" := EAN_LT.Code;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsOnRequLineFromItem(var RequisitionLine_PT: Record "Requisition Line"; Item_PT: Record Item)
    var
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        ColoursAssigned_LT: Record "Colours Assigned";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB246
        // beterna CLI 22.05.19
        RequisitionLine_PT.Validate("Ident Numbers Type", Item_PT."Ident Numbers Type");
        RequisitionLine_PT."Item Category Code" := Item_PT."Item Category Code";
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", RequisitionLine_PT."No.");
        if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then
            RequisitionLine_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", RequisitionLine_PT."No.");
        if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
            RequisitionLine_PT.Validate(Colour, ColoursAssigned_LT."Colour Code");
    end;

    [Scope('OnPrem')]
    procedure SetVendorItemNoToUppercase(var RequisitionLine_PT: Record "Requisition Line")
    begin
        // beterna KWE 08.08.2019
        // Übernommen aus TAB246 Vendor Item No. - OnValidate().
        RequisitionLine_PT."Vendor Item No." := UpperCase(RequisitionLine_PT."Vendor Item No.");
    end;

    [Scope('OnPrem')]
    procedure SetFNAttributesFromItemVariant(var RequisitionLine_PT: Record "Requisition Line"; var xRequisitionLine_PT: Record "Requisition Line"; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB246 "Requisition Line" Variant Code - OnValidate().
        ItemVariant_LT.Get(RequisitionLine_PT."No.", RequisitionLine_PT."Variant Code");
        RequisitionLine_PT.Validate(RequisitionLine_PT.Colour, ItemVariant_LT.Colour);
        RequisitionLine_PT.Validate(RequisitionLine_PT."Size Run", ItemVariant_LT."Size Run");
        RequisitionLine_PT.Validate(RequisitionLine_PT.Size, ItemVariant_LT.Size);
        if (RequisitionLine_PT."Ident Numbers Type" = RequisitionLine_PT."Ident Numbers Type"::EAN) and (RequisitionLine_PT."EAN-Code" = '') then
            RequisitionLineFunctions_LC.GetEANCode_FN(RequisitionLine_PT);

    end;
}

