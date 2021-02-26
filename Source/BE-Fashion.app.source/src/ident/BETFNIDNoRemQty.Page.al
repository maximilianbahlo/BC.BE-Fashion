/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079234 "BET FN ID No Rem Qty"
{
    // FN CLI 15.12.15 Textlänge für Variable LocName_G geändert Text 30 -> Text 50

    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident No.';
                    Caption = 'Ident No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Loc. Name"; LocName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                    Caption = 'Name';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Actual).';
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remaining Quantity.';
                }
                field("Gross Sales Price (LCY)"; Rec."BET FN Gross Sales Price LCY")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price (LCY).';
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
    }

    trigger OnAfterGetRecord()
    begin
        if Location_GT.Get(Rec."Location Code") then
            LocName_G := Location_GT.Name
        else
            LocName_G := '';
    end;

    var
        Location_GT: Record Location;
        LocName_G: Text[50];
}

