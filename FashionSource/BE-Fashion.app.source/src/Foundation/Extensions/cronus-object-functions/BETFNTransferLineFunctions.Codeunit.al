/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079406 "BET FN Transfer Line Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Bin" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Sales & Receivables Setup" = r,
                      tabledata "Source Code Setup" = r,
                      tabledata "Transfer Header" = r;

    /// <summary>
    /// FillGenBusPostGroupOnTransLine.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    procedure FillGenBusPostGroupOnTransLine(var TransferLine_PT: Record "Transfer Line"; TransferHeader_PT: Record "Transfer Header")
    begin
        // Übernommen aus TAB5741 "Transfer Line" GetTransHeader().
        TransferLine_PT."BET FN General Bus Post Gr" := TransferHeader_PT."BET FN General Bus Post Gr";
    end;

    /// <summary>
    /// FillItemNo2.
    /// </summary>
    /// <param name="TransferLine">VAR Record "Transfer Line".</param>
    /// <param name="TempTransferLine">Temporary Record "Transfer Line".</param>
    procedure FillItemNo2(var TransferLine: Record "Transfer Line"; TempTransferLine: Record "Transfer Line" temporary)
    var
        Item_LT: Record Item;
    begin
        // Übernommen aus TAB5741 "Transfer Line" - Item No. - OnValidate().

        if TransferLine."Item No." <> '' then begin
            Item_LT.Get(TransferLine."Item No.");
            TransferLine."BET FN Item No 2" := Item_LT."No. 2";
        end else
            TransferLine."BET FN Item No 2" := '';
    end;

    /// <summary>
    /// OnAfterValidateItemNo_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Transfer Line".</param>
    /// <param name="xRec">VAR Record "Transfer Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateItemNo_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        Item_LT: Record Item;
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
        TransferHeader_LT: Record "Transfer Header";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // Übernommen aus TAB5741 "Transfer Line" - Item No. - OnValidate().
        Item_LT.Get(Rec."Item No.");
        TransferHeader_LT.Get(Rec."Document No.");

        Rec.Validate(Rec."BET FN Ident Nos Type Enum", Item_LT."BET FN Ident Nos Type Enum");
        if Item_LT."VAT Bus. Posting Gr. (Price)" <> '' then
            Rec."BET FN VAT Bus Posting Gr Pr" := Item_LT."VAT Bus. Posting Gr. (Price)"
        else begin
            SalesReceivablesSetup_LT.Get();
            Rec."BET FN VAT Bus Posting Gr Pr" := SalesReceivablesSetup_LT."VAT Bus. Posting Gr. (Price)";
        end;
        Rec."BET FN VAT Prod Posting Group" := Item_LT."VAT Prod. Posting Group";

        if CurrFieldNo = Rec.FieldNo(Rec."Item No.") then
            GetSingleFashionAttributes_FN(Rec);

        CreateDim_FN(Rec, TransferHeader_LT, Database::Item, Rec."Item No.", Database::Location, Rec."Transfer-from Code");
        DimMgt_LC.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");

        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Item, Rec."Item No.", Database::Location, Rec."Transfer-to Code");
        DimMgt_LC.UpdateGlobalDimFromDimSetID(Rec."BET FN New Dim Set ID", Rec."BET FN New Shortcut Dim 1 Code", Rec."BET FN New Shortcut Dim 2 Code");
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Item, Rec."Item No.", Database::Location, Rec."In-Transit Code");
        DimMgt_LC.UpdateGlobalDimFromDimSetID(Rec."BET FN Transit Dim Set ID", Rec."BET FN Transit Shc Dim 1 Code", Rec."BET FN Transit Shc Dim 2 Code");
        GetGTIN(Rec);
        CalcGrossSalesPrices_FN(Rec);
        // Konsignationstyp & ggf. abweichende Buchungsgruppen holen...
        ConsignmentMgt_LC.SetConsignmentValuesOnTransferLine(Rec, Rec.FieldNo(Rec."Item No."));

    end;

    /// <summary>
    /// CalcGrossSalesPriceForUnitOfMeasureCode.
    /// </summary>
    /// <param name="TransferLine">VAR Record "Transfer Line".</param>
    /// <param name="xTransferLine">VAR Record "Transfer Line".</param>
    procedure CalcGrossSalesPriceForUnitOfMeasureCode(var TransferLine: Record "Transfer Line"; var xTransferLine: Record "Transfer Line")
    begin
        // #todo all other calls of CalcGrossSalesPrices_FN should be refactored to own functions as well
        if (xTransferLine."Unit of Measure Code" <> TransferLine."Unit of Measure Code") then
            CalcGrossSalesPrices_FN(TransferLine);
    end;

    /// <summary>
    /// OnAfterValidateVariantCode_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Transfer Line".</param>
    /// <param name="xRec">VAR Record "Transfer Line".</param>
    procedure OnAfterValidateVariantCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        // Übernommen aus TAB5741 "Transfer Line" - Variant Code - OnValidate().

        OnBeforeSetFashionAtrributes(Rec, IsHandled);
        if not IsHandled then
            if Rec."Variant Code" <> '' then begin
                ItemVariant_LT.Get(Rec."Item No.", Rec."Variant Code");
                Rec."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                Rec."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                Rec."BET FN Size" := ItemVariant_LT."BET FN Size";
            end;
        if Rec."Variant Code" <> xRec."Variant Code" then
            Rec."BET FN GTIN Code" := '';

        GetGTIN(Rec);

        CalcGrossSalesPrices_FN(Rec);
    end;

    /// <summary>
    /// OnAfterValidateInTransitCode_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Transfer Line".</param>
    procedure OnAfterValidateInTransitCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // Übernommen aus TAB5741 "Transfer Line" - In-Transit Code - OnValidate().
        TransferHeader_LT.Get(Rec."Document No.");

        DimensionManagement.AddDimSource(DimSource, Database::Location, Rec."Transfer-from Code", true);
        Rec.CreateDim(DimSource);
        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."Transfer-to Code", Database::Location, Rec."Transfer-to Code");
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."In-Transit Code", Database::Location, Rec."In-Transit Code");
        CalcGrossSalesPrices_FN(Rec);

    end;

    /// <summary>
    /// OnAfterValidateTransferFromCode_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Transfer Line".</param>
    procedure OnAfterValidateTransferFromCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-from Code - OnValidate().
        TransferHeader_LT.Get(Rec."Document No.");

        DimensionManagement.AddDimSource(DimSource, Database::Item, Rec."Item No.", true);
        Rec.CreateDim(DimSource);
        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."Transfer-to Code", Database::Item, Rec."Item No.");
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."In-Transit Code", Database::Item, Rec."Item No.");

    end;

    /// <summary>
    /// OnAfterValidateTransferToCode_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Transfer Line".</param>
    procedure OnAfterValidateTransferToCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-to Code - OnValidate().
        TransferHeader_LT.Get(Rec."Document No.");

        DimensionManagement.AddDimSource(DimSource, Database::Item, Rec."Item No.", true);
        Rec.CreateDim(DimSource);
        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."Transfer-to Code", Database::Item, Rec."Item No.");
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."In-Transit Code", Database::Item, Rec."Item No.");
        CalcGrossSalesPrices_FN(Rec);

    end;

    /// <summary>
    /// OnAfterValidateTransferFromBinCode_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Transfer Line".</param>
    /// <param name="xRec">VAR Record "Transfer Line".</param>
    procedure OnAfterValidateTransferFromBinCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        Bin_LT: Record Bin;
    begin
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-from Bin Code - OnValidate().
        Bin_LT.Get(Rec."Transfer-from Code", Rec."Transfer-from Bin Code");

        if Rec."Transfer-from Bin Code" <> xRec."Transfer-from Bin Code" then
            if Rec."Transfer-from Bin Code" <> '' then
                Rec."BET FN Transfer From Zone Code" := Bin_LT."Zone Code"
            else
                Rec."BET FN Transfer From Zone Code" := '';

    end;

    /// <summary>
    /// OnAfterValidateTransferToBinCode_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Transfer Line".</param>
    /// <param name="xRec">VAR Record "Transfer Line".</param>
    procedure OnAfterValidateTransferToBinCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        Bin_LT: Record Bin;
    begin
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-to Bin Code - OnValidate().
        Bin_LT.Get(Rec."Transfer-to Code", Rec."Transfer-To Bin Code");

        if Rec."Transfer-To Bin Code" <> xRec."Transfer-To Bin Code" then
            if Rec."Transfer-To Bin Code" <> '' then
                Rec."BET FN Transfer To Zone Code" := Bin_LT."Zone Code"
            else
                Rec."BET FN Transfer To Zone Code" := '';

    end;

    /// <summary>
    /// CopyFromTransLineToTransShipLine.
    /// </summary>
    /// <param name="TransferShipmentLine_PT">VAR Record "Transfer Shipment Line".</param>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    procedure CopyFromTransLineToTransShipLine(var TransferShipmentLine_PT: Record "Transfer Shipment Line"; TransferLine_PT: Record "Transfer Line")
    begin
        TransferShipmentLine_PT."BET FN New Shortcut Dim 1 Code" := TransferLine_PT."BET FN New Shortcut Dim 1 Code";
        TransferShipmentLine_PT."BET FN New Shortcut Dim 2 Code" := TransferLine_PT."BET FN New Shortcut Dim 2 Code";
        TransferShipmentLine_PT."BET FN Transit Shc Dim 1 Code" := TransferLine_PT."BET FN Transit Shc Dim 1 Code";
        TransferShipmentLine_PT."BET FN Transit Shc Dim 2 Code" := TransferLine_PT."BET FN Transit Shc Dim 2 Code";
        TransferShipmentLine_PT."BET FN New Dim Set ID" := TransferLine_PT."BET FN New Dim Set ID";
        TransferShipmentLine_PT."BET FN Transit Dim Set ID" := TransferLine_PT."BET FN Transit Dim Set ID";
        TransferShipmentLine_PT."BET FN Ident Nos Type Enum" := TransferLine_PT."BET FN Ident Nos Type Enum";
        TransferShipmentLine_PT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        TransferShipmentLine_PT."BET FN Size" := TransferLine_PT."BET FN Size";
        TransferShipmentLine_PT."BET FN Colour" := TransferLine_PT."BET FN Colour";
        TransferShipmentLine_PT."BET FN GTIN Code" := TransferLine_PT."BET FN GTIN Code";
        TransferShipmentLine_PT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        TransferShipmentLine_PT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        TransferShipmentLine_PT."BET FN General Bus Post Gr" := TransferLine_PT."BET FN General Bus Post Gr";
        TransferShipmentLine_PT."BET FN Item No 2" := TransferLine_PT."BET FN Item No 2";
        TransferShipmentLine_PT."BET FN Source Type" := TransferLine_PT."BET FN Source Type";
        TransferShipmentLine_PT."BET FN Source Subtype" := TransferLine_PT."BET FN Source Subtype";
        TransferShipmentLine_PT."BET FN Source No" := TransferLine_PT."BET FN Source No";
        TransferShipmentLine_PT."BET FN Source Line No" := TransferLine_PT."BET FN Source Line No";
        TransferShipmentLine_PT."BET FN Source Subline No" := TransferLine_PT."BET FN Source Subline No";
        TransferShipmentLine_PT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";
    end;

    /// <summary>
    /// CopyFromTransLineToTransReceiptLine.
    /// </summary>
    /// <param name="TransferReceiptLine_PT">VAR Record "Transfer Receipt Line".</param>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    procedure CopyFromTransLineToTransReceiptLine(var TransferReceiptLine_PT: Record "Transfer Receipt Line"; TransferLine_PT: Record "Transfer Line")
    begin
        TransferReceiptLine_PT."BET FN New Shortcut Dim 1 Code" := TransferLine_PT."BET FN New Shortcut Dim 1 Code";
        TransferReceiptLine_PT."BET FN New Shortcut Dim 2 Code" := TransferLine_PT."BET FN New Shortcut Dim 2 Code";
        TransferReceiptLine_PT."BET FN Transit Shc Dim 1 Code" := TransferLine_PT."BET FN Transit Shc Dim 1 Code";
        TransferReceiptLine_PT."BET FN Transit Shc Dim 2 Code" := TransferLine_PT."BET FN Transit Shc Dim 2 Code";
        TransferReceiptLine_PT."BET FN New Dim Set ID" := TransferLine_PT."BET FN New Dim Set ID";
        TransferReceiptLine_PT."BET FN Transit Dim Set ID" := TransferLine_PT."BET FN Transit Dim Set ID";
        TransferReceiptLine_PT."BET FN Ident Nos Type Enum" := TransferLine_PT."BET FN Ident Nos Type Enum";
        TransferReceiptLine_PT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        TransferReceiptLine_PT."BET FN Size" := TransferLine_PT."BET FN Size";
        TransferReceiptLine_PT."BET FN Colour" := TransferLine_PT."BET FN Colour";
        TransferReceiptLine_PT."BET FN GTIN Code" := TransferLine_PT."BET FN GTIN Code";
        TransferReceiptLine_PT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        TransferReceiptLine_PT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        TransferReceiptLine_PT."BET FN Item No 2" := TransferLine_PT."BET FN Item No 2";
        TransferReceiptLine_PT."BET FN Transfer From Zone Code" := TransferLine_PT."BET FN Transfer From Zone Code";
        TransferReceiptLine_PT."BET FN Transfer To Zone Code" := TransferLine_PT."BET FN Transfer To Zone Code";
        TransferReceiptLine_PT."BET FN General Bus Post Gr" := TransferLine_PT."BET FN General Bus Post Gr";
        TransferReceiptLine_PT."BET FN Source Type" := TransferLine_PT."BET FN Source Type";
        TransferReceiptLine_PT."BET FN Source Subtype" := TransferLine_PT."BET FN Source Subtype";
        TransferReceiptLine_PT."BET FN Source No" := TransferLine_PT."BET FN Source No";
        TransferReceiptLine_PT."BET FN Source Line No" := TransferLine_PT."BET FN Source Line No";
        TransferReceiptLine_PT."BET FN Source Subline No" := TransferLine_PT."BET FN Source Subline No";
        // ENDE 459
        TransferReceiptLine_PT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";
    end;

    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    procedure GetVariant_FN(var TransferLine_PT: Record "Transfer Line")
    var
        Variant_LT: Record "Item Variant";
        UnknownVariantErr: Label 'Unknown variant.';
    begin
        Variant_LT.Reset();
        if (TransferLine_PT."BET FN Ident Nos Type Enum" <> TransferLine_PT."BET FN Ident Nos Type Enum"::Default) then
            if (TransferLine_PT."BET FN Colour" = '') or (TransferLine_PT."BET FN Size Run" = '') or (TransferLine_PT."BET FN Size" = '') then begin
                if TransferLine_PT."Variant Code" <> '' then
                    TransferLine_PT."Variant Code" := '';
            end else
                if TransferLine_PT."Variant Code" <> '' then begin
                    Variant_LT.Get(TransferLine_PT."Item No.", TransferLine_PT."Variant Code");
                    TransferLine_PT.TestField("BET FN Colour", Variant_LT."BET FN Colour");
                    TransferLine_PT.TestField("BET FN Size Run", Variant_LT."BET FN Size Run");
                    TransferLine_PT.TestField("BET FN Size", Variant_LT."BET FN Size");
                end else begin
                    Variant_LT.SetRange("Item No.", TransferLine_PT."Item No.");
                    Variant_LT.SetRange("BET FN Colour", TransferLine_PT."BET FN Colour");
                    Variant_LT.SetRange("BET FN Size Run", TransferLine_PT."BET FN Size Run");
                    Variant_LT.SetRange("BET FN Size", TransferLine_PT."BET FN Size");
                    if Variant_LT.FindFirst() then
                        // statt: TransferLine_PT."Variant Code" := Variant_LT.Code;
                        // statt: CalcGrossSalesPrices_FN(Rec);
                        TransferLine_PT.Validate("Variant Code", Variant_LT.Code)

                    else
                        Error(UnknownVariantErr);
                end;
    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    procedure GetEAN_FN(var TransferLine_PT: Record "Transfer Line"): Boolean
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        if (TransferLine_PT."BET FN Identification Nos Type" <> TransferLine_PT."BET FN Identification Nos Type"::Default) and (TransferLine_PT."Variant Code" = '') then
            exit;
        if EAN_LT.GetEAN_FN(TransferLine_PT."Item No.", TransferLine_PT."Variant Code", EAN_LT) then
            TransferLine_PT."BET FN EAN Code" := EAN_LT.Code
    end;

    procedure GetGTIN(var TransferLine: Record "Transfer Line"): Boolean
    var
        ItemReference: Record "Item Reference";
    begin
        if (TransferLine."BET FN Ident Nos Type Enum" <> TransferLine."BET FN Ident Nos Type Enum"::Default) and (TransferLine."Variant Code" = '') then
            exit;

        if ItemReference.BETFNGetGTIN(TransferLine."Item No.", TransferLine."Variant Code", ItemReference) then
            TransferLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// GetSingleFashionAttributes_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    procedure GetSingleFashionAttributes_FN(var TransferLine_PT: Record "Transfer Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if TransferLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", TransferLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            TransferLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", TransferLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                TransferLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", TransferLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then
                TransferLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");
        end;
    end;

    /// <summary>
    /// ReservationIsDisabled_FN.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#18447 FashionSetup."Disable Reservation --> removed', '25.1')]
    procedure ReservationIsDisabled_FN(): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
