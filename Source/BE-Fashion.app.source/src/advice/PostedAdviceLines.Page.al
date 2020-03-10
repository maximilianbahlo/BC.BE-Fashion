page 5232629 "Posted Advice Lines"
{
    Caption = 'Posted Advice Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Posted Advice Line";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Posted Whse. Receipt No."; "Posted Whse. Receipt No.")
                {
                }
                field("Posted Whse. Receipt Line No."; "Posted Whse. Receipt Line No.")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                    Visible = false;
                }
                field(Size; Size)
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Canceled; Canceled)
                {
                    Editable = false;
                }
                field("Canceled Qty."; "Canceled Qty.")
                {
                    Editable = false;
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
            group(Avis)
            {
                Caption = 'Avis';
                action("Posted Advice")
                {
                    Caption = 'Posted Advice';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Posted Advice";
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
    }
}

