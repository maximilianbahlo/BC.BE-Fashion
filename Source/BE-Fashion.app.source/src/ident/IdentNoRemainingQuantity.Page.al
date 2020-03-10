page 5079234 "Ident No. Remaining Quantity"
{
    // FN CLI 15.12.15 Textlänge für Variable LocName_G geändert Text 30 -> Text 50

    Caption = 'Ident No. Remaining Quantity';
    DataCaptionFields = "Lot No.";
    Editable = false;
    PageType = List;
    SourceTable = "Item Ledger Entry";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Lot No."; "Lot No.")
                {
                    Caption = 'Ident No.';
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Loc. Name"; LocName_G)
                {
                    Caption = 'Name';
                }
                field(Colour; Colour)
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Cost Amount (Actual)"; "Cost Amount (Actual)")
                {
                }
                field("Remaining Quantity"; "Remaining Quantity")
                {
                }
                field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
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
    }

    trigger OnAfterGetRecord()
    begin
        if Location_GT.Get("Location Code") then
            LocName_G := Location_GT.Name
        else
            LocName_G := '';
    end;

    var
        Location_GT: Record Location;
        LocName_G: Text[50];
}

