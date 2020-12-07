/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407785 "BET FN IN ORDERS Archive Subp"
{
    // BEDAV BL 18.04.2016 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN ORDERS Line Archive";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; "Ignore Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if line is ignored.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code (internal).';
                }
                field("Delivery Date (internal)"; "Delivery Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Date (internal).';
                }
                field("Order Quantity (internal)"; "Order Quantity (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity (internal).';
                }
                field("Available Quantity"; "Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Available Quantity.';
                }
                field("Not Available Quantity"; "Not Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Available Quantity.';
                }
                field("Net Price (internal)"; "Net Price (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price (internal).';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                    Visible = false;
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
                field("Origin EAN"; "Origin EAN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin EAN.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

