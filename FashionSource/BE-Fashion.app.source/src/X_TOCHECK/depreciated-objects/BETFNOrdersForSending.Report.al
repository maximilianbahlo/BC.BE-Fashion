/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
report 5079454 "BET FN Orders For Sending"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/Ordersforsending.rdlc';
    Caption = 'Orders to send';
    ObsoleteState = Pending;
    ObsoleteReason = 'This page is no longer used.';
    ObsoleteTag = '25.3';

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            CalcFields = Amount, "Amount Including VAT";
            DataItemTableView = sorting("Document Type", "No.");
            RequestFilterFields = "Buy-from Vendor No.", "Purchaser Code", "Posting Date", "Expected Receipt Date";
            column("USERID"; UserId())
            {
            }
            column(Text002_G___CURRENTKEY; SortingLbl + CurrentKey())
            {
            }
            column(Text001_G; PreparedOrdersLbl)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column("TABLECAPTION"; TableCaption())
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(Buy_from_Vendor_No__________Buy_from_Vendor_Name_; "Buy-from Vendor No." + ' ' + "Buy-from Vendor Name")
            {
            }
            column(Location_Code_________Location_Name; "Location Code" + ' ' + Location.Name)
            {
            }
            column(Purchase_Header__Posting_Date_; "Posting Date")
            {
            }
            column(Purchase_Header__Expected_Receipt_Date_; "Expected Receipt Date")
            {
            }
            column(Purchaser_Code___________Salesperson_Purchaser__Name; "Purchaser Code" + ' ' + "Salesperson/Purchaser".Name)
            {
            }
            column(Purchase_Header_Amount; Amount)
            {
            }
            column(Purchase_Header__Amount_Including_VAT_; "Amount Including VAT")
            {
            }
            column(Purchase_Header__Total_Quantity_Items_; "BET FN Total Quantity Items")
            {
            }
            column(Purchase_Header__No__; "No.")
            {
            }
            column(List_of_Purchase_Orders_which_can_be_created_and_exported_as_OUT_ORDERSCaption; List_of_Purchase_Orders_which_can_be_created_and_exported_as_OUT_ORDERSCaptionLbl)
            {
            }
            column(Orders_to_sendCaption; Orders_to_sendCaptionLbl)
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
            column(Buy_from_Vendor_No__________Buy_from_Vendor_Name_Caption; Buy_from_Vendor_No__________Buy_from_Vendor_Name_CaptionLbl)
            {
            }
            column(Location_Code_________Location_NameCaption; Location_Code_________Location_NameCaptionLbl)
            {
            }
            column(PostingtypeCaption; PostingtypeCaptionLbl)
            {
            }
            column(Purchase_Header__Expected_Receipt_Date_Caption; Purchase_Header__Expected_Receipt_Date_CaptionLbl)
            {
            }
            column(Purchaser_Code___________Salesperson_Purchaser__NameCaption; Purchaser_Code___________Salesperson_Purchaser__NameCaptionLbl)
            {
            }
            column(Purchase_Header__Amount_Including_VAT_Caption; FieldCaption("Amount Including VAT"))
            {
            }
            column(Purchase_Header_AmountCaption; FieldCaption(Amount))
            {
            }
            column(Purchase_Header__Total_Quantity_Items_Caption; Purchase_Header__Total_Quantity_Items_CaptionLbl)
            {
            }
            column(Purchase_Header__No__Caption; FieldCaption("No."))
            {
            }
            column(Purchase_Header_Document_Type; "Document Type")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Location.Get("Location Code");
                if not "Salesperson/Purchaser".Get("Purchaser Code") then
                    Clear("Salesperson/Purchaser");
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
        Location: Record Location;
        "Salesperson/Purchaser": Record "Salesperson/Purchaser";
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Buy_from_Vendor_No__________Buy_from_Vendor_Name_CaptionLbl: Label 'Buy-from Vendor No.';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        List_of_Purchase_Orders_which_can_be_created_and_exported_as_OUT_ORDERSCaptionLbl: Label 'List of Purchase Orders which can be created and exported as OUT ORDERS';
        Location_Code_________Location_NameCaptionLbl: Label 'Location';
        Orders_to_sendCaptionLbl: Label 'Orders to send';
        PostingtypeCaptionLbl: Label 'Postingtype';
        PreparedOrdersLbl: Label 'Prepared Orders to send';
        Purchase_Header__Expected_Receipt_Date_CaptionLbl: Label 'Expected Receipt Date';
        Purchase_Header__Total_Quantity_Items_CaptionLbl: Label 'Quantity';
        Purchaser_Code___________Salesperson_Purchaser__NameCaptionLbl: Label 'Purchaser';
        SortingLbl: Label 'Sorting:';
}

