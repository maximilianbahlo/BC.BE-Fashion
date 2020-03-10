page 5079274 "Redistribution Requirement"
{
    Caption = 'Redistribution Requirement';
    DataCaptionFields = "Document No.", "Item No.";
    Editable = false;
    PageType = List;
    SourceTable = "Redistribution Requirement";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Location Code"; "Location Code")
                {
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
                field("Sales (Quantity)"; "Sales (Quantity)")
                {
                }
                field("Sales (Total)"; "Sales (Total)")
                {
                }
                field(Requirement; Requirement)
                {
                }
                field(Inventory; Inventory)
                {
                }
                field("Quantity to receive"; "Quantity to receive")
                {
                }
                field("Quantity to give away"; "Quantity to give away")
                {
                }
                field("New Inventory"; NewInventory_G)
                {
                    BlankZero = true;
                    Caption = 'New Inventory';
                    DecimalPlaces = 0 : 3;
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
            group("&Redistribution")
            {
                Caption = '&Redistribution';
                action("Redistribute &to Location")
                {
                    Caption = 'Redistribute &to Location';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Redistribution from to";
                    RunPageLink = "Document No." = FIELD("Document No."),
                                  "Item No." = FIELD("Item No."),
                                  "Redistribution-from Code" = FIELD("Location Code"),
                                  Colour = FIELD(Colour),
                                  "Size Run" = FIELD("Size Run"),
                                  Size = FIELD(Size);
                    RunPageView = SORTING("Document No.", "Item No.", "Redistribution-from Code", "Redistribution-to Code", Colour, "Size Run", Size);
                }
                action("Redistribute &from Location")
                {
                    Caption = 'Redistribute &from Location';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Redistribution from to";
                    RunPageLink = "Document No." = FIELD("Document No."),
                                  "Item No." = FIELD("Item No."),
                                  "Redistribution-to Code" = FIELD("Location Code"),
                                  Colour = FIELD(Colour),
                                  "Size Run" = FIELD("Size Run"),
                                  Size = FIELD(Size);
                    RunPageView = SORTING("Document No.", "Item No.", "Redistribution-from Code", "Redistribution-to Code", Colour, "Size Run", Size);
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        NewInventory_G := Inventory + "Quantity to receive" - "Quantity to give away";
    end;

    var
        NewInventory_G: Decimal;
}

