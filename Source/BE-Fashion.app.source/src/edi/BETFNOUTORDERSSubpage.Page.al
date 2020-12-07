/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079462 "BET FN OUT ORDERS Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT ORDERS Line";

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
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field("Flag Main-/Sub Item"; "Flag Main-/Sub Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Flag Main-/Sub Item.';
                    Visible = false;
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
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Order Quantity"; "Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity.';
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field("Net Price"; "Net Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price.';
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested Retail Price.';
                }
                field("Form-/Model Code"; "Form-/Model Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Code.';
                    Visible = false;
                }
                field("Form-/Model Description"; "Form-/Model Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Description.';
                    Visible = false;
                }
                field("Number of Packages"; "Number of Packages")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Packages.';
                    Visible = false;
                }
                field("Packing Type"; "Packing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Type.';
                    Visible = false;
                }
                field("Stock No."; "Stock No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stock No.';
                    Visible = false;
                }
                field("GLN Branch"; "GLN Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Branch.';
                }
            }
        }
    }

    actions
    {
    }
}

