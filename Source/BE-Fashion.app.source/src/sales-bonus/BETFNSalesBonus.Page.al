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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Sales Bonus Type"; Rec."Sales Bonus Type")
                {
                    ToolTip = 'Specifies the Sales Bonus Type.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Sales Bonus")
            {
                Caption = 'Sales Bonus';
                action("&Item")
                {
                    Caption = 'Item';
                    ToolTip = 'Item';
                    Image = ViewPage;
                    RunObject = page "BET FN Sales Bonus Item";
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

