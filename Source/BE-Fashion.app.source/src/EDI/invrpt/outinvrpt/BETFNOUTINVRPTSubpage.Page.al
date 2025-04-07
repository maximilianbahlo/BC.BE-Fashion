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
    Extensible = true;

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
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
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
                }
                field("Shortfall Quantity"; Rec."Shortfall Quantity")
                {
                }
                field(Receipts; Rec.Receipts)
                {
                }
                field("Inventory Movement Quantity"; Rec."Inventory Movement Quantity")
                {
                }
                field("Returned Quantity"; Rec."Returned Quantity")
                {
                }
                field("Inventory Correction Quantity"; Rec."Inventory Correction Quantity")
                {
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                }
                field("Return Customer"; Rec."Return Customer")
                {
                }
                field("Return Central Whse. to Vendor"; Rec."Return Central Whse. to Vendor")
                {
                }
                field("Exchange Quantity Branch"; Rec."Exchange Quantity Branch")
                {
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                }
            }
        }
    }

    actions
    {
    }
}