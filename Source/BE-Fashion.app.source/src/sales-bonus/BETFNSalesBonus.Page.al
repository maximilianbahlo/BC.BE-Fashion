/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
page 5079347 "BET FN Sales Bonus"
{
    ApplicationArea = All;
    Caption = 'Sales Bonus Codes';
    PageType = List;
    SourceTable = "BET FN Sales Bonus";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Sales Bonus Type"; Rec."Sales Bonus Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Bonus Type.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Sales Bonus")
            {
                Caption = 'Sales Bonus';
                action("&Item")
                {
                    ApplicationArea = All;
                    Caption = 'Item';
                    ToolTip = 'Item';
                    Image = ViewPage;
                    RunObject = Page "BET FN Sales Bonus Item";
                    RunPageLink = "Bonus Code" = field(Code);
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Item_Promoted"; "&Item")
                {
                }
            }
        }
    }
}

