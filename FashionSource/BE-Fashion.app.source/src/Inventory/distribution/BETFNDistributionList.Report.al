/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
report 5079310 "BET FN Distribution List"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/DistributionList.rdlc';
    Caption = 'Distribution List';
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Distribution Hdr Purch" = r,
                      tabledata "BET FN Distribution Line Purch" = r,
                      tabledata "Company Information" = r;

    dataset
    {
        dataitem(DistributionHeader; "BET FN Distribution Hdr Purch")
        {
            DataItemTableView = sorting("Allocation Type", "No.");
            RequestFilterFields = "Allocation Type", "No.";
            column(DistributionHeader_Description; Description)
            {
            }
            column(DistributionHeader__Item_No__; "Item No.")
            {
            }
            column(DistributionHeader__No__; "No.")
            {
            }
            column(DistributionHeader__Allocation_Type_; "Allocation Type")
            {
            }
            column(DistributionHeader__Distribute___; "Distribute %")
            {
            }
            column(DistributionHeader__Size_Run_; "Size Run")
            {
            }
            column(DistributionHeader_Colour; Colour)
            {
            }
            column(DistributionHeader__Distribute_from_Location_Code_; "Distribute from Location Code")
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(USERID; UserId())
            {
            }
            column(CompInfo_GT_Name; CompInfo_GT.Name)
            {
            }
            column(CompInfo_GT_Address; CompInfo_GT.Address)
            {
            }
            column(COPYSTR_DELCHR_CompInfo_GT__Post_Code_______________CompInfo_GT_City_1_30_; CopyStr(DelChr(CompInfo_GT."Post Code", '=', ' ') + ' ' + CompInfo_GT.City, 1, 30))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(ColourAssi_GT__Colour_Text_; ColourAssi_GT."Colour Description")
            {
            }
            column(DistributionHeader_DescriptionCaption; FieldCaption(Description))
            {
            }
            column(ItemCaption; ItemCaptionLbl)
            {
            }
            column(DistributionHeader__No__Caption; FieldCaption("No."))
            {
            }
            column(DistributionHeader__Allocation_Type_Caption; FieldCaption("Allocation Type"))
            {
            }
            column(DistributionHeader__Distribute___Caption; FieldCaption("Distribute %"))
            {
            }
            column(DistributionHeader__Size_Run_Caption; FieldCaption("Size Run"))
            {
            }
            column(DistributionHeader_ColourCaption; FieldCaption(Colour))
            {
            }
            column(verteilen_aus_LagerCaption; verteilen_aus_LagerCaptionLbl)
            {
            }
            column(Distibution_ListCaption; Distibution_ListCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(CompanyCaption; CompanyCaptionLbl)
            {
            }
            dataitem(DistributionLine; "BET FN Distribution Line Purch")
            {
                DataItemLink = "Allocation Type" = field("Allocation Type"), "Distribution No." = field("No.");
                DataItemTableView = sorting("Allocation Type", "Distribution No.", "Line No.", "Line Type");
                column(SizeLine_GT__Field_15_; SizeLine_GT."Field 15")
                {
                }
                column(SizeLine_GT__Field_14_; SizeLine_GT."Field 14")
                {
                }
                column(SizeLine_GT__Field_13_; SizeLine_GT."Field 13")
                {
                }
                column(SizeLine_GT__Field_12_; SizeLine_GT."Field 12")
                {
                }
                column(SizeLine_GT__Field_11_; SizeLine_GT."Field 11")
                {
                }
                column(SizeLine_GT__Field_10_; SizeLine_GT."Field 10")
                {
                }
                column(SizeLine_GT__Field_8_; SizeLine_GT."Field 8")
                {
                }
                column(SizeLine_GT__Field_9_; SizeLine_GT."Field 9")
                {
                }
                column(SizeLine_GT__Field_7_; SizeLine_GT."Field 7")
                {
                }
                column(SizeLine_GT__Field_6_; SizeLine_GT."Field 6")
                {
                }
                column(SizeLine_GT__Field_5_; SizeLine_GT."Field 5")
                {
                }
                column(SizeLine_GT__Field_4_; SizeLine_GT."Field 4")
                {
                }
                column(SizeLine_GT__Field_3_; SizeLine_GT."Field 3")
                {
                }
                column(SizeLine_GT__Field_2_; SizeLine_GT."Field 2")
                {
                }
                column(SizeLine_GT__Field_1_; SizeLine_GT."Field 1")
                {
                }
                column(SizeLine_GT__Size_Run_; SizeLine_GT."Size Run")
                {
                }
                column(SizeLine_GT__Line_Type_; SizeLine_GT."Line Type")
                {
                    OptionMembers = "Größe",Bestand,"% Verteilen",Lot,"zurückhalten",Restmenge,Filiale;
                }
                column(DistributionLine__Field_15_; "Field 15")
                {
                }
                column(DistributionLine__Field_13_; "Field 13")
                {
                }
                column(DistributionLine__Field_14_; "Field 14")
                {
                }
                column(DistributionLine__Field_11_; "Field 11")
                {
                }
                column(DistributionLine__Field_12_; "Field 12")
                {
                }
                column(DistributionLine__Field_8_; "Field 8")
                {
                }
                column(DistributionLine__Field_9_; "Field 9")
                {
                }
                column(DistributionLine__Field_10_; "Field 10")
                {
                }
                column(DistributionLine__Field_6_; "Field 6")
                {
                }
                column(DistributionLine__Field_7_; "Field 7")
                {
                }
                column(DistributionLine__Field_5_; "Field 5")
                {
                }
                column(DistributionLine__Field_4_; "Field 4")
                {
                }
                column(DistributionLine__Field_3_; "Field 3")
                {
                }
                column(DistributionLine__Field_2_; "Field 2")
                {
                }
                column(DistributionLine__Field_1_; "Field 1")
                {
                }
                column(DistributionLine__Line_Type_; "Line Type")
                {
                }
                column(DistributionLine__Packing_Units_; "Packing Units")
                {
                }
                column(DistributionLine__Line_Type__Control1; "Line Type")
                {
                }
                column(DistributionLine__Size_Run_; "Size Run")
                {
                }
                column(DistributionLine__Field_15__Control124; "Field 15")
                {
                }
                column(DistributionLine__Field_14__Control125; "Field 14")
                {
                }
                column(DistributionLine__Field_13__Control128; "Field 13")
                {
                }
                column(DistributionLine__Field_12__Control129; "Field 12")
                {
                }
                column(DistributionLine__Field_11__Control131; "Field 11")
                {
                }
                column(DistributionLine__Field_10__Control132; "Field 10")
                {
                }
                column(DistributionLine__Field_8__Control135; "Field 8")
                {
                }
                column(DistributionLine__Field_9__Control136; "Field 9")
                {
                }
                column(DistributionLine__Field_7__Control139; "Field 7")
                {
                }
                column(DistributionLine__Field_6__Control142; "Field 6")
                {
                }
                column(DistributionLine__Field_5__Control143; "Field 5")
                {
                }
                column(DistributionLine__Field_4__Control145; "Field 4")
                {
                }
                column(DistributionLine__Field_3__Control147; "Field 3")
                {
                }
                column(DistributionLine__Field_2__Control150; "Field 2")
                {
                }
                column(DistributionLine__Field_1__Control152; "Field 1")
                {
                }
                column(DistributionLine__Line_Type__Control50; "Line Type")
                {
                }
                column(DistributionLine__Location_Code_; "Location Code")
                {
                }
                column(DistributionLine_Category; Category)
                {
                }
                column(DistributionLine__Field_15__Control154; "Field 15")
                {
                }
                column(DistributionLine__Field_14__Control155; "Field 14")
                {
                }
                column(DistributionLine__Field_13__Control158; "Field 13")
                {
                }
                column(DistributionLine__Field_12__Control159; "Field 12")
                {
                }
                column(DistributionLine__Field_11__Control161; "Field 11")
                {
                }
                column(DistributionLine__Field_10__Control162; "Field 10")
                {
                }
                column(DistributionLine__Field_8__Control165; "Field 8")
                {
                }
                column(DistributionLine__Field_9__Control166; "Field 9")
                {
                }
                column(DistributionLine__Field_7__Control169; "Field 7")
                {
                }
                column(DistributionLine__Field_6__Control172; "Field 6")
                {
                }
                column(DistributionLine__Field_5__Control173; "Field 5")
                {
                }
                column(DistributionLine__Field_4__Control175; "Field 4")
                {
                }
                column(DistributionLine__Field_3__Control177; "Field 3")
                {
                }
                column(DistributionLine__Field_2__Control180; "Field 2")
                {
                }
                column(DistributionLine__Field_1__Control182; "Field 1")
                {
                }
                column(DistributionLine__Packing_Units__Control2; "Packing Units")
                {
                }
                column(LotCaption; LotCaptionLbl)
                {
                }
                column(LotCaption_Control3; LotCaption_Control3Lbl)
                {
                }
                column(DistributionLine_Allocation_Type; "Allocation Type")
                {
                }
                column(DistributionLine_Distribution_No_; "Distribution No.")
                {
                }
                column(DistributionLine_Line_No_; "Line No.")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                // if FirstPagePrinted_G then
                // CurrReport.NewPage;

                CompInfo_GT.Get();
                if not ColourAssi_GT.Get("Item No.", Colour) then
                    ColourAssi_GT.Init();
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
                    field("List Type"; ListType_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Type of List';
                        OptionCaption = 'Distribution List,Pick Up List';
                        ToolTip = 'Specifies the Type of List.';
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
        ColourAssi_GT: Record "BET FN Colours Assigned";
        SizeLine_GT: Record "BET FN Distribution Line Purch";
        CompInfo_GT: Record "Company Information";
        CompanyCaptionLbl: Label 'Company';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Distibution_ListCaptionLbl: Label 'Distibution List';
        ItemCaptionLbl: Label 'Item';
        LotCaption_Control3Lbl: Label 'Lot';
        LotCaptionLbl: Label 'Lot';
        verteilen_aus_LagerCaptionLbl: Label 'Distribute from Location';
        ListType_G: Option "Distribution List","Pick Up List";
}

