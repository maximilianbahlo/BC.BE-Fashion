page 5232563 "Advice Lines"
{
    Caption = 'Advice Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Advice Line";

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
                field(Quantity; Quantity)
                {
                    BlankZero = true;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Quantity Received Total"; "Quantity Received Total")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Not orderd"; "Not orderd")
                {
                }
                field("Purch. Order Outst. Quantity"; "Purch. Order Outst. Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity (Order)"; "Quantity (Order)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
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
                action(Advice)
                {
                    Caption = 'Advice';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page Advice;
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
    }
}

