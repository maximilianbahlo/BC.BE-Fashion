#if ONPREM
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
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("GLN Point of Sale"; Rec."GLN Point of Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Point of Sale.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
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
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Sales Price.';
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Sales Price.';
                }
                field("Sales Slip No."; Rec."Sales Slip No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Slip No.';
                }
                field("Time (Sales Slip)"; Rec."Time (Sales Slip)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Time (Sales Slip).';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Reduction Type"; Rec."Reduction Type")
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
#endif