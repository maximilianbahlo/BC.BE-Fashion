/// <summary>
/// [nos]
/// Modules: 
/// </summary>
report 5079395 "BET FN NOS Order Matrix"
{

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/NOSOrderMatrix.rdlc';

    Caption = 'NOS Order Matrix';
    Extensible = true;
    Permissions = tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Company Information" = r,
                      tabledata "Item" = r,
                      tabledata "Payment Method" = r,
                      tabledata "Purchase Header" = rm,
                      tabledata "Purchase Line" = r,
                      tabledata "Salesperson/Purchaser" = r,
                      tabledata "Shipment Method" = r,
                      tabledata "Vendor" = r;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            CalcFields = Amount, "Amount Including VAT";
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(Order));
            RequestFilterFields = "No.", "Order Date";
            column(NUMMER_____DELCHR_DELCHR_DELCHR_DELCHR_Vendor_GT__Fax_No_____________________________________________; '@@NUMMER ' + DelChr(DelChr(DelChr(DelChr(Vendor_GT."Fax No.", '=', '-'), '=', '/'), '=', ' '), '=', '\') + '@@')
            {
            }
            column(JOBANFANG___; '@@JOBANFANG@@')
            {
            }
            column(TypeText_G; TypeText_G)
            {
            }
            column(EinkaufVon_G_1_; EinkaufVon_G[1])
            {
            }
            column(DocNoText_G; DocNoText_G)
            {
            }
            column(DateText_G; DateText_G)
            {
            }
            column(Purchase_Header__No__; "No.")
            {
            }
            column(Purchase_Header__Order_Date_; "Order Date")
            {
            }
            column(Purchase_Header__Buy_from_Vendor_No__; "Buy-from Vendor No.")
            {
            }
            column(VendorNoText_G; VendorNoText_G)
            {
            }
            column(ContactText_G; ContactText_G)
            {
            }
            column(PurchName_G; PurchName_G)
            {
            }
            column(COPYSTR_DELCHR_CompanyInfo_GT__Post_Code_______________CompanyInfo_GT_City_1_30_; CopyStr(DelChr(CompanyInfo_GT."Post Code", '=', ' ') + ' ' + CompanyInfo_GT.City, 1, 30))
            {
            }
            column(CompanyInfo_GT_Address; CompanyInfo_GT.Address)
            {
            }
            column(CompanyInfo_GT_Name; CompanyInfo_GT.Name)
            {
            }
            column(CompanyInfo_GT__Phone_No__; CompanyInfo_GT."Phone No.")
            {
            }
            column(CompanyInfo_GT__Fax_No__; CompanyInfo_GT."Fax No.")
            {
            }
            column(ExpReceiptText_G; ExpReceiptText_G)
            {
            }
            column(Purchase_Header__Expected_Receipt_Date_; "Expected Receipt Date")
            {
            }
            column(LieferAnAdr_G_1_; LieferAnAdr_G[1])
            {
            }
            column(LieferAnAdr_G_2_; LieferAnAdr_G[2])
            {
            }
            column(LieferAnAdr_G_3_; LieferAnAdr_G[3])
            {
            }
            column(LieferAnAdr_G_4_; LieferAnAdr_G[4])
            {
            }
            column(LieferAnAdr_G_5_; LieferAnAdr_G[5])
            {
            }
            column(LieferAnAdr_G_6_; LieferAnAdr_G[6])
            {
            }
            column(LieferAnAdr_G_7_; LieferAnAdr_G[7])
            {
            }
            column(LieferAnAdr_G_8_; LieferAnAdr_G[8])
            {
            }
            column(EinkaufVon_G_3_; EinkaufVon_G[3])
            {
            }
            column(EinkaufVon_G_5_; EinkaufVon_G[5])
            {
            }
            column(EinkaufVon_G_7_; EinkaufVon_G[7])
            {
            }
            column(EinkaufVon_G_2_; EinkaufVon_G[2])
            {
            }
            column(EinkaufVon_G_4_; EinkaufVon_G[4])
            {
            }
            column(EinkaufVon_G_6_; EinkaufVon_G[6])
            {
            }
            column(Telefax____Vendor_GT__Fax_No__; 'Telefax: ' + Vendor_GT."Fax No.")
            {
            }
            column(CompanyInfo_GT_Picture; CompanyInfo_GT.Picture)
            {
            }
            column(Phone_Caption; Phone_CaptionLbl)
            {
            }
            column(Telefax_Caption; Telefax_CaptionLbl)
            {
            }
            column(Invoice_Address_Caption; Invoice_Address_CaptionLbl)
            {
            }
            column(Delivery_Address_Caption; Delivery_Address_CaptionLbl)
            {
            }
            column(Please_quote_in_all_correspondence_Caption; Please_quote_in_all_correspondence_CaptionLbl)
            {
            }
            column(all_location_on_one_page__among_each_other_Caption; all_location_on_one_page__among_each_other_CaptionLbl)
            {
            }
            column(new_page_per_colourCaption; new_page_per_colourCaptionLbl)
            {
            }
            column(no_internal_Item_DescriptionCaption; no_internal_Item_DescriptionCaptionLbl)
            {
            }
            column(no_internal_Item_No_Caption; no_internal_Item_No_CaptionLbl)
            {
            }
            column(no_internal_colourCaption; no_internal_colourCaptionLbl)
            {
            }
            column(Vendor_Item_No____Form_ModelCaption; Vendor_Item_No____Form_ModelCaptionLbl)
            {
            }
            column(V20_sizes_in_rasterCaption; V20_sizes_in_rasterCaptionLbl)
            {
            }
            column(Adjustments__Caption; Adjustments__CaptionLbl)
            {
            }
            column(landscap_formatCaption; landscap_formatCaptionLbl)
            {
            }
            column(Purchase_Header_Document_Type; "Document Type")
            {
            }
            dataitem("Größen"; "Integer")
            {
                DataItemTableView = sorting(Number) order(ascending);
                MaxIteration = 10000;
                dataitem(Mengen; "Integer")
                {
                    DataItemTableView = sorting(Number) order(ascending);
                    MaxIteration = 10000;
                    column(CompanyInfo_GT_Name_Control268; CompanyInfo_GT.Name)
                    {
                    }
                    column(CompanyInfo_GT_Address_Control269; CompanyInfo_GT.Address)
                    {
                    }
                    column(COPYSTR_DELCHR_CompanyInfo_GT__Post_Code_______________CompanyInfo_GT_City_1_30__Control270; CopyStr(DelChr(CompanyInfo_GT."Post Code", '=', ' ') + ' ' + CompanyInfo_GT.City, 1, 30))
                    {
                    }
                    column(DocNoText_G_Control271; DocNoText_G)
                    {
                    }
                    column(Purchase_Header___No__; "Purchase Header"."No.")
                    {
                    }
                    column(Purchase_Header___Buy_from_Vendor_No__; "Purchase Header"."Buy-from Vendor No.")
                    {
                    }
                    column(DateText_G_Control274; DateText_G)
                    {
                    }
                    column(Purchase_Header___Order_Date_; "Purchase Header"."Order Date")
                    {
                    }
                    column(Purchase_Header___Pay_to_Name_2_; "Purchase Header"."Pay-to Name 2")
                    {
                    }
                    column(Wert___CurrencyText_G; 'Wert ' + CurrencyText_G)
                    {
                    }
                    column(PriceText_G; PriceText_G)
                    {
                    }
                    column(ItemDescText_G; ItemDescText_G)
                    {
                    }
                    column(ColourText_G; ColourText_G)
                    {
                    }
                    column(IhrText_G; IhrText_G)
                    {
                    }
                    column(TypeText_G_Control47; TypeText_G)
                    {
                    }
                    column(CompanyInfo_GT_Name_Control79; CompanyInfo_GT.Name)
                    {
                    }
                    column(CompanyInfo_GT_Address_Control87; CompanyInfo_GT.Address)
                    {
                    }
                    column(COPYSTR_DELCHR_CompanyInfo_GT__Post_Code_______________CompanyInfo_GT_City_1_30__Control88; CopyStr(DelChr(CompanyInfo_GT."Post Code", '=', ' ') + ' ' + CompanyInfo_GT.City, 1, 30))
                    {
                    }
                    column(Wert___CurrencyText_G_Control125; 'Wert ' + CurrencyText_G)
                    {
                    }
                    column(PriceText_G_Control53; PriceText_G)
                    {
                    }
                    column(ItemDescText_G_Control127; ItemDescText_G)
                    {
                    }
                    column(ColourText_G_Control124; ColourText_G)
                    {
                    }
                    column(IhrText_G_Control123; IhrText_G)
                    {
                    }
                    column(DocNoText_G_Control75; DocNoText_G)
                    {
                    }
                    column(DateText_G_Control76; DateText_G)
                    {
                    }
                    column(Purchase_Header___No___Control77; "Purchase Header"."No.")
                    {
                    }
                    column(Purchase_Header___Order_Date__Control78; "Purchase Header"."Order Date")
                    {
                    }
                    column(TypeText_G_Control63; TypeText_G)
                    {
                    }
                    column(Purchase_Header___Pay_to_Name_2__Control1117300000; "Purchase Header"."Pay-to Name 2")
                    {
                    }
                    column(Purchase_Header___Buy_from_Vendor_No___Control1117300001; "Purchase Header"."Buy-from Vendor No.")
                    {
                    }
                    column(Wert___CurrencyText_G_Control7; 'Wert ' + CurrencyText_G)
                    {
                    }
                    column(PriceText_G_Control19; PriceText_G)
                    {
                    }
                    column(ItemDescText_G_Control32; ItemDescText_G)
                    {
                    }
                    column(ColourText_G_Control34; ColourText_G)
                    {
                    }
                    column(IhrText_G_Control37; IhrText_G)
                    {
                    }
                    column(InvM_G_1_; InvM_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_2_; InvM_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_3_; InvM_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_5_; InvM_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_6_; InvM_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_4_; InvM_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_8_; InvM_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_7_; InvM_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_9_; InvM_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_10_; InvM_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(PurchLine3_GT__No__; PurchLine3_GT."No.")
                    {
                    }
                    column(ColourText2_G; ColourText2_G)
                    {
                    }
                    column(VendorItemNo_G; VendorItemNo_G)
                    {
                    }
                    column(SizeMatrix_G_10_; SizeMatrix_G[10])
                    {
                    }
                    column(SizeMatrix_G_9_; SizeMatrix_G[9])
                    {
                    }
                    column(SizeMatrix_G_8_; SizeMatrix_G[8])
                    {
                    }
                    column(SizeMatrix_G_7_; SizeMatrix_G[7])
                    {
                    }
                    column(SizeMatrix_G_6_; SizeMatrix_G[6])
                    {
                    }
                    column(SizeMatrix_G_5_; SizeMatrix_G[5])
                    {
                    }
                    column(SizeMatrix_G_4_; SizeMatrix_G[4])
                    {
                    }
                    column(SizeMatrix_G_3_; SizeMatrix_G[3])
                    {
                    }
                    column(SizeMatrix_G_2_; SizeMatrix_G[2])
                    {
                    }
                    column(SizeMatrix_G_1_; SizeMatrix_G[1])
                    {
                    }
                    column(LineTotal_G; LineTotal_G)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PurchLine3_GT__Direct_Unit_Cost_; PurchLine3_GT."Direct Unit Cost")
                    {
                    }
                    column(LineAmount_G; LineAmount_G)
                    {
                    }
                    column(PurchLine3_GT__Line_Discount___; PurchLine3_GT."Line Discount %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(PosNo_G; PosNo_G)
                    {
                    }
                    column(ItemDesc_G; ItemDesc_G)
                    {
                    }
                    column(SizeMatrix_G_17_; SizeMatrix_G[17])
                    {
                    }
                    column(InvM_G_17_; InvM_G[17])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_16_; InvM_G[16])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_16_; SizeMatrix_G[16])
                    {
                    }
                    column(InvM_G_15_; InvM_G[15])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_15_; SizeMatrix_G[15])
                    {
                    }
                    column(InvM_G_14_; InvM_G[14])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_14_; SizeMatrix_G[14])
                    {
                    }
                    column(InvM_G_13_; InvM_G[13])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_13_; SizeMatrix_G[13])
                    {
                    }
                    column(InvM_G_12_; InvM_G[12])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_12_; SizeMatrix_G[12])
                    {
                    }
                    column(InvM_G_11_; InvM_G[11])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_11_; SizeMatrix_G[11])
                    {
                    }
                    column(SizeMatrix_G_18_; SizeMatrix_G[18])
                    {
                    }
                    column(InvM_G_18_; InvM_G[18])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_19_; SizeMatrix_G[19])
                    {
                    }
                    column(InvM_G_19_; InvM_G[19])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_20_; SizeMatrix_G[20])
                    {
                    }
                    column(InvM_G_20_; InvM_G[20])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(PurchLine3_GT__No___Control417; PurchLine3_GT."No.")
                    {
                    }
                    column(ColourText2_G_Control418; ColourText2_G)
                    {
                    }
                    column(VendorItemNo_G_Control419; VendorItemNo_G)
                    {
                    }
                    column(SizeMatrix_G_10__Control157; SizeMatrix_G[10])
                    {
                    }
                    column(SizeMatrix_G_9__Control160; SizeMatrix_G[9])
                    {
                    }
                    column(SizeMatrix_G_8__Control167; SizeMatrix_G[8])
                    {
                    }
                    column(SizeMatrix_G_7__Control169; SizeMatrix_G[7])
                    {
                    }
                    column(SizeMatrix_G_6__Control174; SizeMatrix_G[6])
                    {
                    }
                    column(SizeMatrix_G_5__Control176; SizeMatrix_G[5])
                    {
                    }
                    column(SizeMatrix_G_4__Control195; SizeMatrix_G[4])
                    {
                    }
                    column(SizeMatrix_G_3__Control196; SizeMatrix_G[3])
                    {
                    }
                    column(SizeMatrix_G_2__Control199; SizeMatrix_G[2])
                    {
                    }
                    column(SizeMatrix_G_1__Control201; SizeMatrix_G[1])
                    {
                    }
                    column(InvM_G_1__Control206; InvM_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_2__Control210; InvM_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_3__Control211; InvM_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_5__Control212; InvM_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_6__Control213; InvM_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_4__Control214; InvM_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_8__Control215; InvM_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_7__Control216; InvM_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_9__Control217; InvM_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_10__Control218; InvM_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(PosNo_G_Control446; PosNo_G)
                    {
                    }
                    column(ItemDesc_G_Control530; ItemDesc_G)
                    {
                    }
                    column(LineTotal_G_Control1117300002; LineTotal_G)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PurchLine3_GT__Direct_Unit_Cost__Control1117300003; PurchLine3_GT."Direct Unit Cost")
                    {
                    }
                    column(PurchLine3_GT__Line_Discount____Control1117300004; PurchLine3_GT."Line Discount %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(LineAmount_G_Control1117300005; LineAmount_G)
                    {
                    }
                    column(LineAmount_G_Control198; LineAmount_G)
                    {
                    }
                    column(LineTotal_G_Control202; LineTotal_G)
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_10__Control385; SizeMatrix_G[10])
                    {
                    }
                    column(SizeMatrix_G_9__Control387; SizeMatrix_G[9])
                    {
                    }
                    column(SizeMatrix_G_8__Control389; SizeMatrix_G[8])
                    {
                    }
                    column(SizeMatrix_G_7__Control391; SizeMatrix_G[7])
                    {
                    }
                    column(SizeMatrix_G_6__Control393; SizeMatrix_G[6])
                    {
                    }
                    column(SizeMatrix_G_5__Control395; SizeMatrix_G[5])
                    {
                    }
                    column(SizeMatrix_G_4__Control398; SizeMatrix_G[4])
                    {
                    }
                    column(SizeMatrix_G_3__Control399; SizeMatrix_G[3])
                    {
                    }
                    column(SizeMatrix_G_2__Control401; SizeMatrix_G[2])
                    {
                    }
                    column(SizeMatrix_G_1__Control403; SizeMatrix_G[1])
                    {
                    }
                    column(InvM_G_1__Control405; InvM_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_2__Control406; InvM_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_3__Control407; InvM_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_5__Control408; InvM_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_6__Control409; InvM_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_4__Control410; InvM_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_8__Control411; InvM_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_7__Control412; InvM_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_9__Control440; InvM_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_10__Control482; InvM_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(LineTotal_G_Control413; LineTotal_G)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(LineAmount_G_Control415; LineAmount_G)
                    {
                    }
                    column(SizeMatrix_G_10__Control295; SizeMatrix_G[10])
                    {
                    }
                    column(SizeMatrix_G_9__Control297; SizeMatrix_G[9])
                    {
                    }
                    column(InvM_G_9__Control299; InvM_G[9])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_10__Control300; InvM_G[10])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_8__Control303; SizeMatrix_G[8])
                    {
                    }
                    column(InvM_G_8__Control305; InvM_G[8])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_7__Control307; SizeMatrix_G[7])
                    {
                    }
                    column(InvM_G_7__Control309; InvM_G[7])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_17__Control311; SizeMatrix_G[17])
                    {
                    }
                    column(SizeMatrix_G_16__Control312; SizeMatrix_G[16])
                    {
                    }
                    column(SizeMatrix_G_18__Control313; SizeMatrix_G[18])
                    {
                    }
                    column(SizeMatrix_G_19__Control314; SizeMatrix_G[19])
                    {
                    }
                    column(SizeMatrix_G_20__Control315; SizeMatrix_G[20])
                    {
                    }
                    column(SizeMatrix_G_6__Control318; SizeMatrix_G[6])
                    {
                    }
                    column(InvM_G_6__Control325; InvM_G[6])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_15__Control335; SizeMatrix_G[15])
                    {
                    }
                    column(SizeMatrix_G_5__Control336; SizeMatrix_G[5])
                    {
                    }
                    column(InvM_G_5__Control338; InvM_G[5])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_14__Control341; SizeMatrix_G[14])
                    {
                    }
                    column(SizeMatrix_G_4__Control343; SizeMatrix_G[4])
                    {
                    }
                    column(InvM_G_4__Control344; InvM_G[4])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_13__Control347; SizeMatrix_G[13])
                    {
                    }
                    column(SizeMatrix_G_3__Control348; SizeMatrix_G[3])
                    {
                    }
                    column(InvM_G_3__Control350; InvM_G[3])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_17__Control353; InvM_G[17])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_16__Control354; InvM_G[16])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_15__Control355; InvM_G[15])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_14__Control356; InvM_G[14])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_13__Control357; InvM_G[13])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_18__Control358; InvM_G[18])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_19__Control359; InvM_G[19])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_20__Control360; InvM_G[20])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_12__Control369; InvM_G[12])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_12__Control370; SizeMatrix_G[12])
                    {
                    }
                    column(SizeMatrix_G_2__Control371; SizeMatrix_G[2])
                    {
                    }
                    column(InvM_G_2__Control373; InvM_G[2])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(InvM_G_11__Control377; InvM_G[11])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(SizeMatrix_G_11__Control378; SizeMatrix_G[11])
                    {
                    }
                    column(SizeMatrix_G_1__Control380; SizeMatrix_G[1])
                    {
                    }
                    column(InvM_G_1__Control382; InvM_G[1])
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(Discount__Caption; Discount__CaptionLbl)
                    {
                    }
                    column(QuantityCaption; QuantityCaptionLbl)
                    {
                    }
                    column(Pos_Caption; Pos_CaptionLbl)
                    {
                    }
                    column(Discount__Caption_Control420; Discount__Caption_Control420Lbl)
                    {
                    }
                    column(QuantityCaption_Control121; QuantityCaption_Control121Lbl)
                    {
                    }
                    column(Pos_Caption_Control436; Pos_Caption_Control436Lbl)
                    {
                    }
                    column(Discount__Caption_Control18; Discount__Caption_Control18Lbl)
                    {
                    }
                    column(QuantityCaption_Control30; QuantityCaption_Control30Lbl)
                    {
                    }
                    column(Pos_Caption_Control437; Pos_Caption_Control437Lbl)
                    {
                    }
                    column(TotalCaption; TotalCaptionLbl)
                    {
                    }
                    column(TotalCaption_Control416; TotalCaption_Control416Lbl)
                    {
                    }
                    column(Mengen_Number; Number)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        repeat
                            if
                             (PurchLine3_GT."No." = OldItem_G) and
                             (PurchLine3_GT."BET FN Size Run" = OldSizeRun_G) and
                             (PurchLine3_GT."Vendor Item No." = OldVendorItemNo_G) and
                             (PurchLine3_GT."Direct Unit Cost" = OldDirectUnitCost_G) and
                             (PurchLine3_GT."Line Discount %" = OldLineDiscountPerc_G)
                            then
                                p_G := PurchLine3_GT.Next()
                        until (p_G = 0) or
                              ((PurchLine3_GT."No." <> OldItem_G) or
                               (PurchLine3_GT."BET FN Size Run" <> OldSizeRun_G) or
                               (PurchLine3_GT."Vendor Item No." <> OldVendorItemNo_G) or
                               (PurchLine3_GT."Direct Unit Cost" <> OldDirectUnitCost_G) or
                               (PurchLine3_GT."Line Discount %" <> OldLineDiscountPerc_G));

                        if p_G = 0 then
                            CurrReport.Break();

                        PurchLine4_GT.Reset();
                        PurchLine4_GT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "Location Code");

                        PurchLine4_GT.SetRange("Document Type", PurchLine3_GT."Document Type");
                        PurchLine4_GT.SetRange("Document No.", PurchLine3_GT."Document No.");
                        PurchLine4_GT.SetRange(Type, PurchLine3_GT.Type);
                        PurchLine4_GT.SetRange("No.", PurchLine3_GT."No.");
                        PurchLine4_GT.SetRange("BET FN Size Run", PurchLine3_GT."BET FN Size Run");
                        PurchLine4_GT.SetRange("Direct Unit Cost", PurchLine3_GT."Direct Unit Cost");
                        PurchLine4_GT.SetRange("Line Discount %", PurchLine3_GT."Line Discount %");

                        LineTotal_G := 0;
                        for i_G := 1 to 20 do begin
                            InvM_G[i_G] := 0;
                            if SizeMatrix_G[i_G] <> '' then begin
                                PurchLine4_GT.SetRange("BET FN Size", SizeMatrix_G[i_G]);
                                if PurchLine4_GT.Find('-') then begin
                                    PurchLine4_GT.CalcSums("Outstanding Quantity", "Outstanding Amount");
                                    InvM_G[i_G] := PurchLine4_GT."Outstanding Quantity";
                                    InvS_G[i_G] := InvS_G[i_G] + PurchLine4_GT."Outstanding Quantity";
                                    LineTotal_G := LineTotal_G + PurchLine4_GT."Outstanding Quantity";
                                    LineAmount_G := LineAmount_G + PurchLine4_GT."Outstanding Amount";
                                end;
                            end;
                        end;
                        RowTotal_G := RowTotal_G + LineTotal_G;

                        // für Ausdruck:
                        // Lieferdatum
                        LiefMon_G := '';
                        if PurchLine3_GT."Expected Receipt Date" <> 0D then begin
                            Mon_G := Date2DMY(PurchLine3_GT."Expected Receipt Date", 2);
                            MonText_G := Format(Mon_G);
                            if StrLen(MonText_G) = 1 then
                                MonText_G := CopyStr('0' + MonText_G, 1, MaxStrLen(MonText_G));
                            Year_G := Date2DMY(PurchLine3_GT."Expected Receipt Date", 3);
                            LiefMon_G := MonText_G + '/' + CopyStr(Format(Year_G, 4), 3, 2);
                        end;

                        VendorItemNo_G := '';
                        if PurchLine3_GT."Vendor Item No." <> '' then
                            if CopyStr(PurchLine3_GT."No.", 5, 5) <> '99998' then
                                VendorItemNo_G := DelChr(PurchLine3_GT."Vendor Item No.", '>', ' ') + ' ';

                        if (PurchLine3_GT.Type = PurchLine3_GT.Type::Item) and
                           Item_GT.Get(PurchLine3_GT."No.")
                        then
                            ItemDesc_G := CopyStr(PurchLine3_GT.Description + ' ' + PurchLine3_GT."Description 2", 1, MaxStrLen(ItemDesc_G))
                        else
                            Clear(ItemDesc_G);

                        OldItem_G := PurchLine3_GT."No.";
                        OldSizeRun_G := PurchLine3_GT."BET FN Size Run";
                        OldDirectUnitCost_G := PurchLine3_GT."Direct Unit Cost";
                        OldVendorItemNo_G := CopyStr(PurchLine3_GT."Vendor Item No.", 1, MaxStrLen(OldVendorItemNo_G));
                        OldLineDiscountPerc_G := PurchLine3_GT."Line Discount %";
                    end;

                    trigger OnPreDataItem()
                    begin
                        PurchLine3_GT.Reset();
                        PurchLine3_GT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "Location Code");

                        PurchLine3_GT.SetRange("Document Type", PurchLine1_GT."Document Type");
                        PurchLine3_GT.SetRange("Document No.", PurchLine1_GT."Document No.");
                        PurchLine3_GT.SetRange(Type, PurchLine1_GT.Type);
                        PurchLine3_GT.SetRange("BET FN Size Run", PurchLine2_GT."BET FN Size Run");
                        if not PurchLine3_GT.Find('-') then
                            CurrReport.Skip();

                        OldItem_G := '';
                        OldSizeRun_G := '';
                        OldDirectUnitCost_G := 0;
                        p_G := 1;
                        Clear(OldVendorItemNo_G);

                        //  use rdlc instead
                        // CurrReport.CreateTotals(InvM_G);
                        // CurrReport.CreateTotals(LineAmount_G);
                        // CurrReport.CreateTotals(LineTotal_G);
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    NoSizesAssignedErr: Label 'No Sizes assigned.';
                    TooMuchSizesInSizeRunErr: Label 'More than 20 sizes in size run.';
                begin
                    // Das ist die Schleife je Größengang,
                    // unterschiedliche Artikel sind zulässig:

                    repeat
                        if PurchLine2_GT."BET FN Size Run" = OldSizeRun_G then
                            p_G := PurchLine2_GT.Next();
                    until (p_G = 0) or (PurchLine2_GT."BET FN Size Run" <> OldSizeRun_G);
                    // jetzt ist nächster Größengang gefunden oder Orderzeilenende erreicht

                    if p_G = 0 then
                        CurrReport.Break()
                    else begin
                        SizesAssi_GT.SetRange("Size Run", PurchLine2_GT."BET FN Size Run");
                        k_G := 0;
                        if SizesAssi_GT.Find('-') then
                            k_G := SizesAssi_GT.Count(); // k_G = max. Anzahl Größen je Größengang
                        if k_G = 0 then
                            Error(NoSizesAssignedErr);
                        Clear(SizeMatrix_G);
                        RowTotal_G := 0;
                        i_G := 1;
                        // Heraussuchen der verwendeteten Größen des Größenganges,
                        // egal welcher Artikel
                        PurchLine3_GT.SetRange("Document Type", PurchLine2_GT."Document Type");
                        PurchLine3_GT.SetRange("Document No.", PurchLine2_GT."Document No.");
                        PurchLine3_GT.SetRange(Type, PurchLine2_GT.Type);
                        PurchLine3_GT.SetRange("BET FN Size Run", PurchLine2_GT."BET FN Size Run");
                        repeat
                            PurchLine3_GT.SetRange(PurchLine3_GT."BET FN Size", SizesAssi_GT.Size);
                            if PurchLine3_GT.Find('-') then begin
                                SizeMatrix_G[i_G] := SizesAssi_GT.Size;
                                i_G := i_G + 1;
                                k_G := k_G - 1;
                            end;
                            l_G := SizesAssi_GT.Next();
                        until (l_G = 0) or (i_G > 21) or (k_G = 0);
                        if i_G > 21 then
                            Error(TooMuchSizesInSizeRunErr);
                        OldSizeRun_G := PurchLine2_GT."BET FN Size Run";
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    PurchLine1_GT.Reset();
                    PurchLine2_GT.Reset();
                    PurchLine1_GT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "Location Code");
                    PurchLine2_GT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "Location Code");

                    SizesAssi_GT.SetCurrentKey("Size Run", Sequence, Size);

                    // erste Artikelorderzeile finden
                    PurchLine1_GT.SetRange("Document Type", "Purchase Header"."Document Type");
                    PurchLine1_GT.SetRange("Document No.", "Purchase Header"."No.");
                    PurchLine1_GT.SetRange(Type, PurchLine1_GT.Type::Item);
                    PurchLine1_GT.SetFilter("No.", '<>%1', '');
                    PurchLine1_GT.SetFilter(Quantity, '<>0');
                    if not PurchLine1_GT.Find('-') then
                        CurrReport.Break();

                    // ersten Größengang finden
                    PurchLine2_GT.SetRange("Document Type", PurchLine1_GT."Document Type");
                    PurchLine2_GT.SetRange("Document No.", PurchLine1_GT."Document No.");
                    PurchLine2_GT.SetRange(Type, PurchLine1_GT.Type);
                    if PurchLine2_GT.Find('-') then;
                end;
            }
            dataitem(Textnummer; "Purchase Line")
            {
                DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "Location Code") where(Type = const(" "), "No." = filter(<> ''));
                column(Textnummer_Document_Type; "Document Type")
                {
                }
                column(Textnummer_Document_No_; "Document No.")
                {
                }
                column(Textnummer_Line_No_; "Line No.")
                {
                }
                dataitem(Textzeile; "Purchase Line")
                {
                    DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("Document No."), "Line No." = field("Line No.");
                    DataItemTableView = sorting("Document Type", "Document No.", "Line No.") where(Type = const(" "));
                    column(Textzeile_Description; Description)
                    {
                    }
                    column(Textzeile_Document_Type; "Document Type")
                    {
                    }
                    column(Textzeile_Document_No_; "Document No.")
                    {
                    }
                    column(Textzeile_Line_No_; "Line No.")
                    {
                    }
                }
            }
            dataitem(Sachzeile; "Purchase Line")
            {
                DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                DataItemLinkReference = "Purchase Header";
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.") where(Type = const("G/L Account"));
                column(Wert___CurrencyText_G_Control153; 'Wert ' + CurrencyText_G)
                {
                }
                column(Sachzeile__No__; "No.")
                {
                }
                column(Sachzeile_Description; Description)
                {
                }
                column(Sachzeile_Amount; Amount)
                {
                }
                column(Sachzeile_Quantity; Quantity)
                {
                }
                column(Sachzeile__Direct_Unit_Cost_; "Direct Unit Cost")
                {
                }
                column(Sachzeile__Line_Discount___; "Line Discount %")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PosNo_G_Control463; PosNo_G)
                {
                }
                column(Sachzeile__No__Caption; FieldCaption("No."))
                {
                }
                column(Sachzeile_DescriptionCaption; FieldCaption(Description))
                {
                }
                column(Sachzeile_QuantityCaption; FieldCaption(Quantity))
                {
                }
                column(Sachzeile__Direct_Unit_Cost_Caption; FieldCaption("Direct Unit Cost"))
                {
                }
                column(Disc___Caption; Disc___CaptionLbl)
                {
                }
                column(Pos_Caption_Control438; Pos_Caption_Control438Lbl)
                {
                }
                column(Sachzeile_Document_Type; "Document Type")
                {
                }
                column(Sachzeile_Document_No_; "Document No.")
                {
                }
                column(Sachzeile_Line_No_; "Line No.")
                {
                }
            }
            dataitem(FaxFooter; "Integer")
            {
                DataItemTableView = sorting(Number);
                MaxIteration = 1;
                column(JOBENDE___; '@@JOBENDE@@')
                {
                }
                column(FaxFooter_Number; Number)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                Clear(PosNo_G);
                // Allgemeine Daten:
                PurchName_G := '';
                if ("Purchaser Code" <> '') and
                   (Purchaser_GT.Get("Purchaser Code"))
                then
                    PurchName_G := CopyStr(Purchaser_GT.Name, 1, MaxStrLen(PurchName_G))
                else
                    Clear(PurchName_G);

                FormatAdr_GC.PurchHeaderShipTo(LieferAnAdr_G, "Purchase Header");
                FormatAdr_GC.PurchHeaderBuyFrom(EinkaufVon_G, "Purchase Header");

                LieferBez_G := '';
                HintShippingAgent_G := '';
                ShippingAgentText1_G := '';
                ShippingAgentText2_G := '';
                if "Language Code" = 'EN' then
                    IhrText_G := 'Your No.'
                else
                    IhrText_G := 'Ihre Art.-Nr.';
                if "Shipment Method Code" <> '' then begin
                    ShipmMethod_GT.Get("Shipment Method Code");
                    LieferBez_G := CopyStr(ShipmMethod_GT.Description, 1, MaxStrLen(LieferBez_G));
                end;
                ZahlBesch_G := '';

                if "Payment Method Code" <> '' then begin
                    PaymMethod_GT.Get("Payment Method Code");
                    ZahlBesch_G := CopyStr(PaymMethod_GT.Description, 1, MaxStrLen(ZahlBesch_G));
                end;

                Clear(TransText_G);
                Clear(TransDat_G);
                Clear(TransInfo_G);

                OldSizeRun_G := '';
                p_G := 1;

                CurrencyText_G := "Currency Code";
                if CurrencyText_G = '' then
                    CurrencyText_G := 'EUR';

                // Sprache
                case "Language Code" of
                    'EN':
                        begin
                            HintShippingAgent_G := 'ConCompanyInfo_GTtion:';
                            LocationText_G := 'Loc.';
                            TypeText_G := 'ORDER';
                            VendorNoText_G := 'No. of Kreditor:';
                            PaymText_G := 'Payment';
                            BankNameText_G := 'Bank:';
                            BankBLZText_G := 'Bank Account:';
                            AccountText_G := 'Account No.:';
                            HerstDateText_G := 'Delivery date ex factory:';
                            HafenAbDateText_G := 'Delivery date from port:';
                            HafenAnDateText_G := 'Arrival date German port:';
                            AnkunftDateText_G := 'Arrival date Warehouse:';
                            VesselText_G := 'Vessel Name:';
                            DateText_G := 'Date:';
                            DocNoText_G := 'Order Number:';
                            ItemDescText_G := 'Article';
                            ColourText_G := 'Colour';
                            SizeText_G := 'Sizes';
                            PriceText_G := 'Price';
                        end;
                    else begin
                        HintShippingAgent_G := 'Bestätigung:';
                        LocationText_G := 'Lag.';
                        TypeText_G := 'BESTELLUNG';
                        VendorNoText_G := 'Kreditor Nr.:';
                        ContactText_G := 'Kontakt:';
                        ShipmText_G := 'Lieferung per:';
                        PaymText_G := 'Zahlungscode';
                        BankNameText_G := 'Bank:';
                        BankBLZText_G := 'Bankleitzahl:';
                        AccountText_G := 'Konto-Nr.:';
                        HerstDateText_G := 'Herstellung bis:';
                        HafenAbDateText_G := 'Abgang ab Hafen bis:';
                        HafenAnDateText_G := 'Ankunft Hafen Deutschland:';
                        AnkunftDateText_G := 'Ankunft beim Besteller bis:';
                        VesselText_G := 'Vessel Name:';
                        DateText_G := 'Bestellungsdatum:';
                        ExpReceiptText_G := 'Liefg. erwartet am:';
                        DocNoText_G := 'Bestellung Nr.:';
                        ItemDescText_G := 'Art.Nr.';
                        ColourText_G := 'Farbe';
                        SizeText_G := 'Größe';
                        PriceText_G := 'Preis';
                    end;
                end;

                if not CurrReport.Preview() then begin
                    "No. Printed" := "No. Printed" + 1;
                    Modify();
                end;

                Vendor_GT.Get("Buy-from Vendor No.");
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Send Fax"; SendFax_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Send fax';
                        ToolTip = 'Specifies the value of the Send fax field.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        SendFax_G := false;
    end;

    trigger OnPreReport()
    begin
        "Purchase Header" := PurchHeader_Gt;
        "Purchase Header".CopyFilters(PurchHeader_Gt);
    end;

    var
        SizesAssi_GT: Record "BET FN Sizes Assigned";
        CompanyInfo_GT: Record "Company Information";
        Item_GT: Record Item;
        PaymMethod_GT: Record "Payment Method";
        PurchHeader_Gt: Record "Purchase Header";
        PurchLine1_GT: Record "Purchase Line";
        PurchLine2_GT: Record "Purchase Line";
        PurchLine3_GT: Record "Purchase Line";
        PurchLine4_GT: Record "Purchase Line";
        Purchaser_GT: Record "Salesperson/Purchaser";
        ShipmMethod_GT: Record "Shipment Method";
        Vendor_GT: Record Vendor;
        FormatAdr_GC: Codeunit "Format Address";
        SendFax_G: Boolean;
        CurrencyText_G: Code[10];
        OldSizeRun_G: Code[10];
        SizeMatrix_G: array[20] of Code[10];
        OldItem_G: Code[20];
        TransDat_G: array[10] of Date;
        InvM_G: array[20] of Decimal;
        InvS_G: array[20] of Decimal;
        LineAmount_G: Decimal;
        LineTotal_G: Decimal;
        OldDirectUnitCost_G: Decimal;
        OldLineDiscountPerc_G: Decimal;
        RowTotal_G: Decimal;
        i_G: Integer;
        k_G: Integer;
        l_G: Integer;
        Mon_G: Integer;
        p_G: Integer;
        PosNo_G: Integer;
        Year_G: Integer;
        Adjustments__CaptionLbl: Label 'Adjustments :';
        all_location_on_one_page__among_each_other_CaptionLbl: Label '- all location on one page (among each other)';
        Delivery_Address_CaptionLbl: Label 'Delivery Address:';
        Disc___CaptionLbl: Label 'Disc. %';
        Discount__Caption_Control18Lbl: Label 'Discount %';
        Discount__Caption_Control420Lbl: Label 'Discount %';
        Discount__CaptionLbl: Label 'Discount %';
        Invoice_Address_CaptionLbl: Label 'Invoice Address:';
        landscap_formatCaptionLbl: Label '- landscap format';
        new_page_per_colourCaptionLbl: Label '- new page per colour';
        no_internal_colourCaptionLbl: Label '- no internal colour';
        no_internal_Item_DescriptionCaptionLbl: Label '- no internal Item Description';
        no_internal_Item_No_CaptionLbl: Label '- no internal Item No.';
        Phone_CaptionLbl: Label 'Phone:';
        Please_quote_in_all_correspondence_CaptionLbl: Label 'Please quote in all correspondence:';
        Pos_Caption_Control436Lbl: Label 'Pos.';
        Pos_Caption_Control437Lbl: Label 'Pos.';
        Pos_Caption_Control438Lbl: Label 'Pos.';
        Pos_CaptionLbl: Label 'Pos.';
        QuantityCaption_Control30Lbl: Label 'Quantity';
        QuantityCaption_Control121Lbl: Label 'Quantity';
        QuantityCaptionLbl: Label 'Quantity';
        Telefax_CaptionLbl: Label 'Telefax:';
        TotalCaption_Control416Lbl: Label 'Total';
        TotalCaptionLbl: Label 'Total';
        V20_sizes_in_rasterCaptionLbl: Label '- 20 sizes in raster';
        Vendor_Item_No____Form_ModelCaptionLbl: Label '- Vendor Item No. + Form/Model';
        MonText_G: Text[2];
        LiefMon_G: Text[5];
        OldVendorItemNo_G: Text[20];
        AccountText_G: Text[30];
        AnkunftDateText_G: Text[30];
        BankBLZText_G: Text[30];
        BankNameText_G: Text[30];
        ColourText2_G: Text[30];
        ColourText_G: Text[30];
        ContactText_G: Text[30];
        DateText_G: Text[30];
        DocNoText_G: Text[30];
        HafenAbDateText_G: Text[30];
        HafenAnDateText_G: Text[30];
        HerstDateText_G: Text[30];
        IhrText_G: Text[30];
        ItemDesc_G: Text[30];
        ItemDescText_G: Text[30];
        LieferBez_G: Text[30];
        LocationText_G: Text[30];
        PaymText_G: Text[30];
        PriceText_G: Text[30];
        PurchName_G: Text[30];
        ShipmText_G: Text[30];
        SizeText_G: Text[30];
        TransInfo_G: array[10] of Text[30];
        TypeText_G: Text[30];
        VendorNoText_G: Text[30];
        VesselText_G: Text[30];
        ZahlBesch_G: Text[30];
        EinkaufVon_G: array[8] of Text[50];
        ExpReceiptText_G: Text[50];
        LieferAnAdr_G: array[8] of Text[50];
        TransText_G: array[10] of Text[50];
        HintShippingAgent_G: Text[80];
        ShippingAgentText1_G: Text[80];
        ShippingAgentText2_G: Text[80];
        VendorItemNo_G: Text[150];

    /// <summary>
    /// DefPurchHeader.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure DefPurchHeader(PurchHeader_PT: Record "Purchase Header")
    begin
        PurchHeader_Gt := PurchHeader_PT;
        PurchHeader_Gt.CopyFilters(PurchHeader_PT);
    end;
}

