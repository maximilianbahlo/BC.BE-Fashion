/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079464 "Country Size Translation"
{
    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Country Code"; "Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Code.';
                }
                field("Reference Size"; "Reference Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference Size.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
    }
}

