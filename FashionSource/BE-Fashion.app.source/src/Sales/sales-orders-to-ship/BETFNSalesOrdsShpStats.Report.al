/// <summary>
/// [sales-orders-to-ship]
/// Modules: 
/// </summary>
report 5079412 "BET FN Sales Ords Shp Stats"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesOrdersToShipStatistic.rdlc';
    Caption = 'Sales Orders To Ship Statistic';
    Extensible = true;
    Permissions = tabledata "BET FN Sales Ords Shp Stats" = ri,
                      tabledata "Company Information" = r,
                      tabledata "Customer" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Sales Line" = r;

    dataset
    {
        dataitem(PrintSOToShip; "Integer")
        {
            DataItemTableView = sorting(Number);
            column(CompInfo_GT_Picture; CompInfo_GT.Picture)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(SOToShipStatTmp_GT__Sell_to_Customer_No__; TempSOToShipStat_GTT."Sell-to Customer No.")
            {
            }
            column(Cust_GT_Name; Cust_GT.Name)
            {
            }
            column(SOToShipStatTmp_GT__Document_No__; TempSOToShipStat_GTT."Document No.")
            {
            }
            column(SOToShipStatTmp_GT__Order_Amount_Total_; TempSOToShipStat_GTT."Order Amount Total")
            {
            }
            column(SOToShipStatTmp_GT__Order_Quantity_Total_; TempSOToShipStat_GTT."Order Quantity Total")
            {
                DecimalPlaces = 0 : 2;
            }
            column(SOToShipStatTmp_GT__Currency_Code_; TempSOToShipStat_GTT."Currency Code")
            {
            }
            column(SOToShipStatTmp_GT__Order_Quantity_shipped_; TempSOToShipStat_GTT."Order Quantity shipped")
            {
                DecimalPlaces = 0 : 2;
            }
            column(AmountShipped_G; AmountShipped_G)
            {
            }
            column(SOToShipStatTmp_GT__Order_Quantity_Outstanding_; TempSOToShipStat_GTT."Order Quantity Outstanding")
            {
                DecimalPlaces = 0 : 2;
            }
            column(OrderAmountOutst_G; OrderAmountOutst_G)
            {
            }
            column(SOToShipStatTmp_GT__Quantity_in_Whs_Shipm__; TempSOToShipStat_GTT."Quantity in Whs.Shipm.")
            {
                DecimalPlaces = 0 : 2;
            }
            column(OrderAmountAllocated_G; OrderAmountAllocated_G)
            {
            }
            column(TotalQtyOrder_G; TotalQtyOrder_G)
            {
                DecimalPlaces = 0 : 2;
            }
            column(TotalQtyOutst_G; TotalQtyOutst_G)
            {
                DecimalPlaces = 0 : 2;
            }
            column(TotalQtyAllocated_G; TotalQtyAllocated_G)
            {
                DecimalPlaces = 0 : 2;
            }
            column(Cust_No_Caption; Cust_No_CaptionLbl)
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(SOToShipStatTmp_GT__Document_No__Caption; SOToShipStatTmp_GT__Document_No__CaptionLbl)
            {
            }
            column(Order_Amount_TotalCaption; Order_Amount_TotalCaptionLbl)
            {
            }
            column(Orderquantity_TotalCaption; Orderquantity_TotalCaptionLbl)
            {
            }
            column(CurrencyCaption; CurrencyCaptionLbl)
            {
            }
            column(Quantity_ShippedCaption; Quantity_ShippedCaptionLbl)
            {
            }
            column(Amount_shippedCaption; Amount_shippedCaptionLbl)
            {
            }
            column(Order_Quantity_Outst_Caption; Order_Quantity_Outst_CaptionLbl)
            {
            }
            column(Order_Amount_Outst_Caption; Order_Amount_Outst_CaptionLbl)
            {
            }
            column(Order_Quantity_allocatedCaption; Order_Quantity_allocatedCaptionLbl)
            {
            }
            column(Order_Amount_allocatedCaption; Order_Amount_allocatedCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(PrintSOToShip_Number; Number)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if FirstLineZeile_G then
                    if TempSOToShipStat_GTT.Find('-') then
                        FirstLineZeile_G := false
                    else
                        TempSOToShipStat_GTT.Next(1);

                Cust_GT.Get(TempSOToShipStat_GTT."Sell-to Customer No.");
                SumLineAmount();

                TotalQtyOrder_G := TotalQtyOrder_G + TempSOToShipStat_GTT."Order Quantity Total";
                TotalQtyOutst_G := TotalQtyOutst_G + TempSOToShipStat_GTT."Order Quantity Outstanding";
                TotalQtyAllocated_G := TotalQtyAllocated_G + TempSOToShipStat_GTT."Quantity in Whs.Shipm.";
            end;

            trigger OnPreDataItem()
            begin
                TempSOToShipStat_GTT.Reset();
                TempSOToShipStat_GTT.SetCurrentKey("Sell-to Customer No.");
                SetRange(Number, 1, TempSOToShipStat_GTT.Count());
                FirstLineZeile_G := true;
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

    trigger OnPreReport()
    begin
        CompInfo_GT.Get();
        CompInfo_GT.CalcFields(Picture);

        GLSetup_GT.Get();
    end;

    var
        TempSOToShipStat_GTT: Record "BET FN Sales Ords Shp Stats" temporary;
        CompInfo_GT: Record "Company Information";
        Cust_GT: Record Customer;
        GLSetup_GT: Record "General Ledger Setup";
        FirstLineZeile_G: Boolean;
        AmountShipped_G: Decimal;
        OrderAmountAllocated_G: Decimal;
        OrderAmountOutst_G: Decimal;
        TotalQtyAllocated_G: Decimal;
        TotalQtyOrder_G: Decimal;
        TotalQtyOutst_G: Decimal;
        Amount_shippedCaptionLbl: Label 'Amount shipped';
        CurrencyCaptionLbl: Label 'Currency';
        Cust_No_CaptionLbl: Label 'Cust.No.';
        NameCaptionLbl: Label 'Name';
        Order_Amount_allocatedCaptionLbl: Label 'Order Amount allocated';
        Order_Amount_Outst_CaptionLbl: Label 'Order Amount Outst.';
        Order_Amount_TotalCaptionLbl: Label 'Order Amount Total';
        Order_Quantity_allocatedCaptionLbl: Label 'Order Quantity allocated';
        Order_Quantity_Outst_CaptionLbl: Label 'Order Quantity Outst.';
        Orderquantity_TotalCaptionLbl: Label 'Orderquantity Total';
        Quantity_ShippedCaptionLbl: Label 'Quantity Shipped';
        SOToShipStatTmp_GT__Document_No__CaptionLbl: Label 'Document No.';
        TotalCaptionLbl: Label 'Total';

    procedure GetLinesToPrint(var SOToShipStatTmp_PT: Record "BET FN Sales Ords Shp Stats")
    begin
        if SOToShipStatTmp_PT.Find('-') then
            repeat
                TempSOToShipStat_GTT.Init();
                TempSOToShipStat_GTT.TransferFields(SOToShipStatTmp_PT);
                TempSOToShipStat_GTT.Insert();
            until SOToShipStatTmp_PT.Next() = 0;
    end;

    procedure SumLineAmount()
    var
        SalesLine_LT: Record "Sales Line";
    begin
        Clear(OrderAmountOutst_G);
        Clear(AmountShipped_G);
        Clear(OrderAmountAllocated_G);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", TempSOToShipStat_GTT."Document Type");
        SalesLine_LT.SetRange("Document No.", TempSOToShipStat_GTT."Document No.");
        if SalesLine_LT.Find('-') then
            repeat

                if SalesLine_LT.Quantity <> 0 then begin
                    SalesLine_LT.CalcFields("Whse. Outstanding Qty.");
                    OrderAmountAllocated_G := OrderAmountAllocated_G +
                      ((SalesLine_LT."Line Amount" / SalesLine_LT.Quantity) * SalesLine_LT."Whse. Outstanding Qty.");

                    AmountShipped_G := AmountShipped_G +
                                        (Round((SalesLine_LT."Line Amount" / SalesLine_LT.Quantity) * SalesLine_LT."Quantity Shipped"));
                end;

                OrderAmountOutst_G := OrderAmountOutst_G + SalesLine_LT."Outstanding Amount";

            until SalesLine_LT.Next() = 0;
    end;
}

