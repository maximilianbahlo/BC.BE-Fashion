/// <summary>
/// [restacking]
/// </summary>
page 5594118 "BET FN Restacking Inbound"
{
    Caption = 'Restacking Inbound Quantity';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Restacking Inbound";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                ShowAsTree = true;
                IndentationColumn = Rec.Indentation;

                field(DocumentNo; Rec."Document No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field(ItemNo; Rec."Item No.")
                {
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field(ColourDescription; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                    Visible = false;
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                }
                field(ToLocationName; Rec."To-Location Name")
                {
                }
                field(ToLocationAddress; Rec."To-Location Address")
                {
                }
                field(ToLocationCity; Rec."To-Location City")
                {
                }
                field(QuantityCalc; Rec."Quantity (calc.)")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field(ToIgnore; Rec."To Ignore")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
            }
        }
    }

    actions
    {
    }
}

