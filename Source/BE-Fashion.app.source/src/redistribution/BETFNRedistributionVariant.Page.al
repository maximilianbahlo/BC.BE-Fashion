/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079273 "BET FN Redistribution Variant"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Redistribution Variant';
    DataCaptionFields = "Document No.", "Item No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Redistribution Variant";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Sales (Quantity)"; Rec."Sales (Quantity)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (Quantity).';
                }
                field("Redistribution (Quantity)"; Rec."Redistribution (Quantity)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution (Quantity).';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Re&quirement';
                    Tooltip = 'Re&quirement';
                    Image = ItemVariant;
                    RunObject = Page "BET FN Redistribution Reqt";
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

