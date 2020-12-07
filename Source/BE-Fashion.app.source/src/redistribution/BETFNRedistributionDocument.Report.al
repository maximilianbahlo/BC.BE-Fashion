/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
report 5079271 "BET FN Redistribution Document"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/RedistributionDocument.rdlc';
    Caption = 'Redistribution Document';

    dataset
    {
        dataitem(Location; Location)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Code";
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(USERID; UserId())
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(Location_Name; Name)
            {
            }
            column(Location_Code; Code)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Journal_Item_RedistributionCaption; Journal_Item_RedistributionCaptionLbl)
            {
            }
            column(from_Location_Caption; from_Location_CaptionLbl)
            {
            }
            column(QuantityCaption; QuantityCaptionLbl)
            {
            }
            column(RedistributionFromTo_ColourCaption; RedistributionFromTo.FieldCaption(Colour))
            {
            }
            column(RedistributionFromTo_SizeCaption; RedistributionFromTo.FieldCaption(Size))
            {
            }
            column(Item_No_Caption; Item_No_CaptionLbl)
            {
            }
            column(from_LocationCaption; from_LocationCaptionLbl)
            {
            }
            column(to_LocationCaption; to_LocationCaptionLbl)
            {
            }
            column(Document_No_Caption; Document_No_CaptionLbl)
            {
            }
            dataitem(RedistributionFromTo; "BET FN Redistribution From To")
            {
                DataItemLink = "Redistribution-from Code" = FIELD(Code);
                column(RedistributionFromTo__Redistribution_from_Code_; "Redistribution-from Code")
                {
                }
                column(RedistributionFromTo__Item_No__; "Item No.")
                {
                }
                column(RedistributionFromTo__Size_Run_; "Size Run")
                {
                }
                column(RedistributionFromTo_Size; Size)
                {
                }
                column(RedistributionFromTo_Colour; Colour)
                {
                }
                column(RedistributionFromTo__Redistribution__Quantity__; "Redistribution (Quantity)")
                {
                }
                column(RedistributionFromTo__Redistribution_to_Code_; "Redistribution-to Code")
                {
                }
                column(ToLocation_GT_Name; ToLocation_GT.Name)
                {
                }
                column(RedistributionFromTo__Document_No__; "Document No.")
                {
                }
                column(RedistributionFromTo__Redistribution__Quantity___Control13; "Redistribution (Quantity)")
                {
                }
                column(Location_Name_Control28; Location.Name)
                {
                }
                column(Please_sign_and_fax_to_the_headquarter_Caption; Please_sign_and_fax_to_the_headquarter_CaptionLbl)
                {
                }
                column(Total_Quantity_Caption; Total_Quantity_CaptionLbl)
                {
                }
                column(EmptyStringCaption; EmptyStringCaptionLbl)
                {
                }
                column(RedistributionFromTo_Line_No_; "Line No.")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    ToLocation_GT.Get("Redistribution-to Code");
                end;

                trigger OnPreDataItem()
                begin
                    LastFieldNo_G := FieldNo("Document No.");
                    if Location."BET FN Main Warehouse" then
                        SetCurrentKey("Document No.", "Redistribution-from Code", "Item No.", Colour, "Size Run", Size)
                    else
                        SetCurrentKey("Document No.", "Redistribution-from Code", "Item No.", Size, Colour, "Redistribution-to Code");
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
        ToLocation_GT: Record Location;
        LastFieldNo_G: Integer;
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Journal_Item_RedistributionCaptionLbl: Label 'Journal Item-Redistribution';
        from_Location_CaptionLbl: Label 'from Location:';
        QuantityCaptionLbl: Label 'Quantity';
        Item_No_CaptionLbl: Label 'Item No.';
        from_LocationCaptionLbl: Label 'from Location';
        to_LocationCaptionLbl: Label 'to Location';
        Document_No_CaptionLbl: Label 'Document No.';
        Please_sign_and_fax_to_the_headquarter_CaptionLbl: Label 'Please sign and fax to the headquarter.';
        Total_Quantity_CaptionLbl: Label 'Total Quantity:';
        EmptyStringCaptionLbl: Label '....................................................................................';
}

