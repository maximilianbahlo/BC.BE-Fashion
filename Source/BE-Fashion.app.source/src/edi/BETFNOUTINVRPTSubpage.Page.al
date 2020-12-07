/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079476 "BET FN OUT INVRPT Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT INVRPT Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Current Inventory"; "Current Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Inventory.';
                }
                field("Inventory Withdraw Quantity"; "Inventory Withdraw Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Withdraw Quantity.';
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Shortfall Quantity"; "Shortfall Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortfall Quantity.';
                }
                field(Receipts; Receipts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipts.';
                }
                field("Inventory Movement Quantity"; "Inventory Movement Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Movement Quantity.';
                }
                field("Returned Quantity"; "Returned Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Returned Quantity.';
                }
                field("Inventory Correction Quantity"; "Inventory Correction Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Correction Quantity.';
                }
                field("Reserved Quantity"; "Reserved Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reserved Quantity.';
                }
                field("Available Quantity"; "Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Available Quantity.';
                }
                field("Return Customer"; "Return Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Customer.';
                }
                field("Return Central Whse. to Vendor"; "Return Central Whse. to Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Central Whse. to Vendor.';
                }
                field("Exchange Quantity Branch"; "Exchange Quantity Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exchange Quantity Branch.';
                }
                field("Realized Gross Sales Price"; "Realized Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Price.';
                }
            }
        }
    }

    actions
    {
    }
}

