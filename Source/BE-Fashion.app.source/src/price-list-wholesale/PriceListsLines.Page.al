page 5079406 "Price Lists Lines"
{
    Caption = 'Price Lists Lines';
    CardPageID = "Price Lists Line as Card";
    PageType = List;
    SourceTable = "Price List Line Whole Sale";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price List Code"; "Price List Code")
                {
                }
                field("Pos."; "Pos.")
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
                field("Order Proposal"; "Order Proposal")
                {
                }
                field("Size 1"; "Size 1")
                {
                }
                field("Size 2"; "Size 2")
                {
                }
                field("Size 3"; "Size 3")
                {
                }
                field("Size 4"; "Size 4")
                {
                }
                field("Size 5"; "Size 5")
                {
                }
                field("Size 6"; "Size 6")
                {
                }
                field("Size 7"; "Size 7")
                {
                }
                field("Size 8"; "Size 8")
                {
                }
                field("Size 9"; "Size 9")
                {
                }
                field("Size 10"; "Size 10")
                {
                }
                field("Size 11"; "Size 11")
                {
                }
                field("Size 12"; "Size 12")
                {
                }
                field("Size 13"; "Size 13")
                {
                }
                field("Size 14"; "Size 14")
                {
                }
                field("Size 15"; "Size 15")
                {
                }
                field("Size 16"; "Size 16")
                {
                }
                field("Size 17"; "Size 17")
                {
                }
                field("Size 18"; "Size 18")
                {
                }
                field("Size 19"; "Size 19")
                {
                }
                field("Size 20"; "Size 20")
                {
                }
                field("Unit Price"; "Unit Price")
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

