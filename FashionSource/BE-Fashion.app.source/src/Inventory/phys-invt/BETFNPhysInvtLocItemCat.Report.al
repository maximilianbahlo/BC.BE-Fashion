/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
report 5079377 "BET FN Phys Invt Loc Item Cat"
{
    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PhysInvListLocItemCat.rdlc';
    Caption = 'Phys. Inv. List Loc./Item Cat.';
    Extensible = true;
    Permissions = tabledata "Item Journal Line" = r,
                    tabledata Location = r,
                    tabledata "Item Category" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#47994 Pending removal - not used anymore (will be removed in version 30.5)';
    ObsoleteTag = '27.5';

    dataset
    {
        dataitem(Location; Location)
        {
            DataItemTableView = sorting(Code) where("BET FN Active" = const(true));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Code";
            column(USERID; UserId())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(Filter______GETFILTERS____; '(Filter: ' + GetFilters() + ')')
            {
            }
            column(Location_Location_Code; Location.Code)
            {
            }
            column(Location_Location_Name; Location.Name)
            {
            }
            column(List_of_the_calculated_and_counted_Inventory_Items_summed_by_Location_and_Item_CategoryCaption; List_of_the_calculated_and_counted_Inventory_Items_summed_by_Location_and_Item_CategoryCaptionLbl)
            {
            }
            column(Physical_Inventory_List_sorted_by_Location_and_Item_CategoryCaption; Physical_Inventory_List_sorted_by_Location_and_Item_CategoryCaptionLbl)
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
            column(Inventory_List_Location_Item_Cat_Caption; Inventory_List_Location_Item_Cat_CaptionLbl)
            {
            }
            column(Location_Caption; Location_CaptionLbl)
            {
            }
            column(Qty___Inv__Caption; Qty___Inv__CaptionLbl)
            {
            }
            column(Qty___Calc__Caption; Qty___Calc__CaptionLbl)
            {
            }
            column(Purch__Amount__Calc__Caption; Purch__Amount__Calc__CaptionLbl)
            {
            }
            column(Item_Cat_Caption; Item_Cat_CaptionLbl)
            {
            }
            column(Difference_QtyCaption; Difference_QtyCaptionLbl)
            {
            }
            column(Difference_Purchase_ValueCaption; Difference_Purchase_ValueCaptionLbl)
            {
            }
            column(difference_quantityCaption; difference_quantityCaptionLbl)
            {
            }
            column(difference_Purchase_ValueCaption_Control1117300025; difference_Purchase_ValueCaption_Control1117300025Lbl)
            {
            }
            dataitem("Item Category"; "Item Category")
            {
                DataItemTableView = sorting(Code);
                PrintOnlyIfDetail = true;
                column(ExpPurchAmount_G; ExpPurchAmount_G)
                {
                }
                column(Item_Journal_Line___Qty___Calculated__; "Item Journal Line"."Qty. (Calculated)")
                {
                }
                column(Item_Journal_Line___Qty___Phys__Inventory__; "Item Journal Line"."Qty. (Phys. Inventory)")
                {
                }
                column(NegDiffPurchAmount_G; NegDiffPurchAmount_G)
                {
                }
                column(NegDiff_G; NegDiff_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(PosDiffPurchAmount_G; PosDiffPurchAmount_G)
                {
                }
                column(PosDiff_G; PosDiff_G)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Total_SumCaption; Total_SumCaptionLbl)
                {
                }
                column(Item_Category_Code; Code)
                {
                }
                dataitem("Item Journal Line"; "Item Journal Line")
                {
                    DataItemLink = "Item Category Code" = field(Code);
                    DataItemTableView = sorting("Journal Template Name", "Journal Batch Name", "Line No.") where("Phys. Inventory" = const(true));
                    column(Item_Category_Code________Item_Category__Description; "Item Category Code" + '  ' + "Item Category".Description)
                    {
                    }
                    column(Item_Journal_Line__Qty___Phys__Inventory__; "Qty. (Phys. Inventory)")
                    {
                    }
                    column(Item_Journal_Line__Qty___Calculated__; "Qty. (Calculated)")
                    {
                    }
                    column(ExpPurchAmount_G_Control22; ExpPurchAmount_G)
                    {
                    }
                    column(PosDiff_G_Control1117300004; PosDiff_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(PosDiffPurchAmount_G_Control1117300005; PosDiffPurchAmount_G)
                    {
                    }
                    column(NegDiff_G_Control1117300006; NegDiff_G)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(NegDiffPurchAmount_G_Control1117300007; NegDiffPurchAmount_G)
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
                    begin
                        if "Entry Type" = "Entry Type"::"Positive Adjmt." then begin
                            PosDiff_G := Quantity;
                            NegDiff_G := 0;
                        end else begin
                            NegDiff_G := Quantity;
                            PosDiff_G := 0;
                        end;
                        PosDiffPurchAmount_G := PosDiff_G * "Unit Cost";
                        NegDiffPurchAmount_G := NegDiff_G * "Unit Cost";

                        ExpPurchAmount_G := "Unit Cost" * "Qty. (Calculated)";
                    end;

                    trigger OnPreDataItem()
                    begin
                        // use rdlc instead
                        // CurrReport.CreateTotals("Qty. (Phys. Inventory)", "Qty. (Calculated)");
                        // CurrReport.CreateTotals(ExpPurchAmount_G, PosDiff_G, NegDiff_G, PosDiffPurchAmount_G, NegDiffPurchAmount_G);

                        SetRange("Journal Template Name", MBLZ_GT."Journal Template Name");
                        SetRange("Journal Batch Name", MBLZ_GT."Journal Batch Name");
                        SetRange("Location Code", Location.Code);
                    end;
                }

                trigger OnPreDataItem()
                begin
                    // datatotals
                    // CurrReport.CreateTotals("Item Journal Line"."Qty. (Phys. Inventory)", "Item Journal Line"."Qty. (Calculated)");
                    // CurrReport.CreateTotals(ExpPurchAmount_G, PosDiff_G, NegDiff_G, PosDiffPurchAmount_G, NegDiffPurchAmount_G);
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
        MBLZ_GT: Record "Item Journal Line";
        ExpPurchAmount_G: Decimal;
        NegDiff_G: Decimal;
        NegDiffPurchAmount_G: Decimal;
        PosDiff_G: Decimal;
        PosDiffPurchAmount_G: Decimal;
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        difference_Purchase_ValueCaption_Control1117300025Lbl: Label '- difference Purchase Value';
        Difference_Purchase_ValueCaptionLbl: Label '+ Difference Purchase Value';
        Difference_QtyCaptionLbl: Label '+ Difference Qty';
        difference_quantityCaptionLbl: Label '- difference quantity';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        Inventory_List_Location_Item_Cat_CaptionLbl: Label 'Inventory List Location/Item Cat.';
        Item_Cat_CaptionLbl: Label 'Item-Cat.';
        List_of_the_calculated_and_counted_Inventory_Items_summed_by_Location_and_Item_CategoryCaptionLbl: Label 'List of the calculated and counted Inventory Items summed by Location and Item Category';
        Location_CaptionLbl: Label 'Location:';
        PageCaptionLbl: Label 'Page';
        Physical_Inventory_List_sorted_by_Location_and_Item_CategoryCaptionLbl: Label 'Physical Inventory List sorted by Location and Item Category';
        Purch__Amount__Calc__CaptionLbl: Label 'Purch. Amount (Calc.)';
        Qty___Calc__CaptionLbl: Label 'Qty. (Calc.)';
        Qty___Inv__CaptionLbl: Label 'Qty. (Inv.)';
        Total_SumCaptionLbl: Label 'Total Sum';

    procedure SetRec(var MBLZ_PT: Record "Item Journal Line")
    begin
        MBLZ_GT := MBLZ_PT;
    end;
}

