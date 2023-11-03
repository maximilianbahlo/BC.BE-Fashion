/// <summary>
/// [general-transfer]
/// Modules: 
/// </summary>
report 5407805 "BET FN Transfer Receipt Barc"
{
    // FN CLI 14.11.17 Report aus Schortmann-DB (ID=64216) übernommen und angepasst

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/TransferReceiptBarcode.rdlc';

    Caption = 'Transfer Order';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Transfer Receipt Header"; "Transfer Receipt Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Transfer-from Code", "Transfer-to Code";
            RequestFilterHeading = 'Transfer Order';
            column(No_TransferReceiptHeader; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(OutputNo_CopyLoop; Number)
                {
                }
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(DocumentNo_CaptionLbl_PageLoop; DocumentNo_CaptionLbl)
                    {
                    }
                    column(Companyname_PageLoop; CompanyName())
                    {
                    }
                    column(ReportName_PageLoop; ReportName_CaptionLbl)
                    {
                    }
                    column(CopyText_PageLoop; StrSubstNo(TransferReceiptLbl, CopyText))
                    {
                    }
                    column(Receiver_CaptionLbl_PageLoop; Receiver_CaptionLbl)
                    {
                    }
                    column(TransferToCode_PageLoop; "Transfer Receipt Header"."Transfer-to Code")
                    {
                    }
                    column(TransferToAddr_1_PageLoop; TransferToAddr[1])
                    {
                    }
                    column(TransferToAddr_2_PageLoop; TransferToAddr[2])
                    {
                    }
                    column(TransferToAddr_3_PageLoop; TransferToAddr[3])
                    {
                    }
                    column(TransferToAddr_4_PageLoop; TransferToAddr[4])
                    {
                    }
                    column(TransferToAddr_5_PageLoop; TransferToAddr[5])
                    {
                    }
                    column(TransferToAddr_6_PageLoop; TransferToAddr[6])
                    {
                    }
                    column(TransferToAddr_7_PageLoop; TransferToAddr[7])
                    {
                    }
                    column(TransferToAddr_8_PageLoop; TransferToAddr[8])
                    {
                    }
                    column(Sender_CaptionLbl_PageLoop; Sender_CaptionLbl)
                    {
                    }
                    column(TransferFromCode_PageLoop; "Transfer Receipt Header"."Transfer-from Code")
                    {
                    }
                    column(TransferFromAddr_1_PageLoop; TransferFromAddr[1])
                    {
                    }
                    column(TransferFromAddr_2_PageLoop; TransferFromAddr[2])
                    {
                    }
                    column(TransferFromAddr_3_PageLoop; TransferFromAddr[3])
                    {
                    }
                    column(TransferFromAddr_4_PageLoop; TransferFromAddr[4])
                    {
                    }
                    column(TransferFromAddr_5_PageLoop; TransferFromAddr[5])
                    {
                    }
                    column(TransferFromAddr_6_PageLoop; TransferFromAddr[6])
                    {
                    }
                    column(TransferFromAddr_7_PageLoop; TransferFromAddr[7])
                    {
                    }
                    column(TransferFromAddr_8_PageLoop; TransferFromAddr[8])
                    {
                    }
                    column(InTransitCode_PageLoop; "Transfer Receipt Header"."In-Transit Code")
                    {
                        IncludeCaption = true;
                    }
                    column(PostingDate_PageLoop; Format("Transfer Receipt Header"."Posting Date", 0, 4))
                    {
                    }
                    column(DocumentDate_CaptionLbl_PageLoop; DocumentDate_CaptionLbl)
                    {
                    }
                    column(RcptDate_PageLoop; Format("Transfer Receipt Header"."Receipt Date", 0, 4))
                    {
                    }
                    column(Page_CaptionLbl_PageLoop; Page_CaptionLbl)
                    {
                    }
                    column(Of_CaptionLbl_PageLoop; Of_CaptionLbl)
                    {
                    }
                    column(DocNoAsBarcode_PageLoop; DocNoAsBarcode_G)
                    {
                    }
                    dataitem(DimensionLoop1; "Integer")
                    {
                        DataItemLinkReference = "Transfer Receipt Header";
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimText_DimensionLoop1; DimText)
                        {
                        }
                        column(Number_DimensionLoop1; Number)
                        {
                        }
                        column(HdrDimCaption_DimensionLoop1; HdrDim_CaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not DimSetEntry1.Find('-') then
                                    CurrReport.Break();
                            end else
                                if not Continue then
                                    CurrReport.Break();

                            Clear(DimText);
                            Continue := false;
                            repeat
                                OldDimText := DimText;
                                if DimText = '' then
                                    DimText := StrSubstNo(
                                      '%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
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
                            until (DimSetEntry1.Next() = 0);
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break();
                        end;
                    }
                    dataitem(TransferReceiptLine1; "Transfer Receipt Line")
                    {
                        DataItemLink = "Document No." = field("No.");
                        DataItemLinkReference = "Transfer Receipt Header";
#pragma warning disable AL0254
                        DataItemTableView = sorting("Item Category Code");
#pragma warning restore AL0254
                        column(ItemCat_CaptionLbl_TransferReceiptLine1; ItemCat_CaptionLbl)
                        {
                        }
                        column(ItemCategoryCode_TransferReceiptLine1; TransferReceiptLine1."Item Category Code")
                        {
                        }
                        column(Description_CaptionLbl_TransferReceiptLine1; Description_CaptionLbl)
                        {
                        }
                        column(ItemCategoryCodeDesc_TransferReceiptLine1; itemcat_GT.Description)
                        {
                        }
                        column(Quantity_CaptionLbl_TransferReceiptLine1; Quantity_CaptionLbl)
                        {
                        }
                        column(Quantity_TransferReceiptLine1; TransferReceiptLine1.Quantity)
                        {
                        }
                        column(Total_CaptionLbl_TransferReceiptLine1; Total_CaptionLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        var
                            ColoursAssigned_LT: Record "BET FN Colours Assigned";
                            Vendor_LT: Record Vendor;
                        begin
                            Show_G := true;
                            Clear(Identno_G);
                            // case "Ident Numbers Type" of
                            //  "Ident Numbers Type":: "Single Ident" :
                            //    Identno_G := TransferReceiptLine2."Serial No.";
                            //
                            //  "Ident Numbers Type":: "Group Ident" :
                            //    Identno_G := TransferReceiptLine2."Lot No.";
                            // end;
                            if Identno_G <> '' then begin
                                Identcard_GT.Get(Identno_G);
                                itemcat_GT.Get(Identcard_GT."Item Category Code");
                            end;
                            Clear(ColourText_G);
                            ColoursAssigned_LT.Reset();
                            if ColoursAssigned_LT.Get("Item No.", "BET FN Colour") then
                                ColourText_G := Format(ColoursAssigned_LT."Statistic Colour Code");

                            if Item_G.Get(TransferReceiptLine2."Item No.") then begin
                                Vendor_LT.Get(Item_G."Vendor No.");
                                VendorNameText := Vendor_LT.Name;
                                ItemBrandText := Item_G."BET FN Brand";
                            end else begin
                                VendorNameText := '';
                                ItemBrandText := '';
                            end;
                        end;
                    }
                    dataitem(TransferReceiptLine2; "Transfer Receipt Line")
                    {
                        DataItemLink = "Document No." = field("No.");
                        DataItemLinkReference = "Transfer Receipt Header";
                        DataItemTableView = sorting("Document No.", "Line No.");
                        column(LineNo_TransferReceiptLine2; TransferReceiptLine2."Line No.")
                        {
                        }
                        column(IDNo_CaptionLbl_TransferReceiptLine2; IDNo_CaptionLbl)
                        {
                        }
                        column(IDNo_TransferReceiptLine2; Identno_G)
                        {
                        }
                        column(ItemNo_CaptionLbl_TransferReceiptLine2; ItemNo_CaptionLbl)
                        {
                        }
                        column(ItemNo_TransferReceiptLine2; Identcard_GT."Item No.")
                        {
                        }
                        column(ItemCat_CaptionLbl_TransferReceiptLine2; ItemCat_CaptionLbl)
                        {
                        }
                        column(ItemCat_TransferReceiptLine2; Identcard_GT."Item Category Code")
                        {
                        }
                        column(Description_CaptionLbl_TransferReceiptLine2; Description_CaptionLbl)
                        {
                        }
                        column(Description_TransferReceiptLine2; TransferReceiptLine2.Description)
                        {
                        }
                        column(StatisticColour_CaptionLbl_TransferReceiptLine2; StatisticColour_CaptionLbl)
                        {
                        }
                        column(StatisticColour_TransferReceiptLine2; ColourText_G)
                        {
                        }
                        column(VendorColour_CaptionLbl_TransferReceiptLine2; VendorColour_CaptionLbl)
                        {
                        }
                        column(Colour_TransferReceiptLine2; TransferReceiptLine2."BET FN Colour")
                        {
                        }
                        column(SizeRun_CaptionLbl_TransferReceiptLine2; SizeRun_CaptionLbl)
                        {
                        }
                        column(SizeRun_TransferReceiptLine2; TransferReceiptLine2."BET FN Size Run")
                        {
                        }
                        column(Size_CaptionLbl_TransferReceiptLine2; Size_CaptionLbl)
                        {
                        }
                        column(Size_TransferReceiptLine2; TransferReceiptLine2."BET FN Size")
                        {
                        }
                        column(Quantity_CaptionLbl_TransferReceiptLine2; Quantity_CaptionLbl)
                        {
                        }
                        column(Quantity_TransferReceiptLine2; TransferReceiptLine2.Quantity)
                        {
                        }
                        column(SalesPrice_CaptionLbl_TransferReceiptLine2; SalesPrice_CaptionLbl)
                        {
                        }
                        column(GrossSalesPrice_TransferReceiptLine2; Identcard_GT."Gross Sales Price (LCY)")
                        {
                        }
                        column(TotalQty_CaptionLbl_TransferReceiptLine2; TotalQty_CaptionLbl)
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
                            column(LineDimCaption_DimensionLoop2; LineDim_CaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not DimSetEntry2.Find('-') then
                                        CurrReport.Break();
                                end else
                                    if not Continue then
                                        CurrReport.Break();

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := DimText;
                                    if DimText = '' then
                                        DimText := StrSubstNo(
                                          '%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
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
                                until (DimSetEntry2.Next() = 0);
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break();
                            end;
                        }

                        trigger OnAfterGetRecord()
                        var
                            ColoursAssigned_LT: Record "BET FN Colours Assigned";
                            Vendor_LT: Record Vendor;
                            EAN_LT: Record "BET FN EAN";
                        begin
                            Show_G := true;
                            DimSetEntry2.SetRange("Dimension Set ID", "Dimension Set ID");

                            Clear(Identno_G);
                            // case "Ident Numbers Type" of
                            //  "Ident Numbers Type":: "Single Ident" :
                            //    Identno_G := TransferReceiptLine2."Serial No.";
                            //
                            //  "Ident Numbers Type":: "Group Ident" :
                            //    Identno_G := TransferReceiptLine2."Lot No.";
                            // end;

                            Clear(ColourText_G);
                            ColoursAssigned_LT.Reset();
                            if ColoursAssigned_LT.Get("Item No.", "BET FN Colour") then
                                ColourText_G := ColoursAssigned_LT."Colour Description";

                            TotalQty_G := TotalQty_G + Quantity;

                            if Item_G.Get(TransferReceiptLine2."Item No.") then begin
                                Vendor_LT.Get(Item_G."Vendor No.");
                                VendorNameText := Vendor_LT.Name;
                                ItemBrandText := Item_G."BET FN Brand";
                                if (Item_G."BET FN Identification Nos Type" = Item_G."BET FN Identification Nos Type"::EAN) and
                                   ("BET FN EAN Code" = '') then begin
                                    EAN_LT.Reset();
                                    EAN_LT.SetCurrentKey("Item No.", "Variant Code");
                                    EAN_LT.SetRange("Item No.", "Item No.");
                                    EAN_LT.SetRange("Variant Code", "Variant Code");
                                    if not EAN_LT.FindFirst() then
                                        Clear(EAN_LT)
                                    else
                                        "BET FN EAN Code" := EAN_LT.Code;
                                end;
                            end else begin

                                Clear(Item_G);

                                VendorNameText := '';
                                ItemBrandText := '';
                            end;
                        end;
                    }

                    trigger OnPreDataItem()
                    begin
                        Firma.Get();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := CopyLbl;

                    TotalQty_G := 0;
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnPreDataItem()
            begin
                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");
                FormatAddr.TransferRcptTransferFrom(TransferFromAddr, "Transfer Receipt Header");
                FormatAddr.TransferRcptTransferTo(TransferToAddr, "Transfer Receipt Header");

                if not ShipmentMethod.Get("Shipment Method Code") then
                    ShipmentMethod.Init();

                TotalQty_G := 0;
            end;
        }
    }

    requestpage
    {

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
                    field("Print Out"; Layout_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Out';
                        ToolTip = 'Specifies the layout.';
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
    }

    var
        itemcat_GT: Record "Item Category";
        Identcard_GT: Record "BET FN Identification Card";
        ShipmentMethod: Record "Shipment Method";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        Item_G: Record Item;
        Firma: Record "Company Information";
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
        ColourText_G: Text[100];
        Identno_G: Code[20];
        TotalQty_G: Decimal;
        VendorNameText: Text[50];
        ItemBrandText: Text[30];
        Show_G: Boolean;
        Layout_G: Option " ",Deckblatt,"Deckblatt+Detail";
        CopyLbl: Label 'COPY';
        TransferReceiptLbl: Label 'Transfer Receipt %1', Comment = '%1';
        HdrDim_CaptionLbl: Label 'Header Dimensions';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        DocNoAsBarcode_G: Text[30];
        ReportName_CaptionLbl: Label 'Transfer Order';
        Page_CaptionLbl: Label 'Page';
        Of_CaptionLbl: Label 'of';
        Sender_CaptionLbl: Label 'Sender';
        Receiver_CaptionLbl: Label 'Receiver';
        DocumentNo_CaptionLbl: Label 'Doc. No.';
        DocumentDate_CaptionLbl: Label 'Doc. Date';
        ItemCat_CaptionLbl: Label 'Item Cat.';
        Description_CaptionLbl: Label 'Description';
        Total_CaptionLbl: Label 'Total';
        IDNo_CaptionLbl: Label 'ID No.';
        ItemNo_CaptionLbl: Label 'Item No.';
        StatisticColour_CaptionLbl: Label 'Statistic Col.';
        VendorColour_CaptionLbl: Label 'Vend. Col.';
        Size_CaptionLbl: Label 'Size';
        SizeRun_CaptionLbl: Label 'Size Run';
        Quantity_CaptionLbl: Label 'Qty.';
        SalesPrice_CaptionLbl: Label 'Sales Price';
        TotalQty_CaptionLbl: Label 'Total Quantity';

    procedure SetLayoutOfPrint(Layout_P: Option " ",Deckblatt,"Deckblatt+Detail")
    begin
        Layout_G := Layout_P;
    end;
}

