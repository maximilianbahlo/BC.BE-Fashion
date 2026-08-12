/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
page 5407776 "BET FN Customer Block Reasons"
{
    AccessByPermission = tabledata "BET FN Customer Block Reason" = R;
    ApplicationArea = All;
    Caption = 'Customer Block Reasons';
    PageType = List;
    SourceTable = "BET FN Customer Block Reason";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. of Customers"; Rec."No. of Customers")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Disabled; Rec.Disabled)
                {
                }
                field(Default; Rec.Default)
                {
                }
                field("Block Order"; Rec."Block Order")
                {
                }
                field("Block Allocation"; Rec."Block Allocation")
                {
                }
                field("Block Shipment"; Rec."Block Shipment")
                {
                }
                field("Customer Block"; Rec."Customer Block")
                {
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

