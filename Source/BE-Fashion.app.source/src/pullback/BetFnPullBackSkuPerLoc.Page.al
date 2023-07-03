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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(VendorItemNo; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No..';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    ApplicationArea = All;
                    Editable = false;
                }

                field(VariantCode; Rec."Variant Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Variant Code.';
                    ApplicationArea = All;
                    Editable = false;
                }

                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';
                    ApplicationArea = All;
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Text.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(SizeRun; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run Code.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Ignore; Rec."Ignore Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if you want to ignore the size for the pull back process.';
                }
                field(SizeSequence; Rec."Size Sequence")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Size Sequence.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(FromLocationCode; Rec."From Location Code")
                {
                    ToolTip = 'Specifies the From Location Code.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    ToolTip = 'Specifies the From Location Name.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    ToolTip = 'Specifies the To Location Code.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    ToolTip = 'Specifies the To Location Name.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    ToolTip = 'Specifies the Inventory Quantity.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(VendorNo; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(VendorName; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    ApplicationArea = All;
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
        DimCaption_G: array[10] of Text[100];
        DimCapDescr_G: array[10] of Text[100];

    local procedure ShowDim()
    var
        FashionDefDim_LT: Record "BET FN Fashion Default Dim";
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G);
        FashionDefDim_LT.FashDimCapDescr(DimCapDescr_G);
    end;
}

