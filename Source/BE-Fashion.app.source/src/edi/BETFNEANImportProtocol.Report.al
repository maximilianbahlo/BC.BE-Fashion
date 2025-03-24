/// <summary>
/// [edi]
/// Modules: 
/// </summary>
report 5079463 "BET FN EAN Import Protocol"
{
    ApplicationArea = All;
    Extensible = true;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/EANImportProtocol.rdlc';
    Caption = 'EAN Import Protocol';
    ObsoleteState = Pending;
    ObsoleteReason = '#37237 Pending - no longer needed';
    ObsoleteTag = '25.5';

    dataset
    {
        dataitem("IN PRICAT Line Archive"; "BET FN IN PRICAT Line Archive")
        {
            DataItemTableView = sorting("Document No.");
            PrintOnlyIfDetail = false;
            column(USERID; UserId())
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(Vendor_No____________Vendor_GT_Name; "Vendor No." + '  ' + Vendor_GT.Name)
            {
            }
            column(IN_PRICAT_Line_Archive_EAN; EAN)
            {
            }
            column(IN_PRICAT_Line_Archive__EAN_Creation_Date_; "EAN Creation Date")
            {
            }
            column(IN_PRICAT_Line_Archive__Catalog_Price_Purchase__int___; "Catalog Price Purchase (int.)")
            {
            }
            column(IN_PRICAT_Line_Archive__Suggested_Retail_Price__int___; "Suggested Retail Price (int.)")
            {
            }
            column(IN_PRICAT_Line_Archive__Vendor_Item_No__; "Vendor Item No.")
            {
            }
            column(IN_PRICAT_Line_Archive__EAN_Creation_Time_; "EAN Creation Time")
            {
            }
            column(IN_PRICAT_Line_Archive_EANCaption; FieldCaption(EAN))
            {
            }
            column(VendorCaption; VendorCaptionLbl)
            {
            }
            column(IN_PRICAT_Line_Archive__Suggested_Retail_Price__int___Caption; FieldCaption("Suggested Retail Price (int.)"))
            {
            }
            column(IN_PRICAT_Line_Archive__Catalog_Price_Purchase__int___Caption; FieldCaption("Catalog Price Purchase (int.)"))
            {
            }
            column(IN_PRICAT_Line_Archive__EAN_Creation_Date_Caption; FieldCaption("EAN Creation Date"))
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(EAN_Import_ProtocolCaption; EAN_Import_ProtocolCaptionLbl)
            {
            }
            column(IN_PRICAT_Line_Archive__Vendor_Item_No__Caption; IN_PRICAT_Line_Archive__Vendor_Item_No__CaptionLbl)
            {
            }
            column(IN_PRICAT_Line_Archive__EAN_Creation_Time_Caption; FieldCaption("EAN Creation Time"))
            {
            }
            column(IN_PRICAT_Line_Archive_Document_No_; "Document No.")
            {
            }
            column(IN_PRICAT_Line_Archive_Line_No_; "Line No.")
            {
            }
            column(IN_PRICAT_Line_Archive_Version_No_; "Version No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if not Vendor_GT.Get("Vendor No.") then
                    Clear(Vendor_GT);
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
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        EAN_Import_ProtocolCaptionLbl: Label 'EAN Import Protocol';
        IN_PRICAT_Line_Archive__Vendor_Item_No__CaptionLbl: Label 'Vendor Item No.';
        VendorCaptionLbl: Label 'Vendor';
}