#if ONPREM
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

    layout
    {
        area(content)
        {
            repeater(Control71522)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Line is ignored.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Item Jnl. Line No."; Rec."Item Jnl. Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Line No.';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code (internal).';
                }
                field("Inventory Qty. (internal)"; Rec."Inventory Qty. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Qty. (internal).';
                    Editable = false;
                }
                field("Transfer Qty. (internal)"; Rec."Transfer Qty. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Qty. (internal).';
                    Editable = false;
                }
                field("Inventory Withdraw Qty. (int.)"; Rec."Inventory Withdraw Qty. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Withdraw Qty. (internal).';
                }
                field("Inv. Correction Qty. (int.)"; Rec."Inv. Correction Qty. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inv. Correction Qty. (internal).';
                }
                field("Return Qty. Customer (int.)"; Rec."Return Qty. Customer (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Qty. Customer (internal).';
                }
                field("Return Qty. to Vendor (int.)"; Rec."Return Qty. to Vendor (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Qty. to Vendor (internal).';
                }
                field("Real. Gross Sales Price (int.)"; Rec."Real. Gross Sales Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Real. Gross Sales Price (internal).';
                }
                field("Internal Receipts (int.)"; Rec."Internal Receipts (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Internal Receipts (internal).';
                }
                field("Exchange Quantity Branch (int)"; Rec."Exchange Quantity Branch (int)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exchange Quantity Branch (int).';
                }
                field("Transit Inventory (int.)"; Rec."Transit Inventory (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transit Inventory (internal).';
                }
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
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Shortfall Quantity"; Rec."Shortfall Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortfall Quantity.';
                    Visible = false;
                }
                field(Receipts; Rec.Receipts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipts.';
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Available Quantity.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Price.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}
#endif