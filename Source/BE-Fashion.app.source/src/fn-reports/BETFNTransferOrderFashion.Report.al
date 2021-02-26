/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079397 "BET FN Transfer Order Fashion"
{
    // FN      TB  25.06.14 Bericht 5703 kopiert und angepasst
    // FN      TB  12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // BEDAV   bg  SF 06.01.14 Barcode,Artikelnr2.,Bemerkungen,Adressfelder ordentlich dargestellt
    // BEDAV   SF  17.04.15 Artikelnr2. schaltbar
    // BEDAV   SF  20.05.16 Barcode + EAN aus ADDIN generieren
    // BEDAV   HW  12.09.16 MediaSet-Picture Umstellung
    // beterna ROP 14.06.18 #1141, Anp. Transfer Header - OnAfterGetRecord()

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/TransferOrderFN.rdlc';

    Caption = 'Transfer Order';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Transfer Header"; "Transfer Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Transfer-from Code", "Transfer-to Code";
            RequestFilterHeading = 'Transfer Order';
            column(No_TransferHdr; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(Number_CopyLoop; Number)
                {
                }
                dataitem(SendHeaderFields; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(CopyCaption; StrSubstNo(TransferOrderLbl, CopyText))
                    {
                    }
                    column(TransferToAddr1; TransferToAddr[1])
                    {
                    }
                    column(TransferFromAddr1; TransferFromAddr[1])
                    {
                    }
                    column(TransferToAddr2; TransferToAddr[2])
                    {
                    }
                    column(TransferFromAddr2; TransferFromAddr[2])
                    {
                    }
                    column(TransferToAddr3; TransferToAddr[3])
                    {
                    }
                    column(TransferFromAddr3; TransferFromAddr[3])
                    {
                    }
                    column(TransferToAddr4; TransferToAddr[4])
                    {
                    }
                    column(TransferFromAddr4; TransferFromAddr[4])
                    {
                    }
                    column(TransferToAddr5; TransferToAddr[5])
                    {
                    }
                    column(TransferToAddr6; TransferToAddr[6])
                    {
                    }
                    column(InTransitCode_TransHdr; "Transfer Header"."In-Transit Code")
                    {
                        IncludeCaption = true;
                    }
                    column(PostingDate_TransHdr; Format("Transfer Header"."Posting Date", 0, 4))
                    {
                    }
                    column(TransferToAddr7; TransferToAddr[7])
                    {
                    }
                    column(TransferToAddr8; TransferToAddr[8])
                    {
                    }
                    column(TransferFromAddr5; TransferFromAddr[5])
                    {
                    }
                    column(TransferFromAddr6; TransferFromAddr[6])
                    {
                    }
                    column(ShptMethodDesc; ShipmentMethod.Description)
                    {
                    }
                    column(TransferToCaption_G; TransferToLbl)
                    {
                    }
                    column(TransferFromCaption_G; TransferFromLbl)
                    {
                    }
                    column(DocNoAsBarcodeNew_G; TempBarcodeTenantMedia_GTT.Content)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        // FN TB 25.06.14: alle folgenden DataItems eins weniger eingerückt, PageLoop -> SendHeaderFields
                    end;
                }
                dataitem(DimensionLoop1; "Integer")
                {
                    DataItemLinkReference = "Transfer Header";
                    DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                    column(DimText; DimText)
                    {
                    }
                    column(Number_DimensionLoop1; Number)
                    {
                    }
                    column(HdrDimensionsCaption; HdrDimensionsCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then begin
                            if not DimSetEntry1.FindSet() then
                                CurrReport.Break();
                        end else
                            if not Continue then
                                CurrReport.Break();

                        Clear(DimText);
                        Continue := false;
                        repeat
                            OldDimText := DimText;
                            if DimText = '' then
                                DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                            else
                                DimText :=
                                  StrSubstNo(
                                    '%1; %2 - %3', DimText,
                                    DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                DimText := OldDimText;
                                Continue := true;
                                exit;
                            end;
                        until DimSetEntry1.Next() = 0;
                    end;

                    trigger OnPreDataItem()
                    begin
                        if not ShowInternalInfo then
                            CurrReport.Break();
                    end;
                }
                dataitem("Inventory Comment Line"; "Inventory Comment Line")
                {
                    DataItemLink = "No." = FIELD("No.");
                    DataItemLinkReference = "Transfer Header";
                    DataItemTableView = SORTING("Document Type", "No.", "Line No.") WHERE("Document Type" = CONST("Transfer Order"));
                    column(CommentCaption_G; CommentLbl)
                    {
                    }
                    column(LineNo_InventoryCommentLine; "Inventory Comment Line"."Line No.")
                    {
                    }
                    column(Comment_InventoryCommentLine; "Inventory Comment Line".Comment)
                    {
                    }
                }
                dataitem("Transfer Line"; "Transfer Line")
                {
                    DataItemLink = "Document No." = FIELD("No.");
                    DataItemLinkReference = "Transfer Header";
                    DataItemTableView = SORTING("Document No.", "Line No.") WHERE("Derived From Line No." = CONST(0));
                    column(LineNo_TransLine; "Line No.")
                    {
                    }
                    column(ItemNo_TransLine; "Item No.")
                    {
                        IncludeCaption = true;
                    }
                    column(Desc_TransLine; Description)
                    {
                        IncludeCaption = true;
                    }
                    column(Qty_TransLine; Quantity_G)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(UOM_TransLine; "Unit of Measure")
                    {
                        IncludeCaption = true;
                    }
                    column(SizeRun_TransferLine; "BET FN Size Run")
                    {
                    }
                    column(Size_TransferLine; "BET FN Size")
                    {
                        IncludeCaption = true;
                    }
                    column(Colour_TransferLine; "BET FN Colour")
                    {
                    }
                    column(ColourDescription_TransferLine; "BET FN Colour Description")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(ItemNo_TransLine2_G; "BET FN Item No 2")
                    {
                        IncludeCaption = true;
                    }
                    column(TotalQuantity_G; TotalQuantity_G)
                    {
                        AutoFormatType = 1;
                    }
                    column(TotalQuantityText_G; TotalLbl)
                    {
                    }
                    column(EANAsBarcodeNew_G; TempEANBarcodeTenantMedia_GTT.Content)
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(DimText2; DimText)
                        {
                        }
                        column(Number_DimensionLoop2; Number)
                        {
                        }
                        column(LineDimensionsCaption; LineDimensionsCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not DimSetEntry2.FindSet() then
                                    CurrReport.Break();
                            end else
                                if not Continue then
                                    CurrReport.Break();

                            Clear(DimText);
                            Continue := false;
                            repeat
                                OldDimText := DimText;
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                else
                                    DimText :=
                                      StrSubstNo(
                                        '%1; %2 - %3', DimText,
                                        DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            until DimSetEntry2.Next() = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break();
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        // CreateVariantsandmore_LC: Codeunit "Create Variants and more";
                        RecRef_LTR: RecordRef;
                        OutStream_L: OutStream;
                        InStream_L: InStream;
                        EANBarcodeOutStream_L: OutStream;
                        EANBarcodeInStream_L: InStream;
                    begin
                        if PrintMatrix_G then
                            CurrReport.Break();

                        DimSetEntry2.SetRange("Dimension Set ID", "Dimension Set ID");

                        //BEDAV SF 20.05.16...
                        Clear(EANBarcodeTempBlob_GC);
                        TempEANBarcodeTenantMedia_GTT.Reset();
                        TempEANBarcodeTenantMedia_GTT.DeleteAll();

                        if "BET FN EAN Code" <> '' then begin
                            Clear(BarcodeScanMgt_LC);
                            BarcodeScanMgt_LC.GenerateEANBarcodeFromString(EANBarcodeTempBlob_GC,
                                                                          "BET FN EAN Code",
                                                                          true,
                                                                          300, //Width
                                                                          70 //Height
                                                                          );
                            if EANBarcodeTempBlob_GC.HasValue() then begin
                                EANBarcodeTempBlob_GC.CreateInStream(EANBarcodeInStream_L);
                                TempEANBarcodeTenantMedia_GTT.Content.CreateOutStream(EANBarcodeOutStream_L);
                                CopyStream(EANBarcodeOutStream_L, EANBarcodeInStream_L);
                            end;
                        end;

                        //...BEDAV SF 20.05.16
                        //STATT:
                        /*
                        IF "EAN-Code" <> '' THEN
                          EANAsBarcode_G := CreateVariantsandmore_LC.CodeEAN("EAN-Code")
                        ELSE
                          EANAsBarcode_G := '';
                        */
                        case PrintQuantityType_G of
                            PrintQuantityType_G::Quantity:
                                Quantity_G := Quantity;
                            PrintQuantityType_G::"Qty. to Ship":
                                Quantity_G := "Qty. to Ship";
                            PrintQuantityType_G::"Qty. to Receive":
                                Quantity_G := "Qty. to Receive";
                            PrintQuantityType_G::"Quantity Shipped":
                                Quantity_G := "Quantity Shipped";
                            PrintQuantityType_G::"Quantity Received":
                                Quantity_G := "Quantity Received";
                        end;

                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();

                        if Item_GT.Get("Item No.") then
                            if PrintItemPicture_G then begin
                                RecRef_LTR.GetTable(Item_GT);
                                if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                    TempBlob_GC.CreateInStream(InStream_L);
                                    TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                    CopyStream(OutStream_L, InStream_L);
                                end;
                            end;

                        if SizesAssigned_LT.Get("BET FN Size Run", "BET FN Size") then
                            if SizesAssigned_LT."Print Size" <> '' then
                                "BET FN Size" := SizesAssigned_LT."Print Size";

                        TotalQuantity_G += "Transfer Line".Quantity;
                        ReportItemNo_G := GetReportItemNo("Transfer Line"."Item No."); //BEDAV SF 17.04.15

                    end;
                }
                dataitem(PrintMatrixLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(MatrixLine_EntryNo; TempPrintMatrixContainer_GTT."Entry No.")
                    {
                    }
                    column(MatrixLine_No; TempPrintMatrixContainer_GTT."No.")
                    {
                    }
                    column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                    {
                    }
                    column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run")
                    {
                    }
                    column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                    {
                    }
                    column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
                    {
                    }
                    column(MatrixLine_Quantity01; TempPrintMatrixContainer_GTT."Quantity 1")
                    {
                    }
                    column(MatrixLine_Quantity02; TempPrintMatrixContainer_GTT."Quantity 2")
                    {
                    }
                    column(MatrixLine_Quantity03; TempPrintMatrixContainer_GTT."Quantity 3")
                    {
                    }
                    column(MatrixLine_Quantity04; TempPrintMatrixContainer_GTT."Quantity 4")
                    {
                    }
                    column(MatrixLine_Quantity05; TempPrintMatrixContainer_GTT."Quantity 5")
                    {
                    }
                    column(MatrixLine_Quantity06; TempPrintMatrixContainer_GTT."Quantity 6")
                    {
                    }
                    column(MatrixLine_Quantity07; TempPrintMatrixContainer_GTT."Quantity 7")
                    {
                    }
                    column(MatrixLine_Quantity08; TempPrintMatrixContainer_GTT."Quantity 8")
                    {
                    }
                    column(MatrixLine_Quantity09; TempPrintMatrixContainer_GTT."Quantity 9")
                    {
                    }
                    column(MatrixLine_Quantity10; TempPrintMatrixContainer_GTT."Quantity 10")
                    {
                    }
                    column(MatrixLine_Quantity11; TempPrintMatrixContainer_GTT."Quantity 11")
                    {
                    }
                    column(MatrixLine_Quantity12; TempPrintMatrixContainer_GTT."Quantity 12")
                    {
                    }
                    column(MatrixLine_Quantity13; TempPrintMatrixContainer_GTT."Quantity 13")
                    {
                    }
                    column(MatrixLine_Quantity14; TempPrintMatrixContainer_GTT."Quantity 14")
                    {
                    }
                    column(MatrixLine_Quantity15; TempPrintMatrixContainer_GTT."Quantity 15")
                    {
                    }
                    column(MatrixLine_Quantity16; TempPrintMatrixContainer_GTT."Quantity 16")
                    {
                    }
                    column(MatrixLine_Quantity17; TempPrintMatrixContainer_GTT."Quantity 17")
                    {
                    }
                    column(MatrixLine_Quantity18; TempPrintMatrixContainer_GTT."Quantity 18")
                    {
                    }
                    column(MatrixLine_Quantity19; TempPrintMatrixContainer_GTT."Quantity 19")
                    {
                    }
                    column(MatrixLine_Quantity20; TempPrintMatrixContainer_GTT."Quantity 20")
                    {
                    }
                    column(MatrixLine_Quantity21; TempPrintMatrixContainer_GTT."Quantity 21")
                    {
                    }
                    column(MatrixLine_Quantity22; TempPrintMatrixContainer_GTT."Quantity 22")
                    {
                    }
                    column(MatrixLine_Quantity23; TempPrintMatrixContainer_GTT."Quantity 23")
                    {
                    }
                    column(MatrixLine_Quantity24; TempPrintMatrixContainer_GTT."Quantity 24")
                    {
                    }
                    column(MatrixLine_Quantity25; TempPrintMatrixContainer_GTT."Quantity 25")
                    {
                    }
                    column(MatrixLine_Quantity26; TempPrintMatrixContainer_GTT."Quantity 26")
                    {
                    }
                    column(MatrixLine_Quantity27; TempPrintMatrixContainer_GTT."Quantity 27")
                    {
                    }
                    column(MatrixLine_Quantity28; TempPrintMatrixContainer_GTT."Quantity 28")
                    {
                    }
                    column(MatrixLine_Quantity29; TempPrintMatrixContainer_GTT."Quantity 29")
                    {
                    }
                    column(MatrixLine_Quantity30; TempPrintMatrixContainer_GTT."Quantity 30")
                    {
                    }
                    column(MatrixLine_Quantity31; TempPrintMatrixContainer_GTT."Quantity 31")
                    {
                    }
                    column(MatrixLine_Quantity32; TempPrintMatrixContainer_GTT."Quantity 32")
                    {
                    }
                    column(MatrixLine_Quantity33; TempPrintMatrixContainer_GTT."Quantity 33")
                    {
                    }
                    column(MatrixLine_Quantity34; TempPrintMatrixContainer_GTT."Quantity 34")
                    {
                    }
                    column(MatrixLine_Quantity35; TempPrintMatrixContainer_GTT."Quantity 35")
                    {
                    }
                    column(MatrixLine_Quantity36; TempPrintMatrixContainer_GTT."Quantity 36")
                    {
                    }
                    column(MatrixLine_Quantity37; TempPrintMatrixContainer_GTT."Quantity 37")
                    {
                    }
                    column(MatrixLine_Quantity38; TempPrintMatrixContainer_GTT."Quantity 38")
                    {
                    }
                    column(MatrixLine_Quantity39; TempPrintMatrixContainer_GTT."Quantity 39")
                    {
                    }
                    column(MatrixLine_Quantity40; TempPrintMatrixContainer_GTT."Quantity 40")
                    {
                    }
                    column(MatrixLine_Size01; TempPrintMatrixContainer_GTT."Size 1")
                    {
                    }
                    column(MatrixLine_Size02; TempPrintMatrixContainer_GTT."Size 2")
                    {
                    }
                    column(MatrixLine_Size03; TempPrintMatrixContainer_GTT."Size 3")
                    {
                    }
                    column(MatrixLine_Size04; TempPrintMatrixContainer_GTT."Size 4")
                    {
                    }
                    column(MatrixLine_Size05; TempPrintMatrixContainer_GTT."Size 5")
                    {
                    }
                    column(MatrixLine_Size06; TempPrintMatrixContainer_GTT."Size 6")
                    {
                    }
                    column(MatrixLine_Size07; TempPrintMatrixContainer_GTT."Size 7")
                    {
                    }
                    column(MatrixLine_Size08; TempPrintMatrixContainer_GTT."Size 8")
                    {
                    }
                    column(MatrixLine_Size09; TempPrintMatrixContainer_GTT."Size 9")
                    {
                    }
                    column(MatrixLine_Size10; TempPrintMatrixContainer_GTT."Size 10")
                    {
                    }
                    column(MatrixLine_Size11; TempPrintMatrixContainer_GTT."Size 11")
                    {
                    }
                    column(MatrixLine_Size12; TempPrintMatrixContainer_GTT."Size 12")
                    {
                    }
                    column(MatrixLine_Size13; TempPrintMatrixContainer_GTT."Size 13")
                    {
                    }
                    column(MatrixLine_Size14; TempPrintMatrixContainer_GTT."Size 14")
                    {
                    }
                    column(MatrixLine_Size15; TempPrintMatrixContainer_GTT."Size 15")
                    {
                    }
                    column(MatrixLine_Size16; TempPrintMatrixContainer_GTT."Size 16")
                    {
                    }
                    column(MatrixLine_Size17; TempPrintMatrixContainer_GTT."Size 17")
                    {
                    }
                    column(MatrixLine_Size18; TempPrintMatrixContainer_GTT."Size 18")
                    {
                    }
                    column(MatrixLine_Size19; TempPrintMatrixContainer_GTT."Size 19")
                    {
                    }
                    column(MatrixLine_Size20; TempPrintMatrixContainer_GTT."Size 20")
                    {
                    }
                    column(MatrixLine_Size21; TempPrintMatrixContainer_GTT."Size 21")
                    {
                    }
                    column(MatrixLine_Size22; TempPrintMatrixContainer_GTT."Size 22")
                    {
                    }
                    column(MatrixLine_Size23; TempPrintMatrixContainer_GTT."Size 23")
                    {
                    }
                    column(MatrixLine_Size24; TempPrintMatrixContainer_GTT."Size 24")
                    {
                    }
                    column(MatrixLine_Size25; TempPrintMatrixContainer_GTT."Size 25")
                    {
                    }
                    column(MatrixLine_Size26; TempPrintMatrixContainer_GTT."Size 26")
                    {
                    }
                    column(MatrixLine_Size27; TempPrintMatrixContainer_GTT."Size 27")
                    {
                    }
                    column(MatrixLine_Size28; TempPrintMatrixContainer_GTT."Size 28")
                    {
                    }
                    column(MatrixLine_Size29; TempPrintMatrixContainer_GTT."Size 29")
                    {
                    }
                    column(MatrixLine_Size30; TempPrintMatrixContainer_GTT."Size 30")
                    {
                    }
                    column(MatrixLine_Size31; TempPrintMatrixContainer_GTT."Size 31")
                    {
                    }
                    column(MatrixLine_Size32; TempPrintMatrixContainer_GTT."Size 32")
                    {
                    }
                    column(MatrixLine_Size33; TempPrintMatrixContainer_GTT."Size 33")
                    {
                    }
                    column(MatrixLine_Size34; TempPrintMatrixContainer_GTT."Size 34")
                    {
                    }
                    column(MatrixLine_Size35; TempPrintMatrixContainer_GTT."Size 35")
                    {
                    }
                    column(MatrixLine_Size36; TempPrintMatrixContainer_GTT."Size 36")
                    {
                    }
                    column(MatrixLine_Size37; TempPrintMatrixContainer_GTT."Size 37")
                    {
                    }
                    column(MatrixLine_Size38; TempPrintMatrixContainer_GTT."Size 38")
                    {
                    }
                    column(MatrixLine_Size39; TempPrintMatrixContainer_GTT."Size 39")
                    {
                    }
                    column(MatrixLine_Size40; TempPrintMatrixContainer_GTT."Size 40")
                    {
                    }
                    column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                    {
                    }
                    column(MatrixLine_Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(PrintSecondMatrixLine; PrintSecondMatrixLine_G)
                    {
                    }
                    column(PrintThirdMatrixLine; PrintThirdMatrixLine_G)
                    {
                    }
                    column(PrintFourthMatrixLine; PrintFourthMatrixLine_G)
                    {
                    }
                    column(MatrixLine_No2_G; TempPrintMatrixContainer_GTT."No. 2")
                    {
                    }
                    column(MatrixTotalQuantity_G; TotalQuantity_G)
                    {
                        AutoFormatType = 1;
                    }
                    column(MatrixTotalQuantityText_G; TotalLbl)
                    {
                    }
                    dataitem(PrintMatrixEntryLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        dataitem(DimensionLoop3; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(DimText3; DimText)
                            {
                            }
                            column(Number_DimensionLoop3; Number)
                            {
                            }
                            column(MatrixLineDimensionsCaption; LineDimensionsCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not DimSetEntry2.FindSet() then
                                        CurrReport.Break();
                                end else
                                    if not Continue then
                                        CurrReport.Break();

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := DimText;
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          StrSubstNo(
                                            '%1; %2 - %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                    if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                        DimText := OldDimText;
                                        Continue := true;
                                        exit;
                                    end;
                                until DimSetEntry2.Next() = 0;
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break();
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            TransferLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            DimSetEntry2.SetRange("Dimension Set ID", TransferLine_GT."Dimension Set ID");
                        end;

                        trigger OnPreDataItem()
                        begin
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");
                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        OutStream_L: OutStream;
                        InStream_L: InStream;
                    begin
                        if Number = 1 then
                            TempPrintMatrixContainer_GTT.FindSet()
                        else
                            TempPrintMatrixContainer_GTT.Next();

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> '');  // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 19.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 19.06.18

                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();

                        if Item_GT.Get(TempPrintMatrixContainer_GTT."No.") then
                            if PrintItemPicture_G then begin
                                RecRef_LTR.GetTable(Item_GT);
                                if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                    TempBlob_GC.CreateInStream(InStream_L);
                                    TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                    CopyStream(OutStream_L, InStream_L);
                                end;
                            end;

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, '');

                        TotalQuantity_G += TempPrintMatrixContainer_GTT.Sum;

                        ReportItemNo_G := GetReportItemNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 17.04.15

                    end;

                    trigger OnPreDataItem()
                    begin
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := CopyLbl;

                    TotalQuantity_G := 0;
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                CreateVariantsandmore_LC: Codeunit "BET FN Create Vrnts And More";
                BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                OutStream_L: OutStream;
                InStream_L: InStream;
            begin
                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");
                FormatAddr.TransferHeaderTransferFrom(TransferFromAddr, "Transfer Header");
                FormatAddr.TransferHeaderTransferTo(TransferToAddr, "Transfer Header");

                if not ShipmentMethod.Get("Shipment Method Code") then
                    ShipmentMethod.Init();

                //BEDAV SF 20.05.16...
                Clear(BarcodeTempBlob_GC);
                Clear(BarcodeScanMgt_LC);
                TempBarcodeTenantMedia_GTT.Reset();
                TempBarcodeTenantMedia_GTT.DeleteAll();
                BarcodeScanMgt_LC.GenerateDocumentBarcodeFromString(BarcodeTempBlob_GC,
                                                                    "No.",
                                                                    false,
                                                                    1200, //Width
                                                                    300 //Height
                                                                    );
                if BarcodeTempBlob_GC.HasValue() then begin
                    BarcodeTempBlob_GC.CreateInStream(InStream_L);
                    TempEANBarcodeTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                    CopyStream(OutStream_L, InStream_L);
                end;
                //...BEDAV SF 20.05.16

                // FN TB 25.06.14 ...
                DocNoAsBarcode_G := CreateVariantsandmore_LC.Code39("No.");

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT5740("Transfer Header"
                                                                             , TempPrintMatrixContainer_GTT
                                                                             , TempPrintMatrixContainerEntry_GTT
                                                                             , PrintAllSizes_G
                                                                             , CompressSizes_G //FN ROP 14.06.18
                                                                             );
                end;
                // ... FN TB 25.06.14
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Number of Copies"; NoOfCopies)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies the number of copies.';
                    }
                    field("Show Internal Information"; ShowInternalInfo)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies whether to show internal information.';
                    }
                    field(PrintMatrix; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        ToolTip = 'Specifies whether to print the matrix.';

                        trigger OnValidate()
                        begin
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;
                            end;
                        end;
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print all sizes';
                        Editable = PrintMatrix_G;
                        ToolTip = 'Specifies whether to print all sizes.';

                        trigger OnValidate()
                        begin
                            //FN ROP 19.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 19.06.18
                        end;
                    }
                    field(CompressSizes; CompressSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Compress Sizes';
                        Enabled = PrintMatrix_G;
                        ToolTip = 'Specifies whether to compress sizes.';

                        trigger OnValidate()
                        begin
                            //FN ROP 14.06.18...
                            if CompressSizes_G then
                                PrintAllSizes_G := false;
                            // ...FN ROP 14.06.18
                        end;
                    }
                    field(PrintQuantityType; PrintQuantityType_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Quantity Type';
                        OptionCaption = 'Quantity,Qty. to Ship,Qty. to Receive,Quantity Shipped,Quantity Received';
                        ToolTip = 'Specifies the Print Quantity Type.';
                    }
                    field(PrintItemPicture; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Specifies whether to print the item picture.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        PostingDateCaption = 'Posting Date';
        ShptMethodDescCaption = 'Shipment Method';
        SizeRun_ShortCaption_lbl = 'SR';
        Quantity_Caption_lbl = 'Quantity';
        Size_Caption_lbl = 'Size';
        Total_Caption_lbl = 'Total';
        Page_Caption_lbl = 'Page';
        EAN_Caption_lbl = 'EAN';
        Colour_Caption_lbl = 'Colour';
    }

    var
        ShipmentMethod: Record "Shipment Method";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        TransferLine_GT: Record "Transfer Line";
        Item_GT: Record Item;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempBarcodeTenantMedia_GTT: Record "Tenant Media" temporary;
        TempEANBarcodeTenantMedia_GTT: Record "Tenant Media" temporary;
        BarcodeTempBlob_GC: Codeunit "Temp Blob";
        EANBarcodeTempBlob_GC: Codeunit "Temp Blob";
        TempBlob_GC: Codeunit "Temp Blob";
        FormatAddr: Codeunit "Format Address";
        TransferFromAddr: array[8] of Text[50];
        TransferToAddr: array[8] of Text[50];
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        DimText: Text[120];
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        DocNoAsBarcode_G: Text[30];
        // EANAsBarcode_G: Text[30];
        Quantity_G: Decimal;
        [InDataSet]
        PrintMatrix_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintAllSizes_G: Boolean;
        [InDataSet]
        CompressSizes_G: Boolean;
        PrintItemPicture_G: Boolean;
        PrintQuantityType_G: Option Quantity,"Qty. to Ship","Qty. to Receive","Quantity Shipped","Quantity Received";
        TotalQuantity_G: Decimal;
        ReportItemNo_G: Code[20];
        CopyLbl: Label 'COPY';
        TransferOrderLbl: Label 'Transfer Order %1', Comment = '%1';
        HdrDimensionsCaptionLbl: Label 'Header Dimensions';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        TransferToLbl: Label 'Transfer to';
        TransferFromLbl: Label 'Transfer from';
        CommentLbl: Label 'Comment';
        TotalLbl: Label 'Total';

    [Scope('OnPrem')]
    procedure GetReportItemNo(ItemNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
    begin
        //BEDAV SF 17.04.15...
        if not FashionSetup_LT.Get() then
            exit(ItemNo_P);

        if not Item_LT.Get(ItemNo_P) then
            exit(ItemNo_P);

        if FashionSetup_LT."Use Item No. 2 in Reports" then
            exit(Item_LT."No. 2");

        exit(ItemNo_P);
        //...BEDAV SF 17.04.15
    end;
}

