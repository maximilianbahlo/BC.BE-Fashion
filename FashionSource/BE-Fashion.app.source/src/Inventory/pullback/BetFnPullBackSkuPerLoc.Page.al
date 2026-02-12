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
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Default Dim" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    Editable = false;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    Editable = false;
                }
                field(VendorItemNo; Rec."Vendor Item No.")
                {
                    Editable = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    Editable = false;
                }

                field(VariantCode; Rec."Variant Code")
                {
                    Visible = false;
                    Editable = false;
                }

                field(Colour; Rec.Colour)
                {
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    Editable = false;
                }
                field(SizeRun; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field(Ignore; Rec."Ignore Size")
                {
                }
                field(SizeSequence; Rec."Size Sequence")
                {
                    Visible = false;
                    Editable = false;
                }
                field(FromLocationCode; Rec."From Location Code")
                {
                    Editable = false;
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    Editable = false;
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    Editable = false;
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    Editable = false;
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    Editable = false;
                }
                field(VendorNo; Rec."Vendor No.")
                {
                    Editable = false;
                }
                field(VendorName; Rec."Vendor Name")
                {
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

