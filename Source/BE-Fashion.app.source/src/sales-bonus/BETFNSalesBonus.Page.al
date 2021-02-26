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
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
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
                Caption = '&Sales Bonus';
                action("&Item")
                {
                    ApplicationArea = All;
                    Caption = '&Item';
                    Tooltip = '&Item';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN Sales Bonus Item";
                    RunPageLink = "Bonus Code" = FIELD(Code);
                }
            }
        }
    }
}

