/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
page 5079347 "BET FN Sales Bonus"
{
    AccessByPermission = tabledata "BET FN Sales Bonus" = R;
    ApplicationArea = All;
    Caption = 'Sales Bonus Codes';
    PageType = List;
    SourceTable = "BET FN Sales Bonus";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field("Sales Bonus Type"; Rec."Sales Bonus Type")
                {
                }
                field(Amount; Rec.Amount)
                {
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

