report 5079388 "Sales Zone Turnover"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesZoneTurnover.rdlc';
    Caption = 'Sales Zone Turnover';

    dataset
    {
        dataitem(Location; Location)
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Code", "Date Filter";
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(USERID; UserId())
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(GETFILTERS; GetFilters())
            {
            }
            column(Location_Code; Code)
            {
            }
            column(Location_Name; Name)
            {
            }
            column(Location_Name_Control1117300006; Name)
            {
            }
            column(Location_Code_Control1117300007; Code)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Sales_Zone_TurnoverCaption; Sales_Zone_TurnoverCaptionLbl)
            {
            }
            dataitem("Sales Zone"; "Sales Zone")
            {
                CalcFields = "Sales Area";
                DataItemLink = "Location Filter" = FIELD(Code);
                DataItemTableView = SORTING(Code);
                PrintOnlyIfDetail = true;
                RequestFilterFields = "Code";
                column(Sales_Zone_Code; Code)
                {
                }
                column(Sales_Zone_Description; Description)
                {
                }
                column(Sales_Zone__Area_Type_; "Area Type")
                {
                }
                column(Sales_Zone_Brand; Brand)
                {
                }
                column(Sales_Zone__Sales_Area_; "Sales Area")
                {
                    DecimalPlaces = 0 : 0;
                }
                column(ZoneTurnover_G; ZoneTurnover_G)
                {
                }
                column(ZoneTurnoverPerM_G; ZoneTurnoverPerM_G)
                {
                }
                column(qmCaption; qmCaptionLbl)
                {
                }
                column(TurnoverCaption; TurnoverCaptionLbl)
                {
                }
                column(Turnover_per_qmCaption; Turnover_per_qmCaptionLbl)
                {
                }
                column(Area_TypeCaption; Area_TypeCaptionLbl)
                {
                }
                column(Sales_ZoneCaption; Sales_ZoneCaptionLbl)
                {
                }
                column(Sales_Zone_Location_Filter; "Location Filter")
                {
                }
                dataitem("Sales Area"; "Sales Area")
                {
                    DataItemTableView = SORTING("Area Code", "Location Code", "Start Date", Type, Code);
                    RequestFilterFields = Type, "Code";
                    column(Sales_Area__Area_Code_; "Area Code")
                    {
                    }
                    column(Sales_Area__Start_Date_; "Start Date")
                    {
                    }
                    column(Sales_Area_Type; Type)
                    {
                    }
                    column(Sales_Area_Code; Code)
                    {
                    }
                    column(Sales_Area_Description; Description)
                    {
                    }
                    column(Sales_Area_Area; Area)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(Sales_Area__Location_Code_; "Location Code")
                    {
                    }
                    column(AreaTurnover_G; AreaTurnover_G)
                    {
                    }
                    column(AreaTurnoverPerM_G; AreaTurnoverPerM_G)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        case Type of
                            Type::Division:
                                FashStatistic_GT.SetRange(DivisFT, Code);
                            Type::"Main Waregroup":
                                FashStatistic_GT.SetRange(MainWGFT, Code);
                            Type::"Item Category":
                                FashStatistic_GT.SetRange(ItemCatFT, Code);
                        end;
                        FashStatistic_GT.CalcFields("Sale Value incl. VAT");
                        AreaTurnover_G := FashStatistic_GT."Sale Value incl. VAT";
                        if Area = 0 then
                            AreaTurnoverPerM_G := 0
                        else
                            AreaTurnoverPerM_G := Round(AreaTurnover_G / Area);
                    end;

                    trigger OnPreDataItem()
                    begin
                        SetRange("Location Code", Location.Code);
                        SetRange("Area Code", "Sales Zone".Code);
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    FashStatistic_GT.Reset();
                    FashStatistic_GT.Get();
                    Location.CopyFilter("Date Filter", FashStatistic_GT.DateFT);
                    FashStatistic_GT.SetRange(LocFT, Location.Code);
                    FashStatistic_GT.SetRange(SalesZoneFT, Code);
                    FashStatistic_GT.CalcFields("Sale Value incl. VAT");
                    ZoneTurnover_G := FashStatistic_GT."Sale Value incl. VAT";
                    if "Sales Area" = 0 then
                        ZoneTurnoverPerM_G := 0
                    else
                        ZoneTurnoverPerM_G := Round(ZoneTurnover_G / "Sales Area");
                    AreaTurnover_G := 0;
                    AreaTurnoverPerM_G := 0;
                end;
            }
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
        FashStatistic_GT: Record "Fashion Statistic";
        ZoneTurnover_G: Decimal;
        AreaTurnover_G: Decimal;
        ZoneTurnoverPerM_G: Decimal;
        AreaTurnoverPerM_G: Decimal;
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Sales_Zone_TurnoverCaptionLbl: Label 'Sales Zone Turnover';
        qmCaptionLbl: Label 'qm';
        TurnoverCaptionLbl: Label 'Turnover';
        Turnover_per_qmCaptionLbl: Label 'Turnover per qm';
        Area_TypeCaptionLbl: Label 'Area Type';
        Sales_ZoneCaptionLbl: Label 'Sales Zone';
}

