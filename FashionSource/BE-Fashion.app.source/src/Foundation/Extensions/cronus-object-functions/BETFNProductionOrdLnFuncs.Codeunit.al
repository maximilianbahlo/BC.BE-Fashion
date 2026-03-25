/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138727 "BET FN Production Ord Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Production Order" = r;

    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="ProdLine_PT">VAR Record "Prod. Order Line".</param>
    procedure GetVariant_FN(var ProdLine_PT: Record "Prod. Order Line")
    var
        ItemVariant_LT: Record "Item Variant";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // aus TAB5406 Prod. Order Line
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

    /// <summary>
    /// CheckChangeOK_FN.
    /// </summary>
    /// <param name="ProdLine_PT">VAR Record "Prod. Order Line".</param>
    /// <param name="xProdLine_PT">Record "Prod. Order Line".</param>
    procedure CheckChangeOK_FN(var ProdLine_PT: Record "Prod. Order Line"; xProdLine_PT: Record "Prod. Order Line")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        AttributeChangeNotAllowedErr: Label 'Changing Attributes not allowed.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // aus TAB5406 Prod. Order Line
        if (ProdLine_PT."Finished Quantity" <> 0) then
            if (ProdLine_PT."BET FN Colour" <> xProdLine_PT."BET FN Colour") or (ProdLine_PT."BET FN Size Run" <> xProdLine_PT."BET FN Size Run") or (ProdLine_PT."BET FN Size" <> xProdLine_PT."BET FN Size") then
                Error(AttributeChangeNotAllowedErr);
    end;

    /// <summary>
    /// GetEANValues_FN.
    /// </summary>
    /// <param name="EANNoCode_P">Code[20].</param>
    /// <param name="ProdLine_PT">VAR Record "Prod. Order Line".</param>
    [Obsolete('#38558: replaced by GetGTINValues. Switch to the new function immediately.', '26.3')]
    procedure GetEANValues_FN(EANNoCode_P: Code[20]; var ProdLine_PT: Record "Prod. Order Line")
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432        
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // aus TAB5406 Prod. Order Line
        if EAN_LT.Get(EANNoCode_P) then begin
            ProdLine_PT."Item No." := EAN_LT."Item No.";
            ProdLine_PT.Validate(ProdLine_PT."Item No.");
            ProdLine_PT."BET FN EAN Code" := EANNoCode_P;
            ProdLine_PT."BET FN Colour" := EAN_LT."Colour Code";
            ProdLine_PT."BET FN Size Run" := EAN_LT."Size Run";
            ProdLine_PT."BET FN Size" := EAN_LT.Size;
            ProdLine_PT."BET FN Identification Nos Type" := ProdLine_PT."BET FN Identification Nos Type"::EAN;

            ProdLine_PT.Validate("BET FN Size");
        end;
    end;

    procedure GetGTINValues(GTINCode: Code[50]; var ProdOrderLine: Record "Prod. Order Line")
    var
        ItemReference: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", GTINCode);

        if ItemReference.FindFirst() then begin
            ProdOrderLine."Item No." := ItemReference."Item No.";
            ProdOrderLine.Validate(ProdOrderLine."Item No.");
            ProdOrderLine."BET FN GTIN Code" := GTINCode;
            ProdOrderLine."BET FN Colour" := ItemReference."BET FN Colour";
            ProdOrderLine."BET FN Size Run" := ItemReference."BET FN Size Run";
            ProdOrderLine."BET FN Size" := ItemReference."BET FN Size";
            ProdOrderLine."BET FN Ident Nos Type Enum" := ProdOrderLine."BET FN Ident Nos Type Enum"::GTIN;
            ProdOrderLine.Validate("BET FN Size");
        end;
    end;

    /// <summary>
    /// OnAfterValidateQuantity_FN.
    /// </summary>
    /// <param name="ProdOrderLine_PT">VAR Record "Prod. Order Line".</param>
    /// <param name="xProdOrderLine_PT">VAR Record "Prod. Order Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateQuantity_FN(var ProdOrderLine_PT: Record "Prod. Order Line"; var xProdOrderLine_PT: Record "Prod. Order Line"; CurrFieldNo_P: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB5406 Quantity - OnValidate().
        ProdOrderLine_PT.Validate(ProdOrderLine_PT."BET FN Quantity To Produce", ProdOrderLine_PT.Quantity);
    end;

    /// <summary>
    /// SetFNItemVariantAttributes.
    /// </summary>
    /// <param name="ProdOrderLine_PT">VAR Record "Prod. Order Line".</param>
    /// <param name="xProdOrderLine_PT">VAR Record "Prod. Order Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetFNItemVariantAttributes(var ProdOrderLine_PT: Record "Prod. Order Line"; var xProdOrderLine_PT: Record "Prod. Order Line"; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB5406 Variant Code - OnValidate().
        if ProdOrderLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Get(ProdOrderLine_PT."Item No.", ProdOrderLine_PT."Variant Code");
            ProdOrderLine_PT.Validate(ProdOrderLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
            ProdOrderLine_PT.Validate(ProdOrderLine_PT."BET FN Size Run", ItemVariant_LT."BET FN Size Run");
            ProdOrderLine_PT.Validate(ProdOrderLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
        end;
    end;

    /// <summary>
    /// OnAfterCopyFromItem_FN.
    /// </summary>
    /// <param name="ProdOrderLine_PT">VAR Record "Prod. Order Line".</param>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xProdOrderLine_PT">VAR Record "Prod. Order Line".</param>
    procedure OnAfterCopyFromItem_FN(var ProdOrderLine_PT: Record "Prod. Order Line"; var Item_PT: Record Item; var xProdOrderLine_PT: Record "Prod. Order Line")
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        SizeRunAssi_LT: Record "BET FN Size Runs Assigned";
        ProductionOrder_LT: Record "Production Order";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        // Übernommen aus TAB5406 Item No. - OnValidate().
        ProductionOrder_LT.Get(ProdOrderLine_PT.Status, ProdOrderLine_PT."Prod. Order No.");
        if ProductionOrder_LT."Source Type" <> ProductionOrder_LT."Source Type"::Family then begin
            ProdOrderLine_PT.Validate(ProdOrderLine_PT."BET FN Ident Nos Type Enum", Item_PT."BET FN Ident Nos Type Enum");
            SizeRunAssi_LT.Reset();
            SizeRunAssi_LT.SetRange("Item No.", ProdOrderLine_PT."Item No.");
            if SizeRunAssi_LT.Find('-') and (SizeRunAssi_LT.Next() = 0) then
                ProdOrderLine_PT.Validate(ProdOrderLine_PT."BET FN Size Run", SizeRunAssi_LT."Size Run");
            ColourAssi_LT.Reset();
            ColourAssi_LT.SetRange("Item No.", ProdOrderLine_PT."Item No.");
            if ColourAssi_LT.Find('-') and (ColourAssi_LT.Next() = 0) then
                ProdOrderLine_PT.Validate(ProdOrderLine_PT."BET FN Colour", ColourAssi_LT."Colour Code");
        end;

    end;

    procedure ValidateIdentNosType_FN(var ProdOrderLine_PT: Record "Prod. Order Line")
    var
        Item: Record Item;
    begin
        if (ProdOrderLine_PT."Item No." <> '') then begin
            if Item."No." <> ProdOrderLine_PT."Item No." then
                Item.Get(ProdOrderLine_PT."Item No.");
            ProdOrderLine_PT.TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
        end;
    end;

    procedure ValidateSizeRun_FN(var ProdOrderLine_PT: Record "Prod. Order Line"; var xProdOrderLine_PT: Record "Prod. Order Line")
    var
        SizesAssi_LT: Record "BET FN Sizes Assigned";
    begin
        if ProdOrderLine_PT."BET FN Size Run" <> '' then begin
            SizesAssi_LT.Reset();
            SizesAssi_LT.SetRange("Size Run", ProdOrderLine_PT."BET FN Size Run");
            if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                ProdOrderLine_PT.Validate("BET FN Size", SizesAssi_LT.Size);
        end;
        GetVariant_FN(ProdOrderLine_PT);
        CheckChangeOK_FN(ProdOrderLine_PT, xProdOrderLine_PT);
    end;
}

