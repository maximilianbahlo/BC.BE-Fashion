page 5138648 "Financial Year"
{
    Caption = 'Financial Year';
    PageType = List;
    SourceTable = "Financial Year";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

