/// <summary>
/// [pullback]
/// </summary>
report 5594102 "BET FN Pull Back Scan Request"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Pull Back Scan Request';
    Extensible = true;
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = 'layout/BETFNPullBackScanRequest.rdlc';
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Pull Back Header" = r,
                      tabledata "BET FN Pull Back SKU per Loc." = rmid,
                      tabledata "BET FN Pull Back Scan Request" = rm,
                      tabledata "Comment Line" = r,
                      tabledata "Company Information" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Location" = r;

    dataset
    {
        dataitem("Pull Back Scan Request"; "BET FN Pull Back Scan Request")
        {
            RequestFilterFields = "Document No.", "From Location Code";
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(Head_CompanyToUse; CompanyToUse_G)
                {
                }
                column(Head_WorkDate; Format(WorkDate()))
                {
                }
                column(Head_PrintTime; Format(Time()))
                {
                }
                column(Head_UserID; UserId())
                {
                }
                column(Head_CopyText; CopyText_G)
                {
                }
                column(Head_BarcodePullBackNo; DocNoBarcodeBase64)
                {
                }
                column(Head_PullBackNo; "Pull Back Scan Request"."Document No.")
                {
                }
                column(Head_ReturnReasonCode; PullBackHeader_GT."Return Reason Code")
                {
                }
                column(Head_ReturnReasonDescr; PullBackHeader_GT."Return Reason Description")
                {
                }
                column(Head_DocumentNo; TempPullBackSKUperLocation_GTT."Document No.")
                {
                }
                column(Head_CopyNo; Number)
                {
                }
                column(Head_StartDate; Format(PullBackHeader_GT.Startdate))
                {
                }
                column(Head_EndDate; Format(PullBackHeader_GT.Enddate))
                {
                }
                column(Head_FromLocationCode; TempPullBackSKUperLocation_GTT."From Location Code" + ' ' + TempPullBackSKUperLocation_GTT."From Location Name")
                {
                }
                column(Head_ToLocationCode; TempPullBackSKUperLocation_GTT."To Location Code" + ' ' + TempPullBackSKUperLocation_GTT."To Location Name")
                {
                }
                column(Head_DocDescription; PullBackHeader_GT.Description)
                {
                }
                column(Head_TextAllSizes; TextAllSizes_G)
                {
                }
                column(Head_SKUCalcAtDate; SKUCalcAtDate_G)
                {
                }
                column(Report_Caption; PullBackDoc_Lbl)
                {
                }
                column(ItemCat_Caption; ItemCategory_Lbl)
                {
                }
                column(ItemNo_Caption; ItemNo2_Lbl)
                {
                }
                column(Colour_Caption; Colour_Lbl)
                {
                }
                column(Descr_Caption; Description_Lbl)
                {
                }
                column(CalcQty_Caption; CalcQty_Lbl)
                {
                }
                column(Comment_Caption; Comment_Lbl)
                {
                }
                column(FinishedBy_Caption; FinishedFromLetters_Lbl)
                {
                }
                column(FinishedDate_Caption; FinishedFromSignature_Lbl)
                {
                }
                column(FinishedTime_Caption; FinishedAtDate_Lbl)
                {
                }
                column(DocNo_Caption; DocNo_Lbl)
                {
                }
                column(StartDate_Caption; StartDate_Lbl)
                {
                }
                column(EndDate_Caption; EndDate_Lbl)
                {
                }
                column(FromLoc_Caption; FromLocation_Lbl)
                {
                }
                column(ToLoc_Caption; ToLocation_Lbl)
                {
                }
                column(Company_Caption; Company_Lbl)
                {
                }
                column(PrintDate_Caption; PrintDate_Lbl)
                {
                }
                column(PrintTime_Caption; PrintTime_Lbl)
                {
                }
                column(PrintUser_Caption; PrintUser_Lbl)
                {
                }
                column(Size_Caption; Size_Lbl)
                {
                }
                column(Page_Caption; Page_Lbl)
                {
                }
                column(TotalQty_Caption; TotalQty_Lbl)
                {
                }
                column(Of_Caption; Of_Lbl)
                {
                }
                column(Head_DoNotPost; DoNotPost_G)
                {
                }
                column(ShowVendor; ShowVendor_G)
                {
                }
                column(BarcodeBlob; EANBarcodeBase64)
                {
                }
                dataitem("Comment Line"; "Comment Line")
                {
                    DataItemLink = "No." = field("Document No.");
                    DataItemLinkReference = "Pull Back Scan Request";
                    // DataItemTableView = sorting("Table Name", "No.", "Line No.") where("Table Name" = const("17"));
                    column(Com_IsComment; true)
                    {
                    }
                    column(Com_Comment; "Comment Line".Comment)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        ChangeCompany(CompanyToUse_G);
                    end;
                }
                dataitem(PullBackLocationItemColour; "Integer")
                {
                    DataItemLinkReference = "Pull Back Scan Request";
                    DataItemTableView = sorting(Number);
                    column(Line_IsLine; true)
                    {
                    }
                    column(Line_LineNo; TempPullBackSKUperLocation_GTT."Line No.")
                    {
                    }
                    column(Line_ItemCatCode; ItemCategory_GT.Code)
                    {
                    }
                    column(Line_ItemNo2; TempPullBackSKUperLocation_GTT."Item No.")
                    {
                    }
                    column(Line_VendorItemNo; TempPullBackSKUperLocation_GTT."Vendor Item No.")
                    {
                    }
                    column(Line_VendorNo; TempPullBackSKUperLocation_GTT."Vendor No.")
                    {
                    }
                    column(Line_VendorName; TempPullBackSKUperLocation_GTT."Vendor Name")
                    {
                    }
                    column(Line_Colour; TempPullBackSKUperLocation_GTT.Colour)
                    {
                    }
                    column(Line_ColourText; ColoursAssigned_GT."Colour Description")
                    {
                    }
                    column(Line_Description; LineDescription_G)
                    {
                    }
                    column(Line_InvQuantity; TempPullBackSKUperLocation_GTT."Inventory Quantity")
                    {
                    }
                    column(Line_SumQuantity; SumQuantity_G)
                    {
                    }
                    dataitem(PrintSizes; "BET FN Pull Back SKU per Loc.")
                    {
                        DataItemTableView = sorting("Document No.", "Item No.", Colour, "Size Run", "Size Sequence");
                        column(Size_IsSize; true)
                        {
                        }
                        column(Size_Size; Size)
                        {
                        }
                        column(Size_InvQty; "Inventory Quantity")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if not FirstSize_G then
                                SumQuantity_G := 0;
                            FirstSize_G := false;
                        end;

                        trigger OnPreDataItem()
                        begin
                            Reset();
                            ChangeCompany(CompanyToUse_G);
                            SetCurrentKey("Document No.", "Item No.", Colour, "Size Run", "Size Sequence");
                            SetRange("Document No.", TempPullBackSKUperLocation_GTT."Document No.");
                            SetRange("From Location Code", TempPullBackSKUperLocation_GTT."From Location Code");
                            SetRange("Item No.", TempPullBackSKUperLocation_GTT."Item No.");
                            SetRange("Size Run", TempPullBackSKUperLocation_GTT."Size Run");
                            SetRange(Colour, TempPullBackSKUperLocation_GTT.Colour);
                            SetRange("Ignore Size", false);

                            FirstSize_G := true;
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            TempPullBackSKUperLocation_GTT.FindSet()
                        else
                            TempPullBackSKUperLocation_GTT.Next();

                        Item_GT.Get(TempPullBackSKUperLocation_GTT."Item No.");
                        ItemCategory_GT.Get(Item_GT."Item Category Code");
                        ColoursAssigned_GT.Get(TempPullBackSKUperLocation_GTT."Item No.", TempPullBackSKUperLocation_GTT.Colour);

                        SumQuantity_G := TempPullBackSKUperLocation_GTT."Inventory Quantity";

                        TempPullBackSKUperLocation_GTT.CalcFields("From Location Name", "To Location Name");

                        if LineDescription_G = '' then
                            LineDescription_G := Item_GT.Description;

                        OnAfterSetDescriptionFromItem(LineDescription_G, Item_GT);

                        if ShowVendor_G then
                            TempPullBackSKUperLocation_GTT.CalcFields("Vendor Name");
                    end;

                    trigger OnPreDataItem()
                    begin
                        TempPullBackSKUperLocation_GTT.Reset();
                        TempPullBackSKUperLocation_GTT.SetRange("Document No.", "Pull Back Scan Request"."Document No.");
                        SetRange(Number, 1, TempPullBackSKUperLocation_GTT.Count());
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText_G := Copy_Lbl;

                    TempPullBackSKUperLocation_GTT.CalcFields("From Location Name", "To Location Name");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops_G := Abs(NoOfCopies_G) + 1;
                    CopyText_G := '';
                    SetRange(Number, 1, NoOfLoops_G);
                end;
            }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                PullBackSKUPerLocation_LT: Record "BET FN Pull Back SKU per Loc.";
                Location_LT: Record Location;
            begin
                Location_LT.ChangeCompany(CompanyToUse_G);
                Location_LT.Get("From Location Code");

                TempPullBackSKUperLocation_GTT.Reset();
                TempPullBackSKUperLocation_GTT.DeleteAll();
                NextLineNo_G := 0;

                PullBackHeader_GT.ChangeCompany(CompanyToUse_G);
                PullBackHeader_GT.Get("Document No.");
                if not CurrReport.Preview() and not "Requestlist Printed" then begin
                    "Requestlist Printed" := true;
                    Modify();
                end;

                if PullBackHeader_GT."Return Reason Code" <> '' then
                    DoNotPost_G := DoNotPostInBC_Lbl
                else
                    DoNotPost_G := '';

                PullBackHeader_GT.CalcFields("Return Reason Description");
                ShowVendor_G := PullBackHeader_GT."Document Type" = PullBackHeader_GT."Document Type"::"Pull back-to Vendor";

                // Barcode
                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then
                    DocNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("Document No."));

                SKUCalcAtDate_G := StrSubstNo(DateOfCalc_Txt, Format(PullBackHeader_GT."Update SKU per Location Date"));

                // Puffer füllen
                PullBackSKUPerLocation_LT.ChangeCompany(CompanyToUse_G);
                PullBackSKUPerLocation_LT.SetCurrentKey("Document No.", "Item No.", Colour, "Size Run", "Size Sequence");
                PullBackSKUPerLocation_LT.SetRange("Document No.", "Document No.");
                PullBackSKUPerLocation_LT.SetRange("From Location Code", "From Location Code");
                if PullBackSKUPerLocation_LT.FindSet() then
                    repeat
                        //Verdichtung nach Artikelfarbe
                        TempPullBackSKUperLocation_GTT.Reset();
                        TempPullBackSKUperLocation_GTT.SetCurrentKey("Document No.", "Item No.", Colour, "Size Run", "Size Sequence", "From Location Code", "To Location Code");
                        TempPullBackSKUperLocation_GTT.SetRange("Document No.", PullBackSKUPerLocation_LT."Document No.");
                        TempPullBackSKUperLocation_GTT.SetRange("From Location Code", PullBackSKUPerLocation_LT."From Location Code");
                        TempPullBackSKUperLocation_GTT.SetRange("Item No.", PullBackSKUPerLocation_LT."Item No.");
                        TempPullBackSKUperLocation_GTT.SetRange(Colour, PullBackSKUPerLocation_LT.Colour);
                        TempPullBackSKUperLocation_GTT.SetRange("Size Run", PullBackSKUPerLocation_LT."Size Run");
                        TempPullBackSKUperLocation_GTT.SetRange("Ignore Size", false);
                        if not TempPullBackSKUperLocation_GTT.FindFirst() then begin
                            NextLineNo_G += 10000;
                            TempPullBackSKUperLocation_GTT.Init();
                            TempPullBackSKUperLocation_GTT."From Location Code" := PullBackSKUPerLocation_LT."From Location Code";
                            TempPullBackSKUperLocation_GTT."To Location Code" := PullBackSKUPerLocation_LT."To Location Code";
                            TempPullBackSKUperLocation_GTT."Document No." := PullBackSKUPerLocation_LT."Document No.";
                            TempPullBackSKUperLocation_GTT."Line No." := NextLineNo_G;
                            TempPullBackSKUperLocation_GTT."Item No." := PullBackSKUPerLocation_LT."Item No.";
                            TempPullBackSKUperLocation_GTT."Item No. 2" := PullBackSKUPerLocation_LT."Item No. 2";
                            TempPullBackSKUperLocation_GTT.Colour := PullBackSKUPerLocation_LT.Colour;
                            TempPullBackSKUperLocation_GTT."Size Run" := PullBackSKUPerLocation_LT."Size Run";
                            TempPullBackSKUperLocation_GTT."Vendor No." := PullBackSKUPerLocation_LT."Vendor No.";
                            TempPullBackSKUperLocation_GTT."Vendor Item No." := PullBackSKUPerLocation_LT."Vendor Item No.";
                            TempPullBackSKUperLocation_GTT."Ignore Size" := PullBackSKUPerLocation_LT."Ignore Size";
                            TempPullBackSKUperLocation_GTT.Insert();
                        end;
                        TempPullBackSKUperLocation_GTT."Inventory Quantity" += PullBackSKUPerLocation_LT."Inventory Quantity";
                        TempPullBackSKUperLocation_GTT.Modify();

                        if PullBackHeader_GT."Document Type" = PullBackHeader_GT."Document Type"::"Pull back-to Vendor" then begin
                            ToLocCaption_Txt := ToVendor_Lbl;
                            PullBackHeader_GT.CalcFields("Pullback to Vendor Name");
                            ToLocation_Txt := PullBackHeader_GT."Pullback to Vendor No." + ' ' + PullBackHeader_GT."Pullback to Vendor Name";
                        end else begin
                            ToLocCaption_Txt := ToLocation_Lbl;
                            ToLocation_Txt := TempPullBackSKUperLocation_GTT."To Location Code" + ' ' + TempPullBackSKUperLocation_GTT."To Location Name";
                        end;
                    until PullBackSKUPerLocation_LT.Next() = 0;
            end;

            trigger OnPreDataItem()
            begin
                ChangeCompany(CompanyToUse_G);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(NoOfCopies_G2; NoOfCopies_G)
                    {
                        BlankZero = true;
                        Caption = 'No. of Copies';
                        MinValue = 0;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the No. of Copies.';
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
        RetReason_lbl = 'Return Reason';
    }

    trigger OnInitReport()
    begin
        CompanyToUse_G := CompanyName();
    end;

    trigger OnPreReport()
    begin
        Company_GT.Get();
        Company_GT.CalcFields(Picture);
    end;

    var
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        PullBackHeader_GT: Record "BET FN Pull Back Header";
        TempPullBackSKUperLocation_GTT: Record "BET FN Pull Back SKU per Loc." temporary;
        Company_GT: Record "Company Information";
        Item_GT: Record Item;
        ItemCategory_GT: Record "Item Category";
        BETCODFunctions: Codeunit "BET COD Functions";
        BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
        FirstSize_G: Boolean;
        ShowVendor_G: Boolean;
        SumQuantity_G: Decimal;
        NextLineNo_G: Integer;
        NoOfCopies_G: Integer;
        NoOfLoops_G: Integer;
        CalcQty_Lbl: Label 'Calculated Quantity';
        Colour_Lbl: Label 'Colour';
        Comment_Lbl: Label 'Comment';
        Company_Lbl: Label 'Company';
        Copy_Lbl: Label 'COPY';
        DateOfCalc_Txt: Label '(Date of calculation %1)', Comment = '%1 = PullBackHeader_GT."Update SKU per Location Date"';
        Description_Lbl: Label 'Description';
        DocNo_Lbl: Label 'Document No.';
        DoNotPostInBC_Lbl: Label 'DO not POST IN BUSINESS CENTRAL!';
        EndDate_Lbl: Label 'End Date:';
        FinishedAtDate_Lbl: Label 'Finished at: ____________________';
        FinishedFromLetters_Lbl: Label 'Finished from (letters): ______________________________';
        FinishedFromSignature_Lbl: Label 'Finished from (signature):  ____________________';
        FromLocation_Lbl: Label 'From Location:';
        ItemCategory_Lbl: Label 'Item Category';
        ItemNo2_Lbl: Label 'Item No. 2';
        Of_Lbl: Label 'of';
        Page_Lbl: Label 'Page';
        PrintDate_Lbl: Label 'Print Date';
        PrintTime_Lbl: Label 'Print Time';
        PrintUser_Lbl: Label 'Print User';
        PullBackDoc_Lbl: Label 'Pull Back Document';
        Size_Lbl: Label 'Size';
        StartDate_Lbl: Label 'Start Date:';
        ToLocation_Lbl: Label 'To Location:';
        TotalQty_Lbl: Label 'Total Quantity:';
        ToVendor_Lbl: Label 'To Vendor:';
        CompanyToUse_G: Text;
        CopyText_G: Text;
        DocNoBarcodeBase64: Text;
        DoNotPost_G: Text;
        EANBarcodeBase64: Text;
        LineDescription_G: Text;
        SKUCalcAtDate_G: Text;
        TextAllSizes_G: Text;
        ToLocation_Txt: Text;
        ToLocCaption_Txt: Text;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetDescriptionFromItem(var LineDescription: Text; Item: Record Item)
    begin
    end;
}

