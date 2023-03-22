page 5581073 "BET FN Package Pre. Subpage"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Package Preacqu. Line";
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the item to pack.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number 2 of the item to pack.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the variant of the item to pack.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the item to pack.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the item to pack.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the item to pack.';
                }
                field("Internal Package No."; Rec."Internal Package No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the internal No. of the used package dimension.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Internal Packages';
                ToolTip = 'Opens a list of the used package dimension.';
                Image = Item;
                RunObject = page "BET FN Package Pre. Int. P.";
                RunPageLink = "Document No." = field("Document No."), "Internal Package No." = field("Internal Package No.");
            }
        }
    }
}
