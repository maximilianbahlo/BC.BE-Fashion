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
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
    ObsoleteTag = '16.0';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Sales Type"; Rec."Sales Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Type.';
                }
                field("Sales Code"; Rec."Sales Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Code.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Colour Code"; Rec."BET FN Colour Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Colour Desription"; Rec."BET FN Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the price includes VAT.';
                }
            }
        }
    }

    actions
    {
    }
}

