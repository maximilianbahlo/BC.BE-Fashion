/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138675 "BET FN Calculation List"
{
    ApplicationArea = All;
    Caption = 'Calculations';
    CardPageId = "BET FN Calculation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Calculation from Template"; Rec."Calculation from Template")
                {
                    ToolTip = 'Specifies the calculation template.';
                }
                field("Calculation Templ. Descr."; Rec."Calculation Templ. Descr.")
                {
                    ToolTip = 'Specifies the description of the calculation template.';
                }
                field("Purchase Price"; Rec."Purchase Price")
                {
                    ToolTip = 'Specifies the Purchase Price.';
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ToolTip = 'Specifies the Sales Price.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ToolTip = 'Specifies the Gross Sales Price.';
                }
                field(Margin; Rec.Margin)
                {
                    ToolTip = 'Specifies the Margin.';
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
}

