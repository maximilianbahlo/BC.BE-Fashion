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
                    ToolTip = 'Specifies the Document No..';
                }
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    Visible = false;
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                    ToolTip = 'Specifies the From-Location Name.';
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                    ToolTip = 'Specifies the From-Location Address.';
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                    ToolTip = 'Specifies the From-Location City.';
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    ToolTip = 'Specifies the To Location Code.';
                }
                field(ToLocationName; Rec."To-Location Name")
                {
                    ToolTip = 'Specifies the To-Location Name.';
                }
                field(ToLocationAddress; Rec."To-Location Address")
                {
                    ToolTip = 'Specifies the To-Location Address.';
                }
                field(ToLocationCity; Rec."To-Location City")
                {
                    ToolTip = 'Specifies the To-Location City.';
                }
                field(QuantityCalc; Rec."Quantity (calc.)")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Quantity (calc.).';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    ToolTip = 'Specifies the To Ignore.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
            }
        }
    }

    actions
    {
    }
}

