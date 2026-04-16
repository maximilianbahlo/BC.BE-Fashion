/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
report 5079375 "BET FN Physical Invt Diff Lt"
{

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Excel;
    RDLCLayout = 'layout/PhysInventoryDiffList.rdlc';
    ExcelLayout = 'layout/PhysInventoryDiffList.xlsx';

    Caption = 'Phys. Inventory Diff. List';
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Vendor" = r;

    dataset
    {
        dataitem("Item Journal Line"; "Item Journal Line")
        {

#pragma warning disable AL0254            
            DataItemTableView = sorting("Journal Template Name", "Journal Batch Name", "Item Category Code", "Location Code") where("Phys. Inventory" = const(true));
#pragma warning restore AL0254
            RequestFilterFields = "Item Category Code";
            column(COMPANYNAME; CompanyName())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column("USERID"; UserId())
            {
            }
            column(Filter______GETFILTERS____; '(Filter: ' + GetFilters() + ')')
            {
            }
            column(Item_Category_Code___________ItemCat_GT_Description; "Item Category Code" + '  ' + ItemCat_GT.Description)
            {
            }
            column(Item_Category_Code___________ItemCat_GT_Description_Control1117300008; "Item Category Code" + '  ' + ItemCat_GT.Description)
            {
            }
            column(Item_Journal_Line__Item_No__; "Item No.")
            {
                IncludeCaption = true;
            }
            column(Item_Journal_Line__Location_Code_; "Location Code")
            {
                IncludeCaption = true;
            }
            column(Item_Journal_Line_Size; "BET FN Size")
            {
                IncludeCaption = true;
            }
            column(Item_Journal_Line__Size_Run_; "BET FN Size Run")
            {
                IncludeCaption = true;
            }
            column(Item_Journal_Line__Qty___Calculated__; "Qty. (Calculated)")
            {
                DecimalPlaces = 0 : 0;
                Caption = 'Quantity (Calculated)';
                IncludeCaption = true;

            }
            column(Item_Journal_Line__Qty___Phys__Inventory__; "Qty. (Phys. Inventory)")
            {
                DecimalPlaces = 0 : 0;
                IncludeCaption = true;
            }
            column(ExpPurchAmount_G; ExpPurchAmount_G)
            {
            }
            column(DiffQuantity_G; DiffQuantity_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(DiffPurchAmount_G; DiffPurchAmount_G)
            {
            }
            column(Item_Journal_Line_Description; Description)
            {
            }
            column(IdentNo_G; IdentNo_G)
            {
            }
            column(Item_Journal_Line__Vendor_Item_No__; "BET FN Vendor Item No 50")
            {
            }
            column(Vendor_No___________Vendor_GT_Name; "BET FN Vendor No" + ' ' + Vendor_GT.Name)
            {
            }
            column(Item_Journal_Line__Gross_Sales_Price__LCY__; "BET FN Gross Sales Price LCY")
            {
                Caption = 'Gross Sales Price (LCY)';
            }
            column(IdentCard_GT__Posting_Date_; PostingDate_G)
            {
            }
            column(Item_Journal_Line_Division; "BET FN Division")
            {
            }
            column(ColoursAssigned_GT__Colour_Text_; ColoursAssigned_GT."Colour Description")
            {
            }
            column(Item_Journal_Line__Unit_Cost_; "Unit Cost")
            {
                Caption = 'Unit Cost';
            }
            column(DiffQuantity_G_Control52; DiffQuantity_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(DiffPurchAmount_G_Control53; DiffPurchAmount_G)
            {
            }
            column(Item_Journal_Line__Qty___Calculated___Control1117300028; "Qty. (Calculated)")
            {
                DecimalPlaces = 0 : 0;
            }
            column(ExpPurchAmount_G_Control1117300029; ExpPurchAmount_G)
            {
                Caption = 'Purchase Amount (Calculated)';
            }
            column(Item_Journal_Line__Qty___Phys__Inventory___Control1117300030; "Qty. (Phys. Inventory)")
            {
                DecimalPlaces = 0 : 0;
            }
            column(ExpSalesAmount_G; ExpSalesAmount_G)
            {
            }
            column(PosDiff_G; PosDiff_G)
            {
                DecimalPlaces = 0 : 0;
                Caption = 'Positive Difference';
            }
            column(NegDiff_G; NegDiff_G)
            {
                DecimalPlaces = 0 : 0;
                Caption = 'Negative Difference';
            }
            column(CntPurchAmount_G; CntPurchAmount_G)
            {
            }
            column(CntSalesAmount_G; CntSalesAmount_G)
            {
            }
            column(PosDiffPurchAmount_G; PosDiffPurchAmount_G)
            {
                Caption = 'Positive Diff. Purch. Amount';
            }
            column(PosDiffSalesAmount_G; PosDiffSalesAmount_G)
            {
            }
            column(NegDiffPurchAmount_G; NegDiffPurchAmount_G)
            {
                Caption = 'Negative Diff. Purch. Amount';
            }
            column(NegDiffSalesAmount_G; NegDiffSalesAmount_G)
            {
                Caption = 'Negative Diff. Sales Amount';
            }
            column(PosDiffSalesAmount_G_NegDiffSalesAmount_G; PosDiffSalesAmount_G - NegDiffSalesAmount_G)
            {
            }
            column(Item_Journal_Line__Qty___Calculated___Control1117300044; "Qty. (Calculated)")
            {
                DecimalPlaces = 0 : 0;
            }
            column(Item_Journal_Line__Qty___Phys__Inventory___Control1117300046; "Qty. (Phys. Inventory)")
            {
                DecimalPlaces = 0 : 0;
            }
            column(ExpPurchAmount_G_Control1117300048; ExpPurchAmount_G)
            {
            }
            column(CntPurchAmount_G_Control1117300049; CntPurchAmount_G)
            {
            }
            column(ExpSalesAmount_G_Control1117300050; ExpSalesAmount_G)
            {
            }
            column(CntSalesAmount_G_Control1117300051; CntSalesAmount_G)
            {
            }
            column(PosDiff_G_Control1117300053; PosDiff_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(PosDiffPurchAmount_G_Control1117300054; PosDiffPurchAmount_G)
            {
            }
            column(PosDiffSalesAmount_G_Control1117300055; PosDiffSalesAmount_G)
            {
            }
            column(NegDiff_G_Control1117300057; NegDiff_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(NegDiffPurchAmount_G_Control1117300058; NegDiffPurchAmount_G)
            {
            }
            column(NegDiffSalesAmount_G_Control1117300059; NegDiffSalesAmount_G)
            {
            }
            column(DiffQuantity_G_Control1117300060; DiffQuantity_G)
            {
                DecimalPlaces = 0 : 0;
                Caption = 'Difference Quantity';
            }
            column(DiffPurchAmount_G_Control1117300061; DiffPurchAmount_G)
            {
                Caption = 'Difference Purchase Amount';
            }
            column(PosDiffSalesAmount_G_NegDiffSalesAmount_G_Control1117300063; PosDiffSalesAmount_G - NegDiffSalesAmount_G)
            {
            }
            column(Aggregation_of_the_values_for_each_Item_CategoryCaption; Aggregation_of_the_values_for_each_Item_CategoryCaptionLbl)
            {
            }
            column(DataItem1117300042; ListOfPhsysicalInvLbl)
            {
            }
            column(Physical_Inventory_Difference_ListCaption; Physical_Inventory_Difference_ListCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(Physical_Inventory_Difference_ListCaption_Control1117300064; Physical_Inventory_Difference_ListCaption_Control1117300064Lbl)
            {
            }
            column(Item_Cat_Caption; Item_Cat_CaptionLbl)
            {
            }
            column(Loc_Caption; Loc_CaptionLbl)
            {
            }
            column(Direct_Unit_CostCaption; Direct_Unit_CostCaptionLbl)
            {
            }
            column(Unit_PriceCaption; Unit_PriceCaptionLbl)
            {
            }
            column(Purch__Amount__Calc__Caption; Purch__Amount__Calc__CaptionLbl)
            {
            }
            column(Qty___Calc__Caption; Qty___Calc__CaptionLbl)
            {
            }
            column(Qty___Inv__Caption; Qty___Inv__CaptionLbl)
            {
            }
            column(Diff__QuantityCaption; Diff__QuantityCaptionLbl)
            {
            }
            column(Diff__AmountCaption; Diff__AmountCaptionLbl)
            {
            }
            column(Ident_No_Caption; Ident_No_CaptionLbl)
            {
            }
            column(VendorCaption; VendorCaptionLbl)
            {
            }
            column(Vendor_Item_No_Caption; Vendor_Item_No_CaptionLbl)
            {
            }
            column(ItemCaption; ItemCaptionLbl)
            {
            }
            column(DescriptionCaption; DescriptionCaptionLbl)
            {
            }
            column(ColourCaption; ColourCaptionLbl)
            {
            }
            column(SizeCaption; SizeCaptionLbl)
            {
            }
            column(Rec__DateCaption; Rec__DateCaptionLbl)
            {
            }
            column(Div_Caption; Div_CaptionLbl)
            {
            }
            column(NextCaption; NextCaptionLbl)
            {
            }
            column(Item_Cat_Caption_Control1117300009; Item_Cat_Caption_Control1117300009Lbl)
            {
            }
            column(Ident_No_Caption_Control1117300003; Ident_No_Caption_Control1117300003Lbl)
            {
            }
            column(VendorCaption_Control1117300007; VendorCaption_Control1117300007Lbl)
            {
            }
            column(Vendor_Item_No_Caption_Control1117300005; Vendor_Item_No_Caption_Control1117300005Lbl)
            {
            }
            column(ItemCaption_Control9; ItemCaption_Control9Lbl)
            {
            }
            column(DescriptionCaption_Control22; DescriptionCaption_Control22Lbl)
            {
            }
            column(ColourCaption_Control1117300017; ColourCaption_Control1117300017Lbl)
            {
            }
            column(SizeCaption_Control20; SizeCaption_Control20Lbl)
            {
            }
            column(Rec__DateCaption_Control1117300011; Rec__DateCaption_Control1117300011Lbl)
            {
            }
            column(Loc_Caption_Control10; Loc_Caption_Control10Lbl)
            {
            }
            column(Div_Caption_Control1117300013; Div_Caption_Control1117300013Lbl)
            {
            }
            column(Direct_Unit_CostCaption_Control1117300019; Direct_Unit_CostCaption_Control1117300019Lbl)
            {
            }
            column(Unit_PriceCaption_Control1117300001; Unit_PriceCaption_Control1117300001Lbl)
            {
            }
            column(Purch__Amount__Calc__Caption_Control33; Purch__Amount__Calc__Caption_Control33Lbl)
            {
            }
            column(Qty___Calc__Caption_Control21; Qty___Calc__Caption_Control21Lbl)
            {
            }
            column(Qty___Inv__Caption_Control31; Qty___Inv__Caption_Control31Lbl)
            {
            }
            column(Diff__QuantityCaption_Control39; Diff__QuantityCaption_Control39Lbl)
            {
            }
            column(Diff__AmountCaption_Control41; Diff__AmountCaption_Control41Lbl)
            {
            }
            column(Total_Item_Cat__Caption; Total_Item_Cat__CaptionLbl)
            {
            }
            column(QuantityCaption; QuantityCaptionLbl)
            {
            }
            column(Purch__AmountCaption; Purch__AmountCaptionLbl)
            {
            }
            column(Whole_Sales_AmountCaption; Whole_Sales_AmountCaptionLbl)
            {
            }
            column(CalculatedCaption; CalculatedCaptionLbl)
            {
            }
            column(Phys__InventoryCaption; Phys__InventoryCaptionLbl)
            {
            }
            column(DifferenceCaption; DifferenceCaptionLbl)
            {
            }
            column(differenceCaption_Control1117300026; differenceCaption_Control1117300026Lbl)
            {
            }
            column(DifferenceCaption_Control1117300027; DifferenceCaption_Control1117300027Lbl)
            {
            }
            column(Total_Sum_Caption; Total_Sum_CaptionLbl)
            {
            }
            column(DifferenceCaption_Control1117300072; DifferenceCaption_Control1117300072Lbl)
            {
            }
            column(differenceCaption_Control1117300073; differenceCaption_Control1117300073Lbl)
            {
            }
            column(DifferenceCaption_Control1117300074; DifferenceCaption_Control1117300074Lbl)
            {
            }
            column(QuantityCaption_Control1117300075; QuantityCaption_Control1117300075Lbl)
            {
            }
            column(Purch__AmountCaption_Control1117300076; Purch__AmountCaption_Control1117300076Lbl)
            {
            }
            column(Whole_Sales_AmountCaption_Control1117300077; Whole_Sales_AmountCaption_Control1117300077Lbl)
            {
            }
            column(CalculatedCaption_Control1117300078; CalculatedCaption_Control1117300078Lbl)
            {
            }
            column(Phys__InventoryCaption_Control1117300079; Phys__InventoryCaption_Control1117300079Lbl)
            {
            }
            column(Item_Journal_Line_Journal_Template_Name; "Journal Template Name")
            {
            }
            column(Item_Journal_Line_Journal_Batch_Name; "Journal Batch Name")
            {
            }
            column(Item_Journal_Line_Line_No_; "Line No.")
            {
            }
            column(Item_Journal_Line_Item_Category_Code; "Item Category Code")
            {
            }

            trigger OnAfterGetRecord()
            var
                ItemLedgerEntry_LT: Record "Item Ledger Entry";
            begin
                PostingDate_G := 0D;
                IdentNo_G := '';
                case "Item Journal Line"."BET FN Ident Nos Type Enum" of
                    "BET FN Ident Nos Type Enum"::Default:
                        ;
                    "BET FN Ident Nos Type Enum"::"Single Ident":
                        begin
                            IdentNo_G := "Serial No.";
                            ItemLedgerEntry_LT.Reset();
                            ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Expiration Date", "Lot No.", "Serial No.");
                            ItemLedgerEntry_LT.SetRange("Item No.", "Item No.");
                            ItemLedgerEntry_LT.SetRange("Variant Code", "Variant Code");
                            ItemLedgerEntry_LT.SetRange("Serial No.", "Serial No.");
                            if ItemLedgerEntry_LT.FindFirst() then
                                PostingDate_G := ItemLedgerEntry_LT."Posting Date";
                        end;

                    "Item Journal Line"."BET FN Ident Nos Type Enum"::"Group Ident":
                        begin
                            IdentNo_G := "Lot No.";
                            ItemLedgerEntry_LT.Reset();
                            ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Expiration Date", "Lot No.", "Serial No.");
                            ItemLedgerEntry_LT.SetRange("Item No.", "Item No.");
                            ItemLedgerEntry_LT.SetRange("Variant Code", "Variant Code");
                            ItemLedgerEntry_LT.SetRange("Lot No.", "Lot No.");
                            if ItemLedgerEntry_LT.FindFirst() then
                                PostingDate_G := ItemLedgerEntry_LT."Posting Date";
                        end;

                    "Item Journal Line"."BET FN Ident Nos Type Enum"::GTIN:
                        if "Item Journal Line"."BET FN GTIN Code" <> '' then
                            IdentNo_G := "Item Journal Line"."BET FN GTIN Code"
                        else begin
                            ItemReference.Reset();
                            ItemReference.BETFNSetGTINReferenceTypeFilter();
                            ItemReference.SetRange("Item No.", "Item No.");
                            ItemReference.SetRange("Variant Code", "Variant Code");

                            if ItemReference.Count() = 1 then begin
                                ItemReference.FindFirst();
                                IdentNo_G := ItemReference."Reference No.";
                            end;
                        end;
                end;

                if "Entry Type" = "Entry Type"::"Positive Adjmt." then begin
                    PosDiff_G := Quantity;
                    NegDiff_G := 0;
                end else begin
                    NegDiff_G := Quantity;
                    PosDiff_G := 0;
                end;
                PosDiffPurchAmount_G := PosDiff_G * "Unit Cost";
                PosDiffSalesAmount_G := PosDiff_G * "BET FN Gross Sales Price LCY";
                NegDiffPurchAmount_G := NegDiff_G * "Unit Cost";
                NegDiffSalesAmount_G := NegDiff_G * "BET FN Gross Sales Price LCY";

                DiffQuantity_G := "Qty. (Phys. Inventory)" - "Qty. (Calculated)";
                ExpPurchAmount_G := "Unit Cost" * "Qty. (Calculated)";
                ExpSalesAmount_G := "BET FN Gross Sales Price LCY" * "Qty. (Calculated)";
                CntPurchAmount_G := "Unit Cost" * "Qty. (Phys. Inventory)";
                CntSalesAmount_G := "BET FN Gross Sales Price LCY" * "Qty. (Phys. Inventory)";
                DiffPurchAmount_G := ("Qty. (Phys. Inventory)" - "Qty. (Calculated)") * "Unit Cost";


                Vendor_GT.Reset();
                if Vendor_GT.Get("BET FN Vendor No") then;

                ColoursAssigned_GT.Init();
                if ColoursAssigned_GT.Get("Item No.", "BET FN Colour") then;
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Journal Template Name", MBLZ_GT."Journal Template Name");
                SetRange("Journal Batch Name", MBLZ_GT."Journal Batch Name");
                // use rdlc instead
                // CurrReport.CreateTotals(ExpPurchAmount_G, ExpSalesAmount_G, DiffPurchAmount_G, DiffQuantity_G, PosDiff_G, NegDiff_G);
                // CurrReport.CreateTotals(PosDiffPurchAmount_G, PosDiffSalesAmount_G, NegDiffSalesAmount_G, NegDiffPurchAmount_G,
                //   CntPurchAmount_G, CntSalesAmount_G);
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
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
        ItemCat_GT: Record "Item Category";
        MBLZ_GT: Record "Item Journal Line";
        Vendor_GT: Record Vendor;
        IdentNo_G: Code[50];
        PostingDate_G: Date;
        CntPurchAmount_G: Decimal;
        CntSalesAmount_G: Decimal;
        DiffPurchAmount_G: Decimal;
        DiffQuantity_G: Decimal;
        ExpPurchAmount_G: Decimal;
        ExpSalesAmount_G: Decimal;
        NegDiff_G: Decimal;
        NegDiffPurchAmount_G: Decimal;
        NegDiffSalesAmount_G: Decimal;
        PosDiff_G: Decimal;
        PosDiffPurchAmount_G: Decimal;
        PosDiffSalesAmount_G: Decimal;
        Aggregation_of_the_values_for_each_Item_CategoryCaptionLbl: Label 'Aggregation of the values for each Item Category';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        CalculatedCaption_Control1117300078Lbl: Label 'Calculated';
        CalculatedCaptionLbl: Label 'Calculated';
        ColourCaption_Control1117300017Lbl: Label 'Colour';
        ColourCaptionLbl: Label 'Colour';
        DescriptionCaption_Control22Lbl: Label 'Description';
        DescriptionCaptionLbl: Label 'Description';
        Diff__AmountCaption_Control41Lbl: Label 'Diff. Amount';
        Diff__AmountCaptionLbl: Label 'Diff. Amount';
        Diff__QuantityCaption_Control39Lbl: Label 'Diff. Quantity';
        Diff__QuantityCaptionLbl: Label 'Diff. Quantity';
        differenceCaption_Control1117300026Lbl: Label '- difference';
        DifferenceCaption_Control1117300027Lbl: Label 'Difference';
        DifferenceCaption_Control1117300072Lbl: Label '+ Difference';
        differenceCaption_Control1117300073Lbl: Label '- difference';
        DifferenceCaption_Control1117300074Lbl: Label 'Difference';
        DifferenceCaptionLbl: Label '+ Difference';
        Direct_Unit_CostCaption_Control1117300019Lbl: Label 'Direct Unit Cost';
        Direct_Unit_CostCaptionLbl: Label 'Direct Unit Cost';
        Div_Caption_Control1117300013Lbl: Label 'Div.';
        Div_CaptionLbl: Label 'Div.';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        Ident_No_Caption_Control1117300003Lbl: Label 'Ident No.';
        Ident_No_CaptionLbl: Label 'Ident No.';
        Item_Cat_Caption_Control1117300009Lbl: Label 'Item Cat.';
        Item_Cat_CaptionLbl: Label 'Item Cat.';
        ItemCaption_Control9Lbl: Label 'Item';
        ItemCaptionLbl: Label 'Item';
        ListOfPhsysicalInvLbl: Label 'List of the Phsysical Inventory Differences subdivided into positive and negative differences and grouped by Item Categories';
        Loc_Caption_Control10Lbl: Label 'Loc.';
        Loc_CaptionLbl: Label 'Loc.';
        NextCaptionLbl: Label 'Next';
        PageCaptionLbl: Label 'Page';
        Phys__InventoryCaption_Control1117300079Lbl: Label 'Phys. Inventory';
        Phys__InventoryCaptionLbl: Label 'Phys. Inventory';
        Physical_Inventory_Difference_ListCaption_Control1117300064Lbl: Label 'Physical Inventory Difference List';
        Physical_Inventory_Difference_ListCaptionLbl: Label 'Physical Inventory Difference List';
        Purch__Amount__Calc__Caption_Control33Lbl: Label 'Purch. Amount (Calc.)';
        Purch__Amount__Calc__CaptionLbl: Label 'Purch. Amount (Calc.)';
        Purch__AmountCaption_Control1117300076Lbl: Label 'Purch. Amount';
        Purch__AmountCaptionLbl: Label 'Purch. Amount';
        Qty___Calc__Caption_Control21Lbl: Label 'Qty. (Calc.)';
        Qty___Calc__CaptionLbl: Label 'Qty. (Calc.)';
        Qty___Inv__Caption_Control31Lbl: Label 'Qty. (Inv.)';
        Qty___Inv__CaptionLbl: Label 'Qty. (Inv.)';
        QuantityCaption_Control1117300075Lbl: Label 'Quantity';
        QuantityCaptionLbl: Label 'Quantity';
        Rec__DateCaption_Control1117300011Lbl: Label 'Rec. Date';
        Rec__DateCaptionLbl: Label 'Rec. Date';
        SizeCaption_Control20Lbl: Label 'Size';
        SizeCaptionLbl: Label 'Size';
        Total_Item_Cat__CaptionLbl: Label 'Total Item Cat.:';
        Total_Sum_CaptionLbl: Label 'Total Sum:';
        Unit_PriceCaption_Control1117300001Lbl: Label 'Unit Price';
        Unit_PriceCaptionLbl: Label 'Unit Price';
        Vendor_Item_No_Caption_Control1117300005Lbl: Label 'Vendor Item No.';
        Vendor_Item_No_CaptionLbl: Label 'Vendor Item No.';
        VendorCaption_Control1117300007Lbl: Label 'Vendor';
        VendorCaptionLbl: Label 'Vendor';
        Whole_Sales_AmountCaption_Control1117300077Lbl: Label 'Whole Sales Amount';
        Whole_Sales_AmountCaptionLbl: Label 'Whole Sales Amount';

    procedure SetRec(var MBLZ_P: Record "Item Journal Line")
    begin
        MBLZ_GT := MBLZ_P;
    end;
}

