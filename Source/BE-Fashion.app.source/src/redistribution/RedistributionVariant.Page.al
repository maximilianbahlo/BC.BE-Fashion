page 5079273 "Redistribution Variant"
{
    Caption = 'Redistribution Variant';
    DataCaptionFields = "Document No.", "Item No.";
    Editable = false;
    PageType = List;
    SourceTable = "Redistribution Variant";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                }
                field(Colour; Colour)
                {
                }
                field(Size; Size)
                {
                }
                field(Inventory; Inventory)
                {
                }
                field("Sales (Quantity)"; "Sales (Quantity)")
                {
                }
                field("Redistribution (Quantity)"; "Redistribution (Quantity)")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Varia&nt")
            {
                Caption = 'Varia&nt';
                action("Re&quirement")
                {
                    Caption = 'Re&quirement';
                    RunObject = Page "Redistribution Requirement";
                    RunPageLink = "Document No." = FIELD("Document No."),
                                  "Item No." = FIELD("Item No."),
                                  Colour = FIELD(Colour),
                                  "Size Run" = FIELD("Size Run"),
                                  Size = FIELD(Size);
                    RunPageView = SORTING("Document No.", "Item No.", Colour, "Size Run", Size, Ranking)
                                  ORDER(Ascending);
                }
            }
        }
    }
}

