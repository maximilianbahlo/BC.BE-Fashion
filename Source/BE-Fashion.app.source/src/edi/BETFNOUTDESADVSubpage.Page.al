/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079497 "BET FN OUT DESADV Subpage"
{
    // BEDAV BL 02.01.2017 : Feld "EPC" eingefügt

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT DESADV Line";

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
                field("Vendor Order No."; "Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                }
                field("Delivery Receipt Date"; "Delivery Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date.';
                }
                field("Shipping Date"; "Shipping Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Date.';
                }
                field("Customer Order No."; "Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Order Position No."; "Order Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Position No.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("GLN Customer"; "GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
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
                field("Delivery Qty"; "Delivery Qty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Qty.';
                }
                field("Measuring Unit"; "Measuring Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit.';
                }
                field("Order Response No."; "Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field("GLN Distributive Channel"; "GLN Distributive Channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Distributive Channel.';
                }
                field("Additional Partner ID Vendor"; "Additional Partner ID Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Additional Partner ID Vendor.';
                }
                field("GLN Branch"; "GLN Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Branch.';
                }
                field("GLN Carrier"; "GLN Carrier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Carrier.';
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                }
                field(EPC; EPC)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EPC.';
                }
            }
        }
    }

    actions
    {
    }
}

