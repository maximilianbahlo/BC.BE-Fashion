/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079425 "BET FN OUT SLSRPT Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT SLSRPT Line";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; Rec."Record Key")
                {
                }
                field("GLN Point of Sale"; Rec."GLN Point of Sale")
                {
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                }
                field("Position No."; Rec."Position No.")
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
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                }
                field("Sales Slip No."; Rec."Sales Slip No.")
                {
                }
                field("Time (Sales Slip)"; Rec."Time (Sales Slip)")
                {
                }
                field("Customer No."; Rec."Customer No.")
                {
                }
                field("Reduction Type"; Rec."Reduction Type")
                {
                }
            }
        }
    }

    actions
    {
    }
}