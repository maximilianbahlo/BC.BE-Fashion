/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
report 5594080 "BET FN Inventory Valuation"
{
    // version FN,LB

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Inventory Valuation';
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = 'layout/BETFNInventoryValuation.rdlc';
    Extensible = true;
    Permissions = tabledata "Company Information" = r,
                      tabledata "Sales & Receivables Setup" = r,
                      tabledata "BET FN Inventory Val. Header" = r,
                      tabledata "BET FN Inventory Val. Line" = r;

    dataset
    {
        dataitem(Header; "BET FN Inventory Val. Header")
        {
            CalcFields = "Cost Amount Tot. (Act)", "Cost Amount Tot. (Exp)", "Total Depr. Amount (Exp.)", Inventory, "Total New Cost Amount", "Total Revaluation Amount", "Total Revaluation Quantity";
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Inventory Valuation';
            column(Head_PrintDateTime; Format(CurrentDateTime()))
            {
            }
            column(Head_UserID; UserId())
            {
            }
            column(CompanyInfo1Picture; CompanyInfo1_GT.Picture)
            {
            }
            column(CompanyInfo2Picture; CompanyInfo2_GT.Picture)
            {
            }
            column(CompanyInfo3Picture; CompanyInfo3_GT.Picture)
            {
            }
            column(ReportName; InvtValuation_Lbl)
            {
            }
            column(TotalLocation; TotalLocation_Lbl)
            {
            }
            column("Page"; Page_Lbl)
            {
            }
            column(Printed; PrintedAt_Lbl)
            {
            }
            column(SubTotal; Subtotal_Lbl)
            {
            }
            column(Total; Total_Lbl)
            {
            }
            column(Revaluation; Revaluation_Lbl)
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(Head_CopyText; CopyText_G)
                {
                }
                column(Head_CopyNo; Number)
                {
                }
                column(No_BETFNInventoryValHeader; Header."No.")
                {
                    IncludeCaption = true;
                }
                column(Description_BETFNInventoryValHeader; Header.Description)
                {
                    IncludeCaption = true;
                }
                column(Status_BETFNInventoryValHeader; Header.Status)
                {
                    IncludeCaption = true;
                }
                column(Status_Value; Format(Header.Status))
                {
                }
                column(AgingType_BETFNInventoryValHeader; Header."Aging Type")
                {
                    IncludeCaption = true;
                }
                column(AgingType_Value; Format(Header."Aging Type"))
                {
                }
                column(CreationDate_Caption; Header.FieldCaption("Creation Date"))
                {
                }
                column(CreationDate_BETFNInventoryValHeader; Format(Header."Creation Date", 0, 1))
                {
                }
                column(Createdby_BETFNInventoryValHeader; Header."Created by")
                {
                    IncludeCaption = true;
                }
                column(ReferenceSeason_BETFNInventoryValHeader; Header."Reference Season")
                {
                    IncludeCaption = true;
                }
                column(ReferenceDate_Caption; Header.FieldCaption("Reference Date"))
                {
                }
                column(ReferenceDate_BETFNInventoryValHeader; Format(Header."Reference Date", 0, 1))
                {
                }
                column(PostedbyDate_BETFNInventoryValHeader; Header."Posted by Date")
                {
                    IncludeCaption = true;
                }
                column(JournalTemplateName_BETFNInventoryValHeader; Header."Journal Template Name")
                {
                    IncludeCaption = true;
                }
                column(JournalBatchName_BETFNInventoryValHeader; Header."Journal Batch Name")
                {
                    IncludeCaption = true;
                }
                column(PostingDateReveluation_Caption; Header.FieldCaption("Posting Date Revaluation"))
                {
                }
                column(PostingDateRevaluation_BETFNInventoryValHeader; Format(Header."Posting Date Revaluation", 0, 1))
                {
                }
                column(JournalCreated_BETFNInventoryValHeader; Header."Journal Created")
                {
                    IncludeCaption = true;
                }
                column(RevaluationPosted_BETFNInventoryValHeader; Header."Revaluation Posted")
                {
                    IncludeCaption = true;
                }
                column(Inventory_Header; Header.Inventory)
                {
                }
                column(CostAmountTotAct_Header; Header."Cost Amount Tot. (Act)")
                {
                }
                column(CostAmountTotExp_Header; Header."Cost Amount Tot. (Exp)")
                {
                }
                column(TotalDepreciationAmountExp_Caption; TotalDepreciationAmountExp_Lbl)
                {
                }
                column(TotalDeprAmountExp_Header; Header."Total Depr. Amount (Exp.)")
                {
                }
                column(TotalRevaluationAmount_Header; Header."Total Revaluation Amount")
                {
                    IncludeCaption = true;
                }
                column(TotalRevaluationQuantity_Header; Header."Total Revaluation Quantity")
                {
                    IncludeCaption = true;
                }
                column(TotalNewCostAmount_Header; Header."Total New Cost Amount")
                {
                    IncludeCaption = true;
                }
                dataitem(Lines; "BET FN Inventory Val. Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = Header;
                    DataItemTableView = sorting("Document No.", "Line No.");
                    column(Location_BETFNInventoryValLine; Lines.Location)
                    {
                        IncludeCaption = true;
                    }
                    column(DocumentNo_Lines; Lines."Document No.")
                    {
                    }
                    column(LineNo_Lines; Lines."Line No.")
                    {
                    }
                    column(Item_Caption; Item_Lbl)
                    {
                    }
                    column(ItemNo_BETFNInventoryValLine; Lines."Item No.")
                    {
                        IncludeCaption = true;
                    }
                    column(Description_BETFNInventoryValLine; Lines.Description)
                    {
                        IncludeCaption = true;
                    }
                    column(Brand_BETFNInventoryValLine; Lines.Brand)
                    {
                        IncludeCaption = true;
                    }
                    column(Division_Caption; Division_Lbl)
                    {
                    }
                    column(Division_BETFNInventoryValLine; Lines.Division)
                    {
                        IncludeCaption = true;
                    }
                    column(MWG_Caption; MainWareGroup_Lbl)
                    {
                    }
                    column(MainWaregroup_BETFNInventoryValLine; Lines."Main Waregroup")
                    {
                        IncludeCaption = true;
                    }
                    column(ItemCategory_Caption; ItemCategory_Lbl)
                    {
                    }
                    column(ItemCategoryCode_BETFNInventoryValLine; Lines."Item Category Code")
                    {
                        IncludeCaption = true;
                    }
                    column(InventoryPostingGroup_BETFNInventoryValLine; Lines."Inventory Posting Group")
                    {
                        IncludeCaption = true;
                    }
                    column(MainWaregroupDescription_Lines; Lines."Main Waregroup Description")
                    {
                        IncludeCaption = true;
                    }
                    column(ColourDescription_Lines; Lines."Colour Description")
                    {
                        IncludeCaption = true;
                    }
                    column(CategoryDescription_Lines; Lines."Category Description")
                    {
                        IncludeCaption = true;
                    }
                    column(DivisionDescription_Lines; Lines."Division Description")
                    {
                        IncludeCaption = true;
                    }
                    column(Colour_BETFNInventoryValLine; Lines.Colour)
                    {
                        IncludeCaption = true;
                    }
                    column(SizeRun_BETFNInventoryValLine; Lines."Size Run")
                    {
                        IncludeCaption = true;
                    }
                    column(Size_BETFNInventoryValLine; Lines.Size)
                    {
                        IncludeCaption = true;
                    }
                    column(SequenceSize_Lines; Lines."Sequence Size")
                    {
                    }
                    column(Source_Caption; Source_Lbl)
                    {
                    }
                    column(SourceSeason_BETFNInventoryValLine; Lines."Source Season")
                    {
                        IncludeCaption = true;
                    }
                    column(LastReceiptDate_Lines; Format(Lines."Last Receipt Date", 0, 1))
                    {
                    }
                    column(FirstLastReceiptDate; FirstLastReceiptDate_G)
                    {
                    }
                    column(CalculatedAge_BETFNInventoryValLine; Lines."Calculated Age")
                    {
                        IncludeCaption = true;
                    }
                    column(Depreciation_Caption; Depreciation_Lbl)
                    {
                    }
                    column(Depreciation_BETFNInventoryValLine; Lines."Depreciation Pctg")
                    {
                        IncludeCaption = true;
                    }
                    column(UnitCost_Caption; UnitCost_Lbl)
                    {
                    }
                    column(InventoryValueperUnit_BETFNInventoryValLine; Lines."Inventory Value per Unit")
                    {
                        IncludeCaption = true;
                    }
                    column(Inventory_Caption; Inventory_Lbl)
                    {
                    }
                    column(Inventory_BETFNInventoryValLine; Lines.Inventory)
                    {
                        IncludeCaption = true;
                    }
                    column(InventoryAmount_Lbl; InventoryAmount_Lbl)
                    {
                    }
                    column(CostAmountTotAct_BETFNInventoryValLine; Lines."Cost Amount Tot. (Act)")
                    {
                        IncludeCaption = true;
                    }
                    column(CostAmountTotExp_BETFNInventoryValLine; Lines."Cost Amount Tot. (Exp)")
                    {
                        IncludeCaption = true;
                    }
                    column(DepreciationAmount_Caption; DepreciationAmount_Lbl)
                    {
                    }
                    column(DepreciationAmount_BETFNInventoryValLine; Lines."Depreciation Amount")
                    {
                        IncludeCaption = true;
                    }
                    column(RevaluationAmount_BETFNInventoryValLine; Lines."Revaluation Amount")
                    {
                        IncludeCaption = true;
                    }
                    column(RevaluationQuantity_BETFNInventoryValLine; Lines."Revaluation Quantity")
                    {
                        IncludeCaption = true;
                    }
                    column(NewTotalCostAmount_BETFNInventoryValLine; Lines."New Total Cost Amount")
                    {
                        IncludeCaption = true;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        FirstLastReceiptDate_G := '';
                        case Header."Aging Type" of
                            Header."Aging Type"::"First Receipt Date":
                                FirstLastReceiptDate_G := Format(Lines."First Receipt Date", 0, 1);
                            Header."Aging Type"::"Last Receipt Date":
                                FirstLastReceiptDate_G := Format(Lines."Last Receipt Date", 0, 1);
                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        if DepreciatedOnly_G then
                            SetRange(Lines."To Reduce", true);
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
                    field(DepreciatedOnly_G2; DepreciatedOnly_G)
                    {
                        Caption = 'Depreciated Only';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Depreciated Only.';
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

    trigger OnInitReport()
    begin
        SalesReceivablesSetup_GT.Get();
    end;

    trigger OnPreReport()
    begin
        FashionLayoutMgt_GC.SetLogoPosition(SalesReceivablesSetup_GT."Logo Position on Documents",
                                                                                CompanyInfo1_GT, CompanyInfo3_GT, CompanyInfo2_GT);
    end;

    var
        CompanyInfo1_GT: Record "Company Information";
        CompanyInfo2_GT: Record "Company Information";
        CompanyInfo3_GT: Record "Company Information";
        SalesReceivablesSetup_GT: Record "Sales & Receivables Setup";
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        DepreciatedOnly_G: Boolean;
        NoOfCopies_G: Integer;
        NoOfLoops_G: Integer;
        Copy_Lbl: Label 'COPY';
        Depreciation_Lbl: Label 'Depr. %';
        DepreciationAmount_Lbl: Label 'Depreciation Amount';
        Division_Lbl: Label 'Div.';
        Inventory_Lbl: Label 'Inventory';
        InventoryAmount_Lbl: Label 'Inv. Amt.';
        InvtValuation_Lbl: Label 'Inventory Valuation';
        Item_Lbl: Label 'Item';
        ItemCategory_Lbl: Label 'Item Cat.';
        MainWareGroup_Lbl: Label 'MWG';
        Page_Lbl: Label 'Page ';
        PrintedAt_Lbl: Label 'Printed at ';
        Revaluation_Lbl: Label 'Revaluation';
        Source_Lbl: Label 'Source';
        Subtotal_Lbl: Label 'Subtotal';
        Total_Lbl: Label 'Total';
        TotalDepreciationAmountExp_Lbl: Label 'Depreciation Amount (expected)';
        TotalLocation_Lbl: Label 'Total Location ';
        UnitCost_Lbl: Label 'Unit Cost';
        CopyText_G: Text;
        FirstLastReceiptDate_G: Text;
}

