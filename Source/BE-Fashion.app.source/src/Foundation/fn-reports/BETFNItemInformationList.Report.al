/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079370 "BET FN Item Information List"
{

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ItemInformationList.rdlc';

    Caption = 'Item Infos List';
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Size Runs Total" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Company Information" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Transfer Route" = r;

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = sorting("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Item Category Code", "No.", "BET FN Season", "Date Filter", "Vendor No.";
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column("USERID"; UserId())
            {
            }
            column(CompName_G; CompName_G)
            {
            }
            column(STRSUBSTNO__erster_Verkaufszeitraum__1__zweiter_Verkaufszeitraum__2__Period1_G_Period2_G_; StrSubstNo(firstSecondSalesPeriodLbl, Period1_G, Period2_G))
            {
            }
            column("GETFILTERS"; GetFilters())
            {
            }
            column(Item_Info_ListCaption; Item_Info_ListCaptionLbl)
            {
            }
            column(Evaluation_of_an_Item_on_the_basis_of_two_Sales_Time_PeriodsCaption; Evaluation_of_an_Item_on_the_basis_of_two_Sales_Time_PeriodsCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(with_Inventory_an_Sales_in_the_BranchesCaption; with_Inventory_an_Sales_in_the_BranchesCaptionLbl)
            {
            }
            column(Sales_Time_Periods_are_selectable__Init__1_moth_and_6_months_Caption; Sales_Time_Periods_are_selectable__Init__1_moth_and_6_months_CaptionLbl)
            {
            }
            column(Item_Info_ListCaption_Control1; Item_Info_ListCaption_Control1Lbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Item_No_; "No.")
            {
            }
            dataitem("Size Runs Assigned"; "BET FN Size Runs Assigned")
            {
                DataItemLink = "Item No." = field("No.");
                DataItemTableView = sorting("Item No.", "Size Run");
                PrintOnlyIfDetail = true;
                RequestFilterFields = "Size Run";
                column(Array_G_10_; Array_G[10])
                {
                }
                column(Item__No_______Item_Description; Item."No." + ' ' + Item.Description)
                {
                }
                column(DELCHR_SizeRunsTotal_GT_Description________________Size_Run_; DelChr(SizeRunsTotal_GT.Description, '>', ' ') + ': ' + "Size Run")
                {
                }
                column(Array_G_15_; Array_G[15])
                {
                }
                column(Array_G_14_; Array_G[14])
                {
                }
                column(Array_G_13_; Array_G[13])
                {
                }
                column(Array_G_12_; Array_G[12])
                {
                }
                column(Array_G_11_; Array_G[11])
                {
                }
                column(Array_G_9_; Array_G[9])
                {
                }
                column(Array_G_8_; Array_G[8])
                {
                }
                column(Array_G_7_; Array_G[7])
                {
                }
                column(Array_G_6_; Array_G[6])
                {
                }
                column(Array_G_5_; Array_G[5])
                {
                }
                column(Array_G_4_; Array_G[4])
                {
                }
                column(Array_G_3_; Array_G[3])
                {
                }
                column(Array_G_2_; Array_G[2])
                {
                }
                column(Array_G_1_; Array_G[1])
                {
                }
                column(G1Verkauf_G_1_; G1Verkauf_G[1])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_1_; GBestand_G[1])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_2_; G1Verkauf_G[2])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_2_; GBestand_G[2])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_3_; G1Verkauf_G[3])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_3_; GBestand_G[3])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_4_; G1Verkauf_G[4])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_4_; GBestand_G[4])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_5_; G1Verkauf_G[5])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_5_; GBestand_G[5])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_6_; G1Verkauf_G[6])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_6_; GBestand_G[6])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_7_; G1Verkauf_G[7])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_7_; GBestand_G[7])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_8_; G1Verkauf_G[8])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_8_; GBestand_G[8])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_9_; G1Verkauf_G[9])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_9_; GBestand_G[9])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_10_; G1Verkauf_G[10])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_10_; GBestand_G[10])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_11_; G1Verkauf_G[11])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_11_; GBestand_G[11])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_12_; G1Verkauf_G[12])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_12_; GBestand_G[12])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_13_; G1Verkauf_G[13])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_13_; GBestand_G[13])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_14_; G1Verkauf_G[14])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_14_; GBestand_G[14])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G1Verkauf_G_15_; G1Verkauf_G[15])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_15_; GBestand_G[15])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_1_; G2Verkauf_G[1])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_2_; G2Verkauf_G[2])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_3_; G2Verkauf_G[3])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_4_; G2Verkauf_G[4])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_5_; G2Verkauf_G[5])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_6_; G2Verkauf_G[6])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_7_; G2Verkauf_G[7])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_8_; G2Verkauf_G[8])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_9_; G2Verkauf_G[9])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_10_; G2Verkauf_G[10])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_11_; G2Verkauf_G[11])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_12_; G2Verkauf_G[12])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_13_; G2Verkauf_G[13])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_14_; G2Verkauf_G[14])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_15_; G2Verkauf_G[15])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_1_; O_G[1])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_2_; O_G[2])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_3_; O_G[3])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_4_; O_G[4])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_5_; O_G[5])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_6_; O_G[6])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_7_; O_G[7])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_8_; O_G[8])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_9_; O_G[9])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_11_; O_G[11])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_12_; O_G[12])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_13_; O_G[13])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_14_; O_G[14])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_15_; O_G[15])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GV1Sum_G; GV1Sum_G)
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GV2Sum_G; GV2Sum_G)
                {
                    DecimalPlaces = 0 : 3;
                }
                column(BestSum_G; BestSum_G)
                {
                    DecimalPlaces = 0 : 3;
                }
                column(OrderSum_G; OrderSum_G)
                {
                    DecimalPlaces = 0 : 3;
                }
                column(Item__Vendor_No__; Item."Vendor No.")
                {
                }
                column(Item__Qty__on_Purch__Order_; Item."Qty. on Purch. Order")
                {
                }
                column(AverageCostLCY_G; AverageCostLCY_G)
                {
                    DecimalPlaces = 2 : 2;
                }
                column(Item__Last_Direct_Cost_; Item."Last Direct Cost")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(Item__Label_Price__LCY__; Item."BET FN Label Price LCY")
                {
                    AutoFormatExpression = GeneralLedgerSetup_GT."Additional Reporting Currency";
                    AutoFormatType = 1;
                    DecimalPlaces = 2 : 2;
                }
                column(Item__Vendor_Item_No__; Item."Vendor Item No.")
                {
                }
                column(ItemCat_GT_Code_____ItemCat_GT_Description; ItemCat_GT.Code + ' ' + ItemCat_GT.Description)
                {
                }
                column(erzVKges1_G; erzVKges1_G)
                {
                }
                column(erzVKges2_G; erzVKges2_G)
                {
                }
                column(O_G_10_; O_G[10])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(Array_G_20_; Array_G[20])
                {
                }
                column(G1Verkauf_G_20_; G1Verkauf_G[20])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_20_; GBestand_G[20])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_20_; G2Verkauf_G[20])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_20_; O_G[20])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(Array_G_19_; Array_G[19])
                {
                }
                column(G1Verkauf_G_19_; G1Verkauf_G[19])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_19_; GBestand_G[19])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_19_; G2Verkauf_G[19])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_19_; O_G[19])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(Array_G_18_; Array_G[18])
                {
                }
                column(G1Verkauf_G_18_; G1Verkauf_G[18])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_18_; GBestand_G[18])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_18_; G2Verkauf_G[18])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_18_; O_G[18])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(Array_G_17_; Array_G[17])
                {
                }
                column(G1Verkauf_G_17_; G1Verkauf_G[17])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_17_; GBestand_G[17])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_17_; G2Verkauf_G[17])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_17_; O_G[17])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(Array_G_16_; Array_G[16])
                {
                }
                column(G1Verkauf_G_16_; G1Verkauf_G[16])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(GBestand_G_16_; GBestand_G[16])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(G2Verkauf_G_16_; G2Verkauf_G[16])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(O_G_16_; O_G[16])
                {
                    DecimalPlaces = 0 : 3;
                }
                column(Item__Unit_Price_; Item."Unit Price")
                {
                }
                column(FirstShip_G; FirstShip_G)
                {
                }
                column(NextShip_G; NextShip_G)
                {
                }
                column(LastShip_G; LastShip_G)
                {
                }
                column(Range_G; Range_G)
                {
                }
                column(Sale_1Caption; Sale_1CaptionLbl)
                {
                }
                column(InventoryCaption; InventoryCaptionLbl)
                {
                }
                column(totalCaption; totalCaptionLbl)
                {
                }
                column(Sale_2Caption; Sale_2CaptionLbl)
                {
                }
                column(OrderCaption; OrderCaptionLbl)
                {
                }
                column(VendorCaption; VendorCaptionLbl)
                {
                }
                column(Avg__Direct_CostCaption; Avg__Direct_CostCaptionLbl)
                {
                }
                column(Last_Direct_CostCaption; Last_Direct_CostCaptionLbl)
                {
                }
                column(Label_PriceCaption; Label_PriceCaptionLbl)
                {
                }
                column(Gross_Sales_PriceCaption; Gross_Sales_PriceCaptionLbl)
                {
                }
                column(Item_Category_Caption; Item_Category_CaptionLbl)
                {
                }
                column(Item_internalCaption; Item_internalCaptionLbl)
                {
                }
                column(LocationCaption; LocationCaptionLbl)
                {
                }
                column(Sale___Inv__in_SizesCaption; Sale___Inv__in_SizesCaptionLbl)
                {
                }
                column(First_ShipmentCaption; First_ShipmentCaptionLbl)
                {
                }
                column(Next_ShipmentCaption; Next_ShipmentCaptionLbl)
                {
                }
                column(Last_ShipmentCaption; Last_ShipmentCaptionLbl)
                {
                }
                column(Vendor_Item_No_Caption; Vendor_Item_No_CaptionLbl)
                {
                }
                column(Range_Inv_Caption; Range_Inv_CaptionLbl)
                {
                }
                column(Size_Runs_Assigned_Size_Run; "Size Run")
                {
                }
                column(Size_Runs_Assigned_Item_No_; "Item No.")
                {
                }
                dataitem(Location; Location)
                {
                    DataItemTableView = sorting(Code) order(ascending) where("BET FN Type" = const(Retail), "BET FN Main Warehouse" = const(true));
                    column(Bestand_G_1_; Bestand_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_2_; Bestand_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_3_; Bestand_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_8_; Bestand_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_5_; Bestand_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_6_; Bestand_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_7_; Bestand_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_12_; Bestand_G[12])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_9_; Bestand_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_10_; Bestand_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_11_; Bestand_G[11])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_15_; Bestand_G[15])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_14_; Bestand_G[14])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_13_; Bestand_G[13])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_15_; Verkauf_G[15])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_14_; Verkauf_G[14])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_13_; Verkauf_G[13])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_12_; Verkauf_G[12])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_11_; Verkauf_G[11])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_10_; Verkauf_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_9_; Verkauf_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_8_; Verkauf_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_7_; Verkauf_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_6_; Verkauf_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_5_; Verkauf_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_4_; Verkauf_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_3_; Verkauf_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_2_; Verkauf_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_1_; Verkauf_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Location_Code; Code)
                    {
                    }
                    column(Location_Name; Name)
                    {
                    }
                    column(Bestand_G_4_; Bestand_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(FilVerk_G; FilVerk_G)
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(FilBest_G; FilBest_G)
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(erzVKFil_G; erzVKFil_G)
                    {
                        DecimalPlaces = 2 : 2;
                    }
                    column(Bestand_G_20_; Bestand_G[20])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_20_; Verkauf_G[20])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_19_; Bestand_G[19])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_19_; Verkauf_G[19])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_18_; Bestand_G[18])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_18_; Verkauf_G[18])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_17_; Bestand_G[17])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_17_; Verkauf_G[17])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_16_; Bestand_G[16])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_16_; Verkauf_G[16])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InventoryCaption_Control40; InventoryCaption_Control40Lbl)
                    {
                    }
                    column(SaleCaption; SaleCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        Item2_LT: Record Item;
                    begin
                        FilVerk_G := 0;
                        FilBest_G := 0;
                        FilTrans_G := 0;
                        BrFilVerk_GSum_G := 0;

                        Item2_LT.Reset();
                        Item2_LT.Get(Item."No.");
                        Item2_LT.CopyFilters(Item);
                        Item2_LT.SetRange("Location Filter", Code);
                        Item2_LT.SetRange("BET FN Size Run Filter", "Size Runs Assigned"."Size Run");
                        for i_G := 1 to 20 do begin
                            Bestand_G[i_G] := 0;
                            Verkauf_G[i_G] := 0;
                            BrFilVerk_G[i_G] := 0;
                            if Array_G[i_G] <> '' then begin
                                Item2_LT.SetRange("BET FN Sizes Filter", Array_G[i_G]);
                                Item2_LT.CalcFields(Inventory, "Sales (Qty.)", "Qty. on Purch. Order", "BET FN Gross Sales LCY");
                                Bestand_G[i_G] := Item2_LT.Inventory;
                                Verkauf_G[i_G] := Item2_LT."Sales (Qty.)";
                                BrFilVerk_G[i_G] := Item2_LT."BET FN Gross Sales LCY";
                            end;
                            FilVerk_G := FilVerk_G + Verkauf_G[i_G];
                            FilBest_G := FilBest_G + Bestand_G[i_G];
                            BrFilVerk_GSum_G := BrFilVerk_GSum_G + BrFilVerk_G[i_G];
                        end;

                        if FilVerk_G <> 0 then
                            erzVKFil_G := BrFilVerk_GSum_G / FilVerk_G
                        else
                            erzVKFil_G := 0;
                    end;
                }
                dataitem(Filiale; Location)
                {
                    DataItemTableView = sorting(Code) order(ascending) where("BET FN Type" = const(Retail), "BET FN Shop" = const(true));
                    column(LastShip_G_Control1117300002; LastShip_G)
                    {
                    }
                    column(NextShip_G_Control1117300004; NextShip_G)
                    {
                    }
                    column(ItemCat_GT_Code_____ItemCat_GT_Description_Control1117300005; ItemCat_GT.Code + ' ' + ItemCat_GT.Description)
                    {
                    }
                    column(FirstShip_G_Control1117300007; FirstShip_G)
                    {
                    }
                    column(Item__Vendor_Item_No___Control1117300010; Item."Vendor Item No.")
                    {
                    }
                    column(Item__Qty__on_Purch__Order__Control1117300011; Item."Qty. on Purch. Order")
                    {
                    }
                    column(Item__No_______Item_Description_Control1117300013; Item."No." + ' ' + Item.Description)
                    {
                    }
                    column(Item__Vendor_No___Control1117300014; Item."Vendor No.")
                    {
                    }
                    column(AverageCostLCY_G_Control1117300019; AverageCostLCY_G)
                    {
                        DecimalPlaces = 2 : 2;
                    }
                    column(Item__Last_Direct_Cost__Control1117300020; Item."Last Direct Cost")
                    {
                        DecimalPlaces = 2 : 2;
                    }
                    column(Item__Label_Price__LCY___Control1117300023; Item."BET FN Label Price LCY")
                    {
                        AutoFormatExpression = GeneralLedgerSetup_GT."Additional Reporting Currency";
                        AutoFormatType = 1;
                        DecimalPlaces = 2 : 2;
                    }
                    column(Item__Unit_Price__Control1117300024; Item."Unit Price")
                    {
                    }
                    column(Range_G_Control1117300025; Range_G)
                    {
                    }
                    column(Verkauf_G_9__Control160; Verkauf_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_15__Control141; Bestand_G[15])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_15__Control142; Verkauf_G[15])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_14__Control143; Bestand_G[14])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_14__Control145; Verkauf_G[14])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_13__Control147; Bestand_G[13])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_13__Control148; Verkauf_G[13])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_12__Control149; Bestand_G[12])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_12__Control151; Verkauf_G[12])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_11__Control152; Bestand_G[11])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_11__Control154; Verkauf_G[11])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_10__Control155; Bestand_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_10__Control157; Verkauf_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_9__Control159; Bestand_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_8__Control161; Bestand_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_8__Control163; Verkauf_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_7__Control164; Bestand_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_7__Control166; Verkauf_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_6__Control167; Bestand_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_6__Control169; Verkauf_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_5__Control170; Bestand_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_5__Control172; Verkauf_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_4__Control174; Bestand_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_4__Control175; Verkauf_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_3__Control176; Bestand_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_3__Control178; Verkauf_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_2__Control180; Bestand_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_2__Control181; Verkauf_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_1__Control183; Bestand_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_1__Control184; Verkauf_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Filiale_Name; Name)
                    {
                    }
                    column(Filiale_Code; Code)
                    {
                    }
                    column(FilBest_G_Control376; FilBest_G)
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(FilVerk_G_Control377; FilVerk_G)
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(erzVKFil_G_Control82; erzVKFil_G)
                    {
                        DecimalPlaces = 2 : 2;
                    }
                    column(Verkauf_G_16__Control132; Verkauf_G[16])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_17__Control122; Verkauf_G[17])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_18__Control119; Verkauf_G[18])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_19__Control114; Bestand_G[19])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_19__Control115; Verkauf_G[19])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_18__Control117; Bestand_G[18])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_17__Control121; Bestand_G[17])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_16__Control124; Bestand_G[16])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Bestand_G_20__Control111; Bestand_G[20])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Verkauf_G_20__Control112; Verkauf_G[20])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Last_ShipmentCaption_Control1117300003; Last_ShipmentCaption_Control1117300003Lbl)
                    {
                    }
                    column(Next_ShipmentCaption_Control1117300006; Next_ShipmentCaption_Control1117300006Lbl)
                    {
                    }
                    column(Item_Category_Caption_Control1117300008; Item_Category_Caption_Control1117300008Lbl)
                    {
                    }
                    column(First_ShipmentCaption_Control1117300009; First_ShipmentCaption_Control1117300009Lbl)
                    {
                    }
                    column(Vendor_Item_No_Caption_Control1117300012; Vendor_Item_No_Caption_Control1117300012Lbl)
                    {
                    }
                    column(VendorCaption_Control1117300015; VendorCaption_Control1117300015Lbl)
                    {
                    }
                    column(Item_internalCaption_Control1117300016; Item_internalCaption_Control1117300016Lbl)
                    {
                    }
                    column(Avg__Direct_CostCaption_Control1117300017; Avg__Direct_CostCaption_Control1117300017Lbl)
                    {
                    }
                    column(Last_Direct_CostCaption_Control1117300018; Last_Direct_CostCaption_Control1117300018Lbl)
                    {
                    }
                    column(Label_PriceCaption_Control1117300021; Label_PriceCaption_Control1117300021Lbl)
                    {
                    }
                    column(Gross_Sales_PriceCaption_Control1117300022; Gross_Sales_PriceCaption_Control1117300022Lbl)
                    {
                    }
                    column(Range_Inv_Caption_Control1117300026; Range_Inv_Caption_Control1117300026Lbl)
                    {
                    }
                    column(SaleCaption_Control370; SaleCaption_Control370Lbl)
                    {
                    }
                    column(InventoryCaption_Control372; InventoryCaption_Control372Lbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        LocationLoc: Record Location;
                    begin
                        WithTransit_G := false;
                        TransitQtyExist_G := false;
                        Bestand_GQtyExist_G := false;
                        VerkaufQtyExist_G := false;

                        FilVerk_G := 0;
                        FilBest_G := 0;
                        FilTrans_G := 0;
                        BrFilVerk_GSum_G := 0;

                        Location_GT.Get(Filiale.Code);
                        if Location_GT."BET FN Deliver With IN Transt" then begin
                            TransferRoute_GT.Reset();
                            TransferRoute_GT.SetRange("Transfer-to Code", Location_GT.Code);
                            if TransferRoute_GT.Find('-') then begin
                                LocationLoc.Reset();
                                LocationLoc.Get(TransferRoute_GT."In-Transit Code");
                                LocationLoc.TestField("Use As In-Transit", true);
                                WithTransit_G := true;
                            end;
                        end;
                        Clear(t_G);

                        Item2_GT.Reset();
                        Item2_GT.Get(Item."No.");
                        Item2_GT.CopyFilters(Item);
                        Item2_GT.SetRange("Location Filter", Filiale.Code);
                        Item2_GT.SetRange("BET FN Size Run Filter", "Size Runs Assigned"."Size Run");

                        for i_G := 1 to 20 do begin
                            Bestand_G[i_G] := 0;
                            Verkauf_G[i_G] := 0;
                            BrFilVerk_G[i_G] := 0;
                            t_G[i_G] := 0;
                            if Array_G[i_G] <> '' then begin
                                Item2_GT.SetRange("BET FN Sizes Filter", Array_G[i_G]);
                                Item2_GT.CalcFields(Inventory, "Sales (Qty.)", "BET FN Gross Sales LCY");
                                Bestand_G[i_G] := Item2_GT.Inventory;
                                Verkauf_G[i_G] := Item2_GT."Sales (Qty.)";
                                BrFilVerk_G[i_G] := Item2_GT."BET FN Gross Sales LCY";
                                if Bestand_G[i_G] <> 0 then
                                    Bestand_GQtyExist_G := true;
                                if Verkauf_G[i_G] <> 0 then
                                    VerkaufQtyExist_G := true;
                                if WithTransit_G then begin
                                    Item2_GT.SetRange("Location Filter", TransferRoute_GT."In-Transit Code");
                                    Item2_GT.CalcFields(Inventory);
                                    t_G[i_G] := Item2_GT.Inventory;
                                    if t_G[i_G] <> 0 then
                                        TransitQtyExist_G := true;
                                    Item2_GT.SetRange("Location Filter", Filiale.Code);
                                end;
                                FilVerk_G := FilVerk_G + Verkauf_G[i_G];
                                FilBest_G := FilBest_G + Bestand_G[i_G];
                                FilTrans_G := FilTrans_G + t_G[i_G];
                                BrFilVerk_GSum_G := BrFilVerk_GSum_G + BrFilVerk_G[i_G];
                            end;
                        end;
                        if FilVerk_G <> 0 then
                            erzVKFil_G := BrFilVerk_GSum_G / FilVerk_G
                        else
                            erzVKFil_G := 0;

                        if not (TransitQtyExist_G or Bestand_GQtyExist_G or VerkaufQtyExist_G) then
                            CurrReport.Skip();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    SizeRunsTotal_GT.Get("Size Run");

                    Clear(Array_G);
                    i_G := 1;
                    SizesAssi_GT.SetCurrentKey("Size Run", Sequence, Size);
                    SizesAssi_GT.SetRange("Size Run", "Size Run");
                    if SizesAssi_GT.Find('-') then
                        repeat
                            Array_G[i_G] := SizesAssi_GT.Size;
                            i_G := i_G + 1;
                        until (i_G > 20) or (SizesAssi_GT.Next() = 0);

                    Clear(GBestand_G);
                    Clear(G1Verkauf_G);
                    Clear(G2Verkauf_G);
                    Clear(BrG1Verkauf_G);
                    Clear(BrG2Verkauf_G);
                    Clear(Gt_G);
                    Clear(O_G);

                    GV1Sum_G := 0;
                    GV2Sum_G := 0;
                    OrderSum_G := 0;
                    BestSum_G := 0;
                    TransSum_G := 0;
                    BrGV1Sum_G := 0;
                    BrGV2Sum_G := 0;

                    Item3_GT.Reset();
                    Item3_GT.Get(Item."No.");
                    Item3_GT.CopyFilters(Item);
                    Item3_GT.SetRange("Location Filter");
                    Item3_GT.SetRange("BET FN Size Run Filter", "Size Run");

                    for i_G := 1 to 20 do begin
                        GBestand_G[i_G] := 0;
                        G1Verkauf_G[i_G] := 0;
                        Gt_G[i_G] := 0;
                        O_G[i_G] := 0;
                        if Array_G[i_G] <> '' then begin
                            Item3_GT.SetRange("BET FN Sizes Filter", Array_G[i_G]);
                            Item3_GT.CalcFields(Inventory, "Qty. on Purch. Order");
                            GBestand_G[i_G] := Item3_GT.Inventory;
                            O_G[i_G] := Item3_GT."Qty. on Purch. Order";
                            if GBestand_G[i_G] <> 0 then
                                Bestand_GQtyExist_G := true;
                            if WithTransit_G then begin
                                Item3_GT.SetFilter("Location Filter", '#*');
                                Item3_GT.CalcFields(Inventory);
                                Gt_G[i_G] := Item2_GT.Inventory;
                                if Gt_G[i_G] <> 0 then
                                    TransitQtyExist_G := true;
                                Item3_GT.SetRange("Location Filter");
                            end;
                            Item3_GT.SetFilter("Date Filter", Period1_G);
                            Item3_GT.CalcFields("Sales (Qty.)", "BET FN Gross Sales LCY");
                            G1Verkauf_G[i_G] := Item3_GT."Sales (Qty.)";
                            BrG1Verkauf_G[i_G] := Item3_GT."BET FN Gross Sales LCY";
                            Item3_GT.SetFilter("Date Filter", Period2_G);
                            Item3_GT.CalcFields("Sales (Qty.)", "BET FN Gross Sales LCY");
                            G2Verkauf_G[i_G] := Item3_GT."Sales (Qty.)";
                            BrG2Verkauf_G[i_G] := Item3_GT."BET FN Gross Sales LCY";
                            if (G1Verkauf_G[i_G] <> 0) or (G2Verkauf_G[i_G] <> 0) then
                                VerkaufQtyExist_G := true;
                            Item3_GT.SetRange(Item3_GT."Date Filter");
                            GV1Sum_G := GV1Sum_G + G1Verkauf_G[i_G];
                            GV2Sum_G := GV2Sum_G + G2Verkauf_G[i_G];
                            BrGV1Sum_G := BrGV1Sum_G + BrG1Verkauf_G[i_G];
                            BrGV2Sum_G := BrGV2Sum_G + BrG2Verkauf_G[i_G];
                            OrderSum_G := OrderSum_G + O_G[i_G];
                            BestSum_G := BestSum_G + GBestand_G[i_G];
                            TransSum_G := TransSum_G + Gt_G[i_G];
                        end;
                    end;

                    if GV1Sum_G <> 0 then
                        erzVKges1_G := BrGV1Sum_G / GV1Sum_G
                    else
                        erzVKges1_G := 0;
                    if GV2Sum_G <> 0 then
                        erzVKges2_G := BrGV2Sum_G / GV2Sum_G
                    else
                        erzVKges2_G := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if "BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default then
                    CurrReport.Skip();

                ItemCat_GT.Get("Item Category Code");

                // Lieferungen
                FirstShip_G := 0D;
                LastShip_G := 0D;
                ItemLedgerEntry_GT.SetCurrentKey("Item No.", "Posting Date");
                ItemLedgerEntry_GT.SetRange("Entry Type", ItemLedgerEntry_GT."Entry Type"::Purchase);
                ItemLedgerEntry_GT.SetRange("Item No.", "No.");
                if ItemLedgerEntry_GT.Find('-') then begin
                    FirstShip_G := ItemLedgerEntry_GT."Posting Date";
                    repeat
                        if ItemLedgerEntry_GT."Posting Date" > LastShip_G then
                            LastShip_G := ItemLedgerEntry_GT."Posting Date";
                    until ItemLedgerEntry_GT.Next() = 0;
                end;

                // erwartete WE
                PurchLine_GT.SetCurrentKey("Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date");
                PurchLine_GT.SetRange("Document Type", PurchLine_GT."Document Type"::Order);
                PurchLine_GT.SetRange(Type, PurchLine_GT.Type::Item);
                PurchLine_GT.SetRange("No.", "No.");

                PurchLine_GT.SetFilter(PurchLine_GT."Outstanding Quantity", '>0');
                if PurchLine_GT.Find('-') then
                    NextShip_G := PurchLine_GT."Expected Receipt Date"
                else
                    NextShip_G := 0D;

                ItemCostMgt_GC.CalculateAverageCost(Item, AverageCostLCY_G, AverageCostACY_G);

                CalcFields("BET FN Warehouse Value", "BET FN Warehouse Value Sale", Inventory, "Sales (Qty.)");
                if "BET FN Warehouse Value Sale" <> 0 then
                    Range_G := Round(("BET FN Warehouse Value Sale" - "BET FN Warehouse Value") / "BET FN Warehouse Value Sale" * 100)
                else
                    Range_G := 0;

                if (Inventory = 0) and ("Sales (Qty.)" = 0) then
                    CurrReport.Skip();
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
                CompName_G := CopyStr(CompanyInfo_GT.Name, 1, MaxStrLen(CompName_G));
                FashionSetup_GT.Get();
                GeneralLedgerSetup_GT.Get();

                if GetFilter("Vendor No.") <> '' then
                    SetCurrentKey("Vendor No.");

                if GetFilter("Date Filter") = '' then
                    if FirstPeriod_G <> '' then
                        SetFilter("Date Filter", FirstPeriod_G)
                    else
                        SetRange("Date Filter", CalcDate('<-1M>', WorkDate()), WorkDate());

                FirstPeriod_G := CopyStr(GetFilter("Date Filter"), 1, MaxStrLen(FirstPeriod_G));

                if SecondPeriod_G <> '' then
                    SetFilter("Date Filter", SecondPeriod_G)
                else
                    SetRange("Date Filter", CalcDate('<-6M>', WorkDate()), WorkDate());

                Period2_G := CopyStr(GetFilter("Date Filter"), 1, MaxStrLen(Period2_G));
                SetRange("Date Filter");
            end;
        }
    }

    requestpage
    {
        Caption = 'Item Info List';

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("First Period"; FirstPeriod_G)
                    {
                        ApplicationArea = All;
                        Caption = 'First period of time';
                        ToolTip = 'Specifies the first period of time.';
                    }
                    field("Second Period"; SecondPeriod_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Second period of time';
                        ToolTip = 'Specifies the second period of time.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            FashionSetup_GT.Get();
            FirstPeriod_G := '';
        end;
    }

    labels
    {
    }

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        SizeRunsTotal_GT: Record "BET FN Size Runs Total";
        SizesAssi_GT: Record "BET FN Sizes Assigned";
        CompanyInfo_GT: Record "Company Information";
        GeneralLedgerSetup_GT: Record "General Ledger Setup";
        Item2_GT: Record Item;
        Item3_GT: Record Item;
        ItemCat_GT: Record "Item Category";
        ItemLedgerEntry_GT: Record "Item Ledger Entry";
        Location_GT: Record Location;
        PurchLine_GT: Record "Purchase Line";
        TransferRoute_GT: Record "Transfer Route";
        ItemCostMgt_GC: Codeunit ItemCostManagement;
        Bestand_GQtyExist_G: Boolean;
        TransitQtyExist_G: Boolean;
        VerkaufQtyExist_G: Boolean;
        WithTransit_G: Boolean;
        Array_G: array[20] of Code[10];
        FirstShip_G: Date;
        LastShip_G: Date;
        NextShip_G: Date;
        AverageCostACY_G: Decimal;
        AverageCostLCY_G: Decimal;
        Bestand_G: array[20] of Decimal;
        BestSum_G: Decimal;
        BrFilVerk_G: array[20] of Decimal;
        BrFilVerk_GSum_G: Decimal;
        BrG1Verkauf_G: array[20] of Decimal;
        BrG2Verkauf_G: array[20] of Decimal;
        BrGV1Sum_G: Decimal;
        BrGV2Sum_G: Decimal;
        erzVKFil_G: Decimal;
        erzVKges1_G: Decimal;
        erzVKges2_G: Decimal;
        FilBest_G: Decimal;
        FilTrans_G: Decimal;
        FilVerk_G: Decimal;
        G1Verkauf_G: array[20] of Decimal;
        G2Verkauf_G: array[20] of Decimal;
        GBestand_G: array[20] of Decimal;
        Gt_G: array[20] of Decimal;
        GV1Sum_G: Decimal;
        GV2Sum_G: Decimal;
        O_G: array[20] of Decimal;
        OrderSum_G: Decimal;
        Range_G: Decimal;
        t_G: array[20] of Decimal;
        TransSum_G: Decimal;
        Verkauf_G: array[20] of Decimal;
        i_G: Integer;
        Avg__Direct_CostCaption_Control1117300017Lbl: Label 'Avg. Direct Cost';
        Avg__Direct_CostCaptionLbl: Label 'Avg. Direct Cost';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Evaluation_of_an_Item_on_the_basis_of_two_Sales_Time_PeriodsCaptionLbl: Label 'Evaluation of an Item on the basis of two Sales Time Periods';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        First_ShipmentCaption_Control1117300009Lbl: Label 'First Shipment';
        First_ShipmentCaptionLbl: Label 'First Shipment';
        Gross_Sales_PriceCaption_Control1117300022Lbl: Label 'Gross Sales Price';
        Gross_Sales_PriceCaptionLbl: Label 'Gross Sales Price';
        InventoryCaption_Control40Lbl: Label 'Inventory';
        InventoryCaption_Control372Lbl: Label 'Inventory';
        InventoryCaptionLbl: Label 'Inventory';
        Item_Category_Caption_Control1117300008Lbl: Label 'Item Category:';
        Item_Category_CaptionLbl: Label 'Item Category:';
        Item_Info_ListCaption_Control1Lbl: Label 'Item Info List';
        Item_Info_ListCaptionLbl: Label 'Item Info List';
        Item_internalCaption_Control1117300016Lbl: Label 'Item internal';
        Item_internalCaptionLbl: Label 'Item internal';
        Label_PriceCaption_Control1117300021Lbl: Label 'Label Price';
        Label_PriceCaptionLbl: Label 'Label Price';
        Last_Direct_CostCaption_Control1117300018Lbl: Label 'Last Direct Cost';
        Last_Direct_CostCaptionLbl: Label 'Last Direct Cost';
        Last_ShipmentCaption_Control1117300003Lbl: Label 'Last Shipment';
        Last_ShipmentCaptionLbl: Label 'Last Shipment';
        LocationCaptionLbl: Label 'Location';
        Next_ShipmentCaption_Control1117300006Lbl: Label 'Next Shipment';
        Next_ShipmentCaptionLbl: Label 'Next Shipment';
        OrderCaptionLbl: Label 'Order';
        Range_Inv_Caption_Control1117300026Lbl: Label 'Range Inv.';
        Range_Inv_CaptionLbl: Label 'Range Inv.';
        Sale_1CaptionLbl: Label 'Sale 1';
        Sale_2CaptionLbl: Label 'Sale 2';
        Sale___Inv__in_SizesCaptionLbl: Label 'Sale / Inv. in Sizes';
        SaleCaption_Control370Lbl: Label 'Sale';
        SaleCaptionLbl: Label 'Sale';
        Sales_Time_Periods_are_selectable__Init__1_moth_and_6_months_CaptionLbl: Label 'Sales Time Periods are selectable (Init: 1 moth and 6 months)';
        totalCaptionLbl: Label 'total';
        Vendor_Item_No_Caption_Control1117300012Lbl: Label 'Vendor Item No.';
        Vendor_Item_No_CaptionLbl: Label 'Vendor Item No.';
        VendorCaption_Control1117300015Lbl: Label 'Vendor';
        VendorCaptionLbl: Label 'Vendor';
        with_Inventory_an_Sales_in_the_BranchesCaptionLbl: Label 'with Inventory an Sales in the Branches';
        firstSecondSalesPeriodLbl: Label 'erster Verkaufszeitraum %1, zweiter Verkaufszeitraum %2', Comment = '%1 first sales period, %2 second sales period';
        FirstPeriod_G: Text[30];
        Period1_G: Text[30];
        Period2_G: Text[30];
        SecondPeriod_G: Text[30];
        CompName_G: Text[50];
}

