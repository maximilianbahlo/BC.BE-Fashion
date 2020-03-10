page 5079464 "Country Size Translation"
{
    Caption = 'Size Run Country Translation';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Country Size Translation";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Country Code"; "Country Code")
                {
                }
                field("Reference Size"; "Reference Size")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

