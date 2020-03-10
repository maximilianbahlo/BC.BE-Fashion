report 5079374 "Inventory Season and Location"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/InventorySeasonandLocation.rdlc';
    Caption = 'Inventory Season and Location';

    dataset
    {
        dataitem(Location; Location)
        {
            DataItemTableView = SORTING(Code);
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Date Filter", "Code";
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(GETFILTERS; GetFilters())
            {
            }
            column(USERID; UserId())
            {
            }
            column(Filiale______Code_________Name; 'Filiale: ' + Code + ' ' + Name)
            {
            }
            column(Inventory_per_Location_with_ageCaption; Inventory_per_Location_with_ageCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Location_Code; Code)
            {
            }
            dataitem(Season; Season)
            {
                DataItemTableView = SORTING(Code);
                column(Code____________Description; Code + '    ' + Description)
                {
                }
                column(QtyValue_G; QtyValue_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(PurchaseValue_G; PurchaseValue_G)
                {
                }
                column(SaleValue_G; SaleValue_G)
                {
                }
                column(SaleValue_G_Control1117300021; SaleValue_G)
                {
                }
                column(PurchaseValue_G_Control1117300018; PurchaseValue_G)
                {
                }
                column(QtyValue_G_Control1117300015; QtyValue_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(QuantityCaption; QuantityCaptionLbl)
                {
                }
                column(Purchase_CostCaption; Purchase_CostCaptionLbl)
                {
                }
                column(Gross_Sales_ValueCaption; Gross_Sales_ValueCaptionLbl)
                {
                }
                column(Total_LocationCaption; Total_LocationCaptionLbl)
                {
                }
                column(Season_Code; Code)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    FashionStatistic_GT.SetFilter(SeasonFT, Code);
                    FashionStatistic_GT.CalcFields("Inventory Quantity", "Inventory Value (Cost)");
                    QtyValue_G := FashionStatistic_GT."Inventory Quantity";
                    PurchaseValue_G := FashionStatistic_GT."Inventory Value (Cost)";

                    TotalQtyValue_G += QtyValue_G;
                    TotalPurchaseValue_G += PurchaseValue_G;
                    TotalSaleValue_G += SaleValue_G;
                end;

                trigger OnPreDataItem()
                begin
                    // CurrReport.CreateTotals(QtyValue_G, PurchaseValue_G, SaleValue_G);  use rdlc instead
                end;
            }

            trigger OnAfterGetRecord()
            begin
                FashionStatistic_GT.SetFilter(LocFT, Code);
            end;

            trigger OnPreDataItem()
            begin
                FashionStatistic_GT.Get();
                DateFilter_G := GetFilter("Date Filter");
                FashionStatistic_GT.SetFilter(FashionStatistic_GT.DateFT, DateFilter_G);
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
        FashionStatistic_GT: Record "Fashion Statistic";
        DateFilter_G: Text[30];
        QtyValue_G: Decimal;
        PurchaseValue_G: Decimal;
        SaleValue_G: Decimal;
        TotalQtyValue_G: Decimal;
        TotalPurchaseValue_G: Decimal;
        TotalSaleValue_G: Decimal;
        Inventory_per_Location_with_ageCaptionLbl: Label 'Inventory per Location with age';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        QuantityCaptionLbl: Label 'Quantity';
        Purchase_CostCaptionLbl: Label 'Purchase Cost';
        Gross_Sales_ValueCaptionLbl: Label 'Gross Sales Value';
        Total_LocationCaptionLbl: Label 'Total Location';
}

