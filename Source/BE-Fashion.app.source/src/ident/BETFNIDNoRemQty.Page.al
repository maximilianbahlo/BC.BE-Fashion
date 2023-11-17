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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Ident No.';
                    Caption = 'Ident No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Loc. Name"; LocName_G)
                {
                    ToolTip = 'Specifies the Location Name.';
                    Caption = 'Name';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    ToolTip = 'Specifies the Cost Amount (Actual).';
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ToolTip = 'Specifies the Remaining Quantity.';
                }
                field("Gross Sales Price (LCY)"; Rec."BET FN Gross Sales Price LCY")
                {
                    ToolTip = 'Specifies the Gross Sales Price (LCY).';
                }
            }
        }
        area(FactBoxes)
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
        if Location_GT.Get(Rec."Location Code") then
            LocName_G := Location_GT.Name
        else
            LocName_G := '';
    end;

    var
        Location_GT: Record Location;
        LocName_G: Text[50];
}

