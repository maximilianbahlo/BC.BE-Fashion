page 5138675 "Calculation List"
{
    Caption = 'Calculation List';
    CardPageID = Calculation;
    Editable = false;
    PageType = List;
    SourceTable = "Calculation Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field(Season; Season)
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field(Status; Status)
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Calculation from Template"; "Calculation from Template")
                {
                }
                field("Calculation Templ. Descr."; "Calculation Templ. Descr.")
                {
                }
                field("Purchase Price"; "Purchase Price")
                {
                }
                field("Sales Price"; "Sales Price")
                {
                }
                field("Gross Sales Price"; "Gross Sales Price")
                {
                }
                field(Margin; Margin)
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

