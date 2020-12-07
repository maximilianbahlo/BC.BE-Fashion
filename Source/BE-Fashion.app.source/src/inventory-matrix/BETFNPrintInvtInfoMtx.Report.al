/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
report 5079316 "BET FN Print Invt Info Mtx"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PrintInventoryInformMatrix.rdlc';
    Caption = 'Print Inventory Inform. Matrix';

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            column(COMPANYNAME; CompanyName())
            {
            }
            column(WORKDATE; WorkDate())
            {
            }
            column(USERID; UserId())
            {
            }
            column(VendorItemNo_G; VendorItemNo_G)
            {
            }
            column(Item_GTNo2; Item_GT."No. 2")
            {
            }
            column(Item_GT_Brand; Item_GT."BET FN Brand")
            {
            }
            column(Item_GT__Unit_Price_; Item_GT."Unit Price")
            {
            }
            column(ItemCat_GT_Code_________ItemCat_GT_Description; ItemCat_GT.Code + ' ' + ItemCat_GT.Description)
            {
            }
            column(ColourSizeRun; TempInventoryMatrixTest_GT.Colour + '  ' + ColourText_G)
            {
            }
            column(LocationCode; TempInventoryMatrixTest_GT."Location Code")
            {
            }
            column(Size1_Caption; TempInventoryMatrixTest_GT."Field 1")
            {
            }
            column(Size2_Caption; TempInventoryMatrixTest_GT."Field 2")
            {
            }
            column(Size3_Caption; TempInventoryMatrixTest_GT."Field 3")
            {
            }
            column(Size4_Caption; TempInventoryMatrixTest_GT."Field 4")
            {
            }
            column(Size5_Caption; TempInventoryMatrixTest_GT."Field 5")
            {
            }
            column(Size6_Caption; TempInventoryMatrixTest_GT."Field 6")
            {
            }
            column(Size7_Caption; TempInventoryMatrixTest_GT."Field 7")
            {
            }
            column(Size8_Caption; TempInventoryMatrixTest_GT."Field 8")
            {
            }
            column(Size9_Caption; TempInventoryMatrixTest_GT."Field 9")
            {
            }
            column(Size10_Caption; TempInventoryMatrixTest_GT."Field 10")
            {
            }
            column(Size11_Caption; TempInventoryMatrixTest_GT."Field 14")
            {
            }
            column(Size12_Caption; TempInventoryMatrixTest_GT."Field 15")
            {
            }
            column(Size13_Caption; TempInventoryMatrixTest_GT."Field 16")
            {
            }
            column(Size14_Caption; TempInventoryMatrixTest_GT."Field 17")
            {
            }
            column(Size15_Caption; TempInventoryMatrixTest_GT."Field 18")
            {
            }
            column(Size16_Caption; TempInventoryMatrixTest_GT."Field 19")
            {
            }
            column(Size17_Caption; TempInventoryMatrixTest_GT."Field 20")
            {
            }
            column(Size18_Caption; TempInventoryMatrixTest_GT."Field 18")
            {
            }
            column(Size19_Caption; TempInventoryMatrixTest_GT."Field 19")
            {
            }
            column(Size20_Caption; TempInventoryMatrixTest_GT."Field 20")
            {
            }
            column(Size21_Caption; TempInventoryMatrixTest_GT."Field 21")
            {
            }
            column(Size22_Caption; TempInventoryMatrixTest_GT."Field 22")
            {
            }
            column(Size23_Caption; TempInventoryMatrixTest_GT."Field 23")
            {
            }
            column(Size24_Caption; TempInventoryMatrixTest_GT."Field 24")
            {
            }
            column(Size25_Caption; TempInventoryMatrixTest_GT."Field 25")
            {
            }
            column(Size26_Caption; TempInventoryMatrixTest_GT."Field 26")
            {
            }
            column(Size27_Caption; TempInventoryMatrixTest_GT."Field 27")
            {
            }
            column(Size28_Caption; TempInventoryMatrixTest_GT."Field 28")
            {
            }
            column(Size29_Caption; TempInventoryMatrixTest_GT."Field 29")
            {
            }
            column(Size30_Caption; TempInventoryMatrixTest_GT."Field 30")
            {
            }
            column(Size31_Caption; TempInventoryMatrixTest_GT."Field 31")
            {
            }
            column(Size32_Caption; TempInventoryMatrixTest_GT."Field 32")
            {
            }
            column(Size33_Caption; TempInventoryMatrixTest_GT."Field 33")
            {
            }
            column(Size34_Caption; TempInventoryMatrixTest_GT."Field 34")
            {
            }
            column(Size35_Caption; TempInventoryMatrixTest_GT."Field 35")
            {
            }
            column(Size36_Caption; TempInventoryMatrixTest_GT."Field 36")
            {
            }
            column(Size37_Caption; TempInventoryMatrixTest_GT."Field 37")
            {
            }
            column(Size38_Caption; TempInventoryMatrixTest_GT."Field 38")
            {
            }
            column(Size39_Caption; TempInventoryMatrixTest_GT."Field 39")
            {
            }
            column(Size40_Caption; TempInventoryMatrixTest_GT."Field 40")
            {
            }
            column(SizeQuantity_01_1; TempInventoryMatrix_GT."Field 1")
            {
            }
            column(SizeQuantity_02_1; TempInventoryMatrix_GT."Field 2")
            {
            }
            column(SizeQuantity_03_1; TempInventoryMatrix_GT."Field 3")
            {
            }
            column(SizeQuantity_04_1; TempInventoryMatrix_GT."Field 4")
            {
            }
            column(SizeQuantity_05_1; TempInventoryMatrix_GT."Field 5")
            {
            }
            column(SizeQuantity_06_1; TempInventoryMatrix_GT."Field 6")
            {
            }
            column(SizeQuantity_07_1; TempInventoryMatrix_GT."Field 7")
            {
            }
            column(SizeQuantity_08_1; TempInventoryMatrix_GT."Field 8")
            {
            }
            column(SizeQuantity_09_1; TempInventoryMatrix_GT."Field 9")
            {
            }
            column(SizeQuantity_10_1; TempInventoryMatrix_GT."Field 10")
            {
            }
            column(SizeQuantity_11_1; TempInventoryMatrix_GT."Field 11")
            {
            }
            column(SizeQuantity_12_1; TempInventoryMatrix_GT."Field 12")
            {
            }
            column(SizeQuantity_13_1; TempInventoryMatrix_GT."Field 13")
            {
            }
            column(SizeQuantity_14_1; TempInventoryMatrix_GT."Field 14")
            {
            }
            column(SizeQuantity_15_1; TempInventoryMatrix_GT."Field 15")
            {
            }
            column(SizeQuantity_16_1; TempInventoryMatrix_GT."Field 16")
            {
            }
            column(SizeQuantity_17_1; TempInventoryMatrix_GT."Field 17")
            {
            }
            column(SizeQuantity_18_1; TempInventoryMatrix_GT."Field 18")
            {
            }
            column(SizeQuantity_19_1; TempInventoryMatrix_GT."Field 19")
            {
            }
            column(SizeQuantity_20_1; TempInventoryMatrix_GT."Field 20")
            {
            }
            column(SizeQuantity_21_1; TempInventoryMatrix_GT."Field 21")
            {
            }
            column(SizeQuantity_22_1; TempInventoryMatrix_GT."Field 22")
            {
            }
            column(SizeQuantity_23_1; TempInventoryMatrix_GT."Field 23")
            {
            }
            column(SizeQuantity_24_1; TempInventoryMatrix_GT."Field 24")
            {
            }
            column(SizeQuantity_25_1; TempInventoryMatrix_GT."Field 25")
            {
            }
            column(SizeQuantity_26_1; TempInventoryMatrix_GT."Field 26")
            {
            }
            column(SizeQuantity_27_1; TempInventoryMatrix_GT."Field 27")
            {
            }
            column(SizeQuantity_28_1; TempInventoryMatrix_GT."Field 28")
            {
            }
            column(SizeQuantity_29_1; TempInventoryMatrix_GT."Field 29")
            {
            }
            column(SizeQuantity_30_1; TempInventoryMatrix_GT."Field 30")
            {
            }
            column(SizeQuantity_31_1; TempInventoryMatrix_GT."Field 31")
            {
            }
            column(SizeQuantity_32_1; TempInventoryMatrix_GT."Field 32")
            {
            }
            column(SizeQuantity_33_1; TempInventoryMatrix_GT."Field 33")
            {
            }
            column(SizeQuantity_34_1; TempInventoryMatrix_GT."Field 34")
            {
            }
            column(SizeQuantity_35_1; TempInventoryMatrix_GT."Field 35")
            {
            }
            column(SizeQuantity_36_1; TempInventoryMatrix_GT."Field 36")
            {
            }
            column(SizeQuantity_37_1; TempInventoryMatrix_GT."Field 37")
            {
            }
            column(SizeQuantity_38_1; TempInventoryMatrix_GT."Field 38")
            {
            }
            column(SizeQuantity_39_1; TempInventoryMatrix_GT."Field 39")
            {
            }
            column(SizeQuantity_40_1; TempInventoryMatrix_GT."Field 40")
            {
            }
            column(ColourSizeRun_Control1117300066; TempInventoryMatrix_GT.Colour + '  ' + ColourText_G)
            {
            }
            column(LocationCode_Control1117300067; TempInventoryMatrix_GT."Location Code")
            {
            }
            column(TempInventoryMatrix_GT__Size_Run_; TempInventoryMatrix_GT."Size Run")
            {
            }
            column(LineType; TempInventoryMatrix_GT."Line Type")
            {
                OptionCaption = 'Size,Inventory,Sale,Purch. Order,Transit,Purchase,Sales Order, ,Available,Free Available,Keep on Stock,Keep on Stock new';
                OptionMembers = "<Size",Inventory,Sale,"Purch. Order",Transit,Purchase,"Sales Order"," ",Available,"Free Available","Keep on Stock","Keep on Stock new>";
            }
            column(SizeQuantity_01_2; TempInventoryMatrix_GT."Field 1")
            {
            }
            column(SizeQuantity_02_2; TempInventoryMatrix_GT."Field 2")
            {
            }
            column(SizeQuantity_03_2; TempInventoryMatrix_GT."Field 3")
            {
            }
            column(SizeQuantity_04_2; TempInventoryMatrix_GT."Field 4")
            {
            }
            column(SizeQuantity_05_2; TempInventoryMatrix_GT."Field 5")
            {
            }
            column(SizeQuantity_06_2; TempInventoryMatrix_GT."Field 6")
            {
            }
            column(SizeQuantity_07_2; TempInventoryMatrix_GT."Field 7")
            {
            }
            column(SizeQuantity_08_2; TempInventoryMatrix_GT."Field 8")
            {
            }
            column(SizeQuantity_09_2; TempInventoryMatrix_GT."Field 9")
            {
            }
            column(SizeQuantity_10_2; TempInventoryMatrix_GT."Field 10")
            {
            }
            column(SizeQuantity_11_2; TempInventoryMatrix_GT."Field 11")
            {
            }
            column(SizeQuantity_12_2; TempInventoryMatrix_GT."Field 12")
            {
            }
            column(SizeQuantity_13_2; TempInventoryMatrix_GT."Field 13")
            {
            }
            column(SizeQuantity_14_2; TempInventoryMatrix_GT."Field 14")
            {
            }
            column(SizeQuantity_15_2; TempInventoryMatrix_GT."Field 15")
            {
            }
            column(SizeQuantity_16_2; TempInventoryMatrix_GT."Field 16")
            {
            }
            column(SizeQuantity_17_2; TempInventoryMatrix_GT."Field 17")
            {
            }
            column(SizeQuantity_18_2; TempInventoryMatrix_GT."Field 18")
            {
            }
            column(SizeQuantity_19_2; TempInventoryMatrix_GT."Field 19")
            {
            }
            column(SizeQuantity_20_2; TempInventoryMatrix_GT."Field 20")
            {
            }
            column(SizeQuantity_21_2; TempInventoryMatrix_GT."Field 21")
            {
            }
            column(SizeQuantity_22_2; TempInventoryMatrix_GT."Field 22")
            {
            }
            column(SizeQuantity_23_2; TempInventoryMatrix_GT."Field 23")
            {
            }
            column(SizeQuantity_24_2; TempInventoryMatrix_GT."Field 24")
            {
            }
            column(SizeQuantity_25_2; TempInventoryMatrix_GT."Field 25")
            {
            }
            column(SizeQuantity_26_2; TempInventoryMatrix_GT."Field 26")
            {
            }
            column(SizeQuantity_27_2; TempInventoryMatrix_GT."Field 27")
            {
            }
            column(SizeQuantity_28_2; TempInventoryMatrix_GT."Field 28")
            {
            }
            column(SizeQuantity_29_2; TempInventoryMatrix_GT."Field 29")
            {
            }
            column(SizeQuantity_30_2; TempInventoryMatrix_GT."Field 30")
            {
            }
            column(SizeQuantity_31_2; TempInventoryMatrix_GT."Field 31")
            {
            }
            column(SizeQuantity_32_2; TempInventoryMatrix_GT."Field 32")
            {
            }
            column(SizeQuantity_33_2; TempInventoryMatrix_GT."Field 33")
            {
            }
            column(SizeQuantity_34_2; TempInventoryMatrix_GT."Field 34")
            {
            }
            column(SizeQuantity_35_2; TempInventoryMatrix_GT."Field 35")
            {
            }
            column(SizeQuantity_36_2; TempInventoryMatrix_GT."Field 36")
            {
            }
            column(SizeQuantity_37_2; TempInventoryMatrix_GT."Field 37")
            {
            }
            column(SizeQuantity_38_2; TempInventoryMatrix_GT."Field 38")
            {
            }
            column(SizeQuantity_39_2; TempInventoryMatrix_GT."Field 39")
            {
            }
            column(SizeQuantity_40_2; TempInventoryMatrix_GT."Field 40")
            {
            }
            column(LocationCode_Control1117300102; TempInventoryMatrix_GT."Location Code")
            {
            }
            column(SumText_G; SumText_G)
            {
            }
            column(TempInventoryMatrix_GT__Total_Quantity_; TempInventoryMatrix_GT."Total Quantity")
            {
                DecimalPlaces = 0 : 0;
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Sample_ReportingCaption; Sample_ReportingCaptionLbl)
            {
            }
            column(Item_InfomatrixCaption; Item_InfomatrixCaptionLbl)
            {
            }
            column(Shows_Inventory__Purchase__Sale__Sales_Order_and_Purchase_Order_for_all_sizes_of_an_item_Caption; Shows_Inventory__Purchase__Sale__Sales_Order_and_Purchase_Order_for_all_sizes_of_an_item_CaptionLbl)
            {
            }
            column(Grouped_by_Item_Variant_and_LocationCaption; Grouped_by_Item_Variant_and_LocationCaptionLbl)
            {
            }
            column(Item_InfomatrixCaption_Control1117300055; Item_InfomatrixCaption_Control1117300055Lbl)
            {
            }
            column(Company_Caption; Company_CaptionLbl)
            {
            }
            column(DateCaption; DateCaptionLbl)
            {
            }
            column(UserCaption; UserCaptionLbl)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(ItemCaption; ItemCaptionLbl)
            {
            }
            column(BrandCaption; BrandCaptionLbl)
            {
            }
            column(Unit_PriceCaption; Unit_PriceCaptionLbl)
            {
            }
            column(Item_CategoryCaption; Item_CategoryCaptionLbl)
            {
            }
            column(Total_QuantityCaption; Total_QuantityCaptionLbl)
            {
            }
            column(Line_TypeCaption; Line_TypeCaptionLbl)
            {
            }
            column(Vend_____House_ColourCaption; Vend_____House_ColourCaptionLbl)
            {
            }
            column(LocationCaption; LocationCaptionLbl)
            {
            }
            column(Integer_Number; Number)
            {
            }
            column(TempInventoryMatrix_GTLineType; TempInventoryMatrix_GT."Line Type")
            {
            }
            column(ItemNoCaption; ItemNoCaptionLbl)
            {
            }
            column(ColourCaption; ColourCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            var
                ColAss_LT: Record "BET FN Colours Assigned";
                Colours_LT: Record "BET FN Colour";
                Vendor_LT: Record Vendor;
            begin
                if First_G then begin
                    TempInventoryMatrix_GT.Find('-');
                    First_G := false;
                end else
                    TempInventoryMatrix_GT.Next();

                if TempInventoryMatrix_GT."Line Type" = TempInventoryMatrix_GT."Line Type"::Size then begin
                    NewSizeRun_G := true;
                    TempInventoryMatrixTest_GT.Get(TempInventoryMatrix_GT."Line No.");
                end else
                    NewSizeRun_G := false;

                Item_GT.Get(TempInventoryMatrix_GT."Item No.");
                VendorItemNo_G := Item_GT."Vendor Item No.";
                Description_G := Item_GT.Description;

                if ColAss_LT.Get(TempInventoryMatrix_GT."Item No.", TempInventoryMatrix_GT.Colour) then begin
                    if Colours_LT.Get(ColAss_LT."Statistic Colour Code") then
                        ColourText_G := Colours_LT.Description
                    else
                        ColourText_G := '';
                end else
                    ColourText_G := '';

                Vendor_LT.Get(Item_GT."Vendor No.");
                VendorNo_G := Vendor_LT."No.";
                VendorName_G := Vendor_LT.Name;

                if ItemCat_GT.Get(Item_GT."Item Category Code") then;

                if (TempInventoryMatrix_GT."Location Code" = '') and
                   (TempInventoryMatrix_GT."Line Type" <> TempInventoryMatrix_GT."Line Type"::Size)
                then
                    SumText_G := SumLbl
                else
                    SumText_G := '';
            end;

            trigger OnPreDataItem()
            begin
                FirstSizeRun_G := true;

                TempInventoryMatrix_GT.Reset();
                //!!TempInventoryMatrix_GT.SetCurrentKey("Item No.",Colour,"Size Run","Item Category Code");
                TempInventoryMatrixTest_GT.Reset();
                //!!TempInventoryMatrixTest_GT.SetCurrentKey("Item No.",Colour,"Size Run","Item Category Code");

                Integer.SetRange(Number, 1, TempInventoryMatrix_GT.Count());
                First_G := true;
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
        Item_GT: Record Item;
        ItemCat_GT: Record "Item Category";
        TempInventoryMatrix_GT: Record "BET FN Inventory Matrix" temporary;
        TempInventoryMatrixTest_GT: Record "BET FN Inventory Matrix" temporary;
        VendorItemNo_G: Code[50];
        Description_G: Text[50];
        ColourText_G: Text[50];
        NewSizeRun_G: Boolean;
        VendorNo_G: Code[20];
        VendorName_G: Text[50];
        FirstSizeRun_G: Boolean;
        First_G: Boolean;
        LineFilter_G: Code[250];
        SumText_G: Text[30];
        ColourFilterText_G: Text[30];
        SizeRunFilterText_G: Text[30];
        SumLbl: Label 'Sum';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Sample_ReportingCaptionLbl: Label 'Sample Reporting';
        Item_InfomatrixCaptionLbl: Label 'Item Infomatrix';
        Shows_Inventory__Purchase__Sale__Sales_Order_and_Purchase_Order_for_all_sizes_of_an_item_CaptionLbl: Label 'Shows Inventory, Purchase, Sale, Sales Order and Purchase Order for all sizes of an item.';
        Grouped_by_Item_Variant_and_LocationCaptionLbl: Label 'Grouped by Item Variant and Location';
        Item_InfomatrixCaption_Control1117300055Lbl: Label 'Item Infomatrix';
        Company_CaptionLbl: Label 'Company:';
        DateCaptionLbl: Label 'Date';
        UserCaptionLbl: Label 'User';
        PageCaptionLbl: Label 'Page';
        ItemCaptionLbl: Label 'Item';
        BrandCaptionLbl: Label 'Brand';
        Unit_PriceCaptionLbl: Label 'Unit Price';
        Item_CategoryCaptionLbl: Label 'Item Category';
        Total_QuantityCaptionLbl: Label 'Total Quantity';
        Line_TypeCaptionLbl: Label 'Line Type';
        Vend_____House_ColourCaptionLbl: Label 'Vend.- / House-Colour';
        LocationCaptionLbl: Label 'Location';
        ItemNoCaptionLbl: Label 'Item No.';
        ColourCaptionLbl: Label 'Colour';

    [Scope('OnPrem')]
    procedure TypeToShow(LineFilter_P: Code[250]; ColourFilterText_P: Text[30]; SizeRunFilterText_P: Text[30])
    begin
        LineFilter_G := LineFilter_P;
        ColourFilterText_G := ColourFilterText_P;
        SizeRunFilterText_G := SizeRunFilterText_P;
    end;

    [Scope('OnPrem')]
    procedure FillInventoryMatrixTable(var InventoryMatrix_PT: Record "BET FN Inventory Matrix")
    begin
        TempInventoryMatrix_GT.Reset();
        TempInventoryMatrix_GT.DeleteAll();
        TempInventoryMatrixTest_GT.Reset();
        TempInventoryMatrixTest_GT.DeleteAll();

        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.SetFilter("Line Type", LineFilter_G);
        InventoryMatrix_PT.SetFilter("Size Run", SizeRunFilterText_G);
        InventoryMatrix_PT.SetFilter(Colour, ColourFilterText_G);
        InventoryMatrix_PT.SetFilter("Line Type", '<>%1', InventoryMatrix_PT."Line Type"::" ");
        //InventoryMatrix_PT.setfilter("Line Type",'<>%1',InventoryMatrix_PT."Line Type" :: Size);
        if InventoryMatrix_PT.Find('-') then
            repeat
                TempInventoryMatrix_GT.Init();
                TempInventoryMatrix_GT.TransferFields(InventoryMatrix_PT);
                TempInventoryMatrix_GT.Insert();
                TempInventoryMatrixTest_GT.Init();
                TempInventoryMatrixTest_GT.TransferFields(InventoryMatrix_PT);
                TempInventoryMatrixTest_GT.Insert();
            until InventoryMatrix_PT.Next() = 0;
    end;
}

