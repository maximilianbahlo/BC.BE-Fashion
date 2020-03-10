page 5079255 "Supplier Conditions"
{
    Caption = 'Supplier Conditions';
    CardPageID = "Supplier Condition";
    DataCaptionFields = "Source No.";
    Editable = false;
    PageType = List;
    SourceTable = "Supplier Condition";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                }
                field(Season; Season)
                {
                }
                field("Reducing Type"; "Reducing Type")
                {
                }
                field("1. Reduce %"; "1. Reduce %")
                {
                }
                field("2. Reduce %"; "2. Reduce %")
                {
                }
                field("4. Reduce %"; "4. Reduce %")
                {
                }
                field("5. Reduce %"; "5. Reduce %")
                {
                }
                field("3. Reduce %"; "3. Reduce %")
                {
                }
                field("Valuta Days"; "Valuta Days")
                {
                }
                field("Fixed Due Date"; "Fixed Due Date")
                {
                }
                field("Whole Reduce %"; "Whole Reduce %")
                {
                }
                field("Vendor Labelling"; "Vendor Labelling")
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

