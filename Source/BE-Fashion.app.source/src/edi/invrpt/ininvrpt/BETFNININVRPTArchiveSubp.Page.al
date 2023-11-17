/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407781 "BET FN IN INVRPT Archive Subp"
{
    // BEDAV OL CZ 05.01.14 "Whse. Rcpt. Qty." hinzugefügt
    // BEDAV BL 01.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVRPT Archive Subform';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN INVRPT Line Archive";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control71522)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                    ToolTip = 'Specifies if Line is ignored.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Item Jnl. Line No."; Rec."Item Jnl. Line No.")
                {
                    ToolTip = 'Specifies the Item Jnl. Line No.';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ToolTip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ToolTip = 'Specifies the Variant Code (internal).';
                }
                field("Inventory Qty. (internal)"; Rec."Inventory Qty. (internal)")
                {
                    ToolTip = 'Specifies the Inventory Qty. (internal).';
                    Editable = false;
                }
                field("Transfer Qty. (internal)"; Rec."Transfer Qty. (internal)")
                {
                    ToolTip = 'Specifies the Transfer Qty. (internal).';
                    Editable = false;
                }
                field("Inventory Withdraw Qty. (int.)"; Rec."Inventory Withdraw Qty. (int.)")
                {
                    ToolTip = 'Specifies the Inventory Withdraw Qty. (internal).';
                }
                field("Inv. Correction Qty. (int.)"; Rec."Inv. Correction Qty. (int.)")
                {
                    ToolTip = 'Specifies the Inv. Correction Qty. (internal).';
                }
                field("Return Qty. Customer (int.)"; Rec."Return Qty. Customer (int.)")
                {
                    ToolTip = 'Specifies the Return Qty. Customer (internal).';
                }
                field("Return Qty. to Vendor (int.)"; Rec."Return Qty. to Vendor (int.)")
                {
                    ToolTip = 'Specifies the Return Qty. to Vendor (internal).';
                }
                field("Real. Gross Sales Price (int.)"; Rec."Real. Gross Sales Price (int.)")
                {
                    ToolTip = 'Specifies the Real. Gross Sales Price (internal).';
                }
                field("Internal Receipts (int.)"; Rec."Internal Receipts (int.)")
                {
                    ToolTip = 'Specifies the Internal Receipts (internal).';
                }
                field("Exchange Quantity Branch (int)"; Rec."Exchange Quantity Branch (int)")
                {
                    ToolTip = 'Specifies the Exchange Quantity Branch (int).';
                }
                field("Transit Inventory (int.)"; Rec."Transit Inventory (int.)")
                {
                    ToolTip = 'Specifies the Transit Inventory (internal).';
                }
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
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Shortfall Quantity"; Rec."Shortfall Quantity")
                {
                    ToolTip = 'Specifies the Shortfall Quantity.';
                    Visible = false;
                }
                field(Receipts; Rec.Receipts)
                {
                    ToolTip = 'Specifies the Receipts.';
                    Visible = false;
                }
                field("Inventory Movement Quantity"; Rec."Inventory Movement Quantity")
                {
                    ToolTip = 'Specifies the Inventory Movement Quantity.';
                }
                field("Returned Quantity"; Rec."Returned Quantity")
                {
                    ToolTip = 'Specifies the Returned Quantity.';
                    Visible = false;
                }
                field("Inventory Correction Quantity"; Rec."Inventory Correction Quantity")
                {
                    ToolTip = 'Specifies the Inventory Correction Quantity.';
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                    ToolTip = 'Specifies the Reserved Quantity.';
                    Visible = false;
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ToolTip = 'Specifies the Available Quantity.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    ToolTip = 'Specifies the Realized Gross Sales Price.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}