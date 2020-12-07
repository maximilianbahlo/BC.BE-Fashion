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

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("GLN Point of Sale"; "GLN Point of Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Point of Sale.';
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; "Sales Period End")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End.';
                }
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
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
                field("Sales Quantity"; "Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Quantity.';
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field("Realized Sales Price"; "Realized Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Sales Price.';
                }
                field("Original Sales Price"; "Original Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Sales Price.';
                }
                field("Sales Slip No."; "Sales Slip No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Slip No.';
                }
                field("Time (Sales Slip)"; "Time (Sales Slip)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Time (Sales Slip).';
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Reduction Type"; "Reduction Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Type.';
                }
            }
        }
    }

    actions
    {
    }
}

