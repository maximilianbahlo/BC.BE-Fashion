/// <summary>
/// [pullback]
/// </summary>
page 5594104 "BET FN Pull Back SKU per Loc."
{
    Caption = 'Pull Back SKU per Location';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Pull Back SKU per Loc.";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                    Editable = false;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field(VendorItemNo; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No..';
                    Editable = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    Editable = false;
                }

                field(VariantCode; Rec."Variant Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Variant Code.';
                    Editable = false;
                }

                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Text.';
                    Editable = false;
                }
                field(SizeRun; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run Code.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Ignore; Rec."Ignore Size")
                {
                    ToolTip = 'Specifies if you want to ignore the size for the pull back process.';
                }
                field(SizeSequence; Rec."Size Sequence")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Size Sequence.';
                    Editable = false;
                }
                field(FromLocationCode; Rec."From Location Code")
                {
                    ToolTip = 'Specifies the From Location Code.';
                    Editable = false;
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    ToolTip = 'Specifies the From Location Name.';
                    Editable = false;
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    ToolTip = 'Specifies the To Location Code.';
                    Editable = false;
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    ToolTip = 'Specifies the To Location Name.';
                    Editable = false;
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    ToolTip = 'Specifies the Inventory Quantity.';
                    Editable = false;
                }
                field(VendorNo; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    Editable = false;
                }
                field(VendorName; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        ShowDim();
    end;

    var
        DimCapDescr_G: array[10] of Text[100];
        DimCaption_G: array[10] of Text[100];

    local procedure ShowDim()
    var
        FashionDefDim_LT: Record "BET FN Fashion Default Dim";
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G);
        FashionDefDim_LT.FashDimCapDescr(DimCapDescr_G);
    end;
}

