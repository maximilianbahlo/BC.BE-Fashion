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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                    ToolTip = 'Specifies the Current Inventory.';
                }
                field("Inventory Withdraw Quantity"; Rec."Inventory Withdraw Quantity")
                {
                    ToolTip = 'Specifies the Inventory Withdraw Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                }
                field("Shortfall Quantity"; Rec."Shortfall Quantity")
                {
                    ToolTip = 'Specifies the Shortfall Quantity.';
                }
                field(Receipts; Rec.Receipts)
                {
                    ToolTip = 'Specifies the Receipts.';
                }
                field("Inventory Movement Quantity"; Rec."Inventory Movement Quantity")
                {
                    ToolTip = 'Specifies the Inventory Movement Quantity.';
                }
                field("Returned Quantity"; Rec."Returned Quantity")
                {
                    ToolTip = 'Specifies the Returned Quantity.';
                }
                field("Inventory Correction Quantity"; Rec."Inventory Correction Quantity")
                {
                    ToolTip = 'Specifies the Inventory Correction Quantity.';
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                    ToolTip = 'Specifies the Reserved Quantity.';
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ToolTip = 'Specifies the Available Quantity.';
                }
                field("Return Customer"; Rec."Return Customer")
                {
                    ToolTip = 'Specifies the Return Customer.';
                }
                field("Return Central Whse. to Vendor"; Rec."Return Central Whse. to Vendor")
                {
                    ToolTip = 'Specifies the Return Central Whse. to Vendor.';
                }
                field("Exchange Quantity Branch"; Rec."Exchange Quantity Branch")
                {
                    ToolTip = 'Specifies the Exchange Quantity Branch.';
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    ToolTip = 'Specifies the Realized Gross Sales Price.';
                }
            }
        }
    }

    actions
    {
    }
}