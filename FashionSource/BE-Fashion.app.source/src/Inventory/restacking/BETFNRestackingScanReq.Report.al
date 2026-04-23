/// <summary>
/// [restacking]
/// </summary>
report 5594111 "BET FN Restacking Scan Req."
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Restacking Scan Request';
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = 'layout/BETFNRestackingScanReq.rdlc';
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Restacking Header" = r,
                      tabledata "BET FN Restacking Inbound" = r,
                      tabledata "BET FN Restacking Scan Request" = rm,
                      tabledata "Comment Line" = r,
                      tabledata "Company Information" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Location" = r;

    dataset
    {
        dataitem("Restacking Scan Request"; "BET FN Restacking Scan Request")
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
                column(Head_BarcodeRestackNo; DocNoBarcodeBase64)
                {
                }
                column(Head_DocumentNo; "Restacking Scan Request"."Document No.")
                {
                }
                column(Head_CopyNo; Number)
                {
                }
                column(Head_FromLocationCode; "Restacking Scan Request"."From Location Code")
                {
                }
                column(Head_ToLocationCode; "Restacking Scan Request"."To Location Code")
                {
                }
                column(Head_FromLocationName; "Restacking Scan Request"."From Location Name")
                {
                }
                column(Head_ToLocationName; "Restacking Scan Request"."To Location Name")
                {
                }
                column(Head_DocDescription; RestackingHeader_GT.Description)
                {
                }
                column(Head_SKUCalcAtDate; SKUCalcAtDate_G)
                {
                }
                column(Head_SubDocumentNo; "Restacking Scan Request"."Sub Document No.")
                {
                }
                column(Head_PrintQty; PrintQty_G)
                {
                }
                column(Report_Caption; RestackingDocument_Lbl)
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
                column(CalcQty_Caption; QtyCalc_Lbl)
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
                column(FinishedTime_Caption; FinishedDate_Lbl)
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
                column(ToLoc_Caption; ToLocatiopn_Lbl)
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
                column(SizeRun_Caption; SizeRun_Lbl)
                {
                }
                column(Size_Caption; Size_Lbl)
                {
                }
                column(Page_Caption; Page_Lbl)
                {
                }
                column(TotalQty_Caption; TotalQtyCalc_Lbl)
                {
                }
                column(Of_Caption; Of_Lbl)
                {
                }
                column(BarcodeBlob; DocNoBarcodeBase64)
                {
                }
                dataitem("Comment Line"; "Comment Line")
                {
                    DataItemLink = "No." = field("Document No.");
                    DataItemLinkReference = "Restacking Scan Request";
                    // DataItemTableView = sorting("Table Name", "No.", "Line No.") where("Table Name" = const("18"));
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
                dataitem("Restacking Inbound"; "BET FN Restacking Inbound")
                {
                    DataItemLink = "Document No." = field("Document No."), "From-Location Code" = field("From Location Code"), "To-Location Code" = field("To Location Code");
                    DataItemLinkReference = "Restacking Scan Request";
                    DataItemTableView = sorting("From-Location Code", "Item No.", Colour) where("Variant Code" = filter(<> ''));
                    column(Line_IsLine; true)
                    {
                    }
                    column(Line_ItemCatCode; ItemCategory_GT.Code)
                    {
                    }
                    column(Line_ItemNo2; ItemNo)
                    {
                    }
                    column(Line_Colour; Colour)
                    {
                    }
                    column(Line_ColourText; ColoursAssigned_GT."Colour Description")
                    {
                    }
                    column(Line_SizeRun; "Size Run")
                    {
                    }
                    column(Line_Size; Size)
                    {
                    }
                    column(Line_Description; LineDescription_G)
                    {
                    }
                    column(Line_Quantity; Quantity)
                    {
                    }
                    column(Line_PrintQuantity; GetQty("Restacking Inbound"))
                    {
                    }
                    column(Line_SplitQtyforNoOfLocation; "Split Qty. for No. of Location")
                    {
                    }
                    column(Line_Comment; Comment)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        Item_GT.Get("Item No.");
                        ItemCategory_GT.Get(Item_GT."Item Category Code");
                        ColoursAssigned_GT.Get("Item No.", Colour);
                        CalcFields("Split Qty. for No. of Location");

                        LineDescription_G := '';

                        if LineDescription_G = '' then
                            LineDescription_G := Item_GT.Description;

                        if "Item No. 2" <> '' then
                            ItemNo := "Item No. 2"
                        else
                            ItemNo := "Item No.";
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText_G := Copy_Lbl;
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
                Location_LT: Record Location;
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
            begin
                Location_LT.ChangeCompany(CompanyToUse_G);
                Location_LT.Get("From Location Code");

                RestackingHeader_GT.ChangeCompany(CompanyToUse_G);
                RestackingHeader_GT.Get("Document No.");
                if not CurrReport.Preview() and not "Requestlist Printed" then begin
                    "Requestlist Printed" := true;
                    Modify();
                end;

                SKUCalcAtDate_G := StrSubstNo(CalculationDate_Lbl, Format(RestackingHeader_GT."Update outbound Qty. Date"));

                CalcFields("From Location Name", "To Location Name");

                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then
                    DocNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("Sub Document No."));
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
                    field(PrintQty_G2; PrintQty_G)
                    {
                        Caption = 'Print Quantities';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Print Quantities.';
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
        NoOfLoc_lbl = 'Inbound Location Count';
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
        RestackingHeader_GT: Record "BET FN Restacking Header";
        Company_GT: Record "Company Information";
        Item_GT: Record Item;
        ItemCategory_GT: Record "Item Category";
        PrintQty_G: Boolean;
        ItemNo: Code[20];
        NoOfCopies_G: Integer;
        NoOfLoops_G: Integer;
        CalculationDate_Lbl: Label '(Date from calculation %1 )', Comment = '%1 = RestackingHeader_GT."Update outbound Qty. Date"';
        Colour_Lbl: Label 'Colour';
        Comment_Lbl: Label 'Comment';
        Company_Lbl: Label 'Company';
        Complete_Lbl: Label 'complete';
        Copy_Lbl: Label 'COPY';
        Description_Lbl: Label 'Description';
        DocNo_Lbl: Label 'Document No.';
        EndDate_Lbl: Label 'End Date:';
        FinishedDate_Lbl: Label 'Finished at: ____________________';
        FinishedFromLetters_Lbl: Label 'Finished from (letters): _______________________';
        FinishedFromSignature_Lbl: Label 'Finished from (signature): ____________________';
        FromLocation_Lbl: Label 'From Location:';
        ItemCategory_Lbl: Label 'Item Category';
        ItemNo2_Lbl: Label 'Item No.';
        Of_Lbl: Label 'of';
        Page_Lbl: Label 'Page';
        PrintDate_Lbl: Label 'Print Date';
        PrintTime_Lbl: Label 'Print Time';
        PrintUser_Lbl: Label 'Print User';
        Proportionally_Lbl: Label 'proportionally';
        QtyCalc_Lbl: Label 'Quantity (calc.)';
        RestackingDocument_Lbl: Label 'Restacking Document';
        Size_Lbl: Label 'Size';
        SizeRun_Lbl: Label 'Size Run';
        StartDate_Lbl: Label 'Start Date:';
        ToLocatiopn_Lbl: Label 'To Location:';
        TotalQtyCalc_Lbl: Label 'Total Quantity (calc.):';
        CompanyToUse_G: Text;
        CopyText_G: Text;
        DocNoBarcodeBase64: Text;
        LineDescription_G: Text;
        SKUCalcAtDate_G: Text;

    local procedure GetQty(RestackingInboundQuantity_PT: Record "BET FN Restacking Inbound"): Text
    begin
        if not PrintQty_G then begin
            RestackingInboundQuantity_PT.CalcFields("Split Qty. for No. of Location");
            if RestackingInboundQuantity_PT."Split Qty. for No. of Location" = 1 then
                exit(Complete_Lbl)
            else
                exit(Proportionally_Lbl);
        end else
            exit(Format(RestackingInboundQuantity_PT.Quantity));
    end;

    /// <summary>
    /// Set PrintQty_G for no request page call.
    /// </summary>
    /// <param name="PrintQty"></param>
    procedure SetPrintQty(PrintQty: Boolean)
    begin
        PrintQty_G := PrintQty;
    end;
}

