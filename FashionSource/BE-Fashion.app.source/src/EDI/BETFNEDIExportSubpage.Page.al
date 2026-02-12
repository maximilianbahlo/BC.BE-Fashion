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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: Replaced by GTIN. Move to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field(GTIN; Rec.GTIN)
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Location Name"; Rec."Location Name")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}