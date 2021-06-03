#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232662 "BET FN OUT RECADV Subpage"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    PageType = ListPart;
    SourceTable = "BET FN OUT RECADV Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity.';
                }
                field("Shipment Quantity"; Rec."Shipment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Quantity.';
                }
                field("Accepted Quantity"; Rec."Accepted Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Accepted Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field("Difference in Quantity"; Rec."Difference in Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference in Quantity.';
                }
                field("Difference in Quantity Type"; Rec."Difference in Quantity Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference in Quantity Type.';
                }
                field("Difference in Quantity Reason"; Rec."Difference in Quantity Reason")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference in Quantity Reason.';
                }
            }
        }
    }

    actions
    {
    }
}
#endif