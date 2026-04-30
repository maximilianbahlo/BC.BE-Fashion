/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079383 "BET FN Negative Adjustment"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/NegativeAdjmt.rdlc';
    Caption = 'Negative Adjustments';
    Extensible = true;
    Permissions = tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r;

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = sorting("Entry Type", "Posting Date", "Location Code", "Item No.", "Variant Code") order(ascending) where("Entry Type" = const("Negative Adjmt."));
            RequestFilterFields = "Posting Date", "Location Code", "Item No.";
            column("GETFILTERS"; GetFilters())
            {
            }
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column("USERID"; UserId())
            {
            }
            column(Size_Run___________Size; "BET FN Size Run" + ' ' + "BET FN Size")
            {
            }
            column(Item_Ledger_Entry__Cost_Amount__Actual__; "Cost Amount (Actual)")
            {
            }
            column(Item_Ledger_Entry_Colour; "BET FN Colour")
            {
            }
            column(Item_Ledger_Entry__Vendor_Item_No__; Item_GT."Vendor Item No.")
            {
            }
            column(Item_Ledger_Entry_Season; "BET FN Season")
            {
            }
            column(Item_Ledger_Entry__Item_No__; "Item No.")
            {
            }
            column(Item_Ledger_Entry__Posting_Date_; "Posting Date")
            {
            }
            column(Item_Ledger_Entry__Location_Code_; "Location Code")
            {
            }
            column(Item_Ledger_Entry_Quantity; Quantity)
            {
            }
            column(Item_Ledger_Entry__Serial_No__; "Serial No.")
            {
            }
            column(Item_Ledger_Entry_Description; Description)
            {
            }
            column(Item_Ledger_Entry__Cost_Amount__Actual___Control1117300026; "Cost Amount (Actual)")
            {
            }
            column(Item_Ledger_Entry_Quantity_Control1117300027; Quantity)
            {
            }
            column(Single_Identno_Caption; Single_Identno_CaptionLbl)
            {
            }
            column(Item_Ledger_Entry_QuantityCaption; FieldCaption(Quantity))
            {
            }
            column(CostCaption; CostCaptionLbl)
            {
            }
            column(Item_Ledger_Entry_ColourCaption; FieldCaption("BET FN Colour"))
            {
            }
            column(Vendor_Item_No_Caption; Vendor_Item_No_CaptionLbl)
            {
            }
            column(Item_Ledger_Entry_SeasonCaption; FieldCaption("BET FN Season"))
            {
            }
            column(Item_Ledger_Entry__Item_No__Caption; FieldCaption("Item No."))
            {
            }
            column(Posting_dateCaption; Posting_dateCaptionLbl)
            {
            }
            column(LocationCaption; LocationCaptionLbl)
            {
            }
            column(SizeCaption; SizeCaptionLbl)
            {
            }
            column(List_of_Negative_Adjmt_Caption; List_of_Negative_Adjmt_CaptionLbl)
            {
            }
            column(Item_Ledger_Entry_DescriptionCaption; FieldCaption(Description))
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(Item_Ledger_Entry_Entry_No_; "Entry No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                CalcFields("Cost Amount (Actual)");
                "Cost Amount (Actual)" := "Cost Amount (Actual)" * (-1); //need abs values
                Quantity := Quantity * (-1);
                Item_GT.Get("Item No.");
            end;

            trigger OnPreDataItem()
            begin
                // CurrReport.CreateTotals(Quantity, "Cost Amount (Actual)");  use rdlc instead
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
        Item_GT: Record Item;
        CostCaptionLbl: Label 'Cost';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        List_of_Negative_Adjmt_CaptionLbl: Label 'List of Negative Adjmt.';
        LocationCaptionLbl: Label 'Location';
        Posting_dateCaptionLbl: Label 'Posting date';
        Single_Identno_CaptionLbl: Label 'Single Identno.';
        SizeCaptionLbl: Label 'Size';
        TotalCaptionLbl: Label 'Total';
        Vendor_Item_No_CaptionLbl: Label 'Vendor Item No.';
}

