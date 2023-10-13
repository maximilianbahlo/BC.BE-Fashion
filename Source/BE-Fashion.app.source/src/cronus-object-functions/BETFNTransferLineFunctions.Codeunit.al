/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079406 "BET FN Transfer Line Functions"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    // beterna USC 01.02.2018 - Auslagerung aus T5745
    //   BEDAV FL 29.09.14 DIM vom Lagerort
    //   BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe mit durchbuchen
    //   BEDAV TK 30.06.15 Ticket 459 Source Felder durchbuchen
    //   BEDAV CZ 12.02.16 Konsignation
    // beterna USC 01.02.2018 - Auslagerung aus T5747
    //   BEDAV FL 29.09.14 DIM vom Lagerort
    //   BEDAV USC 28.01.15 fehlende Fashion-Felder mit durchbuchen
    //   BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe mit durchbuchen
    //   BEDAV TK 30.06.15 Ticket 459 Source Felder durchbuchen
    //   BEDAV CZ 12.02.16 Konsignation
    // beterna CLI 02.08.19 Code-Isolierung: - FN-Funktionen aus TAB5741 "Transfer Line" ausgelagert:
    //                                             - GetVariant_FN
    //                                             - GetEAN_FN
    //                                             - GetSingleFashionAttributes_FN
    //                                             - ReservationIsDisabled_FN
    //                                             - CreateNewDim_FN
    //                                             - CreateTransitDim_FN
    //                                             - ShowNewDimensions_FN
    //                                             - ShowTransitDimensions_FN
    //                                             - CalcGrossSalesPrices_FN
    //                                             - ShowReclasDimensions_FN
    //                                       - Kommentare aus TAB5741 "Transfer Line" übernommen:
    //                                             - BEDAV SF 22.02.16 Zentrale EAN FKT.
    //                                             - BEDAV CLI 01.04.16 Ticket 651: Funktion "GetVariant_FN" angepasst
    // beterna KWE 22.08.2019 - "OnAfterGetTransHeader_FN" aus TAB5741 ausgelagert


    trigger OnRun()
    begin
    end;

    procedure FillGenBusPostGroupOnTransLine(var TransferLine_PT: Record "Transfer Line"; TransferHeader_PT: Record "Transfer Header")
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB5741 "Transfer Line" GetTransHeader().
        TransferLine_PT."BET FN General Bus Post Gr" := TransferHeader_PT."BET FN General Bus Post Gr";
    end;

    procedure FillItemNo2(var TransferLine: Record "Transfer Line"; TempTransferLine: Record "Transfer Line" temporary)
    var
        Item_LT: Record Item;
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Item No. - OnValidate().

        if TransferLine."Item No." <> '' then begin
            Item_LT.Get(TransferLine."Item No.");
            TransferLine."BET FN Item No 2" := Item_LT."No. 2";
        end else
            TransferLine."BET FN Item No 2" := '';
    end;

    procedure OnAfterValidateItemNo_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        Item_LT: Record Item;
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
        TransferHeader_LT: Record "Transfer Header";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Item No. - OnValidate().
        Item_LT.Get(Rec."Item No.");
        TransferHeader_LT.Get(Rec."Document No.");

        Rec.Validate(Rec."BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
        // beterna USC 29.12.17 #1067...
        if Item_LT."VAT Bus. Posting Gr. (Price)" <> '' then
            Rec."BET FN VAT Bus Posting Gr Pr" := Item_LT."VAT Bus. Posting Gr. (Price)"
        else begin
            SalesReceivablesSetup_LT.Get();
            Rec."BET FN VAT Bus Posting Gr Pr" := SalesReceivablesSetup_LT."VAT Bus. Posting Gr. (Price)";
        end;
        // ...beterna USC 29.12.17
        Rec."BET FN VAT Prod Posting Group" := Item_LT."VAT Prod. Posting Group";

        if CurrFieldNo = Rec.FieldNo(Rec."Item No.") then
            GetSingleFashionAttributes_FN(Rec);

        CreateDim_FN(Rec, TransferHeader_LT, Database::Item, Rec."Item No.", Database::Location, Rec."Transfer-from Code");
        DimMgt_LC.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
        
        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Item, Rec."Item No.", Database::Location, Rec."Transfer-to Code");
        DimMgt_LC.UpdateGlobalDimFromDimSetID(Rec."BET FN New Dim Set ID", Rec."BET FN New Shortcut Dim 1 Code", Rec."BET FN New Shortcut Dim 2 Code");
        // BEDAV AxS 29.10.15 Ticket 534
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Item, Rec."Item No.", Database::Location, Rec."In-Transit Code");
        DimMgt_LC.UpdateGlobalDimFromDimSetID(Rec."BET FN Transit Dim Set ID", Rec."BET FN Transit Shc Dim 1 Code", Rec."BET FN Transit Shc Dim 2 Code");
        // BEDAV AxS 29.10.15 Ticket 534
        GetEAN_FN(Rec);
        CalcGrossSalesPrices_FN(Rec);
        // Fashion [consignment] BEDAV CZ 14.03.16...
        // Konsignationstyp & ggf. abweichende Buchungsgruppen holen...
        ConsignmentMgt_LC.SetConsignmentValuesOnTransferLine(Rec, Rec.FieldNo(Rec."Item No."));

    end;

    procedure OnAfterValidateVariantCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Variant Code - OnValidate().

        ItemVariant_LT.Get(Rec."Item No.", Rec."Variant Code");

        Rec."BET FN Colour" := ItemVariant_LT."BET FN Colour";
        Rec."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
        Rec."BET FN Size" := ItemVariant_LT."BET FN Size";

        if Rec."Variant Code" <> xRec."Variant Code" then
            Rec."BET FN EAN Code" := '';

        GetEAN_FN(Rec);

        CalcGrossSalesPrices_FN(Rec);
    end;

    procedure OnAfterValidateInTransitCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - In-Transit Code - OnValidate().
        TransferHeader_LT.Get(Rec."Document No.");

        DimensionManagement.AddDimSource(DimSource, Database::Location, Rec."Transfer-from Code", true);
        Rec.CreateDim(DimSource);
        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."Transfer-to Code", Database::Location, Rec."Transfer-to Code");
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."In-Transit Code", Database::Location, Rec."In-Transit Code");
        CalcGrossSalesPrices_FN(Rec);

    end;

    procedure OnAfterValidateTransferFromCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-from Code - OnValidate().
        TransferHeader_LT.Get(Rec."Document No.");

        DimensionManagement.AddDimSource(DimSource, Database::Item, Rec."Item No.", true);
        Rec.CreateDim(DimSource);
        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."Transfer-to Code", Database::Item, Rec."Item No.");
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."In-Transit Code", Database::Item, Rec."Item No.");

    end;

    procedure OnAfterValidateTransferToCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-to Code - OnValidate().
        TransferHeader_LT.Get(Rec."Document No.");

        DimensionManagement.AddDimSource(DimSource, Database::Item, Rec."Item No.", true);
        Rec.CreateDim(DimSource);
        CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."Transfer-to Code", Database::Item, Rec."Item No.");
        CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, Rec."In-Transit Code", Database::Item, Rec."Item No.");
        CalcGrossSalesPrices_FN(Rec);

    end;

    procedure OnAfterValidateTransferFromBinCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-from Bin Code - OnValidate().
        Bin_LT.Get(Rec."Transfer-from Code", Rec."Transfer-from Bin Code");

        if Rec."Transfer-from Bin Code" <> xRec."Transfer-from Bin Code" then
            if Rec."Transfer-from Bin Code" <> '' then
                Rec."BET FN Transfer From Zone Code" := Bin_LT."Zone Code"
            else
                Rec."BET FN Transfer From Zone Code" := '';

    end;

    procedure OnAfterValidateTransferToBinCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-to Bin Code - OnValidate().
        Bin_LT.Get(Rec."Transfer-to Code", Rec."Transfer-to Bin Code");

        if Rec."Transfer-To Bin Code" <> xRec."Transfer-To Bin Code" then
            if Rec."Transfer-To Bin Code" <> '' then
                Rec."BET FN Transfer To Zone Code" := Bin_LT."Zone Code"
            else
                Rec."BET FN Transfer To Zone Code" := '';

    end;

    procedure CopyFromTransLineToTransShipLine(var TransferShipmentLine_PT: Record "Transfer Shipment Line"; TransferLine_PT: Record "Transfer Line")
    begin
        // beterna USC 01.02.2018 aus T5745 ausgelagert
        // BEDAV FL DIM 29.09.14...
        TransferShipmentLine_PT."BET FN New Shortcut Dim 1 Code" := TransferLine_PT."BET FN New Shortcut Dim 1 Code";
        TransferShipmentLine_PT."BET FN New Shortcut Dim 2 Code" := TransferLine_PT."BET FN New Shortcut Dim 2 Code";
        TransferShipmentLine_PT."BET FN Transit Shc Dim 1 Code" := TransferLine_PT."BET FN Transit Shc Dim 1 Code";
        TransferShipmentLine_PT."BET FN Transit Shc Dim 2 Code" := TransferLine_PT."BET FN Transit Shc Dim 2 Code";
        TransferShipmentLine_PT."BET FN New Dim Set ID" := TransferLine_PT."BET FN New Dim Set ID";
        TransferShipmentLine_PT."BET FN Transit Dim Set ID" := TransferLine_PT."BET FN Transit Dim Set ID";
        // ...BEDAV FL DIM 29.09.14
        TransferShipmentLine_PT."BET FN Identification Nos Type" := TransferLine_PT."BET FN Identification Nos Type";
        TransferShipmentLine_PT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        TransferShipmentLine_PT."BET FN Size" := TransferLine_PT."BET FN Size";
        TransferShipmentLine_PT."BET FN Colour" := TransferLine_PT."BET FN Colour";
        TransferShipmentLine_PT."BET FN EAN Code" := TransferLine_PT."BET FN EAN Code";
        TransferShipmentLine_PT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        TransferShipmentLine_PT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        TransferShipmentLine_PT."BET FN General Bus Post Gr" := TransferLine_PT."BET FN General Bus Post Gr";
        TransferShipmentLine_PT."BET FN Item No 2" := TransferLine_PT."BET FN Item No 2";
        // BEDAV CZ 22.04.15
        // BEDAV TK 30.06.2015 Ticket 459 Sourcefelder durchbuchen...
        TransferShipmentLine_PT."BET FN Source Type" := TransferLine_PT."BET FN Source Type";
        TransferShipmentLine_PT."BET FN Source Subtype" := TransferLine_PT."BET FN Source Subtype";
        TransferShipmentLine_PT."BET FN Source No" := TransferLine_PT."BET FN Source No";
        TransferShipmentLine_PT."BET FN Source Line No" := TransferLine_PT."BET FN Source Line No";
        TransferShipmentLine_PT."BET FN Source Subline No" := TransferLine_PT."BET FN Source Subline No";
        // ...BEDAV TK 30.06.2015 Ticket 459
        TransferShipmentLine_PT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";   // BEDAV CZ 12.02.16
    end;

    procedure CopyFromTransLineToTransReceiptLine(var TransferReceiptLine_PT: Record "Transfer Receipt Line"; TransferLine_PT: Record "Transfer Line")
    begin
        // beterna USC 01.02.2018 aus T5745 ausgelagert
        // DIM BEDAV FL 29.09.14...
        TransferReceiptLine_PT."BET FN New Shortcut Dim 1 Code" := TransferLine_PT."BET FN New Shortcut Dim 1 Code";
        TransferReceiptLine_PT."BET FN New Shortcut Dim 2 Code" := TransferLine_PT."BET FN New Shortcut Dim 2 Code";
        TransferReceiptLine_PT."BET FN Transit Shc Dim 1 Code" := TransferLine_PT."BET FN Transit Shc Dim 1 Code";
        TransferReceiptLine_PT."BET FN Transit Shc Dim 2 Code" := TransferLine_PT."BET FN Transit Shc Dim 2 Code";
        TransferReceiptLine_PT."BET FN New Dim Set ID" := TransferLine_PT."BET FN New Dim Set ID";
        TransferReceiptLine_PT."BET FN Transit Dim Set ID" := TransferLine_PT."BET FN Transit Dim Set ID";
        // ...DIM BEDAV FL 29.09.14
        TransferReceiptLine_PT."BET FN Identification Nos Type" := TransferLine_PT."BET FN Identification Nos Type";
        TransferReceiptLine_PT."BET FN Size Run" := TransferLine_PT."BET FN Size Run";
        TransferReceiptLine_PT."BET FN Size" := TransferLine_PT."BET FN Size";
        TransferReceiptLine_PT."BET FN Colour" := TransferLine_PT."BET FN Colour";
        TransferReceiptLine_PT."BET FN EAN Code" := TransferLine_PT."BET FN EAN Code";
        TransferReceiptLine_PT."BET FN VAT Bus Posting Gr Pr" := TransferLine_PT."BET FN VAT Bus Posting Gr Pr";
        TransferReceiptLine_PT."BET FN VAT Prod Posting Group" := TransferLine_PT."BET FN VAT Prod Posting Group";
        TransferReceiptLine_PT."BET FN Item No 2" := TransferLine_PT."BET FN Item No 2";
        // BEDAV USC 28.01.15
        TransferReceiptLine_PT."BET FN Transfer From Zone Code" := TransferLine_PT."BET FN Transfer From Zone Code";
        // BEDAV USC 28.01.15
        TransferReceiptLine_PT."BET FN Transfer To Zone Code" := TransferLine_PT."BET FN Transfer To Zone Code";
        // BEDAV USC 28.01.15
        TransferReceiptLine_PT."BET FN General Bus Post Gr" := TransferLine_PT."BET FN General Bus Post Gr";
        // BEDAV CZ 22.04.15
        // BEDAV TK 30.06.2015 Ticket 459 Sourcefelder durchbuchen
        TransferReceiptLine_PT."BET FN Source Type" := TransferLine_PT."BET FN Source Type";
        TransferReceiptLine_PT."BET FN Source Subtype" := TransferLine_PT."BET FN Source Subtype";
        TransferReceiptLine_PT."BET FN Source No" := TransferLine_PT."BET FN Source No";
        TransferReceiptLine_PT."BET FN Source Line No" := TransferLine_PT."BET FN Source Line No";
        TransferReceiptLine_PT."BET FN Source Subline No" := TransferLine_PT."BET FN Source Subline No";
        // ENDE 459
        TransferReceiptLine_PT."BET FN Retail Consignment Type" := TransferLine_PT."BET FN Retail Consignment Type";  // BEDAV CZ 12.02.16
    end;

    procedure GetVariant_FN(var TransferLine_PT: Record "Transfer Line")
    var
        Variant_LT: Record "Item Variant";
        UnknownVariantErr: Label 'Unknown variant.';
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        Variant_LT.Reset();
        if (TransferLine_PT."BET FN Identification Nos Type" <> TransferLine_PT."BET FN Identification Nos Type"::Default) then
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

                        // BEDAV CLI 01.04.16...
                        // statt: TransferLine_PT."Variant Code" := Variant_LT.Code;
                        // statt: CalcGrossSalesPrices_FN(Rec);
                        TransferLine_PT.Validate("Variant Code", Variant_LT.Code)
                    // ... BEDAV CLI 01.04.16

                    else
                        Error(UnknownVariantErr);
                end;

        // GetEAN_FN(Rec); //BEDAV CLI 01.04.16
    end;

    procedure GetEAN_FN(var TransferLine_PT: Record "Transfer Line"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        if (TransferLine_PT."BET FN Identification Nos Type" <> TransferLine_PT."BET FN Identification Nos Type"::Default) and (TransferLine_PT."Variant Code" = '') then
            exit;
        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(TransferLine_PT."Item No.", TransferLine_PT."Variant Code", EAN_LT) then
            TransferLine_PT."BET FN EAN Code" := EAN_LT.Code


    end;

    procedure GetSingleFashionAttributes_FN(var TransferLine_PT: Record "Transfer Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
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

    procedure ReservationIsDisabled_FN(): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        exit(FashionSetup_LT.CheckIfReservationIsDisabled());
    end;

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
    
    procedure CreateNewDim_FN(var TransferLine_PT: Record "Transfer Line"; TransHeader_PT: Record "Transfer Header"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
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

    procedure CreateTransitDim_FN(var TransferLine_PT: Record "Transfer Line"; TransHeader_PT: Record "Transfer Header"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimMgt_LC: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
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

    procedure ShowNewDimensions_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        TransferLine_PT."BET FN New Dim Set ID" :=
          DimMgt_LC.EditDimensionSet(TransferLine_PT."BET FN New Dim Set ID", StrSubstNo('%1 %2 %3', TransferLine_PT.TableCaption(), TransferLine_PT."Document No.", TransferLine_PT."Line No."));
        VerifyItemLineDim_FN(TransferLine_PT, xTransferLine_PT);
        DimMgt_LC.UpdateGlobalDimFromDimSetID(TransferLine_PT."BET FN New Dim Set ID", TransferLine_PT."BET FN New Shortcut Dim 1 Code", TransferLine_PT."BET FN New Shortcut Dim 2 Code");
    end;

    procedure ShowTransitDimensions_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        TransferLine_PT."BET FN Transit Dim Set ID" :=
          DimMgt_LC.EditDimensionSet(TransferLine_PT."BET FN Transit Dim Set ID", StrSubstNo('%1 %2 %3', TransferLine_PT.TableCaption(), TransferLine_PT."Document No.", TransferLine_PT."Line No."));
        VerifyItemLineDim_FN(TransferLine_PT, xTransferLine_PT);
        DimMgt_LC.UpdateGlobalDimFromDimSetID(TransferLine_PT."BET FN Transit Dim Set ID", TransferLine_PT."BET FN Transit Shc Dim 1 Code", TransferLine_PT."BET FN Transit Shc Dim 2 Code");
    end;

    procedure CalcGrossSalesPrices_FN(var TransferLine_PT: Record "Transfer Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        TransferLine_PT.Validate(TransferLine_PT."BET FN New Gross Sales Pr LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", TransferLine_PT."Item No.", TransferLine_PT."Variant Code", TransferLine_PT."Transfer-to Code", TransferLine_PT."Shipment Date"));

        if TransferLine_PT."In-Transit Code" <> '' then
            TransferLine_PT.Validate(TransferLine_PT."BET FN Transit Gs Sales Pr LCY", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", TransferLine_PT."Item No.", TransferLine_PT."Variant Code", TransferLine_PT."In-Transit Code", TransferLine_PT."Shipment Date"));

    end;

    procedure ShowReclasDimensions_FN(var TransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        DimMgt_LC.EditReclasDimensionSet(
          TransferLine_PT."Dimension Set ID", TransferLine_PT."BET FN New Dim Set ID", StrSubstNo('%1 %2 %3', Database::"Transfer Header", TransferLine_PT."Document No.", TransferLine_PT."Line No."),
          TransferLine_PT."Shortcut Dimension 1 Code", TransferLine_PT."Shortcut Dimension 2 Code", TransferLine_PT."BET FN New Shortcut Dim 1 Code", TransferLine_PT."BET FN New Shortcut Dim 2 Code");
    end;

    local procedure VerifyItemLineDim_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        if IsShippedDimChanged_FN(TransferLine_PT, xTransferLine_PT) then
            ConfirmShippedDimChange_FN(TransferLine_PT);
    end;

    procedure IsShippedDimChanged_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line"): Boolean
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        //BEDAV CLI 24.08.16 ...
        //Statt:
        //exit(("Dimension Set ID" <> xRec."Dimension Set ID") AND
        exit(((TransferLine_PT."Dimension Set ID" <> xTransferLine_PT."Dimension Set ID") or
              (TransferLine_PT."BET FN New Dim Set ID" <> xTransferLine_PT."BET FN New Dim Set ID") or
              (TransferLine_PT."BET FN Transit Dim Set ID" <> xTransferLine_PT."BET FN Transit Dim Set ID")) and
        //... BEDAV CLI 24.08.16
          ((TransferLine_PT."Quantity Shipped" <> 0) or (TransferLine_PT."Qty. Shipped (Base)" <> 0)));
    end;

    procedure ConfirmShippedDimChange_FN(TransferLine_PT: Record "Transfer Line"): Boolean
    var
        KeepChangedDimensionQst: Label 'You have changed one or more dimensions on the %1, which is already shipped. When you post the line with the changed dimension to General Ledger, amounts on the Inventory Interim account will be out of balance when reported per dimension.\\Do you want to keep the changed dimension?', Comment = '%1';
        CancelledErr: Label 'Cancelled.';
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        if not Confirm(KeepChangedDimensionQst, false, TransferLine_PT.TableCaption()) then
            Error(CancelledErr);

        exit(true);
    end;
}

