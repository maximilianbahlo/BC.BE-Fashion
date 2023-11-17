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
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Customers"; Rec."No. of Customers")
                {
                    ToolTip = 'Specifies the number of Customers.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Disabled; Rec.Disabled)
                {
                    ToolTip = 'Specifies if the customer block reason is disabled.';
                }
                field(Default; Rec.Default)
                {
                    ToolTip = 'Specifies if this is the default Customer Block Reason.';
                }
                field("Block Order"; Rec."Block Order")
                {
                    ToolTip = 'Specifies if the creation of an order is blocked.';
                }
                field("Block Allocation"; Rec."Block Allocation")
                {
                    ToolTip = 'Specifies if the creation of an allocation is blocked.';
                }
                field("Block Shipment"; Rec."Block Shipment")
                {
                    ToolTip = 'Specifies if the posting of a Shipment is blocked.';
                }
                field("Customer Block"; Rec."Customer Block")
                {
                    ToolTip = 'Specifies if the customer is blocked.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079210; Notes)
            {
            }
            systempart(Control5079211; Links)
            {
            }
        }
    }

    actions
    {
    }
}

