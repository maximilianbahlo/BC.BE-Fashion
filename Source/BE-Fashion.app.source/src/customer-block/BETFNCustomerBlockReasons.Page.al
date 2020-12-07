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
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Customers"; "No. of Customers")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Customers.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Disabled; Disabled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the customer block reason is disabled.';
                }
                field(Default; Default)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if this is the default Customer Block Reason.';
                }
                field("Block Order"; "Block Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the creation of an order is blocked.';
                }
                field("Block Allocation"; "Block Allocation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the creation of an allocation is blocked.';
                }
                field("Block Shipment"; "Block Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the posting of a Shipment is blocked.';
                }
                field("Customer Block"; "Customer Block")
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