#pragma warning disable AL0432
        exit(FashionSetup_LT.CheckIfReservationIsDisabled());
#pragma warning restore AL0432
    end;

    /// <summary>
    /// CreateDim_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="TransHeader_PT">Record "Transfer Header".</param>
    /// <param name="Type1">Integer.</param>
    /// <param name="No1">Code[20].</param>
    /// <param name="Type2">Integer.</param>
    /// <param name="No2">Code[20].</param>
    procedure CreateDim_FN(var TransferLine_PT: Record "Transfer Line"; TransHeader_PT: Record "Transfer Header"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        SourceCodeSetup.Get();
        DimensionManagement.AddDimSource(DimSource, Type1, No1, true);
        TransferLine_PT."Shortcut Dimension 1 Code" := '';
        TransferLine_PT."Shortcut Dimension 2 Code" := '';

        // Für DIM vom Lagerort
        DimensionManagement.AddDimSource(DimSource, Type2, No2);

        TransferLine_PT."Dimension Set ID" :=
            DimensionManagement.GetDefaultDimID(
                DimSource, SourceCodeSetup.Transfer, TransferLine_PT."Shortcut Dimension 1 Code", TransferLine_PT."Shortcut Dimension 2 Code", TransHeader_PT."Dimension Set ID", Database::Item
            );
    end;

    /// <summary>
    /// CreateNewDim_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="TransHeader_PT">Record "Transfer Header".</param>
    /// <param name="Type1">Integer.</param>
    /// <param name="No1">Code[20].</param>
    /// <param name="Type2">Integer.</param>
    /// <param name="No2">Code[20].</param>
    procedure CreateNewDim_FN(var TransferLine_PT: Record "Transfer Line"; TransHeader_PT: Record "Transfer Header"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        SourceCodeSetup.Get();
        DimensionManagement.AddDimSource(DimSource, Type1, No1, true);
        TransferLine_PT."BET FN New Shortcut Dim 1 Code" := '';
        TransferLine_PT."BET FN New Shortcut Dim 2 Code" := '';

        // Für DIM vom Lagerort
        DimensionManagement.AddDimSource(DimSource, Type2, No2);

        TransferLine_PT."BET FN New Dim Set ID" :=
            DimensionManagement.GetDefaultDimID(
                DimSource, SourceCodeSetup.Transfer, TransferLine_PT."BET FN New Shortcut Dim 1 Code", TransferLine_PT."BET FN New Shortcut Dim 2 Code", TransHeader_PT."Dimension Set ID", Database::Item
            );
    end;

    /// <summary>
    /// CreateTransitDim_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="TransHeader_PT">Record "Transfer Header".</param>
    /// <param name="Type1">Integer.</param>
    /// <param name="No1">Code[20].</param>
    /// <param name="Type2">Integer.</param>
    /// <param name="No2">Code[20].</param>
    procedure CreateTransitDim_FN(var TransferLine_PT: Record "Transfer Line"; TransHeader_PT: Record "Transfer Header"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimMgt_LC: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        SourceCodeSetup.Get();
        DimMgt_LC.AddDimSource(DimSource, Type1, No1, true);
        TransferLine_PT."BET FN Transit Shc Dim 1 Code" := '';
        TransferLine_PT."BET FN Transit Shc Dim 2 Code" := '';

        // Für DIM vom Lagerort
        DimMgt_LC.AddDimSource(DimSource, Type2, No2);

        TransferLine_PT."BET FN Transit Dim Set ID" :=
            DimMgt_LC.GetDefaultDimID(
            DimSource, SourceCodeSetup.Transfer, TransferLine_PT."BET FN Transit Shc Dim 1 Code", TransferLine_PT."BET FN Transit Shc Dim 2 Code", TransHeader_PT."Dimension Set ID", Database::Item);
    end;

    /// <summary>
    /// ShowNewDimensions_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="xTransferLine_PT">Record "Transfer Line".</param>
    procedure ShowNewDimensions_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        TransferLine_PT."BET FN New Dim Set ID" :=
          DimMgt_LC.EditDimensionSet(TransferLine_PT."BET FN New Dim Set ID", CopyStr(StrSubstNo('%1 %2 %3', TransferLine_PT.TableCaption(), TransferLine_PT."Document No.", TransferLine_PT."Line No."), 1, 100));
        VerifyItemLineDim_FN(TransferLine_PT, xTransferLine_PT);
        DimMgt_LC.UpdateGlobalDimFromDimSetID(TransferLine_PT."BET FN New Dim Set ID", TransferLine_PT."BET FN New Shortcut Dim 1 Code", TransferLine_PT."BET FN New Shortcut Dim 2 Code");
    end;

    /// <summary>
    /// ShowTransitDimensions_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="xTransferLine_PT">Record "Transfer Line".</param>
    procedure ShowTransitDimensions_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        TransferLine_PT."BET FN Transit Dim Set ID" :=
          DimMgt_LC.EditDimensionSet(TransferLine_PT."BET FN Transit Dim Set ID", CopyStr(StrSubstNo('%1 %2 %3', TransferLine_PT.TableCaption(), TransferLine_PT."Document No.", TransferLine_PT."Line No."), 1, 250));
        VerifyItemLineDim_FN(TransferLine_PT, xTransferLine_PT);
        DimMgt_LC.UpdateGlobalDimFromDimSetID(TransferLine_PT."BET FN Transit Dim Set ID", TransferLine_PT."BET FN Transit Shc Dim 1 Code", TransferLine_PT."BET FN Transit Shc Dim 2 Code");
    end;

    /// <summary>
    /// CalcGrossSalesPrices_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    procedure CalcGrossSalesPrices_FN(var TransferLine_PT: Record "Transfer Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        TransferLine_PT.Validate(TransferLine_PT."BET FN New Gross Sales Pr LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, TransferLine_PT."Item No.", TransferLine_PT."Variant Code", TransferLine_PT."Transfer-to Code", TransferLine_PT."Unit of Measure Code", TransferLine_PT."Shipment Date"));

        if TransferLine_PT."In-Transit Code" <> '' then
            TransferLine_PT.Validate(TransferLine_PT."BET FN Transit Gs Sales Pr LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, TransferLine_PT."Item No.", TransferLine_PT."Variant Code", TransferLine_PT."In-Transit Code", TransferLine_PT."Unit of Measure Code", TransferLine_PT."Shipment Date"));
    end;

    /// <summary>
    /// ShowReclasDimensions_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    procedure ShowReclasDimensions_FN(var TransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.EditReclasDimensionSet(
          TransferLine_PT."Dimension Set ID", TransferLine_PT."BET FN New Dim Set ID", StrSubstNo('%1 %2 %3', Database::"Transfer Header", TransferLine_PT."Document No.", TransferLine_PT."Line No."),
          TransferLine_PT."Shortcut Dimension 1 Code", TransferLine_PT."Shortcut Dimension 2 Code", TransferLine_PT."BET FN New Shortcut Dim 1 Code", TransferLine_PT."BET FN New Shortcut Dim 2 Code");
    end;

    local procedure VerifyItemLineDim_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    begin
        if IsShippedDimChanged_FN(TransferLine_PT, xTransferLine_PT) then
            ConfirmShippedDimChange_FN(TransferLine_PT);
    end;

    /// <summary>
    /// IsShippedDimChanged_FN.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="xTransferLine_PT">Record "Transfer Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IsShippedDimChanged_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line"): Boolean
    begin
        //Statt:
        //exit(("Dimension Set ID" <> xRec."Dimension Set ID") AND
        exit(((TransferLine_PT."Dimension Set ID" <> xTransferLine_PT."Dimension Set ID") or
              (TransferLine_PT."BET FN New Dim Set ID" <> xTransferLine_PT."BET FN New Dim Set ID") or
              (TransferLine_PT."BET FN Transit Dim Set ID" <> xTransferLine_PT."BET FN Transit Dim Set ID")) and
          ((TransferLine_PT."Quantity Shipped" <> 0) or (TransferLine_PT."Qty. Shipped (Base)" <> 0)));
    end;

    /// <summary>
    /// ConfirmShippedDimChange_FN.
    /// </summary>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure ConfirmShippedDimChange_FN(TransferLine_PT: Record "Transfer Line"): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CancelledErr: Label 'Cancelled.';
        KeepChangedDimensionQst: Label 'You have changed one or more dimensions on the %1, which is already shipped. When you post the line with the changed dimension to General Ledger, amounts on the Inventory Interim account will be out of balance when reported per dimension.\\Do you want to keep the changed dimension?', Comment = '%1';
    begin
        if not ConfirmManagement.GetResponse(StrSubstNo(KeepChangedDimensionQst, TransferLine_PT.TableCaption()), false) then
            Error(CancelledErr);

        exit(true);
    end;


    /// <summary>
    /// Sets the Inventory Posting Group on the transfer line to the shadow posting group if both the source and destination locations are shadow locations.
    /// </summary>
    /// <param name="TransferLine">VAR Record "Transfer Line".</param>
    procedure SetLineInvPostGroupShadow(var TransferLine: Record "Transfer Line")
    var
        TransferHeader: Record "Transfer Header";
        FromLocation: Record Location;
        ToLocation: Record Location;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";

    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if TransferHeader.Get(TransferLine."Document No.") then
            if FromLocation.Get(TransferHeader."Transfer-from Code") and ToLocation.Get(TransferHeader."Transfer-to Code") then
                if FromLocation."BET FN Shadow Location" and ToLocation."BET FN Shadow Location" then
                    TransferLine."Inventory Posting Group" := BETFNFashionSetup."Transfer Shadow Inv.PostingGrp";
    end;

    procedure ValidateGTINCode(var TransferLine: Record "Transfer Line"; var xTransferLine: Record "Transfer Line")
    var
        ItemReference: Record "Item Reference";
        TransferLineBuffer: Record "Transfer Line";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
    begin
        // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
        BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Transfer Line", xTransferLine, TransferLine, TransferLine.FieldNo("BET FN GTIN Code"));

        if (TransferLine."BET FN GTIN Code" <> '') and (TransferLine."BET FN GTIN Code" <> xTransferLine."BET FN GTIN Code") then begin
            BETFNFashionCheckMgt.CheckGTINCode(TransferLine."BET FN GTIN Code", true);

            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", TransferLine."BET FN GTIN Code");
            ItemReference.FindFirst();  // must exist

            case ItemReference."Reference Type" of
                "Item Reference Type"::"BET FN GTIN":
                    begin
                        TransferLineBuffer := TransferLine;
                        TransferLine.Validate("Item No.", ItemReference."Item No.");
                        TransferLine.Validate("Variant Code", ItemReference."Variant Code");
                        TransferLine."BET FN GTIN Code" := TransferLineBuffer."BET FN GTIN Code";
                    end;
            end;
        end;
    end;

    procedure LookupItemNo2_FN(var TransferLine: Record "Transfer Line")
    var
        Item_LT: Record Item;
    begin
        if TransferLine."Item No." <> '' then
            Item_LT.Get(TransferLine."Item No.");

        if Page.RunModal(0, Item_LT) = Action::LookupOK then
            TransferLine.Validate("BET FN Item No 2", Item_LT."No. 2");
    end;

    procedure ValidateItemNo2_FN(var TransferLine: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if TransferLine."BET FN Item No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", TransferLine."BET FN Item No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                TransferLine.Validate("Item No.", Item_LT."No.");

                if CurrFieldNo = TransferLine.FieldNo("BET FN Item No 2") then
                    GetSingleFashionAttributes_FN(TransferLine);

            end else
                Error(NoIsNotUniqueErr);
        end;
    end;

    procedure TestStatusOpen_BETFN(TransferLine_PT: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        TransferHeader_LT.Get(TransferLine_PT."Document No.");
        TransferHeader_LT.TestStatusOpen();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetFashionAtrributes(var TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    begin
    end;
}

