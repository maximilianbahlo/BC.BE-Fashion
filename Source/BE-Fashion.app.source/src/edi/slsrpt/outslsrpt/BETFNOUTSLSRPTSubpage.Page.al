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

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("GLN Point of Sale"; Rec."GLN Point of Sale")
                {
                    ToolTip = 'Specifies the GLN Point of Sale.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ToolTip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ToolTip = 'Specifies the Sales Period End.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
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
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the Sales Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                    ToolTip = 'Specifies the Realized Sales Price.';
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                    ToolTip = 'Specifies the Original Sales Price.';
                }
                field("Sales Slip No."; Rec."Sales Slip No.")
                {
                    ToolTip = 'Specifies the Sales Slip No.';
                }
                field("Time (Sales Slip)"; Rec."Time (Sales Slip)")
                {
                    ToolTip = 'Specifies the Time (Sales Slip).';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the Customer No.';
                }
                field("Reduction Type"; Rec."Reduction Type")
                {
                    ToolTip = 'Specifies the Reduction Type.';
                }
            }
        }
    }

    actions
    {
    }
}