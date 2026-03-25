/// <summary>
/// [production]
/// Modules: 
/// </summary>
codeunit 5138726 "BET FN Prod Ord Comp Func"
{


    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata Item = r;

    procedure GetVariant_FN(var ProdLine_PT: Record "Prod. Order Component")
    var
        ItemVariant_LT: Record "Item Variant";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        if (ProdLine_PT."BET FN Ident Nos Type Enum" <> ProdLine_PT."BET FN Ident Nos Type Enum"::Default) then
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

    [Obsolete('#38558: replaced by GetGTINValues, switch to the new procedure immediately.', '26.3')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var ProdLine_PT: Record "Prod. Order Component")
    var
#pragma warning disable AL0432
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432        
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        if EAN_LT.Get(EANNo_P) then begin
            ProdLine_PT."Item No." := EAN_LT."Item No.";
            ProdLine_PT.Validate(ProdLine_PT."Item No.");
            ProdLine_PT."BET FN EAN Code" := EANNo_P;
            ProdLine_PT."BET FN Colour" := EAN_LT."Colour Code";
            ProdLine_PT."BET FN Size Run" := EAN_LT."Size Run";
            ProdLine_PT."BET FN Size" := EAN_LT.Size;
            ProdLine_PT."BET FN Identification Nos Type" := ProdLine_PT."BET FN Identification Nos Type"::EAN;

            ProdLine_PT.Validate("BET FN Size");
        end;
    end;

    procedure GetGTINValues(GTINNo: Code[50]; var ProdOrderComponent: Record "Prod. Order Component")
    var
        ItemReference: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", GTINNo);

        if ItemReference.FindFirst() then begin
            ProdOrderComponent."Item No." := ItemReference."Item No.";
            ProdOrderComponent.Validate("Item No.");
            ProdOrderComponent."BET FN GTIN Code" := GTINNo;
            ProdOrderComponent."BET FN Colour" := ItemReference."BET FN Colour";
            ProdOrderComponent."BET FN Size Run" := ItemReference."BET FN Size Run";
            ProdOrderComponent."BET FN Size" := ItemReference."BET FN Size";
            ProdOrderComponent."BET FN Ident Nos Type Enum" := ProdOrderComponent."BET FN Ident Nos Type Enum"::GTIN;

            ProdOrderComponent.Validate("BET FN Size");
        end;
    end;

    procedure GetItem_FN(var Item_PT: Record Item; ProdOrderComponent_PT: Record "Prod. Order Component")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        if Item_PT."No." <> ProdOrderComponent_PT."Item No." then
            Item_PT.Get(ProdOrderComponent_PT."Item No.");
    end;

    procedure ValidateSizeRun_FN(var ProdOrderComponent_PT: Record "Prod. Order Component")
    var
        SizesAssi_LT: Record "BET FN Sizes Assigned";
    begin
        if ProdOrderComponent_PT."BET FN Size Run" <> '' then begin
            SizesAssi_LT.Reset();
            SizesAssi_LT.SetRange("Size Run", ProdOrderComponent_PT."BET FN Size Run");
            if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                ProdOrderComponent_PT.Validate("BET FN Size", SizesAssi_LT.Size);
        end;
        GetVariant_FN(ProdOrderComponent_PT);
    end;
}

