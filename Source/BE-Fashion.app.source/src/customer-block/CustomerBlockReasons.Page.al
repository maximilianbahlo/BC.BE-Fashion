page 5407776 "Customer Block Reasons"
{
    Caption = 'Customer Block Reasons';
    PageType = List;
    SourceTable = "Customer Block Reason";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Customers"; "No. of Customers")
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Disabled; Disabled)
                {
                }
                field(Default; Default)
                {
                }
                field("Block Order"; "Block Order")
                {
                }
                field("Block Allocation"; "Block Allocation")
                {
                }
                field("Block Shipment"; "Block Shipment")
                {
                }
                field("Customer Block"; "Customer Block")
                {
                }
            }
        }
        area(factboxes)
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

