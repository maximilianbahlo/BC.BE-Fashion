/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079409 "BET FN Picking Document FN"
{
    // FN TB 23.06.14 Bericht erstellt
    // FN TB 16.07.14 Artikelbild eingebaut
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN TB 11.12.14 neue Fkt. SetPrinted
    // BEDAV   BSF 18.12.2014 - Kommissionierhinweise aus VK-Auftrag drucken
    // BEDAV   SF 20.05.16 Barcode + EAN aus ADDIN generieren
    // 
    // BEDAV   HW 12.09.16 "Warehouse Shipment Header" - OnAfterGetRecord +CustAddr_G , +Picture auskommentiert
    // beterna ROP 14.06.18 #1141, Anp. Warehouse Shipment Header - OnAfterGetRecord()
    // beterna CLI 05.03.19 Code-Isolierung: Variable FormatAddress_LC in Trigger "Warehouse Shipment Header - OnAfterGetRecord" angepasst (COD365 -> COD5079419)

    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PickingDocumentFN.rdlc';

    Caption = 'Picking Document';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Warehouse Shipment Header"; "Warehouse Shipment Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Location Code", "Assigned User ID";
            column(No_WarehouseShipmentHeader; "No.")
            {
            }
            dataitem(SendHeaderFields; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(Number_SendHeaderFields; Number)
                {
                }
                column(ShipToAddr1; ShipToAddr_G[1])
                {
                }
                column(ShipToAddr2; ShipToAddr_G[2])
                {
                }
                column(ShipToAddr3; ShipToAddr_G[3])
                {
                }
                column(ShipToAddr4; ShipToAddr_G[4])
                {
                }
                column(ShipToAddr5; ShipToAddr_G[5])
                {
                }
                column(ShipToAddr6; ShipToAddr_G[6])
                {
                }
                column(ShipToAddr7; ShipToAddr_G[7])
                {
                }
                column(ShipToAddr8; ShipToAddr_G[8])
                {
                }
                column(Today; Format(Today(), 0, 7))
                {
                }
                column(UserID; UserId())
                {
                }
                column(Description_ShipmentMethod; ShipmentMethod_GT.Description)
                {
                }
                column(LocationCode_WarehouseShipmentHeader; "Warehouse Shipment Header"."Location Code")
                {
                }
                column(Name_ShippingAgent; ShippingAgent_GT.Name)
                {
                }
                column(DocNoBarcodeNew; TempBarcodeTenantMedia_GTT.Content)
                {
                }
            }
            dataitem(WarehouseCommentLine; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(LineNo_WarehouseCommentLine; Number)
                {
                }
                column(Comment_WarehouseCommentLine; TempWhseCommentLine_GTT.Code + TempWhseCommentLine_GTT.Comment)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if Number = 1 then
                        TempWhseCommentLine_GTT.FindSet()
                    else
                        TempWhseCommentLine_GTT.Next();
                end;

                trigger OnPreDataItem()
                begin
                    GetWarehouseCommentLines_Header("Warehouse Shipment Header"); // ... BEDAV BSF 18.12.2014 ...
                    SetRange(Number, 1, TempWhseCommentLine_GTT.Count());
                end;
            }
            dataitem("Warehouse Shipment Line"; "Warehouse Shipment Line")
            {
                DataItemLink = "No." = FIELD("No.");
                DataItemTableView = SORTING("No.", "Line No.");
                column(LineNo_WarehouseShipmentLine; "Line No.")
                {
                }
                column(EANCode_WarehouseShipmentLine; EANBarcode_G)
                {
                }
                column(BinCode_WarehouseShipmentLine; "Bin Code")
                {
                }
                column(Description_WarehouseShipmentLine; Description)
                {
                    IncludeCaption = true;
                }
                column(SizeRun_WarehouseShipmentLine; "BET FN Size Run")
                {
                }
                column(Size_WarehouseShipmentLine; "BET FN Size")
                {
                    IncludeCaption = true;
                }
                column(Colour_WarehouseShipmentLine; "BET FN Colour")
                {
                }
                column(ColourDescription_WarehouseShipmentLine; "BET FN Colour Description")
                {
                }
                column(ItemNo_WarehouseShipmentLine; "Item No.")
                {
                    IncludeCaption = true;
                }
                column(QtyOutstanding_WarehouseShipmentLine; "Warehouse Shipment Line"."Qty. Outstanding")
                {
                }
                column(Description_UnitofMeasure; UnitofMeasure_GT.Description)
                {
                }
                column(Picture_Item; TempTenantMedia_GTT.Content)
                {
                }
                column(EANBarcode_WarehouseShipmentLine; TempEANBarcodeTenantMedia_GTT.Content)
                {
                }
                dataitem(WarehouseCommentLine2; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(LineNo_WarehouseCommentLine2; Number)
                    {
                    }
                    column(Comment_WarehouseCommentLine2; TempWhseCommentLine_GTT.Code + TempWhseCommentLine_GTT.Comment)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            TempWhseCommentLine_GTT.FindSet()
                        else
                            TempWhseCommentLine_GTT.Next();
                    end;

                    trigger OnPreDataItem()
                    begin
                        GetWarehouseCommentLines_Line("Warehouse Shipment Line"); // ... BEDAV BSF 18.12.2014 ...
                        SetRange(Number, 1, TempWhseCommentLine_GTT.Count());
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    SizesAssigned_LT: Record "BET FN Sizes Assigned";
                    CreateVariantsandmore_LC: Codeunit "BET FN Create Vrnts And More";
                    FashionDocumentMgt_LT: Codeunit "BET FN Fashion Document Mgt";
                    BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                    RecRef_LTR: RecordRef;
                    OutStream_L: OutStream;
                    InStream_L: InStream;
                begin
                    if not UnitofMeasure_GT.Get("Unit of Measure Code") then
                        Clear(UnitofMeasure_GT);

                    if SizesAssigned_LT.Get("BET FN Size Run", "BET FN Size") then
                        if SizesAssigned_LT."Print Size" <> '' then
                            "BET FN Size" := SizesAssigned_LT."Print Size";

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
                            EANBarcodeTempBlob_GC.CreateInStream(InStream_L);
                            TempEANBarcodeTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                            CopyStream(OutStream_L, InStream_L);
                        end;

                    end;

                    //...BEDAV SF 20.05.16
                    if "BET FN EAN Code" <> '' then
                        EANBarcode_G := CreateVariantsandmore_LC.CodeEAN("BET FN EAN Code")
                    else
                        EANBarcode_G := '';

                    // FN TB 12.08.14 ...
                    Clear(TempBlob_GC);
                    Item_GT.Get("Item No.");
                    if PrintItemPicture_G then begin
                        RecRef_LTR.GetTable(Item_GT);
                        if not FashionDocumentMgt_LT.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then;
                    end;
                    // ... FN TB 12.08.14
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
                column(MatrixLine_Description_UnitofMeasure; UnitofMeasure_GT.Description)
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
                    dataitem(WarehouseCommentLine3; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(LineNo_WarehouseCommentLine3; Number)
                        {
                        }
                        column(SizeFromComment; SizeFromComment_G)
                        {
                        }
                        column(Comment_WarehouseCommentLine3; TempWhseCommentLine_GTT.Code + TempWhseCommentLine_GTT.Comment)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number > 1 then begin
                                TempWhseCommentLine_GTT.Next();
                                SizeFromComment_G := '';
                            end else
                                TempWhseCommentLine_GTT.FindSet();
                        end;

                        trigger OnPreDataItem()
                        var
                            SizeLbl: Label 'Size';
                        begin
                            GetWarehouseCommentLines_Line(WarehouseShipmentLine_GT);  // ... BEDAV BSF 18.12.2014 ...
                            SetRange(Number, 1, TempWhseCommentLine_GTT.Count());
                            SizeFromComment_G := StrSubstNo('%1 %2', SizeLbl, WarehouseShipmentLine_GT."BET FN Size");
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            TempPrintMatrixContainerEntry_GTT.FindSet()
                        else
                            TempPrintMatrixContainerEntry_GTT.Next();
                        WarehouseShipmentLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");
                    end;

                    trigger OnPreDataItem()
                    begin
                        TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");
                        SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    FashionDocumentMgt_LT: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LTR: RecordRef;
                    OutStream_L: OutStream;
                    InStream_L: InStream;
                begin
                    if Number = 1 then
                        TempPrintMatrixContainer_GTT.FindSet()
                    else
                        TempPrintMatrixContainer_GTT.Next();

                    TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, '');

                    PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                    PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 20.06.18
                    PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 20.06.18

                    if not UnitofMeasure_GT.Get(TempPrintMatrixContainer_GTT."Unit of Measure") then
                        Clear(UnitofMeasure_GT);

                    // FN TB 12.08.14 ...
                    Item_GT.Get(TempPrintMatrixContainer_GTT."No.");
                    Clear(TempBlob_GC);
                    TempTenantMedia_GTT.Reset();
                    TempTenantMedia_GTT.DeleteAll();
                    if PrintItemPicture_G then begin
                        RecRef_LTR.GetTable(Item_GT);
                        if FashionDocumentMgt_LT.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                            TempBlob_GC.CreateInStream(InStream_L);
                            TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                            CopyStream(OutStream_L, InStream_L);
                        end;
                    end;
                    // ... FN TB 12.08.14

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
                FormatAddress_LC: Codeunit "BET FN Format Address Funcs";
                BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                // CreateVariantsandmore_LC: Codeunit "Create Variants and more";
                OutStream_L: OutStream;
                InStream_L: InStream;
            begin
                FormatAddress_LC.WhsShipmentAddr_FN(ShipToAddr_G, "Warehouse Shipment Header", CustAddr_G);  //BEDAV HW 12.09.16 +CustAddr_G

                if not ShipmentMethod_GT.Get("Shipment Method Code") then
                    Clear(ShipmentMethod_GT);

                if not ShippingAgent_GT.Get("Shipping Agent Code") then
                    Clear(ShippingAgent_GT);

                //BEDAV SF 20.05.16...
                TempBarcodeTenantMedia_GTT.Reset();
                TempBarcodeTenantMedia_GTT.DeleteAll();
                Clear(BarcodeTempBlob_GC);
                Clear(BarcodeScanMgt_LC);
                BarcodeScanMgt_LC.GenerateDocumentBarcodeFromString(BarcodeTempBlob_GC,
                                                                    "No.",
                                                                    false,
                                                                    1200, //Width
                                                                    300 //Height
                                                                    );
                if BarcodeTempBlob_GC.HasValue() then begin
                    BarcodeTempBlob_GC.CreateInStream(InStream_L);
                    TempBarcodeTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                    CopyStream(OutStream_L, InStream_L);
                end;
                //...BEDAV SF 20.05.16
                //STATT:
                //DocNoBarcode_G := CreateVariantsandmore_LC.Code39("No.");


                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerPickingDoc("Warehouse Shipment Header"
                                                                              , TempPrintMatrixContainer_GTT
                                                                              , TempPrintMatrixContainerEntry_GTT
                                                                              , PrintAllSizes_G
                                                                              , CompressSizes_G //FN ROP 14.06.18...
                                                                              );
                end;
            end;

            trigger OnPostDataItem()
            begin
                if not CurrReport.Preview() then
                    if FindSet() then
                        repeat
                            SetPrinted("Warehouse Shipment Header");
                        until Next() = 0;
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
                    field(PrintMatrix; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        ToolTip = 'Print Matrix';

                        trigger OnValidate()
                        begin
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;//FN ROP 22.06.18
                            end;
                        end;
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print all Sizes';
                        ToolTip = 'Print all Sizes';
                        Enabled = PrintMatrix_G;

                        trigger OnValidate()
                        begin
                            //FN ROP 22.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 22.06.18
                        end;
                    }
                    field(CompressSizes; CompressSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Compress Sizes';
                        ToolTip = 'Compress Sizes';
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
                        ToolTip = 'Print Item Picture';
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
        EAN_Caption_lbl = 'EAN';
        ShipToAddress_Caption_lbl = 'Ship-to Address';
        DocumentCaption_lbl = 'Picking Document';
        Page_Caption_lbl = 'Page';
        Date_Caption_lbl = 'Date';
        Location_Caption_lbl = 'Location';
        ShippingMethod_Caption_lbl = 'Shipping Method';
        ShippingAgent_Caption_lbl = 'Shipping Agent';
        Quantity_Caption_lbl = 'Quantity';
        UnitOfMeasure_Caption_lbl = 'UOM';
        SizeRun_Caption_lbl = 'SR';
        WarehouseShipmentNo_Caption_lbl = 'WS-No.';
        CommissionedFrom_lbl = 'Commissioned from';
        CommissionedDate_lbl = 'Commissioning Date';
        CommissionedTime_lbl = 'Commissioning Time';
        Size_Caption_lbl = 'Size';
        Total_Caption_lbl = 'Total';
        Bin_Caption_lbl = 'Bin';
        Colour_Caption_lbl = 'Colour';
    }

    trigger OnPreReport()
    begin
        //BEDAV HW 12.09.16 IF PrintItemPicture_G THEN
        //BEDAV HW 12.09.16   Item_GT.SETAUTOCALCFIELDS(Picture);
    end;

    var
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempWhseCommentLine_GTT: Record "Warehouse Comment Line" temporary;
        ShipmentMethod_GT: Record "Shipment Method";
        ShippingAgent_GT: Record "Shipping Agent";
        UnitofMeasure_GT: Record "Unit of Measure";
        WarehouseShipmentLine_GT: Record "Warehouse Shipment Line";
        Item_GT: Record Item;
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempBarcodeTenantMedia_GTT: Record "Tenant Media" temporary;
        TempEANBarcodeTenantMedia_GTT: Record "Tenant Media" temporary;
        TempBlob_GC: Codeunit "Temp Blob";
        BarcodeTempBlob_GC: Codeunit "Temp Blob";
        EANBarcodeTempBlob_GC: Codeunit "Temp Blob";
        SizeFromComment_G: Code[10];
        ShipToAddr_G: array[8] of Text[50];
        EANBarcode_G: Text[20];
        [InDataSet]
        PrintMatrix_G: Boolean;
        PrintAllSizes_G: Boolean;
        [InDataSet]
        CompressSizes_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        PickingAdviceLbl: Label 'Picking Advice:';
        CustAddr_G: array[8] of Text[50];

    local procedure SetPrinted(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        WarehouseShipmentHeader_PT.LockTable();
        WarehouseShipmentHeader_PT.Get(WarehouseShipmentHeader_PT."No.");
        if not WarehouseShipmentHeader_PT."BET FN Picking List Printed" then begin
            WarehouseShipmentHeader_PT."BET FN Picking List Printed" := true;
            WarehouseShipmentHeader_PT."BET FN First Print D Pickg Lt" := Today();
        end;
        WarehouseShipmentHeader_PT."BET FN No Printed" += 1;
        WarehouseShipmentHeader_PT.Modify();

    end;

    local procedure GetWarehouseCommentLines_Header(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WhseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseCommentLine_LT: Record "Warehouse Comment Line";
        SalesCommentLine_LT: Record "Sales Comment Line";
        TempSalesCommentLine_LTT: Record "Sales Comment Line" temporary;
        LineNo_L: Integer;
        SalesDocTypeFilter_L: Integer;
    begin
        // BEDAV BSF 18.12.2014 ...
        TempWhseCommentLine_GTT.Reset();
        TempWhseCommentLine_GTT.DeleteAll();
        WarehouseCommentLine_LT.SetCurrentKey("Table Name", Type, "No.", "Line No.");
        WarehouseCommentLine_LT.SetRange("Table Name", WarehouseCommentLine_LT."Table Name"::"Whse. Shipment");
        WarehouseCommentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        WarehouseCommentLine_LT.SetRange(Type, WarehouseCommentLine_LT.Type::" ");
        if WarehouseCommentLine_LT.FindSet() then
            repeat
                TempWhseCommentLine_GTT.Init();
                TempWhseCommentLine_GTT := WarehouseCommentLine_LT;
                TempWhseCommentLine_GTT.Insert();
            until WarehouseCommentLine_LT.Next() = 0;
        LineNo_L := TempWhseCommentLine_GTT."Line No.";
        WhseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        if WhseShipmentLine_LT.FindSet() then
            repeat
                case WhseShipmentLine_LT."Source Type" of
                    37:
                        begin
                            case WhseShipmentLine_LT."Source Document" of
                                WhseShipmentLine_LT."Source Document"::"Sales Order":
                                    SalesDocTypeFilter_L := TempSalesCommentLine_LTT."Document Type"::Order.AsInteger();
                                WhseShipmentLine_LT."Source Document"::"Sales Return Order":
                                    SalesDocTypeFilter_L := TempSalesCommentLine_LTT."Document Type"::"Return Order".AsInteger();
                                else
                                    SalesDocTypeFilter_L := -1;
                            end;
                            TempSalesCommentLine_LTT.Reset();
                            TempSalesCommentLine_LTT.SetRange("Document Type", SalesDocTypeFilter_L);
                            TempSalesCommentLine_LTT.SetRange("No.", WhseShipmentLine_LT."Source No.");
                            if TempSalesCommentLine_LTT.IsEmpty() then begin
                                SalesCommentLine_LT.Reset();
                                SalesCommentLine_LT.SetRange("Document Type", SalesDocTypeFilter_L);
                                SalesCommentLine_LT.SetRange("No.", WhseShipmentLine_LT."Source No.");
                                SalesCommentLine_LT.SetRange("Document Line No.", 0);
                                SalesCommentLine_LT.SetRange("BET FN Picking Document", true);
                                if SalesCommentLine_LT.FindSet() then begin
                                    LineNo_L += 10000;
                                    TempWhseCommentLine_GTT.Init();
                                    TempWhseCommentLine_GTT."Table Name" := TempWhseCommentLine_GTT."Table Name"::"Whse. Shipment";
                                    TempWhseCommentLine_GTT.Type := TempWhseCommentLine_GTT.Type::" ";
                                    TempWhseCommentLine_GTT."No." := WarehouseShipmentHeader_PT."No.";
                                    TempWhseCommentLine_GTT."Line No." := LineNo_L;
                                    TempWhseCommentLine_GTT.Comment := Format(WhseShipmentLine_LT."Source Document") + ' ' +
                                                                        WhseShipmentLine_LT."Source No." + ' ' + PickingAdviceLbl;
                                    TempWhseCommentLine_GTT.Insert();
                                    repeat
                                        LineNo_L += 10000;
                                        TempWhseCommentLine_GTT.Init();
                                        TempWhseCommentLine_GTT."Table Name" := TempWhseCommentLine_GTT."Table Name"::"Whse. Shipment";
                                        TempWhseCommentLine_GTT.Type := TempWhseCommentLine_GTT.Type::" ";
                                        TempWhseCommentLine_GTT."No." := WarehouseShipmentHeader_PT."No.";
                                        TempWhseCommentLine_GTT."Line No." := LineNo_L;
                                        TempWhseCommentLine_GTT.Comment := SalesCommentLine_LT.Comment;
                                        TempWhseCommentLine_GTT.Insert();
                                    until SalesCommentLine_LT.Next() = 0;
                                    TempSalesCommentLine_LTT := SalesCommentLine_LT;
                                    TempSalesCommentLine_LTT.Insert();
                                end;
                            end;
                        end;
                // hier ggf. weitere Herkunftsbelegarten einbauen
                end;
            until WhseShipmentLine_LT.Next() = 0;
        TempWhseCommentLine_GTT.Reset();
        // ... BEDAV BSF 18.12.2014
    end;

    local procedure GetWarehouseCommentLines_Line(WhseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        LineNo_L: Integer;
        SalesDocTypeFilter_L: Integer;
    begin
        // BEDAV BSF 18.12.2014 ...
        TempWhseCommentLine_GTT.Reset();
        TempWhseCommentLine_GTT.DeleteAll();
        case WhseShipmentLine_PT."Source Type" of
            37:
                begin
                    case WhseShipmentLine_PT."Source Document" of
                        WhseShipmentLine_PT."Source Document"::"Sales Order":
                            SalesDocTypeFilter_L := SalesCommentLine_LT."Document Type"::Order.AsInteger();
                        WhseShipmentLine_PT."Source Document"::"Sales Return Order":
                            SalesDocTypeFilter_L := SalesCommentLine_LT."Document Type"::"Return Order".AsInteger();
                        else
                            SalesDocTypeFilter_L := -1;
                    end;
                    SalesCommentLine_LT.Reset();
                    SalesCommentLine_LT.SetRange("Document Type", SalesDocTypeFilter_L);
                    SalesCommentLine_LT.SetRange("No.", WhseShipmentLine_PT."Source No.");
                    SalesCommentLine_LT.SetRange("Document Line No.", WhseShipmentLine_PT."Source Line No.");
                    SalesCommentLine_LT.SetRange("BET FN Picking Document", true);
                    if SalesCommentLine_LT.FindSet() then begin
                        LineNo_L += 10000;
                        TempWhseCommentLine_GTT.Init();
                        TempWhseCommentLine_GTT."Table Name" := TempWhseCommentLine_GTT."Table Name"::"Whse. Shipment";
                        TempWhseCommentLine_GTT.Type := TempWhseCommentLine_GTT.Type::" ";
                        TempWhseCommentLine_GTT."No." := WhseShipmentLine_PT."No.";
                        TempWhseCommentLine_GTT."Line No." := LineNo_L;
                        TempWhseCommentLine_GTT.Comment := Format(WhseShipmentLine_PT."Source Document") + ' ' +
                                                            WhseShipmentLine_PT."Source No." + ' ' + PickingAdviceLbl;
                        TempWhseCommentLine_GTT.Insert();
                        repeat
                            LineNo_L += 10000;
                            TempWhseCommentLine_GTT.Init();
                            TempWhseCommentLine_GTT."Table Name" := TempWhseCommentLine_GTT."Table Name"::"Whse. Shipment";
                            TempWhseCommentLine_GTT.Type := TempWhseCommentLine_GTT.Type::" ";
                            TempWhseCommentLine_GTT."No." := WhseShipmentLine_PT."No.";
                            TempWhseCommentLine_GTT."Line No." := LineNo_L;
                            TempWhseCommentLine_GTT.Comment := SalesCommentLine_LT.Comment;
                            TempWhseCommentLine_GTT.Insert();
                        until SalesCommentLine_LT.Next() = 0;
                    end;
                end;
        // hier ggf. weitere Herkunftsbelegarten einbauen
        end;
        TempWhseCommentLine_GTT.Reset();
        // ... BEDAV BSF 18.12.2014
    end;
}

