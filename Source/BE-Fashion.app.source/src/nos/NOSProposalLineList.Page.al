page 5079377 "NOS Proposal Line List"
{
    Caption = 'NOS Proposal Line List';
    Editable = false;
    PageType = List;
    SourceTable = "NOS Proposal Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field("Pos."; "Pos.")
                {
                }
                field("Line Type"; "Line Type")
                {
                }
                field("Lot Code"; "Lot Code")
                {
                }
                field("Price Group"; "Price Group")
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Field 1"; "Field 1")
                {
                }
                field("Field 2"; "Field 2")
                {
                }
                field("Field 3"; "Field 3")
                {
                }
                field("Field 4"; "Field 4")
                {
                }
                field("Field 5"; "Field 5")
                {
                }
                field("Field 6"; "Field 6")
                {
                }
                field("Field 7"; "Field 7")
                {
                }
                field("Field 8"; "Field 8")
                {
                }
                field("Field 9"; "Field 9")
                {
                }
                field("Field 10"; "Field 10")
                {
                }
                field("Field 11"; "Field 11")
                {
                }
                field("Field 12"; "Field 12")
                {
                }
                field("Field 13"; "Field 13")
                {
                }
                field("Field 14"; "Field 14")
                {
                }
                field("Field 15"; "Field 15")
                {
                }
                field("Field 16"; "Field 16")
                {
                }
                field("Field 17"; "Field 17")
                {
                }
                field("Field 18"; "Field 18")
                {
                }
                field("Field 19"; "Field 19")
                {
                }
                field("Field 20"; "Field 20")
                {
                }
                field("Total Quantity"; "Total Quantity")
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Gross Sales Price"; "Gross Sales Price")
                {
                }
                field("Unit Cost Amount"; "Unit Cost Amount")
                {
                }
                field("Whole Sales Amount"; "Whole Sales Amount")
                {
                }
                field("Gross Sales Amount"; "Gross Sales Amount")
                {
                }
                field(Season; Season)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("Lead Time"; "Lead Time")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

