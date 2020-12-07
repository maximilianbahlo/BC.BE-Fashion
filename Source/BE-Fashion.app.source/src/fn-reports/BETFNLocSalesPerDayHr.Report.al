/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079368 "BET FN Loc Sales Per Day Hr"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/LocationSalesperDayHour.rdlc';
    Caption = 'Location Sales per Day and Hour';

    dataset
    {
        dataitem(Location; Location)
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Code";
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(CompanyInfo_GT_Name; CompanyInfo_GT.Name)
            {
            }
            column(SaleAmount_G_12_; SaleAmount_G[12])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_11_; SaleAmount_G[11])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_10_; SaleAmount_G[10])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_9_; SaleAmount_G[9])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__1__1_; SaleAmountDay_G[12] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__1__1_; SaleAmountDay_G[11] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__1__1_; SaleAmountDay_G[10] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__1__1_; SaleAmountDay_G[9] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_8_; SaleAmount_G[8])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_7_; SaleAmount_G[7])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__1__2_; SaleAmountDay_G[11] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__1__2_; SaleAmountDay_G[12] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__1__2_; SaleAmountDay_G[10] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__1__2_; SaleAmountDay_G[9] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__1__1_; SaleAmountDay_G[8] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__1__2_; SaleAmountDay_G[8] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__1__1_; SaleAmountDay_G[7] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__1__2_; SaleAmountDay_G[7] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_6_; SaleAmount_G[6])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_5_; SaleAmount_G[5])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__2__1_; SaleAmountDay_G[8] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__2__1_; SaleAmountDay_G[9] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__2__1_; SaleAmountDay_G[10] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__2__1_; SaleAmountDay_G[11] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__2__1_; SaleAmountDay_G[12] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__2__1_; SaleAmountDay_G[7] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__1__1_; SaleAmountDay_G[6] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__2__1_; SaleAmountDay_G[6] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__1__2_; SaleAmountDay_G[6] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__1__1_; SaleAmountDay_G[5] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__2__1_; SaleAmountDay_G[5] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__1__2_; SaleAmountDay_G[5] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_4_; SaleAmount_G[4])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__2__2_; SaleAmountDay_G[5] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__2__2_; SaleAmountDay_G[6] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__2__2_; SaleAmountDay_G[7] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__2__2_; SaleAmountDay_G[8] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__2__2_; SaleAmountDay_G[9] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__2__2_; SaleAmountDay_G[10] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__2__2_; SaleAmountDay_G[11] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__2__2_; SaleAmountDay_G[12] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__1__1_; SaleAmountDay_G[4] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__2__1_; SaleAmountDay_G[4] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__1__2_; SaleAmountDay_G[4] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__2__2_; SaleAmountDay_G[4] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_3_; SaleAmount_G[3])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__1__1_; SaleAmountDay_G[3] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__2__1_; SaleAmountDay_G[3] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__1__2_; SaleAmountDay_G[3] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__2__2_; SaleAmountDay_G[3] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_2_; SaleAmount_G[2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__1__1_; SaleAmountDay_G[2] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__2__1_; SaleAmountDay_G[2] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__1__2_; SaleAmountDay_G[2] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__2__2_; SaleAmountDay_G[2] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmount_G_1_; SaleAmount_G[1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__3__1_; SaleAmountDay_G[3] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__3__1_; SaleAmountDay_G[4] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__3__1_; SaleAmountDay_G[5] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__3__1_; SaleAmountDay_G[6] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__3__1_; SaleAmountDay_G[7] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__3__1_; SaleAmountDay_G[8] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__3__1_; SaleAmountDay_G[9] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__3__1_; SaleAmountDay_G[10] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__3__1_; SaleAmountDay_G[11] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__3__1_; SaleAmountDay_G[12] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__3__1_; SaleAmountDay_G[2] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__1__1_; SaleAmountDay_G[1] [1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__2__1_; SaleAmountDay_G[1] [2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__3__1_; SaleAmountDay_G[1] [3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__1__2_; SaleAmountDay_G[1] [1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__2__2_; SaleAmountDay_G[1] [2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(Total_G; Total_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_1__1_; DayTotal_G[1] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_2__1_; DayTotal_G[2] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_3__1_; DayTotal_G[3] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_1__2_; DayTotal_G[1] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_2__2_; DayTotal_G[2] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__3__2_; SaleAmountDay_G[1] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__3__2_; SaleAmountDay_G[2] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__3__2_; SaleAmountDay_G[3] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__3__2_; SaleAmountDay_G[4] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__3__2_; SaleAmountDay_G[5] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__3__2_; SaleAmountDay_G[6] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__3__2_; SaleAmountDay_G[7] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__3__2_; SaleAmountDay_G[8] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__3__2_; SaleAmountDay_G[9] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__3__2_; SaleAmountDay_G[10] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__3__2_; SaleAmountDay_G[11] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__3__2_; SaleAmountDay_G[12] [3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_3__2_; DayTotal_G[3] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_4__1_; DayTotal_G[4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__4__1_; SaleAmountDay_G[1] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__4__1_; SaleAmountDay_G[2] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__4__1_; SaleAmountDay_G[3] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__4__1_; SaleAmountDay_G[4] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__4__1_; SaleAmountDay_G[5] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__4__1_; SaleAmountDay_G[6] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__4__1_; SaleAmountDay_G[7] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__4__1_; SaleAmountDay_G[8] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__4__1_; SaleAmountDay_G[9] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__4__1_; SaleAmountDay_G[10] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__4__1_; SaleAmountDay_G[11] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__4__1_; SaleAmountDay_G[12] [4] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_4__2_; DayTotal_G[4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__4__2_; SaleAmountDay_G[1] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__4__2_; SaleAmountDay_G[2] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__4__2_; SaleAmountDay_G[3] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__4__2_; SaleAmountDay_G[4] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__4__2_; SaleAmountDay_G[5] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__4__2_; SaleAmountDay_G[6] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__4__2_; SaleAmountDay_G[7] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__4__2_; SaleAmountDay_G[8] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__4__2_; SaleAmountDay_G[9] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__4__2_; SaleAmountDay_G[10] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__4__2_; SaleAmountDay_G[11] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__4__2_; SaleAmountDay_G[12] [4] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_5__1_; DayTotal_G[5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__5__1_; SaleAmountDay_G[1] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__5__1_; SaleAmountDay_G[2] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__5__1_; SaleAmountDay_G[3] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__5__1_; SaleAmountDay_G[4] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__5__1_; SaleAmountDay_G[5] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__5__1_; SaleAmountDay_G[6] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__5__1_; SaleAmountDay_G[7] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__5__1_; SaleAmountDay_G[8] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__5__1_; SaleAmountDay_G[9] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__5__1_; SaleAmountDay_G[10] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__5__1_; SaleAmountDay_G[11] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__5__1_; SaleAmountDay_G[12] [5] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_5__2_; DayTotal_G[5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__5__2_; SaleAmountDay_G[1] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__5__2_; SaleAmountDay_G[2] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__5__2_; SaleAmountDay_G[3] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__5__2_; SaleAmountDay_G[4] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__5__2_; SaleAmountDay_G[5] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__5__2_; SaleAmountDay_G[6] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__5__2_; SaleAmountDay_G[7] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__5__2_; SaleAmountDay_G[8] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__5__2_; SaleAmountDay_G[9] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__5__2_; SaleAmountDay_G[10] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__5__2_; SaleAmountDay_G[11] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__5__2_; SaleAmountDay_G[12] [5] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_6__1_; DayTotal_G[6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__6__1_; SaleAmountDay_G[1] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__6__1_; SaleAmountDay_G[2] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__6__1_; SaleAmountDay_G[3] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__6__1_; SaleAmountDay_G[4] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__6__1_; SaleAmountDay_G[5] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__6__1_; SaleAmountDay_G[6] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__6__1_; SaleAmountDay_G[7] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__6__1_; SaleAmountDay_G[8] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__6__1_; SaleAmountDay_G[9] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__6__1_; SaleAmountDay_G[10] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__6__1_; SaleAmountDay_G[11] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__6__1_; SaleAmountDay_G[12] [6] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_6__2_; DayTotal_G[6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__6__2_; SaleAmountDay_G[1] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__6__2_; SaleAmountDay_G[2] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__6__2_; SaleAmountDay_G[3] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__6__2_; SaleAmountDay_G[4] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__6__2_; SaleAmountDay_G[5] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__6__2_; SaleAmountDay_G[6] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__6__2_; SaleAmountDay_G[7] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__6__2_; SaleAmountDay_G[8] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__6__2_; SaleAmountDay_G[9] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__6__2_; SaleAmountDay_G[10] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__6__2_; SaleAmountDay_G[11] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__6__2_; SaleAmountDay_G[12] [6] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_7__1_; DayTotal_G[7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__7__1_; SaleAmountDay_G[1] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__7__1_; SaleAmountDay_G[2] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__7__1_; SaleAmountDay_G[3] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__7__1_; SaleAmountDay_G[4] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__7__1_; SaleAmountDay_G[5] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__7__1_; SaleAmountDay_G[6] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__7__1_; SaleAmountDay_G[7] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__7__1_; SaleAmountDay_G[8] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__7__1_; SaleAmountDay_G[9] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__7__1_; SaleAmountDay_G[10] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__7__1_; SaleAmountDay_G[11] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__7__1_; SaleAmountDay_G[12] [7] [1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(DayTotal_G_7__2_; DayTotal_G[7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_1__7__2_; SaleAmountDay_G[1] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_2__7__2_; SaleAmountDay_G[2] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_3__7__2_; SaleAmountDay_G[3] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_4__7__2_; SaleAmountDay_G[4] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_5__7__2_; SaleAmountDay_G[5] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_6__7__2_; SaleAmountDay_G[6] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_7__7__2_; SaleAmountDay_G[7] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_8__7__2_; SaleAmountDay_G[8] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_9__7__2_; SaleAmountDay_G[9] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_10__7__2_; SaleAmountDay_G[10] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_11__7__2_; SaleAmountDay_G[11] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(SaleAmountDay_G_12__7__2_; SaleAmountDay_G[12] [7] [2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(Filter_____Value_Entry__GETFILTERS; 'Filter: ' + "Value Entry".GetFilters())
            {
            }
            column(Location_Report__Gross_Sales_Amount_per_HourCaption; Location_Report__Gross_Sales_Amount_per_HourCaptionLbl)
            {
            }
            column(Via_comparison_with_manpower_you_can_evaluate___Caption; Via_comparison_with_manpower_you_can_evaluate___CaptionLbl)
            {
            }
            column(can_be_analyzed_about_any_period_Caption; can_be_analyzed_about_any_period_CaptionLbl)
            {
            }
            column(Evaluate_the_Gross_Sales_Amount_related_to_the_Days_of_the_WeekCaption; Evaluate_the_Gross_Sales_Amount_related_to_the_Days_of_the_WeekCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Location_Report__Gross_Sales_Amount_per_HourCaption_Control1; Location_Report__Gross_Sales_Amount_per_HourCaption_Control1Lbl)
            {
            }
            column(LocationCaption; LocationCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(V9_00Caption; V9_00CaptionLbl)
            {
            }
            column(V10_00Caption; V10_00CaptionLbl)
            {
            }
            column(V11_00Caption; V11_00CaptionLbl)
            {
            }
            column(V12_00Caption; V12_00CaptionLbl)
            {
            }
            column(V13_00Caption; V13_00CaptionLbl)
            {
            }
            column(V14_00Caption; V14_00CaptionLbl)
            {
            }
            column(V15_00Caption; V15_00CaptionLbl)
            {
            }
            column(V16_00Caption; V16_00CaptionLbl)
            {
            }
            column(V17_00Caption; V17_00CaptionLbl)
            {
            }
            column(V18_00Caption; V18_00CaptionLbl)
            {
            }
            column(V19_00Caption; V19_00CaptionLbl)
            {
            }
            column(V19_00___Caption; V19_00___CaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(TotalCaption_Control49; TotalCaption_Control49Lbl)
            {
            }
            column(MondayCaption; MondayCaptionLbl)
            {
            }
            column(TuesdayCaption; TuesdayCaptionLbl)
            {
            }
            column(WednesdayCaption; WednesdayCaptionLbl)
            {
            }
            column(ThursdayCaption; ThursdayCaptionLbl)
            {
            }
            column(FridayCaption; FridayCaptionLbl)
            {
            }
            column(SaturdayCaption; SaturdayCaptionLbl)
            {
            }
            column(SundayCaption; SundayCaptionLbl)
            {
            }
            column(EmptyStringCaption; EmptyStringCaptionLbl)
            {
            }
            column(EmptyStringCaption_Control301; EmptyStringCaption_Control301Lbl)
            {
            }
            column(EmptyStringCaption_Control396; EmptyStringCaption_Control396Lbl)
            {
            }
            column(EmptyStringCaption_Control397; EmptyStringCaption_Control397Lbl)
            {
            }
            column(EmptyStringCaption_Control398; EmptyStringCaption_Control398Lbl)
            {
            }
            column(EmptyStringCaption_Control430; EmptyStringCaption_Control430Lbl)
            {
            }
            column(EmptyStringCaption_Control462; EmptyStringCaption_Control462Lbl)
            {
            }
            column(Location_Code; Code)
            {
            }
            dataitem("Value Entry"; "Value Entry")
            {
                DataItemLink = "Location Code" = FIELD(Code);
                DataItemTableView = SORTING("Location Code", "BET FN Item Category Code", "BET FN Brand", "Item Ledger Entry Type", "Entry Type", "BET FN Physical Inventory", "Source Type", "Source No.", "BET FN Purchase Type", "Posting Date") WHERE("Item Ledger Entry Type" = CONST(Sale));
                RequestFilterFields = "Item No.", "Posting Date";
                column(SaleAmountDay_G_1__1__1__Control26; SaleAmountDay_G[1] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_1__1__Control25; DayTotal_G[1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_10__Control3; SaleAmount_G[10])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_9__Control77; SaleAmount_G[9])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_7__Control78; SaleAmount_G[7])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_8__Control79; SaleAmount_G[8])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_6__Control80; SaleAmount_G[6])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_4__Control81; SaleAmount_G[4])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_5__Control82; SaleAmount_G[5])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_3__Control83; SaleAmount_G[3])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_1__Control84; SaleAmount_G[1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_2__Control85; SaleAmount_G[2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Location_Name; Location.Name)
                {
                }
                column(Total_G_Control87; Total_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Location_Code_Control88; Location.Code)
                {
                }
                column(SaleAmount_G_11__Control92; SaleAmount_G[11])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmount_G_12__Control93; SaleAmount_G[12])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__1__1__Control95; SaleAmountDay_G[2] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__1__1__Control96; SaleAmountDay_G[3] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__1__1__Control97; SaleAmountDay_G[4] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__1__1__Control98; SaleAmountDay_G[5] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__1__1__Control99; SaleAmountDay_G[6] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__1__1__Control100; SaleAmountDay_G[7] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__1__1__Control101; SaleAmountDay_G[8] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__1__1__Control102; SaleAmountDay_G[9] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__1__1__Control103; SaleAmountDay_G[10] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__1__1__Control104; SaleAmountDay_G[11] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__1__1__Control105; SaleAmountDay_G[12] [1] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_2__1__Control106; DayTotal_G[2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__2__1__Control107; SaleAmountDay_G[1] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__2__1__Control109; SaleAmountDay_G[2] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__2__1__Control110; SaleAmountDay_G[3] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__2__1__Control111; SaleAmountDay_G[4] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__2__1__Control112; SaleAmountDay_G[5] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__2__1__Control113; SaleAmountDay_G[6] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__2__1__Control114; SaleAmountDay_G[7] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__2__1__Control115; SaleAmountDay_G[8] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__2__1__Control116; SaleAmountDay_G[9] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__2__1__Control117; SaleAmountDay_G[10] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__2__1__Control118; SaleAmountDay_G[11] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__2__1__Control119; SaleAmountDay_G[12] [2] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_3__1__Control121; DayTotal_G[3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__3__1__Control122; SaleAmountDay_G[1] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__3__1__Control124; SaleAmountDay_G[2] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__3__1__Control125; SaleAmountDay_G[3] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__3__1__Control126; SaleAmountDay_G[4] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__3__1__Control127; SaleAmountDay_G[5] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__3__1__Control128; SaleAmountDay_G[6] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__3__1__Control129; SaleAmountDay_G[7] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__3__1__Control130; SaleAmountDay_G[8] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__3__1__Control131; SaleAmountDay_G[9] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__3__1__Control132; SaleAmountDay_G[10] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__3__1__Control133; SaleAmountDay_G[11] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__3__1__Control134; SaleAmountDay_G[12] [3] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_4__1__Control136; DayTotal_G[4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__4__1__Control137; SaleAmountDay_G[1] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__4__1__Control139; SaleAmountDay_G[2] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__4__1__Control140; SaleAmountDay_G[3] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__4__1__Control141; SaleAmountDay_G[4] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__4__1__Control142; SaleAmountDay_G[5] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__4__1__Control143; SaleAmountDay_G[6] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__4__1__Control144; SaleAmountDay_G[7] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__4__1__Control145; SaleAmountDay_G[8] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__4__1__Control146; SaleAmountDay_G[9] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__4__1__Control147; SaleAmountDay_G[10] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__4__1__Control148; SaleAmountDay_G[11] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__4__1__Control149; SaleAmountDay_G[12] [4] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_5__1__Control151; DayTotal_G[5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__5__1__Control152; SaleAmountDay_G[1] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__5__1__Control154; SaleAmountDay_G[2] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__5__1__Control155; SaleAmountDay_G[3] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__5__1__Control156; SaleAmountDay_G[4] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__5__1__Control157; SaleAmountDay_G[5] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__5__1__Control158; SaleAmountDay_G[6] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__5__1__Control159; SaleAmountDay_G[7] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__5__1__Control160; SaleAmountDay_G[8] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__5__1__Control161; SaleAmountDay_G[9] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__5__1__Control162; SaleAmountDay_G[10] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__5__1__Control163; SaleAmountDay_G[11] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__5__1__Control164; SaleAmountDay_G[12] [5] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_6__1__Control166; DayTotal_G[6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__6__1__Control167; SaleAmountDay_G[1] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__6__1__Control169; SaleAmountDay_G[2] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__6__1__Control170; SaleAmountDay_G[3] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__6__1__Control171; SaleAmountDay_G[4] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__6__1__Control172; SaleAmountDay_G[5] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__6__1__Control173; SaleAmountDay_G[6] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__6__1__Control174; SaleAmountDay_G[7] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__6__1__Control175; SaleAmountDay_G[8] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__6__1__Control176; SaleAmountDay_G[9] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__6__1__Control177; SaleAmountDay_G[10] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__6__1__Control178; SaleAmountDay_G[11] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__6__1__Control179; SaleAmountDay_G[12] [6] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_7__1__Control181; DayTotal_G[7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__7__1__Control182; SaleAmountDay_G[1] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__7__1__Control184; SaleAmountDay_G[2] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__7__1__Control185; SaleAmountDay_G[3] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__7__1__Control186; SaleAmountDay_G[4] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__7__1__Control187; SaleAmountDay_G[5] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__7__1__Control188; SaleAmountDay_G[6] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__7__1__Control189; SaleAmountDay_G[7] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__7__1__Control190; SaleAmountDay_G[8] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__7__1__Control191; SaleAmountDay_G[9] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__7__1__Control192; SaleAmountDay_G[10] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__7__1__Control193; SaleAmountDay_G[11] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__7__1__Control194; SaleAmountDay_G[12] [7] [1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__1__2__Control7; SaleAmountDay_G[1] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_1__2__Control10; DayTotal_G[1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__1__2__Control37; SaleAmountDay_G[2] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__1__2__Control38; SaleAmountDay_G[3] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__1__2__Control39; SaleAmountDay_G[4] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__1__2__Control40; SaleAmountDay_G[5] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__1__2__Control41; SaleAmountDay_G[6] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__1__2__Control42; SaleAmountDay_G[7] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__1__2__Control43; SaleAmountDay_G[8] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__1__2__Control44; SaleAmountDay_G[9] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__1__2__Control45; SaleAmountDay_G[10] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__1__2__Control46; SaleAmountDay_G[11] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__1__2__Control55; SaleAmountDay_G[12] [1] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_2__2__Control203; DayTotal_G[2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__2__2__Control204; SaleAmountDay_G[1] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__2__2__Control206; SaleAmountDay_G[2] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__2__2__Control207; SaleAmountDay_G[3] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__2__2__Control208; SaleAmountDay_G[4] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__2__2__Control209; SaleAmountDay_G[5] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__2__2__Control210; SaleAmountDay_G[6] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__2__2__Control211; SaleAmountDay_G[7] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__2__2__Control212; SaleAmountDay_G[8] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__2__2__Control213; SaleAmountDay_G[9] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__2__2__Control214; SaleAmountDay_G[10] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__2__2__Control215; SaleAmountDay_G[11] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__2__2__Control216; SaleAmountDay_G[12] [2] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_3__2__Control218; DayTotal_G[3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__3__2__Control219; SaleAmountDay_G[1] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__3__2__Control221; SaleAmountDay_G[2] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__3__2__Control222; SaleAmountDay_G[3] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__3__2__Control223; SaleAmountDay_G[4] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__3__2__Control224; SaleAmountDay_G[5] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__3__2__Control225; SaleAmountDay_G[6] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__3__2__Control226; SaleAmountDay_G[7] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__3__2__Control227; SaleAmountDay_G[8] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__3__2__Control228; SaleAmountDay_G[9] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__3__2__Control229; SaleAmountDay_G[10] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__3__2__Control230; SaleAmountDay_G[11] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__3__2__Control231; SaleAmountDay_G[12] [3] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_4__2__Control233; DayTotal_G[4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__4__2__Control234; SaleAmountDay_G[1] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__4__2__Control236; SaleAmountDay_G[2] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__4__2__Control237; SaleAmountDay_G[3] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__4__2__Control238; SaleAmountDay_G[4] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__4__2__Control239; SaleAmountDay_G[5] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__4__2__Control240; SaleAmountDay_G[6] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__4__2__Control241; SaleAmountDay_G[7] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__4__2__Control242; SaleAmountDay_G[8] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__4__2__Control243; SaleAmountDay_G[9] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__4__2__Control244; SaleAmountDay_G[10] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__4__2__Control245; SaleAmountDay_G[11] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__4__2__Control246; SaleAmountDay_G[12] [4] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_5__2__Control248; DayTotal_G[5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__5__2__Control249; SaleAmountDay_G[1] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__5__2__Control251; SaleAmountDay_G[2] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__5__2__Control252; SaleAmountDay_G[3] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__5__2__Control253; SaleAmountDay_G[4] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__5__2__Control254; SaleAmountDay_G[5] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__5__2__Control255; SaleAmountDay_G[6] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__5__2__Control256; SaleAmountDay_G[7] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__5__2__Control257; SaleAmountDay_G[8] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__5__2__Control258; SaleAmountDay_G[9] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__5__2__Control259; SaleAmountDay_G[10] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__5__2__Control260; SaleAmountDay_G[11] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__5__2__Control261; SaleAmountDay_G[12] [5] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_6__2__Control263; DayTotal_G[6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__6__2__Control264; SaleAmountDay_G[1] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__6__2__Control266; SaleAmountDay_G[2] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__6__2__Control267; SaleAmountDay_G[3] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__6__2__Control268; SaleAmountDay_G[4] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__6__2__Control269; SaleAmountDay_G[5] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__6__2__Control270; SaleAmountDay_G[6] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__6__2__Control271; SaleAmountDay_G[7] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__6__2__Control272; SaleAmountDay_G[8] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__6__2__Control273; SaleAmountDay_G[9] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__6__2__Control274; SaleAmountDay_G[10] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__6__2__Control275; SaleAmountDay_G[11] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__6__2__Control276; SaleAmountDay_G[12] [6] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DayTotal_G_7__2__Control278; DayTotal_G[7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_1__7__2__Control279; SaleAmountDay_G[1] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_2__7__2__Control281; SaleAmountDay_G[2] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_3__7__2__Control282; SaleAmountDay_G[3] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_4__7__2__Control283; SaleAmountDay_G[4] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_5__7__2__Control284; SaleAmountDay_G[5] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_6__7__2__Control285; SaleAmountDay_G[6] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_7__7__2__Control286; SaleAmountDay_G[7] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_8__7__2__Control287; SaleAmountDay_G[8] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_9__7__2__Control288; SaleAmountDay_G[9] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_10__7__2__Control289; SaleAmountDay_G[10] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_11__7__2__Control290; SaleAmountDay_G[11] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(SaleAmountDay_G_12__7__2__Control291; SaleAmountDay_G[12] [7] [2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(MondayCaption_Control196; MondayCaption_Control196Lbl)
                {
                }
                column(TuesdayCaption_Control197; TuesdayCaption_Control197Lbl)
                {
                }
                column(WednesdayCaption_Control198; WednesdayCaption_Control198Lbl)
                {
                }
                column(ThursdayCaption_Control199; ThursdayCaption_Control199Lbl)
                {
                }
                column(FridayCaption_Control200; FridayCaption_Control200Lbl)
                {
                }
                column(SaturdayCaption_Control201; SaturdayCaption_Control201Lbl)
                {
                }
                column(SundayCaption_Control202; SundayCaption_Control202Lbl)
                {
                }
                column(EmptyStringCaption_Control293; EmptyStringCaption_Control293Lbl)
                {
                }
                column(EmptyStringCaption_Control62; EmptyStringCaption_Control62Lbl)
                {
                }
                column(EmptyStringCaption_Control294; EmptyStringCaption_Control294Lbl)
                {
                }
                column(EmptyStringCaption_Control295; EmptyStringCaption_Control295Lbl)
                {
                }
                column(EmptyStringCaption_Control296; EmptyStringCaption_Control296Lbl)
                {
                }
                column(EmptyStringCaption_Control297; EmptyStringCaption_Control297Lbl)
                {
                }
                column(EmptyStringCaption_Control298; EmptyStringCaption_Control298Lbl)
                {
                }
                column(Value_Entry_Entry_No_; "Entry No.")
                {
                }
                column(Value_Entry_Location_Code; "Location Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Evaluate(StartTime_G, '0000');
                    Evaluate(EndTime_G, '0900');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[1] := SaleAmount_G[1] + "Sales Amount (Actual)";
                        SaleAmountDay_G[1] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[1] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '0900');
                    Evaluate(EndTime_G, '1000');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[2] := SaleAmount_G[2] + "Sales Amount (Actual)";
                        SaleAmountDay_G[2] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[2] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1000');
                    Evaluate(EndTime_G, '1100');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[3] := SaleAmount_G[3] + "Sales Amount (Actual)";
                        SaleAmountDay_G[3] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[3] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1100');
                    Evaluate(EndTime_G, '1200');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[4] := SaleAmount_G[4] + "Sales Amount (Actual)";
                        SaleAmountDay_G[4] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[4] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1200');
                    Evaluate(EndTime_G, '1300');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[5] := SaleAmount_G[5] + "Sales Amount (Actual)";
                        SaleAmountDay_G[5] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[5] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1300');
                    Evaluate(EndTime_G, '1400');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[6] := SaleAmount_G[6] + "Sales Amount (Actual)";
                        SaleAmountDay_G[6] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[6] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1400');
                    Evaluate(EndTime_G, '1500');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[7] := SaleAmount_G[7] + "Sales Amount (Actual)";
                        SaleAmountDay_G[7] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[7] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1500');
                    Evaluate(EndTime_G, '1600');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[8] := SaleAmount_G[8] + "Sales Amount (Actual)";
                        SaleAmountDay_G[8] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[8] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1600');
                    Evaluate(EndTime_G, '1700');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[9] := SaleAmount_G[9] + "Sales Amount (Actual)";
                        SaleAmountDay_G[9] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[9] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1700');
                    Evaluate(EndTime_G, '1800');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[10] := SaleAmount_G[10] + "Sales Amount (Actual)";
                        SaleAmountDay_G[10] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[10] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1800');
                    Evaluate(EndTime_G, '1900');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[11] := SaleAmount_G[11] + "Sales Amount (Actual)";
                        SaleAmountDay_G[11] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[11] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;
                    Evaluate(StartTime_G, '1900');
                    Evaluate(EndTime_G, '235959');
                    if ("BET FN Sale Time" > StartTime_G) and ("BET FN Sale Time" <= EndTime_G) then begin
                        SaleAmount_G[12] := SaleAmount_G[12] + "Sales Amount (Actual)";
                        SaleAmountDay_G[12] [Date2DWY("Posting Date", 1)] [1] := SaleAmountDay_G[12] [Date2DWY("Posting Date", 1)] [1] + "Sales Amount (Actual)";
                    end;

                    Total_G := Total_G + "Sales Amount (Actual)";
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Clear(SaleAmount_G);
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo_G := FieldNo(Code);
                // This method will be deprecated in a future update and we recommend that you do not use it.
                // CurrReport.CreateTotals(SaleAmount_G, Total_G, SaleAmountDay_G, DayTotal_G);
                CompanyInfo_GT.Get();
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
        StartTime_G: Time;
        EndTime_G: Time;
        LastFieldNo_G: Integer;
        SaleAmount_G: array[12] of Decimal;
        Total_G: Decimal;
        SaleAmountDay_G: array[12, 7, 2] of Decimal;
        DayTotal_G: array[7, 2] of Decimal;
        Location_Report__Gross_Sales_Amount_per_HourCaptionLbl: Label 'Location Report: Gross Sales Amount per Hour';
        Via_comparison_with_manpower_you_can_evaluate___CaptionLbl: Label '(Via comparison with manpower you can evaluate .)';
        can_be_analyzed_about_any_period_CaptionLbl: Label 'can be analyzed about any period.';
        Evaluate_the_Gross_Sales_Amount_related_to_the_Days_of_the_WeekCaptionLbl: Label 'Evaluate the Gross Sales Amount related to the Days of the Week';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Location_Report__Gross_Sales_Amount_per_HourCaption_Control1Lbl: Label 'Location Report: Gross Sales Amount per Hour';
        LocationCaptionLbl: Label 'Location';
        TotalCaptionLbl: Label 'Total';
        V9_00CaptionLbl: Label '.. 9:00';
        V10_00CaptionLbl: Label '.. 10:00';
        V11_00CaptionLbl: Label '.. 11:00';
        V12_00CaptionLbl: Label '.. 12:00';
        V13_00CaptionLbl: Label '.. 13:00';
        V14_00CaptionLbl: Label '.. 14:00';
        V15_00CaptionLbl: Label '.. 15:00';
        V16_00CaptionLbl: Label '.. 16:00';
        V17_00CaptionLbl: Label '.. 17:00';
        V18_00CaptionLbl: Label '.. 18:00';
        V19_00CaptionLbl: Label '.. 19:00';
        V19_00___CaptionLbl: Label '19:00 ..';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        TotalCaption_Control49Lbl: Label 'Total';
        MondayCaptionLbl: Label 'Monday';
        TuesdayCaptionLbl: Label 'Tuesday';
        WednesdayCaptionLbl: Label 'Wednesday';
        ThursdayCaptionLbl: Label 'Thursday';
        FridayCaptionLbl: Label 'Friday';
        SaturdayCaptionLbl: Label 'Saturday';
        SundayCaptionLbl: Label 'Sunday';
        EmptyStringCaptionLbl: Label '%';
        EmptyStringCaption_Control301Lbl: Label '%';
        EmptyStringCaption_Control396Lbl: Label '%';
        EmptyStringCaption_Control397Lbl: Label '%';
        EmptyStringCaption_Control398Lbl: Label '%';
        EmptyStringCaption_Control430Lbl: Label '%';
        EmptyStringCaption_Control462Lbl: Label '%';
        MondayCaption_Control196Lbl: Label 'Monday';
        TuesdayCaption_Control197Lbl: Label 'Tuesday';
        WednesdayCaption_Control198Lbl: Label 'Wednesday';
        ThursdayCaption_Control199Lbl: Label 'Thursday';
        FridayCaption_Control200Lbl: Label 'Friday';
        SaturdayCaption_Control201Lbl: Label 'Saturday';
        SundayCaption_Control202Lbl: Label 'Sunday';
        EmptyStringCaption_Control293Lbl: Label '%';
        EmptyStringCaption_Control62Lbl: Label '%';
        EmptyStringCaption_Control294Lbl: Label '%';
        EmptyStringCaption_Control295Lbl: Label '%';
        EmptyStringCaption_Control296Lbl: Label '%';
        EmptyStringCaption_Control297Lbl: Label '%';
        EmptyStringCaption_Control298Lbl: Label '%';

    [Scope('OnPrem')]
    procedure CalcDayTotal()
    var
        i_L: Integer;
        z_L: Integer;
    begin
        for i_L := 1 to 7 do begin
            DayTotal_G[i_L] [1] := SaleAmountDay_G[1] [i_L] [1] +
                              SaleAmountDay_G[2] [i_L] [1] +
                              SaleAmountDay_G[3] [i_L] [1] +
                              SaleAmountDay_G[4] [i_L] [1] +
                              SaleAmountDay_G[5] [i_L] [1] +
                              SaleAmountDay_G[6] [i_L] [1] +
                              SaleAmountDay_G[7] [i_L] [1] +
                              SaleAmountDay_G[8] [i_L] [1] +
                              SaleAmountDay_G[9] [i_L] [1] +
                              SaleAmountDay_G[10] [i_L] [1] +
                              SaleAmountDay_G[11] [i_L] [1] +
                              SaleAmountDay_G[12] [i_L] [1];
            if Total_G <> 0 then
                DayTotal_G[i_L] [2] := DayTotal_G[i_L] [1] / Total_G * 100;
            for z_L := 1 to 12 do
                if DayTotal_G[i_L] [1] <> 0 then
                    SaleAmountDay_G[z_L] [i_L] [2] := SaleAmountDay_G[z_L] [i_L] [1] / DayTotal_G[i_L] [1] * 100;
        end;
    end;
}

