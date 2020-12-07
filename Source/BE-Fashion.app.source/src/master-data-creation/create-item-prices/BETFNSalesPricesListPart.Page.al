/// <summary>
/// [create-item-prices]
/// Modules: 
/// </summary>
page 5232575 "BET FN Sales Prices ListPart"
{
    Caption = 'Sales Prices';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Sales Price";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Starting Date"; "Starting Date")
                {
                    ApplicationArea = All;
                }
                field("Ending Date"; "Ending Date")
                {
                    ApplicationArea = All;
                }
                field("Sales Type"; "Sales Type")
                {
                    ApplicationArea = All;
                }
                field("Sales Code"; "Sales Code")
                {
                    ApplicationArea = All;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field("Colour Code"; "BET FN Colour Code")
                {
                    ApplicationArea = All;
                }
                field("Colour Desription"; "BET FN Colour Description")
                {
                    ApplicationArea = All;
                }
                field("Size Run"; "BET FN Size Run")
                {
                    ApplicationArea = All;
                }
                field(Size; "BET FN Size")
                {
                    ApplicationArea = All;
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                }
                field("Price Includes VAT"; "Price Includes VAT")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

