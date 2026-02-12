/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232662 "BET FN OUT RECADV Subpage"
{

    PageType = ListPart;
    SourceTable = "BET FN OUT RECADV Line";
    ApplicationArea = All;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
    ObsoleteTag = '25.5';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                }
                field("Shipment Quantity"; Rec."Shipment Quantity")
                {
                }
                field("Accepted Quantity"; Rec."Accepted Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Difference in Quantity"; Rec."Difference in Quantity")
                {
                }
                field("Difference in Quantity Type"; Rec."Difference in Quantity Type")
                {
                }
                field("Difference in Quantity Reason"; Rec."Difference in Quantity Reason")
                {
                }
            }
        }
    }

    actions
    {
    }
}