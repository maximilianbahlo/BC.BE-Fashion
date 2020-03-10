page 5232561 "Posted Advice Lines Subform"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Posted Advice Line";

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                Editable = false;
                ShowCaption = false;
                field("Posted Whse. Receipt No."; "Posted Whse. Receipt No.")
                {
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; "Posted Whse. Receipt Line No.")
                {
                    Editable = false;
                }
                field("Source No."; "Source No.")
                {
                    Editable = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                    Editable = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field("Quantity Received"; "Quantity Received")
                {
                    Editable = false;
                }
                field("Qty. Received Part QM"; "Qty. Received Part QM")
                {
                }
                field("Missing Qty. in Adv.Finished"; "Missing Qty. in Adv.Finished")
                {
                }
                field("Not orderd"; "Not orderd")
                {
                    Editable = false;
                }
                field(Canceled; Canceled)
                {
                    Editable = false;
                }
                field("Canceled Qty."; "Canceled Qty.")
                {
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Editable = false;
                }
                field("Reason Code"; "Reason Code")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

