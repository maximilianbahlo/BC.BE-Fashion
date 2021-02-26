/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407591 "BET FN WS Payment IDs"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Payment IDs';
    PageType = List;
    SourceTable = "BET FN WS Payment ID";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Payment ID"; Rec."Payment ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment ID.';
                }
                field("Payment ID necessary"; Rec."Payment ID necessary")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment ID necessary.';
                }
                field("Payment Methode Code"; Rec."Payment Methode Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Methode Code.';
                }
                field("Payment Cost Type"; Rec."Payment Cost Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Cost Type.';
                }
                field("Payment Cost No."; Rec."Payment Cost No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Cost No.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

