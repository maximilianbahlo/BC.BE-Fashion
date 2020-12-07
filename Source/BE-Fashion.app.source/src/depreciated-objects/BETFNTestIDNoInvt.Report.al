/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
report 5079378 "BET FN Test ID No Invt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/TestIdentNoInventory.rdlc';
    Caption = 'Test Inventory Singel Identno.';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = SORTING("Entry Type", "Posting Date", "Location Code", "Item No.", "Variant Code") WHERE("Entry Type" = FILTER(Sale | Transfer | "Negative Adjmt."), "BET FN Identification Nos Type" = FILTER("Single Ident"));
            RequestFilterFields = "Posting Date";
            column(USERID; UserId())
            {
            }
            column(Item_Ledger_Entry__Posting_Date_; "Posting Date")
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(Item_Ledger_Entry__Item_No__; "Item No.")
            {
            }
            column(Item_Ledger_Entry__Variant_Code_; "Variant Code")
            {
            }
            column(Item_Ledger_Entry__Serial_No__; "Serial No.")
            {
            }
            column(SerialNoInformation_GT_Description; SerialNoInformation_GT.Description)
            {
            }
            column(SerialNoInformation_GT_Inventory; SerialNoInformation_GT.Inventory)
            {
            }
            column(Item_Ledger_Entry__Location_Code_; "Location Code")
            {
            }
            column(Item_Ledger_Entry__Item_Category_Code_; "Item Category Code")
            {
            }
            column(Item_Ledger_Entry__Entry_Type_; "Entry Type")
            {
            }
            column(Item_Ledger_Entry__Size_Run_; "BET FN Size Run")
            {
            }
            column(Item_Ledger_Entry__Item_No__Caption; FieldCaption("Item No."))
            {
            }
            column(Variant_CodeCaption; Variant_CodeCaptionLbl)
            {
            }
            column(Item_Ledger_Entry__Serial_No__Caption; FieldCaption("Serial No."))
            {
            }
            column(DescriptionCaption; DescriptionCaptionLbl)
            {
            }
            column(InventoryCaption; InventoryCaptionLbl)
            {
            }
            column(Item_Ledger_Entry__Location_Code_Caption; FieldCaption("Location Code"))
            {
            }
            column(Item_Ledger_Entry__Item_Category_Code_Caption; FieldCaption("Item Category Code"))
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Single_Ident_No____Inventory_bigger_1_or_smaller_0Caption; Single_Ident_No____Inventory_bigger_1_or_smaller_0CaptionLbl)
            {
            }
            column(DateCaption; DateCaptionLbl)
            {
            }
            column(Item_Ledger_Entry__Entry_Type_Caption; FieldCaption("Entry Type"))
            {
            }
            column(Item_Ledger_Entry__Size_Run_Caption; FieldCaption("BET FN Size Run"))
            {
            }
            column(Item_Ledger_Entry_Entry_No_; "Entry No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Print_G := false;
                if SerialNoInformation_GT.Get("Item No.", "Variant Code", "Serial No.") then begin
                    SerialNoInformation_GT.SetFilter("Location Filter", "Location Code");
                    SerialNoInformation_GT.CalcFields(Inventory);
                    if (SerialNoInformation_GT.Inventory > 1) or (SerialNoInformation_GT.Inventory < 0) then
                        Print_G := true;
                end;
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
        SerialNoInformation_GT: Record "Serial No. Information";
        Print_G: Boolean;
        Variant_CodeCaptionLbl: Label 'Variant Code';
        DescriptionCaptionLbl: Label 'Description';
        InventoryCaptionLbl: Label 'Inventory';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Single_Ident_No____Inventory_bigger_1_or_smaller_0CaptionLbl: Label 'Single Ident No. - Inventory bigger 1 or smaller 0';
        DateCaptionLbl: Label 'Date';
}

