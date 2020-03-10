page 5407591 "Webshop Payment IDs"
{
    // BE.Commerce

    Caption = 'Webshop Payment IDs';
    PageType = List;
    SourceTable = "Webshop Payment ID";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Payment ID"; "Payment ID")
                {
                }
                field("Payment ID necessary"; "Payment ID necessary")
                {
                }
                field("Payment Methode Code"; "Payment Methode Code")
                {
                }
                field("Payment Cost Type"; "Payment Cost Type")
                {
                }
                field("Payment Cost No."; "Payment Cost No.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

