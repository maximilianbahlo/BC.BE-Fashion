page 5079347 "Sales Bonus"
{
    Caption = 'Sales Bonus Codes';
    PageType = List;
    SourceTable = "Sales Bonus";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Type; Type)
                {
                }
                field(Amount; Amount)
                {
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
                    Caption = '&Item';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Sales Bonus Item";
                    RunPageLink = "Bonus Code" = FIELD(Code);
                }
            }
        }
    }
}

