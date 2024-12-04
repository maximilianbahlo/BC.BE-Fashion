/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079407 "BET FN Purchase Return Shpt FN"
{
    // FN TB 16.07.14 Bericht 6636 kopiert und angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN SF 17.04.15 Artikelnr2. schaltbar
    // BEDAV HW 12.09.16 Picture als MediaSet
    // FN CLI 13.12.17 - Druck Lieferantenartikelnr. wenn Kennzeichen "Kred.-Farben verwenden" gesetzt ist
    //                 - wenn Kennzeichen "Kred.-Farben verwenden" gesetzt ist wird keine Farbbeschreibung gedruckt
    //                 - Druck Reklamationsgrundbeschreibung
    // FN ROP 15.06.18 #1141, Anp. Return Shipment Header - OnAfterGetRecord()

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PurchaseReturnShipmentFN.rdlc';
    Caption = 'Purchase - Return Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Return Shipment Header"; "Return Shipment Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Posted Return Shipment';
            column(No_ReturnShipmentHeader; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(Number_CopyLoop; Number)
                {
                }
                dataitem(SendHeaderFields; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(PurchReturnShpCaption; StrSubstNo(PurchaseReturnShipmentLbl, CopyText))
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
#pragma warning disable AL0432
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
#pragma warning restore AL0432
                    {
                    }
                    column(CompanyInfoEMail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoVATRegNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfoGiroNo; CompanyInfo."Giro No.")
                    {
                    }
                    column(CompanyInfoBankName; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfoBankAccountNo; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(DocDate_ReturnShpHeader; Format("Return Shipment Header"."Document Date", 0, 4))
                    {
                    }
                    column(PurchaserText; PurchaserText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourReference_ReturnShpHdr; "Return Shipment Header"."Your Reference")
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(BuyfromVendNo_ReturnShpHdr; "Return Shipment Header"."Buy-from Vendor No.")
                    {
                    }
                    column(BuyfromVendNo_ReturnShpHdrCaption; "Return Shipment Header".FieldCaption("Buy-from Vendor No."))
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(PageCaption; PageLbl)
                    {
                    }
                    column(CompanyInfoPhoneNoCaption; CompanyInfoPhoneNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoVATRegNoCaption; CompanyInfoVATRegNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoGiroNoCaption; CompanyInfoGiroNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankNameCaption; CompanyInfoBankNameCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankAccountNoCaption; CompanyInfoBankAccountNoCaptionLbl)
                    {
                    }
                    column(ReturnShipmentHeaderNoCaption; ReturnShipmentHeaderNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoHomePageCaption; CompanyInfoHomePageCaptionLbl)
                    {
                    }
                    column(CompanyEmailCaption; CompanyEmailCaptionLbl)
                    {
                    }
                    column(DocumentDataCaption; DocumentDataCaptionLbl)
                    {
                    }
                    column(Picture_CompanyInfo; CompanyInfo.Picture)
                    {
                    }
                }
                dataitem(DimensionLoop1; "Integer")
                {
                    DataItemLinkReference = "Return Shipment Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimText; DimText)
                    {
                    }
                    column(Number_Integer; Number)
                    {
                    }
                    column(HeaderDimensionsCaption; HeaderDimensionsCaptionLbl)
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
                            OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                            if DimText = '' then
                                DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                            else
                                DimText :=
                                  CopyStr(StrSubstNo(
                                    '%1; %2 - %3', DimText,
                                    DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code"), 1, MaxStrLen(DimText));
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
                dataitem("Purch. Comment Line"; "Purch. Comment Line")
                {
                    DataItemLink = "No." = field("No.");
                    DataItemLinkReference = "Return Shipment Header";
                    DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.") where("Document Type" = const("Posted Return Shipment"), "Document Line No." = const(0));
                    column(LineNo_PurchCommentLine; "Line No.")
                    {
                    }
                    column(Comment_PurchCommentLine; Comment)
                    {
                    }
                }
                dataitem("Return Shipment Line"; "Return Shipment Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = "Return Shipment Header";
                    DataItemTableView = sorting("Document No.", "Line No.");
                    column(TypeInt; TypeInt)
                    {
                    }
                    column(Description_ReturnShpLine; Description)
                    {
                    }
                    column(UOM_ReturnShpLine; "Unit of Measure")
                    {
                    }
                    column(Qty_ReturnShipmentLine; Quantity)
                    {
                    }
                    column(No_ReturnShipmentLine; ReportItemNo_G)
                    {
                    }
                    column(LineNo_ReturnShipmentLine; "Line No.")
                    {
                    }
                    column(UOM_ReturnShpLineCaption; FieldCaption("Unit of Measure"))
                    {
                    }
                    column(Qty_ReturnShipmentLineCaption; FieldCaption(Quantity))
                    {
                    }
                    column(Description_ReturnShpLineCaption; FieldCaption(Description))
                    {
                    }
                    column(No_ReturnShipmentLineCaption; FieldCaption("No."))
                    {
                    }
                    column(SizeRun_ReturnShipmentLineCaption; SrLbl)
                    {
                    }
                    column(SizeRun_ReturnShipmentLine; "BET FN Size Run")
                    {
                    }
                    column(Size_ReturnShipmentLineCaption; FieldCaption("BET FN Size"))
                    {
                    }
                    column(Size_ReturnShipmentLine; "BET FN Size")
                    {
                    }
                    column(Colour_ReturnShipmentLineCaption; ColourLbl)
                    {
                    }
                    column(Colour_ReturnShipmentLine; "BET FN Colour")
                    {
                    }
                    column(ColourDescription_ReturnShipmentLine; "BET FN Colour Description")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(ReturnReasonDescription_ReturnShipmentLineCaption; ReturnReasonLbl)
                    {
                    }
                    column(ReturnReasonDescription_ReturnShipmentLine; ReturnReasonDescription_G)
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimText_DimensionLoop2; DimText)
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
                                OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                else
                                    DimText :=
                                      CopyStr(StrSubstNo(
                                        '%1; %2 - %3', DimText,
                                        DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code"), 1, MaxStrLen(DimText));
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
                    dataitem("Purch. Comment Line 2"; "Purch. Comment Line")
                    {
                        DataItemLink = "No." = field("No."), "Document Line No." = field("Line No.");
                        DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.") where("Document Type" = const("Posted Return Shipment"));
                        column(LineNo_PurchCommentLine2; "Line No.")
                        {
                        }
                        column(Comment_PurchCommentLine2; Comment)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                        ReturnReason_LT: Record "Return Reason";
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if (not ShowCorrectionLines) and Correction then
                            CurrReport.Skip();

                        DimSetEntry2.SetRange("Dimension Set ID", "Dimension Set ID");
                        TypeInt := Type.AsInteger();

                        // FN TB 12.08.14 ...
                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if Type = Type::Item then begin
                            if Item_GT.Get("No.") then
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
                        end;
                        // ... FN TB 12.08.14

                        // FN TB 16.07.14 ...
                        if (Type = Type::"G/L Account") and not ShowInternalInfo then
                            "No." := '';
                        // ... FN TB 16.07.14

                        ReportItemNo_G := GetReportItemNo("Return Shipment Line"."No.");//BEDAV SF 17.04.15

                        //FN CLI 12.12.17 ...
                        if "Return Shipment Line".Type = "Return Shipment Line".Type::Item then begin
                            Item_GT.Get("Return Shipment Line"."No.");

                            if Vendor_GT."BET FN Use Vendor Colours" then
                                if VendorColoursAssigned_LT.Get("Return Shipment Line"."No.", "Return Shipment Line"."BET FN Colour", "Return Shipment Header"."Buy-from Vendor No.", "Return Shipment Line"."BET FN Vendor Colour Code") then begin
                                    "Return Shipment Line"."BET FN Colour" := VendorColoursAssigned_LT."Vendor Colour Code";
                                    "Return Shipment Line"."BET FN Colour Description" := '';
                                end;

                            if Vendor_GT."BET FN Use Vendor Colours" then
                                ReportItemNo_G := CopyStr(Item_GT."Vendor Item No.", 1, MaxStrLen(ReportItemNo_G))
                            else
                                ReportItemNo_G := GetReportItemNo("Return Shipment Line"."No.");

                            if ReturnReason_LT.Get("Return Shipment Line"."Return Reason Code") then
                                ReturnReasonDescription_G := ReturnReason_LT.Description
                            else
                                ReturnReasonDescription_G := '';

                        end;
                        // ... FN CLI 12.12.17

                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 16.07.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 16.07.14

                        MoreLines := Find('+');
                        while MoreLines and (Description = '') and ("No." = '') and (Quantity = 0) do
                            MoreLines := Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();
                        SetRange("Line No.", 0, "Line No.");
                    end;
                }
                dataitem("Print Matrix Loop"; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(MatrixLine_EntryNo; TempPrintMatrixContainer_GTT."Entry No.")
                    {
                    }
                    column(MatrixLine_Type; Format(TempPrintMatrixContainer_GTT.Type, 0, 2))
                    {
                    }
                    column(MatrixLine_No_Caption; TempPrintMatrixContainer_GTT.FieldCaption("No."))
                    {
                    }
                    column(MatrixLine_No; ReportItemNo_G)
                    {
                    }
                    column(MatrixLine_Colour_Caption; TempPrintMatrixContainer_GTT.FieldCaption(Colour))
                    {
                    }
                    column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                    {
                    }
                    column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
                    {
                    }
                    column(MatrixLine_SizeRun_Caption; SrLbl)
                    {
                    }
                    column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run")
                    {
                    }
                    column(MatrixLine_Description_Caption; TempPrintMatrixContainer_GTT.FieldCaption(Description))
                    {
                    }
                    column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure_Caption; UoMLbl)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure; TempPrintMatrixContainer_GTT."Unit of Measure")
                    {
                    }
                    column(MatrixLine_Quantity_Caption; SizeLbl)
                    {
                    }
                    column(MatrixLine_Size_Caption; QuantityLbl)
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
                    column(MatrixLine_Sum_Caption; TotalLbl)
                    {
                    }
                    column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                    {
                    }
                    column(MatrixLine_Item_Picture; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(PrintNonItemLineCaptions; PrintNonItemLineCaptions_G)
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
                    column(MatrixLine_ReturnReasonDescriptionCaption; ReturnReasonLbl)
                    {
                    }
                    column(MatrixLine_ReturnReasonDescription; ReturnReasonDescription_G)
                    {
                    }
                    dataitem("Print Matrix Entry Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(MatrixLine_Size_ReturnShipmentLine; ReturnShipmentLine_GT."BET FN Size")
                        {
                        }
                        dataitem(DimensionLoop3; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                            column(DimText_DimensionLoop3; DimText)
                            {
                            }
                            column(MatrixLineDimensionsCaption; LineDimensionsCaptionLbl)
                            {
                            }
                            column(Number_DimensionLoop3; Number)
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
                                    OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          CopyStr(StrSubstNo(
                                            '%1, %2 %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code"), 1, MaxStrLen(DimText));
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

                                DimSetEntry2.SetRange("Dimension Set ID", ReturnShipmentLine_GT."Dimension Set ID");
                            end;
                        }
                        dataitem("Purch. Comment Line 3"; "Purch. Comment Line")
                        {
                            DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.");
                            column(LineNo_PurchCommentLine3; "Line No.")
                            {
                            }
                            column(Comment_PurchCommentLine3; Comment)
                            {
                            }
                            column(SizeFromComment; SizeFromComment_G)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // FN TB 16.07.14 ...
                                if FirstComment_G then begin
                                    SizeFromComment_G := StrSubstNo('%1 %2', SizeLbl, ReturnShipmentLine_GT."BET FN Size");
                                    FirstComment_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                                // ... FN TB 16.07.14
                            end;

                            trigger OnPreDataItem()
                            begin
                                // FN TB 16.07.14 ...
                                SetRange("Document Type", "Document Type"::"Posted Return Shipment");
                                SetRange("No.", ReturnShipmentLine_GT."Document No.");
                                SetRange("Document Line No.", ReturnShipmentLine_GT."Line No.");

                                FirstComment_G := true;
                                // ... FN TB 16.07.14
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            ReturnShipmentLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");
                        end;

                        trigger OnPreDataItem()
                        begin
                            TempPrintMatrixContainerEntry_GTT.Reset();

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                        ReturnReason_LT: Record "Return Reason";
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        LastLineWasItemLine_L: Boolean;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        // FN TB 16.07.14 ...
                        if Number = 1 then begin
                            TempPrintMatrixContainer_GTT.FindSet();
                            PrintNonItemLineCaptions_G := not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end else begin // Nichtartikelzeilen-Überschriften drucken, wenn nach einer Artikelzeile eine Nichtartikelzeile kommt
                            LastLineWasItemLine_L := TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "];
                            TempPrintMatrixContainer_GTT.Next();
                            PrintNonItemLineCaptions_G := LastLineWasItemLine_L and not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end;

                        // FN TB 12.08.14 ...
                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::Item then
                            if Item_GT.Get(TempPrintMatrixContainer_GTT."No.") then
                                if PrintItemPicture_G then begin
                                    RecRef_LTR.GetTable(Item_GT);
                                    if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                        TempBlob_GC.CreateInStream(InStream_L);
                                        TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                        CopyStream(OutStream_L, InStream_L);
                                    end;
                                end;
                        // ... FN TB 12.08.14

                        if (TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::"G/L Account") and (not ShowInternalInfo) then
                            TempPrintMatrixContainer_GTT."No." := '';

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, "Return Shipment Header"."Language Code");

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> '');  // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 18.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 18.06.18
                                                                                                    // ... FN TB 16.07.14

                        // FN CLI 12.12.17 ...
                        if Vendor_GT."BET FN Use Vendor Colours" then begin
                            VendorColoursAssigned_LT.Reset();
                            VendorColoursAssigned_LT.SetRange("Item No.", TempPrintMatrixContainer_GTT."No.");
                            VendorColoursAssigned_LT.SetRange("Colour Code", TempPrintMatrixContainer_GTT.Colour);
                            VendorColoursAssigned_LT.SetRange("Vendor No.", "Return Shipment Header"."Buy-from Vendor No.");
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                TempPrintMatrixContainer_GTT.Colour := VendorColoursAssigned_LT."Vendor Colour Code";
                                TempPrintMatrixContainer_GTT."Colour Description" := '';
                                TempPrintMatrixContainer_GTT.Modify();
                            end;
                        end;

                        if Vendor_GT."BET FN Use Vendor Colours" then
                            ReportItemNo_G := CopyStr(Item_GT."Vendor Item No.", 1, MaxStrLen(ReportItemNo_G))
                        else
                            ReportItemNo_G := GetReportItemNo(TempPrintMatrixContainer_GTT."No.");

                        if ReturnReason_LT.Get(TempPrintMatrixContainer_GTT."Reason Code") then
                            ReturnReasonDescription_G := ReturnReason_LT.Description
                        else
                            ReturnReasonDescription_G := '';
                        //... FN CLI 12.12.17

                        ReportItemNo_G := GetReportItemNo(TempPrintMatrixContainer_GTT."No.");//BEDAV SF 17.04.15

                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 16.07.14 ...
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());
                        // ... FN TB 16.07.14
                    end;
                }
                dataitem(Total; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));

                    trigger OnAfterGetRecord()
                    begin
                        PayToVendorNo := "Return Shipment Header"."Pay-to Vendor No.";
                        BuyFromVendorNo := "Return Shipment Header"."Buy-from Vendor No.";
                        PayToCaption := CopyStr("Return Shipment Header".FieldCaption("Pay-to Vendor No."), 1, MaxStrLen(PayToCaption));
                    end;

                    trigger OnPreDataItem()
                    begin
                        if "Return Shipment Header"."Buy-from Vendor No." = "Return Shipment Header"."Pay-to Vendor No." then
                            CurrReport.Break();
                    end;
                }
                dataitem(Total2; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(VendAddr1; VendAddr[1])
                    {
                    }
                    column(VendAddr2; VendAddr[2])
                    {
                    }
                    column(VendAddr3; VendAddr[3])
                    {
                    }
                    column(VendAddr4; VendAddr[4])
                    {
                    }
                    column(VendAddr5; VendAddr[5])
                    {
                    }
                    column(VendAddr6; VendAddr[6])
                    {
                    }
                    column(VendAddr7; VendAddr[7])
                    {
                    }
                    column(VendAddr8; VendAddr[8])
                    {
                    }
                    column(PayToVendorNo; PayToVendorNo)
                    {
                    }
                    column(BuyFromVendorNo; BuyFromVendorNo)
                    {
                    }
                    column(PayToVendorNo_Total2; PayToCaption)
                    {
                    }
                    column(PaytoAddressCaption; PaytoAddressCaptionLbl)
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := CopyLbl;
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        ShptCountPrinted.Run("Return Shipment Header");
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
                Language_LC: Codeunit Language;
            begin
                // FN TB 16.07.14 ...
                if not Vendor_GT.Get("Buy-from Vendor No.") then
                    Clear(Vendor_GT);
                "Language Code" := Vendor_GT."Language Code";
                // ... FN TB 16.07.14

                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");
                CompanyInfo.Get();
                // FN TB 16.07.14 ...
                if PrintLogo_G then
                    CompanyInfo.CalcFields(Picture);
                // ... FN TB 16.07.14

                if RespCenter.Get("Responsibility Center") then begin
                    FormatAddr.RespCenter(CompanyAddr, RespCenter);
                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                end else
                    FormatAddr.Company(CompanyAddr, CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                if "Purchaser Code" = '' then begin
                    SalesPurchPerson.Init();
                    PurchaserText := '';
                end else begin
                    SalesPurchPerson.Get("Purchaser Code");
                    PurchaserText := PurchaserLbl
                end;
                if "Your Reference" = '' then
                    ReferenceText := ''
                else
                    ReferenceText := CopyStr(FieldCaption("Your Reference"), 1, MaxStrLen(ReferenceText));

                FormatAddr.PurchShptBuyFrom(ShipToAddr, "Return Shipment Header");
                FormatAddr.PurchShptPayTo(VendAddr, "Return Shipment Header");
                if LogInteraction then
                    if not CurrReport.Preview() then
                        SegManagement.LogDocument(
                          21, "No.", 0, 0, Database::Vendor, "Buy-from Vendor No.", "Purchaser Code", '', "Posting Description", '');

                // FN TB 16.07.14 ...
                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT6650("Return Shipment Header"
                                                                            , TempPrintMatrixContainer_GTT
                                                                            , TempPrintMatrixContainerEntry_GTT
                                                                            , PrintAllSizes_G
                                                                            , CompressSizes_G //FN ROP 15.06.18...
                                                                            );
                end;
                // ... FN TB 16.07.14
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("No. Of Copies"; NoOfCopies)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies the number of copies.';
                    }
                    field("Show Internal Info"; ShowInternalInfo)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies whether to show internal information.';
                    }
                    field("Show Correction Lines"; ShowCorrectionLines)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Correction Lines';
                        ToolTip = 'Specifies whether to show correction lines.';
                    }
                    field("Log Interaction"; LogInteraction)
                    {
                        ApplicationArea = All;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Specifies whether to log interaction.';
                    }
                    field("Print Matrix"; PrintMatrix_G)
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
                    field("Print All Sizes"; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print All Sizes';
                        ToolTip = 'Specifies whether to print all sizes.';
                        Enabled = PrintMatrix_G;

                        trigger OnValidate()
                        begin
                            //FN ROP 18.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 18.06.18
                        end;
                    }
                    field("Compress Sizes"; CompressSizes_G)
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
                    field("Print Logo"; PrintLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Logo';
                        ToolTip = 'Specifies whether to print the logo.';
                    }
                    field("Print Item Picture"; PrintItemPicture_G)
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

        trigger OnInit()
        begin
            LogInteractionEnable := true;
        end;

        trigger OnOpenPage()
        begin
            LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Purch. Return Shipment") <> '';
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    var
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        CompanyInfo: Record "Company Information";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        Item_GT: Record Item;
        RespCenter: Record "Responsibility Center";
        ReturnShipmentLine_GT: Record "Return Shipment Line";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        Vendor_GT: Record Vendor;
        FormatAddr: Codeunit "Format Address";
        ShptCountPrinted: Codeunit "Return Shipment - Printed";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        CompressSizes_G: Boolean;
        Continue: Boolean;
        FirstComment_G: Boolean;
        LogInteraction: Boolean;
        LogInteractionEnable: Boolean;
        MoreLines: Boolean;
        PrintAllSizes_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        PrintLogo_G: Boolean;
        PrintMatrix_G: Boolean;
        PrintNonItemLineCaptions_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        ShowCorrectionLines: Boolean;
        ShowInternalInfo: Boolean;
        BuyFromVendorNo: Code[20];
        PayToVendorNo: Code[20];
        ReportItemNo_G: Code[20];
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        TypeInt: Integer;
        ColourLbl: Label 'Colour';
        CompanyEmailCaptionLbl: Label 'E-Mail';
        CompanyInfoBankAccountNoCaptionLbl: Label 'Account No.';
        CompanyInfoBankNameCaptionLbl: Label 'Bank';
        CompanyInfoGiroNoCaptionLbl: Label 'Giro No.';
        CompanyInfoHomePageCaptionLbl: Label 'Home Page';
        CompanyInfoPhoneNoCaptionLbl: Label 'Phone No.';
        CompanyInfoVATRegNoCaptionLbl: Label 'VAT Reg. No.';
        CopyLbl: Label ' COPY';
        DocumentDataCaptionLbl: Label 'Document Date';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        PageLbl: Label 'Page';
        PaytoAddressCaptionLbl: Label 'Pay-to Address';
        PurchaseReturnShipmentLbl: Label 'Purchase - Return Shipment%1', Comment = '%1';
        PurchaserLbl: Label 'Purchaser';
        QuantityLbl: Label 'Quantity';
        ReturnReasonLbl: Label 'Return Reason';
        ReturnShipmentHeaderNoCaptionLbl: Label 'Shipment No.';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        TotalLbl: Label 'Total';
        UoMLbl: Label 'UOM';
        ReturnReasonDescription_G: Text;
        CopyText: Text[30];
        PayToCaption: Text[30];
        PurchaserText: Text[30];
        CompanyAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        SizeFromComment_G: Text[50];
        VendAddr: array[8] of Text[50];
        OldDimText: Text[75];
        ReferenceText: Text[80];
        DimText: Text[120];

    /// <summary>
    /// InitializeRequest.
    /// </summary>
    /// <param name="NewNoOfCopies">Decimal.</param>
    /// <param name="NewShowInternalInfo">Boolean.</param>
    /// <param name="NewShowCorrectionLines">Boolean.</param>
    /// <param name="NewLogInteraction">Boolean.</param>
    procedure InitializeRequest(NewNoOfCopies: Decimal; NewShowInternalInfo: Boolean; NewShowCorrectionLines: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        ShowCorrectionLines := NewShowCorrectionLines;
        LogInteraction := NewLogInteraction;
    end;

    /// <summary>
    /// GetReportItemNo.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Code[20].</returns>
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

