report 5079361 "Item Flow List"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ItemFlowList.rdlc';
    Caption = 'Item Flow List';

    dataset
    {
        dataitem(Item; Item)
        {
            CalcFields = "Purchases (Qty.)", "Sales (Qty.)", "Purchases (LCY)", "Sales (LCY)", Inventory, "Qty. on Purch. Order";
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Date Filter", "Location Filter", "Vendor No.", "Inventory Posting Group";
            column(as_Item_Flow_ListCaption; as_Item_Flow_ListCaptionLbl)
            {
            }
            column(Ordered_by_Absolute_Value__Rate_of_Inventory_Turnover_or_QuotaCaption; Ordered_by_Absolute_Value__Rate_of_Inventory_Turnover_or_QuotaCaptionLbl)
            {
            }
            column(Comparison_of_the_Sale_Value_of_the_ItemsCaption; Comparison_of_the_Sale_Value_of_the_ItemsCaptionLbl)
            {
            }
            column(Item_Flow_ListCaption; Item_Flow_ListCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Item_No_; "No.")
            {
            }

            trigger OnAfterGetRecord()
            var
                FashionStatistic_LT: Record "Fashion Statistic";
            begin
                Window_G.Update(1, "No.");
                i_G := i_G + 1;
                Window_G.Update(2, Round(i_G / Quantity_G * 10000, 1));
                if GetFilter("Date Filter") <> '' then
                    EndingDate_G := GetRangeMax("Date Filter")
                else
                    EndingDate_G := WorkDate();

                case Item_GT."Sorting Way" of
                    Item_GT."Sorting Way"::"Sale(LCY)":
                        Sorting := "Sales (LCY)";
                    Item_GT."Sorting Way"::"Sale(Quantity)":
                        Sorting := "Sales (Qty.)";
                    Item_GT."Sorting Way"::Quote:
                        if (Inventory + "Sales (Qty.)") > 0 then
                            Sorting := "Sales (Qty.)" / (Inventory + "Sales (Qty.)") * 100
                        else
                            Sorting := 0;
                    Item_GT."Sorting Way"::Inventory:
                        Sorting := Inventory;

                    Item_GT."Sorting Way"::LUG:
                        begin
                            Clear(AverageInventory_G);
                            Clear(ReceiptYear_G);
                            Clear(StartDate_G);
                            Clear(EndDate_G);
                            Clear(StartDate2_G);
                            Clear(EndDate2_G);
                            Clear(StartInventory_G);
                            Clear(Sale30D_G);
                            Clear(EndInventory_G);
                            if GetFilter("Date Filter") <> '' then
                                if GetRangeMax("Date Filter") <> 0D then
                                    EndDate_G := GetRangeMax("Date Filter")
                                else
                                    EndDate_G := WorkDate()
                            else
                                EndDate_G := WorkDate();
                            StartDate_G := CalcDate('<-CM-11M>', EndDate_G);
                            for Count_G := 1 to 12 do begin
                                StartDate2_G[Count_G] := StartDate_G;
                                if Count_G = 12 then
                                    EndDate2_G[Count_G] := EndDate_G
                                else
                                    EndDate2_G[Count_G] := CalcDate('<CM>', StartDate2_G[Count_G]);
                                StartDate_G := CalcDate('<+1M>', StartDate_G);
                                FashionStatistic_LT.Get();
                                FashionStatistic_LT.SetFilter(DateFT, Format(StartDate2_G[Count_G]));
                                FashionStatistic_LT.CalcFields("Inventory Value (Cost)");
                                StartInventory_G[Count_G] := FashionStatistic_LT."Inventory Value (Cost)";

                                FashionStatistic_LT.Get();
                                FashionStatistic_LT.SetFilter(DateFT, Format(StartDate2_G[Count_G]) + '..' + Format(EndDate2_G[Count_G]));
                                FashionStatistic_LT.CalcFields("Inventory Value (Cost)", "Sale Value (Cost)");
                                EndInventory_G[Count_G] := FashionStatistic_LT."Inventory Value (Cost)";
                                if Count_G = 12 then begin
                                    Factor_G := Date2DMY(CalcDate('<CM>', StartDate2_G[Count_G]), 1) / Date2DMY(EndDate2_G[Count_G], 1);
                                    Sale30D_G[Count_G] := FashionStatistic_LT."Sale Value (Cost)" * Factor_G;
                                end else
                                    Sale30D_G[Count_G] := FashionStatistic_LT."Sale Value (Cost)";
                            end;
                            for Count_G := 1 to 12 do begin
                                AverageInventory_G := AverageInventory_G + ((StartInventory_G[Count_G] + EndInventory_G[Count_G]) / 2);
                                ReceiptYear_G := ReceiptYear_G + Sale30D_G[Count_G];
                            end;
                            AverageInventory_G := AverageInventory_G / 12;
                            if AverageInventory_G <> 0 then
                                Sorting := Round(ReceiptYear_G / AverageInventory_G)
                            else
                                Sorting := 0;
                        end;
                end;
                Modify();
            end;

            trigger OnPreDataItem()
            var
                NoLbl: Label 'No. #1#####  @2@@@@@@@@@@@@@';
            begin
                LastFieldNo_G := FieldNo("No.");
                Window_G.Open(NoLbl);
                Quantity_G := Count();
                CompanyInformation_GT.Get();
                CompName_G := CompanyInformation_GT.Name;
                if Type_G = Type_G::Flops then
                    Sort_G := Sort_G::Lowest
                else
                    Sort_G := Sort_G::Highest;

                Clear(AverageInventoryTotal_G);
                Clear(ReceiptYearTotal_G);
            end;
        }
        dataitem(Item2; Item)
        {
            CalcFields = "Purchases (Qty.)", "Sales (Qty.)", "Purchases (LCY)", "Sales (LCY)", Inventory, "Qty. on Purch. Order";
            DataItemTableView = SORTING("No.");
            column(CompName_G; CompName_G)
            {
            }
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(FORMAT_Sort_G_________FORMAT_Item_GT__Sorting_Way__; Format(Sort_G) + ' ' + Format(Item_GT."Sorting Way"))
            {
            }
            column(USERID; UserId())
            {
            }
            column(Filter____Item_GETFILTERS; 'Filter: ' + Item.GetFilters())
            {
            }
            column(Item2__Sales__Qty___; "Sales (Qty.)")
            {
            }
            column(Item2_Inventory; Inventory)
            {
            }
            column(Quota_G; Quota_G)
            {
            }
            column(Item2__Purchases__Qty___; "Purchases (Qty.)")
            {
            }
            column(ROUND__Purchases__LCY___; Round("Purchases (LCY)"))
            {
                DecimalPlaces = 0 : 0;
            }
            column(LUG_G; LUG_G)
            {
            }
            column(Item2__Vendor_Item_No__; "Vendor Item No.")
            {
            }
            column(Item2__Vendor_No__; "Vendor No.")
            {
            }
            column(Item2__No__; "No.")
            {
            }
            column(Item2_Description; Description)
            {
            }
            column(Item2__Qty__on_Purch__Order_; "Qty. on Purch. Order")
            {
            }
            column(Span_G; Span_G)
            {
            }
            column(ROUND__Sales__LCY___; Round("Sales (LCY)"))
            {
                DecimalPlaces = 0 : 0;
            }
            column(Item2__Item_Category_Code_; "Item Category Code")
            {
            }
            column(ROUND__Purchases__LCY____Control30; Round("Purchases (LCY)"))
            {
                DecimalPlaces = 0 : 0;
            }
            column(Quota_G_Control31; Quota_G)
            {
            }
            column(Item2_Inventory_Control32; Inventory)
            {
            }
            column(ROUND__Sales__LCY____Control33; Round("Sales (LCY)"))
            {
                DecimalPlaces = 0 : 0;
            }
            column(Item2__Sales__Qty____Control34; "Sales (Qty.)")
            {
            }
            column(Item2__Purchases__Qty____Control35; "Purchases (Qty.)")
            {
            }
            column(MaxText_G; MaxText_G)
            {
            }
            column(LUG_G_Control50; LUG_G)
            {
            }
            column(Item2__Qty__on_Purch__Order__Control86; "Qty. on Purch. Order")
            {
            }
            column(Span_G_Control85; Span_G)
            {
            }
            column(Item_Flow_ListCaption_Control12; Item_Flow_ListCaption_Control12Lbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Sorted_by_Caption; Sorted_by_CaptionLbl)
            {
            }
            column(ItemCaption; ItemCaptionLbl)
            {
            }
            column(Purch__Qty_Caption; Purch__Qty_CaptionLbl)
            {
            }
            column(Purchases__LCY_Caption; Purchases__LCY_CaptionLbl)
            {
            }
            column(Sale_Qty_Caption; Sale_Qty_CaptionLbl)
            {
            }
            column(Sales_incl__VATCaption; Sales_incl__VATCaptionLbl)
            {
            }
            column(InventoryCaption; InventoryCaptionLbl)
            {
            }
            column(QuotaCaption; QuotaCaptionLbl)
            {
            }
            column(RITCaption; RITCaptionLbl)
            {
            }
            column(Vendor_Item_No_Caption; Vendor_Item_No_CaptionLbl)
            {
            }
            column(Vendor_No_Caption; Vendor_No_CaptionLbl)
            {
            }
            column(Item_CategoryCaption; Item_CategoryCaptionLbl)
            {
            }
            column(Item_Desc_Caption; Item_Desc_CaptionLbl)
            {
            }
            column(Qty__in_OrderCaption; Qty__in_OrderCaptionLbl)
            {
            }
            column(Sp___Caption; Sp___CaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            var
                FashionStatistic_LT: Record "Fashion Statistic";
                PrintMaxTxt: Label 'Print maximal:';
            begin
                Qty_G := Qty_G + 1;
                if (MaxQty_G > 0) and (Qty_G > MaxQty_G) then
                    CurrReport.Break();
                if MaxQty_G <> 0 then
                    MaxText_G := PrintMaxTxt + Format(MaxQty_G);

                FashionStatistic_LT.Reset();
                FashionStatistic_LT.Get();
                FashionStatistic_LT.SetFilter(ItemFT, "No.");
                FashionStatistic_LT.CalcFields("Sale Quantity", "Inventory Quantity", "Sale Value incl. VAT", "Sale Value (Cost)");
                if (FashionStatistic_LT."Inventory Quantity" + FashionStatistic_LT."Sale Quantity") > 0 then
                    Quota_G := FashionStatistic_LT."Sale Quantity"
                               / (FashionStatistic_LT."Inventory Quantity" + FashionStatistic_LT."Sale Quantity") * 100
                else
                    Quota_G := 0;

                if FashionStatistic_LT."Sale Value incl. VAT" <> 0 then
                    Span_G := Round((FashionStatistic_LT."Sale Value incl. VAT" - FashionStatistic_LT."Sale Value (Cost)")
                                    / FashionStatistic_LT."Sale Value incl. VAT" * 100)
                else
                    Span_G := 0;

                Clear(AverageInventory_G);
                Clear(ReceiptYear_G);
                Clear(StartDate_G);
                Clear(EndDate_G);
                Clear(StartDate2_G);
                Clear(EndDate2_G);
                Clear(StartInventory_G);
                Clear(Sale30D_G);
                Clear(EndInventory_G);
                if Item.GetFilter("Date Filter") <> '' then
                    if Item.GetRangeMax("Date Filter") <> 0D then
                        EndDate_G := Item.GetRangeMax("Date Filter")
                    else
                        EndDate_G := WorkDate()
                else
                    EndDate_G := WorkDate();
                StartDate_G := CalcDate('<-CM-11M>', EndDate_G);
                for Count_G := 1 to 12 do begin
                    StartDate2_G[Count_G] := StartDate_G;
                    if Count_G = 12 then
                        EndDate2_G[Count_G] := EndDate_G
                    else
                        EndDate2_G[Count_G] := CalcDate('<CM>', StartDate2_G[Count_G]);
                    StartDate_G := CalcDate('<+1M>', StartDate_G);

                    FashionStatistic_LT.SetFilter(DateFT, Format(StartDate2_G[Count_G]));
                    FashionStatistic_LT.CalcFields("Inventory Value (Cost)");
                    StartInventory_G[Count_G] := FashionStatistic_LT."Inventory Value (Cost)";

                    FashionStatistic_LT.SetFilter(DateFT, Format(StartDate2_G[Count_G]) + '..' + Format(EndDate2_G[Count_G]));
                    FashionStatistic_LT.CalcFields("Inventory Value (Cost)", "Sale Value (Cost)");
                    EndInventory_G[Count_G] := FashionStatistic_LT."Inventory Value (Cost)";
                    if Count_G = 12 then begin
                        Factor_G := Date2DMY(CalcDate('<CM>', StartDate2_G[Count_G]), 1) / Date2DMY(EndDate2_G[Count_G], 1);
                        Sale30D_G[Count_G] := FashionStatistic_LT."Sale Value (Cost)" * Factor_G;
                    end else
                        Sale30D_G[Count_G] := FashionStatistic_LT."Sale Value (Cost)";
                end;
                for Count_G := 1 to 12 do begin
                    AverageInventory_G := AverageInventory_G + ((StartInventory_G[Count_G] + EndInventory_G[Count_G]) / 2);
                    ReceiptYear_G := ReceiptYear_G + Sale30D_G[Count_G];
                end;
                AverageInventory_G := AverageInventory_G / 12;
                if AverageInventory_G <> 0 then
                    LUG_G := Round(ReceiptYear_G / AverageInventory_G)
                else
                    LUG_G := 0;
                AverageInventoryTotal_G := AverageInventoryTotal_G + AverageInventory_G;
                ReceiptYearTotal_G := ReceiptYearTotal_G + ReceiptYear_G;
            end;

            trigger OnPreDataItem()
            begin
                CopyFilters(Item);
                if Item_GT."Sorting Way" <> Item_GT."Sorting Way"::Item then
                    SetCurrentKey(Sorting)
                else
                    SetCurrentKey("No.");
                Ascending(Type_G = Type_G::Flops);
                Qty_G := 0;
                MaxText_G := '';

                // This method will be deprecated in a future update and we recommend that you do not use it.
                // CurrReport.CreateTotals(StartInventory_G, Sale30D_G, EndInventory_G, Span_G);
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
                    field("Sorting Way"; Item_GT."Sorting Way")
                    {
                        Caption = 'Sorted by';
                        OptionCaption = 'Item,Quota,Sale(LCY),Sale(Quantity),Inventory,LUG';
                    }
                    field("Max Qty."; MaxQty_G)
                    {
                        Caption = 'Max. numbers to print';
                    }
                    field("Type Col"; Type_G)
                    {
                        Caption = 'Type';
                        OptionCaption = 'Hits,Flops';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            Item_GT."Sorting Way" := Item_GT."Sorting Way"::"Sale(LCY)";
            MaxQty_G := 50;
        end;
    }

    labels
    {
    }

    var
        CompanyInformation_GT: Record "Company Information";
        Item_GT: Record Item;
        Window_G: Dialog;
        Sort_G: Option Lowest,Highest;
        Type_G: Option Hits,Flops;
        MaxText_G: Text[30];
        CompName_G: Text[30];
        StartInventory_G: array[15] of Decimal;
        EndInventory_G: array[15] of Decimal;
        AverageInventory_G: Decimal;
        AverageInventoryTotal_G: Decimal;
        Factor_G: Decimal;
        LUG_G: Decimal;
        Quota_G: Decimal;
        Span_G: Decimal;
        Sale30D_G: array[15] of Decimal;
        ReceiptYear_G: Decimal;
        ReceiptYearTotal_G: Decimal;
        Qty_G: Integer;
        Quantity_G: Integer;
        i_G: Integer;
        LastFieldNo_G: Integer;
        Count_G: Integer;
        MaxQty_G: Integer;
        EndDate_G: Date;
        EndDate2_G: array[15] of Date;
        EndingDate_G: Date;
        StartDate_G: Date;
        StartDate2_G: array[15] of Date;
        as_Item_Flow_ListCaptionLbl: Label 'as Item Flow List';
        Ordered_by_Absolute_Value__Rate_of_Inventory_Turnover_or_QuotaCaptionLbl: Label 'Ordered by Absolute Value, Rate of Inventory Turnover or Quota';
        Comparison_of_the_Sale_Value_of_the_ItemsCaptionLbl: Label 'Comparison of the Sale Value of the Items';
        Item_Flow_ListCaptionLbl: Label 'Item Flow List';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Item_Flow_ListCaption_Control12Lbl: Label 'Item Flow List';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Sorted_by_CaptionLbl: Label 'Sorted by:';
        ItemCaptionLbl: Label 'Item';
        Purch__Qty_CaptionLbl: Label 'Purch. Qty:';
        Purchases__LCY_CaptionLbl: Label 'Purchases (LCY)';
        Sale_Qty_CaptionLbl: Label 'Sale Qty.';
        Sales_incl__VATCaptionLbl: Label 'Sales incl. VAT';
        InventoryCaptionLbl: Label 'Inventory';
        QuotaCaptionLbl: Label 'Quota';
        RITCaptionLbl: Label 'RIT';
        Vendor_Item_No_CaptionLbl: Label 'Vendor Item No.';
        Vendor_No_CaptionLbl: Label 'Vendor No.';
        Item_CategoryCaptionLbl: Label 'Item Category';
        Item_Desc_CaptionLbl: Label 'Item Desc.';
        Qty__in_OrderCaptionLbl: Label 'Qty. in Order';
        Sp___CaptionLbl: Label 'Sp. %';
        TotalCaptionLbl: Label 'Total';
}

