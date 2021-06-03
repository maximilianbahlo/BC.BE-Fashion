#if ONPREM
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
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Inventory.';
                }
                field("Inventory Withdraw Quantity"; Rec."Inventory Withdraw Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Withdraw Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Shortfall Quantity"; Rec."Shortfall Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortfall Quantity.';
                }
                field(Receipts; Rec.Receipts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipts.';
                }
                field("Inventory Movement Quantity"; Rec."Inventory Movement Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Movement Quantity.';
                }
                field("Returned Quantity"; Rec."Returned Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Returned Quantity.';
                }
                field("Inventory Correction Quantity"; Rec."Inventory Correction Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Correction Quantity.';
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reserved Quantity.';
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Available Quantity.';
                }
                field("Return Customer"; Rec."Return Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Customer.';
                }
                field("Return Central Whse. to Vendor"; Rec."Return Central Whse. to Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Central Whse. to Vendor.';
                }
                field("Exchange Quantity Branch"; Rec."Exchange Quantity Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exchange Quantity Branch.';
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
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
#endif