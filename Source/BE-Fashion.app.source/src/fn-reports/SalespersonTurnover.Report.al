report 5079369 "Salesperson Turnover"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalespersonTurnover.rdlc';
    Caption = 'Salesperson Turnover';

    dataset
    {
        dataitem("Salesperson/Purchaser"; "Salesperson/Purchaser")
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Code", "Regular Branch", "Date Filter";
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(CompName_G; CompName_G)
            {
            }
            column(USERID; UserId())
            {
            }
            column(Salesperson_Purchaser__GETFILTERS; "Salesperson/Purchaser".GetFilters())
            {
            }
            column(Salesperson_Purchaser_Code; Code)
            {
            }
            column(Salesperson_Purchaser_Name; Name)
            {
            }
            column(TurnoverQuantity_G; TurnoverQuantity_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(TurnoverLCY_G; TurnoverLCY_G)
            {
            }
            column(TurnoverLCY_G___WareCostLCY_G; TurnoverLCY_G - WareCostLCY_G)
            {
            }
            column(TurnoverRessLCY_G; TurnoverRessLCY_G)
            {
            }
            column(TurnoverRessQuantity_G; TurnoverRessQuantity_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(DiscountPercent_G; DiscountPercent_G)
            {
            }
            column(DiscountLCY_G___TurnoverLCY_G; DiscountLCY_G + TurnoverLCY_G)
            {
            }
            column(DiscountLCY_G; DiscountLCY_G)
            {
            }
            column(TurnoverQuantity_G_Control1117300004; TurnoverQuantity_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(TurnoverLCY_G___WareCostLCY_G_Control1117300005; TurnoverLCY_G - WareCostLCY_G)
            {
            }
            column(TurnoverLCY_G_Control1117300009; TurnoverLCY_G)
            {
            }
            column(TurnoverRessLCY_G_Control1117300017; TurnoverRessLCY_G)
            {
            }
            column(TurnoverRessQuantity_G_Control1117300019; TurnoverRessQuantity_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(DiscountLCY_G_Control1117300011; DiscountLCY_G)
            {
            }
            column(DiscountLCY_G___TurnoverLCY_G_Control1117300020; DiscountLCY_G + TurnoverLCY_G)
            {
            }
            column(DiscountPercent_G_Control1117300030; DiscountPercent_G)
            {
            }
            column(Salesperson_ReportCaption; Salesperson_ReportCaptionLbl)
            {
            }
            column(Via_Comparison_with_the_manpower_you_can_evaluate___Caption; Via_Comparison_with_the_manpower_you_can_evaluate___CaptionLbl)
            {
            }
            column(Seperate_Display_of_the_ResourcesCaption; Seperate_Display_of_the_ResourcesCaptionLbl)
            {
            }
            column(Evaluate_Salesperson_Turnover_and_DiscountCaption; Evaluate_Salesperson_Turnover_and_DiscountCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Salesperson_ReportCaption_Control1; Salesperson_ReportCaption_Control1Lbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Salesperson_Purchaser_CodeCaption; FieldCaption(Code))
            {
            }
            column(Salesperson_Purchaser_NameCaption; FieldCaption(Name))
            {
            }
            column(Turnover_Qty_Caption; Turnover_Qty_CaptionLbl)
            {
            }
            column(Realized_TurnoverCaption; Realized_TurnoverCaptionLbl)
            {
            }
            column(Gross_ProfitCaption; Gross_ProfitCaptionLbl)
            {
            }
            column(Sales_Service_Qty_Caption; Sales_Service_Qty_CaptionLbl)
            {
            }
            column(Sales_Service_AmountCaption; Sales_Service_AmountCaptionLbl)
            {
            }
            column(Reduction_AmountCaption; Reduction_AmountCaptionLbl)
            {
            }
            column(Regular_TurnoverCaption; Regular_TurnoverCaptionLbl)
            {
            }
            column(Reduction__Caption; Reduction__CaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                FashStat_GT.Get();
                FashStat_GT.Reset();
                FashStat_GT.SetRange(FashStat_GT.PurchFT, "Salesperson/Purchaser".Code);
                "Salesperson/Purchaser".CopyFilter("Salesperson/Purchaser"."Date Filter", FashStat_GT.DateFT);

                FashStat_GT.CalcFields("Sale Quantity",
                                       "Sale Value incl. VAT",
                                       "Gross Discount",
                                       "Sale Res. (LCY)",
                                       "Sale Res. (Quantity)");

                TurnoverQuantity_G := FashStat_GT."Sale Quantity";
                TurnoverLCY_G := FashStat_GT."Sale Value incl. VAT";
                DiscountLCY_G := FashStat_GT."Gross Discount";
                TurnoverRessQuantity_G := FashStat_GT."Sale Res. (LCY)";
                TurnoverRessLCY_G := FashStat_GT."Sale Res. (Quantity)";

                DiscountPercent_G := 0;
                if (TurnoverLCY_G + DiscountLCY_G) <> 0 then
                    DiscountPercent_G := DiscountLCY_G / (TurnoverLCY_G + DiscountLCY_G) * 100;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
                CompName_G := CompanyInfo_GT.Name;
                LastFieldNo_G := FieldNo(Code);
                // CurrReport.CreateTotals(TurnoverQuantity_G, WareCostLCY_G, TurnoverLCY_G, TurnoverRessGrossLCY_G,
                // TurnoverRessLCY_G, TurnoverRessQuantity_G, DiscountLCY_G, TurnoverRessQuantity_G, TurnoverRessLCY_G);
            end;
        }
    }

    requestpage
    {

        layout
        {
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
        FashStat_GT: Record "Fashion Statistic";
        CompName_G: Text[30];
        LastFieldNo_G: Integer;
        TurnoverQuantity_G: Decimal;
        WareCostLCY_G: Decimal;
        TurnoverLCY_G: Decimal;
        TurnoverRessLCY_G: Decimal;
        TurnoverRessQuantity_G: Decimal;
        DiscountLCY_G: Decimal;
        DiscountPercent_G: Decimal;
        Salesperson_ReportCaptionLbl: Label 'Salesperson Report';
        Via_Comparison_with_the_manpower_you_can_evaluate___CaptionLbl: Label '(Via Comparison with the manpower you can evaluate .)';
        Seperate_Display_of_the_ResourcesCaptionLbl: Label 'Seperate Display of the Resources';
        Evaluate_Salesperson_Turnover_and_DiscountCaptionLbl: Label 'Evaluate Salesperson Turnover and Discount';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Salesperson_ReportCaption_Control1Lbl: Label 'Salesperson Report';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Turnover_Qty_CaptionLbl: Label 'Turnover Qty.';
        Realized_TurnoverCaptionLbl: Label 'Realized Turnover';
        Gross_ProfitCaptionLbl: Label 'Gross Profit';
        Sales_Service_Qty_CaptionLbl: Label 'Sales Service Qty.';
        Sales_Service_AmountCaptionLbl: Label 'Sales Service Amount';
        Reduction_AmountCaptionLbl: Label 'Reduction Amount';
        Regular_TurnoverCaptionLbl: Label 'Regular Turnover';
        Reduction__CaptionLbl: Label 'Reduction %';
        TotalCaptionLbl: Label 'Total';
}

