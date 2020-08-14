report 5079412 "Sales Orders To Ship Statistic"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesOrdersToShipStatistic.rdlc';
    Caption = 'Sales Orders To Ship Statistic';

    dataset
    {
        dataitem(PrintSOToShip; "Integer")
        {
            DataItemTableView = SORTING(Number);
            column(CompInfo_GT_Picture; CompInfo_GT.Picture)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(SOToShipStatTmp_GT__Sell_to_Customer_No__; SOToShipStatTmp_GTT."Sell-to Customer No.")
            {
            }
            column(Cust_GT_Name; Cust_GT.Name)
            {
            }
            column(SOToShipStatTmp_GT__Document_No__; SOToShipStatTmp_GTT."Document No.")
            {
            }
            column(SOToShipStatTmp_GT__Order_Amount_Total_; SOToShipStatTmp_GTT."Order Amount Total")
            {
            }
            column(SOToShipStatTmp_GT__Order_Quantity_Total_; SOToShipStatTmp_GTT."Order Quantity Total")
            {
                DecimalPlaces = 0 : 2;
            }
            column(SOToShipStatTmp_GT__Currency_Code_; SOToShipStatTmp_GTT."Currency Code")
            {
            }
            column(SOToShipStatTmp_GT__Order_Quantity_shipped_; SOToShipStatTmp_GTT."Order Quantity shipped")
            {
                DecimalPlaces = 0 : 2;
            }
            column(AmountShipped_G; AmountShipped_G)
            {
            }
            column(SOToShipStatTmp_GT__Order_Quantity_Outstanding_; SOToShipStatTmp_GTT."Order Quantity Outstanding")
            {
                DecimalPlaces = 0 : 2;
            }
            column(OrderAmountOutst_G; OrderAmountOutst_G)
            {
            }
            column(SOToShipStatTmp_GT__Quantity_in_Whs_Shipm__; SOToShipStatTmp_GTT."Quantity in Whs.Shipm.")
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
                    if SOToShipStatTmp_GTT.Find('-') then
                        FirstLineZeile_G := false
                    else
                        SOToShipStatTmp_GTT.Next(1);

                Cust_GT.Get(SOToShipStatTmp_GTT."Sell-to Customer No.");
                SumLineAmount();

                TotalQtyOrder_G := TotalQtyOrder_G + SOToShipStatTmp_GTT."Order Quantity Total";
                TotalQtyOutst_G := TotalQtyOutst_G + SOToShipStatTmp_GTT."Order Quantity Outstanding";
                TotalQtyAllocated_G := TotalQtyAllocated_G + SOToShipStatTmp_GTT."Quantity in Whs.Shipm.";
            end;

            trigger OnPreDataItem()
            begin
                SOToShipStatTmp_GTT.Reset();
                SOToShipStatTmp_GTT.SetCurrentKey("Sell-to Customer No.");
                SetRange(Number, 1, SOToShipStatTmp_GTT.Count());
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
        SOToShipStatTmp_GTT: Record "Sales Orders To Ship Statisti" temporary;
        Cust_GT: Record Customer;
        CompInfo_GT: Record "Company Information";
        GLSetup_GT: Record "General Ledger Setup";
        FirstLineZeile_G: Boolean;
        AmountShipped_G: Decimal;
        OrderAmountOutst_G: Decimal;
        OrderAmountAllocated_G: Decimal;
        TotalQtyOrder_G: Decimal;
        TotalQtyOutst_G: Decimal;
        TotalQtyAllocated_G: Decimal;
        Cust_No_CaptionLbl: Label 'Cust.No.';
        NameCaptionLbl: Label 'Name';
        SOToShipStatTmp_GT__Document_No__CaptionLbl: Label 'Document No.';
        Order_Amount_TotalCaptionLbl: Label 'Order Amount Total';
        Orderquantity_TotalCaptionLbl: Label 'Orderquantity Total';
        CurrencyCaptionLbl: Label 'Currency';
        Quantity_ShippedCaptionLbl: Label 'Quantity Shipped';
        Amount_shippedCaptionLbl: Label 'Amount shipped';
        Order_Quantity_Outst_CaptionLbl: Label 'Order Quantity Outst.';
        Order_Amount_Outst_CaptionLbl: Label 'Order Amount Outst.';
        Order_Quantity_allocatedCaptionLbl: Label 'Order Quantity allocated';
        Order_Amount_allocatedCaptionLbl: Label 'Order Amount allocated';
        TotalCaptionLbl: Label 'Total';

    [Scope('OnPrem')]
    procedure GetLinesToPrint(var SOToShipStatTmp_PT: Record "Sales Orders To Ship Statisti")
    begin
        if SOToShipStatTmp_PT.Find('-') then
            repeat
                SOToShipStatTmp_GTT.Init();
                SOToShipStatTmp_GTT.TransferFields(SOToShipStatTmp_PT);
                SOToShipStatTmp_GTT.Insert();
            until SOToShipStatTmp_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SumLineAmount()
    var
        SalesLine_LT: Record "Sales Line";
    begin
        Clear(OrderAmountOutst_G);
        Clear(AmountShipped_G);
        Clear(OrderAmountAllocated_G);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SOToShipStatTmp_GTT."Document Type");
        SalesLine_LT.SetRange("Document No.", SOToShipStatTmp_GTT."Document No.");
        if SalesLine_LT.Find('-') then
            repeat

                if SalesLine_LT.Quantity <> 0 then begin
                    SalesLine_LT.CalcFields("Outst. Qty. in Warehouse");
                    OrderAmountAllocated_G := OrderAmountAllocated_G +
                      ((SalesLine_LT."Line Amount" / SalesLine_LT.Quantity) * SalesLine_LT."Outst. Qty. in Warehouse");

                    AmountShipped_G := AmountShipped_G +
                                        (Round((SalesLine_LT."Line Amount" / SalesLine_LT.Quantity) * SalesLine_LT."Quantity Shipped"));
                end;

                OrderAmountOutst_G := OrderAmountOutst_G + SalesLine_LT."Outstanding Amount";

            until SalesLine_LT.Next() = 0;
    end;
}

