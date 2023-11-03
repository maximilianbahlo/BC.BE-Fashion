/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
report 5079390 "BET FN Receipt Book"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ReceiptBook.rdlc';
    Caption = 'Receipt Book';

    dataset
    {
        dataitem("Receipt Book1"; "BET FN Receipt Book")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "Receipt Date", "No.";
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(USERID; UserId())
            {
            }
            column(GETFILTERS; GetFilters())
            {
            }
            column(Receipt_Book1__No__; "No.")
            {
            }
            column(Receipt_Book1__Vendor_No__; "Vendor/Customer No.")
            {
            }
            column(Receipt_Book1_Name; Name)
            {
            }
            column(Receipt_Book1__Qty__Units_Of_Measure_; "Qty. Units Of Measure")
            {
            }
            column(Receipt_Book1__Units_Of_Measure_; "Units Of Measure")
            {
            }
            column(Receipt_Book1_Comment; Comment)
            {
            }
            column(Receipt_Book1__Package_Nos__; "Package Nos.")
            {
            }
            column(Receipt_Book1__Shipping_Agent_Code_; "Shipping Agent Code")
            {
            }
            column(Receipt_Book1_Costs; Costs)
            {
            }
            column(Receipt_Book1_Time; Time)
            {
            }
            column(VendorCity_G; VendorCity_G)
            {
            }
            column(Receipt_Book1_Costs_Control80; Costs)
            {
            }
            column(Receipt_Book1__Qty__Units_Of_Measure__Control78; "Qty. Units Of Measure")
            {
            }
            column(Anzahl_WE___DatumText_G; 'Anzahl WE ' + DatumText_G)
            {
            }
            column(Anzahl_WE___DatumText1_G; 'Anzahl WE ' + DatumText1_G)
            {
            }
            column(Anzahl_WE___DatumText2_G; 'Anzahl WE ' + DatumText2_G)
            {
            }
            column(AnzTag_G; AnzTag_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(AnzMonat_G; AnzMonat_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(AnzJahr_G; AnzJahr_G)
            {
                DecimalPlaces = 0 : 0;
            }
            column(Receipt_BookCaption; Receipt_BookCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Receipt_Book1__No__Caption; FieldCaption("No."))
            {
            }
            column(Receipt_Book1__Vendor_No__Caption; FieldCaption("Vendor/Customer No."))
            {
            }
            column(Receipt_Book1_NameCaption; FieldCaption(Name))
            {
            }
            column(Packungs__mengeCaption; Packungs__mengeCaptionLbl)
            {
            }
            column(Packungs__einheitCaption; Packungs__einheitCaptionLbl)
            {
            }
            column(Receipt_Book1_CommentCaption; FieldCaption(Comment))
            {
            }
            column(Receipt_Book1__Package_Nos__Caption; FieldCaption("Package Nos."))
            {
            }
            column(Receipt_Book1__Shipping_Agent_Code_Caption; FieldCaption("Shipping Agent Code"))
            {
            }
            column(Receipt_Book1_CostsCaption; FieldCaption(Costs))
            {
            }
            column(Receipt_Book1_TimeCaption; FieldCaption(Time))
            {
            }
            column(CityCaption; CityCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(Signature_Caption; Signature_CaptionLbl)
            {
            }
            column(Receipt_Book1_Receipt_Date; "Receipt Date")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Clear(VendorCity_G);
                if Vendor_GT.Get("Receipt Book1"."Vendor/Customer No.") then
                    VendorCity_G := Vendor_GT.City;
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo_G := FieldNo("No.");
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
        Vendor_GT: Record Vendor;
        AnzTag_G: Decimal;
        AnzMonat_G: Decimal;
        AnzJahr_G: Decimal;
        DatumText_G: Text[30];
        DatumText1_G: Text[30];
        DatumText2_G: Text[30];
        VendorCity_G: Text[30];
        LastFieldNo_G: Integer;
        Receipt_BookCaptionLbl: Label 'Receipt Book';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Packungs__mengeCaptionLbl: Label 'Pack Quantity';
        Packungs__einheitCaptionLbl: Label 'Packaging Unit';
        CityCaptionLbl: Label 'City';
        TotalCaptionLbl: Label 'Total';
        Signature_CaptionLbl: Label '(Signature)';
}

