/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079233 "BET FN Warehouse Pstd Rcpt FN"
{
    // FN      TB  16.07.14 Bericht 7308 kopiert und angepasst
    // FN      SF  17.04.15 Artikelnr. 2 anhand von Einrichtung (nicht auf zeilen)
    // BEDAV   HW  12.09.16 Picture angepasst
    // beterna ROP 14.06.18 #1141, Anp. Posted Whse. Receipt Header - OnAfterGetRecord()

    ApplicationArea = Warehouse;
    UsageCategory = Documents;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/WhsePostedReceiptFN.rdlc';
    Caption = 'Warehouse Posted Receipt';

    dataset
    {
        dataitem("Posted Whse. Receipt Header"; "Posted Whse. Receipt Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            column(No_PostedWhseRcpHeader; "No.")
            {
                IncludeCaption = true;
            }
            dataitem(SendHeaderFields; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(CompanyName; CompanyName())
                {
                }
                column(TodayFormatted; Format(Today(), 0, 4))
                {
                }
                column(Assgnd_PostedWhseRcpHeader; "Posted Whse. Receipt Header"."Assigned User ID")
                {
                    IncludeCaption = true;
                }
                column(LocationCode_PostedWhseReceiptHeader; "Posted Whse. Receipt Header"."Location Code")
                {
                    IncludeCaption = true;
                }
                column(DocNoAsBarcode; DocNoAsBarcode_G)
                {
                }
                column(DocNoAsBarcodeNew_G; DocNoBarcodeBase64)
                {
                }
            }
            dataitem("Warehouse Comment Line"; "Warehouse Comment Line")
            {
                DataItemLink = "No." = FIELD("No.");
                DataItemTableView = SORTING("Table Name", Type, "No.", "Line No.") WHERE("Table Name" = CONST("Posted Whse. Receipt"), Type = CONST(" "));
                column(LineNo_WarehouseCommentLine; "Line No.")
                {
                }
                column(Comment_WarehouseCommentLine; Comment)
                {
                }
            }
            dataitem("Posted Whse. Receipt Line"; "Posted Whse. Receipt Line")
            {
                DataItemLink = "No." = FIELD("No.");
                DataItemLinkReference = "Posted Whse. Receipt Header";
                DataItemTableView = SORTING("No.", "Line No.");
                column(LineNo_PostedWhseReceiptLine; "Line No.")
                {
                }
                column(EANAsBarcode; EANBarcodeBase64)
                {
                }
                column(ItemNo_PostedWhseRcpLine; "Item No.")
                {
                    IncludeCaption = true;
                }
                column(Desc_PostedWhseRcptLine; Description)
                {
                    IncludeCaption = true;
                }
                column(SizeRun_PostedWhseReceiptLine; "BET FN Size Run")
                {
                }
                column(Size_PostedWhseReceiptLine; "BET FN Size")
                {
                    IncludeCaption = true;
                }
                column(Colour_PostedWhseReceiptLine; "BET FN Colour")
                {
                }
                column(ColourDescription_PostedWhseReceiptLine; "BET FN Colour Description")
                {
                }
                column(BinCode_PostedWhseRcpLine; "Bin Code")
                {
                }
                column(Qty_PostedWhseRcpLine; Quantity)
                {
                    IncludeCaption = true;
                }
                column(UOM_PostedWhseRcpLine; "Unit of Measure Code")
                {
                }
                column(Picture_Item; TempTenantMedia_GTT.Content)
                {
                }

                trigger OnAfterGetRecord()
                var
                    BETFNFashionSetup: Record "BET FN Fashion Setup";
                    SizesAssigned_LT: Record "BET FN Sizes Assigned";
                    CreateVariantsandmore_LC: Codeunit "BET FN Create Vrnts And More";
                    BETCODFunctions: Codeunit "BET COD Functions";
                    BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                begin


                    if "BET FN EAN Code" <> '' then begin
                        BETFNFashionSetup.Get();
                        if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                            BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                            BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                            Clear(EANBarcodeBase64);
                            EANBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateEAN13("BET FN EAN Code"));
                        end;
                    end else
                        EANBarcodeBase64 := '';

                    if not Item_GT.Get("Item No.") then
                        Clear(Item_GT);

                    if SizesAssigned_LT.Get("BET FN Size Run", "BET FN Size") then
                        if SizesAssigned_LT."Print Size" <> '' then
                            "BET FN Size" := SizesAssigned_LT."Print Size";

                    ReportItemNo_G := GetReportItemNo("Posted Whse. Receipt Line"."Item No."); //BEDAV SF 17.04.15
                end;

                trigger OnPreDataItem()
                begin
                    if PrintMatrix_G then
                        CurrReport.Break();
                end;
            }
            dataitem("Print Matrix Loop"; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(MatrixLine_EntryNo; TempPrintMatrixContainer_GTT."Entry No.")
                {
                }
                column(MatrixLine_No; ReportItemNo_G)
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
                column(MatrixLine_UnitofMeasure; TempPrintMatrixContainer_GTT."Unit of Measure")
                {
                }
                column(MatrixLine_Quantity1; TempPrintMatrixContainer_GTT."Quantity 1")
                {
                }
                column(MatrixLine_Quantity2; TempPrintMatrixContainer_GTT."Quantity 2")
                {
                }
                column(MatrixLine_Quantity3; TempPrintMatrixContainer_GTT."Quantity 3")
                {
                }
                column(MatrixLine_Quantity4; TempPrintMatrixContainer_GTT."Quantity 4")
                {
                }
                column(MatrixLine_Quantity5; TempPrintMatrixContainer_GTT."Quantity 5")
                {
                }
                column(MatrixLine_Quantity6; TempPrintMatrixContainer_GTT."Quantity 6")
                {
                }
                column(MatrixLine_Quantity7; TempPrintMatrixContainer_GTT."Quantity 7")
                {
                }
                column(MatrixLine_Quantity8; TempPrintMatrixContainer_GTT."Quantity 8")
                {
                }
                column(MatrixLine_Quantity9; TempPrintMatrixContainer_GTT."Quantity 9")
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
                column(MatrixLine_Size1; TempPrintMatrixContainer_GTT."Size 1")
                {
                }
                column(MatrixLine_Size2; TempPrintMatrixContainer_GTT."Size 2")
                {
                }
                column(MatrixLine_Size3; TempPrintMatrixContainer_GTT."Size 3")
                {
                }
                column(MatrixLine_Size4; TempPrintMatrixContainer_GTT."Size 4")
                {
                }
                column(MatrixLine_Size5; TempPrintMatrixContainer_GTT."Size 5")
                {
                }
                column(MatrixLine_Size6; TempPrintMatrixContainer_GTT."Size 6")
                {
                }
                column(MatrixLine_Size7; TempPrintMatrixContainer_GTT."Size 7")
                {
                }
                column(MatrixLine_Size8; TempPrintMatrixContainer_GTT."Size 8")
                {
                }
                column(MatrixLine_Size9; TempPrintMatrixContainer_GTT."Size 9")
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
                column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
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
                column(MatrixLine_Picture_Item; TempTenantMedia_GTT.Content)
                {
                }
                dataitem("Print Matrix Entry Loop"; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(Number_PrintMatrixEntryLoop; Number)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            PrintMatrixContainerEntry_GT.FindSet()
                        else
                            PrintMatrixContainerEntry_GT.Next();

                        PostedWhseReceiptLine_GT.Get(PrintMatrixContainerEntry_GT."Document No.", PrintMatrixContainerEntry_GT."Document Line No.");
                    end;

                    trigger OnPreDataItem()
                    begin
                        CurrReport.Break(); // FN TB: Es werden erstmal keine Informationen aus den einzelnen WE-Zeilen benötigt

                        PrintMatrixContainerEntry_GT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                        SetRange(Number, 1, PrintMatrixContainerEntry_GT.Count());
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

                    TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, '');

                    PrintSecondMatrixLine_G := TempPrintMatrixContainer_GTT."Size 13" <> ''; // 12 Größen in einer Zeile
                    PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> ''); // FN ROP 15.06.18
                    PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> ''); // FN ROP 15.06.18

                    if not Item_GT.Get(TempPrintMatrixContainer_GTT."No.") then
                        Clear(Item_GT)
                    else begin
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        RecRef_LTR.GetTable(Item_GT);
                        FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR); //BEDAV HW 12.09.16
                        if TempBlob_GC.HasValue() then begin
                            TempBlob_GC.CreateInStream(InStream_L);
                            TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                            CopyStream(OutStream_L, InStream_L);
                        end;
                    end;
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
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                OutStream_L: OutStream;
                InStream_L: InStream;
            begin
                
                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(DocNoBarcodeBase64);
                    DocNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("Posted Whse. Receipt Header"."No."));
                end;

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    PrintMatrixContainerEntry_GT.Reset();
                    PrintMatrixContainerEntry_GT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT7318("Posted Whse. Receipt Header", TempPrintMatrixContainer_GTT,
                                                  PrintMatrixContainerEntry_GT
                                                  , PrintAllSizes_G
                                                  , CompressSizes_G //FN ROP 14.06.18... (CompressSizes)
                                                  );
                end;
            end;
        }
    }

    requestpage
    {
        Caption = 'Whse. - Posted Receipt';
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PrintMatrix; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        ToolTip = 'Specifies whether to print the matrix.';

                        trigger OnValidate()
                        begin
                            //FN ROP 15.06.18...
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;
                            end;
                            // ...FN ROP 15.06.18
                        end;
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print all sizes';
                        ToolTip = 'Specifies whether to print all sizes.';
                        Enabled = PrintMatrix_G;

                        trigger OnValidate()
                        begin
                            //FN ROP 14.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 14.06.18
                        end;
                    }
                    field(CompressSizes; CompressSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Compress Sizes';
                        ToolTip = 'Specifies whether to compress sizes.';
                        Enabled = PrintMatrix_G;

                        trigger OnValidate()
                        begin
                            //FN ROP 14.06.18...
                            if CompressSizes_G then
                                PrintAllSizes_G := false;
                            // ...FN ROP 14.06.18
                        end;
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
        DocumentCaption = 'Warehouse - Posted Receipt';
        PageCaption = 'Page';
        SizeRunCaption = 'SR';
        EANCaption = 'EAN';
        UOMCaption = 'UOM';
        SizeCaption = 'Size Code';
        QuantityCaption = 'Quantity';
        TotalCaption = 'Total';
        ColourCaption = 'Colour';
        BinCaption = 'Bin';
    }

    trigger OnPreReport()
    begin
        //if PrintItemPicture_G then
        //  Item_GT.SetAutoCalcFields(Picture);
    end;

    var
        Location: Record Location;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        PrintMatrixContainerEntry_GT: Record "BET FN Print Matrix Cntr Ent";
        Item_GT: Record Item;
        PostedWhseReceiptLine_GT: Record "Posted Whse. Receipt Line";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempBlob_GC: Codeunit "Temp Blob";
        BarcodeTempBlob_GC: Codeunit "Temp Blob";
        DocNoAsBarcode_G: Text[25];
        [InDataSet]
        PrintMatrix_G: Boolean;
        PrintAllSizes_G: Boolean;
        [InDataSet]
        CompressSizes_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        DocNoBarcodeBase64: Text;
        EANBarcodeBase64: Text;
        ReportItemNo_G: Code[20];

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode = '' then
            Location.Init()
        else
            if Location.Code <> LocationCode then
                Location.Get(LocationCode);
    end;

    procedure GetReportItemNo(ItemNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
    begin
        //BEDAV SF 28.03.15...
        if not FashionSetup_LT.Get() then
            exit(ItemNo_P);

        if not Item_LT.Get(ItemNo_P) then
            exit(ItemNo_P);

        if FashionSetup_LT."Use Item No. 2 in Reports" then
            exit(Item_LT."No. 2");

        exit(ItemNo_P);
        //...BEDAV SF 28.03.15
    end;
}

