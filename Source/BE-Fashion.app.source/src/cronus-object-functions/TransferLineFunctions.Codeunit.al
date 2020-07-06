codeunit 5079406 "Transfer Line Functions"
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

    [Scope('OnPrem')]
    procedure OnAfterGetTransHeader_FN(var TransferLine_PT: Record "Transfer Line"; TransferHeader_PT: Record "Transfer Header")
    var
        InnercompanyPostigMgt_LC: Codeunit "Innercompany Posting Mgt.";
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB5741 "Transfer Line" GetTransHeader().

        with TransferLine_PT do begin
            "Gen. Bus. Posting Group" := TransferHeader_PT."Gen. Bus. Posting Group";   // BEDAV CZ 22.04.15                                                                                       
            InnercompanyPostigMgt_LC.SetIsInnerCompanyPostingOnTransferLine(TransferLine_PT, "Transfer-from Code");
            InnercompanyPostigMgt_LC.SetIsInnerCompanyPostingOnTransferLine(TransferLine_PT, "Transfer-to Code");
        end;
    end;

    procedure OnValidateItemNoOnAfterInitLine_FN(var TransferLine: Record "Transfer Line"; TempTransferLine: Record "Transfer Line" temporary)
    var
        Item_LT: Record Item;
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Item No. - OnValidate().

        if TransferLine."Item No." <> '' then begin
            Item_LT.Get(TransferLine."Item No.");
            TransferLine."Item No. 2" := Item_LT."No. 2";
        end else
            TransferLine."Item No. 2" := '';
    end;

    procedure OnAfterValidateItemNo_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        Item_LT: Record Item;
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
        TransferHeader_LT: Record "Transfer Header";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Item No. - OnValidate().

        with Rec do begin
            Item_LT.Get("Item No.");
            TransferHeader_LT.Get("Document No.");

            Validate("Ident Numbers Type", Item_LT."Ident Numbers Type");

            // beterna USC 29.12.17 #1067...
            if Item_LT."VAT Bus. Posting Gr. (Price)" <> '' then
                "VAT Bus. Posting Gr. (Price)" := Item_LT."VAT Bus. Posting Gr. (Price)"
            else begin
                SalesReceivablesSetup_LT.Get();
                "VAT Bus. Posting Gr. (Price)" := SalesReceivablesSetup_LT."VAT Bus. Posting Gr. (Price)";
            end;
            // ...beterna USC 29.12.17
            "VAT Prod. Posting Group" := Item_LT."VAT Prod. Posting Group";

            if CurrFieldNo = FieldNo(Rec."Item No.") then
                GetSingleFashionAttributes_FN(Rec);

            CreateNewDim_FN(Rec, TransferHeader_LT, Database::Item, "Item No.", Database::Location, "Transfer-to Code");
            DimMgt_LC.UpdateGlobalDimFromDimSetID("New Dimension Set ID", "New Shortcut Dimension 1 Code", "New Shortcut Dimension 2 Code"); // BEDAV AxS 29.10.15 Ticket 534
            CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Item, "Item No.", Database::Location, "In-Transit Code");
            DimMgt_LC.UpdateGlobalDimFromDimSetID("Transit Dimension Set ID", "Transit Shortcut Dim. 1 Code", "Transit Shortcut Dim. 2 Code"); // BEDAV AxS 29.10.15 Ticket 534
            GetEAN_FN(Rec);
            CalcGrossSalesPrices_FN(Rec);

            // Fashion KONSI BEDAV CZ 14.03.16...
            // Konsignationstyp & ggf. abweichende Buchungsgruppen holen...
            ConsignmentMgt_LC.SetConsignmentValuesOnTransferLine(Rec, FieldNo("Item No."));
            // ...Fashion KONSI BEDAV CZ 14.03.16
        end;
    end;

    procedure OnAfterValidateQuantity_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
        Location_LT: Record Location;
        Bin_LT: Record Bin;
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Quantity - OnValidate().

        with Rec do begin
            TransferHeader_LT.Get("Document No.");
            if TransferHeader_LT."Transfer-to Zone Code" <> '' then begin
                Location_LT.Get(TransferHeader_LT."Transfer-to Code");
                Location_LT.TestField("Bin Mandatory", true);
                Location_LT.TestField("Shipment Bin Code");
                Bin_LT.Get(Location_LT.Code, Location_LT."Shipment Bin Code");
                if Bin_LT."Zone Code" = TransferHeader_LT."Transfer-to Zone Code" then
                    Validate("Transfer-To Bin Code", Location_LT."Shipment Bin Code");
            end;

            Validate("Qty. to Ship", Quantity - "Quantity Shipped");
        end;
    end;

    procedure OnAfterValidateVariantCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Variant Code - OnValidate().

        ItemVariant_LT.Get(Rec."Item No.", Rec."Variant Code");

        Rec.Colour := ItemVariant_LT.Colour;
        Rec."Size Run" := ItemVariant_LT."Size Run";
        Rec.Size := ItemVariant_LT.Size;

        if Rec."Variant Code" <> xRec."Variant Code" then
            Rec."EAN-Code" := '';

        GetEAN_FN(Rec);

        CalcGrossSalesPrices_FN(Rec);
    end;

    procedure OnAfterValidateInTransitCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - In-Transit Code - OnValidate().

        with Rec do begin
            TransferHeader_LT.Get("Document No.");

            CreateDim(Database::Item, "Item No.");
            CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, "Transfer-to Code", Database::Item, "Item No.");
            CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, "In-Transit Code", Database::Item, "Item No.");
            CalcGrossSalesPrices_FN(Rec);
        end;
    end;

    procedure OnAfterValidateTransferFromCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-from Code - OnValidate().

        with Rec do begin
            TransferHeader_LT.Get("Document No.");

            CreateDim(Database::Item, "Item No.");
            CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, "Transfer-to Code", Database::Item, "Item No.");
            CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, "In-Transit Code", Database::Item, "Item No.");
        end;
    end;

    procedure OnAfterValidateTransferToCode_FN(var Rec: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-to Code - OnValidate().

        with Rec do begin
            TransferHeader_LT.Get("Document No.");

            CreateDim(Database::Item, "Item No.");
            CreateNewDim_FN(Rec, TransferHeader_LT, Database::Location, "Transfer-to Code", Database::Item, "Item No.");
            CreateTransitDim_FN(Rec, TransferHeader_LT, Database::Location, "In-Transit Code", Database::Item, "Item No.");
            CalcGrossSalesPrices_FN(Rec);
        end;
    end;

    procedure OnAfterValidateTransferFromBinCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna KWE 02.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-from Bin Code - OnValidate().

        with Rec do begin
            Bin_LT.Get("Transfer-from Code", "Transfer-from Bin Code");

            if "Transfer-from Bin Code" <> xRec."Transfer-from Bin Code" then
                if "Transfer-from Bin Code" <> '' then
                    "Transfer-from Zone Code" := Bin_LT."Zone Code"
                else
                    "Transfer-from Zone Code" := '';
        end;
    end;

    procedure OnAfterValidateTransferToBinCode_FN(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB5741 "Transfer Line" - Transfer-to Bin Code - OnValidate().

        with Rec do begin
            Bin_LT.Get("Transfer-to Code", "Transfer-to Bin Code");

            if "Transfer-To Bin Code" <> xRec."Transfer-To Bin Code" then
                if "Transfer-To Bin Code" <> '' then
                    "Transfer-to Zone Code" := Bin_LT."Zone Code"
                else
                    "Transfer-to Zone Code" := '';
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyFromTransLineToTransShipLine(var TransferShipmentLine_PT: Record "Transfer Shipment Line"; TransferLine_PT: Record "Transfer Line")
    begin
        // beterna USC 01.02.2018 aus T5745 ausgelagert
        with TransferShipmentLine_PT do begin
            // BEDAV FL DIM 29.09.14...
            "New Shortcut Dimension 1 Code" := TransferLine_PT."New Shortcut Dimension 1 Code";
            "New Shortcut Dimension 2 Code" := TransferLine_PT."New Shortcut Dimension 2 Code";
            "Transit Shortcut Dim. 1 Code" := TransferLine_PT."Transit Shortcut Dim. 1 Code";
            "Transit Shortcut Dim. 2 Code" := TransferLine_PT."Transit Shortcut Dim. 2 Code";
            "New Dimension Set ID" := TransferLine_PT."New Dimension Set ID";
            "Transit Dimension Set ID" := TransferLine_PT."Transit Dimension Set ID";
            // ...BEDAV FL DIM 29.09.14
            "Ident Numbers Type" := TransferLine_PT."Ident Numbers Type";
            "Size Run" := TransferLine_PT."Size Run";
            Size := TransferLine_PT.Size;
            Colour := TransferLine_PT.Colour;
            "EAN-Code" := TransferLine_PT."EAN-Code";
            "VAT Bus. Posting Gr. (Price)" := TransferLine_PT."VAT Bus. Posting Gr. (Price)";
            "VAT Prod. Posting Group" := TransferLine_PT."VAT Prod. Posting Group";
            "Gen. Bus. Posting Group" := TransferLine_PT."Gen. Bus. Posting Group";  // BEDAV CZ 22.04.15
                                                                                     // BEDAV TK 30.06.2015 Ticket 459 Sourcefelder durchbuchen...
            "Source Type" := TransferLine_PT."Source Type";
            "Source Subtype" := TransferLine_PT."Source Subtype";
            "Source No." := TransferLine_PT."Source No.";
            "Source Line No." := TransferLine_PT."Source Line No.";
            "Source Subline No." := TransferLine_PT."Source Subline No.";
            // ...BEDAV TK 30.06.2015 Ticket 459
            "Retail Consigment Type" := TransferLine_PT."Retail Consigment Type";   // BEDAV CZ 12.02.16
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyFromTransLineToTransReceiptLine(var TransferReceiptLine_PT: Record "Transfer Receipt Line"; TransferLine_PT: Record "Transfer Line")
    begin
        // beterna USC 01.02.2018 aus T5745 ausgelagert
        with TransferReceiptLine_PT do begin
            // DIM BEDAV FL 29.09.14...
            "New Shortcut Dimension 1 Code" := TransferLine_PT."New Shortcut Dimension 1 Code";
            "New Shortcut Dimension 2 Code" := TransferLine_PT."New Shortcut Dimension 2 Code";
            "Transit Shortcut Dim. 1 Code" := TransferLine_PT."Transit Shortcut Dim. 1 Code";
            "Transit Shortcut Dim. 2 Code" := TransferLine_PT."Transit Shortcut Dim. 2 Code";
            "New Dimension Set ID" := TransferLine_PT."New Dimension Set ID";
            "Transit Dimension Set ID" := TransferLine_PT."Transit Dimension Set ID";
            // ...DIM BEDAV FL 29.09.14
            "Ident Numbers Type" := TransferLine_PT."Ident Numbers Type";
            "Size Run" := TransferLine_PT."Size Run";
            Size := TransferLine_PT.Size;
            Colour := TransferLine_PT.Colour;
            "EAN-Code" := TransferLine_PT."EAN-Code";
            "VAT Bus. Posting Gr. (Price)" := TransferLine_PT."VAT Bus. Posting Gr. (Price)";
            "VAT Prod. Posting Group" := TransferLine_PT."VAT Prod. Posting Group";
            "Item No. 2" := TransferLine_PT."Item No. 2";  // BEDAV USC 28.01.15
            "Transfer-from Zone Code" := TransferLine_PT."Transfer-from Zone Code";  // BEDAV USC 28.01.15
            "Transfer-to Zone Code" := TransferLine_PT."Transfer-to Zone Code";  // BEDAV USC 28.01.15
            "Gen. Bus. Posting Group" := TransferLine_PT."Gen. Bus. Posting Group";  // BEDAV CZ 22.04.15
                                                                                     // BEDAV TK 30.06.2015 Ticket 459 Sourcefelder durchbuchen
            "Source Type" := TransferLine_PT."Source Type";
            "Source Subtype" := TransferLine_PT."Source Subtype";
            "Source No." := TransferLine_PT."Source No.";
            "Source Line No." := TransferLine_PT."Source Line No.";
            "Source Subline No." := TransferLine_PT."Source Subline No.";
            // ENDE 459
            "Retail Consigment Type" := TransferLine_PT."Retail Consigment Type";  // BEDAV CZ 12.02.16
        end;
    end;

    [Scope('OnPrem')]
    procedure GetVariant_FN(var TransferLine_PT: Record "Transfer Line")
    var
        Variant_LT: Record "Item Variant";
        UnknownVariantErr: Label 'Unknown variant.';
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        Variant_LT.Reset();
        if (TransferLine_PT."Ident Numbers Type" <> TransferLine_PT."Ident Numbers Type"::Default) then
            if (TransferLine_PT.Colour = '') or (TransferLine_PT."Size Run" = '') or (TransferLine_PT.Size = '') then begin
                if TransferLine_PT."Variant Code" <> '' then
                    TransferLine_PT."Variant Code" := '';
            end else
                if TransferLine_PT."Variant Code" <> '' then begin
                    Variant_LT.Get(TransferLine_PT."Item No.", TransferLine_PT."Variant Code");
                    TransferLine_PT.TestField(Colour, Variant_LT.Colour);
                    TransferLine_PT.TestField("Size Run", Variant_LT."Size Run");
                    TransferLine_PT.TestField(Size, Variant_LT.Size);
                end else begin
                    Variant_LT.SetRange("Item No.", TransferLine_PT."Item No.");
                    Variant_LT.SetRange(Colour, TransferLine_PT.Colour);
                    Variant_LT.SetRange("Size Run", TransferLine_PT."Size Run");
                    Variant_LT.SetRange(Size, TransferLine_PT.Size);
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

    [Scope('OnPrem')]
    procedure GetEAN_FN(var TransferLine_PT: Record "Transfer Line"): Boolean
    var
        EAN_LT: Record EAN;
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        with TransferLine_PT do begin
            if ("Ident Numbers Type" <> "Ident Numbers Type"::Default) and ("Variant Code" = '') then
                exit;

            // BEDAV SF 22.02.16...
            if EAN_LT.GetEAN_FN(TransferLine_PT."Item No.", TransferLine_PT."Variant Code", EAN_LT) then
                "EAN-Code" := EAN_LT.Code
            // ...BEDAV SF 22.02.16
            // STATT:
            /*
            EAN_LT.RESET;
            EAN_LT.SETCURRENTKEY("Item No.","Variant Code");
            EAN_LT.SETRANGE("Item No.","Item No.");
            EAN_LT.SETRANGE("Variant Code","Variant Code");
            IF EAN_LT.FIND('-') AND (EAN_LT.Next() = 0) THEN
              "EAN-Code" := EAN_LT.Code
            */
        end;

    end;

    [Scope('OnPrem')]
    procedure GetSingleFashionAttributes_FN(var TransferLine_PT: Record "Transfer Line")
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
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
                TransferLine_PT.Validate(Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", TransferLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then
                TransferLine_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");
        end;
    end;

    [Scope('OnPrem')]
    procedure ReservationIsDisabled_FN(): Boolean
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        exit(FashionSetup_LT.CheckIfReservationIsDisabled());
    end;

    [Scope('OnPrem')]
    procedure CreateNewDim_FN(var TransferLine_PT: Record "Transfer Line"; TransHeader_PT: Record "Transfer Header"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimMgt_LC: Codeunit DimensionManagement;
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        SourceCodeSetup.Get();
        TableID[1] := Type1;
        No[1] := No1;
        TransferLine_PT."New Shortcut Dimension 1 Code" := '';
        TransferLine_PT."New Shortcut Dimension 2 Code" := '';

        // Für DIM vom Lagerort
        TableID[2] := Type2;
        No[2] := No2;

        TransferLine_PT."New Dimension Set ID" :=
          DimMgt_LC.GetDefaultDimID(
            TableID, No, SourceCodeSetup.Transfer,
            TransferLine_PT."New Shortcut Dimension 1 Code", TransferLine_PT."New Shortcut Dimension 2 Code", TransHeader_PT."Dimension Set ID", Database::Item);
    end;

    [Scope('OnPrem')]
    procedure CreateTransitDim_FN(var TransferLine_PT: Record "Transfer Line"; TransHeader_PT: Record "Transfer Header"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimMgt_LC: Codeunit DimensionManagement;
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        SourceCodeSetup.Get();
        TableID[1] := Type1;
        No[1] := No1;
        TransferLine_PT."Transit Shortcut Dim. 1 Code" := '';
        TransferLine_PT."Transit Shortcut Dim. 2 Code" := '';

        // Für DIM vom Lagerort
        TableID[2] := Type2;
        No[2] := No2;

        TransferLine_PT."Transit Dimension Set ID" :=
          DimMgt_LC.GetDefaultDimID(
            TableID, No, SourceCodeSetup.Transfer,
            TransferLine_PT."Transit Shortcut Dim. 1 Code", TransferLine_PT."Transit Shortcut Dim. 2 Code", TransHeader_PT."Dimension Set ID", Database::Item);
    end;

    [Scope('OnPrem')]
    procedure ShowNewDimensions_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        TransferLine_PT."New Dimension Set ID" :=
          DimMgt_LC.EditDimensionSet(TransferLine_PT."New Dimension Set ID", StrSubstNo('%1 %2 %3', TransferLine_PT.TableCaption(), TransferLine_PT."Document No.", TransferLine_PT."Line No."));
        VerifyItemLineDim_FN(TransferLine_PT, xTransferLine_PT);
        DimMgt_LC.UpdateGlobalDimFromDimSetID(TransferLine_PT."New Dimension Set ID", TransferLine_PT."New Shortcut Dimension 1 Code", TransferLine_PT."New Shortcut Dimension 2 Code");
    end;

    [Scope('OnPrem')]
    procedure ShowTransitDimensions_FN(var TransferLine_PT: Record "Transfer Line"; xTransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        TransferLine_PT."Transit Dimension Set ID" :=
          DimMgt_LC.EditDimensionSet(TransferLine_PT."Transit Dimension Set ID", StrSubstNo('%1 %2 %3', TransferLine_PT.TableCaption(), TransferLine_PT."Document No.", TransferLine_PT."Line No."));
        VerifyItemLineDim_FN(TransferLine_PT, xTransferLine_PT);
        DimMgt_LC.UpdateGlobalDimFromDimSetID(TransferLine_PT."Transit Dimension Set ID", TransferLine_PT."Transit Shortcut Dim. 1 Code", TransferLine_PT."Transit Shortcut Dim. 2 Code");
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPrices_FN(var TransferLine_PT: Record "Transfer Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        with TransferLine_PT do begin
            Validate("New Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", "Item No.", "Variant Code", "Transfer-to Code", "Shipment Date"));

            if "In-Transit Code" <> '' then
                Validate("Tran. Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", "Item No.", "Variant Code", "In-Transit Code", "Shipment Date"));
        end;
    end;

    [Scope('OnPrem')]
    procedure ShowReclasDimensions_FN(var TransferLine_PT: Record "Transfer Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna CLI 02.08.19 aus TAB5741 Transfer Line
        DimMgt_LC.EditReclasDimensionSet(
          TransferLine_PT."Dimension Set ID", TransferLine_PT."New Dimension Set ID", StrSubstNo('%1 %2 %3', Database::"Transfer Header", TransferLine_PT."Document No.", TransferLine_PT."Line No."),
          TransferLine_PT."Shortcut Dimension 1 Code", TransferLine_PT."Shortcut Dimension 2 Code", TransferLine_PT."New Shortcut Dimension 1 Code", TransferLine_PT."New Shortcut Dimension 2 Code");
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
        //EXIT(("Dimension Set ID" <> xRec."Dimension Set ID") AND
        exit(((TransferLine_PT."Dimension Set ID" <> xTransferLine_PT."Dimension Set ID") or
              (TransferLine_PT."New Dimension Set ID" <> xTransferLine_PT."New Dimension Set ID") or
              (TransferLine_PT."Transit Dimension Set ID" <> xTransferLine_PT."Transit Dimension Set ID")) and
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

