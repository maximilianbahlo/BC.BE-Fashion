/// <summary>
/// [production]
/// Modules: 
/// </summary>
codeunit 5138726 "Prod. Order Component Function"
{
    // beterna CLI 02.08.19 Code-Isolierung: - FN-Funktionen aus TAB5704 "Prod. Order Component" ausgelagert:
    //                                                 - GetVariant_FN
    //                                                 - GetEANValues_FN
    //                                                 - GetItem_FN
    //                                       - Kommentare aus TAB5704 "Prod. Order Component" übernommen:
    //                                                 - BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetVariant_FN(var ProdLine_PT: Record "Prod. Order Component")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 02.08.19 aus TAB5704 Prod. Order Component
        if (ProdLine_PT."Ident Numbers Type" <> ProdLine_PT."Ident Numbers Type"::Default) then
            if ProdLine_PT."Item No." <> '' then
                if (ProdLine_PT.Colour = '') or (ProdLine_PT."Size Run" = '') or (ProdLine_PT.Size = '') then begin
                    if ProdLine_PT."Variant Code" <> '' then
                        ProdLine_PT."Variant Code" := '';
                end else
                    if ProdLine_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(ProdLine_PT."Item No.", ProdLine_PT."Variant Code");
                        ProdLine_PT.TestField(Colour, ItemVariant_LT.Colour);
                        ProdLine_PT.TestField("Size Run", ItemVariant_LT."Size Run");
                        ProdLine_PT.TestField(Size, ItemVariant_LT.Size);
                    end else begin
                        ItemVariant_LT.SetRange("Item No.", ProdLine_PT."Item No.");
                        ItemVariant_LT.SetRange(Colour, ProdLine_PT.Colour);
                        ItemVariant_LT.SetRange("Size Run", ProdLine_PT."Size Run");
                        ItemVariant_LT.SetRange(Size, ProdLine_PT.Size);
                        ItemVariant_LT.FindFirst();
                        ProdLine_PT."Variant Code" := ItemVariant_LT.Code
                    end;
    end;

    [Scope('OnPrem')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var ProdLine_PT: Record "Prod. Order Component")
    var
        EAN_LT: Record EAN;
    begin
        // beterna CLI 02.08.19 aus TAB5704 Prod. Order Component
        if EAN_LT.Get(EANNo_P) then begin
            ProdLine_PT."Item No." := EAN_LT."Item No.";
            ProdLine_PT.Validate(ProdLine_PT."Item No.");
            ProdLine_PT."EAN-Code" := EANNo_P;
            ProdLine_PT.Colour := EAN_LT."Colour Code";
            // BEDAV USC 15.10.15
            ProdLine_PT."Size Run" := EAN_LT."Size Run";
            ProdLine_PT.Size := EAN_LT.Size;
            ProdLine_PT."Unit Cost" := EAN_LT."Unit Cost (LCY)";
            ProdLine_PT."Ident Numbers Type" := ProdLine_PT."Ident Numbers Type"::EAN;

            ProdLine_PT.Validate(Size);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetItem_FN(var Item_PT: Record Item; ProdOrderComponent_PT: Record "Prod. Order Component")
    begin
        // beterna CLI 02.08.19 aus TAB5704 Prod. Order Component
        if Item_PT."No." <> ProdOrderComponent_PT."Item No." then
            Item_PT.Get(ProdOrderComponent_PT."Item No.");
    end;
}

