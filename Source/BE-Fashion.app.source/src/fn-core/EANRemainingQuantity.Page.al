page 5079224 "EAN Remaining Quantity"
{
    Caption = 'EAN Remaining Quantity';
    DataCaptionFields = "EAN-Code";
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
                field("Location Code"; "Location Code")
                {
                }
                field("Loc Name"; LocName_G)
                {
                    Caption = 'Name';
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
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
        LocName_G: Text[30];
}

