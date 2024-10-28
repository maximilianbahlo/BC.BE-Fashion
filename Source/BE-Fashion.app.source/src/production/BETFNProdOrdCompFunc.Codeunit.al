/// <summary>
/// [production]
/// Modules: 
/// </summary>
codeunit 5138726 "BET FN Prod Ord Comp Func"
{


    procedure GetVariant_FN(var ProdLine_PT: Record "Prod. Order Component")
    var
        ItemVariant_LT: Record "Item Variant";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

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

    procedure GetEANValues_FN(EANNo_P: Code[20]; var ProdLine_PT: Record "Prod. Order Component")
    var
        EAN_LT: Record "BET FN EAN";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        // beterna CLI 02.08.19 aus TAB5704 Prod. Order Component
        if EAN_LT.Get(EANNo_P) then begin
            ProdLine_PT."Item No." := EAN_LT."Item No.";
            ProdLine_PT.Validate(ProdLine_PT."Item No.");
            ProdLine_PT."BET FN EAN Code" := EANNo_P;
            ProdLine_PT."BET FN Colour" := EAN_LT."Colour Code";
            // BEDAV USC 15.10.15
            ProdLine_PT."BET FN Size Run" := EAN_LT."Size Run";
            ProdLine_PT."BET FN Size" := EAN_LT.Size;
#pragma warning disable AL0432
            ProdLine_PT."Unit Cost" := EAN_LT."Unit Cost (LCY)";
#pragma warning restore AL0432
            ProdLine_PT."BET FN Identification Nos Type" := ProdLine_PT."BET FN Identification Nos Type"::EAN;

            ProdLine_PT.Validate("BET FN Size");
        end;
    end;

    procedure GetItem_FN(var Item_PT: Record Item; ProdOrderComponent_PT: Record "Prod. Order Component")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        // beterna CLI 02.08.19 aus TAB5704 Prod. Order Component
        if Item_PT."No." <> ProdOrderComponent_PT."Item No." then
            Item_PT.Get(ProdOrderComponent_PT."Item No.");
    end;
}

