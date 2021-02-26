/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
report 5079393 "BET FN Price List Whole Sale"
{
    // beterna CLI 09.12.2018 Element "PrListLine__Product_Group_Code_" gelöscht, Layout angepasst

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PriceListWholeSale.rdlc';

    Caption = 'Price List Whole Sale';

    dataset
    {
        dataitem(PrListHeader; "BET FN Price List Whole Sale")
        {
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(CompInfo_GT_Name; CompInfo_GT.Name)
            {
            }
            column(USERID; UserId())
            {
            }
            column(PrListHeader__Price_List_Code_; "Price List Code")
            {
            }
            column(PrListHeader_Description; Description)
            {
            }
            column(PrListHeader__Start_Date_; "Start Date")
            {
            }
            column(Price_ListCaption; Price_ListCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Price_ListCaption_Control1117300001; Price_ListCaption_Control1117300001Lbl)
            {
            }
            column(PrListHeader__Start_Date_Caption; FieldCaption("Start Date"))
            {
            }
            dataitem(PrListLine; "BET FN Price List Ln Whl Sale")
            {
                DataItemLink = "Price List Code" = FIELD("Price List Code");
                DataItemTableView = SORTING("Price List Code", "Line No.");
                column(PrListLine__Item_No__; "Item No.")
                {
                }
                column(PrListLine_Description; Description)
                {
                }
                column(PrListLine__Gen__Prod__Posting_Group_; "Gen. Prod. Posting Group")
                {
                }
                column(PrListLine__Item_Category_Code_; "Item Category Code")
                {
                }
                column(PrListLine__Reseller_Unit_Price_; "Reseller Unit Price")
                {
                }
                column(PrListLine__Retail_rounded_Price_; "Retail rounded Price")
                {
                }
                column(PrListLine__DIS_FOB_; "DIS FOB")
                {
                }
                column(PrListLine__DIS_Non_EU_; "DIS Non EU")
                {
                }
                column(PrListLine__DIS_EU_; "DIS EU")
                {
                }
                column(PrListLine__Item_No__Caption; FieldCaption("Item No."))
                {
                }
                column(PrListLine_DescriptionCaption; FieldCaption(Description))
                {
                }
                column(Prod__Gr_Caption; Prod__Gr_CaptionLbl)
                {
                }
                column(WGCaption; WGCaptionLbl)
                {
                }
                column(PrListLine__Reseller_Unit_Price_Caption; FieldCaption("Reseller Unit Price"))
                {
                }
                column(PrListLine__Retail_rounded_Price_Caption; FieldCaption("Retail rounded Price"))
                {
                }
                column(PrListLine__DIS_FOB_Caption; FieldCaption("DIS FOB"))
                {
                }
                column(PrListLine__DIS_Non_EU_Caption; FieldCaption("DIS Non EU"))
                {
                }
                column(PrListLine__DIS_EU_Caption; FieldCaption("DIS EU"))
                {
                }
                column(PrListLine_Price_List_Code; "Price List Code")
                {
                }
                column(PrListLine_Line_No_; "Line No.")
                {
                }
            }

            trigger OnPreDataItem()
            begin
                CompInfo_GT.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(Selection; Selection_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Selection';
                        OptionCaption = 'Whole Sale,Retail,Other';
                        ToolTip = 'Specifies the Selection.';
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
        CompInfo_GT: Record "Company Information";
        Selection_G: Option "Whole Sale",Retail,Other;
        Price_ListCaptionLbl: Label 'Price List';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Price_ListCaption_Control1117300001Lbl: Label 'Price List';
        Prod__Gr_CaptionLbl: Label 'Prod.-Gr.';
        WGCaptionLbl: Label 'WG';
}

