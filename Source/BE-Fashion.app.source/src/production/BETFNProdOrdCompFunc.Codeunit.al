/// <summary>
/// [production]
/// Modules: 
/// </summary>
codeunit 5138726 "BET FN Prod Ord Comp Func"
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
        if (ProdLine_PT."BET FN Identification Nos Type" <> ProdLine_PT."BET FN Identification Nos Type"::Default) then
            if ProdLine_PT."Item No." <> '' then
                if (ProdLine_PT."BET FN Colour" = '') or (ProdLine_PT."BET FN Size Run" = '') or (ProdLine_PT."BET FN Size" = '') then begin
                    if ProdLine_PT."Variant Code" <> '' then
                        ProdLine_PT."Variant Code" := '';
                end else
                    if ProdLine_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(ProdLine_PT."Item No.", ProdLine_PT."Variant Code");
                        ProdLine_PT.TestField("BET FN Colour", ItemVariant_LT."BET FN Colour");
                        ProdLine_PT.TestField("BET FN Size Run", ItemVariant_LT."BET FN Size Run");
                        ProdLine_PT.TestField("BET FN Size", ItemVariant_LT."BET FN Size");
                    end else begin
                        ItemVariant_LT.SetRange("Item No.", ProdLine_PT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Colour", ProdLine_PT."BET FN Colour");
                        ItemVariant_LT.SetRange("BET FN Size Run", ProdLine_PT."BET FN Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", ProdLine_PT."BET FN Size");
                        ItemVariant_LT.FindFirst();
                        ProdLine_PT."Variant Code" := ItemVariant_LT.Code
                    end;
    end;

    [Scope('OnPrem')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var ProdLine_PT: Record "Prod. Order Component")
    var
        EAN_LT: Record "BET FN EAN";
    begin
        // beterna CLI 02.08.19 aus TAB5704 Prod. Order Component
        if EAN_LT.Get(EANNo_P) then begin
            ProdLine_PT."Item No." := EAN_LT."Item No.";
            ProdLine_PT.Validate(ProdLine_PT."Item No.");
            ProdLine_PT."BET FN EAN Code" := EANNo_P;
            ProdLine_PT."BET FN Colour" := EAN_LT."Colour Code";
            // BEDAV USC 15.10.15
            ProdLine_PT."BET FN Size Run" := EAN_LT."Size Run";
            ProdLine_PT."BET FN Size" := EAN_LT.Size;
            ProdLine_PT."Unit Cost" := EAN_LT."Unit Cost (LCY)";
            ProdLine_PT."BET FN Identification Nos Type" := ProdLine_PT."BET FN Identification Nos Type"::EAN;

            ProdLine_PT.Validate("BET FN Size");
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

