/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079224 "BET FN EAN Remaining Quantity"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EAN Remaining Quantity';
    DataCaptionFields = "BET FN EAN Code";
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
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Loc Name"; LocName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Description';
                    Caption = 'Location Description';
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
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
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
        LocName_G: Text[30];
}

