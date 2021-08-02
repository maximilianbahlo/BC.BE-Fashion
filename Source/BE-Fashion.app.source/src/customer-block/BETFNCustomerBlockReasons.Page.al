/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
page 5407776 "BET FN Customer Block Reasons"
{
    ApplicationArea = All;
    Caption = 'Customer Block Reasons';
    PageType = List;
    SourceTable = "BET FN Customer Block Reason";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Customers"; Rec."No. of Customers")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Customers.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Disabled; Rec.Disabled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the customer block reason is disabled.';
                }
                field(Default; Rec.Default)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if this is the default Customer Block Reason.';
                }
                field("Block Order"; Rec."Block Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the creation of an order is blocked.';
                }
                field("Block Allocation"; Rec."Block Allocation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the creation of an allocation is blocked.';
                }
                field("Block Shipment"; Rec."Block Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the posting of a Shipment is blocked.';
                }
                field("Customer Block"; Rec."Customer Block")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the customer is blocked.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079210; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079211; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

