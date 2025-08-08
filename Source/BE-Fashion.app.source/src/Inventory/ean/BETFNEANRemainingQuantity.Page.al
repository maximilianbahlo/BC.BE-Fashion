/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079224 "BET FN EAN Remaining Quantity"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EAN Remaining Quantity';
    DataCaptionFields = "BET FN GTIN Code";
    Editable = false;
    PageType = List;
    SourceTable = "Item Ledger Entry";
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#38558: replaced by BET FN GTIN Remaining Quantity, switch to the new page immediately.';
    ObsoleteTag = '26.3';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Loc Name"; LocName_G)
                {
                    ToolTip = 'Specifies the Location Description';
                    Caption = 'Location Description';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                }
                field(Size; Rec."BET FN Size")
                {
                }
                field(Colour; Rec."BET FN Colour")
                {
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ToolTip = 'Specifies the Remaining Quantity.';
                }
                field("Gross Sales Price (LCY)"; Rec."BET FN Gross Sales Price LCY")
                {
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
            LocName_G := CopyStr(Location_GT.Name, 1, MaxStrLen(LocName_G))
        else
            LocName_G := '';
    end;

    var
        Location_GT: Record Location;
        LocName_G: Text[30];
}

