/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079366 "BET FN Purchase Invt Per Vend"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PurchaseInventoryperVendor.rdlc';
    Caption = 'Purchase Inventory per Vendor';
    Extensible = true;
    Permissions = tabledata "Company Information" = r,
                      tabledata "Vendor" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = sorting("Buy-from Vendor No.") where("Document Type" = const(Order));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Expected Receipt Date", "Buy-from Vendor No.", "No.";
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(Purchase_Header__GETFILTERS; "Purchase Header".GetFilters())
            {
            }
            column(DELCHR_Vendor_GT_Name_______________DELCHR_Vendor_GT_City_____________; DelChr(Vendor_GT.Name, '>', ' ') + ' (' + DelChr(Vendor_GT.City, '>', ' ') + ')')
            {
            }
            column(Vendor_GT__No__; Vendor_GT."No.")
            {
            }
            column(Purchase_Header__No__; "No.")
            {
            }
            column(Purchase_Header__Document_Type_; "Document Type")
            {
            }
            column(Purchase_Header__Order_Date_; "Order Date")
            {
            }
            column(Purchase_Header__Buy_from_Vendor_Name_; "Buy-from Vendor Name")
            {
            }
            column(Purchase_Header__Buy_from_Vendor_No__; "Buy-from Vendor No.")
            {
            }
            column(Purchase_Header__Expected_Receipt_Date_; "Expected Receipt Date")
            {
            }
            column(Purchase_Line___Net_Outstanding_Amount__LCY__; "Purchase Line"."BET FN Net Outstanding Amt LCY")
            {
            }
            column(Purchase_Line___Outstanding_Quantity_; "Purchase Line"."Outstanding Quantity")
            {
            }
            column(SUMME_ORDER____No__; 'SUMME ORDER ' + "No.")
            {
            }
            column(Purchase_Line___Net_Outstanding_Amount__LCY___Control25; "Purchase Line"."BET FN Net Outstanding Amt LCY")
            {
            }
            column(Purchase_Line___Outstanding_Quantity__Control31; "Purchase Line"."Outstanding Quantity")
            {
            }
            column(Gesamtsumme_; 'Gesamtsumme')
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Purchase_Inventory_per_VendorCaption; Purchase_Inventory_per_VendorCaptionLbl)
            {
            }
            column(Order_remaining_Qty_Caption; Order_remaining_Qty_CaptionLbl)
            {
            }
            column(ItemCaption; ItemCaptionLbl)
            {
            }
            column(Remaining_Amount__net_Caption; Remaining_Amount__net_CaptionLbl)
            {
            }
            column(Shipm___DateCaption; Shipm___DateCaptionLbl)
            {
            }
            column(Document_No_Caption; Document_No_CaptionLbl)
            {
            }
            column(fromCaption; fromCaptionLbl)
            {
            }
            column(Exp__Shipm_DateCaption; Exp__Shipm_DateCaptionLbl)
            {
            }
            column(Part_Caption; Part_CaptionLbl)
            {
            }
            column(Part_Caption_Control30; Part_Caption_Control30Lbl)
            {
            }
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour") where("Document Type" = const(Order), Type = const(Item), "Outstanding Quantity" = filter(<> 0));
                column(Purchase_Line__GETFILTERS; "Purchase Line".GetFilters())
                {
                }
                column(Purchase_Line__Outstanding_Quantity_; "Outstanding Quantity")
                {
                }
                column(Purchase_Line_Description; Description)
                {
                }
                column(Purchase_Line__Expected_Receipt_Date_; "Expected Receipt Date")
                {
                }
                column(Purchase_Line__No__; "No.")
                {
                }
                column(Purchase_Line__Document_No__; "Document No.")
                {
                }
                column(Purchase_Line__Net_Outstanding_Amount__LCY__; "BET FN Net Outstanding Amt LCY")
                {
                }
                column(Part_Caption_Control22; Part_Caption_Control22Lbl)
                {
                }
                column(Purchase_Line_Document_Type; "Document Type")
                {
                }
                column(Purchase_Line_Line_No_; "Line No.")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                if Vendor_GT.Get("Buy-from Vendor No.") then;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo_GT.Get();
                // use rdlc instead
                //CurrReport.CreateTotals("Purchase Line"."Outstanding Quantity", "Purchase Line"."Net Outstanding Amount (LCY)");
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
                    field("Only Sum"; OnlySum_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print only Sum';
                        ToolTip = 'Specifies whether to print only sums.';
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
        CompanyInfo_GT: Record "Company Information";
        Vendor_GT: Record Vendor;
        OnlySum_G: Boolean;
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Document_No_CaptionLbl: Label 'Document No.';
        Exp__Shipm_DateCaptionLbl: Label 'Exp. Shipm-Date';
        fromCaptionLbl: Label 'from';
        ItemCaptionLbl: Label 'Item';
        Order_remaining_Qty_CaptionLbl: Label 'Order remaining Qty.';
        Part_Caption_Control22Lbl: Label 'Part.';
        Part_Caption_Control30Lbl: Label 'Part.';
        Part_CaptionLbl: Label 'Part.';
        Purchase_Inventory_per_VendorCaptionLbl: Label 'Purchase Inventory per Vendor';
        Remaining_Amount__net_CaptionLbl: Label 'Remaining Amount (net)';
        Shipm___DateCaptionLbl: Label 'Shipm.- Date';
}

