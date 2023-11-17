/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232662 "BET FN OUT RECADV Subpage"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    PageType = ListPart;
    SourceTable = "BET FN OUT RECADV Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                    ToolTip = 'Specifies the Order Quantity.';
                }
                field("Shipment Quantity"; Rec."Shipment Quantity")
                {
                    ToolTip = 'Specifies the Shipment Quantity.';
                }
                field("Accepted Quantity"; Rec."Accepted Quantity")
                {
                    ToolTip = 'Specifies the Accepted Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                }
                field("Difference in Quantity"; Rec."Difference in Quantity")
                {
                    ToolTip = 'Specifies the Difference in Quantity.';
                }
                field("Difference in Quantity Type"; Rec."Difference in Quantity Type")
                {
                    ToolTip = 'Specifies the Difference in Quantity Type.';
                }
                field("Difference in Quantity Reason"; Rec."Difference in Quantity Reason")
                {
                    ToolTip = 'Specifies the Difference in Quantity Reason.';
                }
            }
        }
    }

    actions
    {
    }
}