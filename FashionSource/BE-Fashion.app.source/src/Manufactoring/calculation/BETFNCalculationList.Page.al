/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138675 "BET FN Calculation List"
{
    AccessByPermission = tabledata "BET FN Calculation Header" = R;
    ApplicationArea = All;
    Caption = 'Calculations';
    CardPageId = "BET FN Calculation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Header";
    UsageCategory = Lists;
    Extensible = true;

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
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Calculation from Template"; Rec."Calculation from Template")
                {
                }
                field("Calculation Templ. Descr."; Rec."Calculation Templ. Descr.")
                {
                    ToolTip = 'Specifies the description of the calculation template.';
                }
                field("Purchase Price"; Rec."Purchase Price")
                {
                }
                field("Sales Price"; Rec."Sales Price")
                {
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                }
                field(Margin; Rec.Margin)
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
}

