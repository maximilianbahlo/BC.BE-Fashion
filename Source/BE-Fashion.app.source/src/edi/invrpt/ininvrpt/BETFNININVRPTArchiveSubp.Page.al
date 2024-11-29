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
                }
                field("Has Error"; Rec."Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Item Jnl. Line No."; Rec."Item Jnl. Line No.")
                {
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                }
                field("Inventory Qty. (internal)"; Rec."Inventory Qty. (internal)")
                {
                    Editable = false;
                }
                field("Transfer Qty. (internal)"; Rec."Transfer Qty. (internal)")
                {
                    Editable = false;
                }
                field("Inventory Withdraw Qty. (int.)"; Rec."Inventory Withdraw Qty. (int.)")
                {
                }
                field("Inv. Correction Qty. (int.)"; Rec."Inv. Correction Qty. (int.)")
                {
                }
                field("Return Qty. Customer (int.)"; Rec."Return Qty. Customer (int.)")
                {
                }
                field("Return Qty. to Vendor (int.)"; Rec."Return Qty. to Vendor (int.)")
                {
                }
                field("Real. Gross Sales Price (int.)"; Rec."Real. Gross Sales Price (int.)")
                {
                }
                field("Internal Receipts (int.)"; Rec."Internal Receipts (int.)")
                {
                }
                field("Exchange Quantity Branch (int)"; Rec."Exchange Quantity Branch (int)")
                {
                }
                field("Transit Inventory (int.)"; Rec."Transit Inventory (int.)")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                }
                field("Inventory Withdraw Quantity"; Rec."Inventory Withdraw Quantity")
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    Visible = false;
                }
                field("Shortfall Quantity"; Rec."Shortfall Quantity")
                {
                    Visible = false;
                }
                field(Receipts; Rec.Receipts)
                {
                    Visible = false;
                }
                field("Inventory Movement Quantity"; Rec."Inventory Movement Quantity")
                {
                }
                field("Returned Quantity"; Rec."Returned Quantity")
                {
                    Visible = false;
                }
                field("Inventory Correction Quantity"; Rec."Inventory Correction Quantity")
                {
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                    Visible = false;
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    Visible = false;
                }
                field("Return Customer"; Rec."Return Customer")
                {
                }
                field("Return Central Whse. to Vendor"; Rec."Return Central Whse. to Vendor")
                {
                }
                field("Exchange Quantity Branch"; Rec."Exchange Quantity Branch")
                {
                    Visible = false;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}