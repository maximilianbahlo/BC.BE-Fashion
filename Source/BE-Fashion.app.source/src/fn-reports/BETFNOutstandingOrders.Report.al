/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079360 "BET FN Outstanding Orders"
{
    // BEDAV CLI 08.04.16 Ticket 516 -> Bericht kompilierbar gemacht, Feld PurchaseLine."Quantity (Single)" entfernt

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/OutstandingOrders.rdlc';
    Caption = 'Outstanding Orders';

    dataset
    {
        dataitem(PurchLine; "Purchase Line")
        {
#pragma warning disable AL0254            
            DataItemTableView = sorting("Document Type", Type, "Buy-from Vendor No.", "No.", "Variant Code", "Location Code", "Item Category Code", "Expected Receipt Date", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Purchaser Code", "BET FN Due Date") where("Document Type" = const(Order), Type = const(Item));
#pragma warning restore AL0254
            RequestFilterFields = "Location Code", "Item Category Code", "BET FN Division", "BET FN Main Waregroup", "Buy-from Vendor No.", "Order Date", "BET FN Purchaser Code", "Document No.";
            column(Sortierung___________CURRENTKEY; 'Sortierung ' + ': ' + CurrentKey())
            {
            }
            column(Filter_____GETFILTERS; 'Filter : ' + GetFilters())
            {
            }
            column(USERID; UserId())
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 1))
            {
            }
            column(PurchLine__Document_No__; "Document No.")
            {
            }
            column(PurchLine__Location_Code_; "Location Code")
            {
            }
            column(PurchLine__Expected_Receipt_Date_; Format("Expected Receipt Date", 0, 1))
            {
            }
            column(PurchLine_Description; Description)
            {
            }
            column(PurchLine_Quantity; Quantity)
            {
            }
            column(PurchLine__Outstanding_Quantity_; "Outstanding Quantity")
            {
            }
            column(PurchLine__Vendor_Item_No__; "Vendor Item No.")
            {
            }
            column(PurchLine_Size; "BET FN Size")
            {
            }
            column(PurchLine__Size_Run_; "BET FN Size Run")
            {
            }
            column(Colour_GT_Description; Colour_GT.Description)
            {
            }
            column(PurchLine_Season; "BET FN Season")
            {
            }
            column(PurchLine__Item_Category_Code_; "Item Category Code")
            {
            }
            column(PurchLine__No__; "No.")
            {
            }
            column(PurchLine__Outstanding_Amount_; "Outstanding Amount")
            {
            }
            column(Vendor_GT_Name; Vendor_GT.Name)
            {
            }
            column(PurchLine__Order_Date_; Format("Order Date", 0, 1))
            {
            }
            column(CurrencyText_G; CurrencyText_G)
            {
            }
            column("Summe_für_Lieferant_____Vendor_GT_Name______"; 'Summe für Lieferant  ' + Vendor_GT.Name + ':')
            {
            }
            column(PurchLine_Quantity_Control1117300000; Quantity)
            {
            }
            column(PurchLine__Outstanding_Quantity__Control1117300001; "Outstanding Quantity")
            {
            }
            column(PurchLine__Outstanding_Amount__Control1117300003; "Outstanding Amount")
            {
            }
            column(CurrencyText_G_Control1117300008; CurrencyText_G)
            {
            }
            column(Gesamtsumme___; 'Gesamtsumme: ')
            {
            }
            column(PurchLine_Quantity_Control1117300004; Quantity)
            {
            }
            column(PurchLine__Outstanding_Quantity__Control1117300005; "Outstanding Quantity")
            {
            }
            column(PurchLine__Outstanding_Amount__Control1117300007; "Outstanding Amount")
            {
            }
            column(CurrencyText_G_Control1117300009; CurrencyText_G)
            {
            }
            column(Listed_in_detail_and_with_Totals_per_Vendor_Caption; Listed_in_detail_and_with_Totals_per_Vendor_CaptionLbl)
            {
            }
            column(List_of_the_outstanding_Purchase_OrdersCaption; List_of_the_outstanding_Purchase_OrdersCaptionLbl)
            {
            }
            column(Outstanding_OrdersCaption; Outstanding_OrdersCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Outstanding_OrdersCaption_Control21; Outstanding_OrdersCaption_Control21Lbl)
            {
            }
            column(PurchLine__Document_No__Caption; FieldCaption("Document No."))
            {
            }
            column(LocationCaption; LocationCaptionLbl)
            {
            }
            column(PurchLine__Expected_Receipt_Date_Caption; Format(ExpectRecDate_Lbl, 0, 1))
            {
            }
            column(PurchLine_DescriptionCaption; FieldCaption(Description))
            {
            }
            column(PurchLine_QuantityCaption; FieldCaption(Quantity))
            {
            }
            column(Outst__Qty_Caption; Outst__Qty_CaptionLbl)
            {
            }
            column(Vendor_Item_No_Caption; Vendor_Item_No_CaptionLbl)
            {
            }
            column(PurchLine_SizeCaption; FieldCaption("BET FN Size"))
            {
            }
            column(Size_RunCaption; Size_RunCaptionLbl)
            {
            }
            column(ColourCaption; ColourCaptionLbl)
            {
            }
            column(PurchLine_SeasonCaption; FieldCaption("BET FN Season"))
            {
            }
            column(Item_CategoryCaption; Item_CategoryCaptionLbl)
            {
            }
            column(Item_No_Caption; Item_No_CaptionLbl)
            {
            }
            column(Vendor_NameCaption; Vendor_NameCaptionLbl)
            {
            }
            column(Order_DateCaption; Order_DateCaptionLbl)
            {
            }
            column(Outst__AmountCaption; Outst__AmountCaptionLbl)
            {
            }
            column(CurrencyCaption; CurrencyCaptionLbl)
            {
            }
            column(PurchLine_Document_Type; "Document Type")
            {
            }
            column(PurchLine_Line_No_; "Line No.")
            {
            }
            column(PurchLine_Buy_from_Vendor_No_; "Buy-from Vendor No.")
            {
            }
            column(ShowDetails_G; ShowDetails_G)
            {
            }
            column(PurchLine_LotCode; "BET FN Lot Code")
            {
            }
            column(PurchLine_LotCode_Lbl; FieldCaption("BET FN Lot Code"))
            {
            }
            column(PurchLine_ShipDate; Format(ShippingDateETD_G, 0, 1))
            {
            }
            column(PurchLine_ShipDate_Lbl; ShipDate_Lbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if "Outstanding Quantity" = 0 then
                    CurrReport.Skip();
                if not Colour_GT.Get("BET FN Colour") then;

                if "Currency Code" <> '' then
                    CurrencyText_G := "Currency Code"
                else
                    CurrencyText_G := GLSetup_GT."LCY Code";

                if not Vendor_GT.Get(PurchLine."Buy-from Vendor No.") then
                    Vendor_GT.Init();

                if not ShowDetails_G then
                    if not IsDetail(PurchLine) then
                        CurrReport.Skip();

                //BEDAV CLI 08.04.16...
                Clear(ShippingDateETD_G);
                PurchaseHeader_LT.Reset();
                if PurchaseHeader_LT.Get("Document Type", "Document No.") then
                    ShippingDateETD_G := PurchaseHeader_LT."BET FN Shipping Date ETD";
                //...BEDAV CLI 08.04.16
            end;

            trigger OnPreDataItem()
            begin
                GLSetup_GT.Get();

                TempDetailBuffer_GTT.Reset();
                TempDetailBuffer_GTT.DeleteAll();
                TempPurchaseLineFilter_GTT.CopyFilters(PurchLine);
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
                    field("Show Details"; ShowDetails_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Details';
                        ToolTip = 'Specifies if the details will be shown.';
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

    var
        Colour_GT: Record "BET FN Colour";
        GLSetup_GT: Record "General Ledger Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        TempDetailBuffer_GTT: Record "Purchase Line" temporary;
        TempPurchaseLineFilter_GTT: Record "Purchase Line" temporary;
        Vendor_GT: Record Vendor;
        ShowDetails_G: Boolean;
        ShippingDateETD_G: Date;
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        ColourCaptionLbl: Label 'Colour';
        CurrencyCaptionLbl: Label 'Currency';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        ExpectRecDate_Lbl: Label 'Exp. Rec. Date';
        Item_CategoryCaptionLbl: Label 'Item Category';
        Item_No_CaptionLbl: Label 'Item No.';
        List_of_the_outstanding_Purchase_OrdersCaptionLbl: Label 'List of the outstanding Purchase Orders';
        Listed_in_detail_and_with_Totals_per_Vendor_CaptionLbl: Label 'Listed in detail and with Totals per Vendor.';
        LocationCaptionLbl: Label 'Location';
        Order_DateCaptionLbl: Label 'Order Date';
        Outst__AmountCaptionLbl: Label 'Outst. Amount';
        Outst__Qty_CaptionLbl: Label 'Outst. Qty.';
        Outstanding_OrdersCaption_Control21Lbl: Label 'Outstanding Orders';
        Outstanding_OrdersCaptionLbl: Label 'Outstanding Orders';
        ShipDate_Lbl: Label 'Ship. Date';
        Size_RunCaptionLbl: Label 'Size Run';
        Vendor_Item_No_CaptionLbl: Label 'Vendor Item No.';
        Vendor_NameCaptionLbl: Label 'Vendor Name';
        CurrencyText_G: Text[30];

    /// <summary>
    /// IsDetail.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IsDetail(var PurchaseLine_PT: Record "Purchase Line"): Boolean
    begin
        TempDetailBuffer_GTT.SetRange("Order Date", PurchaseLine_PT."Order Date");
        TempDetailBuffer_GTT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        TempDetailBuffer_GTT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        TempDetailBuffer_GTT.SetRange("No.", PurchaseLine_PT."No.");
        TempDetailBuffer_GTT.SetRange("Buy-from Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
        TempDetailBuffer_GTT.SetRange("Location Code", PurchaseLine_PT."Location Code");
        TempDetailBuffer_GTT.SetRange("Expected Receipt Date", PurchaseLine_PT."Expected Receipt Date");
        if TempDetailBuffer_GTT.IsEmpty() then begin
            TempDetailBuffer_GTT.Init();
            TempDetailBuffer_GTT := PurchaseLine_PT;
            TempDetailBuffer_GTT.Insert();
            CalcQuantity(PurchaseLine_PT);
            exit(true);
        end;
        exit(false);
    end;

    /// <summary>
    /// CalcQuantity.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure CalcQuantity(var PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseLine2_LT: Record "Purchase Line";
    begin
        PurchaseLine2_LT.Reset();
        PurchaseLine2_LT.CopyFilters(TempPurchaseLineFilter_GTT);
        PurchaseLine2_LT.SetRange("Order Date", PurchaseLine_PT."Order Date");
        PurchaseLine2_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine2_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine2_LT.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine2_LT.SetRange("Buy-from Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
        PurchaseLine2_LT.SetRange("Location Code", PurchaseLine_PT."Location Code");
        PurchaseLine2_LT.SetRange("Expected Receipt Date", PurchaseLine_PT."Expected Receipt Date");
        PurchaseLine2_LT.SetFilter("Outstanding Quantity", '<>%1', 0);

        if not PurchaseLine2_LT.IsEmpty() then begin

            //BEDAV CLI 08.04.16...
            //statt:  PurchaseLine2_LT.CalcSums(Quantity,"Outstanding Quantity","Outstanding Amount","Quantity (Single)");
            PurchaseLine2_LT.CalcSums(Quantity, "Outstanding Quantity", "Outstanding Amount");
            //BEDAV CLI 08.04.16...

            PurchaseLine_PT.Quantity := PurchaseLine2_LT.Quantity;
            PurchaseLine_PT."Outstanding Quantity" := PurchaseLine2_LT."Outstanding Quantity";
            PurchaseLine_PT."Outstanding Amount" := PurchaseLine2_LT."Outstanding Amount";
            //PurchaseLine_PT."Quantity (Single)" := PurchaseLine2_LT."Quantity (Single)"; //BEDAV CLI 08.04.16
        end;
    end;
}

