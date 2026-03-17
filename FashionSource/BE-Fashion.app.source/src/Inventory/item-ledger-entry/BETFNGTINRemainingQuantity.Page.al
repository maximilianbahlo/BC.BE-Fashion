/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5407872 "BET FN GTIN Remaining Quantity"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'GTIN Remaining Quantity';
    DataCaptionFields = "BET FN GTIN Code";
    Editable = false;
    PageType = List;
    SourceTable = "Item Ledger Entry";
    Extensible = true;
    Permissions = tabledata "Location" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
    ObsoleteTag = '27.5';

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
                field("Loc Name"; LocName)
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
    var
        Location: Record Location;
    begin
        Clear(LocName);

        if Rec."Location Code" = '' then
            if Location.Get(Rec."Location Code") then
                LocName := Location.Name;
    end;

    var
        LocName: Text;
}

