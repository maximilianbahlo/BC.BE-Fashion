page 5581073 "BET FN Package Pre. Subpage"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Package Preacqu. Line";
    Editable = false;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Internal Package No."; Rec."Internal Package No.")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity per packing unit used for this package dimension.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PackagePreInternalPackages)
            {
                Caption = 'Internal Packages';
                ToolTip = 'Opens a list of the used package dimension.';
                Image = Item;
                RunObject = page "BET FN Package Pre. Int. P.";
                RunPageLink = "Document No." = field("Document No."), "Internal Package No." = field("Internal Package No.");
            }
        }
    }
}
