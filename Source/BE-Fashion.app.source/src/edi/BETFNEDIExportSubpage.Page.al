#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407771 "BET FN EDI Export Subpage"
{
    Caption = 'EDI SLSRPT Export Subform';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN EDI Export Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Editable = false;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Price.';
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}
#endif