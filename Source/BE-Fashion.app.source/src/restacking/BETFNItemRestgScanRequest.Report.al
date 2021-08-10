/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
report 5581072 "BET FN Item Restg Scan Request"
{
    DefaultLayout = RDLC;
    RDLCLayout = './layout/BETFNItemRestgScanRequest.rdlc';
    Caption = 'Item Restacking Scan Request';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Restacking Scan Request"; "BET FN Item Restg Scan Request")
        {
            RequestFilterFields = "Document No.", "From Location Code";
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(Head_CompanyToUse; CompanyToUse_G)
                {
                }
                column(Head_WorkDate; Format(WorkDate()))
                {
                }
                column(Head_PrintTime; Format(Time))
                {
                }
                column(Head_UserID; UserId)
                {
                }
                column(Head_CopyText; CopyText_G)
                {
                }
                column(Head_BarcodeRestackNo; BarcodeRestackingNo_G)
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
                column(Head_DocDescription; BETFNItemRestgHeader_GT.Description)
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
                column(Head_RestackingRequestNo; TempTenantMedia_GTT.Content)
                {
                }
                column(Report_Caption; RestackingDoc_Lbl)
                {
                }
                column(ItemCat_Caption; ItemCat_Lbl)
                {
                }
                column(ItemNo_Caption; ItemNo2_Lbl)
                {
                }
                column(Colour_Caption; Colour_Lbl)
                {
                }
                column(Descr_Caption; Desc_Lbl)
                {
                }
                column(CalcQty_Caption; Qty_Lbl)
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
                column(FinishedTime_Caption; FinishedAt_Lbl)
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
                column(FromLoc_Caption; FromLoc_Lbl)
                {
                }
                column(ToLoc_Caption; ToLoc_Lbl)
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
                column(Page_Caption; PageNo_Lbl)
                {
                }
                column(TotalQty_Caption; TotalQty_Lbl)
                {
                }
                column(Of_Caption; Of_Lbl)
                {
                }
                dataitem(BETFNRestgInboundQuantity; "BET FN Item Restg Inbound Qty")
                {
                    DataItemLink = "Document No." = FIELD("Document No."), "From Location Code" = FIELD("From Location Code"), "To Location Code" = FIELD("To Location Code");
                    DataItemLinkReference = "Restacking Scan Request";
                    DataItemTableView = SORTING("Document No.", "From Location Code", "Item No.", Colour);
                    column(Line_IsLine; true)
                    {
                    }
                    column(Line_ItemNo; "Item No.")
                    {
                    }
                    column(Line_ItemCatCode; ItemCategory_GT.Code)
                    {
                    }
                    column(Line_Colour; Colour)
                    {
                    }
                    column(Line_ColourText; BETFNColoursAssigned_GT."Colour Description")
                    {
                    }
                    column(Line_Description; LineDescription_G)
                    {
                    }
                    column(Line_Quantity; BETFNRestgInboundQuantity."Quantity to Receive")
                    {
                    }
                    column(Line_PrintQuantity; GetQty(BETFNRestgInboundQuantity))
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        Item_GT.Get("Item No.");
                        ItemCategory_GT.Get(Item_GT."Item Category Code");
                        BETFNColoursAssigned_GT.Get("Item No.", Colour);
                        //CALCFIELDS("Split Qty. for No. of Location");

                        LineDescription_G := Item_GT.Description;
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
                Location_LT: Record Location;
                BETFNCreateVrntsAndMore_LC: Codeunit "BET FN Create Vrnts And More";
            begin
                Location_LT.ChangeCompany(CompanyToUse_G);
                Location_LT.Get("From Location Code");
                //if Location_LT."Language Code" <> '' then
                //  CurrReport.LANGUAGE := Language_LT.GetLanguageID(Location_LT."Language Code");

                BETFNItemRestgHeader_GT.ChangeCompany(CompanyToUse_G);
                BETFNItemRestgHeader_GT.Get("Document No.");
                if not CurrReport.Preview and not "Scan Request Printed" then begin
                    "Scan Request Printed" := true;
                    Modify();
                end;

                BarcodeRestackingNo_G := BETFNCreateVrntsAndMore_LC.Code39("Sub Document No.");

                //SKUCalcAtDate_G := StrSubstNo(Text003_G,FORMAT(RestackingHeader_GT."Update outbound Qty. Date"));

                CalcFields("From Location Name", "To Location Name");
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
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(NoOfCopies; NoOfCopies_G)
                    {
                        BlankZero = true;
                        Caption = 'No. of Copies';
                        MinValue = 0;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the No. of Copies field';
                    }
                    field(PrintQty; PrintQty_G)
                    {
                        Caption = 'Print Quantities';
                        Editable = false;
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Print Quantities field';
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
        PrintQty_G := true;
    end;

    trigger OnPreReport()
    begin
        CompanyInformation_GT.Get();
        CompanyInformation_GT.CalcFields(Picture);
    end;

    var
        BETFNItemRestgHeader_GT: Record "BET FN Item Restg Header";
        CompanyInformation_GT: Record "Company Information";
        Item_GT: Record Item;
        ItemCategory_GT: Record "Item Category";
        BETFNColoursAssigned_GT: Record "BET FN Colours Assigned";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        BarcodeRestackingNo_G: Code[80];
        PrintQty_G: Boolean;
        NoOfCopies_G: Integer;
        NoOfLoops_G: Integer;
        CopyText_G: Text;
        CompanyToUse_G: Text;
        LineDescription_G: Text;
        SKUCalcAtDate_G: Text;
        Copy_Lbl: Label 'COPY';
        PageNo_Lbl: Label 'Page %1', Comment = '%1 = PageNo';
        ItemCat_Lbl: Label 'Item Category';
        ItemNo2_Lbl: Label 'Item No. 2';
        Colour_Lbl: Label 'Colour';
        Desc_Lbl: Label 'Description';
        Qty_Lbl: Label 'Quantity';
        Comment_Lbl: Label 'Comment';
        FinishedFromLetters_Lbl: Label 'Finished from (letters): _______________________';
        FinishedFromSignature_Lbl: Label 'Finished from (signature): ____________________';
        FinishedAt_Lbl: Label 'Finished at: ____________________';
        RestackingDoc_Lbl: Label 'Restacking Document';
        DocNo_Lbl: Label 'Document No.';
        StartDate_Lbl: Label 'Start Date:';
        EndDate_Lbl: Label 'End Date:';
        FromLoc_Lbl: Label 'From Location:';
        ToLoc_Lbl: Label 'To Location:';
        Company_Lbl: Label 'Company';
        PrintDate_Lbl: Label 'Print Date';
        PrintTime_Lbl: Label 'Print Time';
        PrintUser_Lbl: Label 'Print User';
        Size_Lbl: Label 'Size';
        TotalQty_Lbl: Label 'Total Quantity:';
        Of_Lbl: Label 'of';
        Complete_Lbl: Label 'complete';

    local procedure GetQty(BETFNItemRestgInboundQty_PT: Record "BET FN Item Restg Inbound Qty"): Text
    begin
        /*
        if not PrintQty_G then begin
          RestackingInboundQuantity_PT.CALCFIELDS("Split Qty. for No. of Location");
          if RestackingInboundQuantity_PT."Split Qty. for No. of Location" = 1 then
            Exit(Text029)
          else
            Exit(Text030);
        end else
          Exit(FORMAT(RestackingInboundQuantity_PT."Quantity to Receive"));
        */
        //if PrintQty_G then
        if BETFNItemRestgInboundQty_PT."Quantity to Receive (calc.)" <> BETFNItemRestgInboundQty_PT."Quantity to Receive" then
            exit(Format(BETFNItemRestgInboundQty_PT."Quantity to Receive"))
        else
            exit(Complete_Lbl);

    end;
}

