/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079274 "BET FN Redistribution Reqt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Redistribution Requirement';
    DataCaptionFields = "Document No.", "Item No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Redistribution Reqt";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Sales (Quantity)"; "Sales (Quantity)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (Quantity).';
                }
                field("Sales (Total)"; "Sales (Total)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (Total).';
                }
                field(Requirement; Requirement)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Requirement.';
                }
                field(Inventory; Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Quantity to receive"; "Quantity to receive")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to receive.';
                }
                field("Quantity to give away"; "Quantity to give away")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to give away.';
                }
                field("New Inventory"; NewInventory_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Inventory.';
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
            group("&Redistribution")
            {
                Caption = '&Redistribution';
                action("Redistribute &to Location")
                {
                    ApplicationArea = All;
                    Caption = 'Redistribute &to Location';
                    Tooltip = 'Redistribute &to Location';
                    Image = DistributionGroup;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Redistribution From To";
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
                    ApplicationArea = All;
                    Caption = 'Redistribute &from Location';
                    Tooltip = 'Redistribute &from Location';
                    Image = DistributionGroup;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Redistribution From To";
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

