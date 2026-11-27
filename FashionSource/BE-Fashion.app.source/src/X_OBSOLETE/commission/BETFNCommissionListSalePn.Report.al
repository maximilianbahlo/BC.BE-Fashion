/// <summary>
/// [commission]
/// Modules: 
/// </summary>
report 5079373 "BET FN Commission List SalePn"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    Extensible = true;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/CommissionListSalesperson.rdlc';

    Caption = 'Provision List Salesperson';
    Permissions = tabledata "Company Information" = r,
        tabledata "Item" = r,
        tabledata "Item Category" = r,
        tabledata "Salesperson/Purchaser" = r;

    dataset
    {
        dataitem("Salesperson/Purchaser"; "Salesperson/Purchaser")
        {
            DataItemTableView = sorting(Code);
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Code";
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(USERID; UserId())
            {
            }
            column(COPYSTR_DELCHR_CompanyInfo_GT__Post_Code_______________CompanyInfo_GT_City_1_30_; CopyStr(DelChr(CompanyInfo_GT."Post Code", '=', ' ') + ' ' + CompanyInfo_GT.City, 1, 30))
            {
            }
            column(CompanyInfo_GT_Address; CompanyInfo_GT.Address)
            {
            }
            column(CompanyInfo_GT_Name; CompanyInfo_GT.Name)
            {
            }
            column(Salesperson_Purchaser__GETFILTERS; "Salesperson/Purchaser".GetFilters())
            {
            }
            column(Value_Entry__GETFILTERS; "Value Entry".GetFilters())
            {
            }
            column(DELCHR_Code______________DELCHR__First_Name_______________Name; DelChr(Code, '>', ' ') + ' ' + DelChr("BET FN First Name", '>', ' ') + ' ' + Name)
            {
            }
            column(Salesperson_Commission_ListCaption; Salesperson_Commission_ListCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Detailed_list_of_the_salesCaption; Detailed_list_of_the_salesCaptionLbl)
            {
            }
            column(with_calculation_of_the_commission_Caption; with_calculation_of_the_commission_CaptionLbl)
            {
            }
            column(Here_on_commission_basis_gross_sales_Caption; Here_on_commission_basis_gross_sales_CaptionLbl)
            {
            }
            column(Salesperson_Commission_ListCaption_Control1; Salesperson_Commission_ListCaption_Control1Lbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Salesperson_Purchaser_Code; Code)
            {
            }
            dataitem("Value Entry"; "Value Entry")
            {
                DataItemLink = "Salespers./Purch. Code" = field(Code);
#pragma warning disable AL0254
                DataItemTableView = sorting("Salespers./Purch. Code") where("Item Ledger Entry Type" = const(Sale));
#pragma warning restore AL0254
                column(Value_Entry__Posting_Date_; "Posting Date")
                {
                }
                column(Value_Entry__Item_No__; "Item No.")
                {
                }
                column(Value_Entry_Colour; "BET FN Colour")
                {
                }
                column(Value_Entry__Size_Run_; "BET FN Size Run")
                {
                }
                column(Value_Entry_Size; "BET FN Size")
                {
                }
                column(Cost_Amount__Actual__; -"Cost Amount (Actual)")
                {
                }
                column(Invoiced_Quantity_; -"Invoiced Quantity")
                {
                }
                column(ProvBasis_G; ProvBasis_G)
                {
                }
                column(Value_Entry__Item_Category_Code_; "BET FN Item Category Code")
                {
                }
                column(ItemCat_GT__Retail_Trade_Commission___; ItemCat_GT."BET FN Retail Trade Comm Pctg")
                {
                    DecimalPlaces = 1 : 3;
                }
                column(ProvWert_G; ProvWert_G)
                {
                }
                column(Value_Entry__Serial_No__; "BET FN Serial No")
                {
                }
                column(Item_GT_Description; Item_GT.Description)
                {
                }
                column(ProvWert_G_Control22; ProvWert_G)
                {
                }
                column(DataItem9; 'Provision: ' + DelChr("Salesperson/Purchaser".Code, '>', ' ') + ' ' + DelChr("Salesperson/Purchaser"."BET FN First Name", '>', ' ') + ' ' + "Salesperson/Purchaser".Name)
                {
                }
                column(CommissionCaption; CommissionCaptionLbl)
                {
                }
                column(Comm__BaseCaption; Comm__BaseCaptionLbl)
                {
                }
                column(Qty_Caption; Qty_CaptionLbl)
                {
                }
                column(CostCaption; CostCaptionLbl)
                {
                }
                column(C_Caption; C_CaptionLbl)
                {
                }
                column(ICCaption; ICCaptionLbl)
                {
                }
                column(Ident_No_Caption; Ident_No_CaptionLbl)
                {
                }
                column(SizeCaption; SizeCaptionLbl)
                {
                }
                column(ColourCaption; ColourCaptionLbl)
                {
                }
                column(ItemCaption; ItemCaptionLbl)
                {
                }
                column(DateCaption; DateCaptionLbl)
                {
                }
                column(Loc_Caption; Loc_CaptionLbl)
                {
                }
                column(Value_Entry_Entry_No_; "Entry No.")
                {
                }
                column(Value_Entry_Salespers__Purch__Code; "Salespers./Purch. Code")
                {
                }

                trigger OnAfterGetRecord()
                var
                // Contact_LT: Record Contact;
                // Customer_LT: Record Customer;
                begin
                    ItemCat_GT.Get("BET FN Item Category Code");
                    if not Item_GT.Get("Item No.") then
                        Item_GT.Init();

                    // #todo "Source Type"::Contact musste entfernt werden
                    // if ("Source Type" = "Source Type"::Contact) then begin
                    //     if Contact_LT.Get("Source No.") then begin
                    //         if Contact_LT.Salesperson = true then
                    //             CurrReport.Skip();
                    //     end;
                    // end;
                    /*
                    if ("Source Type" = "Source Type" :: Customer) then begin
                      if Customer_LT.Get("Source No.") then begin
                        if Customer_LT.Salesperson = true then
                          CurrReport.SKIP;
                      end;
                    end;
                    */

                    ProvBasis_G := "BET FN Realized Gs Sales Amt";
                    ProvWert_G := Round(ProvBasis_G * ItemCat_GT."BET FN Retail Trade Comm Pctg" / 100);

                end;

                trigger OnPreDataItem()
                begin
                    // CurrReport.CreateTotals(ProvWert_G); use rdlc instead
                    SetFilter("Posting Date", "Salesperson/Purchaser".GetFilter("Salesperson/Purchaser"."Date Filter"));
                end;
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Only Sum"; OnlySum_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print only Totals?';
                        ToolTip = 'Specifies if only total will be printed.';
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
        CompanyInfo_GT: Record "Company Information";
        Item_GT: Record Item;
        ItemCat_GT: Record "Item Category";
        OnlySum_G: Boolean;
        ProvBasis_G: Decimal;
        ProvWert_G: Decimal;
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        C_CaptionLbl: Label 'C%';
        ColourCaptionLbl: Label 'Colour';
        Comm__BaseCaptionLbl: Label 'Comm. Base';
        CommissionCaptionLbl: Label 'Commission';
        CostCaptionLbl: Label 'Cost';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        DateCaptionLbl: Label 'Date';
        Detailed_list_of_the_salesCaptionLbl: Label 'Detailed list of the sales';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        Here_on_commission_basis_gross_sales_CaptionLbl: Label '(Here on commission basis gross sales)';
        ICCaptionLbl: Label 'IC';
        Ident_No_CaptionLbl: Label 'Ident No.';
        ItemCaptionLbl: Label 'Item';
        Loc_CaptionLbl: Label 'Loc.';
        Qty_CaptionLbl: Label 'Qty.';
        Salesperson_Commission_ListCaption_Control1Lbl: Label 'Salesperson Commission List';
        Salesperson_Commission_ListCaptionLbl: Label 'Salesperson Commission List';
        SizeCaptionLbl: Label 'Size';
        with_calculation_of_the_commission_CaptionLbl: Label 'with calculation of the commission.';
}

