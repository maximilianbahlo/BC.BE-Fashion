/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
report 5079376 "BET FN Physical Invt Lt FN"
{

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PhysInventoryListFashion.rdlc';

    Caption = 'Phys. Inventory List Fashion';
    Extensible = true;
    Permissions = tabledata "Item Journal Line" = r,
                      tabledata "Item Journal Batch" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Reference" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#47994 Pending removal - not used anymore (will be removed in version 30.5)';
    ObsoleteTag = '27.5';


    dataset
    {
        dataitem("Item Journal Batch"; "Item Journal Batch")
        {
            DataItemTableView = sorting("Journal Template Name", Name);
            column(COMPANYNAME; CompanyName())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column("USERID"; UserId())
            {
            }
            column(Item_Journal_Batch__TABLENAME_______Item_Journal_Batch__GETFILTERS____; '(' + "Item Journal Batch".TableName() + ': ' + "Item Journal Batch".GetFilters() + ')')
            {
            }
            column(Alternatively_with_or_without_Calculated_QuantityCaption; Alternatively_with_or_without_Calculated_QuantityCaptionLbl)
            {
            }
            column(List_of_the_calculated_Inventory_Items_with_Ident_Numbers_EANCaption; List_of_the_calculated_Inventory_Items_with_Ident_Numbers_EANCaptionLbl)
            {
            }
            column(Physical_Inventory_List_with_Ident_No__EANCaption; Physical_Inventory_List_with_Ident_No__EANCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(Physical_Inventory_ListCaption; Physical_Inventory_ListCaptionLbl)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(Item_Journal_Batch_Journal_Template_Name; "Journal Template Name")
            {
            }
            column(Item_Journal_Batch_Name; Name)
            {
            }
            dataitem("Item Journal Line"; "Item Journal Line")
            {
                DataItemLink = "Journal Template Name" = field("Journal Template Name"), "Journal Batch Name" = field(Name);
                DataItemTableView = sorting("Journal Template Name", "Journal Batch Name", "Line No.");
                RequestFilterFields = "Location Code";
                column(Item_Journal_Batch__GETFILTERS____; '(' + "Item Journal Batch".GetFilters() + ')')
                {
                }
                column(Item_Journal_Line__GETFILTERS____; '(' + "Item Journal Line".GetFilters() + ')')
                {
                }
                column(Item_Journal_Line__Item_No__; "Item No.")
                {
                }
                column(Item_Journal_Line_Description; Description)
                {
                }
                column(Item_Journal_Line__Qty___Calculated__; "Qty. (Calculated)")
                {
                }
                column(Size_Run_________Size; "BET FN Size Run" + ' ' + "BET FN Size")
                {
                }
                column(Item_Journal_Line__Vendor_Item_No__; "BET FN Vendor Item No 50")
                {
                }
                column(IdentCard_GT__Posting_Date_; PostingDate_G)
                {
                }
                column(Item_Journal_Line_Division; "BET FN Division")
                {
                }
                column(CalcPurchAmount_G; CalcPurchAmount_G)
                {
                }
                column(CalcSalesAmount_G; CalcSalesAmount_G)
                {
                }
                column(IdentNo_G; IdentNo_G)
                {
                }
                column(Item_Journal_Line_Colour; "BET FN Colour")
                {
                }
                column(Item_Journal_Line_Description_Control29; Description)
                {
                }
                column(Item_Journal_Line__Item_No___Control30; "Item No.")
                {
                }
                column(Size_Run__________Size; "BET FN Size Run" + ' ' + "BET FN Size")
                {
                }
                column(Item_Journal_Line__Vendor_Item_No___Control1117300002; "BET FN Vendor Item No 50")
                {
                }
                column(IdentCard_GT__Posting_Date__Control1117300008; PostingDate_G)
                {
                }
                column(Item_Journal_Line_Division_Control1117300011; "BET FN Division")
                {
                }
                column(CalcPurchAmount_G_Control1117300015; CalcPurchAmount_G)
                {
                }
                column(CalcSalesAmount_G_Control1117300018; CalcSalesAmount_G)
                {
                }
                column(IdentNo_G_Control1117300000; IdentNo_G)
                {
                }
                column(Item_Journal_Line_Colour_Control1117300029; "BET FN Colour")
                {
                }
                column(CalcSalesAmount_G_Control1117300019; CalcSalesAmount_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Item_Journal_Line__Qty___Calculated___Control1117300020; "Qty. (Calculated)")
                {
                }
                column(CalcPurchAmount_G_Control1117300012; CalcPurchAmount_G)
                {
                }
                column(CalcPurchAmount_G_Control1117300023; CalcPurchAmount_G)
                {
                }
                column(CalcSalesAmount_G_Control1117300024; CalcSalesAmount_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Vendor_Item_No_Caption; Vendor_Item_No_CaptionLbl)
                {
                }
                column(Item_No_Caption; Item_No_CaptionLbl)
                {
                }
                column(DescriptionCaption; DescriptionCaptionLbl)
                {
                }
                column(Ident_No__EANCaption; Ident_No__EANCaptionLbl)
                {
                }
                column(Rec__DateCaption; Rec__DateCaptionLbl)
                {
                }
                column(SizeCaption; SizeCaptionLbl)
                {
                }
                column(Div_Caption; Div_CaptionLbl)
                {
                }
                column(Qty__Calc__Caption; Qty__Calc__CaptionLbl)
                {
                }
                column(Purch__AmountCaption; Purch__AmountCaptionLbl)
                {
                }
                column(Whole_Sales_AmountCaption; Whole_Sales_AmountCaptionLbl)
                {
                }
                column(Qty___Inv__Caption; Qty___Inv__CaptionLbl)
                {
                }
                column(ColourCaption; ColourCaptionLbl)
                {
                }
                column(TotalCaption; TotalCaptionLbl)
                {
                }
                column(TotalCaption_Control1117300026; TotalCaption_Control1117300026Lbl)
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

                trigger OnAfterGetRecord()
                var
                    ItemLedgerEntry_LT: Record "Item Ledger Entry";
                begin
                    PostingDate_G := 0D;
                    IdentNo_G := '';
                    case "BET FN Ident Nos Type Enum" of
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

                        "BET FN Ident Nos Type Enum"::"Group Ident":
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

                        "BET FN Ident Nos Type Enum"::GTIN:
                            begin
                                ItemReference.Init();

                                if "BET FN GTIN Code" <> '' then
                                    IdentNo_G := "BET FN GTIN Code"
                                else begin
                                    ItemReference.Reset();
                                    ItemReference.SetRange("Item No.", "Item No.");
                                    ItemReference.SetRange("Variant Code", "Variant Code");
                                    ItemReference.BETFNSetGTINReferenceTypeFilter();

                                    if ItemReference.Count() = 1 then begin
                                        ItemReference.FindFirst();
                                        IdentNo_G := ItemReference."Reference No.";
                                    end;
                                end;
                            end;
                    end;

                    CalcPurchAmount_G := ("Unit Cost" * "Qty. (Calculated)");
                    CalcSalesAmount_G := ("BET FN Gross Sales Price LCY" * "Qty. (Calculated)");
                end;

                trigger OnPreDataItem()
                begin
                    // CurrReport.CreateTotals("Qty. (Calculated)", CalcPurchAmount_G, CalcSalesAmount_G);  use rdlc instead
                end;
            }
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
                    field("Show Calculate Quantity"; ShowCalculateQuantity_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Quantity (Calculated)';
                        ToolTip = 'Specifies the calculated Print Quantity.';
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
        ShowCalculateQuantity_G := true;
    end;

    var
        ItemReference: Record "Item Reference";
        MBLZ_GT: Record "Item Journal Line";
        ShowCalculateQuantity_G: Boolean;
        IdentNo_G: Code[50];
        PostingDate_G: Date;
        CalcPurchAmount_G: Decimal;
        CalcSalesAmount_G: Decimal;
        Alternatively_with_or_without_Calculated_QuantityCaptionLbl: Label 'Alternatively with or without Calculated Quantity';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        ColourCaptionLbl: Label 'Colour';
        DescriptionCaptionLbl: Label 'Description';
        Div_CaptionLbl: Label 'Div.';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        Ident_No__EANCaptionLbl: Label 'Ident No./EAN';
        Item_No_CaptionLbl: Label 'Item No.';
        List_of_the_calculated_Inventory_Items_with_Ident_Numbers_EANCaptionLbl: Label 'List of the calculated Inventory Items with Ident Numbers/EAN';
        PageCaptionLbl: Label 'Page';
        Physical_Inventory_List_with_Ident_No__EANCaptionLbl: Label 'Physical Inventory List with Ident No./EAN';
        Physical_Inventory_ListCaptionLbl: Label 'Physical Inventory List';
        Purch__AmountCaptionLbl: Label 'Purch. Amount';
        Qty___Inv__CaptionLbl: Label 'Qty. (Inv.)';
        Qty__Calc__CaptionLbl: Label 'Qty.(Calc.)';
        Rec__DateCaptionLbl: Label 'Rec. Date';
        SizeCaptionLbl: Label 'Size';
        TotalCaption_Control1117300026Lbl: Label 'Total';
        TotalCaptionLbl: Label 'Total';
        Vendor_Item_No_CaptionLbl: Label 'Vendor Item No.';
        Whole_Sales_AmountCaptionLbl: Label 'Whole Sales Amount';

    procedure SetRec(var MBLZ_PT: Record "Item Journal Line")
    begin
        MBLZ_GT.SetRange("Journal Template Name", MBLZ_PT."Journal Template Name");
        MBLZ_GT.SetRange("Journal Batch Name", MBLZ_PT."Journal Batch Name");
    end;
}

